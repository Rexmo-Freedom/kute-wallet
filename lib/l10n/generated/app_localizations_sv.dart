// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String slipFundingInInvestingNormalTicket(String amount) {
    return 'Dina $amount finns i Investera. Formuläret är tillbaka till en vanlig 1x-order.';
  }

  @override
  String slipFundingInDollarsNormalTicket(String amount) {
    return 'Dina $amount finns i Dollar. Formuläret är tillbaka till en vanlig 1x-order.';
  }

  @override
  String get slipAdvancedOrderOnItsWay =>
      'Din order från Avancerat är fortfarande på väg. En ny order kan läggas när den är klar.';

  @override
  String get hlNoOrderMoneyInInvesting =>
      'Ingen order lades. Pengarna finns i ditt investeringssaldo.';

  @override
  String get hlExpoMoveNotReduceOnly =>
      'Den här ordern är inte endast minskande, så den kan inte flyttas medan din position här använder hävstång eller ett delat saldo. Avbryt den och lägg en endast minskande order.';

  @override
  String get slipLiqDependsOnShared =>
      'Beror på de andra positionerna som delar det här saldot';

  @override
  String get slipLiqNoteTiers =>
      'Stora positioner likvideras tidigare (plattformens marginalnivåer).';

  @override
  String get hlExpoReductionNoBracket =>
      'En order som minskar den här positionen skickas som endast minskande, så den kan inte ha take profit eller stop loss. Ta bort dem för att lägga den.';

  @override
  String get hlLeverageNotAvailable => 'Hävstång är inte tillgänglig just nu.';

  @override
  String get hlExpoAboveOffer =>
      'Den här positionen använder mer hävstång än vad som erbjuds här, så du kan bara minska eller stänga den.';

  @override
  String get hlExpoCloseFirst =>
      'Den här positionen använder hävstång eller ett delat saldo. Stäng den innan du öppnar motsatt sida.';

  @override
  String get hlLeverageSettingGone =>
      'Positionen eller ordrarna som den här ordern beräknades för finns inte längre. Granska ordern igen.';

  @override
  String hlSimpleTicketPosition(String setting) {
    return 'Din position på den här marknaden använder $setting. Att öka den görs under Avancerat.';
  }

  @override
  String hlSimpleTicketOrders(String setting) {
    return 'Dina öppna ordrar på den här marknaden använder $setting. Nya ordrar här läggs under Avancerat.';
  }

  @override
  String get slipLiqNotEstimated => 'Inte uppskattat';

  @override
  String get hlExpoCrossPosition =>
      'Den här positionen använder ett delat saldo, så här kan du bara minska eller stänga den.';

  @override
  String hlLeverageAboveMarketMax(int max) {
    return 'Den här marknaden tillåter hävstång upp till $max×.';
  }

  @override
  String get hlCrossMarginUnavailable =>
      'Delat saldo är inte tillgängligt för den här ordern.';

  @override
  String hlLeverageSetByPosition(String setting) {
    return 'Din position på den här marknaden använder $setting. En order här måste använda samma.';
  }

  @override
  String hlLeverageSetByOrders(String setting) {
    return 'Dina öppna ordrar på den här marknaden använder $setting. En order här måste använda samma.';
  }

  @override
  String get hlLeverageSettingUnreadable =>
      'Vi kunde inte kontrollera hävstången på den här marknaden. Försök igen om en stund.';

  @override
  String get hlLeverageSettingChecking =>
      'Kontrollerar hävstången på den här marknaden.';

  @override
  String hlLeverageLossLine(String leverage, String pct) {
    return 'Vid $leverage× gör en rörelse på cirka $pct % emot dig att hela beloppet går förlorat.';
  }

  @override
  String get hlLeverageSharedLine =>
      'Med ett delat saldo kan en förlust på den här positionen ta resten av dina pengar i Investera, inte bara det här beloppet.';

  @override
  String get hlLeverageLockedPosition =>
      'Inställt av din öppna position på den här marknaden.';

  @override
  String get hlLeverageLockedOrders =>
      'Inställt av dina öppna ordrar på den här marknaden.';

  @override
  String get hlExpoLeveragedPosition =>
      'Den här positionen använder hävstång, så här kan du bara minska eller stänga den.';

  @override
  String get webBiometricOfferBody =>
      'Öppna Kute nästa gång utan att skriva din PIN-kod. Din PIN-kod fungerar fortfarande.';

  @override
  String get webBiometricOfferFailed =>
      'Det gick inte att slå på i den här webbläsaren. Din PIN-kod öppnar fortfarande Kute.';

  @override
  String webBiometricOfferWalletTitle(String method) {
    return 'Öppna Kute med $method';
  }

  @override
  String webBiometricOfferWalletBody(String method) {
    return 'Använd samma $method som för din plånbok i stället för din PIN-kod. Ingen ny nyckel skapas.';
  }

  @override
  String get webBiometricBrowserPasskeyTitle =>
      'Spara en nyckel för den här webbläsaren?';

  @override
  String get webBiometricBrowserPasskeyBody =>
      'Om du slår på det sparas en nyckel för den här webbläsaren i din lösenordshanterare. Den öppnar Kute bara här, och din PIN-kod fungerar fortfarande.';

  @override
  String get hlExpoNothingToReduce =>
      'Det finns ingen position här som den här ordern kan minska.';

  @override
  String get hlRejectNoAccount =>
      'Det finns inga pengar att handla för ännu. Lägg till pengar innan du lägger den här ordern.';

  @override
  String get hlExpoPositionUnknown =>
      'Vi kunde inte kontrollera din position på den här marknaden. Försök igen om en stund.';

  @override
  String get hlProtectStopBelowPrice =>
      'Sätt stop loss under nuvarande pris, annars stänger den positionen direkt.';

  @override
  String get hlProtectStopAbovePrice =>
      'Sätt stop loss över nuvarande pris, annars stänger den positionen direkt.';

  @override
  String get hlProtectTakeAbovePrice =>
      'Sätt take profit över nuvarande pris, annars stänger den positionen direkt.';

  @override
  String get hlProtectTakeBelowPrice =>
      'Sätt take profit under nuvarande pris, annars stänger den positionen direkt.';

  @override
  String get hlProtectLimitAtOrBelowTrigger =>
      'Sätt limitpriset på eller under utlösarpriset.';

  @override
  String get hlProtectLimitAtOrAboveTrigger =>
      'Sätt limitpriset på eller över utlösarpriset.';

  @override
  String get hlProtectStopPastLiquidation =>
      'Den här stoppen ligger bortom likvidationspriset: positionen skulle likvideras innan den utlöses.';

  @override
  String get hlProtectLimitFillsNow =>
      'Det här priset ligger bortom marknadspriset: den utförs nu, med den högre taker-avgiften.';

  @override
  String hlProtectCloseCancelsOrders(int count) {
    return 'Stänger du allt avbryts också dess stop- och take profit-order ($count).';
  }

  @override
  String get hlProtectOrdersCancelledRow => 'Skyddande order avbrutna';

  @override
  String get hlProtectOrdersNotCancelledRow =>
      'Skyddande order fortfarande öppna';

  @override
  String get hlProtectCancelAfterCloseFailed =>
      'Dess stop- och take profit-order kunde inte avbrytas. Avbryt dem under Order så att de inte stänger en ny position.';

  @override
  String get hlProtectReplaceCancelFailed =>
      'Din nya stop loss är lagd, men den gamla kunde inte avbrytas. Avbryt den under Order.';

  @override
  String hlProtectExistingStop(String price) {
    return 'Den här positionen har redan en stop loss på $price. Ersätter du den avbryts den gamla först när den nya är lagd.';
  }

  @override
  String hlProtectExistingStops(int count) {
    return 'Den här positionen har redan $count stop loss. Ersätter du dem avbryts de gamla först när den nya är lagd.';
  }

  @override
  String get hlProtectReplaceStop => 'Ersätt den';

  @override
  String get hlProtectAddStop => 'Lägg till en till';

  @override
  String get hlProtectCancelAllTitle => 'Avbryta alla order?';

  @override
  String hlProtectCancelAllCount(int count) {
    return 'Det avbryter alla öppna order ($count).';
  }

  @override
  String hlProtectCancelAllWithStops(int count, int stops) {
    return 'Det avbryter alla öppna order ($count), varav $stops skyddar en position.';
  }

  @override
  String get hlProtectCancelAllPredictionsToo =>
      'Dina Predictions-order avbryts också.';

  @override
  String hlProtectSizeLeft(String left, String total) {
    return '$left av $total kvar';
  }

  @override
  String hlProtectPercentFilled(String percent) {
    return '$percent % utfört';
  }

  @override
  String get hlProtectTrailPending =>
      'Din senaste trailing stop på den här marknaden är inte bekräftad än. Kontrollera dina öppna order. Ingen andra order skickades.';

  @override
  String hlProtectStopAt(String price) {
    return 'Stop på $price';
  }

  @override
  String get hlProtectCancelOrderTitle => 'Avbryta den här ordern?';

  @override
  String get totalBalance => 'Totalt saldo';

  @override
  String get or => 'eller';

  @override
  String get recoverAccount => 'Återställ konto';

  @override
  String get recoverPickWalletOne => 'Återställa den här plånboken?';

  @override
  String get recoverPickWalletMany => 'Välj en plånbok att återställa';

  @override
  String get setPin => 'Välj PIN';

  @override
  String get unlock => 'Lås upp';

  @override
  String get exchange => 'Växla';

  @override
  String get pay => 'Betala';

  @override
  String get home => 'Hem';

  @override
  String get analytics => 'Analys';

  @override
  String get currency => 'Valuta';

  @override
  String get language => 'Språk';

  @override
  String get bitcoinUnit => 'Bitcoin-enhet';

  @override
  String get deleteWallet => 'Radera plånbok';

  @override
  String get receiving => 'Tar emot';

  @override
  String get sending => 'Skickar';

  @override
  String get portuguese => 'Portugisiska';

  @override
  String get english => 'Engelska';

  @override
  String get assets => 'Tillgångar';

  @override
  String get comingSoon => 'Kommer snart';

  @override
  String get swap => 'Växla';

  @override
  String get receive => 'Ta emot';

  @override
  String get fastest => 'Snabbast';

  @override
  String get paste => 'Klistra in';

  @override
  String get flash => 'Flash';

  @override
  String get sent => 'Skickat';

  @override
  String get received => 'Mottaget';

  @override
  String get fee => 'Avgift';

  @override
  String get allTransactions => 'Alla transaktioner';

  @override
  String get confirm => 'Bekräfta';

  @override
  String get cancel => 'Avbryt';

  @override
  String get yes => 'Ja';

  @override
  String get outgoing => 'Utgående';

  @override
  String get incoming => 'Inkommande';

  @override
  String get multiple => 'Flera';

  @override
  String get amount => 'Belopp';

  @override
  String get type => 'Typ';

  @override
  String get invoice => 'Faktura';

  @override
  String get pleaseAuthenticateToOpenTheApp =>
      'Verifiera dig för att öppna appen';

  @override
  String get invalidAddress => 'Ogiltig adress';

  @override
  String get transactionSent => 'Transaktion skickad';

  @override
  String get transactionReceived => 'Transaktion mottagen';

  @override
  String get unconfirmed => 'Obekräftad';

  @override
  String get confirmed => 'Bekräftad';

  @override
  String get unknown => 'Okänd';

  @override
  String get burn => 'Bränning';

  @override
  String get settings => 'Inställningar';

  @override
  String get swaps => 'Växlingar';

  @override
  String get orderId => 'Order-ID';

  @override
  String get receivedAt => 'Mottagen';

  @override
  String get sendTransaction => 'Skicka transaktion';

  @override
  String get status => 'Status';

  @override
  String get confirmations => 'Bekräftelser';

  @override
  String get needed => 'Krävs';

  @override
  String get processing => 'Bearbetar';

  @override
  String get done => 'Klar';

  @override
  String get error => 'Fel';

  @override
  String get details => 'Detaljer';

  @override
  String get days => 'Dagar';

  @override
  String get weeks => 'Veckor';

  @override
  String get amountIsTooSmall => 'Beloppet är för litet';

  @override
  String get deleted => 'Raderad';

  @override
  String get delete => 'Radera';

  @override
  String get claimed => 'Hämtad';

  @override
  String get claim => 'Hämta';

  @override
  String get currentBalance => 'Nuvarande saldo';

  @override
  String get addressCopiedToClipboard => 'Adress kopierad till urklipp';

  @override
  String get refund => 'Återbetalning';

  @override
  String get custom => 'Anpassad';

  @override
  String get spending => 'Utgifter';

  @override
  String get income => 'Inkomst';

  @override
  String get words => 'ord';

  @override
  String get word => 'Ord';

  @override
  String get backupWallet => 'Säkerhetskopiera plånbok';

  @override
  String get verify => 'Verifiera';

  @override
  String get incorrectSelectionsPleaseTryAgain => 'Felaktiga val. Försök igen.';

  @override
  String get balance => 'Saldo';

  @override
  String get today => ' idag';

  @override
  String get skip => 'Hoppa över';

  @override
  String get send => 'Skicka';

  @override
  String get change => 'förändring';

  @override
  String get services => 'Tjänster';

  @override
  String get wallets => 'Plånböcker';

  @override
  String get security => 'Säkerhet';

  @override
  String get logout => 'Logga ut';

  @override
  String get networkFee => 'Nätverksavgift';

  @override
  String get failed => 'Misslyckades';

  @override
  String get retry => 'Försök igen';

  @override
  String get createWallet => 'Skapa plånbok';

  @override
  String get dashboards => 'Paneler';

  @override
  String get charts => 'Diagram';

  @override
  String get history => 'historik';

  @override
  String get transactionDetails => 'Transaktionsdetaljer';

  @override
  String get date => 'Datum';

  @override
  String get pending => 'Väntande';

  @override
  String get origin => 'Ursprung';

  @override
  String get name => 'Namn';

  @override
  String get completed => 'Slutförd';

  @override
  String get instant => 'Direkt';

  @override
  String get openSupportChat => 'Öppna supportchatt';

  @override
  String get paymentId => 'Betalnings-ID';

  @override
  String get welcome => 'Välkommen,';

  @override
  String get dailyLimit => 'Dagsgräns';

  @override
  String get recover => 'Återställ';

  @override
  String get affiliate => 'Partner';

  @override
  String get share => 'Dela';

  @override
  String get copy => 'Kopiera';

  @override
  String get silver => 'Silver';

  @override
  String get gold => 'Guld';

  @override
  String get registered => 'Registrerad:';

  @override
  String get submit => 'Skicka in';

  @override
  String get affiliateCode => 'Affiliatekod';

  @override
  String get close => 'Stäng';

  @override
  String get insufficientFunds => 'Otillräckliga medel';

  @override
  String get waiting => 'Väntar';

  @override
  String get amounts => 'Belopp';

  @override
  String get fees => 'Avgifter';

  @override
  String get awaitingPayment => 'Väntar på betalning';

  @override
  String get about => 'Om ';

  @override
  String get paymentReceived => 'Betalning mottagen';

  @override
  String get totalFees => 'Totala avgifter';

  @override
  String get confirmPin => 'Bekräfta PIN';

  @override
  String get pinsDoNotMatch => 'PIN-koderna matchar inte';

  @override
  String get attemptsRemaining => 'försök kvar';

  @override
  String get support => 'Support';

  @override
  String get price => 'Pris: ';

  @override
  String get register => 'Registrera';

  @override
  String get bitcoin => 'Bitcoin';

  @override
  String get username => 'Användarnamn';

  @override
  String get payments => 'betalningar';

  @override
  String get migrate => 'Migrera';

  @override
  String get invalidInput => 'Ogiltig inmatning';

  @override
  String get warning => 'Varning';

  @override
  String get information => 'Information';

  @override
  String get fromAsset => 'Från tillgång';

  @override
  String get toAsset => 'Till tillgång';

  @override
  String get providerFee => 'Leverantörsavgift';

  @override
  String get networkFee2 => 'Nätverksavgift';

  @override
  String get minAmount => 'Minimibelopp';

  @override
  String get price2 => 'Pris';

  @override
  String get feeRate => 'Avgiftssats';

  @override
  String get loading => 'Laddar...';

  @override
  String get buy => 'Köp';

  @override
  String get sell => 'Sälj';

  @override
  String get deposit => 'Sätt in';

  @override
  String get serviceFee => 'Serviceavgift';

  @override
  String get store => 'Butik';

  @override
  String get paymentStatus => 'Betalningsstatus';

  @override
  String get paid => 'Betald';

  @override
  String get asset => 'Tillgång';

  @override
  String get recipient => 'Mottagare';

  @override
  String get confirmation => 'Bekräftelse';

  @override
  String get transactionId => 'Transaktions-ID';

  @override
  String get copied => 'Kopierat';

  @override
  String get blocks => 'block';

  @override
  String get purchase => 'Köp';

  @override
  String get purchaseBitcoin => 'Köp Bitcoin';

  @override
  String get next => 'Nästa';

  @override
  String get accounts => 'Konton';

  @override
  String get searchAction => 'Sök';

  @override
  String get all => 'ALLA';

  @override
  String get confirmTransaction => 'Bekräfta transaktion';

  @override
  String get syncing => 'Synkroniserar';

  @override
  String get online => 'Online';

  @override
  String get offline => 'Offline';

  @override
  String get transactions => 'Transaktioner';

  @override
  String get optional => '(Valfritt)';

  @override
  String get recipientAddress => 'Mottagaradress';

  @override
  String get variation => 'Variation';

  @override
  String get chatWithSupport => 'Chatta med support';

  @override
  String get id => 'ID';

  @override
  String get from => 'Från';

  @override
  String get to => 'Till';

  @override
  String get paymentMethod => 'Betalningsmetod';

  @override
  String get provider => 'Leverantör';

  @override
  String get sync => 'Synka';

  @override
  String get min => 'Min';

  @override
  String get max => 'Max';

  @override
  String get amountUseMaximum => 'Använd maximum';

  @override
  String get serviceFee2 => 'Serviceavgift';

  @override
  String get backupCompleted => 'Säkerhetskopiering klar';

  @override
  String get waitingForDeposit => 'Väntar på insättning';

  @override
  String get refundInProgress => 'Återbetalning pågår';

  @override
  String get shift => 'Shift';

  @override
  String get expiresAt => 'Går ut';

  @override
  String get coin => 'Mynt';

  @override
  String get network => 'Nätverk';

  @override
  String get address => 'Adress';

  @override
  String get memo => 'Memo';

  @override
  String get networkFeeUsd => 'Nätverksavgift USD';

  @override
  String get save => 'Spara';

  @override
  String get copiedToClipboard => 'Kopierad till urklipp';

  @override
  String get expired => 'Utgången';

  @override
  String get receiveAddress => 'Mottagningsadress';

  @override
  String get mandatory => '(Obligatoriskt)';

  @override
  String get refreshing => 'Uppdaterar';

  @override
  String get release => 'Släpp';

  @override
  String get insufficientBalance => 'Otillräckligt saldo';

  @override
  String get welcomeBack => 'Välkommen tillbaka';

  @override
  String get forgotPin2 => 'Glömt PIN?';

  @override
  String get biometricUnlock => 'Biometrisk upplåsning';

  @override
  String get createAPin => 'Skapa en PIN';

  @override
  String get confirmYourPin => 'Bekräfta din PIN';

  @override
  String get depositAddress => 'Insättningsadress';

  @override
  String get rate => 'Kurs';

  @override
  String get marketData => 'Marknadsdata';

  @override
  String get swapInitiated => 'Växling startad';

  @override
  String get reverse => 'Omvänd';

  @override
  String get refunded => 'Återbetald';

  @override
  String get comment => 'Kommentar';

  @override
  String get pleaseEnterAValidAmount => 'Ange ett giltigt belopp';

  @override
  String get usernameUpdatedSuccessfully => 'Användarnamnet har uppdaterats!';

  @override
  String get editUsername => 'Redigera användarnamn';

  @override
  String get editLightningAddress => 'Redigera Lightning-adress';

  @override
  String get pleaseEnterAUsername => 'Ange ett användarnamn.';

  @override
  String get saveChanges => 'Spara ändringar';

  @override
  String get usernameAlreadyExists => 'Användarnamnet finns redan';

  @override
  String get anErrorOccurredPleaseTryAgain => 'Ett fel uppstod. Försök igen.';

  @override
  String get paymentPending => 'Betalning väntar';

  @override
  String get expires => 'Går ut';

  @override
  String get description => 'Beskrivning';

  @override
  String get onChainTxid => 'On-chain-TXID';

  @override
  String get paymentHash => 'Betalningshash';

  @override
  String get sendTx => 'Skicka';

  @override
  String get verifyBackup => 'Verifiera säkerhetskopia';

  @override
  String get slow => 'Långsam';

  @override
  String get fast => 'Snabb';

  @override
  String get edit => 'Redigera';

  @override
  String get transactionIdCopied => 'Transaktions-ID kopierat';

  @override
  String get quoting => 'Hämtar pris';

  @override
  String get valuation => 'Värdering';

  @override
  String get allocation => 'Allokering';

  @override
  String get checking => 'Kontrollerar...';

  @override
  String get comingSoon2 => 'Kommer snart';

  @override
  String get sendTo => 'Skicka till';

  @override
  String get quoteExpired => 'Offerten har gått ut';

  @override
  String get account => 'Konto';

  @override
  String get actionRequired => 'Åtgärd krävs';

  @override
  String get activeWallet => 'Aktiv plånbok';

  @override
  String get activity => 'Aktivitet';

  @override
  String get addressCopied => 'Adress kopierad';

  @override
  String get addressMismatchTheAddressOnYourJadeDoesNotMatch =>
      'Adressfel! Adressen på din Jade matchar inte.';

  @override
  String get addressMismatchTheAddressOnYourLedgerDoesNotMatch =>
      'Adressfel! Adressen på din Ledger matchar inte.';

  @override
  String get addressVerifiedOnJade => 'Adress verifierad på Jade';

  @override
  String get addressVerifiedOnLedger => 'Adress verifierad på Ledger';

  @override
  String get afterYourDeviceSignsTheTransactionScanTheSignedQrCodeItDisplays =>
      'När din enhet har signerat transaktionen, skanna den signerade QR-koden den visar.';

  @override
  String get appPin => 'App-PIN';

  @override
  String get appearance => 'Utseende';

  @override
  String get available => 'Tillgängligt';

  @override
  String get avg => 'Snitt';

  @override
  String get btc => 'BTC';

  @override
  String get back => 'Tillbaka';

  @override
  String get bitcoinAddress => 'Bitcoin-adress';

  @override
  String get bitcoinNetwork => 'Bitcoin-nätverk';

  @override
  String get bitcoinLightningSpark => 'Bitcoin, Lightning & Spark';

  @override
  String get blockHeight => 'Blockhöjd';

  @override
  String get buys => 'Köp';

  @override
  String get changeUnlockCode => 'Ändra upplåsningskod';

  @override
  String get chooseWhichWalletsToIncludeInTheReport =>
      'Välj vilka plånböcker som ska inkluderas i rapporten.';

  @override
  String get claimDeposit => 'Hämta insättning';

  @override
  String get clear => 'Rensa';

  @override
  String get confirmClaim => 'Bekräfta hämtning';

  @override
  String get connectSign => 'Anslut & signera';

  @override
  String get continueLabel => 'Fortsätt';

  @override
  String get createdAt => 'Skapad';

  @override
  String get creatingWallet => 'Skapar plånbok...';

  @override
  String get currentWallet => 'Nuvarande plånbok';

  @override
  String get darkMode => 'Mörkt läge';

  @override
  String get deselectAll => 'Avmarkera alla';

  @override
  String get destinationNetwork => 'Destinationsnätverk';

  @override
  String get displayCurrency => 'Visningsvaluta';

  @override
  String get electrumNode => 'Bitcoin-server';

  @override
  String get encrypted => 'Krypterad';

  @override
  String get ensureTheNodeIsActiveIncorrectNodesMayShowIncorrectBalances =>
      'Säkerställ att noden är aktiv. Felaktiga noder kan visa felaktiga saldon.';

  @override
  String get enterAmount => 'Ange ett belopp.';

  @override
  String enterAAssetCodeAddress(String assetCode) {
    return 'Ange en $assetCode-adress';
  }

  @override
  String get enterYourPinOnTheJadeDevice => 'Ange din PIN på Jade-enheten...';

  @override
  String get errorLoadingUtxos => 'Kunde inte ladda mynt';

  @override
  String get errorLoadingData => 'Kunde inte ladda data';

  @override
  String get errorLoadingPriceData => 'Kunde inte ladda prisdata';

  @override
  String get export => 'Exportera';

  @override
  String get exportPeriod => 'Period';

  @override
  String get exportPeriodAllTime => 'All tid';

  @override
  String get exportPeriodThisYear => 'I år';

  @override
  String get exportPeriodLastYear => 'Förra året';

  @override
  String get exportPeriodLast90Days => 'Senaste 90 dagarna';

  @override
  String get exportOrientationOnly =>
      'Den här rapporten är endast för personlig översikt. Den är inget skattedokument och kan vara ofullständig eller felaktig.';

  @override
  String get exportActivitySubtitle =>
      'PDF-rapport eller CSV-kalkylblad med aktivitet från din plånbok, Investera och Prognoser';

  @override
  String get exportTransactionsSheetTitle => 'Exportera transaktioner';

  @override
  String get exported => 'Exporterad';

  @override
  String get failedToGetAddress => 'Kunde inte hämta adressen';

  @override
  String get failedToLoadUtxos => 'Kunde inte ladda mynt';

  @override
  String get fasterIsMoreExpensiveSlowerIsCheaperButTakesLonger =>
      'Snabbare är dyrare, långsammare är billigare men tar längre tid.';

  @override
  String get feeRate2 => 'Avgiftssats';

  @override
  String get hlMarketInvestCta => 'Investera';

  @override
  String get financials => 'Ekonomi';

  @override
  String get createAccount => 'Skapa konto';

  @override
  String get startTaglineLead => 'Förändring börjar med ';

  @override
  String get startTaglineAccent => 'dig.';

  @override
  String get goBack => 'Gå tillbaka';

  @override
  String get gotIt => 'Förstått';

  @override
  String get howItWorks2 => 'Hur det fungerar';

  @override
  String get importSignedFile => 'Importera signerad fil';

  @override
  String get importTheSignedFileBackFromYourSdCard =>
      'Importera den signerade filen tillbaka från ditt SD-kort.';

  @override
  String get incorrectPin => 'Felaktig PIN';

  @override
  String get inputsOutputs => 'Ingångar / Utgångar';

  @override
  String get insufficientBalanceForFees => 'Otillräckligt saldo för avgifter';

  @override
  String get invalidAddressOrAmount => 'Ogiltig adress eller belopp';

  @override
  String get liquidity => 'LIKVIDITET';

  @override
  String get lastUpdated => 'Senast uppdaterad';

  @override
  String get lastAttemptWalletWillBeErased =>
      'Sista försöket. Plånboken raderas.';

  @override
  String get lightMode => 'Ljust läge';

  @override
  String get lightningBitcoin => 'Lightning Bitcoin';

  @override
  String get loadTheFileOnYourSigningDeviceAndApproveTheTransaction =>
      'Ladda filen på din signeringsenhet och godkänn transaktionen.';

  @override
  String get mustBe6Digits => 'Måste vara 6 siffror';

  @override
  String get netFlow => 'Nettoflöde';

  @override
  String get networkSpeed => 'Nätverkshastighet';

  @override
  String get feeEstimateUnavailable =>
      'Avgiftsuppskattning saknas. Försök igen eller ange en egen avgift.';

  @override
  String get feeRatesStale =>
      'Aktuella avgiftsnivåer är inte tillgängliga just nu. Det här är nyliga uppskattningar.';

  @override
  String feeSpeedTimeRate(String time, String rate) {
    return '$time  ·  $rate sat/vB';
  }

  @override
  String get advanced => 'Avancerat';

  @override
  String customFeeActive(String rate) {
    return 'Egen avgift: $rate sat/vB';
  }

  @override
  String coinSelectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mynt valda',
      one: '1 mynt valt',
    );
    return '$_temp0';
  }

  @override
  String get coinSelectionToSend => 'Att skicka';

  @override
  String get coinSelectionEstimatedFee => 'Uppskattad avgift';

  @override
  String get coinSelectionEnough =>
      'Räcker för betalningen och nätverksavgiften.';

  @override
  String get coinSelectionNotEnough => 'Inte tillräckligt än. Välj fler mynt.';

  @override
  String get coinSelectionAutomaticHint =>
      'Automatiskt val väljer mynten åt dig.';

  @override
  String get coinSelectionDrainHint => 'Varje valt mynt skickas i sin helhet.';

  @override
  String get noUtxosAvailable => 'Inga mynt tillgängliga';

  @override
  String get noActiveWalletFound => 'Ingen aktiv plånbok hittades.';

  @override
  String get noPriceDataForThisRange => 'Inga prisdata för detta intervall';

  @override
  String get noResults => 'Inga resultat';

  @override
  String get noTransactionSelected => 'Ingen transaktion vald';

  @override
  String get noTransactionsToExport => 'Inga transaktioner att exportera';

  @override
  String get noWalletSelected => 'Ingen plånbok vald';

  @override
  String get nodeId => 'Nod-ID';

  @override
  String get notAvailable => 'Inte tillgänglig';

  @override
  String get onlyLowercaseLettersNumbersAndAreAllowed2 =>
      'Endast gemener, siffror och \"._-\" är tillåtna.';

  @override
  String get out => 'Ut';

  @override
  String get overview => 'Översikt';

  @override
  String get pasteSignedTransactionHere =>
      'Klistra in signerad transaktion här...';

  @override
  String get pasteTheSignedTransactionBelowAndSubmit =>
      'Klistra in den signerade transaktionen nedan och skicka.';

  @override
  String get pleaseEnterAWalletName => 'Ange ett plånboksnamn';

  @override
  String get pleaseEnterAnAddress => 'Ange en adress.';

  @override
  String get pleaseSetUpYourPinFirst => 'Ställ in din PIN först';

  @override
  String get popular => 'Populärt';

  @override
  String get preferences => 'Inställningar';

  @override
  String get preimage => 'Preimage';

  @override
  String get private => 'Privat';

  @override
  String get receiveBitcoin => 'Ta emot Bitcoin';

  @override
  String get refunding => 'Återbetalar';

  @override
  String get refundingDeposit => 'Återbetalar insättning';

  @override
  String get rename => 'Byt namn';

  @override
  String get renameWallet => 'Byt namn på plånbok';

  @override
  String get requirements => 'Krav:';

  @override
  String get scan => 'Skanna';

  @override
  String get scanSignedQr => 'Skanna signerad QR';

  @override
  String get seeAll => 'Se alla';

  @override
  String get selectAll => 'Välj alla';

  @override
  String get selectADateRange => 'Välj ett datumintervall.';

  @override
  String get selectTheCorrectWordForEachPosition2 =>
      'Välj rätt ord för varje position';

  @override
  String get sells => 'Försäljningar';

  @override
  String get signedTransactionDoesNotMatchOriginalBroadcastAborted =>
      'Den signerade transaktionen matchar inte originalet. Sändning avbruten av säkerhetsskäl.';

  @override
  String get showThisQrCodeToYourSigningDeviceAndLetItScanAllFrames =>
      'Visa denna QR-kod för din signeringsenhet och låt den skanna alla ramar.';

  @override
  String get signTheTransactionWithYourExternalToolOrDevice =>
      'Signera transaktionen med ditt externa verktyg eller enhet.';

  @override
  String get sparkTransfer => 'Spark-överföring';

  @override
  String get split => 'Dela';

  @override
  String get tapBelowToConnectYouLlBePromptedToOpenTheBitcoinAppIfNeeded =>
      'Tryck nedan för att ansluta. Du blir ombedd att öppna Bitcoin-appen vid behov.';

  @override
  String get technicalDetails => 'Tekniska detaljer';

  @override
  String get timestamp => 'Tidsstämpel';

  @override
  String get total => 'Totalt';

  @override
  String get totalFee => 'Total avgift';

  @override
  String hlYieldAvailableLine(String amount) {
    return '$amount tillgängligt';
  }

  @override
  String get trackAddress => 'Spåra adress';

  @override
  String get trading => 'Investera';

  @override
  String get turnOnYourJadeAndEnableBluetooth =>
      'Slå på din Jade och aktivera Bluetooth.';

  @override
  String get txId => 'Tx-ID';

  @override
  String get unclaimedDeposit => 'Ohämtad insättning';

  @override
  String get verifyYourBackup => 'Verifiera din säkerhetskopia';

  @override
  String get verifyOnJade => 'Verifiera på Jade';

  @override
  String get verifyOnLedger => 'Verifiera på Ledger';

  @override
  String get verifying => 'Verifierar...';

  @override
  String get viewInMempool => 'Visa i Mempool';

  @override
  String get viewOnSparkScan => 'Visa på Spark Scan';

  @override
  String get volume => 'Volym';

  @override
  String get vout => 'Vout';

  @override
  String get walletCreated => 'Plånbok skapad';

  @override
  String get walletName => 'Plånboksnamn';

  @override
  String get watchOnly => 'Bevakning';

  @override
  String get withdraw => 'Ta ut';

  @override
  String get youReceive => 'Du tar emot';

  @override
  String get youSend => 'Du skickar';

  @override
  String get k10Min => '~10 min';

  @override
  String get k30Min => '~30 min';

  @override
  String get k60Min => '~60 min';

  @override
  String get predictions => 'Prognoser';

  @override
  String get enterPinToContinue => 'Ange PIN för att fortsätta';

  @override
  String get verifyYourIdentity => 'Verifiera din identitet';

  @override
  String get restoreSecretsTitle =>
      'Återställ dina plånböcker på den här telefonen';

  @override
  String get restoreSecretsBody =>
      'För din säkerhet stannar din plånboksnyckel kvar på din gamla telefon, så den flyttades inte med dina data. Återställ varje plånbok för att fortsätta här.';

  @override
  String get restoreNeedsRecovery => 'Behöver återställas';

  @override
  String get restoreWalletRestored => 'Återställd';

  @override
  String get restoreEnterPhrase => 'Ange återställningsfras';

  @override
  String restorePhraseMatch(String walletName) {
    return 'Orden matchar $walletName.';
  }

  @override
  String get restorePhraseMismatch =>
      'Orden tillhör en annan plånbok. Kontrollera dem och försök igen.';

  @override
  String restorePhraseUnverified(String walletName, String amount) {
    return '$walletName har ingen sparad kontroll. Orden innehåller $amount på Bitcoin-nätverket. Använda dem för den här plånboken?';
  }

  @override
  String get restoreBalanceUnknown => 'ett okänt belopp';

  @override
  String get restoreAddAsNewWallet => 'Lägg till som ny plånbok';

  @override
  String get restoreUseLegacyCopy => 'Använd sparad återställningskopia';

  @override
  String restoreUsePasskey(String account) {
    return 'Använd ditt $account';
  }

  @override
  String restorePasskeyFailed(String account) {
    return 'Kute kunde inte återställa plånboken med ditt $account. Försök igen.';
  }

  @override
  String get restoreUsePhraseInstead => 'Använd dina 12 ord i stället';

  @override
  String get restoreStartFresh => 'Börja om';

  @override
  String restoreStartFreshConfirm(String word) {
    return 'Skriv $word för att ta bort alla plånböcker från den här telefonen.';
  }

  @override
  String get restoreStartFreshWord => 'RADERA';

  @override
  String get restoreWalletsAction => 'Återställ plånböcker';

  @override
  String get seedUnavailableBanner =>
      'Den här plånboken behöver återställas på den här telefonen.';

  @override
  String get seedUnavailableAction => 'Återställ';

  @override
  String get storageUnavailableTitle =>
      'Kute kommer inte åt telefonens säkra lagring just nu.';

  @override
  String get storageUnavailableBody =>
      'Dina plånböcker är säkra. Försök igen om en stund.';

  @override
  String get storageUnavailableRetry => 'Försök igen';

  @override
  String get pinSheetLocked =>
      'För många felaktiga PIN-försök. Kute är låst tills vidare.';

  @override
  String get changePinBlocked =>
      'Kute kan inte ändra din PIN medan en plånbok inte kan läsas. Försök igen senare.';

  @override
  String get backupDoneDeviceBound =>
      'Med dina 12 ord återställer du plånboken på en ny telefon. Telefonbackuper och överföringar tar inte med din plånboksnyckel.';

  @override
  String get walletsShowQr => 'Visa QR-kod';

  @override
  String get seedHiddenWhileRecording =>
      'Din återställningsfras döljs medan skärmen spelas in.';

  @override
  String get seedScreenshotWarning =>
      'Du tog en skärmbild av din återställningsfras. Radera den från dina bilder för att hålla plånboken säker.';

  @override
  String lockedForTime(String time) {
    return 'Låst i $time';
  }

  @override
  String get customFee => 'Anpassad avgift';

  @override
  String get setLabel => 'Ställ in';

  @override
  String get standard => 'Standard';

  @override
  String get sendRouteDetails => 'Ruttdetaljer';

  @override
  String get sendRouteDetailsSubtitle =>
      'Vem som flyttar pengarna och vart de går';

  @override
  String sendAssetOnNetwork(String asset, String network) {
    return '$asset på $network';
  }

  @override
  String get sendWhichNetworkIsThisAddressOn =>
      'Vilket nätverk är adressen på?';

  @override
  String get sendTapToChoose => 'Tryck för att välja';

  @override
  String get sendThisWalletCanOnlySendBitcoin =>
      'Den här plånboken kan bara skicka Bitcoin.';

  @override
  String get sendWhereTo => 'Vart?';

  @override
  String sendNetworkFeeFor(String speed) {
    return 'Nätverksavgift: $speed';
  }

  @override
  String get scanOnlyFromSpendingWallet =>
      'Den här koden kan bara betalas från din vardagsplånbok.';

  @override
  String get scanAddressOnAnotherNetwork =>
      'Adressen är på ett annat nätverk. Välj vilket i nästa steg.';

  @override
  String get hwUnsignedTransactionCopied => 'Osignerad transaktion kopierad';

  @override
  String get hwApproveOnLedger => 'Godkänn på din Ledger';

  @override
  String get hwApproveOnJade => 'Godkänn på din Jade';

  @override
  String get hwOtherWaysToSign => 'Andra sätt att signera';

  @override
  String get hwExportUnsignedTransactionStep =>
      'Spara den osignerade transaktionsfilen på ditt SD-kort eller enhetens lagring.';

  @override
  String get hwSaveUnsignedTransaction => 'Spara osignerad transaktion';

  @override
  String get hwCopyUnsignedTransactionStep =>
      'Kopiera den osignerade transaktionen och klistra in den i ditt signeringsverktyg.';

  @override
  String get hwCopyUnsignedTransaction => 'Kopiera osignerad transaktion';

  @override
  String get hwNerdFormat => 'Format';

  @override
  String get hwNerdSize => 'Storlek';

  @override
  String hwNerdBytes(String count) {
    return '$count byte';
  }

  @override
  String get hwNerdFingerprint => 'Plånbokens fingeravtryck';

  @override
  String get hwNerdUnsignedTransaction => 'Osignerad transaktion';

  @override
  String get qrHavingTroubleScanning => 'Problem att skanna?';

  @override
  String get qrCouldNotBuild => 'Kunde inte skapa QR-koden för transaktionen.';

  @override
  String qrTooLargeSwitchAnimated(String count) {
    return 'Transaktionen är för stor för en enda QR-kod. Byt till Animerad så skannar din signeringsenhet alla $count bildrutor själv.';
  }

  @override
  String get qrTooLargeUseAnimated =>
      'Transaktionen är för stor för en enda QR-kod. Använd Animerad i stället.';

  @override
  String get sendApproveOnYourDeviceNext =>
      'Du godkänner den på din enhet i nästa steg';

  @override
  String get sendPreparingTransaction => 'Förbereder transaktionen…';

  @override
  String get sendDetectedLightningPayment => 'Lightning-betalning';

  @override
  String get sendDetectedLightningAddress => 'Lightning-adress';

  @override
  String get sendVerifiedByBranta => 'Verifierad av Branta';

  @override
  String get sendBrantaTampered =>
      'Branta säger att den här adressen har bytts ut. Kontrollera den med mottagaren innan du skickar.';

  @override
  String get sendDetectedBitcoinAddress => 'Bitcoin-adress';

  @override
  String get sendDetectedSpendingWalletAddress => 'Vardagsplånbokens adress';

  @override
  String get sendDetectedEthereumStyleAddress => 'Adress i Ethereum-format';

  @override
  String get sendDetectedSolanaAddress => 'Solana-adress';

  @override
  String walletImportedWithOthers(String wallet) {
    return '$wallet visas nu med dina andra plånböcker.';
  }

  @override
  String get sendCouldNotSend =>
      'Kunde inte skicka. Inget lämnade din plånbok.';

  @override
  String get sendCouldNotComplete =>
      'Kunde inte slutföra överföringen. Kolla din aktivitet innan du försöker igen.';

  @override
  String get sendCouldNotEstimateFee =>
      'Kunde inte uppskatta avgiften. Försök igen.';

  @override
  String get sendCouldNotPrepare =>
      'Kunde inte förbereda betalningen. Kontrollera belopp och adress och försök sedan igen.';

  @override
  String get scanCouldNotRead => 'Kunde inte läsa koden. Försök igen.';

  @override
  String get scanSecretRefused =>
      'Den här koden ser ut som en återställningsfras eller privat nyckel, inte en adress. Håll den privat.';

  @override
  String get walletImportCouldNotImport =>
      'Kunde inte importera plånboken. Försök igen.';

  @override
  String get receiveWithdrawalCouldNotClaim =>
      'Kunde inte hämta uttaget. Försök igen.';

  @override
  String get hwCouldNotReadSignedFile =>
      'Kunde inte läsa filen. Välj den signerade transaktionsfilen och försök igen.';

  @override
  String get hwCouldNotSignWithJade =>
      'Kunde inte signera med din Jade. Kontrollera enheten och försök igen.';

  @override
  String get jadeErrorWrongDevice =>
      'Den här Jade är inte den som är parkopplad med plånboken. Inget signerades. Anslut den parkopplade Jade, eller parkoppla den här genom att uppdatera plånbokens master fingerprint.';

  @override
  String get medium => 'Medel';

  @override
  String get claimFeeWarning =>
      'Avgiften är mer än hälften av insättningsvärdet';

  @override
  String get claimFeeExceedsDeposit => 'Avgiften överstiger insättningsvärdet';

  @override
  String get btcUsd => 'BTC/USD';

  @override
  String get longLabel => 'Long';

  @override
  String get shortLabel => 'Short';

  @override
  String get upLabel => 'Upp';

  @override
  String get downLabel => 'Ner';

  @override
  String get backUpBannerTitle => 'Säkerhetskopiera din plånbok';

  @override
  String get backUpBannerSubtitle => 'Om du skulle tappa bort telefonen';

  @override
  String get backUpBannerAction => 'Säkerhetskopiera';

  @override
  String get cancelOrder => 'Avbryt order';

  @override
  String get requestRefund => 'Begär återbetalning';

  @override
  String get unspent => 'OANVÄND';

  @override
  String get scanQrCode => 'Skanna QR-kod';

  @override
  String get importFile => 'Importera fil';

  @override
  String get confirmImport => 'Bekräfta import';

  @override
  String get openBitcoinApp => 'Öppna Bitcoin-appen';

  @override
  String get addWallet => 'Lägg till konto';

  @override
  String get recoveryPhrase => 'Återställningsfras';

  @override
  String get qrError => 'QR-fel';

  @override
  String get satVb => 'sat/vB';

  @override
  String get method => 'Metod';

  @override
  String get payout => 'Utbetalning';

  @override
  String get maxSlippage => 'Max slippage';

  @override
  String get tapToRetry => 'Tryck för att försöka igen';

  @override
  String get resolved => 'Avgjord';

  @override
  String get bid => 'Köp';

  @override
  String get ask => 'Sälj';

  @override
  String feeAmountSats(String fee) {
    return '$fee sats';
  }

  @override
  String errorMessage(String err) {
    return 'Fel: $err';
  }

  @override
  String get ledgerBitcoinAppNotOpenMessage =>
      'Din Ledger är ansluten, men Bitcoin-appen är inte öppen än.\\n\\nÖppna Bitcoin-appen på din Ledger och tryck sedan på Försök igen.';

  @override
  String get selectWalletType => 'Välj plånbokstyp';

  @override
  String get chooseDeviceForXpub => 'Välj enheten som genererade denna xpub';

  @override
  String connectViaBluetooth(String device) {
    return 'Anslut till $device via Bluetooth';
  }

  @override
  String get scanBitcoinAddressQr => 'Skanna QR-koden för en Bitcoin-adress';

  @override
  String get findBitcoinAddressToTrack =>
      'Hitta Bitcoin-adressen du vill spåra.';

  @override
  String get tapToScanQrCode => 'Tryck nedan för att skanna QR-koden.';

  @override
  String get pasteBitcoinAddressFromClipboard =>
      'Klistra in en Bitcoin-adress från urklipp';

  @override
  String get searchPredictions => 'Sök prognoser...';

  @override
  String get labelOptional => 'Etikett (valfritt)';

  @override
  String get bluetooth => 'Bluetooth';

  @override
  String get connectJade => 'Anslut Jade';

  @override
  String get connectLedger => 'Anslut Ledger';

  @override
  String get target => 'Mål';

  @override
  String get attention => 'Observera';

  @override
  String get sdCard => 'SD-kort';

  @override
  String get utxoDust => 'Damm';

  @override
  String get coinMapAgeTitle => 'Ålder';

  @override
  String get coinMapAgeDay => 'Under en dag';

  @override
  String get coinMapAgeMonth => 'Under en månad';

  @override
  String get coinMapAgeYear => 'Under ett år';

  @override
  String get coinMapAgeOlder => 'Över ett år';

  @override
  String coinMapDustLegend(String sats) {
    return 'Damm under $sats sats';
  }

  @override
  String get coinMapDustCoins => 'Dammynt';

  @override
  String get coinMapSmallCoins => 'Mindre mynt';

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
    return '$count mån';
  }

  @override
  String coinMapAgeShortYears(int count) {
    return '$count år';
  }

  @override
  String get pinsDoNotMatchRetry => 'Det matchade inte. Ange den igen.';

  @override
  String get referrerFriendInvitedYou => 'En vän bjöd in dig';

  @override
  String accountInviteMoreForRate(int count, String rate) {
    return 'Bjud in $count vänner till för att tjäna $rate %';
  }

  @override
  String get restoreReconnectDeviceRow => 'Anslut din enhet igen';

  @override
  String get restoreAddAddressAgainRow => 'Lägg till adressen igen';

  @override
  String get restoreImportWalletAgainRow => 'Importera plånboken igen';

  @override
  String removeWalletTitle(String name) {
    return 'Ta bort $name från den här telefonen?';
  }

  @override
  String get removeWalletHardwareBody =>
      'Dina bitcoin stannar på din enhet. Du kan lägga till den igen när som helst.';

  @override
  String get removeWalletViewOnlyBody =>
      'Kute slutar visa den här plånboken. Inget spenderas eller flyttas.';

  @override
  String get removeWalletTrackedBody =>
      'Kute slutar bevaka den här adressen. Inget spenderas eller flyttas.';

  @override
  String get removeWalletHotBody =>
      'Du kan bara få tillbaka den med dess återställningsfras. Se till att du har den nedskriven.';

  @override
  String get removeWalletPasskeyBody =>
      'Du kan lägga tillbaka den senare med kontot du skapade den med.';

  @override
  String get removeWalletAction => 'Ta bort';

  @override
  String get forgotPinTitle => 'Glömt din PIN?';

  @override
  String get forgotPinBody =>
      'Lägg tillbaka den med din passkey eller dina 12 ord.';

  @override
  String get forgotPinAction => 'Ta bort och börja om';

  @override
  String get walletTypeHardware => 'Hårdvaruplånbok';

  @override
  String get walletTypeViewOnly => 'Endast visning';

  @override
  String get walletTypeTracked => 'Bevakad adress';

  @override
  String get walletTypeBitcoin => 'Bitcoin-plånbok';

  @override
  String get walletTypeKute => 'Kute-plånbok';

  @override
  String get walletPublicKey => 'Plånbokens publika nyckel';

  @override
  String get walletPublicKeyShowFull => 'Visa hela nyckeln';

  @override
  String get sparkRecoveryNote =>
      'Spark är ett snabbt lager ovanpå Bitcoin där Kute håller ditt saldo. Bara du styr det. En vanlig Bitcoin-plånbok visar inte saldot med de här orden. Återställ dem i en plånbok som stöder Spark, till exempel Kute, Wallet of Satoshi eller Glow från Breez.';

  @override
  String get walletsNeverShareWordsPlain =>
      'Dela aldrig de här orden. Alla som har dem kan ta allt i den här plånboken.';

  @override
  String get viewOnlyWalletTitle => 'Plånbok för endast visning';

  @override
  String get seedWordsViewOnlyNote =>
      'Den här plånboken är endast för visning. Dess nycklar finns inte på den här telefonen, så det finns ingen återställningsfras att visa.';

  @override
  String get exportCollectingActivity => 'Samlar in din aktivitet';

  @override
  String get exportBuildingReport => 'Skapar din rapport';

  @override
  String get exportFormatPdf => 'PDF';

  @override
  String get exportFormatCsv => 'CSV';

  @override
  String get settingsAdvancedSubtitle => 'Supportinfo och tekniska alternativ';

  @override
  String get settingsServerDefault => 'Standard';

  @override
  String get settingsServerCustom => 'Egen';

  @override
  String get settingsServerCustomSubtitle => 'Din egen server';

  @override
  String get settingsMoreServers => 'Fler servrar';

  @override
  String get settingsServerAddress => 'Serveradress';

  @override
  String get settingsServerAddressExample =>
      'Till exempel electrum.example.com:50002';

  @override
  String get settingsServerFormatError =>
      'Ange en serveradress som electrum.example.com:50002 eller en https-adress.';

  @override
  String get importScanQrDescription =>
      'Skanna QR-koden som visas på din enhet';

  @override
  String get importFileDescription => 'Ladda filen som din enhet exporterade';

  @override
  String get importPasteDescription => 'Klistra in nyckeln här';

  @override
  String get importPasteHint => 'Klistra in den publika nyckeln från din enhet';

  @override
  String get importKeyLooksGood => 'Ser bra ut';

  @override
  String get importCustomPath => 'Egen';

  @override
  String get importWhereIsQr => 'Var hittar jag QR-koden?';

  @override
  String get scannerKeepInFrame => 'Håll koden inom ramen';

  @override
  String get trackAddressPasteHint => 'Klistra in en Bitcoin-adress';

  @override
  String get trackAddressWatchOnlyNote =>
      'Du kan bevaka den här adressen, men du kan inte skicka från den.';

  @override
  String get trackAddressHeroTitle => 'Bevaka en Bitcoin-adress';

  @override
  String get trackAddressHeroSubtitle => 'Se dess saldo och aktivitet i Kute.';

  @override
  String get settingsBackupAndRecovery =>
      'Säkerhetskopiering och återställning';

  @override
  String get settingsBackupAndRecoverySubtitle => 'Visa din återställningsfras';

  @override
  String get recoveryPhraseCopied =>
      'Återställningsfras kopierad. Urklipp rensas om 60 sekunder.';

  @override
  String recoveryPhraseLoadFailed(String walletName) {
    return 'Kunde inte visa återställningsfrasen för $walletName. Försök igen.';
  }

  @override
  String get recoveryPhraseLoadFailedGeneric =>
      'Kunde inte ladda din återställningsfras. Försök igen.';

  @override
  String get enterPinToViewRecoveryPhrase =>
      'Ange din PIN för att visa återställningsfrasen';

  @override
  String get recoveryPhraseInvalid =>
      'Orden bildar inte en giltig återställningsfras. Kontrollera varje ord och försök igen.';

  @override
  String get recoverWithRecoveryPhrase =>
      'Ange din återställningsfras för att få tillbaka din plånbok.';

  @override
  String get recoveryPhraseSectionLabel => 'Återställningsfras';

  @override
  String get recoverChoicePasskeyLookupFailed =>
      'Din plånbok hittades inte. Försök igen eller logga in med dina 12 ord.';

  @override
  String get recoverChoicePasskeyRestoreFailed =>
      'Plånboken kunde inte öppnas. Försök igen eller logga in med dina 12 ord.';

  @override
  String get recoverChoiceNoPasskeyWallet =>
      'Ingen plånbok hittades. Logga in med dina 12 ord i stället.';

  @override
  String passkeyChoiceTitle(String method) {
    return 'Lås upp med $method';
  }

  @override
  String get passkeyChoiceTitleNoBiometrics => 'Konfigurera din plånbok';

  @override
  String passkeyChoiceSubtitle(String method) {
    return 'Kute använder $method för att skydda din plånbok. Det finns inget att skriva ner.';
  }

  @override
  String passkeyChoiceToggle(String method) {
    return 'Använd $method';
  }

  @override
  String passkeyChoiceFooter(String account) {
    return 'Din inloggning sparas med ditt $account. Behåll kontot så kan du komma in igen på en ny telefon.';
  }

  @override
  String get passkeyChoiceAppleAccount => 'Apple-konto';

  @override
  String get passkeyChoiceGoogleAccount => 'Google-konto';

  @override
  String get passkeyChoiceCancelled =>
      'Konfigurationen avbröts. Inget skapades.';

  @override
  String get passkeyBackupSyncing => 'Synkroniserar din säkerhetskopia…';

  @override
  String get passkeyFinishBackupTitle =>
      'Slutför sparandet av den här plånboken';

  @override
  String get passkeyFinishBackupSubtitle =>
      'Sparar namnet, aldrig dina privata nycklar';

  @override
  String get passkeyFinishBackupBody =>
      'Bekräfta med din nyckel för att spara den här plånbokens namn, så att en ny telefon hittar den. Dina privata nycklar delas aldrig.';

  @override
  String get passkeyFinishBackupFailed =>
      'Det gick inte att spara den här plånbokens namn. Kontrollera anslutningen och försök igen.';

  @override
  String get passkeyCreateNewTitle => 'Ingen nyckel hittades';

  @override
  String passkeyCreateNewBody(String method) {
    return 'Inget skapades. Vill du i stället skapa en ny nyckel för den här plånboken med $method?';
  }

  @override
  String get passkeyCreateNewAction => 'Skapa en ny nyckel';

  @override
  String passkeyChoiceFallbackWords(String method) {
    return 'Kunde inte konfigurera $method. Din plånbok skapades med återställningsord i stället.';
  }

  @override
  String get biometricFaceId => 'Face ID';

  @override
  String get biometricTouchId => 'Touch ID';

  @override
  String get biometricFingerprint => 'fingeravtryck';

  @override
  String get biometricFaceUnlock => 'ansiktsupplåsning';

  @override
  String get confirmationAddressTracked => 'Adress tillagd';

  @override
  String get errorCopyCreateWallet =>
      'Kunde inte skapa din plånbok. Försök igen.';

  @override
  String get errorCopySetPin => 'Kunde inte spara din PIN. Försök igen.';

  @override
  String get errorCopyUnlock => 'Kunde inte låsa upp Kute. Försök igen.';

  @override
  String get errorCopyRecoverWallet =>
      'Kunde inte återställa plånboken. Kontrollera orden och försök igen.';

  @override
  String get errorCopyImportWallet =>
      'Kunde inte lägga till plånboken. Försök igen.';

  @override
  String get errorCopyTrackAddress =>
      'Kunde inte lägga till adressen. Försök igen.';

  @override
  String get errorCopyReadFile => 'Kunde inte läsa filen. Försök igen.';

  @override
  String get errorCopyExport => 'Kunde inte skapa din rapport. Försök igen.';

  @override
  String get errorCopyChangePin => 'Kunde inte uppdatera din PIN. Försök igen.';

  @override
  String get restoreWriteFailedPlain =>
      'Kute kunde inte spara plånboken på den här telefonen. Inget raderades. Försök igen.';

  @override
  String get swapRouteTemporarilyUnavailable =>
      'Den här rutten är tillfälligt otillgänglig. Försök igen senare.';

  @override
  String get pleaseSetUpPINFirst => 'Ställ in din PIN först';

  @override
  String connectingToDevice(String device) {
    return 'Ansluter till $device...';
  }

  @override
  String get failedToRetrieveWalletData => 'Kunde inte hämta plånboksdata.';

  @override
  String get enterPINOnJadeDevice => 'Ange din PIN på Jade-enheten...';

  @override
  String get orderCancelled => 'Order avbruten';

  @override
  String get cannotSellTokenUnavailable => 'Kan inte sälja: token-ID saknas';

  @override
  String soldShares(String shares, String outcome) {
    return 'Sålde $shares andelar i $outcome';
  }

  @override
  String get loadingAccount => 'Laddar ditt konto...';

  @override
  String get outcomeNotAvailable => 'Det här utfallet går inte att handla än.';

  @override
  String orderPlaced(String shares, String outcome) {
    return 'Order lagd: $shares andelar i $outcome';
  }

  @override
  String get tradingUnavailableRegion =>
      'Investera är begränsat i den region som din internetanslutning verkar befinna sig i. Om du inte är där, kontrollera dina VPN-inställningar.';

  @override
  String get ohlcOpen => 'Öppning: ';

  @override
  String get ohlcHigh => 'Högsta: ';

  @override
  String get ohlcLow => 'Lägsta: ';

  @override
  String get ohlcClose => 'Stängning: ';

  @override
  String get ok => 'OK';

  @override
  String get betaSurveyTitle => 'Berätta lite om dig';

  @override
  String get betaSurveySubtitle =>
      'Det hjälper oss att anpassa Kute för personer som du. Helt valfritt.';

  @override
  String get betaSurveyGender => 'KÖN';

  @override
  String get betaSurveyMale => 'Man';

  @override
  String get betaSurveyFemale => 'Kvinna';

  @override
  String get betaSurveyAge => 'ÅLDER';

  @override
  String get betaSurveyContinue => 'Fortsätt';

  @override
  String get betaSurveySkip => 'Hoppa över det här steget';

  @override
  String cashAppMinPerOrder(String amount) {
    return 'Minimum är $amount per order.';
  }

  @override
  String cashAppMaxPerOrder(String amount) {
    return 'Maximum är $amount per order.';
  }

  @override
  String get cashAppWaitingPayment => 'Väntar på din betalning';

  @override
  String get cashAppScanInvoice =>
      'Eller skanna fakturan med valfri Lightning-plånbok.';

  @override
  String get cashAppCopyInvoice => 'Kopiera faktura';

  @override
  String get cashAppInvoiceCopied => 'Faktura kopierad';

  @override
  String get cashAppWaitingForApp => 'Väntar på Cash App';

  @override
  String get cashAppOpenAgain => 'Öppna Cash App igen';

  @override
  String get cashAppRefundNote =>
      'Om du redan har betalat återbetalas beloppet.';

  @override
  String get cashAppPaymentWindowEnded => 'Betalningsfönstret har stängt';

  @override
  String get cashAppPaymentWindowEndedChecking =>
      'Betalningsfönstret har stängt. Kontrollerar slutlig status.';

  @override
  String get cashAppCheckStatus => 'Kontrollera status';

  @override
  String get cashAppCreateNewPurchase => 'Skapa nytt köp';

  @override
  String get cashAppPreviousPurchaseTracked =>
      'Det tidigare köpet finns kvar i Aktivitet. En betalning som redan skickats spåras fortfarande.';

  @override
  String get cashAppCancelPurchase => 'Avbryt köp';

  @override
  String get cashAppCancelPurchaseTitle => 'Avbryta det här köpet?';

  @override
  String get cashAppCancelPurchaseBody =>
      'Fakturan tas bort från Aktivitet och inget mer förväntas från den. Avbryt bara om du inte har skickat betalningen i Cash App. En betalning som redan skickats kommer ändå fram.';

  @override
  String get cashAppKeepPurchase => 'Behåll';

  @override
  String get cashAppPurchaseCancelled => 'Köpet avbröts';

  @override
  String get cashAppInvoice => 'Cash App-faktura';

  @override
  String get cashAppBitcoinPurchased => 'Bitcoin köpt';

  @override
  String get cashAppDollarsPurchased => 'Dollar köpta';

  @override
  String coldWalletAddressUnavailable(String name) {
    return 'Kunde inte hämta en mottagningsadress för $name. Försök igen.';
  }

  @override
  String get openCashApp => 'Öppna Cash App';

  @override
  String get purchaseProcessing => 'Bearbetar ditt köp...';

  @override
  String get purchaseFailed => 'Köpet misslyckades';

  @override
  String get tryAgain => 'Försök igen';

  @override
  String get shareLink => 'Dela';

  @override
  String get deletePayLink => 'Radera';

  @override
  String get receiveInto => 'Ta emot till';

  @override
  String get receiveScanOrShareSubtitle =>
      'Skanna eller dela koden för att få betalt.';

  @override
  String get receiveSyncingWalletCaption =>
      'Synkroniserar din plånbok. Adressen visas om en stund.';

  @override
  String get receiveBeneficiary => 'Mottagare';

  @override
  String get receiveFailedToGetRate => 'Kunde inte hämta kursen';

  @override
  String get receiveNetworkErrorTapToRetry =>
      'Nätverksfel. Tryck för att försöka igen.';

  @override
  String get receiveUsdcWalletNotReady =>
      'Ditt Prognoser-konto håller fortfarande på att konfigureras. Försök igen om en stund.';

  @override
  String get receiveConnectionFailed => 'Anslutningen misslyckades.';

  @override
  String get receiveAuthenticationFailed => 'Autentiseringen misslyckades.';

  @override
  String get receiveFailedToVerifyAddressOnJade =>
      'Kunde inte verifiera adressen på Jade.';

  @override
  String get receivePickANewHandle =>
      'Välj ett nytt alias som andra använder för att betala dig.';

  @override
  String get receiveQrFormatUnified => 'Kombinerad';

  @override
  String get receiveQrFormatBitcoinOnly => 'Endast Bitcoin';

  @override
  String get receiveQrFormatLightningOnly => 'Endast Lightning';

  @override
  String get receiveQrCodeLabel => 'QR-kod';

  @override
  String get receiveCopyAndPaste => 'Kopiera och klistra in';

  @override
  String get receiveSigningCancelledOrFailed =>
      'Signeringen avbröts eller misslyckades.';

  @override
  String get receiveVerifyDetailsMatchDevice =>
      'Kontrollera att uppgifterna matchar det som visas på din enhet.';

  @override
  String receiveSendingBitcoinTo(String amount, String unit, String address) {
    return 'Skickar $amount $unit Bitcoin till $address';
  }

  @override
  String get receiveUsingQrPinUnlockJade =>
      'Använder du QR-PIN? Lås upp din Jade här först';

  @override
  String get receiveConnecting => 'Ansluter...';

  @override
  String get receiveVerifyOnJadeScreenBeforeConfirming =>
      'Kontrollera adress och belopp på din Jades skärm innan du bekräftar.';

  @override
  String get receiveVerifyOnLedgerScreenBeforeConfirming =>
      'Kontrollera adress och belopp på din Ledgers skärm innan du bekräftar.';

  @override
  String get receiveWithdrawalNoBalance =>
      'Den här uttagsbegäran har inget tillgängligt saldo.';

  @override
  String get receiveLightningWithdrawal => 'Lightning-uttag';

  @override
  String get receiveWithdrawalLinkAlreadyUsed =>
      'Den här uttagslänken har redan använts.';

  @override
  String get receiveWithdrawalLinkExpired =>
      'Den här uttagslänken har gått ut.';

  @override
  String get receiveWithdrawalServiceUnreachable =>
      'Kunde inte nå uttagstjänsten. Kontrollera din anslutning och försök igen.';

  @override
  String get receiveNoQrCodeFoundInImage => 'Ingen QR-kod hittades i bilden.';

  @override
  String get receiveCameraUnavailable => 'Kameran är inte tillgänglig';

  @override
  String get receiveProcessing => 'Bearbetar...';

  @override
  String get receiveGallery => 'Galleri';

  @override
  String get walletsSpendingAccountSection => 'Vardagskonto';

  @override
  String get walletsHardwareWalletsSection => 'Hårdvaruplånböcker';

  @override
  String get walletsWatchAnAddressSection => 'Bevaka en adress';

  @override
  String get walletsBank => 'Bank';

  @override
  String get walletsBankConnectionsComingSoon =>
      'Bankkopplingar. Kommer snart.';

  @override
  String get walletsExchange => 'Börs';

  @override
  String get walletsExchangeImportComingSoon =>
      'Import från börs. Kommer snart.';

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
    return 'Vi kunde inte ansluta till din $device.';
  }

  @override
  String get walletsConnectionFailed => 'Anslutningen misslyckades';

  @override
  String get walletsAuthenticationFailed => 'Autentiseringen misslyckades';

  @override
  String get walletsJadeUnlockExportXpub =>
      'Lås upp din Jade och gå till Options > Wallet > Export Xpub.';

  @override
  String get walletsUsingQrPinUnlockJade =>
      'Använder du QR-PIN? Lås upp din Jade här först';

  @override
  String get walletsJadeQrAppearScan =>
      'En QR-kod visas på Jades skärm. Tryck nedan för att skanna den.';

  @override
  String walletsNavigateExportXpubQr(String device) {
    return 'Gå till Export Xpub på din $device och visa QR-koden.';
  }

  @override
  String get walletsTapToScanQrFromDevice =>
      'Tryck nedan för att skanna QR-koden från din enhet.';

  @override
  String get walletsTurnOnJadeBluetoothEnabled =>
      'Slå på din Jade och se till att Bluetooth är aktiverat.';

  @override
  String get walletsTapConnectEnterPinJade =>
      'Tryck nedan för att ansluta. Ange din PIN när Jade ber om den.';

  @override
  String get walletsCloseLedgerLiveCompletely =>
      'Stäng Ledger Live helt på din dator och telefon.';

  @override
  String get walletsTurnOnUnlockLedger => 'Slå på och lås upp din Ledger.';

  @override
  String get walletsAdvanced => 'Avancerat';

  @override
  String get walletsAddressType => 'Adresstyp';

  @override
  String get walletsAddressTypeHelper =>
      'De flesta moderna plånböcker använder Native SegWit. Ändra bara om din enhet säger åt dig.';

  @override
  String get walletsDerivationPath => 'Härledningsväg';

  @override
  String get walletsUsingCustomPathWarning =>
      'Använder egen härledningsväg. Se till att den matchar din hårdvaruplånbok.';

  @override
  String get walletsConnect => 'Anslut';

  @override
  String get walletsImportXpubExplainer =>
      'Anslut din enhet för att importera dess publika nyckel. Kute kan visa saldon och ta emot pengar medan dina nycklar stannar på enheten.';

  @override
  String get walletsInvalidKeyHint =>
      'Det här ser inte ut som en giltig publik nyckel än';

  @override
  String get walletsInvalidAddressHint =>
      'Det här ser inte ut som en giltig Bitcoin-adress än';

  @override
  String get walletsOtherWaysToImport => 'Andra sätt att importera';

  @override
  String get walletsFixTurnOnJadeUnlockPin =>
      'Slå på din Jade och lås upp den med din PIN.';

  @override
  String get walletsFixBluetoothOnBothDevices =>
      'Se till att Bluetooth är på för båda enheterna.';

  @override
  String get walletsFixKeepJadeClose => 'Håll Jade nära telefonen.';

  @override
  String get walletsFixCloseLedgerLive =>
      'Stäng Ledger Live på din dator och telefon.';

  @override
  String get walletsFixUnlockLedgerOpenBitcoinApp =>
      'Lås upp din Ledger och öppna Bitcoin-appen.';

  @override
  String get walletsTryAgain => 'Försök igen';

  @override
  String get walletsSupportedModels => 'Modeller som stöds';

  @override
  String walletsExportWalletToFile(String device) {
    return 'Exportera din plånbok till en fil på din $device (SD-kort eller lagring).';
  }

  @override
  String get walletsTapToImportFile => 'Tryck nedan för att importera filen.';

  @override
  String get walletsTrackedAddress => 'Bevakad adress';

  @override
  String get walletsNoRecoveryPhraseStored =>
      'Ingen återställningsfras sparad för den här plånboken.';

  @override
  String get walletsNoAddressStored =>
      'Ingen adress sparad för den här plånboken.';

  @override
  String get walletsSafeToShareViewOnly =>
      'Säker att dela. Den som har den kan se plånbokens saldo och historik men kan inte spendera.';

  @override
  String get walletsNoXpubStored => 'Ingen xpub sparad för den här plånboken.';

  @override
  String get walletsXpubSafeToShare =>
      'Säker att dela med bevakningsappar. Ger ingen åtkomst att spendera.';

  @override
  String get accountName => 'Kontonamn';

  @override
  String get walletsCheckingYourDevice => 'Kontrollerar din enhet…';

  @override
  String get walletsNotAvailableOnDevice =>
      'Inte tillgängligt på den här enheten.';

  @override
  String get walletsNoRecoveryPhraseToManage =>
      'Ingen återställningsfras att hantera.';

  @override
  String get walletsWriteDown12WordsInstead =>
      'Du skriver i stället ner en återställningsfras på 12 ord.';

  @override
  String get walletsShown12WordsWarning =>
      'Du får se en återställningsfras på 12 ord. Den som har den kommer åt din plånbok. Skriv ner den på ett säkert ställe.';

  @override
  String walletsShareCodeEarnDescription(String rate) {
    return 'Dela din kod och tjäna upp till $rate av det Kute tjänar på vänner du bjuder in.';
  }

  @override
  String get walletsShareCodeEarnDescriptionNoRate =>
      'Dela din kod och tjäna en del av det Kute tjänar på vänner du bjuder in.';

  @override
  String walletsShareTextWithLink(String link, String discount) {
    return 'Jag använder Kute. Gå med via min länk och få $discount rabatt på Kutes avgifter: $link';
  }

  @override
  String walletsShareTextWithLinkNoDiscount(String link) {
    return 'Jag använder Kute. Gå med via min länk: $link';
  }

  @override
  String walletsShareTextWithCodeNoDiscount(String code) {
    return 'Jag använder Kute. Gå med med min kod $code.';
  }

  @override
  String walletsShareTextWithCode(String code, String discount) {
    return 'Jag använder Kute. Gå med med min kod $code och få $discount rabatt på Kutes avgifter.';
  }

  @override
  String walletsConfirmFriendInvite(String discount) {
    return 'Bekräfta din väns inbjudan för att få $discount rabatt på Kutes avgifter.';
  }

  @override
  String get walletsConfirmFriendInviteNoDiscount =>
      'Bekräfta din väns inbjudan.';

  @override
  String walletsEnterFriendCodeDescription(String discount) {
    return 'Om en vän bjöd in dig, ange vännens kod för att få $discount rabatt på Kutes avgifter.';
  }

  @override
  String get walletsEnterFriendCodeDescriptionNoDiscount =>
      'Om en vän bjöd in dig, ange vännens kod.';

  @override
  String get accountInviteFriendsEarnShare =>
      'Bjud in vänner och tjäna en del av det Kute tjänar på dem.';

  @override
  String get accountCouldntLoadEarnData =>
      'Kunde inte ladda dina intjäningsdata';

  @override
  String get accountTryAgain => 'Försök igen';

  @override
  String get accountCopyLink => 'Kopiera länk';

  @override
  String get accountLinkCopied => 'Länk kopierad';

  @override
  String get accountCodeCopied => 'Kod kopierad';

  @override
  String accountShareTextWithLink(String link, String discount) {
    return 'Jag använder Kute. Gå med via min länk och få $discount rabatt på Kutes avgifter: $link';
  }

  @override
  String accountShareTextWithCode(String code, String discount) {
    return 'Jag använder Kute. Gå med med min kod $code och få $discount rabatt på Kutes avgifter.';
  }

  @override
  String get accountPendingPayout => 'Väntande utbetalning';

  @override
  String get accountPaidToDate => 'Utbetalt hittills';

  @override
  String get accountEarnings => 'Intjäning';

  @override
  String get accountNotEnoughDataYet => 'Inte tillräckligt med data än';

  @override
  String accountDaysAbbrev(int days) {
    return '$days d';
  }

  @override
  String accountRuleEarningsStep(String rate, int count) {
    return '$rate vid $count vänner';
  }

  @override
  String accountRuleFriendDiscount(String discount) {
    return 'Vänner får $discount rabatt på Kutes avgifter så länge de är med dig.';
  }

  @override
  String referralHeroTitle(String rate) {
    return 'Tjäna $rate av dina vänners avgifter';
  }

  @override
  String referralHeroLine(String discount) {
    return 'De får $discount rabatt på Kutes avgifter';
  }

  @override
  String get referralShareInvite => 'Dela inbjudan';

  @override
  String get referralFriendsJoined => 'Vänner som gått med';

  @override
  String get referralYourRate => 'Din andel';

  @override
  String get referralTopRate => 'Du har den högsta andelen';

  @override
  String referralTierFriends(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vänner',
      one: '1 vän',
    );
    return '$_temp0';
  }

  @override
  String get referralStepShare => 'Dela din länk';

  @override
  String get referralStepShareLine => 'Skicka din länk eller kod till vänner.';

  @override
  String get referralStepJoin => 'De går med och handlar';

  @override
  String referralStepEarn(String rate) {
    return 'Du tjänar $rate av deras avgifter';
  }

  @override
  String get accountPayments => 'Betalningar';

  @override
  String get accountYourFriends => 'Dina vänner';

  @override
  String accountUserNumber(int number) {
    return 'Användare #$number';
  }

  @override
  String get accountGotAFriendsCode => 'Har du en väns kod?';

  @override
  String accountEnterFriendCode(String discount) {
    return 'Ange den för att ge din vän cred och få $discount rabatt på Kutes avgifter.';
  }

  @override
  String get accountEnterFriendCodeNoDiscount =>
      'Ange den för att ge din vän cred.';

  @override
  String get accountCodeHint => 'KOD';

  @override
  String get accountApplyCode => 'Använd kod';

  @override
  String accountCodeApplied(String discount) {
    return 'Koden har använts. Du får nu $discount rabatt på Kutes avgifter.';
  }

  @override
  String get accountCodeAppliedNoDiscount => 'Koden har använts.';

  @override
  String get accountCodeDoesntExist => 'Koden finns inte.';

  @override
  String get accountFriendCodeAlreadySet => 'Du har redan angett en väns kod.';

  @override
  String get accountCodeEntryClosed =>
      'Det går inte att ange kod efter 7 dagar.';

  @override
  String get accountCantUseOwnCode => 'Du kan inte använda din egen kod.';

  @override
  String get accountSomethingWentWrong => 'Något gick fel. Försök igen.';

  @override
  String get accountFollowSystemTheme => 'Följ systemets tema';

  @override
  String get accountThemeMatchesDevice => 'Temat följer din enhet';

  @override
  String get accountPreparingExport => 'Förbereder export...';

  @override
  String accountLoadingWallet(String walletName) {
    return 'Laddar $walletName...';
  }

  @override
  String accountWalletNumber(int number) {
    return 'Plånbok $number';
  }

  @override
  String get accountSats => 'Sats';

  @override
  String accountCouldntReachNode(String input) {
    return 'Kunde inte nå $input. Kontrollera värd och port, eller välj en förinställd server.';
  }

  @override
  String get accountWallet => 'Plånbok';

  @override
  String get accountHardwareWallets => 'Hårdvaruplånböcker';

  @override
  String get accountWatchOnly => 'Endast bevakning';

  @override
  String get accountOpenPositions => 'Öppna positioner';

  @override
  String get accountSpendableBalance => 'Disponibelt saldo';

  @override
  String get betCouldNotLoadTopic =>
      'Kunde inte ladda ämnet. Dra för att försöka igen.';

  @override
  String get betNoOpenMarketsInTopic =>
      'Inga öppna marknader i det här ämnet just nu.';

  @override
  String betMinimumBetIs(String amount) {
    return 'Minimum är $amount.';
  }

  @override
  String get betOrderTypeSpot => 'Spot';

  @override
  String get betOrderTypeLimit => 'Limit';

  @override
  String get betLimitPrice => 'Limitpris';

  @override
  String betMarketPrice(String price) {
    return 'Marknad $price';
  }

  @override
  String get betLimitRestsOnBook =>
      'Kan fyllas direkt till ditt pris eller bättre. Ofyllda andelar ligger kvar i Öppna ordrar tills de fylls eller avbryts.';

  @override
  String betPlaceLimitCta(String price, String amount) {
    return 'Lägg $amount limit på $price';
  }

  @override
  String betPredictSide(String side, String amount) {
    return 'Lägg $amount på $side';
  }

  @override
  String betPredictAmount(String amount) {
    return 'Lägg $amount';
  }

  @override
  String get betPredictionPlaced => 'Prognos lagd';

  @override
  String get betCouldNotPlacePrediction => 'Kunde inte lägga prognosen';

  @override
  String get betFundsSafeRetryOrClose =>
      'Dina pengar är säkra. Försök igen eller stäng. Inget har fastnat.';

  @override
  String get betPlacingOrder => 'Lägger order';

  @override
  String get betSendingBitcoin => 'Skickar bitcoin';

  @override
  String get betContactingPolymarket => 'Kontaktar Polymarket';

  @override
  String get betSwitchToSpendingWallet => 'Byt till din vardagsplånbok';

  @override
  String get betAddSpendingWallet => 'Lägg till en vardagsplånbok';

  @override
  String get betSigningOnlyCantPlaceOrders =>
      'Prognoser läggs från din vardagsplånbok. Ditt nuvarande konto kan bara signera och kan inte lägga ordrar.';

  @override
  String get betNeedSpendingWallet =>
      'Du behöver en vardagsplånbok för att lägga prognoser. Hårdvaru-, bevaknings- och spårade konton kan inte signera ordrar.';

  @override
  String get betSwitchWallet => 'Byt plånbok';

  @override
  String get betCreateSpendingWallet => 'Skapa vardagsplånbok';

  @override
  String betYesPrice(String price) {
    return 'Ja $price';
  }

  @override
  String betNoPrice(String price) {
    return 'Nej $price';
  }

  @override
  String get betPlacingOrderEllipsis => 'Lägger order...';

  @override
  String get betCurrentValue => 'Nuvarande värde';

  @override
  String betPercentChance(String percent) {
    return '$percent % chans';
  }

  @override
  String get betShares => 'Andelar';

  @override
  String get betInvested => 'Investerat';

  @override
  String betEndsDate(String date) {
    return 'Slutar $date';
  }

  @override
  String get betNoHistoryYet => 'Ingen historik än';

  @override
  String get betClosingConditions => 'Avslutningsvillkor';

  @override
  String get betMarketCategory => 'Marknad';

  @override
  String get betLiveUpper => 'LIVE';

  @override
  String get betVersus => 'mot';

  @override
  String get betEndsIn => 'Slutar om';

  @override
  String get betYesChance => 'Chans för Ja';

  @override
  String get betAwaitingLiquidity => 'Inte öppen än';

  @override
  String get betNoPricesYet => 'Inga priser än';

  @override
  String get betTapMarketToPredict =>
      'Tryck på en marknad för att göra en prognos';

  @override
  String get betMarketsSuffix => 'marknader';

  @override
  String get betNo => 'Nej';

  @override
  String get betDraw => 'Oavgjort';

  @override
  String get bet24hVolume => 'Volym 24 h';

  @override
  String get betTotalVolume => 'Total volym';

  @override
  String get betLiquidity => 'Likviditet';

  @override
  String get betMarketInfo => 'Marknadsinfo';

  @override
  String get betLivestream => 'Livesändning';

  @override
  String get betAbout => 'Om';

  @override
  String get betResolution => 'Avgörande';

  @override
  String get betMarketCreated => 'Marknaden skapad';

  @override
  String get betTradingIsOpen => 'Handeln är öppen';

  @override
  String get betTradingActive => 'Handel pågår';

  @override
  String get betBuyAndSellShares => 'Köp och sälj andelar';

  @override
  String get betMarketCloses => 'Marknaden stänger';

  @override
  String get betDateTbd => 'Datum ej fastställt';

  @override
  String get betWinnersPaid => 'Vinnare får 1,00 \$ per andel';

  @override
  String get betGroupMoneyline => 'Vinnare';

  @override
  String get betGroupSpread => 'Handikapp';

  @override
  String get betGroupTotals => 'Över/under';

  @override
  String get betGroupProps => 'Övriga prognoser';

  @override
  String get betGroupOther => 'Övrigt';

  @override
  String betLimitSellPlaced(String price) {
    return 'Limitsälj lagd på $price. Följ ofyllda andelar i Öppna ordrar.';
  }

  @override
  String get betPositionSold => 'Position såld';

  @override
  String get betCouldNotSell => 'Kunde inte sälja';

  @override
  String get betSharesSafeRetryOrClose =>
      'Dina andelar är säkra. Försök igen eller stäng. Inget har fastnat.';

  @override
  String get betSellAt => 'Sälj till';

  @override
  String betSharesCount(String count) {
    return '$count andelar';
  }

  @override
  String betAvgNowPrice(String avg, String now) {
    return 'Snitt $avg  ·  Nu $now';
  }

  @override
  String get betSellingEllipsis => 'Säljer...';

  @override
  String betPlaceLimitAtPrice(String price) {
    return 'Sälj till $price · limit';
  }

  @override
  String get betPlaceLimit => 'Ange limitpris';

  @override
  String get sellNow => 'Sälj nu';

  @override
  String get betPositionCleared => 'Position rensad';

  @override
  String get predictDustSellError =>
      'Ingen köper det här utfallet längre. Det handlas i praktiken till 0 \$, så andelarna kan inte säljas. När marknaden har avgjorts kan du rensa positionen.';

  @override
  String get betAlreadyClaimedRefreshing => 'Redan hämtad. Uppdaterar…';

  @override
  String get betClaimNothingHeld =>
      'Redan såld eller hämtad. Det finns inget kvar att hämta på den här förutsägelsen.';

  @override
  String betClaimResultRecording(String amount) {
    return 'Polymarket registrerar fortfarande resultatet. Dina $amount är redo att hämta om några minuter.';
  }

  @override
  String get betNoPayout => 'Ingen utbetalning';

  @override
  String betClaimAmount(String amount) {
    return 'Hämta $amount';
  }

  @override
  String get betClearPosition => 'Rensa position';

  @override
  String get betOpenOrders => 'Öppna ordrar';

  @override
  String get betLoadingEllipsis => 'Laddar…';

  @override
  String get betNoRestingOrders =>
      'Inga vilande ordrar.\nLimitordrar du lägger visas här.';

  @override
  String get betCouldNotCancel => 'Kunde inte avbryta. Försök igen.';

  @override
  String get betBuyUpper => 'KÖP';

  @override
  String get betSellUpper => 'SÄLJ';

  @override
  String get betOrder => 'Order';

  @override
  String get betLimitPending => 'Limit · väntar';

  @override
  String betExecutesAt(String price) {
    return 'Utförs till $price';
  }

  @override
  String betBuysWhenPriceDrops(String price) {
    return 'Köper när priset sjunker till $price';
  }

  @override
  String betBuysWhenPriceReaches(String price) {
    return 'Köper när priset når $price';
  }

  @override
  String betSellsWhenPriceRises(String price) {
    return 'Säljer när priset stiger till $price';
  }

  @override
  String betSellsWhenPriceReaches(String price) {
    return 'Säljer när priset når $price';
  }

  @override
  String betBuySharesCost(String count, String cost) {
    return 'Köp $count andelar · $cost';
  }

  @override
  String betSellSharesCost(String count, String cost) {
    return 'Sälj $count andelar · $cost';
  }

  @override
  String betPercentFilled(String percent) {
    return '$percent % fyllt, delvis matchad';
  }

  @override
  String get betRestingBuyNote =>
      'Ligger i orderboken. Den syns inte bland dina positioner förrän den fylls.';

  @override
  String get betRestingSellNote =>
      'Ligger i orderboken. Dina andelar hålls kvar tills den fylls.';

  @override
  String get betRoutingToBitcoinWallet => 'Skickar till din Bitcoin-plånbok…';

  @override
  String betEndsCountdown(String time) {
    return 'SLUTAR $time';
  }

  @override
  String get depositToPickerTitle => 'Sätt in till';

  @override
  String get depositPickHowYouWantToPay => 'Välj hur du vill betala.';

  @override
  String get homeNavConversionStarted => 'Växling startad';

  @override
  String get sendBitcoinLightningOrSparkAddressHint =>
      'Bitcoin-, Lightning- eller Spark-adress';

  @override
  String get sendAutoSwapFromBitcoin => 'Från din Bitcoin';

  @override
  String get sendAddressNotIdentified => 'Adressen kunde inte identifieras';

  @override
  String get sendChooseANetworkFromTheSheetToContinue =>
      'Välj ett nätverk i listan för att fortsätta';

  @override
  String get sendOtherCrypto => 'Annan krypto';

  @override
  String sendFeeTimeTotal(String time, String total) {
    return '$time  ·  ₿$total';
  }

  @override
  String get sendWhereShouldTheMoneyLand => 'Vart ska pengarna gå?';

  @override
  String get sendWalletChangedMidPrepare =>
      'Plånboken ändrades under förberedelsen. Tryck på Försök igen för att bygga om mot den aktuella plånboken.';

  @override
  String get sendAmountBelowNetworkMinimumOnChain =>
      'Beloppet är under nätverkets minimum för en on-chain-transaktion. Prova ett större belopp eller välj en lägre avgift.';

  @override
  String get sendNotEnoughBalanceCoverFee =>
      'Saldot räcker inte för beloppet plus nätverksavgiften. Sänk beloppet eller tryck på 100 % för att skicka allt.';

  @override
  String get sendFeeChangedTryAgain =>
      'Nätverksavgiften har ändrats sedan du granskade. Inget lämnade din plånbok. Försök igen för att se det nya beloppet.';

  @override
  String get sendTheDestinationAddressIsInvalid =>
      'Mottagaradressen är ogiltig.';

  @override
  String get sendWalletCantSignLightningDestinationPicker =>
      'Den här plånboken skickar on-chain Bitcoin. Byt till din vardagsplånbok för att betala med Lightning.';

  @override
  String get sendFromPickerTitle => 'Skicka från';

  @override
  String get sendHowMuchBitcoin => 'Hur mycket Bitcoin?';

  @override
  String get sendHowMuch => 'Hur mycket?';

  @override
  String get sendWhereShouldItLand => 'Vart ska det gå?';

  @override
  String get sendReview => 'Granska';

  @override
  String get sendConfirmTheDetails => 'Bekräfta uppgifterna.';

  @override
  String get sendSign => 'Signera';

  @override
  String get sendSignTheTransactionOnYourDevice =>
      'Signera transaktionen på din enhet.';

  @override
  String get sendCalculatingEllipsis => 'Beräknar…';

  @override
  String sendLiveQuoteProvider(String provider) {
    return 'Aktuell offert · $provider';
  }

  @override
  String sendLiveQuoteProviderWithFee(String provider, String fee) {
    return 'Aktuell offert · $provider · $fee avgift';
  }

  @override
  String sendAvailableBalanceSubtitle(String balance) {
    return 'Tillgängligt · $balance';
  }

  @override
  String get sendEstimatedTime => 'Beräknad tid';

  @override
  String get sendNetworkSpeed => 'Nätverkshastighet';

  @override
  String sendNeedHaveBalance(String needed, String available) {
    return 'Behöver ₿$needed · har ₿$available';
  }

  @override
  String get sendAmountTooSmallForOnChainSend =>
      'Beloppet är för litet för en on-chain-överföring. Öka beloppet.';

  @override
  String get sendAmountBelowNetworkMinimum =>
      'Beloppet är under nätverkets minimum. Öka beloppet.';

  @override
  String get sendDestinationAddressIsInvalid => 'Mottagaradressen är ogiltig.';

  @override
  String sendFeeSatsWithFiat(String sats, String fiat) {
    return '$sats sats · $fiat';
  }

  @override
  String get sendRoutingFee => 'Routningsavgift';

  @override
  String get sendPaymentRequestOnlySupportsLightning =>
      'Den här betalningsbegäran stöder bara Lightning. Byt till en plånbok med Lightning för att betala.';

  @override
  String get sendPasteBitcoinAddress => 'Klistra in Bitcoin-adress';

  @override
  String get sendPasteAddressOrLightning =>
      'Klistra in adress eller @lightning';

  @override
  String get sendWalletCantSignLightningOtherNetwork =>
      'Den här plånboken skickar on-chain Bitcoin. Byt till din vardagsplånbok för att betala med Lightning.';

  @override
  String get sendSendingEllipsis => 'Skickar…';

  @override
  String get sendFundsLeaveYourWalletImmediately =>
      'Pengarna lämnar din plånbok direkt';

  @override
  String get sendBuildingUnsignedTransaction => 'Skapar osignerad transaktion…';

  @override
  String get sendCouldntPrepareTheTransaction =>
      'Kunde inte förbereda transaktionen';

  @override
  String get sendUnknownError => 'Okänt fel';

  @override
  String get sendSendFailed => 'Överföringen misslyckades';

  @override
  String get sendReadyToSend => 'Redo att skicka';

  @override
  String get sendSteps => 'Steg';

  @override
  String get sendProgress => 'Förlopp';

  @override
  String get sendDontCloseTheAppWhileThisFinishes =>
      'Stäng inte appen medan det här slutförs.';

  @override
  String get activityTracked => 'Bevakad';

  @override
  String get activitySignerDevices => 'Signeringsenheter';

  @override
  String get activityNoAccountsMatchAction =>
      'Inga konton matchar den här åtgärden.';

  @override
  String get activityUtxos => 'Mynt';

  @override
  String get activityBitcoinWaiting => 'Bitcoin väntar';

  @override
  String get activityTapToAddToWallet => 'Tryck för att lägga till i plånboken';

  @override
  String get activityDepositWaiting => 'Insättning väntar';

  @override
  String get activityTapToAddToBalance =>
      'Tryck för att lägga till den i ditt saldo';

  @override
  String get activityAddingToBalance => 'Läggs till i ditt saldo…';

  @override
  String depositStatusConfirming(String current) {
    return 'Bekräftas · $current av 3';
  }

  @override
  String get depositStatusWaitingFee => 'Väntar på en lägre avgift';

  @override
  String get depositStatusFailed => 'Kunde inte läggas till än';

  @override
  String get depositAutoAfterConfirmations =>
      'Läggs till automatiskt, ofta inom några minuter och senast efter 3 bekräftelser. Från första bekräftelsen kan du kanske hämta det tidigare, mot en avgift.';

  @override
  String get activityClaimNowAvailable => 'Kan hämtas nu';

  @override
  String get depositReasonFeeHigh =>
      'Avgiften för att lägga till den just nu är ovanligt hög. Den läggs till automatiskt när avgiften sjunker, eller så kan du hämta den nu.';

  @override
  String get depositReasonFailed =>
      'Den kunde inte läggas till än. Försök igen.';

  @override
  String depositClaimNowFee(String fee) {
    return 'Hämta nu · $fee i avgift';
  }

  @override
  String get depositFeeToClaimNow => 'Avgift för att hämta nu';

  @override
  String get depositWaitForLowerFee => 'Vänta på en lägre avgift';

  @override
  String depositHomeWaiting(String amount) {
    return '$amount väntar på att läggas till i ditt saldo';
  }

  @override
  String stepUpReasonClaimDeposit(String fee) {
    return 'Bekräfta en avgift på upp till $fee';
  }

  @override
  String get depositClaimFailedTitle => 'Din bitcoin kunde inte läggas till';

  @override
  String get activityAddToWallet => 'Lägg till i plånboken';

  @override
  String get activityArriving => 'På väg';

  @override
  String activityConfirmationsOfThree(String current) {
    return '$current av 3 bekräftelser';
  }

  @override
  String activityReadyAfterConfirmations(String current) {
    return '$current av 3 bekräftelser. Dina bitcoin kan användas senast vid den tredje, ofta tidigare.';
  }

  @override
  String get activityFeeLimit => 'Avgiftsgräns';

  @override
  String activityUpToAmount(String amount) {
    return 'Upp till $amount';
  }

  @override
  String get activityFeeQuotedWhenAdded => 'Anges när du lägger till';

  @override
  String get activityBitcoinAdded => 'Bitcoin har lagts till i din plånbok';

  @override
  String get activityBitcoinAddedPending =>
      'Det kan ta några minuter innan det syns i ditt saldo.';

  @override
  String depositAddFeeAboveLimit(String amount) {
    return 'För att lägga till dessa bitcoin krävs en nätverksavgift på $amount, över din gräns. Höj gränsen under Avancerat och försök igen.';
  }

  @override
  String get receiveMoreOptions => 'Fler alternativ';

  @override
  String get investingTrailingStop => 'Trailing stop';

  @override
  String get receiveCreateRequest => 'Skapa begäran';

  @override
  String get receiveSendUsdcOnPolygonAutoConvert =>
      'Skicka USDC på Polygon. Det växlas till bitcoin när det har kommit in.';

  @override
  String get receiveSendUsdcOnPolygon => 'Skicka USDC på Polygon.';

  @override
  String get receiveBridgedUsdcAccepted =>
      'Bryggad USDC (USDC.e) accepteras också.';

  @override
  String get activityChangeOutput => 'Växel';

  @override
  String get activityNetworkFee => 'Nätverksavgift';

  @override
  String get activityOtherOutputs => 'Övriga';

  @override
  String get activityNeedsAttention => 'Behöver åtgärdas';

  @override
  String get activityStatusCode => 'Statuskod';

  @override
  String get activityNoLongerTracked => 'Spåras inte längre';

  @override
  String get activityLegacyOrderNote =>
      'Kute stöder inte längre den här leverantören, så ordern uppdateras inte. Uppgifterna visar den senaste status Kute såg.';

  @override
  String get activityTrackExchange => 'Spåra den här växlingen';

  @override
  String get activityViewOnBlockchain => 'Visa på blockkedjan';

  @override
  String get searchIdlePrompt => 'Sök transaktioner, Prognoser och Investera';

  @override
  String get searchInvestingMarket => 'Investera-marknad';

  @override
  String get searchCryptoMarkets => 'Kryptomarknader';

  @override
  String get activitySender => 'Avsändare';

  @override
  String get depositAddFailed =>
      'Kunde inte lägga till dessa bitcoin i din plånbok. Försök igen.';

  @override
  String get receiveRequestFailed =>
      'Kunde inte skapa betalningsbegäran. Försök igen.';

  @override
  String get receiveDepositAddressFailed =>
      'Kunde inte skapa en insättningsadress. Försök igen.';

  @override
  String get receiveOtherCoinsSpendingOnly =>
      'Andra mynt kan bara tas emot i din vardagsplånbok. Byt till den och försök igen.';

  @override
  String get receiveCoinNetworkUnavailable =>
      'Det här myntet och nätverket är inte tillgängliga för insättningar än. Välj ett annat.';

  @override
  String get activityStables => 'Stablecoins';

  @override
  String get activityBitcoinWallet => 'Bitcoin-plånbok';

  @override
  String get activityNoBalancesYet => 'Inga saldon än';

  @override
  String activityUtxoCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mynt',
      one: '1 mynt',
    );
    return '$_temp0';
  }

  @override
  String get activityLiveLine => 'livelinje';

  @override
  String get activityToday => 'Idag';

  @override
  String get activityYesterday => 'Igår';

  @override
  String activityRowBought(String name) {
    return 'Köpt · $name';
  }

  @override
  String activityRowSold(String name) {
    return 'Såld · $name';
  }

  @override
  String activityRowWon(String name) {
    return 'Vunnen · $name';
  }

  @override
  String activityRowLost(String name) {
    return 'Förlorad · $name';
  }

  @override
  String activityRowPrediction(String name) {
    return 'Prognos · $name';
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
    return 'Minskad · $coin';
  }

  @override
  String activityRowLiquidated(String coin) {
    return 'Likviderad · $coin';
  }

  @override
  String activityRowTo(String name) {
    return 'till $name';
  }

  @override
  String activityRowFrom(String name) {
    return 'från $name';
  }

  @override
  String get activityRowDeposit => 'Insättning';

  @override
  String get activityRowWithdraw => 'Uttag';

  @override
  String get activityNoTransactionsYet => 'Inga transaktioner än';

  @override
  String get activityDollar => 'Dollar';

  @override
  String get activityBlock => 'Block';

  @override
  String get activityTxHash => 'Tx-hash';

  @override
  String get activityOnChain => 'On-chain';

  @override
  String get activityAwaitingDeposit => 'Väntar på insättning';

  @override
  String get activityDepositReceived => 'Insättning mottagen';

  @override
  String get activityApproved => 'Godkänd';

  @override
  String get activityProcessingEllipsis => 'Bearbetar…';

  @override
  String get usdAccountTab => 'Dollar';

  @override
  String activityFromAmount(String amount) {
    return 'från $amount';
  }

  @override
  String get activityUnclaimed => 'Ohämtad';

  @override
  String activitySwapLegs(String from, String to) {
    return '$from → $to';
  }

  @override
  String get activityYourWallet => 'Din plånbok';

  @override
  String get activityReference => 'Referens';

  @override
  String get activityDepositNetwork => 'Insättningsnätverk';

  @override
  String get activityReceiveNetwork => 'Mottagningsnätverk';

  @override
  String get activityWithdrawalAddress => 'Uttagsadress';

  @override
  String get activityExchangeId => 'Växlings-ID';

  @override
  String get activityInvoicePaidByCashApp => 'Faktura betald med Cash App';

  @override
  String get activityDeliveredTo => 'Levererad till';

  @override
  String get activityRefundAddress => 'Återbetalningsadress';

  @override
  String get predictionsCryptoMarkets => 'Kryptomarknader';

  @override
  String get activitySettling => 'Avräknas';

  @override
  String get activitySettled => 'Avräknad';

  @override
  String activityAmountProfit(String amount) {
    return '$amount vinst';
  }

  @override
  String activityAmountLoss(String amount) {
    return '$amount förlust';
  }

  @override
  String get activitySharesLowercase => 'andelar';

  @override
  String get activityTrade => 'Affär';

  @override
  String get activityOutcome => 'Utfall';

  @override
  String get activityBacked => 'Prognostiserat';

  @override
  String get activityProfit => 'Vinst';

  @override
  String get activityLoss => 'Förlust';

  @override
  String get activityValueThen => 'Värde då';

  @override
  String get activityChangeSince => 'Förändring sedan';

  @override
  String get activityNerdData => 'Nördinfo';

  @override
  String activityInputIndex(String index) {
    return 'Ingång #$index';
  }

  @override
  String activityOutputIndex(String index) {
    return 'Utgång #$index';
  }

  @override
  String get activityOnChainDeposit => 'On-chain-insättning';

  @override
  String get predictOrderBookUnavailable => 'Orderboken är inte tillgänglig';

  @override
  String predictTradeYes(String price) {
    return 'Handla Ja $price';
  }

  @override
  String predictTradeNo(String price) {
    return 'Handla Nej $price';
  }

  @override
  String get predictInfoTab => 'Info';

  @override
  String get predictNewsTab => 'Nyheter';

  @override
  String get predictEndDate => 'Slutdatum';

  @override
  String get predictTbd => 'Ej fastställt';

  @override
  String get predictPayoutPerShare => '1,00 \$ / andel';

  @override
  String get predictJustNow => 'nyss';

  @override
  String predictMinutesAgoShort(String minutes) {
    return '$minutes min sedan';
  }

  @override
  String predictHoursAgoShort(String hours) {
    return '$hours h sedan';
  }

  @override
  String predictDaysAgoShort(String days) {
    return '$days d sedan';
  }

  @override
  String get predictNoCommentsYet => 'Inga kommentarer än';

  @override
  String get predictAnonymousUser => 'Anonym';

  @override
  String get betPlacedJustNow => 'lagd nyss';

  @override
  String betPlacedMinutesAgo(int minutes) {
    return 'lagd för $minutes min sedan';
  }

  @override
  String betPlacedHoursAgo(int hours) {
    return 'lagd för $hours h sedan';
  }

  @override
  String betPlacedDaysAgo(int days) {
    return 'lagd för $days d sedan';
  }

  @override
  String get polyChartBought => 'Köpt';

  @override
  String polyChartChangePast(String change, String span) {
    return '$change senaste $span';
  }

  @override
  String get betTbd => 'Ej fastställt';

  @override
  String get betClosed => 'Stängd';

  @override
  String get betNow => 'Nu';

  @override
  String get homeNavPredictionsWalletNotReadyYet =>
      'Plånboken för Prognoser är inte redo än. Försök igen om en stund.';

  @override
  String get homeNavPredictionsBalance => 'Saldo i Prognoser';

  @override
  String get homeNavMasterFingerprint => 'Master fingerprint';

  @override
  String get homeNavPasteYourHardwareWalletFingerprint =>
      'Klistra in hårdvaruplånbokens fingeravtryck på 8 tecken. Du hittar det i enhetens inställningar eller identitetsmeny.';

  @override
  String get homeNavDerivationPath => 'Härledningsväg';

  @override
  String get homeNavEnter8HexCharacters => 'Ange 8 hexadecimala tecken';

  @override
  String get homeNavMustBeExactly8HexCharacters =>
      'Måste vara exakt 8 hexadecimala tecken (0-9, a-f)';

  @override
  String get homeNavBankAccount => 'Bankkonto';

  @override
  String get homeNavPredictionsUnavailableHere =>
      'Prognoser är inte tillgängligt här';

  @override
  String get hwScanningForDevices => 'Söker efter enheter...';

  @override
  String get hwNoDevicesFound => 'Inga enheter hittades';

  @override
  String hwDevicesFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count enheter hittades',
      one: '1 enhet hittades',
    );
    return '$_temp0';
  }

  @override
  String hwLookingForDevices(String brand) {
    return 'Letar efter $brand-enheter...';
  }

  @override
  String hwNoBrandDevicesFound(String brand) {
    return 'Inga $brand-enheter hittades';
  }

  @override
  String get hwMakeSureJadeOn =>
      'Se till att din Jade är påslagen och att Bluetooth är aktiverat.';

  @override
  String get hwMakeSureLedgerUnlocked =>
      'Se till att din Ledger är upplåst och att Bluetooth är aktiverat.';

  @override
  String get hwJadeDevice => 'Jade-enhet';

  @override
  String get hwLedgerDevice => 'Ledger-enhet';

  @override
  String get hwUsb => 'USB';

  @override
  String get qrModeAnimated => 'Animerad';

  @override
  String get qrModeStatic => 'Statisk';

  @override
  String get qrSingleCode => 'En QR-kod';

  @override
  String qrDensityBytes(int bytes) {
    return 'Täthet: $bytes byte';
  }

  @override
  String qrFrameCount(int count) {
    return '$count QR-koder';
  }

  @override
  String get milestones => 'Milstolpar';

  @override
  String get milestoneFirstSatTitle => 'Din första sat';

  @override
  String get milestoneFirstSatSubtitle => 'Du tog emot dina första bitcoin.';

  @override
  String get milestoneHundredKSatsTitle => '100k sats';

  @override
  String get milestoneHundredKSatsSubtitle =>
      'Ditt saldo passerade 100 000 sats.';

  @override
  String get milestoneOneMSatsTitle => '1M sats';

  @override
  String get milestoneOneMSatsSubtitle =>
      'Ditt saldo passerade 1 000 000 sats.';

  @override
  String get milestoneFirstLightningTitle => 'Första Lightning-betalningen';

  @override
  String get milestoneFirstLightningSubtitle =>
      'Du betalade med Lightning för första gången.';

  @override
  String get milestoneFirstSavingsDepositTitle => 'Första sparinsättningen';

  @override
  String get milestoneFirstSavingsDepositSubtitle =>
      'Du gjorde din första sparinsättning.';

  @override
  String get milestoneFirstPredictionTitle => 'Första prognosen';

  @override
  String get milestoneFirstPredictionSubtitle =>
      'Du gjorde din första prognos.';

  @override
  String get milestoneFirstWinTitle => 'Första vinnande prognosen';

  @override
  String get milestoneFirstWinSubtitle => 'Din första prognos gav utdelning.';

  @override
  String get accountYourCode => 'Din kod';

  @override
  String get revealYourRecoveryPhrase => 'Visa din återställningsfras';

  @override
  String get recoveryPhraseTitle => 'Återställningsfras';

  @override
  String get writeTheseDown => 'Skriv ner dessa';

  @override
  String wordsInOrderWarning(int count) {
    return '$count ord i ordning. Den som har dem kontrollerar din plånbok.';
  }

  @override
  String get iHaveWrittenDownMyRecoveryPhrase =>
      'Jag har skrivit ner min återställningsfras.';

  @override
  String get selectWallet => 'Välj plånbok';

  @override
  String get couldNotLoadRecoveryPhrase =>
      'Kunde inte ladda din återställningsfras.';

  @override
  String get settingsSupportAndFeedback => 'Support och feedback';

  @override
  String get settingsRateTheApp => 'Betygsätt appen';

  @override
  String get settingsLeaveAReview => 'Lämna ett omdöme';

  @override
  String get getHelpFromKuteTeam => 'Få hjälp av Kute-teamet';

  @override
  String get settingsUnlockWithFaceIdOrTouchId =>
      'Lås upp med Face ID eller Touch ID';

  @override
  String get settingsShareUsageAnalytics => 'Dela användningsstatistik';

  @override
  String get settingsShareUsageAnalyticsSubtitle =>
      'Hjälp till att förbättra Kute med data om hur du använder appen';

  @override
  String get settingsPickLightOrDarkBelow => 'Välj ljust eller mörkt nedan';

  @override
  String get settingsReferralProgram => 'Värvningsprogram';

  @override
  String get hubReferrals => 'Värvningar';

  @override
  String get hubReferralsSubtitle => 'Bjud in vänner';

  @override
  String get hubSupportSubtitle => 'Få hjälp';

  @override
  String get hubSettingsSubtitle => 'Säkerhet och mer';

  @override
  String get settingsEarnAShareOfFees =>
      'Tjäna en del av det Kute tjänar på dina vänner';

  @override
  String get settingsExportTransactions => 'Exportera transaktioner';

  @override
  String get settingsGeneratingReport => 'Skapar rapport';

  @override
  String get settingsDone => 'Klar';

  @override
  String get autoLock => 'Autolås';

  @override
  String get autoLockImmediately => 'Direkt';

  @override
  String get autoLockAfterOneMinute => 'Efter 1 minut';

  @override
  String get autoLockAfterFiveMinutes => 'Efter 5 minuter';

  @override
  String get changePinEnterCurrent => 'Ange din nuvarande PIN';

  @override
  String get changePinCreateNew => 'Skapa en PIN med 6 siffror';

  @override
  String get changePinConfirmNew => 'Bekräfta din PIN med 6 siffror';

  @override
  String get settingsCustomElectrumNode => 'Egen Bitcoin-server';

  @override
  String get maximumClaimFee => 'Högsta avgift för hämtning';

  @override
  String get maximumClaimFeeExplanation =>
      'Ange det mesta du tillåter att hämtningen kostar, i sats. Det här är en avgiftsgräns, inte en bekräftelsehastighet. Om den nödvändiga avgiften är högre stoppas hämtningen.';

  @override
  String get depositActionWalletChanged =>
      'Plånboken ändrades. Öppna insättningen igen för att fortsätta.';

  @override
  String get depositActionBusy =>
      'Den här insättningen har redan en åtgärd som pågår.';

  @override
  String get depositActionWalletUnavailable =>
      'Plånboken är inte redo. Lås upp appen, vänta en stund och försök igen.';

  @override
  String get depositActionInvalidDeposit =>
      'Insättningen kunde inte läsas. Uppdatera och försök igen.';

  @override
  String get depositActionImmature =>
      'Insättningen väntar fortfarande på bekräftelser.';

  @override
  String get depositActionRefundInProgress =>
      'Insättningen har redan en återbetalning som pågår.';

  @override
  String get depositActionInvalidFee =>
      'Högsta avgift för hämtning måste vara över noll och lägre än insättningen.';

  @override
  String get depositAlreadyReceived =>
      'Insättningen har redan tagits emot. Uppdaterar ditt saldo.';

  @override
  String get depositNoLongerPending =>
      'Insättningen väntar inte längre. Uppdaterar dess status.';

  @override
  String claimFeeLastQuote(String sats) {
    return 'Föreslagen utifrån senaste offerten på $sats sats, plus lite marginal.';
  }

  @override
  String claimFeeQuoteExceedsDeposit(String sats) {
    return 'Senaste offerten för hämtning var $sats sats, vilket skulle förbruka hela insättningen. Du kan vänta på lägre avgifter eller återbetala den.';
  }

  @override
  String get depositClaimStatusUnknown =>
      'Din hämtning kan ha skickats. Kontrollerar insättningens status.';

  @override
  String get confirmationBitcoinSent => 'Bitcoin skickad';

  @override
  String confirmationSentToRecipient(String recipient) {
    return 'Till $recipient';
  }

  @override
  String get confirmationWalletBackedUp => 'Plånbok säkerhetskopierad';

  @override
  String get confirmationPinUpdated => 'PIN uppdaterad';

  @override
  String get confirmationWalletRecovered => 'Plånbok återställd';

  @override
  String confirmationSentToWallet(String walletName) {
    return 'Skickat till $walletName';
  }

  @override
  String confirmationMovedToWallet(String walletName) {
    return 'Flyttat till $walletName';
  }

  @override
  String confirmationSwappedToWallet(String walletName) {
    return 'Växlat till $walletName';
  }

  @override
  String get confirmationOrderFilled => 'Order fylld';

  @override
  String get confirmationWinningsClaimed => 'Vinst hämtad';

  @override
  String get guardQuoteRejected =>
      'Vi kunde inte verifiera överföringen, så inget skickades. Försök igen.';

  @override
  String get guardAmountTooSmall =>
      'Överföringen skulle förlora för mycket på avgifter, så inget skickades. Prova ett större belopp.';

  @override
  String get guardQuoteExpired =>
      'Priset har gått ut. Kontrollera det uppdaterade beloppet och bekräfta igen.';

  @override
  String get guardDepositTermsRejected =>
      'Insättningar till Investera är inte tillgängliga just nu. Inget skickades.';

  @override
  String get guardWithdrawDestinationRejected =>
      'Uttagsadressen kunde inte verifieras, så inget togs ut.';

  @override
  String get investingAccountNotReady =>
      'Ditt Investera-konto är inte redo än. Öppna Investera en gång och försök sedan igen.';

  @override
  String get invalidRecipientNothingSent =>
      'Ogiltig mottagaradress. Inget skickades.';

  @override
  String get walletSessionUnavailable =>
      'Vi kunde inte verifiera din plånbok just nu, så inget skickades. Försök igen om en stund.';

  @override
  String get ledgerErrorLocked =>
      'Din Ledger är låst. Lås upp den och försök igen.';

  @override
  String ledgerErrorOpenApp(String app) {
    return 'Öppna appen $app på din Ledger och försök igen.';
  }

  @override
  String ledgerErrorInstallApp(String app) {
    return 'Installera appen $app på din Ledger med Ledger Live.';
  }

  @override
  String ledgerErrorUpdateApp(String app) {
    return 'Uppdatera appen $app på din Ledger med Ledger Live.';
  }

  @override
  String get ledgerErrorRejected =>
      'Du avvisade begäran på din Ledger. Inget skickades.';

  @override
  String get ledgerErrorDataRejected =>
      'Din Ledger avvisade datan. Kontrollera plånbokens adresstyp eller appinställningarna på din Ledger.';

  @override
  String get ledgerErrorPayloadTooLarge =>
      'Begäran är för stor för din Ledger.';

  @override
  String get ledgerErrorDisconnected =>
      'Din Ledger kopplades från innan godkännandet. Inget skickades.';

  @override
  String get ledgerErrorWrongDevice =>
      'Den här Ledger matchar inte det här kontot.';

  @override
  String get ledgerErrorWrongSigner =>
      'Signaturen från din Ledger matchar inte det här kontot. Inget skickades.';

  @override
  String get ledgerErrorTimeout =>
      'Din Ledger svarade inte i tid. Försök igen.';

  @override
  String get ledgerErrorBusy =>
      'Din Ledger hanterar fortfarande en annan begäran. Slutför den först.';

  @override
  String get ledgerErrorPermission =>
      'Tillåt Bluetooth-åtkomst för Kute i Inställningar för att ansluta din Ledger.';

  @override
  String get ledgerErrorUnknown =>
      'Något gick fel med din Ledger. Försök igen.';

  @override
  String ledgerErrorUnknownCode(String code) {
    return 'Något gick fel med din Ledger (kod $code). Försök igen.';
  }

  @override
  String get ledgerTransportLabel => 'Anslut med';

  @override
  String get ledgerMakeSureUnlockedUsb =>
      'Se till att din Ledger är upplåst och ansluten med en USB-kabel.';

  @override
  String get ledgerVenueIconsLabel => 'Fungerar med Hyperliquid och Polymarket';

  @override
  String get ledgerConnectTitle => 'Anslut Ledger';

  @override
  String get ledgerTabBitcoin => 'Bitcoin';

  @override
  String get ledgerTabInvesting => 'Investera';

  @override
  String get ledgerTabInvestingSemantics => 'Investera, Hyperliquid';

  @override
  String get ledgerTabPredictions => 'Prognoser';

  @override
  String get ledgerTabPredictionsSemantics => 'Prognoser, Polymarket';

  @override
  String get ledgerEnableInvestingTitle =>
      'Använd den här Ledger för att investera';

  @override
  String get ledgerPartialLoad => 'Vissa saldon kunde inte laddas';

  @override
  String get ledgerRetry => 'Försök igen';

  @override
  String get ledgerBalanceUnavailable => 'Inte tillgängligt';

  @override
  String get ledgerInvestCta => 'Anslut Ledger för att investera';

  @override
  String get ledgerSetupTurnOnCta => 'Aktivera Investera';

  @override
  String get ledgerSetupTurnedOnTitle => 'Investera aktiverat';

  @override
  String get ledgerSetupBodyPlain =>
      'Din Ledger kan också hålla dina Investera- och Prognoser-konton. Bekräfta en gång på enheten. Därefter kräver varje investering och prognos ditt godkännande där.';

  @override
  String get ledgerSetupStepCheck => 'Kontrollera den här Ledger';

  @override
  String get ledgerSetupStepConfirm => 'Bekräfta på Ledger';

  @override
  String get ledgerEnableInvestingBodyPlain =>
      'Bekräfta en gång på din Ledger för att se Investera och Prognoser här. Varje åtgärd kräver fortfarande ditt godkännande på enheten.';

  @override
  String get ledgerTurnOnInvestingFirst =>
      'Aktivera Investera för den här Ledger först.';

  @override
  String get ledgerTransferSubtitlePlain =>
      'Flytta pengar mellan kontanter och ditt investeringssaldo.';

  @override
  String get ledgerTransferToInvesting => 'Till investeringssaldo';

  @override
  String get ledgerTransferToCash => 'Till kontanter';

  @override
  String get ledgerHlCash => 'Kontanter';

  @override
  String get ledgerHlInvestingBalance => 'Investeringssaldo';

  @override
  String get ledgerActivityMergedShares => 'Sammanslagna andelar';

  @override
  String get ledgerActivitySplitShares => 'Delade andelar';

  @override
  String get ledgerFeeFree => 'Gratis';

  @override
  String get ledgerFeeRelayerNote =>
      'Kutes relayer betalar nätverksavgiften på Polygon. Inget dras från beloppet.';

  @override
  String get ledgerHowThisWorks => 'Så fungerar det';

  @override
  String get ledgerFundIntroLine =>
      'Du godkänner två gånger på din Ledger. Pengarna är redo när nätverket har bekräftat, oftast inom en timme.';

  @override
  String get ledgerPmFundIntroLine =>
      'Du godkänner två gånger på din Ledger nu, och en gång till när dina bitcoin kommer in.';

  @override
  String get ledgerWithdrawIntroLine =>
      'Du bekräftar mottagningsadressen och uttaget på din Ledger. Dina bitcoin kommer fram när nätverket har bekräftat.';

  @override
  String get ledgerWithdrawExplainSteps =>
      'Bekräfta din Bitcoin-mottagningsadress och uttaget på din Ledger. Att flytta pengar från ditt investeringssaldo kan kräva en bekräftelse till.';

  @override
  String get ledgerFundArrivalPlain =>
      'Dina bitcoin kommer fram till din Ledger när nätverket har bekräftat.';

  @override
  String get ledgerFundExplainCashSeparate =>
      'Pengarna hamnar som kontanter på ditt Investera-konto. Att flytta dem till ditt investeringssaldo är ett separat steg.';

  @override
  String get ledgerArrivesAfterNetwork =>
      'Kommer fram när nätverket har bekräftat.';

  @override
  String get ledgerSubmitPendingPlain =>
      'Skickat. Vi bekräftar det fortfarande.';

  @override
  String get ledgerFundReviewProvider => 'Leverantör';

  @override
  String get ledgerPmFundGasTitlePlain => 'Nätverksavgifterna är betalda';

  @override
  String get ledgerPmFundGasBodyPlain =>
      'Kute betalar nätverksavgiften för det här steget. Växlingsavgiften visas i offerten innan du godkänner.';

  @override
  String get ledgerPmFundSheetGasPlain =>
      'Kute betalar nätverksavgiften för det här steget.';

  @override
  String get ledgerPmWithdrawArrivalBodyPlain =>
      'Dina bitcoin kommer fram när nätverket har bekräftat. Det kan ta upp till en timme.';

  @override
  String get ledgerWithdrawSentPlain =>
      'Skickat. Kommer fram när nätverket har bekräftat.';

  @override
  String ledgerFailureCodeDetail(String code) {
    return 'Ledger-kod $code';
  }

  @override
  String get ledgerAdvancedTitle => 'Avancerat';

  @override
  String get ledgerActivityEmpty => 'Ingen aktivitet än';

  @override
  String get ledgerSetupStepSave => 'Spara kontot';

  @override
  String get ledgerSetupCompareAddress =>
      'Jämför adressen med den på din Ledgers skärm. Godkänn på enheten bara om de matchar.';

  @override
  String get ledgerSetupWhyBothApps =>
      'Bitcoin-kontrollerna före och efter bekräftar att samma Ledger och lösenfras håller båda kontona.';

  @override
  String get ledgerFundBalanceLabel => 'Saldo';

  @override
  String get ledgerPositionsTitle => 'Positioner';

  @override
  String get ledgerInvestingEmpty => 'Inga investeringar än';

  @override
  String get ledgerSideBuy => 'Köp';

  @override
  String get ledgerSideSell => 'Sälj';

  @override
  String ledgerOrderSummary(String side, String size, String price) {
    return '$side $size till $price';
  }

  @override
  String get ledgerClaimCta => 'Anslut Ledger för att hämta';

  @override
  String get ledgerSellCta => 'Anslut Ledger för att sälja';

  @override
  String get ledgerPmLegacyReadOnly =>
      'Det här Prognoser-kontot stöds inte i Kute än. Du kan se det här men inte göra något med det.';

  @override
  String get ledgerPmClaimable => 'Redo att hämta';

  @override
  String get polyAwaitingResult => 'Avslutad · Resultat om några minuter';

  @override
  String get polyAwaitingWon => 'Du vann';

  @override
  String get polyAwaitingLost => 'Avslutad · Förlorad';

  @override
  String get polyAwaitingResultSoon => 'Avslutad · Väntar på resultatet';

  @override
  String get polyAwaitingWonSoon => 'Du vann';

  @override
  String polyAwaitingResultInMinutes(int minutes) {
    return 'Avslutad · Resultat om cirka $minutes min';
  }

  @override
  String polyAwaitingResultInHours(int hours) {
    return 'Avslutad · Resultat om cirka $hours tim';
  }

  @override
  String get polyAwaitingResultUnderMinute =>
      'Avslutad · Resultat om mindre än en minut';

  @override
  String polyAwaitingWonInMinutes(int minutes) {
    return 'Du vann · Redo att hämta om cirka $minutes min';
  }

  @override
  String polyAwaitingWonInHours(int hours) {
    return 'Du vann · Redo att hämta om cirka $hours tim';
  }

  @override
  String get polyAwaitingWonUnderMinute =>
      'Du vann · Redo att hämta om mindre än en minut';

  @override
  String get ledgerSetupTitle => 'Investera med din Ledger';

  @override
  String get ledgerSetupTryAgainCta => 'Försök igen';

  @override
  String get ledgerSetupBitcoinOnlyCta => 'Behåll endast Bitcoin';

  @override
  String get ledgerSetupStepConnecting => 'Ansluter till din Ledger';

  @override
  String get ledgerSetupStepOpenBitcoinApp =>
      'Öppna Bitcoin-appen på din Ledger';

  @override
  String get ledgerSetupStepCheckingAccount => 'Kontrollerar konto';

  @override
  String get ledgerSetupStepOpenEthereumApp =>
      'Öppna Ethereum-appen på din Ledger';

  @override
  String get ledgerSetupStepApproveAddress =>
      'Kontrollera adressen på din Ledger och godkänn';

  @override
  String get ledgerSetupStepSaving => 'Sparar';

  @override
  String get ledgerAppAuthReason =>
      'Bekräfta att det är du för att godkänna med din Ledger';

  @override
  String get ledgerApprovalConnectTitle => 'Anslut din Ledger';

  @override
  String get ledgerApprovalConnectBody =>
      'Välj hur din Ledger ansluter till den här telefonen.';

  @override
  String get ledgerApprovalBluetooth => 'Bluetooth';

  @override
  String get ledgerApprovalUsb => 'USB-kabel';

  @override
  String get ledgerApprovalScanningTitle => 'Letar efter din Ledger';

  @override
  String get ledgerApprovalScanningBody =>
      'Slå på din Ledger, lås upp den och håll den nära telefonen.';

  @override
  String get ledgerApprovalNoDevices => 'Ingen Ledger hittades än';

  @override
  String get ledgerApprovalScanAgain => 'Sök igen';

  @override
  String get ledgerApprovalConnectingTitle => 'Ansluter';

  @override
  String get ledgerApprovalConnectingBody =>
      'Håll din Ledger upplåst och i närheten.';

  @override
  String get ledgerUnlockStep => 'Lås upp din Ledger';

  @override
  String get ledgerUnlockStepBody =>
      'Ange din PIN på Ledger och tryck sedan på Försök igen.';

  @override
  String get ledgerOpenAppStep => 'Öppna Ethereum-appen på din Ledger';

  @override
  String get ledgerOpenAppStepBody =>
      'Bekräfta på din Ledger om den frågar om att öppna appen.';

  @override
  String get ledgerOpenAppRetryBody =>
      'Öppna Ethereum-appen på din Ledger och tryck sedan på Försök igen.';

  @override
  String get ledgerInstallAppStep =>
      'Installera Ethereum-appen på din Ledger med Ledger Live';

  @override
  String get ledgerUpdateAppStep =>
      'Uppdatera Ethereum-appen på din Ledger med Ledger Live';

  @override
  String get ledgerAppStoreRetryBody =>
      'När det är klart, tryck på Försök igen.';

  @override
  String get ledgerCheckingAccountStep => 'Kontrollerar konto';

  @override
  String get ledgerCheckingAccountBody =>
      'Kontrollerar att den här Ledger matchar kontot.';

  @override
  String get ledgerReviewTitle => 'Granska';

  @override
  String get ledgerReviewBody =>
      'Kontrollera uppgifterna. Inget händer förrän du godkänner på din Ledger.';

  @override
  String get ledgerReadableNote =>
      'Din Ledger visar de här uppgifterna. Kontrollera att de matchar innan du godkänner.';

  @override
  String get ledgerOpaqueNote =>
      'Din Ledger visar en kod, inte uppgifterna. Kontrollera uppgifterna här innan du godkänner.';

  @override
  String get ledgerApproveStep => 'Godkänn på Ledger';

  @override
  String get ledgerApproveStepBody =>
      'Kontrollera begäran på din Ledger och godkänn den där.';

  @override
  String get ledgerSubmittingStep => 'Skickar';

  @override
  String get ledgerSubmittingBody => 'Din Ledger godkände. Skickar begäran nu.';

  @override
  String get ledgerPendingStatus => 'Skickat. Väntar på bekräftelse.';

  @override
  String get ledgerPendingBody =>
      'Du kan stänga det här. Vi fortsätter kontrollera och skickar aldrig två gånger.';

  @override
  String get ledgerCheckStatus => 'Kontrollera status';

  @override
  String get ledgerApprovalFailedTitle => 'Inte slutfört';

  @override
  String get ledgerApproveAgain => 'Godkänn igen';

  @override
  String get ledgerApprovalClose => 'Stäng';

  @override
  String get ledgerRejectedAfterSignature =>
      'Du avvisade en begäran på din Ledger. Kolla din aktivitet innan du försöker igen.';

  @override
  String get ledgerDisconnectedAfterSignature =>
      'Din Ledger kopplades från efter godkännandet. Kolla din aktivitet innan du försöker igen.';

  @override
  String get ledgerErrorCheckActivity =>
      'Något gick fel efter att din Ledger godkände. Kolla din aktivitet innan du försöker igen.';

  @override
  String get ledgerErrorAppAuthDeclined =>
      'Bekräfta att det är du för att fortsätta.';

  @override
  String get ledgerErrorActionBlocked =>
      'Den här åtgärden är inte tillgänglig för Ledger-konton än.';

  @override
  String get ledgerErrorGeoBlocked =>
      'Investera är begränsat i den region som din internetanslutning verkar befinna sig i. Om du inte är där, kontrollera dina VPN-inställningar.';

  @override
  String get ledgerErrorTradingDisabled =>
      'Investera är tillfälligt otillgängligt. Försök igen senare.';

  @override
  String get ledgerErrorAccountUnsupported =>
      'Det här Prognoser-kontot stöds inte i Kute än.';

  @override
  String get ledgerErrorDetailsChanged =>
      'Uppgifterna har ändrats. Granska igen innan du godkänner.';

  @override
  String get ledgerErrorNonceRejected =>
      'Begäran gick ut innan den accepterades. Godkänn igen för att försöka på nytt.';

  @override
  String get ledgerErrorVenueRejected =>
      'Begäran accepterades inte. Inget ändrades på ditt konto.';

  @override
  String get ledgerPriceUnavailable => 'Pris saknas';

  @override
  String ledgerAvailableAmount(String amount) {
    return 'Tillgängligt: $amount';
  }

  @override
  String get ledgerSummaryAction => 'Åtgärd';

  @override
  String get ledgerSummaryAmount => 'Belopp';

  @override
  String get ledgerSummaryMarket => 'Marknad';

  @override
  String get ledgerSummaryOutcome => 'Utfall';

  @override
  String get ledgerSummaryShares => 'Andelar';

  @override
  String get ledgerSummaryMinProceeds => 'Du får minst';

  @override
  String get ledgerSummaryDestination => 'Mottagare';

  @override
  String get ledgerSummaryFrom => 'Från';

  @override
  String get ledgerSummaryTo => 'Till';

  @override
  String get ledgerSummarySide => 'Sida';

  @override
  String get ledgerSummarySize => 'Storlek';

  @override
  String get ledgerSummaryLeverage => 'Hävstång';

  @override
  String get ledgerSummaryPriceType => 'Pris';

  @override
  String get ledgerSummaryLimitPrice => 'Sämsta pris';

  @override
  String get ledgerSummaryFeeRate => 'Avgiftssats';

  @override
  String get ledgerSummaryBuilder => 'Avgiftsmottagare';

  @override
  String get ledgerSellSlippageNote =>
      'Säljer nu till bästa tillgängliga pris, högst 5 % under aktuellt köpbud.';

  @override
  String get ledgerSellTooSmall => 'Beloppet är för litet för att sälja.';

  @override
  String get ledgerSold => 'Såld';

  @override
  String get ledgerClaimTitle => 'Hämta vinst';

  @override
  String get ledgerClaimSubtitle => 'Varje hämtning godkänns på din Ledger.';

  @override
  String get ledgerClaimOneAtATime => 'Hämtningar godkänns en marknad i taget.';

  @override
  String get ledgerClaimNotReady =>
      'Resultatet är inte slutgiltigt än. Försök igen senare.';

  @override
  String get ledgerClaimRowSubmitted => 'Skickad';

  @override
  String get ledgerClaimRowPending => 'Väntar';

  @override
  String get ledgerClaimSubmitted =>
      'Hämtning skickad. Pengarna kommer fram när nätverket har bekräftat.';

  @override
  String get ledgerWithdrawTitle => 'Ta ut till Bitcoin';

  @override
  String get ledgerWithdrawSubtitle =>
      'Skickar dina kontanter i Prognoser till ditt Bitcoin-konto på Ledger.';

  @override
  String get ledgerWithdrawDestination => 'Ditt Bitcoin-konto på Ledger';

  @override
  String get ledgerWithdrawCta => 'Anslut Ledger för att ta ut';

  @override
  String get ledgerWithdrawUnwrapFirst =>
      'Gör först pengarna uttagsbara. Det är ett separat godkännande på din Ledger.';

  @override
  String get ledgerWithdrawUnwrapCta => 'Gör pengarna uttagsbara';

  @override
  String get ledgerWithdrawNotEnough =>
      'Det finns inte tillräckligt med kontanter på kontot för det här beloppet.';

  @override
  String get ledgerUnwrapSummary => 'Gör pengarna uttagsbara';

  @override
  String get ledgerUnwrapDone => 'Pengarna är redo att tas ut';

  @override
  String get ledgerTransferTitle => 'Flytta pengar';

  @override
  String get ledgerMoveCta => 'Anslut Ledger för att flytta';

  @override
  String get ledgerTransferDone => 'Pengarna har flyttats';

  @override
  String get ledgerOpaqueActionsUnavailable =>
      'Att investera med en Ledger är inte tillgängligt än. Din Ledger skulle visa en kod i stället för uppgifterna, så vi har det avstängt tills vidare.';

  @override
  String get depositToTrade => 'Sätt in för att investera';

  @override
  String get depositToPredict => 'Sätt in för att göra prognoser';

  @override
  String slipDepositIncoming(String amount) {
    return 'Insättning på väg · $amount';
  }

  @override
  String get slipDepositIncomingNote =>
      'Dina pengar är på väg. Knappen låses upp när de har kommit fram.';

  @override
  String get slipOtherOrderPlacingNote =>
      'Din andra order läggs fortfarande. Du kan lägga den här när den är klar.';

  @override
  String get betOtherPredictionPlacingNote =>
      'Din andra prognos läggs fortfarande. Du kan lägga den här när den är klar.';

  @override
  String get slipDepositAddMore => 'Lägg till mer';

  @override
  String get slipDepositFailedNote =>
      'Din insättning gick inte igenom. Du kan sätta in igen.';

  @override
  String get ledgerOrderStepsNote =>
      'Din Ledger kan be om upp till tre godkännanden: ett engångsgodkännande av avgift, hävstången och ordern.';

  @override
  String get ledgerOrderMarketPrice => 'Marknad';

  @override
  String get ledgerOrderTooSmall => 'Beloppet är under minsta orderstorlek.';

  @override
  String get ledgerOrderFilled => 'Fylld';

  @override
  String get ledgerOrderPlaced => 'Order lagd';

  @override
  String get ledgerOrderCancelled => 'Order avbruten';

  @override
  String get ledgerCancelOrderSummary => 'Avbryt order';

  @override
  String get ledgerCancelOrderCta => 'Anslut Ledger för att avbryta';

  @override
  String get ledgerVerifyAddressTitle => 'Kontrollera adressen på din Ledger';

  @override
  String ledgerVerifyAddressSubtitle(String name) {
    return 'Dina bitcoin skickas till den här adressen på $name. Godkänn på din Ledger bara om den visar samma adress.';
  }

  @override
  String get ledgerVerifyAddressLabel => 'Leveransadress';

  @override
  String get ledgerVerifyAddressButton => 'Verifiera på Ledger';

  @override
  String get ledgerVerifyAddressWaiting =>
      'Kolla din Ledger. Godkänn bara om adressen matchar.';

  @override
  String get ledgerVerifyAddressMismatch =>
      'Adressen på din Ledger matchar inte. Inget köptes.';

  @override
  String get ledgerVerifyAddressUnavailable =>
      'Det här Ledger-kontot kan inte visa sin adress. Inget köptes.';

  @override
  String get ledgerCashAppAddressNotVerified =>
      'Bekräfta adressen på din Ledger för att köpa med Cash App.';

  @override
  String get routeUnavailableNothingSent =>
      'Den här överföringen är inte tillgänglig just nu. Inget skickades.';

  @override
  String routeAmountTooSmall(String minimum) {
    return 'Minimum för den här överföringen är $minimum.';
  }

  @override
  String routeAmountTooLarge(String maximum) {
    return 'Maximum för den här överföringen är $maximum.';
  }

  @override
  String get routeAmountTooSmallGeneric =>
      'Beloppet är under minimum för den här överföringen.';

  @override
  String get routeAmountTooLargeGeneric =>
      'Beloppet är över maximum för den här överföringen.';

  @override
  String get routeAmountLiquidity =>
      'Beloppet är mer än rutten klarar just nu. Prova ett mindre belopp.';

  @override
  String get settlementExpiredNothingSent =>
      'Priset gick ut innan något skickades. Inget lämnade ditt konto.';

  @override
  String get settlementLedgerExpiredDuringApproval =>
      'Priset gick ut medan du godkände på din Ledger. Inget skickades. Granska det nya priset och godkänn igen.';

  @override
  String get settlementRegistering => 'Skickat. Registrerar din överföring.';

  @override
  String get settlementFundingUnknownBody =>
      'Vi kunde inte bekräfta om din överföring lämnade kontot. Vi kontrollerar och skickar den inte igen.';

  @override
  String get withdrawalStillSettlingBody =>
      'Ditt uttag har skickats och håller fortfarande på att avräknas. Vi följer det och skickar det inte igen.';

  @override
  String get withdrawalEarlierStillSettlingBody =>
      'Ett tidigare uttag håller fortfarande på att avräknas, så inget nytt skickades. Försök igen när det är klart.';

  @override
  String get settlementBlockedPending =>
      'En tidigare överföring på den här rutten kontrolleras fortfarande. Försök igen när den är löst.';

  @override
  String get settlementQuoteChangedConfirmAgain =>
      'Priset ändrades innan något skickades. Inget lämnade ditt konto. Bekräfta igen för att fortsätta.';

  @override
  String get ledgerFundInvestingTitle => 'Lägg till Bitcoin i Investera';

  @override
  String get ledgerFundInvestingSubtitle => 'Från din Ledger';

  @override
  String ledgerFundExplainConfirmations(int count) {
    return 'Din Ledger ber dig bekräfta $count gånger: först återbetalningsadressen, sedan Bitcoin-transaktionen.';
  }

  @override
  String get ledgerFundExplainUnavailable =>
      'Pengarna kan inte användas förrän Bitcoin-nätverket har bekräftat transaktionen. Det kan ta en timme eller mer.';

  @override
  String get ledgerFundAmountLabel => 'Belopp att skicka';

  @override
  String get ledgerFundConnectCta => 'Anslut Ledger för att investera';

  @override
  String get ledgerFundApproveCta => 'Godkänn på Ledger';

  @override
  String get ledgerFundStepConnect =>
      'Anslut din Ledger och öppna Bitcoin-appen';

  @override
  String get ledgerFundStepConfirmRefund =>
      'Kontrollera återbetalningsadressen på din Ledger och godkänn den';

  @override
  String get ledgerFundStepQuote => 'Hämtar ett pris';

  @override
  String get ledgerFundStepPrepare => 'Förbereder transaktionen';

  @override
  String get ledgerFundStepSign =>
      'Kontrollera belopp och adress på din Ledger och godkänn';

  @override
  String get ledgerFundStepBroadcast => 'Skickar till Bitcoin-nätverket';

  @override
  String get ledgerFundReviewRefund => 'Återbetalningsadress';

  @override
  String get ledgerFundReviewExpires => 'Priset gäller i';

  @override
  String ledgerFundReviewSecondsLeft(int seconds) {
    return '$seconds s';
  }

  @override
  String get ledgerFundReviewDeviceNote =>
      'Kontrollera att adressen och beloppet på din Ledger matchar den här skärmen innan du godkänner.';

  @override
  String get ledgerFundSentMessage => 'Bitcoin skickad';

  @override
  String get ledgerFundSentDetail => 'Väntar på bekräftelser.';

  @override
  String get ledgerFundInvalidAmount => 'Ange ett giltigt belopp.';

  @override
  String get ledgerFundGenericError =>
      'Något gick fel. Inget skickades. Försök igen.';

  @override
  String get ledgerFundQuoteFailed =>
      'Vi kunde inte hämta ett pris. Inget skickades. Försök igen.';

  @override
  String get ledgerFundBuildFailed =>
      'Vi kunde inte förbereda transaktionen. Inget skickades.';

  @override
  String get ledgerFundSignedTxMismatch =>
      'Den signerade transaktionen matchar inte det du granskade. Inget skickades.';

  @override
  String get ledgerFundAddressMismatch =>
      'Adressen på din Ledger matchar inte det här kontot. Inget skickades.';

  @override
  String get ledgerFundFingerprintMissing =>
      'Importera den här Ledger igen innan du flyttar pengar med den.';

  @override
  String get ledgerFundRouteUnavailable =>
      'Den här överföringen är inte tillgänglig just nu. Inget skickades.';

  @override
  String get ledgerFundOutcomeUnknown =>
      'Vi kunde inte bekräfta om det här skickades. Kolla ditt Ledger-konto innan du försöker igen.';

  @override
  String get ledgerWithdrawInvestingTitle => 'Ta ut till Bitcoin på Ledger';

  @override
  String get ledgerWithdrawNotAvailableYet =>
      'Uttag till din Ledger är inte tillgängliga än.';

  @override
  String get ledgerWithdrawAmountLabel => 'Belopp att ta ut';

  @override
  String get ledgerWithdrawBalanceUnavailable =>
      'Ditt saldo kunde inte laddas.';

  @override
  String get ledgerWithdrawExceedsAvailable =>
      'Det här är mer än du har tillgängligt.';

  @override
  String get ledgerWithdrawConnectCta => 'Anslut Ledger för att ta ut';

  @override
  String get ledgerWithdrawStepConfirmRecipient =>
      'Kontrollera mottagningsadressen på din Ledger och godkänn den';

  @override
  String get ledgerWithdrawStepSend => 'Godkänn överföringen på din Ledger';

  @override
  String get ledgerWithdrawReviewSend => 'Du tar ut';

  @override
  String get ledgerWithdrawReviewReceive => 'Du får cirka';

  @override
  String get ledgerWithdrawReviewTo => 'Till din Ledger';

  @override
  String get ledgerWithdrawSentMessage => 'Uttag skickat';

  @override
  String get ledgerPmFundExplainerTitle => 'Lägg till bitcoin i Prognoser';

  @override
  String get ledgerPmFundExplainerSubtitle =>
      'Innan du börjar: så här fungerar det med din Ledger.';

  @override
  String ledgerPmFundApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count godkännanden på din Ledger',
      one: '1 godkännande på din Ledger',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmFundApprovalsBody =>
      'Först godkänner du Bitcoin-transaktionen. När den har kommit fram godkänner du en gång till för att göra pengarna tillgängliga.';

  @override
  String get ledgerPmFundConfirmationsTitle => 'Bitcoin behöver bekräftelser';

  @override
  String get ledgerPmFundConfirmationsBody =>
      'Dina bitcoin kommer fram när nätverket har bekräftat dem. Det tar oftast 10 till 60 minuter.';

  @override
  String get ledgerPmFundUnavailableTitle =>
      'Pengarna kan inte användas direkt';

  @override
  String get ledgerPmFundUnavailableBody =>
      'Tills du gör dem tillgängliga på din Ledger kan pengarna inte användas för prognoser.';

  @override
  String get ledgerPmDeployConfirmLabel => 'Skapa mitt Prognoser-konto';

  @override
  String get ledgerPmDeployConfirmBody =>
      'Den här Ledger har inget Prognoser-konto än. Kute skapar ett som är kopplat till din Ledger. Inget godkännande eller avgift krävs.';

  @override
  String get ledgerPmDeployConfirmHint =>
      'Markera rutan ovan för att fortsätta.';

  @override
  String get ledgerPmExplainerContinue => 'Fortsätt';

  @override
  String get ledgerPmWithdrawExplainerTitle => 'Ta ut till din Ledger';

  @override
  String get ledgerPmWithdrawExplainerSubtitle =>
      'Dina tillgängliga kontanter växlas till bitcoin och skickas till en Ledger-adress som du bekräftar på enheten.';

  @override
  String get ledgerPmWithdrawUnavailable =>
      'Uttag till din Ledger är inte tillgängliga än.';

  @override
  String get ledgerPmWithdrawPositionsTitle => 'Öppna prognoser ligger kvar';

  @override
  String get ledgerPmWithdrawPositionsBody =>
      'Bara tillgängliga kontanter kan tas ut. Sälj eller hämta en prognos först för att ta med den.';

  @override
  String ledgerPmWithdrawPositionsOpenBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Du har $count öppna prognoser. De kan inte tas ut. Sälj eller hämta dem först.',
      one:
          'Du har 1 öppen prognos. Den kan inte tas ut. Sälj eller hämta den först.',
    );
    return '$_temp0';
  }

  @override
  String ledgerPmWithdrawApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count godkännanden på din Ledger',
      one: '1 godkännande på din Ledger',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmWithdrawApprovalsBody =>
      'Om en del av dina kontanter används för prognoser godkänner du först att de frigörs. Sedan godkänner du överföringen.';

  @override
  String get ledgerPmWithdrawOpaqueTitle => 'Din Ledger visar en kod';

  @override
  String get ledgerPmWithdrawArrivalTitle => 'Kommer fram efter bekräftelser';

  @override
  String get ledgerPmFundSentHeadline => 'Bitcoin skickad';

  @override
  String get ledgerPmFundSentDetail => 'Väntar på bekräftelser.';

  @override
  String get ledgerPmFundsAvailableHeadline => 'Växling skickad';

  @override
  String get ledgerPmFundsAvailableDetail =>
      'Dina pengar är tillgängliga när nätverket har bekräftat.';

  @override
  String get ledgerPmWithdrawSentHeadline => 'Uttag skickat';

  @override
  String get ledgerPmWithdrawSentDetail =>
      'Kommer fram när Orchestra och nätverket har bekräftat.';

  @override
  String get ledgerPmFundSheetConfirmations =>
      'Din Ledger ber dig godkänna två gånger nu: återbetalningsadressen och sedan Bitcoin-transaktionen. När dina bitcoin har kommit fram godkänner du en gång till för att göra pengarna tillgängliga.';

  @override
  String get ledgerPmFundSheetUnavailable =>
      'Pengarna kan inte användas för prognoser förrän dina bitcoin är bekräftade och du har gjort dem tillgängliga.';

  @override
  String get ledgerPmFundSheetDeploy =>
      'Ditt Prognoser-konto skapas först. Inget godkännande eller avgift krävs.';

  @override
  String get ledgerPmFundConnectCta => 'Anslut Ledger för att fortsätta';

  @override
  String get ledgerPmFundStepPlan => 'Kontrollerar ditt Prognoser-konto';

  @override
  String get ledgerPmFundStepQuote =>
      'Kontrollera återbetalningsadressen på din Ledger och godkänn den. Sedan hämtar vi ett pris.';

  @override
  String get ledgerPmFundReviewAccount => 'Prognoser-konto';

  @override
  String get ledgerPmFundReviewNextStep =>
      'När dina bitcoin har kommit fram gör du pengarna tillgängliga i Prognoser med ett godkännande till på Ledger.';

  @override
  String get ledgerPmFundErrorAccountUnsupported =>
      'Det här Prognoser-kontot kan inte ta emot pengar från din Ledger. Inget skickades.';

  @override
  String get ledgerPmFundErrorDeployNotConfirmed =>
      'Bekräfta först att ditt Prognoser-konto ska skapas. Inget skickades.';

  @override
  String get ledgerPmFundErrorAccountPending =>
      'Ditt Prognoser-konto skapas fortfarande. Försök igen om en minut. Inget skickades.';

  @override
  String get ledgerPmFundErrorAddressNotOwned =>
      'En adress matchade inte den här Ledger. Inget skickades.';

  @override
  String get ledgerPmFundErrorBalanceUnknown =>
      'Vi kunde inte läsa ditt Prognoser-konto. Inget skickades. Försök igen.';

  @override
  String get ledgerPmMakeAvailableCta => 'Gör pengarna tillgängliga';

  @override
  String get ledgerPmMakeAvailableTitle => 'Gör pengarna tillgängliga';

  @override
  String get ledgerPmMakeAvailableSubtitle =>
      'Använd pengarna som kommit in för prognoser';

  @override
  String get ledgerPmMakeAvailableTabNote =>
      'En del pengar har kommit in men kan inte användas för prognoser än.';

  @override
  String get ledgerPmMakeAvailableBody =>
      'Dina bitcoin har kommit in på ditt Prognoser-konto. Ett steg till växlar dem till de kontanter som prognoser använder.';

  @override
  String get ledgerPmMakeAvailableApproval =>
      'Din Ledger ber dig godkänna en gång. Den visar en kod, inte uppgifterna, så kontrollera beloppet här först.';

  @override
  String get ledgerPmMakeAvailableAmountLabel => 'Belopp att göra tillgängligt';

  @override
  String get ledgerPmMakeAvailableNothing =>
      'Inga inkomna pengar väntar på att göras tillgängliga.';

  @override
  String get ledgerPmMakeAvailablePending =>
      'Vi kontrollerar fortfarande den här växlingen. Du behöver inte godkänna den igen.';

  @override
  String get settlementOpenLedgerAccount => 'Öppna Ledger-konto';

  @override
  String get routePausedBody =>
      'Den här åtgärden är pausad tills vidare. Dina saldon och väntande överföringar påverkas inte.';

  @override
  String get stepUpBiometricUnavailable =>
      'Face ID är inte tillgängligt just nu. Ange din Kute-PIN för att fortsätta.';

  @override
  String get stepUpBiometricUnavailableAndroid =>
      'Ditt fingeravtryck är inte tillgängligt just nu. Ange din Kute-PIN för att fortsätta.';

  @override
  String get stepUpBiometricChanged =>
      'Face ID har ändrats på den här telefonen. Ange din Kute-PIN för att fortsätta.';

  @override
  String get stepUpDetailsChanged =>
      'Beloppet, priset eller mottagaren ändrades efter att du bekräftade. Kontrollera uppgifterna och bekräfta igen.';

  @override
  String get stepUpReviewAgain => 'Granska igen';

  @override
  String stepUpReasonSend(String amount) {
    return 'Bekräfta att skicka $amount';
  }

  @override
  String stepUpReasonBet(String amount) {
    return 'Bekräfta en prognos på $amount';
  }

  @override
  String get stepUpReasonSell => 'Bekräfta försäljning av din position';

  @override
  String stepUpReasonOrder(String market) {
    return 'Bekräfta din order i $market';
  }

  @override
  String stepUpReasonDeposit(String amount) {
    return 'Bekräfta din insättning på $amount';
  }

  @override
  String stepUpReasonWithdraw(String amount) {
    return 'Bekräfta ditt uttag på $amount';
  }

  @override
  String get stepUpReasonRevealSeed => 'Visa din återställningsfras';

  @override
  String stepUpReasonSwitchWallet(String name) {
    return 'Byt till $name';
  }

  @override
  String get stepUpReasonRemoveWallet => 'Ta bort den här plånboken';

  @override
  String get stepUpReasonBiometrics => 'Ändra biometrisk upplåsning';

  @override
  String get removeWalletNotBackedUpTitle =>
      'Den här plånboken är inte säkerhetskopierad';

  @override
  String get removeWalletNotBackedUpBody =>
      'Om du tar bort den utan dina 12 ord kan du inte få tillbaka den.';

  @override
  String get removeWalletBackUpFirst => 'Säkerhetskopiera först';

  @override
  String get removeWalletAnyway => 'Ta bort ändå';

  @override
  String get pendingIntentExpired =>
      'Din köade order har gått ut. Bekräfta den igen för att lägga den.';

  @override
  String stepUpReasonBuilderOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bekräfta dina $count portföljordrar',
      one: 'Bekräfta din portföljorder',
    );
    return '$_temp0';
  }

  @override
  String get builderLegApprovalExpired =>
      'Ditt godkännande har gått ut. Lägg ordern igen.';

  @override
  String get stepUpApprovalExpired =>
      'Ditt godkännande har gått ut. Bekräfta igen för att fortsätta.';

  @override
  String get feeUiEstimatedFee => 'Uppskattad avgift';

  @override
  String get feeUiYouReceiveAtLeast => 'Du får minst';

  @override
  String get feeUiShownBeforeYouConfirm => 'Visas innan du bekräftar';

  @override
  String get feeUiIncludedInTheAmountYouReceive => 'Ingår i beloppet du får';

  @override
  String get feeUiEstimateExactFeesShownBeforeYouConfirm =>
      'Uppskattning. De exakta avgifterna visas innan du bekräftar.';

  @override
  String get feeUiTakenFromTheAmountYouSend => 'Dras från beloppet du skickar.';

  @override
  String feeUiKuteFeeWithRate(String rate) {
    return 'Kute-avgift ($rate)';
  }

  @override
  String feeUiFriendDiscountIncluded(String discount) {
    return 'Inkluderar din vänrabatt på $discount.';
  }

  @override
  String get feeUiUnavailable => 'Inte tillgänglig';

  @override
  String get feeUiEnterAnAmount => 'Ange ett belopp';

  @override
  String get feeUiCalculating => 'Beräknar…';

  @override
  String get feeUiUnavailableRetry => 'Inte tillgänglig · Försök igen';

  @override
  String get feeUiTotalUnavailable => 'Totalen är inte tillgänglig';

  @override
  String get feeUiExchangeFeeEstimate => 'Uppskattad växlingsavgift';

  @override
  String get feeUiKuteFee => 'Kute-avgift';

  @override
  String get feeUiPolymarketFee => 'Polymarket-avgift';

  @override
  String get feeUiEstimatedProceedsAfterFees =>
      'Uppskattad likvid efter avgifter';

  @override
  String get feeUiConversionFeeEstimate => 'Uppskattad växlingsavgift';

  @override
  String get feeUiBridgeWithdrawalFee => 'Avgift för bryggutag';

  @override
  String get feeUiNetworkFee => 'Nätverksavgift';

  @override
  String get feeUiBitcoinNetworkFee => 'Bitcoin-nätverksavgift';

  @override
  String get feeUiShownOnLedgerBeforeSigning =>
      'Visas på Ledger före signering';

  @override
  String get feeUiCoveredByRelayer => 'Betalas av relayer';

  @override
  String get feeUiPaidFee => 'Betald avgift';

  @override
  String get feeUiFeeRebate => 'Avgiftsrabatt';

  @override
  String get feeUiPaidTradingFee => 'Betalt courtage';

  @override
  String get feeUiNotReportedInActivity => 'Rapporteras inte i aktivitet';

  @override
  String get feeUiProviderQuote => 'Leverantörens offert';

  @override
  String get feeUiEntryHistoryUnavailable => 'Ingångshistorik saknas';

  @override
  String get feeUiEntryCapitalUnavailable => 'Ingångskapital saknas';

  @override
  String get feeUiAvailableAfterSelling => 'Tillgängligt efter försäljning';

  @override
  String get feeUiVsHoldingBitcoin => 'jämfört med att behålla Bitcoin';

  @override
  String get feeUiPositionVsHoldingBitcoin =>
      'Position jämfört med att behålla Bitcoin';

  @override
  String get feeUiEstimatedDailyBitcoinPricesBeforeFees =>
      'Uppskattat · dagliga Bitcoin-priser · före avgifter';

  @override
  String get feeUiCurrentPositionDailyEntryBitcoinPricesBeforeFees =>
      'Nuvarande position · dagliga Bitcoin-priser vid ingång · före avgifter';

  @override
  String get feeUiAheadOfHoldingBitcoin => 'Bättre än att behålla Bitcoin.';

  @override
  String get feeUiBehindHoldingBitcoin => 'Sämre än att behålla Bitcoin.';

  @override
  String get feeUiIncludedInTheConversionNetworkFeesAndExchangeRateSpreadMayAlsoApply =>
      'Ingår i växlingen. Nätverksavgifter och valutaspread kan också tillkomma.';

  @override
  String get feeUiIfFilledAsATakerMakerFeesMayBeLower =>
      'Om ordern fylls som taker. Maker-avgifter kan vara lägre.';

  @override
  String get feeUiFinalFeeDependsOnTheFillPrice =>
      'Slutlig avgift beror på fyllnadspriset.';

  @override
  String get feeUiOnFilledTradeValueFinalFeesMayVaryRebatesAreNotDeducted =>
      'På fyllt ordervärde. Slutliga avgifter kan variera. Rabatter dras inte av.';

  @override
  String get feeUiVenueFeeVariesByMarketKuteFeeShownBelow =>
      'Marknadsplatsens avgift varierar per marknad. Kute-avgiften visas nedan.';

  @override
  String get feeUiIncludesAnyKuteBuilderFee =>
      'Inkluderar eventuell builder-avgift från Kute.';

  @override
  String get feeUiTransferFee => 'Överföringsavgift';

  @override
  String get feeUiNotQuotedByVenue => 'Anges inte av marknadsplatsen';

  @override
  String get coinLabelHint => 'Ge det ett namn';

  @override
  String get coinBlockHeight => 'Blockhöjd';

  @override
  String get coinsEmptyHint => 'Mynt visas här när plånboken har synkats.';

  @override
  String get coinLabelsLocal =>
      'Etiketter stannar på den här enheten. Din återställningsfras återställer dem inte.';

  @override
  String get coinLabelInheritedHint =>
      'Lämna tomt för att använda transaktionens etikett.';

  @override
  String get coinLabelSaveFailed => 'Kunde inte spara etiketten. Försök igen.';

  @override
  String get coinAddTransactionLabel => 'Märk transaktion';

  @override
  String get coinTransactionLabel => 'Transaktionsetikett';

  @override
  String get coinDetails => 'Myntdetaljer';

  @override
  String get coinAddLabel => 'Märk mynt';

  @override
  String get coinLabel => 'Myntetikett';

  @override
  String get coinOutput => 'Utgång';

  @override
  String get coinSelection => 'Myntval';

  @override
  String get coinSelectionAutomatic => 'Automatiskt';

  @override
  String get coinSelectionHelp =>
      'Välj vilka mynt som ska spenderas. Lämna alla omarkerade för automatiskt val.';

  @override
  String get coinSelectionInsufficient =>
      'Valda mynt måste täcka betalningen och nätverksavgiften.';

  @override
  String get feeUiAddFundsToContinue => 'Sätt in pengar för att fortsätta';

  @override
  String get feeUiPriceUnavailable => 'Pris saknas';

  @override
  String get feeUiEstimateUnavailable => 'Uppskattning saknas';

  @override
  String get feeUiVariesByMarket => 'Varierar per marknad';

  @override
  String get feeUiAvailableAfterAccountSetup =>
      'Tillgängligt efter kontokonfiguration';

  @override
  String get feeUiChooseALargerAmount => 'Välj ett större belopp';

  @override
  String get feeUiShownInCashApp => 'Visas i Cash App';

  @override
  String get feeUiInsufficientBalance => 'Otillräckligt saldo';

  @override
  String get feeUiUpdatingBalance => 'Uppdaterar saldo';

  @override
  String get feeUiBalanceUnavailable => 'Saldo saknas';

  @override
  String get walletImportedConfirmation => 'Plånbok importerad';

  @override
  String get errorCopyGeneric => 'Något gick fel. Försök igen.';

  @override
  String get errorCopyOffline =>
      'Du verkar vara offline. Kontrollera din anslutning och försök igen.';

  @override
  String get errorCopyTimeout => 'Det tog för lång tid. Försök igen.';

  @override
  String get errorCopyLocked => 'Lås upp Kute först och försök sedan igen.';

  @override
  String get errorCopyBusy =>
      'Din plånbok synkroniseras fortfarande. Försök igen om en stund.';

  @override
  String get errorCopyInsufficientFunds =>
      'Inte tillräckligt med pengar för beloppet och nätverksavgiften.';

  @override
  String get errorCopyInvalidInput =>
      'Kontrollera det du angav och försök igen.';

  @override
  String get sendAmountUnitTitle => 'Belopp i';

  @override
  String get sendAmountUnitSubtitle => 'Välj enheten du vill ange beloppet i.';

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
  String get currencyNameGbp => 'Brittiskt pund';

  @override
  String get currencyNameChf => 'Schweizisk franc';

  @override
  String get chartToolTrendLine => 'Trendlinje';

  @override
  String get chartToolLevel => 'Horisontell nivå';

  @override
  String get chartToolRay => 'Stråle';

  @override
  String get chartToolRectangle => 'Rektangel';

  @override
  String get chartToolFibonacci => 'Fibonacci-retracement';

  @override
  String get chartToolText => 'Textanteckning';

  @override
  String get chartToolHorizontalRay => 'Horisontell stråle';

  @override
  String get chartToolVerticalLine => 'Vertikal linje';

  @override
  String get chartToolExtendedLine => 'Förlängd linje';

  @override
  String get chartToolParallelChannel => 'Parallell kanal';

  @override
  String get chartToolLongPosition => 'Long-position';

  @override
  String get chartToolShortPosition => 'Short-position';

  @override
  String get chartToolPriceRange => 'Prisintervall';

  @override
  String get chartToolDateRange => 'Datumintervall';

  @override
  String get chartToolDateAndPriceRange => 'Datum- och prisintervall';

  @override
  String get chartToolsButton => 'Verktyg';

  @override
  String get chartStyleTitle => 'Diagramstil';

  @override
  String get hlAdvancedChart => 'Avancerat diagram';

  @override
  String get optionAdvancedChartSub => 'Ritningar och indikatorer';

  @override
  String get optionAboutMarketSub => 'Statistik och orderbok';

  @override
  String get optionAddMarginSub => 'Längre från likvidation';

  @override
  String get optionPositionDetailsSub => 'Storlek, ingång och finansiering';

  @override
  String optionEndsOn(String date) {
    return 'Slutar $date';
  }

  @override
  String optionEndedOn(String date) {
    return 'Avslutad $date';
  }

  @override
  String get optionHowItResolves => 'Hur det avgörs';

  @override
  String get optionViewMarketSub => 'Diagram och odds';

  @override
  String get optionPredictionDetailsSub => 'Andelar och betalt pris';

  @override
  String get optionProtectSellSub => 'Sälj till ditt pris';

  @override
  String get chartStyleCandles => 'Ljus';

  @override
  String get chartStyleHollow => 'Ihåliga ljus';

  @override
  String get chartStyleBars => 'Staplar';

  @override
  String get chartStyleHeikinAshi => 'Heikin Ashi';

  @override
  String get chartStyleLine => 'Linje';

  @override
  String get chartStyleArea => 'Yta';

  @override
  String get chartStyleBaseline => 'Baslinje';

  @override
  String get chartToolGroupLines => 'Linjer';

  @override
  String get chartToolGroupShapes => 'Former';

  @override
  String get chartToolGroupPositions => 'Positioner';

  @override
  String get chartToolGroupMeasure => 'Mät';

  @override
  String get chartToolGroupNotes => 'Anteckningar';

  @override
  String chartHintTapToPlace(String tool) {
    return 'Tryck i diagrammet för att placera: $tool';
  }

  @override
  String chartHintDragToPlace(String tool) {
    return 'Dra i diagrammet för att rita: $tool';
  }

  @override
  String get chartHintAdjust =>
      'Dra i ett handtag för att justera, dra i linjen för att flytta den.';

  @override
  String get chartHintPickTool =>
      'Välj ett verktyg, eller tryck på en ritning för att redigera den.';

  @override
  String get chartMoveOrderTitle => 'Flytta order';

  @override
  String get chartMoveOrderCta => 'Flytta order';

  @override
  String chartOrderMoved(String price) {
    return 'Ordern flyttad till $price';
  }

  @override
  String get chartOrderMoveFailed =>
      'Ordern kunde inte flyttas. Den ligger kvar där den var.';

  @override
  String get chartUndo => 'Ångra';

  @override
  String get chartRedo => 'Gör om';

  @override
  String get chartDelete => 'Radera ritning';

  @override
  String get chartMagnet => 'Fäst mot ljusens priser';

  @override
  String get chartNoteHint => 'Lägg till en anteckning i diagrammet';

  @override
  String get chartEditNote => 'Redigera anteckning';

  @override
  String get chartNeutralColor => 'Neutral färg';

  @override
  String get chartUpColor => 'Grön';

  @override
  String get chartDownColor => 'Röd';

  @override
  String get chartHighlightColor => 'Bärnsten';

  @override
  String get chartVolume => 'Volym';

  @override
  String get chartLogScale => 'Logaritmisk skala';

  @override
  String get chartVwapWindow => 'VWAP över de visade ljusen';

  @override
  String get chartIndicators => 'Indikatorer';

  @override
  String get chartInterval => 'Intervall';

  @override
  String get chartIntervalMinute => '1 minut';

  @override
  String get chartIntervalMinuteHint => 'Rörelser live';

  @override
  String get chartIntervalFiveMinutes => '5 minuter';

  @override
  String get chartIntervalFiveMinutesHint => 'Dagens svängningar';

  @override
  String get chartIntervalFifteenMinutes => '15 minuter';

  @override
  String get chartIntervalFifteenMinutesHint => 'Det senaste dygnet';

  @override
  String get chartIntervalHour => '1 timme';

  @override
  String get chartIntervalHourHint => 'De senaste dagarna';

  @override
  String get chartIntervalFourHours => '4 timmar';

  @override
  String get chartIntervalFourHoursHint => 'De senaste veckorna';

  @override
  String get chartIntervalDay => '1 dag';

  @override
  String get chartIntervalDayHint => 'De senaste månaderna';

  @override
  String get chartIntervalWeek => '1 vecka';

  @override
  String get chartIntervalWeekHint => 'På lång sikt';

  @override
  String get chartSelectTool => 'Välj och redigera ritningar';

  @override
  String get chartStopDrawing => 'Sluta rita';

  @override
  String get chartRemoveAllTitle => 'Ta bort alla ritningar';

  @override
  String get chartRemoveAllBody =>
      'Alla ritningar i diagrammet tas bort. Ångra tar tillbaka dem så länge diagrammet är öppet.';

  @override
  String get chartRemoveAllCta => 'Ta bort alla';

  @override
  String get portfolioPerformanceUnavailable => 'Utveckling saknas';

  @override
  String get portfolioStatRealized => 'Realiserade vinster';

  @override
  String get portfolioStatAmountPredicted => 'Belopp i prognoser';

  @override
  String get portfolioStatCount => 'Prognoser';

  @override
  String portfolioPredictionEntry(String shares, String price) {
    return '$shares andelar à $price';
  }

  @override
  String get ledgerBetReviewTitle => 'Granska prognos';

  @override
  String get ledgerBetMaxSpend => 'Högsta belopp';

  @override
  String get ledgerBetMinShares => 'Minsta antal andelar före avgifter';

  @override
  String get ledgerBetWorstPrice => 'Högsta pris';

  @override
  String get ledgerBetVerifyCash =>
      'Anslut Ledger för att verifiera ditt saldo i Prognoser och dina öppna ordrar.';

  @override
  String get ledgerBetCashUnavailable =>
      'Ditt saldo i Prognoser och dina öppna ordrar kunde inte verifieras. Försök igen.';

  @override
  String get ledgerBetInsufficientCash =>
      'Prognosen överstiger dina tillgängliga kontanter. Sätt in eller gör inkomna pengar tillgängliga först.';

  @override
  String get ledgerBetPending =>
      'En tidigare prognos bekräftas fortfarande. Kontrollera dess status innan du lägger en ny.';

  @override
  String get ledgerBetSubmitted => 'Prognos skickad';

  @override
  String get ledgerBetDetailsChanged =>
      'Marknadens eller kontots uppgifter har ändrats. Granska prognosen igen.';

  @override
  String get ledgerBetUnavailable =>
      'Det här Ledger-kontot kan inte lägga prognoser än.';

  @override
  String get ledgerBetCheckStatus => 'Kontrollera prognosens status';

  @override
  String get chartPriceDelayed => 'Fördröjt pris';

  @override
  String get chartMaxLeverage => 'Högsta hävstång';

  @override
  String get chartInstrument => 'Instrument';

  @override
  String get chartYourInvestment => 'Din investering';

  @override
  String get chartBoughtAt => 'Köpt till';

  @override
  String get chartSoldAt => 'Såld till';

  @override
  String get chartManage => 'Hantera';

  @override
  String get chartPositionSize => 'Positionsstorlek';

  @override
  String get chartLeverage => 'Hävstång';

  @override
  String get chartLiquidationPrice => 'Likvidationspris';

  @override
  String get chartYouHold => 'Du äger';

  @override
  String polyPosIfReaches(String side) {
    return 'Om $side når';
  }

  @override
  String get polyPosWorthNow => 'Värde nu';

  @override
  String get polyPosWorthThen => 'Värde då';

  @override
  String get polyPosNow => 'Nu';

  @override
  String polyPosIfWins(String side) {
    return 'Om $side vinner';
  }

  @override
  String polyPosSetSellAt(String percent) {
    return 'Lägg en försäljning på $percent %';
  }

  @override
  String polyPosSinceBoughtAt(String price) {
    return 'sedan du köpte för $price';
  }

  @override
  String get polyPosDragHint =>
      'Dra i nålen för att se vad det skulle vara värt';

  @override
  String polyPosChangeSince(String percent, String price) {
    return '$percent sedan $price';
  }

  @override
  String polyPosYourAvg(String price) {
    return 'Ditt snitt $price';
  }

  @override
  String get chartNoData => 'Ingen diagramdata';

  @override
  String get ledgerBetPrepared =>
      'Spendering aktiverad. Granska din prognos för att fortsätta.';

  @override
  String get moveAddPredictions => 'Lägg till i Prognoser';

  @override
  String get moveAddInvesting => 'Lägg till i Investera';

  @override
  String get moveWithdrawPredictions => 'Ta ut från Prognoser';

  @override
  String get moveWithdrawInvesting => 'Ta ut från Investera';

  @override
  String get moveBuyBitcoin => 'Köp bitcoin';

  @override
  String get dollarDeposit => 'Insättning till Dollar';

  @override
  String get dollarWithdrawal => 'Dollaruttag';

  @override
  String get moveSellBitcoin => 'Sälj bitcoin';

  @override
  String get moveTransfer => 'Flytta pengar';

  @override
  String get moveVerb => 'Flytta';

  @override
  String get moveToBitcoin => 'Flytta till Bitcoin';

  @override
  String get moveAdd => 'Lägg till';

  @override
  String get moveWithdraw => 'Ta ut';

  @override
  String get moveBuy => 'Köp';

  @override
  String get moveSell => 'Sälj';

  @override
  String get moveFailure =>
      'Flytten kunde inte slutföras. Kontrollera dess status innan du försöker igen.';

  @override
  String get moveInvestingBalance => 'Ditt saldo i Investera';

  @override
  String moveAmountArrived(String amount) {
    return '$amount har kommit in på ditt vardagskonto';
  }

  @override
  String moveAmountSentWallet(String amount, String name) {
    return '$amount skickat till $name. Väntar på bekräftelse.';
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
  String get ledgerBetEnableSpending => 'Tillåt spendering för prognoser';

  @override
  String get ledgerSummaryContracts => 'Tillåtna kontrakt';

  @override
  String get ledgerPmEnableShareTrading => 'Tillåt försäljning och inlösen';

  @override
  String get feeBitcoinNetwork => 'Bitcoin-nätverket';

  @override
  String get feeLightningNetwork => 'Lightning-betalning';

  @override
  String get feePredictions => 'Prognoshandel';

  @override
  String get feeConversion => 'Valutaväxling';

  @override
  String get feeApp => 'Appavgift';

  @override
  String get feeNoHistory => 'Inga avgifter under perioden';

  @override
  String get feeTotalPaid => 'Totala avgifter';

  @override
  String feeShareOfTotal(String share) {
    return '$share % av totalen';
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
    return 'Senaste $count minuterna';
  }

  @override
  String get investingMinimumOrderUnknown => 'Under minsta orderstorlek.';

  @override
  String investingMinimumOrder(String amount) {
    return 'Minimum är $amount.';
  }

  @override
  String investingMinimumScaleOrder(String amount) {
    return 'Varje order måste vara minst $amount.';
  }

  @override
  String investingFundingFromBalance(String amount) {
    return '$amount tas från ditt saldo i Investera.';
  }

  @override
  String get investingThinMarket =>
      'Marknaden är tunn just nu. Du kan få ett sämre pris än det som visas.';

  @override
  String get investingFeeApprovalFailed =>
      'Avgiftsgodkännandet slutfördes inte. Försök igen.';

  @override
  String get investingFeeSettingsUnavailable =>
      'Avgiftsinställningarna för Investera kunde inte verifieras. Försök igen.';

  @override
  String get investingViewOrders => 'Visa ordrar';

  @override
  String get investingViewPositions => 'Visa positioner';

  @override
  String get investingBought => 'Köpt';

  @override
  String get investingSold => 'Såld';

  @override
  String get investingBalanceUpdating => 'Ditt saldo uppdateras om en stund.';

  @override
  String get investingNoFillConfirmed => 'Ingen fyllning bekräftad';

  @override
  String get investingPartiallyClosed => 'Delvis stängd';

  @override
  String get investingPositionClosed => 'Position stängd';

  @override
  String get investingAmountClosed => 'Stängt belopp';

  @override
  String get investingExitPrice => 'Utgångspris';

  @override
  String get investingProfitBeforeCosts =>
      'Vinst/förlust (före avgifter och finansiering)';

  @override
  String get investingStillOpen => 'Fortfarande öppen';

  @override
  String get investingOrderAccepted => 'Order lagd';

  @override
  String get investingCloseOrderAccepted => 'Stängningsorder lagd';

  @override
  String get investingOrderPendingFill =>
      'Din order accepterades. Den kan fyllas över tid. Du kan granska eller avbryta den i Investera.';

  @override
  String get investingCurrentPrice => 'Aktuellt pris';

  @override
  String get investingInsufficientBalance =>
      'Inte tillräckligt saldo för den här affären.';

  @override
  String get investingTradeRejected =>
      'Börsen avvisade begäran. Granska dina ordrar innan du försöker igen.';

  @override
  String get investingSubmissionUnknown =>
      'Börsen har inte bekräftat resultatet. Kontrollera dina ordrar och ditt saldo innan du försöker igen.';

  @override
  String get betConfirmingWithVenue => 'Bekräftar med Polymarket…';

  @override
  String get investingConfirmingWithExchange => 'Bekräftar med börsen…';

  @override
  String get investingOrderNotPlaced => 'Ordern gick inte igenom. Inget lades.';

  @override
  String get investingApprovalExpired =>
      'Godkännandet har gått ut. Granska affären och godkänn den igen.';

  @override
  String investingLeverageCapped(int max) {
    return 'Kute begränsar hävstången till ${max}x i din region.';
  }

  @override
  String get investingMarginMode => 'Marginalläge';

  @override
  String get investingCrossMargin => 'Delat saldo';

  @override
  String get investingIsolatedMargin => 'Separat saldo';

  @override
  String get investingReturnOnInvestment => 'Avkastning på investering';

  @override
  String get investingCollateral => 'Säkerhet';

  @override
  String get investingFundingPaid => 'Betald finansiering';

  @override
  String get investingFundingReceived => 'Mottagen finansiering';

  @override
  String get investingDepositsUnavailable =>
      'Insättningar till Investera är tillfälligt otillgängliga';

  @override
  String get investingWithdrawalsUnavailable =>
      'Uttag från Investera är tillfälligt otillgängliga';

  @override
  String get betReceiptCost => 'Kostnad';

  @override
  String get betReceiptPayout => 'Utbetalning om du vinner';

  @override
  String get betReceiptUpdating => 'Slutliga belopp uppdateras.';

  @override
  String get betViewPrediction => 'Visa prognos';

  @override
  String get betSaleProceeds => 'Likvid före avgifter';

  @override
  String get betSaleReturn => 'Uppskattad vinst/förlust före avgifter';

  @override
  String get betAddFundsToPredict => 'Sätt in pengar för att göra prognoser';

  @override
  String get betMarketNotReady =>
      'Marknaden är inte öppen än. Försök igen om en stund.';

  @override
  String get betSaleNoBuyers =>
      'Ingen köper det här utfallet just nu. Du kan vänta eller behålla dina andelar.';

  @override
  String get betSaleTooThin =>
      'Det finns inte tillräckligt med köpare till det här priset. Prova ett mindre belopp eller vänta.';

  @override
  String get betSaleBalanceChanged =>
      'Dina tillgängliga andelar har ändrats. Uppdatera din position och granska igen.';

  @override
  String get betMarketEndedReview =>
      'Marknaden har avslutats. Uppdatera din position för att se tillgängliga åtgärder.';

  @override
  String get betApprovalRefresh =>
      'Ditt godkännande kunde inte verifieras. Granska åtgärden igen.';

  @override
  String get betActionNotCompleted =>
      'Åtgärden slutfördes inte. Kontrollera ditt saldo och din aktivitet innan du försöker igen.';

  @override
  String get investingPerps => 'Perps';

  @override
  String get investingCrypto => 'Krypto';

  @override
  String get investingSpot => 'Spot';

  @override
  String get investingStocks => 'Aktier';

  @override
  String get investingCommodities => 'Råvaror';

  @override
  String get investingIndices => 'Index';

  @override
  String get investingPrelaunch => 'Före lansering';

  @override
  String get investingHip3 => 'HIP-3';

  @override
  String get investingKindOwn => 'Spot';

  @override
  String get investingLowLiquidity => 'Låg likviditet';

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
    return 'Att behålla den här kostar cirka $amount per dag till nuvarande sats.';
  }

  @override
  String investingSlipHoldingPaid(String amount) {
    return 'Till nuvarande sats får den här positionen cirka $amount per dag, och det kan bli en kostnad.';
  }

  @override
  String get investingCancelled => 'Order avbruten';

  @override
  String get investingAllCancelled => 'Ordrar avbrutna';

  @override
  String get investingRecurringStopped => 'Order stoppad';

  @override
  String get investingCancelUnconfirmed =>
      'Avbrytandet är inte bekräftat. Kontrollera dina öppna ordrar innan du försöker igen.';

  @override
  String get investingOrderType => 'Ordertyp';

  @override
  String get investingReference => 'Orderreferens';

  @override
  String get investingCloseRemainderNote =>
      'Ditt saldo uppdateras om en stund. Kontrollera öppna ordrar för eventuell kvarvarande stängningsorder.';

  @override
  String get betSalePending => 'Försäljningsstatus väntar';

  @override
  String get betSalePendingDetail =>
      'Ingen fyllning är bekräftad än. Kontrollera dina positioner och öppna ordrar innan du försöker igen.';

  @override
  String get betClaimUpdating =>
      'Hämtning bekräftad. Det krediterade beloppet uppdateras.';

  @override
  String get betClaimAdded => 'Tillagt i ditt saldo i Prognoser.';

  @override
  String get investingCancellationIncomplete =>
      'Vissa ordrar kunde inte identifieras. Inget avbröts. Uppdatera dina ordrar och försök igen.';

  @override
  String get investingOrderCount => 'Ordrar';

  @override
  String get investingCancellationDetails =>
      'Belopp som redan fyllts ligger kvar på ditt konto.';

  @override
  String get betPreviousOrderChecked =>
      'Tidigare order kontrollerad. Granska dina ordrar och ditt saldo innan du fortsätter.';

  @override
  String get walletPortfolioAction => 'Portfölj';

  @override
  String get seeFullPortfolioAndActivity =>
      'Se hela portföljen och aktiviteten';

  @override
  String get walletActionsWalletChanged =>
      'Plånboken ändrades. Öppna åtgärdsmenyn igen för att fortsätta.';

  @override
  String get ledgerBuilderReviewEach =>
      'Granska varje prognos på din Ledger. Konfiguration eller en osäker inskickning pausar portföljen.';

  @override
  String get ledgerBuilderCashUnknown =>
      'Anslut din Ledger för att verifiera tillgängliga pengar.';

  @override
  String get builderRunPaused =>
      'Portföljen är pausad. Granska statusen ovan innan du fortsätter.';

  @override
  String get builderRunReviewRemaining => 'Granska återstående prognoser';

  @override
  String get builderRunSummary => 'Portföljens inskickningar';

  @override
  String get builderOrderStatusPending =>
      'Orderstatus väntar. Kontrollera dess status innan du fortsätter.';

  @override
  String get investingTwapPending =>
      'Din tidigare tidsstyrda order kan redan vara igång. Nya tidsstyrda ordrar är blockerade tills dess status är känd. Kontrollera ditt Hyperliquid-konto innan du fortsätter.';

  @override
  String get investingTwapPreviouslyAccepted =>
      'Den tidigare tidsstyrda ordern accepterades. Ingen ny order skickades. Granska ditt konto innan du lägger en till.';

  @override
  String get investingTwapPreviouslyRejected =>
      'Den tidigare tidsstyrda ordern accepterades inte. Ingen ny order skickades. Granska ordern innan du försöker igen.';

  @override
  String get investingTwapPreviouslyExpired =>
      'Den tidigare tidsstyrda orderns fönster har tagit slut och resultatet bekräftades aldrig. Ingen ny order skickades. Kontrollera fyllningar på ditt Hyperliquid-konto innan du lägger en till.';

  @override
  String get investingTotal => 'Totalt i Investera';

  @override
  String get predictionsTotal => 'Totalt i Prognoser';

  @override
  String investingInOpenOrders(String amount) {
    return '$amount i öppna ordrar';
  }

  @override
  String get portfolioTabOpen => 'Öppna';

  @override
  String get portfolioTabOrders => 'Ordrar';

  @override
  String get portfolioTabStatistics => 'Statistik';

  @override
  String get portfolioBalanceDollars => 'Dollar';

  @override
  String get portfolioRebalance => 'Balansera om';

  @override
  String get portfolioRebalanceMoving => 'Flyttas till USDB…';

  @override
  String get portfolioRebalanceMovingMinutes =>
      'Flyttas till USDB… tar några minuter';

  @override
  String get portfolioRebalanceHeldOrders => 'Hålls av öppna order';

  @override
  String get portfolioRebalanceHeldMargin =>
      'Behålls som marginal för öppna positioner';

  @override
  String get portfolioRebalanceBelowMinimum =>
      'Under minimibeloppet för att flytta';

  @override
  String get portfolioRebalanceNotNow =>
      'Kunde inte flyttas nu. Tryck på Balansera om för att försöka igen.';

  @override
  String get sendMoreThanAvailable => 'Det är mer än du har tillgängligt.';

  @override
  String get receiveRequestAmount => 'Begär belopp';

  @override
  String get sendRecentRecipients => 'Senaste';

  @override
  String get sendClipboardAddressFound =>
      'Adress hittades i urklipp. Använda den?';

  @override
  String get useIt => 'Använd';

  @override
  String get sendFailedTitle => 'Betalningen skickades inte';

  @override
  String get scannerCameraAccessOff =>
      'Kameraåtkomst är avstängd. Öppna Inställningar för att tillåta den.';

  @override
  String get openSettings => 'Öppna Inställningar';

  @override
  String get sendChooseAccountFirst =>
      'Välj ett tillgängligt konto innan du skickar.';

  @override
  String get sendWaitForFee =>
      'Vänta på nätverksavgiften och granska sedan betalningen.';

  @override
  String get sendFeeEstimateFailed => 'Kunde inte uppskatta nätverksavgiften.';

  @override
  String get lightningInvoiceMemo => 'Betalning till en Kute-användare';

  @override
  String get sendEstimatedNetworkFee => 'Uppskattad nätverksavgift';

  @override
  String get searchInvestmentsHint => 'Sök investeringar';

  @override
  String get searchPredictionsHint => 'Sök prognoser';

  @override
  String get assetDollars => 'Dollar';

  @override
  String get moveSourceDollarsSubtitle => 'Betala med ditt Dollar-saldo';

  @override
  String hwSignKeepDeviceNearby(String device) {
    return 'Håll $device nära och upplåst.';
  }

  @override
  String get hwSignUnlockJadeTitle => 'Lås upp din Jade';

  @override
  String get hwSignUnlockJadeBody => 'Ange din PIN på enheten.';

  @override
  String get hwSignReadyTitle => 'Redo att skicka';

  @override
  String get hwSignReadyBody =>
      'Din enhet har signerat. Inget lämnar din plånbok förrän du skickar.';

  @override
  String get hwSignSendingTitle => 'Skickar din betalning';

  @override
  String get hwSignSendingBody => 'Det tar några sekunder. Håll appen öppen.';

  @override
  String get usdSendTitle => 'Skicka dollar';

  @override
  String get usdSendPickCoin =>
      'Välj vad mottagaren får. Dina dollar växlas på vägen ut.';

  @override
  String get usdSendAddressHint => 'Klistra in mottagarens adress';

  @override
  String usdSendAddressWrongNetwork(String network) {
    return 'Det är inte en $network-adress.';
  }

  @override
  String get usdSendRoutesUnavailable =>
      'Mottagare laddas fortfarande. Försök igen om en stund.';

  @override
  String get usdSendDestinationsUnavailable =>
      'Inga mottagare tillgängliga just nu. Kontrollera din anslutning och försök igen.';

  @override
  String usdSendMinimum(String amount) {
    return 'Det minsta du kan skicka är $amount.';
  }

  @override
  String get usdSendNotEnough => 'Du har inte så många dollar.';

  @override
  String get usdSendFailed => 'Kunde inte skicka. Dina dollar flyttades inte.';

  @override
  String get receiveOneOffTag => 'en betalning';

  @override
  String receiveOneOffExpiresIn(String time) {
    return 'Går ut om $time';
  }

  @override
  String get receiveOneOffLateDepositRepriced =>
      'Sena insättningar kan få ett annat pris.';

  @override
  String get quotedReceiveWrongCoinWarning =>
      'Fel mynt eller nätverk? Dina pengar kan gå förlorade.';

  @override
  String get receiveOneOffNewAddress => 'Hämta en ny adress';

  @override
  String get usdFlowStepCoin => 'Välj ett mynt';

  @override
  String get usdSendAmountSubtitle => 'Hur många dollar skickar du?';

  @override
  String get usdReceiveTitle => 'Ta emot dollar';

  @override
  String get usdReceivePickCoin =>
      'Välj vad som skickas till dig. Det hamnar bland dina dollar.';

  @override
  String get usdReceiveRoutesUnavailable =>
      'Mynt laddas fortfarande. Försök igen om en stund.';

  @override
  String get usdReceiveCoinsUnavailable =>
      'Inga mynt tillgängliga just nu. Kontrollera din anslutning och försök igen.';

  @override
  String get usdReceiveShareStep => 'Dela det här';

  @override
  String usdReceiveShareSubtitle(String asset, String network) {
    return 'Skicka endast $asset på $network till den här adressen.';
  }

  @override
  String get usdReceiveCreating => 'Skapar din adress.';

  @override
  String get receiveAlsoAccepts => 'Tar även emot';

  @override
  String receiveAlsoAcceptsMore(int count) {
    return '+$count';
  }

  @override
  String get receiveCoinsLoading =>
      'Mynt laddas fortfarande. Försök igen om en stund.';

  @override
  String get receiveAlsoAcceptsSubtitle =>
      'Välj vad som skickas till dig. Det kommer in som bitcoin.';

  @override
  String get receivePickNetwork => 'Vilket nätverk?';

  @override
  String get betAdvancedSale => 'Avancerad försäljning';

  @override
  String get betSaleStatusChecked => 'Försäljningsstatus kontrollerad';

  @override
  String get betSaleStatusCheckedDetail =>
      'Granska dina positioner och öppna ordrar för att se hur försäljningen gick.';

  @override
  String get betSoldConfirming => 'Sålt · bekräftas';

  @override
  String get betSaleNotMatched =>
      'Det fanns inga köpare kvar till ditt pris, så inget såldes. Dina andelar är säkra.';

  @override
  String get betSaleFailedOnChain =>
      'Försäljningen matchades men gick inte igenom i nätverket. Andelarna är fortfarande dina.';

  @override
  String betLimitSellPartial(
      String sold, String total, String price, String remaining) {
    return 'Sålde $sold av $total andelar för $price. $remaining andelar är fortfarande till salu till ditt pris.';
  }

  @override
  String get betSaleSettlingNote =>
      'Avvecklas i nätverket. Ditt saldo uppdateras om en stund.';

  @override
  String get betPlacingPrediction => 'Lägger prognos…';

  @override
  String get betMatchedConfirming => 'Matchad · bekräftas';

  @override
  String get betSettingUpWallet => 'Ställer in din prognosplånbok…';

  @override
  String get betSetupSlow =>
      'Ditt Prognoser-konto håller fortfarande på att konfigureras. Det kan ta en minut. Försök igen snart.';

  @override
  String get betSetupFailed =>
      'Ditt Prognoser-konto kunde inte konfigureras klart. Dina pengar är säkra. Försök igen.';

  @override
  String get betVenueBalanceRefused =>
      'Inte tillräckligt saldo eller godkännande för den här marknaden. Dina pengar är säkra. Prova ett mindre belopp.';

  @override
  String get betVenueSettling =>
      'Polymarket håller fortfarande på att avräkna en tidigare affär på ditt saldo. Dina pengar är säkra. Försök igen om en stund.';

  @override
  String get betDepositStillConverting =>
      'Din insättning håller fortfarande på att göras redo att använda. Försök igen om en stund.';

  @override
  String get betPreviousStillPlacing =>
      'Din senaste prognos håller fortfarande på att läggas. Kolla dess status om en stund.';

  @override
  String get betApprovingSpend => 'Godkänner…';

  @override
  String betBuyPartialMarket(String bought, String total, String price) {
    return 'Köpte $bought av $total andelar för $price. Det fanns inga fler säljare till ditt pris, så resten köptes inte.';
  }

  @override
  String betSellPartialMarket(String sold, String total, String price) {
    return 'Sålde $sold av $total andelar för $price. Det fanns inga fler köpare till ditt pris, så resten såldes inte.';
  }

  @override
  String betBuyPartialLimit(String bought, String total, String price) {
    return 'Köpte $bought av $total andelar för $price. Resten väntar till ditt pris i Öppna ordrar.';
  }

  @override
  String get betBuyNotMatched =>
      'Det fanns inga säljare kvar till ditt pris, så inget köptes. Dina pengar användes inte.';

  @override
  String get betBuyFailedOnChain =>
      'Prognosen matchades men gick inte igenom i nätverket. Dina pengar användes inte.';

  @override
  String get sendAlsoSendsTo => 'Skickar även till';

  @override
  String get ledgerSellOrderType => 'Ordertyp';

  @override
  String get ledgerSellAdvancedFixedNote =>
      'Villkoren är låsta. Din Ledger granskar och signerar exakt den här ordern.';

  @override
  String get betSharesToSell => 'Andelar att sälja';

  @override
  String get betPricePerShare => 'Pris per andel';

  @override
  String get betOrderDuration => 'Giltighet';

  @override
  String get betUntilCanceled => 'Tills den avbryts';

  @override
  String get advancedFillsNow => 'Utförs direkt';

  @override
  String get advancedRests => 'Väntar i boken';

  @override
  String get betLimitOrderFilled => 'Limitorder utförd';

  @override
  String betLimitBoughtShares(String shares, String outcome, String price) {
    return 'Köpte $shares andelar av $outcome för $price';
  }

  @override
  String betLimitPriceSteps(String step) {
    return 'Välj ett pris i steg om $step.';
  }

  @override
  String betLimitPriceRange(String low, String high) {
    return 'Välj ett pris från $low till $high.';
  }

  @override
  String betLimitMinimumShares(String count) {
    return 'Den minsta ordern här är $count andelar.';
  }

  @override
  String betSharesInOpenOrders(String count) {
    return '$count andelar i öppna ordrar';
  }

  @override
  String betSellFreeShares(String count) {
    return 'Bara $count andelar är fria att sälja. Resten ligger i dina öppna ordrar.';
  }

  @override
  String get ordersCancelAllTitle => 'Avbryta alla ordrar?';

  @override
  String ordersCancelAllBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Detta tar bort $count öppna ordrar:',
      one: 'Detta tar bort 1 öppen order:',
    );
    return '$_temp0';
  }

  @override
  String get ordersKeep => 'Behåll ordrar';

  @override
  String get betOrderTypeRow => 'Ordertyp';

  @override
  String get betReservedRow => 'Reserverat';

  @override
  String get betProceedsToPredictions => 'Till Prognoser';

  @override
  String get betYourPosition => 'Din position';

  @override
  String get betAdvancedSaleSellingAll => 'Säljer hela din position';

  @override
  String get moveWithdrawDestinationHint =>
      'Välj vad som hamnar på ditt vardagskonto.';

  @override
  String get moveDestDollarsSubtitle => 'Till ditt Dollar-saldo';

  @override
  String get moveConversionOngoing => 'Växling pågår';

  @override
  String get quotedReceiveExpired =>
      'Adressen har gått ut. Skicka ingen ny betalning. Kolla Aktivitet om du redan har betalat.';

  @override
  String quotedReceiveExpectedOutput(String amount) {
    return 'Förväntas ta emot $amount';
  }

  @override
  String get quotedReceiveWalletChanged =>
      'Ditt konto har ändrats. Stäng det här och börja om.';

  @override
  String get onetimeRefundAddressTitle => 'Returadress';

  @override
  String get optionalLabel => 'Valfritt';

  @override
  String get quotedReceiveReturnsTo => 'Returneras till';

  @override
  String activityReturnedTo(String address, String network) {
    return 'Returnerad till $address på $network';
  }

  @override
  String stepUpReasonWithdrawWithSourceFee(
      String amount, String fee, String total) {
    return 'Bekräfta uttag på $amount, med upp till $fee i nätverksavgift. Högsta debitering: $total.';
  }

  @override
  String get errorCopyActivationFeeUnavailable =>
      'Kunde inte kontrollera nätverkets aktiveringsavgift. Försök igen.';

  @override
  String get errorCopyActivationFeeChanged =>
      'Nätverkets aktiveringsavgift har ändrats. Granska uttaget igen.';

  @override
  String get errorCopyActivationFeeBalanceRequired =>
      'Lämna 1 USDC tillgängligt för nätverkets aktiveringsavgift och försök sedan igen.';

  @override
  String get salProgressPreparing => 'Förbereder ditt svar…';

  @override
  String get salProgressReading => 'Läser din fråga…';

  @override
  String get salProgressConnecting => 'Kopplar ihop detaljerna…';

  @override
  String get salProgressWriting => 'Formulerar svaret…';

  @override
  String get salProgressChecking => 'Kontrollerar detaljerna…';

  @override
  String get receiveOwnRefundAddress =>
      'Använd din egen plånboksadress som inte kräver memo eller tagg för återbetalningar.';

  @override
  String get standingDepositsRefund => 'Begär återbetalning';

  @override
  String get standingDepositsRefundRequested =>
      'Återbetalning begärd. Den har inte skickats än.';

  @override
  String get standingDepositsRefundNote =>
      'Returnera insättningen till en adress du kontrollerar på källnätverket. Nätverksavgifter kan tillkomma.';

  @override
  String get standingDepositsOperatorRefund =>
      'Den här insättningen behöver hjälp från leverantören för att returneras.';

  @override
  String get standingDepositsUnknownRefund =>
      'Återbetalningsstatus kontrolleras. Skicka inte en ny begäran.';

  @override
  String get activityNeedsReturn => 'Behöver returneras';

  @override
  String get activityReturnRequested => 'Retur begärd';

  @override
  String get betOrderAcceptedPendingFill =>
      'Ordern accepterades. Kontrollera dina positioner och öppna ordrar för fyllningen.';

  @override
  String get betAccountUnavailable =>
      'Kunde inte verifiera ditt Prognoser-konto. Uppdatera Prognoser och försök igen.';

  @override
  String get betConnectionUnavailable =>
      'Kunde inte nå Polymarket. Kontrollera din anslutning och försök igen.';

  @override
  String get betConnectionSlowNotSent =>
      'Din anslutning är långsam och den här ordern gick inte igenom.';

  @override
  String get betFeesUnavailable =>
      'Kunde inte verifiera handelsavgifterna. Uppdatera uppskattningen och försök igen.';

  @override
  String get betMarketUnavailable =>
      'Marknaden är inte redo att ta emot ordern. Uppdatera marknaden och försök igen.';

  @override
  String get betOrderFormatRejected =>
      'Polymarket avvisade orderformatet. Ingen order lades.';

  @override
  String get betBuyLiquidityUnavailable =>
      'Det finns inte tillräckligt med andelar till det här priset. Prova ett mindre belopp eller vänta.';

  @override
  String get betSideMismatchStopped =>
      'Ordern stämde inte med den sida du valde, så inget lades. Kontrollera ditt val och försök igen.';

  @override
  String betBuyFillsUpTo(String amount) {
    return 'Upp till $amount kan fyllas nu till det här priset. Inget köptes. Prova det beloppet eller mindre.';
  }

  @override
  String betBuyPriceMoved(String price, String limit) {
    return 'Priset rörde sig till $price, över din gräns på $limit, så inget köptes. Försök igen till det nya priset.';
  }

  @override
  String betSlipMaxAt(String price) {
    return 'Upp till $price per andel';
  }

  @override
  String betRetryAtPrice(String price) {
    return 'Försök igen till $price';
  }

  @override
  String betSellPriceMoved(String price, String limit) {
    return 'Priset rörde sig till $price, under din gräns på $limit, så inget såldes. Försök igen till det nya priset.';
  }

  @override
  String get walletsInvestingAndPredictions => 'Investera och Prognoser';

  @override
  String get walletsEvmKey => 'Nyckel för Investera och Prognoser';

  @override
  String get walletsInvestingAccount => 'Investera-konto';

  @override
  String get walletsInvestingAccountNote =>
      'Dina pengar i Investera på Hyperliquid finns på den här adressen. Det är adressen till din nyckel för Investera och Prognoser. Säker att dela. Den ger ingen åtkomst till dina pengar.';

  @override
  String get walletsPredictionsWallet => 'Plånbok för Prognoser';

  @override
  String get walletsPredictionsWalletNote =>
      'Dina pengar i Prognoser finns i den här smarta plånboken på Polymarket, som styrs av din nyckel för Investera och Prognoser. Säker att dela. Den ger ingen åtkomst till dina pengar.';

  @override
  String get walletsEvmNotSetUp => 'Inte konfigurerad än';

  @override
  String get walletsEvmFormatStandard => 'Standardformat';

  @override
  String get walletsEvmFormatLegacy => 'Äldre format';

  @override
  String get walletsPrivateKey => 'Privat nyckel';

  @override
  String get walletsPrivateKeyWarning =>
      'Den som har den här nyckeln kontrollerar dina pengar i Investera och Prognoser. Dela den aldrig.';

  @override
  String get walletsShowPrivateKey => 'Visa nyckel';

  @override
  String get walletsPrivateKeyCopied =>
      'Nyckel kopierad. Urklipp rensas om 60 sekunder.';

  @override
  String get walletsPrivateKeyUnavailable =>
      'Kunde inte läsa nyckeln. Försök igen.';

  @override
  String get settingsNotifications => 'Notiser';

  @override
  String get settingsNotificationsOn => 'På';

  @override
  String get settingsNotificationsOffTapToTurnOn => 'Av · Tryck för att slå på';

  @override
  String get settingsNotificationsOffOpenSystemSettings =>
      'Av · Slå på i enhetens Inställningar';

  @override
  String get settingsNotificationsSystemSettingsHint =>
      'Slå på notiser för Kute i enhetens Inställningar.';

  @override
  String get buyUnavailableTitle => 'Köp är inte tillgängligt';

  @override
  String get buyUnavailableBody =>
      'Inga köpleverantörer är tillgängliga just nu.';

  @override
  String get capabilityComingSoon => 'Kommer snart.';

  @override
  String get capabilityRegionRestricted =>
      'Den här funktionen är begränsad i den region som din internetanslutning verkar befinna sig i. Om du inte är där, kontrollera dina VPN-inställningar.';

  @override
  String get capabilityUpdateRequired =>
      'Uppdatera Kute till senaste versionen för att använda den här funktionen.';

  @override
  String get capabilityDeviceRestricted =>
      'Den här funktionen är inte tillgänglig på den här enheten.';

  @override
  String get capabilityAccountRestricted =>
      'Den här funktionen är inte tillgänglig för ditt konto än.';

  @override
  String get capabilityCountryUnknown =>
      'Det gick inte att verifiera din region med Kute. Försök igen.';

  @override
  String get capabilityPolicyUnavailable =>
      'Det gick inte att kontrollera tillgängligheten med Kute. Försök igen.';

  @override
  String get capabilityOfflineGrace =>
      'Kute kan inte nås just nu. Detta är fortfarande tillgängligt enligt din senaste kontroll.';

  @override
  String get capabilityUnavailable =>
      'Den här funktionen är inte tillgänglig i Kute just nu.';

  @override
  String leverageCapExceeded(int maxLeverage) {
    return 'Hävstång över ${maxLeverage}x är inte tillgänglig i din region.';
  }

  @override
  String providerRegionRestricted(String provider) {
    return '$provider är begränsat i den region som din internetanslutning verkar befinna sig i. Om du inte är där, kontrollera dina VPN-inställningar.';
  }

  @override
  String providerAvailabilityUnknown(String provider) {
    return 'Det gick inte att verifiera tillgängligheten med $provider. Försök igen.';
  }

  @override
  String get tradingNotAvailableInRegion =>
      'Investera är inte tillgängligt i din region.';

  @override
  String get gateNotAvailableFromConnection =>
      'Inte tillgängligt från den här anslutningen';

  @override
  String get gatePredictionsUnavailable => 'Prognoser är inte tillgängligt';

  @override
  String get gateInvestingUnavailable => 'Investera är inte tillgängligt';

  @override
  String get capabilityRegionTitle => 'Inte tillgängligt i din region';

  @override
  String get capabilityNotAvailableNow => 'Inte tillgängligt just nu';

  @override
  String capabilityRegionTitleNamed(String regions) {
    return 'Inte tillgängligt i $regions';
  }

  @override
  String get capabilityRegionCheckVpn =>
      'Om du inte är där, kontrollera dina VPN-inställningar.';

  @override
  String get checkConnection => 'Kontrollera anslutningen';

  @override
  String get gateUnavailableTitle => 'Inte tillgängligt';

  @override
  String get ledgerInvestingUnavailable =>
      'Investera med Ledger är inte tillgängligt just nu.';

  @override
  String get ledgerPredictionsUnavailable =>
      'Prognoser med Ledger är inte tillgängligt just nu.';

  @override
  String get salActionUnavailable => 'Den åtgärden är inte tillgänglig.';

  @override
  String get salPredictionMarketUnavailable =>
      'Den här prognosmarknaden är inte tillgänglig.';

  @override
  String get salMarketUnavailable => 'Den här marknaden är inte tillgänglig.';

  @override
  String get salOpenFromOrder =>
      'Öppna Fråga Sal från ordern för att använda den kontrollen.';

  @override
  String get salCouldNotOpenMarket =>
      'Kunde inte öppna marknaden. Försök igen.';

  @override
  String get sendUnsupportedAddressFormat =>
      'Adressformatet stöds inte eller är ogiltigt';

  @override
  String get errorCopyDepositTermsChanged =>
      'Insättningsvillkoren har ändrats. Försök igen.';

  @override
  String get errorCopyReusableDepositTermsChanged =>
      'Villkoren för återanvändbar insättning har ändrats. Använd en engångsadress för insättning.';

  @override
  String get errorCopyFeesUnavailable =>
      'Kunde inte ladda avgifterna. Försök igen.';

  @override
  String get errorCopyWalletNameLength =>
      'Ange ett plånboksnamn på högst 60 tecken.';

  @override
  String get errorCopyUnsupportedAddressType =>
      'Välj en Bitcoin-adresstyp som stöds.';

  @override
  String get errorCopyInvalidTwelveWords =>
      'Ange en giltig återställningsfras på 12 ord.';

  @override
  String get feeUiEstimatedFees => 'Uppskattade avgifter';

  @override
  String get feeUiNetworkActivation => 'Nätverksaktivering';

  @override
  String get feeUiNetworkActivationUpTo => 'Nätverksaktivering (upp till)';

  @override
  String get feeUiFeeSettingsUnavailable => 'Avgiftsinställningar saknas';

  @override
  String get fillExecutionPrice => 'Avslutspris';

  @override
  String get fillDirection => 'Riktning';

  @override
  String get fillId => 'Fyllnings-ID';

  @override
  String get ledgerTotalWithdrawal => 'Totalt uttag';

  @override
  String get hlFillLiquidated => 'Position likviderad';

  @override
  String get hlFillBoughtAsset => 'Köpt tillgång';

  @override
  String get hlFillSoldAsset => 'Såld tillgång';

  @override
  String get hlFillOpened => 'Öppnade position';

  @override
  String get hlFillClosed => 'Stängde position';

  @override
  String get hlFillReversed => 'Vände position';

  @override
  String get hlFillAdded => 'Ökade position';

  @override
  String get hlFillReduced => 'Minskade position';

  @override
  String get hlFillTradeFilled => 'Affär fylld';

  @override
  String notificationsNewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nya notiser',
      one: '1 ny notis',
    );
    return '$_temp0';
  }

  @override
  String get notificationsSheetTitle => 'Dina notiser';

  @override
  String get notificationsLoadFailedRetry =>
      'Kunde inte ladda notiser. Försök igen';

  @override
  String get notificationsEmpty =>
      'Avgjorda prognoser och stängda affärer visas här.';

  @override
  String get hlActivityRefreshFailedRetry =>
      'Kunde inte uppdatera affärer. Försök igen';

  @override
  String poweredByProvider(String provider) {
    return 'Drivs av $provider';
  }

  @override
  String comingSoonWorkingOn(String title) {
    return 'Vi jobbar hårt för att ta $title till Kute. Håll utkik!';
  }

  @override
  String pendingDepositArriving(String amount) {
    return '≈ $amount på väg in · insättning behandlas';
  }

  @override
  String pendingWithdrawalLeaving(String amount) {
    return '≈ $amount på väg ut · uttag behandlas';
  }

  @override
  String get btcPredictPriceToBeat => 'Pris att slå';

  @override
  String get liveBadge => 'Live';

  @override
  String get addWalletCreateNew => 'Skapa ny plånbok';

  @override
  String get addWalletCreateNewSubtitle => 'Snabb start för vardagsköp.';

  @override
  String get addWalletRecover => 'Återställ plånbok';

  @override
  String get addWalletRecoverSubtitle => 'Återställ med 12/24 ord.';

  @override
  String get addWalletSeedSignerSubtitle =>
      'Luftisolerad gör-det-själv-signerare';

  @override
  String get addWalletKruxSubtitle =>
      'Luftisolerad signerare med öppen källkod';

  @override
  String get addWalletOther => 'Annan plånbok';

  @override
  String get addWalletOtherSubtitle => 'QR-kod, fil eller klistra in';

  @override
  String get addWalletTrackSubtitle =>
      'Bevaka valfri Bitcoin-adress (endast visning).';

  @override
  String addWalletImportDevice(String device) {
    return 'Importera $device';
  }

  @override
  String get addWalletImportWallet => 'Importera plånbok';

  @override
  String get btcSetupSubtitle =>
      'Skapa en ny plånbok eller återställ en du redan har.';

  @override
  String get btcSetupCreateSubtitle =>
      'En separat plånbok med en ny återställningsfras på 12 ord.';

  @override
  String get btcSetupRecoverTitle => 'Återställ med 12 ord';

  @override
  String get btcSetupRecoverSubtitle =>
      'Återställ din Bitcoin-plånbok med dess återställningsfras.';

  @override
  String get btcSetupUnlockFirst =>
      'Lås upp Kute innan du lägger till en plånbok.';

  @override
  String get btcSetupCreateFailed =>
      'Kunde inte skapa Bitcoin-plånboken. Kontrollera namnet och försök igen.';

  @override
  String get btcSetupCreateTitle => 'Skapa Bitcoin-plånbok';

  @override
  String get btcSetupCreateBody =>
      'Skicka och ta emot Bitcoin med en separat återställningsfras på 12 ord.';

  @override
  String get btcSetupBackupTitle => 'Säkerhetskopiera dina 12 ord';

  @override
  String get btcSetupBackupBody =>
      'Skriv ner dem på ett säkert ställe. Du behöver dem för att återställa plånboken.';

  @override
  String get btcSetupCreateOrRecover => 'Skapa eller återställ med 12 ord';

  @override
  String get kuteTagline01 =>
      'Det gamla systemet byggdes inte för dig. Så vi byggde ett nytt.';

  @override
  String get kuteTagline02 =>
      'De gjorde pengar krångliga. Vi gjorde dem enkla.';

  @override
  String get kuteTagline03 =>
      'Du behöver ingen tillåtelse för att bygga förmögenhet.';

  @override
  String get kuteTagline04 => 'Dina pengar. Din framtid. Dina villkor.';

  @override
  String get kuteTagline05 => 'Äg lite i dag. Äg din framtid i morgon.';

  @override
  String get kuteTagline06 => 'Sluta hyra din framtid. Börja äga den.';

  @override
  String get kuteTagline07 => 'Framtiden tillhör dem som bygger den.';

  @override
  String get kuteTagline08 => 'Du ligger inte efter. Du har bara börjat.';

  @override
  String get kuteTagline09 => 'Stora saker börjar smått.';

  @override
  String get kuteTagline10 =>
      'Det svåraste är att börja. Det har du redan gjort.';

  @override
  String get kuteTagline11 =>
      'Ljusare dagar kommer inte av sig själva. Du bygger dem.';

  @override
  String get kuteTagline12 =>
      'Bästa tiden att börja var i går. Näst bästa är nu.';

  @override
  String get splashTagline => 'Förändring börjar med dig';

  @override
  String get shareCodeTitle => 'Bjud in vänner, tjäna tillsammans';

  @override
  String get shareCodeStartUsing => 'Börja använda Kute';

  @override
  String get shareCodeSettingUp => 'Skapar din kod…';

  @override
  String get shareCodeTimedOut =>
      'Din kod skapas. Du hittar den när som helst i Inställningar → Värvningsprogram.';

  @override
  String get referrerCaptureInvalid =>
      'Vi kunde inte verifiera din inbjudningskod. Ange den manuellt om du har en.';

  @override
  String get referrerCodeNotFound =>
      'Vi hittade inte koden. Dubbelkolla med din vän.';

  @override
  String get referrerCodeNetwork =>
      'Kunde inte verifiera koden. Kontrollera din anslutning och försök igen.';

  @override
  String referrerPartnerInvite(String tier) {
    return 'Partnerinbjudan: $tier';
  }

  @override
  String get referrerGotCode => 'Har du en väns kod?';

  @override
  String get referrerCodeAdded => 'Kod tillagd';

  @override
  String get referrerAddLater =>
      'Du kan också lägga till den senare under Inställningar → Värvningsprogram (inom 7 dagar).';

  @override
  String get referrerSkip => 'Hoppa över, jag har ingen kod';

  @override
  String get recoverBtcFailed =>
      'Kunde inte återställa Bitcoin-plånboken. Kontrollera de 12 orden och försök igen.';

  @override
  String get recoverOriginalAddressType => 'Ursprunglig adresstyp';

  @override
  String get recoverOriginalAddressTypeSubtitle =>
      'Välj typen som används av plånboken du återställer.';

  @override
  String recoverAddressesStartWith(String prefix) {
    return 'Adresser börjar med $prefix';
  }

  @override
  String recoverPasskeyCreated(String date) {
    return 'Skapad $date';
  }

  @override
  String get recoverFoundOnDevice =>
      'Hittades på den här enheten. Kontrollera att saldot ser rätt ut innan du återställer.';

  @override
  String get recoverOlderVersionSection =>
      'Från en äldre version på den här telefonen';

  @override
  String get recoverOlderVersionWallet => 'Plånbok från en äldre version';

  @override
  String get recoverOlderVersionNeedsPin =>
      'Öppnas med PIN-koden den versionen använde';

  @override
  String get recoverOlderVersionIcloud => 'Sparad i iCloud-nyckelring';

  @override
  String get recoverOlderVersionEnterPin =>
      'Ange PIN-koden den versionen använde';

  @override
  String get recoverOlderVersionFailed =>
      'Den här kopian kunde inte återställas.';

  @override
  String get restoreRescueOfferBody =>
      'Kopior av dina plånböcker från en äldre version av Kute finns kvar på den här telefonen. Använda dem i stället för att börja om?';

  @override
  String get restoreRescueOfferConfirm => 'Använd de sparade kopiorna';

  @override
  String recoverConfirmWallet(String wallet) {
    return 'Bekräfta för att öppna $wallet.';
  }

  @override
  String get btcSetupCreateTitleShort => 'Skapa ny plånbok';

  @override
  String get btcSetupWalletNameHint => 'Plånboksnamn';

  @override
  String get salControlUnavailable =>
      'Den kontrollen är inte tillgänglig på den här skärmen.';

  @override
  String get salChatWith => 'Chatta med Sal';

  @override
  String get salUnavailable => 'Sal är inte tillgänglig just nu.';

  @override
  String get salDisclaimer =>
      'Faktabaserad AI-information. Inte investeringsrådgivning.';

  @override
  String get salAskQuestionHint => 'Ställ en fråga';

  @override
  String get salStopResponse => 'Stoppa svaret';

  @override
  String get salSendQuestion => 'Skicka fråga';

  @override
  String get salPrivateDetailsRemoved => 'Privata uppgifter borttagna';

  @override
  String get salPrivateInputBlocked =>
      'Ta bort privata uppgifter som plånboksadresser, återställningsfraser, e-postadresser eller personliga kontobelopp och ställ sedan en allmän fråga.';

  @override
  String get salAlreadyAccepted =>
      'Den här frågan har redan accepterats. Den har inte använt en till fråga från din dagliga kvot.';

  @override
  String get salResponseStopped => 'Svaret stoppades.';

  @override
  String get salResponseStoppedEarly => 'Svaret stoppades innan det var klart.';

  @override
  String get salResetNextDaily => 'vid nästa dagliga återställning';

  @override
  String salResetAt(String time, String day, String month) {
    return 'kl. $time den $day/$month';
  }

  @override
  String salDailyLimit(String reset) {
    return 'Du har använt dagens frågor. Din kvot återställs $reset. Du kan fortfarande söka marknader.';
  }

  @override
  String salRetryInMinutes(int minutes) {
    return 'om cirka $minutes minuter';
  }

  @override
  String get salRetryInAMinute => 'om cirka en minut';

  @override
  String get salRetryInAMoment => 'om en stund';

  @override
  String salRateLimited(String when) {
    return 'Du har nått din frågegräns för tillfället. Fråga igen $when.';
  }

  @override
  String get salCouldNotCompose =>
      'Förlåt, jag kunde inte formulera det just nu. Kan du omformulera?';

  @override
  String get salStubReceiveLightning =>
      'I Kute trycker du på Ta emot och väljer vardagsplånboken. Du kan dela dess Lightning-adress eller QR-kod. För att be om ett visst belopp öppnar du ”Fler alternativ”, väljer ”Begär ett visst belopp”, anger beloppet och trycker på ”Skapa begäran”. Dela begäran eller QR-koden med avsändaren. Ett vanligt Bitcoin-, hårdvaru- eller bevakningskonto tar emot on-chain. Välj vardagsplånboken för att ta emot via Lightning.';

  @override
  String get salStubReceiveBitcoin =>
      'I Kute trycker du på Ta emot och väljer kontot som ska ta emot dina Bitcoin. Dela dess Bitcoin-adress eller QR-kod med avsändaren. Vardagsplånboken stöder även Lightning. Ett vanligt Bitcoin-konto tar emot direkt on-chain.';

  @override
  String get salStubSendBuy =>
      'I Kute trycker du på Ta emot för att få Bitcoin från en annan plånbok. För att köpa trycker du på Köp på Hem och följer köpflödet för Cash App. För att skicka trycker du på Skicka, väljer avsändarkonto, anger beloppet och skannar eller klistrar in mottagaren under ”Skicka till”. Granska mottagare och avgift och bekräfta sedan betalningen. Vanliga Bitcoin-konton skickar on-chain. Vardagsplånboken stöder även Lightning. Att öppna en position i bitcoin i Investera lägger inga Bitcoin i en plånbok.';

  @override
  String get salStubWallets =>
      'Kute har en vardagsplånbok för Bitcoin och Lightning. Under Lägg till plånbok skapar ”Bitcoin-plånbok” ett separat on-chain-konto med en ny återställningsfras på 12 ord, eller återställer en befintlig fras. Dess säkerhetskopia visas separat under Seeds. Bevakningskonton följer Bitcoin utan att lagra signeringsnycklar. Håll alla återställningsord privata och ange dem bara på plånbokens återställningsskärm, aldrig hos Sal.';

  @override
  String get salStubLimitOrder =>
      'En limitorder anger det högsta pris du betalar när du köper eller det lägsta pris du accepterar när du säljer. Den kan fyllas delvis eller förbli ofylld om marknaden inte når det priset.';

  @override
  String get salStubLeverage =>
      'Hävstång skapar en exponering som är större än marginalen bakom en position. Den förstärker vinster och förluster. Likvidation kan ske när marginalen inte längre uppfyller marknadens krav på underhållsmarginal.';

  @override
  String get salStubFunding =>
      'Perpetuella kontrakt har inget förfallodatum. Finansieringsbetalningar mellan long- och short-positioner hjälper till att hålla kontraktspriset nära referenspriset. Satsen och vem som betalar kan ändras.';

  @override
  String get salStubRecoveryPhrase =>
      'En återställningsfras kan återställa åtkomsten till en plånbok. Den som har den kan få kontroll över plånboken. Håll den privat och klistra aldrig in den hos Sal eller i en supportchatt.';

  @override
  String get salStubApy =>
      'APY beskriver en årlig avkastning inklusive ränta på ränta. En visad sats kan ändras och garanterar inte framtida avkastning.';

  @override
  String get salStubPredictionMarket =>
      'En prognosmarknad handlar med kontrakt kopplade till en angiven händelse. Marknadens publicerade regler för avgörande bestämmer resultatet. Priserna speglar handelsaktivitet och är ingen garanti för utfallet.';

  @override
  String get salStubStocksPerps =>
      'En aktie representerar ägande i ett företag. Ett perpetuellt kontrakt är ett derivat utan förfallodatum och kan innebära finansierings- och likvidationsrisk. Ett aktiekopplat perpetuellt kontrakt ger inget ägande av företagets aktier.';

  @override
  String get salStubOffline =>
      'Sal kan inte hämta aktuell offentlig information just nu. Försök igen snart. Du kan fortfarande ställa en allmän fråga om ordertyper, hävstång eller prognosmarknader.';

  @override
  String get salStubLiveUnavailable => 'Live-information är inte tillgänglig.';

  @override
  String searchNoResultsFor(String query) {
    return 'Inga resultat för ”$query”';
  }

  @override
  String get searchTypeToSearchMarkets => 'Skriv för att söka marknader';

  @override
  String get searchMarketsHint => 'Sök marknader';

  @override
  String get searchYourWallet => 'Sök i din plånbok';

  @override
  String get searchNoMatchingActivity => 'Ingen matchande aktivitet';

  @override
  String searchYourPosition(String outcome) {
    return 'Din position · $outcome';
  }

  @override
  String searchMoreWaysToTrade(int count, String ticker) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ytterligare $count sätt att handla $ticker',
      one: 'Ytterligare 1 sätt att handla $ticker',
    );
    return '$_temp0';
  }

  @override
  String get searchSearchingMarkets => 'Söker marknader…';

  @override
  String get searchFilterAll => 'Alla';

  @override
  String get searchSearching => 'Söker…';

  @override
  String get salViewMarket => 'Visa marknad';

  @override
  String get salPredictionsMarket => 'Prognosmarknad';

  @override
  String get salMarket => 'Marknad';

  @override
  String get salStockLinkedInvestingMarket => 'Aktiekopplad Investera-marknad';

  @override
  String get salCryptoInvestingMarket => 'Krypto-marknad i Investera';

  @override
  String get salSpotMarket => 'Spotmarknad';

  @override
  String get salStockLinkedSpotMarket => 'Aktiekopplad spotmarknad';

  @override
  String get salInvestingMarket => 'Investera-marknad';

  @override
  String salSemanticsLabel(String label) {
    return 'Sal. $label';
  }

  @override
  String get salSectionPublicActivity => 'Offentlig aktivitet';

  @override
  String get salMarkPrice => 'Markeringspris';

  @override
  String get salResolutionRules => 'Regler för avgörande';

  @override
  String get salStockLinkedDisclaimer =>
      'Aktiekopplad produkt, inget ägande av de underliggande aktierna.';

  @override
  String salAsOf(String date) {
    return 'Per $date';
  }

  @override
  String get salShowLess => 'Visa mindre';

  @override
  String salShowMore(int count) {
    return 'Visa $count till';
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
  String get salCouldNotOpenSource => 'Kunde inte öppna källan.';

  @override
  String get tnPredictionWon => 'Prognos vunnen';

  @override
  String get tnPredictionLost => 'Prognos förlorad';

  @override
  String get tnPredictionSettled => 'Prognos avräknad';

  @override
  String get tnPredictionBought => 'Prognos köpt';

  @override
  String get tnPredictionSold => 'Prognos såld';

  @override
  String get tnTradeClosedProfit => 'Affär stängd med vinst';

  @override
  String get tnTradeClosed => 'Affär stängd';

  @override
  String get tnClosingFill => 'Stängande fyllning';

  @override
  String get tnSettlementPayout => 'Utbetalning vid avräkning';

  @override
  String get tnPositionCostBasis => 'Positionens anskaffningsvärde';

  @override
  String get tnReturnLessCost => 'Avkastning minus anskaffningsvärde';

  @override
  String get tnProfitDetails => 'Vinstdetaljer';

  @override
  String get tnFeesMayAffect => 'Ytterligare avgifter kan påverka nettovinsten';

  @override
  String get tnResult => 'Resultat';

  @override
  String get tnCheckClaimStatus =>
      'Öppna Positioner för att kontrollera hämtningsstatus';

  @override
  String get tnNetProfit => 'Nettovinst';

  @override
  String get tnTradingPnl => 'Vinster från affärer';

  @override
  String get tnAllTradingFees => 'Allt courtage';

  @override
  String get tnFunding => 'Finansiering mottagen/betald';

  @override
  String get tnIncludes => 'Inkluderar';

  @override
  String get tnIncludesAllCloses =>
      'Öppning, delstängningar och slutlig stängning';

  @override
  String get tnClosedPnlExchange => 'Stängda vinster (börs)';

  @override
  String get tnFillFee => 'Fyllningsavgift';

  @override
  String get tnFilledSize => 'Fylld storlek';

  @override
  String get tnFillPrice => 'Fyllnadspris';

  @override
  String get tnAccounting => 'Redovisning';

  @override
  String get tnSeeTradeHistory =>
      'Se affärshistoriken för alla avgifter och all finansiering';

  @override
  String get tnClaimCredited => 'Hämtning krediterad';

  @override
  String get tnAverageFillPrice => 'Genomsnittligt fyllnadspris';

  @override
  String get tnTransaction => 'Transaktion';

  @override
  String get tnFullPosition => 'Hela positionen';

  @override
  String get tnPrediction => 'Prognos';

  @override
  String txValueAtTx(String value, String change) {
    return 'Värde vid tx: $value  ($change %)';
  }

  @override
  String get txTypeToken => 'Token';

  @override
  String get txTypeOnChainWithdrawal => 'On-chain-uttag';

  @override
  String get txTypeOnChain => 'On-chain';

  @override
  String get txTypeUnknown => 'Okänd';

  @override
  String get openInvestPlacementFailed => 'Placeringen misslyckades';

  @override
  String get openInvestUpdatingPosition => 'Uppdaterar position…';

  @override
  String get openInvestOpenPredictions => 'Öppna prognoser';

  @override
  String get openInvestPositionsUnavailable => 'Positioner saknas';

  @override
  String get openInvestNoOpenPredictions => 'Inga öppna prognoser';

  @override
  String get openInvestNoOpenInvestments => 'Inga öppna investeringar';

  @override
  String openInvestHeld(String amount) {
    return '$amount innehav';
  }

  @override
  String get walletNotFound => 'Plånboken hittades inte';

  @override
  String get settingsSupportInfo => 'Supportinfo';

  @override
  String get settingsAppVersion => 'Appversion';

  @override
  String get settingsAffiliateId => 'Användarnummer';

  @override
  String get settingsAffiliateIdNotRegistered => 'Inte registrerad än';

  @override
  String get feeVendorLightningRouting => 'Lightning-routning';

  @override
  String liveSince(String time) {
    return 'sedan $time';
  }

  @override
  String get jadeBluetoothPermission =>
      'Bluetooth-behörighet nekad. Aktivera den i Inställningar.';

  @override
  String get jadeBluetoothOff =>
      'Bluetooth är inte tillgängligt. Slå på Bluetooth och försök igen.';

  @override
  String get jadeScanFailed => 'Bluetooth-sökningen misslyckades. Försök igen.';

  @override
  String get jadeDisconnected =>
      'Jade kopplades från. Anslut igen och försök på nytt.';

  @override
  String get jadePinAuthFailed =>
      'PIN-autentiseringen misslyckades. Försök igen.';

  @override
  String get jadeNotConnected => 'Jade är inte ansluten eller autentiserad';

  @override
  String get jadeCancelledOnDevice => 'Åtgärden avbröts på Jade-enheten.';

  @override
  String get jadeBadParams =>
      'Ogiltiga parametrar skickades till Jade. Försök igen.';

  @override
  String get jadeCommunicationError =>
      'Kommunikationsfel med Jade. Anslut igen.';

  @override
  String get jadeLocked => 'Jade är inte upplåst. Ange din PIN.';

  @override
  String get jadeWrongPin =>
      'Fel PIN angiven. Obs! 3 misslyckade försök återställer enheten.';

  @override
  String get jadeNotAJade =>
      'Enheten är inte en Blockstream Jade. Kontrollera din enhet.';

  @override
  String get jadeNotFound =>
      'Ingen Jade hittades. Kontrollera att:\n1. Jade är påslagen\n2. Bluetooth är aktiverat på Jade och din telefon\n\nTips: Du kan också använda QR-läge för att skanna din xpub.';

  @override
  String get jadePinServerUnreachable =>
      'Kan inte nå PIN-servern. Kontrollera din internetanslutning eller använd QR-läge.';

  @override
  String get jadePinServerEmpty =>
      'PIN-servern returnerade ett tomt svar. Kontrollera din internetanslutning eller prova QR-läge.';

  @override
  String get jadePinServerBlockstream =>
      'Kan inte nå Blockstreams PIN-server. Kontrollera din internetanslutning eller använd QR-läge i stället.';

  @override
  String get betConfirmedAppearing =>
      'Bekräftad. Visas snart bland dina prognoser…';

  @override
  String get hlDepositArrivedPricesMoved =>
      'Din insättning har kommit in. Priserna har ändrats sedan du bekräftade. Öppna ordern igen för att lägga den.';

  @override
  String get hlFundsTimeout => 'Pengarna kom inte fram i tid. Försök igen.';

  @override
  String get betAutofireFundsTimeout =>
      'Dina pengar är säkra i ditt Polymarket-saldo, men prognosen kunde inte läggas automatiskt. Öppna Prognoser och tryck för att lägga den igen. Det bör gå direkt.';

  @override
  String get betAutofireBookUnavailable =>
      'Kunde inte nå Polymarket för att lägga prognosen. Dina pengar är säkra i ditt Polymarket-saldo. Försök igen.';

  @override
  String get moveInvestingDepositsUnavailable =>
      'Insättningar till Investera är tillfälligt otillgängliga.';

  @override
  String get movePredictionsWalletNotReady =>
      'Plånboken för Prognoser är inte redo än.';

  @override
  String get predictionsUnreachableNothingSent =>
      'Prognoser kan inte nås just nu. Inget skickades. Kontrollera din anslutning och försök igen.';

  @override
  String get moveDepositRouteUnavailable =>
      'Den här insättningsvägen är tillfälligt otillgänglig. Försök igen senare.';

  @override
  String get moveWalletNotReady =>
      'Plånboken är inte redo än. Försök igen om en stund.';

  @override
  String get moveSelectCurrency => 'Välj valuta';

  @override
  String get moveLedgerMakeFundsAvailable =>
      'Öppna Prognoser och välj Gör pengarna tillgängliga för att bekräfta på din Ledger.';

  @override
  String get moveEstimatedConversionCost => 'Uppskattad växlingskostnad';

  @override
  String get moveNotQuoted => 'Inget pris angivet';

  @override
  String get moveCashAppMayCharge => 'Cash App kan ta ut ytterligare avgifter.';

  @override
  String get moveAvailableCaption => 'tillgängligt';

  @override
  String moveFeeAbout(String amount) {
    return 'Avgift cirka $amount';
  }

  @override
  String moveActionWithAmount(String action, String amount) {
    return '$action $amount';
  }

  @override
  String moveAmountFrom(String amount, String source) {
    return '$amount från $source';
  }

  @override
  String moveAmountTo(String amount, String destination) {
    return '$amount till $destination';
  }

  @override
  String get moveBankComingSoon => 'Banköverföringar kommer snart.';

  @override
  String get moveShownBeforeSigning => 'Visas före signering';

  @override
  String get movePurchaseFee => 'Köpavgift';

  @override
  String get moveAddFunds => 'Sätt in pengar';

  @override
  String get moveHintAWallet => 'en plånbok';

  @override
  String moveHintTwo(String first, String second) {
    return '$first eller $second';
  }

  @override
  String moveHintFrom(String list) {
    return 'Välj var pengarna kommer från: $list.';
  }

  @override
  String get moveBuyFrom => 'Köp från';

  @override
  String get moveMoveFrom => 'Flytta från';

  @override
  String get moveMoveTo => 'Flytta till';

  @override
  String get moveSelectedBadge => 'VALD';

  @override
  String durationShortMinutes(int count) {
    return '$count min';
  }

  @override
  String get predictLiveRound => 'Liveomgång';

  @override
  String predictUpOrDown(String asset, int minutes) {
    return '$asset upp eller ner $minutes min';
  }

  @override
  String predictTargetPrice(String price) {
    return 'Mål $price';
  }

  @override
  String get predictPastRounds => 'Tidigare omgångar';

  @override
  String get predictNoOpenMarketsCategory =>
      'Inga öppna marknader i den här kategorin just nu';

  @override
  String predictSharesCount(String count) {
    return '$count andelar';
  }

  @override
  String predictStartsIn(String time) {
    return 'Börjar om $time';
  }

  @override
  String predictLiveEndsIn(String time) {
    return 'Live · Slutar om $time';
  }

  @override
  String predictEndsIn(String time) {
    return 'Slutar om $time';
  }

  @override
  String get predictYesChance => 'Chans för Ja';

  @override
  String predictOutcomeLeading(String outcome) {
    return '$outcome leder';
  }

  @override
  String get betSlipBalanceUpdating => 'Uppdaterar saldo…';

  @override
  String betSlipAvailableAmount(String amount) {
    return 'Tillgängligt $amount';
  }

  @override
  String get betSlipAdvancedTitle => 'Avancerad prognos';

  @override
  String betSlipLimitAt(String price) {
    return 'Limit · $price';
  }

  @override
  String get betSlipLimitExplainer =>
      'Ligger kvar till ditt pris tills den fylls eller du avbryter den. Den kanske aldrig fylls.';

  @override
  String betSlipMarketExplainer(String slippage) {
    return 'Fylls direkt till aktuellt marknadspris och betalar upp till $slippage % mer om priset rör sig innan den går igenom.';
  }

  @override
  String get slipExpertSettings => 'Expertinställningar';

  @override
  String get betSlipEstimatedShares => 'Uppskattade andelar';

  @override
  String get betSlipFromPredictions => 'Från Prognoser';

  @override
  String marketCardStartsIn(String time) {
    return 'Börjar om $time';
  }

  @override
  String marketCardStartsOn(String date) {
    return 'Börjar $date';
  }

  @override
  String get marketCardSoon => 'snart';

  @override
  String get pmOrdersConnectLedger =>
      'Koppla Prognoser för den här Ledger för att ladda ordrar.';

  @override
  String get pmOrdersCancelAllFailed =>
      'Kunde inte avbryta alla ordrar. Försök igen.';

  @override
  String get ordersCancelAll => 'Avbryt alla';

  @override
  String get betHistoryTitle => 'Prognoshistorik';

  @override
  String get betHistoryEmpty => 'Inga prognoser än';

  @override
  String get betHistoryEmptyBody =>
      'Dina lagda, vunna och förlorade prognoser visas här.';

  @override
  String groupNoMatchesIn(String title) {
    return 'Inga träffar i $title';
  }

  @override
  String groupSearchIn(String title) {
    return 'Sök i $title';
  }

  @override
  String get clearRulesTitle => 'Marknadsregler';

  @override
  String get clearRulesUnavailable =>
      'De fullständiga reglerna för avgörande kunde inte laddas just nu. Du kan ändå rensa positionen.';

  @override
  String get marketResolved => 'Marknaden avgjord';

  @override
  String get slipDependsOnPosition => 'Beror på din öppna position';

  @override
  String get slipEnterLimitPrice => 'Ange ett limitpris.';

  @override
  String get slipEnterStartEndPrices => 'Ange start- och slutpris.';

  @override
  String get slipScaleMinOrders => 'Skalning kräver minst 2 ordrar.';

  @override
  String get slipTwapDurationRange =>
      'Varaktigheten måste vara mellan 5 minuter och 7 dagar.';

  @override
  String get slipEnterTriggerPrice => 'Ange ett triggerpris.';

  @override
  String get slipTpAboveEntry => 'Take profit måste vara över ingångspriset.';

  @override
  String get slipTpBelowEntry => 'Take profit måste vara under ingångspriset.';

  @override
  String get slipSlBelowEntry => 'Stop loss måste vara under ingångspriset.';

  @override
  String get slipSlAboveEntry => 'Stop loss måste vara över ingångspriset.';

  @override
  String get slipTrailingBelow100 => 'Ange ett trailing-avstånd under 100 %.';

  @override
  String get slipEnterTrailingDistance => 'Ange ett trailing-avstånd.';

  @override
  String get slipEnterActivationPrice => 'Ange ett aktiveringspris.';

  @override
  String slipYouHold(String size, String coin, String value) {
    return 'Du äger $size $coin ($value).';
  }

  @override
  String slipYouHoldNone(String coin) {
    return 'Du äger inga $coin att sälja.';
  }

  @override
  String get slipWaitingForPrice => 'Väntar på ett pris…';

  @override
  String slipAdvancedTitle(String side, String coin) {
    return '$side $coin · Avancerat';
  }

  @override
  String get slipMarketOrder => 'Marknadsorder';

  @override
  String get slipLimitOrder => 'Limitorder';

  @override
  String get slipReduceOnly => 'Endast minska';

  @override
  String get slipTakeProfitStopLoss => 'Take profit / stop loss';

  @override
  String get slipPostOnly => 'Endast maker';

  @override
  String slipMaxSlippageSummary(String percent) {
    return '$percent % max slippage';
  }

  @override
  String get slipScaleOrder => 'Skalad order';

  @override
  String get slipStopLimit => 'Stop limit';

  @override
  String get slipStopMarket => 'Stop market';

  @override
  String get slipTakeLimit => 'Take limit';

  @override
  String get slipTakeMarket => 'Take market';

  @override
  String get slipTwapOrder => 'TWAP-order';

  @override
  String get slipScale => 'Skala';

  @override
  String get slipProtectPosition => 'Skydda positionen';

  @override
  String get slipAttachTrailing => 'Lägg till trailing stop';

  @override
  String get slipTrailingExplainLong =>
      'Följer toppen och säljer positionen när priset faller med ditt avstånd. Läggs så snart ordern fylls.';

  @override
  String get slipTrailingExplainShort =>
      'Följer botten och köper tillbaka positionen när priset stiger med ditt avstånd. Läggs så snart ordern fylls.';

  @override
  String get slipPercent => 'Procent';

  @override
  String get slipDistancePercent => 'Avstånd (%)';

  @override
  String get slipDistance => 'Avstånd';

  @override
  String get slipActivationPrice => 'Aktiveringspris';

  @override
  String get slipStartFollowingAtPrice => 'Börja följa vid ett pris';

  @override
  String slipTrailingNotPlaced(String reason) {
    return 'Ordern fylldes, men trailing stop lades inte: $reason';
  }

  @override
  String get slipCross => 'Korsad';

  @override
  String get slipIsolated => 'Isolerad';

  @override
  String slipMaxLeverage(String leverage) {
    return 'Max ${leverage}x';
  }

  @override
  String get slipIsolatedOnly =>
      'Endast isolerad marginal. Den här marknaden stöder inte korsad marginal.';

  @override
  String slipHeld(String amount) {
    return 'Innehav: $amount';
  }

  @override
  String get slipTotalMargin => 'Total marginal';

  @override
  String get slipStartPrice => 'Startpris';

  @override
  String get slipEndPrice => 'Slutpris';

  @override
  String get slipNumberOfOrders => 'Antal ordrar';

  @override
  String get slipTwapMinutes => 'Varaktighet (minuter, minst 5)';

  @override
  String get slipRandomizeTiming => 'Slumpa tidpunkt för delordrar';

  @override
  String get slipTriggerPrice => 'Triggerpris';

  @override
  String get slipPostOnlyOption => 'Endast maker (ALO)';

  @override
  String get slipReduceOnlyOption =>
      'Endast minska (öppnar aldrig en ny position)';

  @override
  String get slipTimeInForce => 'Giltighetstid';

  @override
  String get slipAttachTpSl => 'Lägg till take profit / stop loss';

  @override
  String get slipTakeProfitPrice => 'Take profit-pris';

  @override
  String get slipStopLossPrice => 'Stop loss-pris';

  @override
  String get slipVerbBuys => 'köper';

  @override
  String get slipVerbSells => 'säljer';

  @override
  String get slipVerbGoesLong => 'går long i';

  @override
  String get slipVerbGoesShort => 'går short i';

  @override
  String get slipMarginCross => 'korsad';

  @override
  String get slipMarginIsolated => 'isolerad';

  @override
  String slipLeverageSuffix(String leverage, String mode) {
    return ' med ${leverage}x hävstång och $mode marginal';
  }

  @override
  String get slipReduceSentence =>
      ' Den kan bara minska din position, aldrig öppna en.';

  @override
  String get slipTpSlSentence =>
      ' Take profit och stop loss är kopplade och stänger positionen när de nås.';

  @override
  String slipAction(String verb, String coin, String leverage) {
    return '$verb $coin$leverage';
  }

  @override
  String slipSliceAction(String verb, String coin, String leverage) {
    return '$verb en del av $coin$leverage';
  }

  @override
  String slipExplainMarket(String slippage, String action, String extra) {
    return 'Utförs nu till bästa tillgängliga pris, upp till $slippage % från aktuellt pris. Den $action.$extra';
  }

  @override
  String get slipTifIoc => ' Allt som inte fylls direkt avbryts.';

  @override
  String get slipTifAlo =>
      ' Den ligger alltid i orderboken (endast maker), så den betalar maker-avgiften.';

  @override
  String get slipTifGtc =>
      ' Den ligger i orderboken tills den fylls eller avbryts.';

  @override
  String slipExplainLimit(String price, String action, String extra) {
    return 'Ligger på $price och fylls bara till det priset eller bättre. Den $action.$extra';
  }

  @override
  String slipExplainScale(
      int count, String start, String end, String action, String extra) {
    return 'Lägger $count limitordrar fördelade mellan $start och $end. Varje order $action.$extra';
  }

  @override
  String slipExplainTwap(int minutes, String action, String extra) {
    return 'Delar upp ordern i små marknadsordrar under $minutes minuter för att följa snittpriset. Den $action.$extra';
  }

  @override
  String slipExplainStopMarket(
      String coin, String trigger, String action, String extra) {
    return 'Väntar tills $coin handlas till $trigger och skickar sedan en marknadsorder som $action.$extra';
  }

  @override
  String slipExplainStopLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return 'Väntar tills $coin handlas till $trigger och lägger sedan en limitorder på $limit som $action.$extra';
  }

  @override
  String slipExplainTakeMarket(
      String coin, String trigger, String action, String extra) {
    return 'Tar hem vinst: när $coin når $trigger $action en marknadsorder.$extra';
  }

  @override
  String slipExplainTakeLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return 'Tar hem vinst: när $coin når $trigger $action en limitorder på $limit.$extra';
  }

  @override
  String get slipPositionValue => 'Positionsvärde';

  @override
  String get slipEstLiquidation => 'Uppsk. likvidation';

  @override
  String get slipNotional => 'Nominellt värde';

  @override
  String get slipEstEntry => 'Uppsk. ingång';

  @override
  String get slipRange => 'Intervall';

  @override
  String slipLegsCount(int count) {
    return '$count delar';
  }

  @override
  String get slipOver => 'Under';

  @override
  String slipMinutesValue(int minutes) {
    return '$minutes min';
  }

  @override
  String get slipTrigger => 'Trigger';

  @override
  String get slipLiqNoteCross =>
      'Uppskattat utifrån ditt kontos eget kapital, din hävstång och Hyperliquids underhållsmarginal (halva initialmarginalen vid max hävstång). Andra positioner, avgifter och finansiering påverkar den. Marknadsplatsen fastställer den slutliga siffran efter utförandet.';

  @override
  String get slipLiqNoteIsolated =>
      'Uppskattat utifrån din marginal, din hävstång och Hyperliquids underhållsmarginal (halva initialmarginalen vid max hävstång). Avgifter, finansiering och nivåer för stora positioner påverkar den. Marknadsplatsen fastställer den slutliga siffran efter utförandet.';

  @override
  String slipWideSpread(String percent) {
    return 'Stor spread: $percent %. Marknadsordrar här kan fyllas märkbart långt från mittpriset.';
  }

  @override
  String slipCtaLimit(String side, String coin) {
    return 'Lägg $side $coin limit';
  }

  @override
  String slipCtaScale(int count, String side) {
    return 'Lägg $count skalade $side-ordrar';
  }

  @override
  String slipCtaTwap(int minutes) {
    return 'Starta TWAP · $minutes min';
  }

  @override
  String get slipCtaStop => 'Lägg stopporder';

  @override
  String get slipCtaTakeProfit => 'Lägg take profit';

  @override
  String get closeMarketUnavailable =>
      'Marknaden är inte tillgänglig. Försök igen senare.';

  @override
  String get closeOrderDetailsUnavailable =>
      'Orderdetaljer saknas för den här marknaden.';

  @override
  String closeTitle(String coin) {
    return 'Stäng $coin';
  }

  @override
  String closeNowPercent(int percent) {
    return 'Stäng $percent % nu';
  }

  @override
  String get closeMarketCta => 'Stäng till marknadspris';

  @override
  String get closeLimitCta => 'Stäng med limit';

  @override
  String get closeStopMarketCta => 'Stäng med stop market';

  @override
  String get closeStopLimitCta => 'Stäng med stop limit';

  @override
  String get closeTakeMarketCta => 'Stäng med take market';

  @override
  String get closeTakeLimitCta => 'Stäng med take limit';

  @override
  String get closeTwapCta => 'Stäng med TWAP';

  @override
  String get closeTwapMinutes => 'Varaktighet (minuter, 5–10080)';

  @override
  String get trailingClose => 'Stäng';

  @override
  String get trailingFollowsLowBuys =>
      'Följer botten och köper sedan när priset stiger med ditt trailing-avstånd.';

  @override
  String get trailingFollowsHighSells =>
      'Följer toppen och säljer sedan när priset faller med ditt trailing-avstånd.';

  @override
  String get trailingDistance => 'Trailing-avstånd';

  @override
  String get trailingDistanceUsd => 'Avstånd (USD)';

  @override
  String get trailingActivationPriceUsd => 'Aktiveringspris (USD)';

  @override
  String get trailingPlace => 'Lägg trailing stop';

  @override
  String get hlOrdersEmpty =>
      'Inga vilande ordrar.\nOrdrar som inte fylls direkt visas här.';

  @override
  String get hlOrdersStop => 'Stopp';

  @override
  String get hlOrdersReduceOnly => 'Endast minska';

  @override
  String get hlOrdersTrailingStopMarket => 'Trailing stop market';

  @override
  String get hlNoHistoryYet => 'Ingen historik än';

  @override
  String get hlClosePosition => 'Stäng position';

  @override
  String get hlLongsPayShorts => 'Long betalar short';

  @override
  String get hlShortsPayLongs => 'Short betalar long';

  @override
  String get hlChartEntry => 'Ingång';

  @override
  String get hlChartLiq => 'Likv.';

  @override
  String hlChartYourEntry(String price) {
    return 'Din ingång $price';
  }

  @override
  String hlChartLiquidationCaption(String price) {
    return 'Likvidation $price';
  }

  @override
  String get hlPositionYouPutIn => 'Din insats';

  @override
  String hlPositionLeverage(String leverage) {
    return '${leverage}x hävstång';
  }

  @override
  String get hlPositionNoLeverage => 'Ingen hävstång';

  @override
  String hlPositionWorthNow(String amount) {
    return 'Värt $amount nu';
  }

  @override
  String hlPositionProfit(String amount, String percent) {
    return 'Vinst $amount ($percent)';
  }

  @override
  String hlPositionLoss(String amount, String percent) {
    return 'Förlust $amount ($percent)';
  }

  @override
  String get hlChartTrail => 'Trail';

  @override
  String get hlChartStop => 'Stopp';

  @override
  String get hlTakeProfit => 'Take profit';

  @override
  String get hlStopLoss => 'Stop loss';

  @override
  String get hlBuyLimit => 'Köplimit';

  @override
  String get hlSellLimit => 'Säljlimit';

  @override
  String get hlOrderBookUnavailable => 'Orderboken är inte tillgänglig';

  @override
  String get hlOrderBook => 'Orderbok';

  @override
  String get hlEmptyBook => 'Tom orderbok';

  @override
  String get hlSpread => 'Spread';

  @override
  String get hlRecentTrades => 'Senaste affärer';

  @override
  String get hlWaitingNextTrade => 'Väntar på nästa affär';

  @override
  String get hlMark => 'Markering';

  @override
  String get hlOpenInterest => 'Öppet intresse';

  @override
  String get hlFunding => 'Finansiering';

  @override
  String hlChartBoughtSize(String size) {
    return 'Köpte $size';
  }

  @override
  String hlChartSoldSize(String size) {
    return 'Sålde $size';
  }

  @override
  String get hlChartYouTraded => 'Du gjorde en affär här';

  @override
  String get hlChartYouBought => 'Du köpte här';

  @override
  String get hlChartYouSold => 'Du sålde här';

  @override
  String hlChartOpenedLong(String size) {
    return 'Öppnade long $size';
  }

  @override
  String hlChartOpenedShort(String size) {
    return 'Öppnade short $size';
  }

  @override
  String hlChartAddedLong(String size) {
    return 'Ökade long $size';
  }

  @override
  String hlChartAddedShort(String size) {
    return 'Ökade short $size';
  }

  @override
  String hlChartReducedLong(String size) {
    return 'Minskade long $size';
  }

  @override
  String hlChartReducedShort(String size) {
    return 'Minskade short $size';
  }

  @override
  String hlChartClosedLong(String size) {
    return 'Stängde long $size';
  }

  @override
  String hlChartClosedShort(String size) {
    return 'Stängde short $size';
  }

  @override
  String hlChartFlippedLong(String size) {
    return 'Vände till long $size';
  }

  @override
  String hlChartFlippedShort(String size) {
    return 'Vände till short $size';
  }

  @override
  String hlChartLiquidatedSize(String size) {
    return 'Likviderad $size';
  }

  @override
  String get hlChartYouWentLong => 'Du gick long här';

  @override
  String get hlChartYouWentShort => 'Du gick short här';

  @override
  String get hlChartYouClosedHere => 'Du stängde här';

  @override
  String get hlWithdrawalsUnavailable =>
      'Uttag är tillfälligt otillgängliga. Försök igen senare.';

  @override
  String get hlNoMarketsNow => 'Inga marknader att visa just nu';

  @override
  String hlChartFillTitle(String action, String coin, String price) {
    return '$action$coin till $price';
  }

  @override
  String get ledgerSummaryOrder => 'Order';

  @override
  String get ledgerSummaryReduceOnly => 'Endast minska';

  @override
  String get ledgerSummaryTrailingDistance => 'Trailing-avstånd';

  @override
  String get ledgerSummaryActivation => 'Aktivering';

  @override
  String get ledgerSummaryImmediately => 'Direkt';

  @override
  String get ledgerSummaryActivationFeeMax =>
      'Nätverkets aktiveringsavgift (max)';

  @override
  String get ledgerActionMakeFundsAvailable =>
      'Gör pengarna tillgängliga för uttag';

  @override
  String get ledgerActionWithdrawToBitcoin =>
      'Ta ut till din Bitcoin-plånbok på Ledger';

  @override
  String ledgerTrailingStopSubtitle(String side, String size) {
    return '$side · Trailing stop · $size';
  }

  @override
  String get ledgerFiveMinuteMarkets => '5-minutersmarknader';

  @override
  String get builderSetAmount => 'Ange belopp';

  @override
  String get builderOrderNotPlaced => 'Ordern kunde inte läggas.';

  @override
  String get builderBetNotPlaced => 'Prognosen kunde inte läggas.';

  @override
  String get builderMarketGone => 'Marknaden är inte längre tillgänglig.';

  @override
  String get builderStepBuild => 'Bygg portfölj';

  @override
  String get builderStepAmounts => 'Ange belopp';

  @override
  String get builderStepReview => 'Granska och lägg';

  @override
  String get builderClearSearch => 'Rensa sökning';

  @override
  String get builderSearchCoinsStocks => 'Sök mynt och aktier';

  @override
  String get builderNoMarketsNow => 'Inga marknader just nu.';

  @override
  String get builderNoMarketsFound => 'Inga marknader hittades.';

  @override
  String get builderMarketsLoadFailed =>
      'Marknaderna kunde inte laddas. Försök igen senare.';

  @override
  String get builderSelectMarkets => 'Välj marknader';

  @override
  String builderContinueSelected(int count) {
    return 'Fortsätt · $count valda';
  }

  @override
  String get builderChooseMarkets =>
      'Välj marknader för att bygga din portfölj.';

  @override
  String get builderReviewPortfolio => 'Granska portfölj';

  @override
  String builderEditAmountSemantics(String amount) {
    return 'Redigera belopp, $amount';
  }

  @override
  String builderBuySpot(String coin) {
    return 'Köp $coin · Spot';
  }

  @override
  String get builderRemoveMarket => 'Ta bort marknad';

  @override
  String builderFailedCount(int count) {
    return '$count misslyckades. Se detaljer ovan.';
  }

  @override
  String get builderAllPlaced => 'Allt har lagts.';

  @override
  String builderAddToContinue(String amount) {
    return 'Lägg till $amount för att fortsätta.';
  }

  @override
  String builderPlacingProgress(int done, int total) {
    return 'Lägger $done av $total';
  }

  @override
  String builderDoneOfTotal(int done, int total) {
    return '$done av $total';
  }

  @override
  String builderDepositTo(String pool) {
    return 'Sätt in till $pool';
  }

  @override
  String builderPlacePredictions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Lägg $count prognoser',
      one: 'Lägg 1 prognos',
    );
    return '$_temp0';
  }

  @override
  String builderPlaceOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Lägg $count ordrar',
      one: 'Lägg 1 order',
    );
    return '$_temp0';
  }

  @override
  String builderAvailableIn(String amount, String pool) {
    return '$amount tillgängligt i $pool';
  }

  @override
  String get importEnterXpub => 'Ange en xPub';

  @override
  String get importInvalidXpub => 'Ogiltigt format för utökad publik nyckel';

  @override
  String importAlreadyImported(String name) {
    return 'Den här plånboken är redan importerad som \"$name\"';
  }

  @override
  String get importEnterAddress => 'Ange en Bitcoin-adress';

  @override
  String get importInvalidAddress => 'Ogiltigt format för Bitcoin-adress';

  @override
  String get pdfNotTaxShort =>
      'Inget skattedokument. Endast för personlig översikt.';

  @override
  String pdfPage(String number) {
    return 'Sida $number';
  }

  @override
  String pdfPageOf(String number, String count) {
    return 'Sida $number av $count';
  }

  @override
  String get pdfTotalReceived => 'Totalt mottaget';

  @override
  String get pdfTotalSent => 'Totalt skickat';

  @override
  String get pdfNetFlow => 'Nettoflöde';

  @override
  String get pdfOpeningBalance => 'Ingående saldo';

  @override
  String pdfBefore(String date) {
    return 'Före $date';
  }

  @override
  String get pdfStartOfHistory => 'Historikens början';

  @override
  String get pdfClosingBalance => 'Utgående saldo';

  @override
  String get pdfOpeningPlusNet => 'Ingående saldo plus nettoflöde';

  @override
  String get pdfFeesPaid => 'Betalda avgifter';

  @override
  String pdfPlusVenueFees(String amount) {
    return 'Plus $amount i avgifter till marknadsplatser';
  }

  @override
  String get pdfInvestingRealizedPnl => 'Realiserat resultat i Investera';

  @override
  String get pdfPredictionsNet => 'Netto i Prognoser';

  @override
  String get pdfSellsClaimsMinusBets =>
      'Försäljningar och hämtningar minus prognoser';

  @override
  String get pdfPredictionsClaimed => 'Hämtade prognoser';

  @override
  String pdfPlacedInBets(String amount) {
    return '$amount lagt i prognoser';
  }

  @override
  String get pdfLargestTransaction => 'Största transaktion';

  @override
  String get pdfSummary => 'Sammanfattning';

  @override
  String get pdfSummaryDesc =>
      'Periodens totaler, saldon, avgifter och realiserade resultat';

  @override
  String get pdfYearlyBreakdown => 'Årsöversikt';

  @override
  String get pdfYearlyDesc => 'Års- och kvartalstotaler per kategori';

  @override
  String get pdfPortfolioOverview => 'Portföljöversikt';

  @override
  String get pdfPortfolioDesc => 'Fördelning per plånbok och transaktionstyp';

  @override
  String get pdfActivityAnalysis => 'Aktivitetsanalys';

  @override
  String get pdfActivityDesc => 'Volymmönster och nyckeltal';

  @override
  String get pdfActivityLedger => 'Aktivitetslogg';

  @override
  String get pdfLedgerDesc =>
      'Tabeller per marknadsplats med alla poster under perioden';

  @override
  String get pdfActivityReport => 'Aktivitetsrapport';

  @override
  String pdfPeriodRange(String from, String to) {
    return '$from till $to';
  }

  @override
  String get pdfGenerated => 'Skapad';

  @override
  String get pdfWallets => 'Plånböcker';

  @override
  String get pdfTransactions => 'Transaktioner';

  @override
  String get pdfDays => 'Dagar';

  @override
  String get pdfBtcPrice => 'BTC-pris';

  @override
  String get pdfExecutiveSummary => 'Sammanfattning';

  @override
  String get pdfContents => 'Innehåll';

  @override
  String pdfCoversOne(String venue) {
    return 'Omfattar $venue.';
  }

  @override
  String pdfCoversMany(String list, String last) {
    return 'Omfattar $list och $last.';
  }

  @override
  String get pdfYear => 'År';

  @override
  String get pdfReceived => 'Mottaget';

  @override
  String get pdfReceivedUsd => 'Mottaget (USD)';

  @override
  String get pdfSent => 'Skickat';

  @override
  String get pdfSentUsd => 'Skickat (USD)';

  @override
  String get pdfTxs => 'Tx';

  @override
  String get pdfCategory => 'Kategori';

  @override
  String get pdfValueUsd => 'Värde (USD)';

  @override
  String get pdfShare => 'Andel';

  @override
  String get pdfAnnualSummary => 'Årssammanfattning';

  @override
  String pdfQuarterlyBreakdown(String year) {
    return 'Kvartalsöversikt ($year)';
  }

  @override
  String get pdfCategoryBreakdown => 'Kategoriöversikt';

  @override
  String get pdfNotTaxTitle => 'Inget skattedokument';

  @override
  String get pdfTaxAdvice =>
      'Rådfråga en kvalificerad skatterådgivare om vilka rapporteringskrav som gäller där du bor. Visade transaktionsvärden återspeglar kanske inte det exakta fiatvärdet vid tidpunkten för varje transaktion.';

  @override
  String get pdfNoActivity => 'Ingen aktivitet';

  @override
  String get pdfNet => 'Netto';

  @override
  String get pdfWallet => 'Plånbok';

  @override
  String pdfAsOf(String date) {
    return 'Per $date';
  }

  @override
  String get pdfWalletAllocation => 'Fördelning per plånbok';

  @override
  String get pdfTransactionTypes => 'Transaktionstyper';

  @override
  String get pdfWalletBreakdown => 'Plånboksöversikt';

  @override
  String get pdfType => 'Typ';

  @override
  String get pdfBalance => 'Saldo';

  @override
  String get pdfAllocation => 'Fördelning';

  @override
  String get pdfWalletTracked => 'Bevakad';

  @override
  String get pdfWalletHardware => 'Hårdvara';

  @override
  String get pdfWalletWatchOnly => 'Endast bevakning';

  @override
  String get pdfWalletStandard => 'Standard';

  @override
  String get pdfKeyMetrics => 'Nyckeltal';

  @override
  String get pdfMostActiveWallet => 'Mest aktiva plånbok';

  @override
  String get pdfMostActiveMonth => 'Mest aktiva månad';

  @override
  String get pdfLargestReceive => 'Största mottagning';

  @override
  String get pdfLargestSend => 'Största överföring';

  @override
  String get pdfMedianTx => 'Median tx-storlek';

  @override
  String get pdfActiveMonths => 'Aktiva månader';

  @override
  String get pdfActivityByDay => 'Aktivitet per dag';

  @override
  String pdfLedgerIntro(String from, String to) {
    return '$from till $to. Växlings- och bankordrar visar båda tillgångarna. Deras avräkningsöverföringar visas separat.';
  }

  @override
  String get pdfLedgerContinued => 'Aktivitetslogg (fortsättning)';

  @override
  String get pdfDate => 'Datum';

  @override
  String get pdfMarket => 'Marknad';

  @override
  String get pdfDetails => 'Detaljer';

  @override
  String get pdfAmountUsd => 'Belopp (USD)';

  @override
  String get pdfAmount => 'Belopp';

  @override
  String get pdfRealizedPnl => 'Realiserat resultat';

  @override
  String get pdfFiatUsd => 'Fiat (USD)';

  @override
  String get pdfFee => 'Avgift';

  @override
  String get pdfStatus => 'Status';

  @override
  String get pdfNoBalanceData => 'Inga saldodata';

  @override
  String get pdfWeekdaysShort => 'Mån,Tis,Ons,Tor,Fre,Lör,Sön';

  @override
  String get pdfVenueInvesting => 'Investera (Hyperliquid)';

  @override
  String get pdfVenuePredictions => 'Prognoser (Polymarket)';

  @override
  String get pdfOther => 'Övrigt';

  @override
  String pdfRowSent(String rail) {
    return '$rail skickat';
  }

  @override
  String pdfRowReceived(String rail) {
    return '$rail mottaget';
  }

  @override
  String pdfRowPurchase(String provider) {
    return '$provider-köp';
  }

  @override
  String pdfRowSwap(String provider) {
    return '$provider-växling';
  }

  @override
  String get pdfRowUnclaimedDeposit => 'Ohämtad insättning';

  @override
  String get pdfRowBankPurchase => 'Bankköp';

  @override
  String get pdfRowBankWithdrawal => 'Bankuttag';

  @override
  String get pdfRowBitcoinDeposit => 'Bitcoin-insättning';

  @override
  String get pdfRowPredictionsReceived => 'Prognoser mottaget';

  @override
  String get pdfRowPredictionsDeposit => 'Prognoser insättning';

  @override
  String get pdfRowPredictionsWithdrawal => 'Prognoser uttag';

  @override
  String get pdfRowPredictionsBuy => 'Prognoser köp';

  @override
  String get pdfRowPredictionsSell => 'Prognoser sälj';

  @override
  String get pdfRowPredictionsClaim => 'Prognoser hämtning';

  @override
  String get pdfCatExchange => 'Växling';

  @override
  String get pdfStatusConfirmed => 'Bekräftad';

  @override
  String get pdfStatusPending => 'Väntande';

  @override
  String get pdfStatusUnclaimed => 'Ohämtad';

  @override
  String get pdfStatusCompleted => 'Slutförd';

  @override
  String get pdfStatusFilled => 'Fylld';

  @override
  String get pdfStatusFailed => 'Misslyckad';

  @override
  String pdfFillsFees(int count, String fees) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fyllningar',
      one: '1 fyllning',
    );
    return '$_temp0, $fees i avgifter';
  }

  @override
  String pdfEntriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count poster',
      one: '1 post',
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
      other: '$count tx',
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
      'Den här rapporten är endast för personlig översikt. Den är inget skattedokument och kan vara ofullständig eller felaktig.';

  @override
  String pdfShareSubject(String disclaimer) {
    return 'kute aktivitetsrapport. $disclaimer';
  }

  @override
  String get hlChartRangeMax => 'Max';

  @override
  String get hlBookPrice => 'Pris';

  @override
  String get hlBookSize => 'Storlek';

  @override
  String get hl24hHigh => 'Högsta 24 h';

  @override
  String get hl24hLow => 'Lägsta 24 h';

  @override
  String get hl24hVolume => 'Volym 24 h';

  @override
  String hlFundingIn(int minutes) {
    return 'om $minutes min';
  }

  @override
  String hlFundingRateLine(String payer, String hourly, String annual) {
    return '$payer $hourly/h (≈ $annual årligen)';
  }

  @override
  String get chartIndFundingNote => 'Betalningar mellan long och short';

  @override
  String chartFundingNow(String hourly, String annual, String countdown) {
    return '$hourly/h (≈ $annual årligen) · $countdown';
  }

  @override
  String chartFundingCumulative(String value) {
    return 'Ackumulerat $value';
  }

  @override
  String get chartFundingEmpty => 'Ingen finansiering för dessa datum';

  @override
  String get chartFundingError => 'Finansieringen kunde inte laddas';

  @override
  String get hlWideSpreadAck =>
      'Jag förstår att den här marknaden har en mycket stor spread just nu.';

  @override
  String hlTwapOver(String size, int minutes) {
    return 'TWAP · $size under $minutes min';
  }

  @override
  String get ledgerNoPositionsYet => 'Inga positioner än';

  @override
  String get pdfFooterTagline => 'kute. Självförvarad Bitcoin-plånbok.';

  @override
  String get psbtShareText => 'Signera den här transaktionen';

  @override
  String get usdSendAddressUnsupported =>
      'Dollar kan inte skickas till den här adressen.';

  @override
  String get usdSendConvertedFromDollars => 'Växlat från dina dollar';

  @override
  String get polyPillTrending => 'Trendar';

  @override
  String get polyPillBreaking => 'Senaste nytt';

  @override
  String get polyPillNew => 'Nytt';

  @override
  String get polyPillLive => 'Live';

  @override
  String get polyPillPolitics => 'Politik';

  @override
  String get polyPillSports => 'Sport';

  @override
  String get polyPillCrypto => 'Krypto';

  @override
  String get polyPillEconomy => 'Ekonomi';

  @override
  String get polyPillWorld => 'Världen';

  @override
  String get polyPillMore => 'Mer';

  @override
  String get polySubAll => 'Alla';

  @override
  String get polySub5m => '5 min';

  @override
  String get polySub15m => '15 min';

  @override
  String get polySub1h => '1 timme';

  @override
  String get polySub4h => '4 timmar';

  @override
  String get polySubDaily => 'Dagligen';

  @override
  String get polySubWeekly => 'Veckovis';

  @override
  String get polySubMonthly => 'Månadsvis';

  @override
  String get polySubYearly => 'Årsvis';

  @override
  String get polySubPreMarket => 'Förhandel';

  @override
  String get polySubFutures => 'Terminer';

  @override
  String get polySubFinance => 'Finans';

  @override
  String get polyPillEsports => 'E-sport';

  @override
  String get polyPillGeopolitics => 'Geopolitik';

  @override
  String get polyPillTech => 'Teknik';

  @override
  String get polyPillCulture => 'Kultur';

  @override
  String get polyPillWeather => 'Väder';

  @override
  String get polyPillMentions => 'Omnämnanden';

  @override
  String get polyPillElections => 'Val';

  @override
  String get polyPillArt => 'Konst';

  @override
  String get polySubTargets => 'Mål';

  @override
  String get polySubInstitutions => 'Institutioner';

  @override
  String get polySubIndustry => 'Bransch';

  @override
  String get polySubProtocolMetrics => 'Protokollmått';

  @override
  String get polySubStocks => 'Aktier';

  @override
  String get polySubEarnings => 'Rapporter';

  @override
  String get polySubIndices => 'Index';

  @override
  String get polySubCommodities => 'Råvaror';

  @override
  String get polySubForex => 'Valuta';

  @override
  String get polySubPrivates => 'Onoterade';

  @override
  String get polySubAcquisitions => 'Förvärv';

  @override
  String get polySubIpos => 'Börsintroduktioner';

  @override
  String get polySubFedRates => 'Fed-räntan';

  @override
  String get polySubPredictionMarkets => 'Prognosmarknader';

  @override
  String get polySubTreasuries => 'Statsobligationer';

  @override
  String get polySubKpis => 'Nyckeltal';

  @override
  String get polySubTemperature => 'Temperatur';

  @override
  String get polySubPrecipitation => 'Nederbörd';

  @override
  String get polySubDrought => 'Torka';

  @override
  String get polySubGlobal => 'Globalt';

  @override
  String get polySubTornadoes => 'Tornador';

  @override
  String get polySubHurricanes => 'Orkaner';

  @override
  String get polySubEarthquakes => 'Jordbävningar';

  @override
  String get polySubVolcanoes => 'Vulkaner';

  @override
  String get polySubPandemics => 'Pandemier';

  @override
  String get polySportSoccer => 'Fotboll';

  @override
  String get polySportTennis => 'Tennis';

  @override
  String get polySportCricket => 'Cricket';

  @override
  String get polySportBasketball => 'Basket';

  @override
  String get polySportBaseball => 'Baseboll';

  @override
  String get polySportFootball => 'Amerikansk fotboll';

  @override
  String get polySportHockey => 'Ishockey';

  @override
  String get polySportRugby => 'Rugby';

  @override
  String get polySportTableTennis => 'Bordtennis';

  @override
  String get polySportDarts => 'Dart';

  @override
  String get polySportVolleyball => 'Volleyboll';

  @override
  String get polySportHandball => 'Handboll';

  @override
  String get polySportGolf => 'Golf';

  @override
  String get polySportCombat => 'Kampsport';

  @override
  String get polySportMotorsports => 'Motorsport';

  @override
  String get polySportCycling => 'Cykling';

  @override
  String get polySportChess => 'Schack';

  @override
  String get polyDayTomorrow => 'Imorgon';

  @override
  String get polyMoreTitle => 'Alla kategorier';

  @override
  String get polyStatsTitle => 'Statistik';

  @override
  String get polyStatEnds => 'Slutar';

  @override
  String get polyStatEnded => 'Avslutad';

  @override
  String get polyRulesAndResolution => 'Regler och avgörande';

  @override
  String polyCardMoveToday(String move) {
    return '$move idag';
  }

  @override
  String polyCardMoreOutcomes(int count) {
    return '+$count till';
  }

  @override
  String polyCardMarkets(int count) {
    return '$count marknader';
  }

  @override
  String polyCardVolume(String amount) {
    return '$amount vol.';
  }

  @override
  String get polyCountSoFar => 'Antal hittills';

  @override
  String get polyCountNow => 'Nu';

  @override
  String get polyMapRepublican => 'Republikansk';

  @override
  String get polyMapDemocratic => 'Demokratisk';

  @override
  String get polyMapIndependent => 'Oberoende';

  @override
  String get polyMapNotRepublican => 'Inte republikansk';

  @override
  String get polyMapNotDemocratic => 'Inte demokratisk';

  @override
  String polyMapRepublicansFavoured(int count, int total) {
    return 'Republikanerna leder i $count av $total delstater';
  }

  @override
  String polyMapDemocratsFavoured(int count, int total) {
    return 'Demokraterna leder i $count av $total delstater';
  }

  @override
  String polyMapYesLeads(int count, int total) {
    return 'Ja leder i $count av $total delstater';
  }

  @override
  String get polyMapNoMarket => 'Ingen öppen marknad';

  @override
  String get polyMapChanceOfYes => 'Chans för Ja';

  @override
  String get polyMapTapToBuild =>
      'Tryck på delstaterna för att bygga din karta';

  @override
  String get polyMapMostLikely => 'Mest sannolika kartan';

  @override
  String get polyMapYourMap => 'Din karta';

  @override
  String get polyMapNoSuchMap => 'Ingen marknad för den här kartan';

  @override
  String get polyMapBackToMostLikely =>
      'Tillbaka till den mest sannolika kartan';

  @override
  String polyMapStatePick(String state, String side) {
    return '$state: $side på din karta';
  }

  @override
  String get polyPillWatchlist => 'Bevakningslista';

  @override
  String get polyWatchlistAdd => 'Lägg till i bevakningslistan';

  @override
  String get polyWatchlistRemove => 'Ta bort från bevakningslistan';

  @override
  String get hlWatchlistCreate => 'Skapa en bevakningslista';

  @override
  String get hlWatchlistCreateHint =>
      'Välj marknaderna du följer. Investera öppnas med dem.';

  @override
  String get livestreamInMiniPlayer => 'Spelas i minispelaren';

  @override
  String polyLivePossession(String team) {
    return '$team har bollen';
  }

  @override
  String get polyMomentumTitle => 'Momentum';

  @override
  String polyPressureLabel(String team) {
    return 'Tryck: $team';
  }

  @override
  String polyPressureCaption(String points, String minutes) {
    return 'Läst enbart från marknadspriserna: vinstchansen upp $points punkter på $minutes min utan att ställningen ändrats.';
  }

  @override
  String polyPressureCaptionTotals(String points, String minutes) {
    return 'Läst enbart från marknadspriserna: vinstchansen upp $points punkter på $minutes min utan att ställningen ändrats, och Över-priset stiger också.';
  }

  @override
  String polyMapsEarlier(String score) {
    return 'Tidigare kartor $score';
  }

  @override
  String get polyGameMoneyline => 'Vinnare';

  @override
  String get polyGameSpread => 'Handikapp';

  @override
  String get polyGameTotal => 'Totalt';

  @override
  String get polyMoreMarkets => 'Fler marknader';

  @override
  String get polyGroupHalves => 'Halvlekar';

  @override
  String get polyGroupQuarters => 'Perioder';

  @override
  String get polySubStreams => 'Sändningar';

  @override
  String polyGameInPlayDelay(String seconds) {
    return 'Medan matchen pågår väntar ordrar $seconds s innan de når orderboken.';
  }

  @override
  String get polyMarkerGoal => 'Mål';

  @override
  String get polyMarkerTouchdown => 'TD';

  @override
  String get polyMarkerFieldGoal => 'FG';

  @override
  String get polyMarkerScore => 'Poäng';

  @override
  String get polyMarkerCorrection => 'Ställning korrigerad';

  @override
  String get polyMarkerFinal => 'Slut';

  @override
  String polyMarkerFinalOn(String date) {
    return 'Slut · $date';
  }

  @override
  String polyKickoffToday(String time) {
    return 'Idag $time';
  }

  @override
  String polyKickoffTomorrow(String time) {
    return 'Imorgon $time';
  }

  @override
  String polyPosEndsTodayAt(String time) {
    return 'Slutar i dag kl. $time';
  }

  @override
  String polyPosEndsTomorrowAt(String time) {
    return 'Slutar i morgon kl. $time';
  }

  @override
  String polyKickoffStartsInMinutes(int minutes) {
    return 'Börjar om $minutes min';
  }

  @override
  String get polyMarkerHalfTime => 'Halvtid';

  @override
  String get polyMarkerSecondHalf => '2:a halvlek';

  @override
  String get polyMarkerFullTime => 'Full tid';

  @override
  String polyMarkerSet(String number) {
    return 'Set $number';
  }

  @override
  String polyMarkerMap(String number) {
    return 'Karta $number';
  }

  @override
  String polyMarkerMapWon(String number) {
    return 'Karta $number vunnen';
  }

  @override
  String polyMarkerMapWonBy(String number, String team) {
    return 'Karta $number till $team';
  }

  @override
  String polyMarkerApprox(String label) {
    return '$label (ungefärlig tid)';
  }

  @override
  String get livestreamMiniPlayer => 'Minispelare';

  @override
  String livestreamOnHost(String host) {
    return 'Live på $host';
  }

  @override
  String livestreamNowPlaying(String title) {
    return 'Spelas nu: $title';
  }

  @override
  String get hlPillTrending => 'Trendar';

  @override
  String get hlKindAll => 'Alla';

  @override
  String get comboCombineTitle => 'Kombinera till en prognos';

  @override
  String get comboCombineSubtitle =>
      'Ett belopp. Varje del måste vinna, för en större utbetalning.';

  @override
  String get comboStake => 'Belopp';

  @override
  String get comboGettingPrice => 'Hämtar ett pris';

  @override
  String get comboPaysIfAllWin => 'Betalar om varje del vinner';

  @override
  String get comboMultiplier => 'Multiplikator';

  @override
  String comboPriceValidFor(int seconds) {
    return 'Priset gäller i $seconds s';
  }

  @override
  String get comboRefreshingPrice => 'Uppdaterar priset';

  @override
  String get comboGetNewPrice => 'Hämta nytt pris';

  @override
  String get comboNoPrice =>
      'Inget pris för den här kombon just nu. Prova ett annat belopp eller andra delar.';

  @override
  String get comboPriceFailed => 'Kunde inte hämta ett pris. Försök igen.';

  @override
  String get comboTooManyPrices =>
      'För många prisförfrågningar. Vänta en minut och försök igen.';

  @override
  String get comboPlace => 'Lägg kombo';

  @override
  String get comboPlaced => 'Kombo lagd';

  @override
  String comboPlacedBody(String amount) {
    return 'Betalar $amount om varje del vinner.';
  }

  @override
  String get comboSettling =>
      'Din kombo avräknas. Vi fortsätter att kontrollera.';

  @override
  String get comboDeclined =>
      'Priset drogs tillbaka innan din kombo fylldes. Inget spenderades.';

  @override
  String get comboPriceChanged =>
      'Priset har ändrats. Kontrollera det nya priset och bekräfta igen.';

  @override
  String get comboStillSettling =>
      'En tidigare kombo avräknas fortfarande. Försök igen om en stund.';

  @override
  String comboLegsLabel(int count) {
    return 'Kombo · $count delar';
  }

  @override
  String stepUpReasonCombo(int count) {
    return 'Bekräfta din kombo med $count delar';
  }

  @override
  String get stepUpReasonComboClose => 'Bekräfta att stänga din kombo';

  @override
  String get combosTitle => 'Kombos';

  @override
  String get comboPotentialPayout => 'Möjlig utbetalning';

  @override
  String get comboEstimatedValue => 'Uppsk. värde';

  @override
  String get comboEstimateNote =>
      'Uppskattning utifrån delarnas priser. Det exakta priset visas när du stänger.';

  @override
  String comboLegsSettled(int settled, int total) {
    return '$settled av $total delar avräknade';
  }

  @override
  String get comboLegWon => 'Vunnen';

  @override
  String get comboLegLost => 'Förlorad';

  @override
  String get comboLegOpen => 'Öppen';

  @override
  String get comboLegVoid => 'Ogiltig';

  @override
  String get comboLegs => 'Delar';

  @override
  String get comboChartEstimate => 'Uppskattat värde över tid';

  @override
  String get comboChartUnavailable => 'Inget diagram för den här kombon än';

  @override
  String get comboClose => 'Stäng kombo';

  @override
  String comboCloseFor(String amount) {
    return 'Du får $amount';
  }

  @override
  String get comboCloseExact => 'Exakt belopp efter avgifter';

  @override
  String comboClosed(String amount) {
    return 'Kombo stängd för $amount';
  }

  @override
  String get comboNoBuyers =>
      'Ingen köper den här kombon just nu. Försök igen senare.';

  @override
  String comboClaim(String amount) {
    return 'Hämta $amount';
  }

  @override
  String get comboLost => 'Den här kombon förlorade';

  @override
  String get hlOrdersEndedTitle => 'Avslutad av Hyperliquid';

  @override
  String get hlOrderEndedMargin =>
      'Avbruten: det fanns inte tillräckligt med marginal för att hålla den öppen.';

  @override
  String get hlOrderEndedReduceOnly =>
      'Avbruten: den kunde bara minska en position som inte längre finns.';

  @override
  String get hlOrderEndedSibling =>
      'Avbruten: dess motsvarande take profit eller stop loss fylldes.';

  @override
  String get hlOrderEndedOiCap =>
      'Avbruten: marknaden nådde sin gräns för öppet intresse.';

  @override
  String get hlOrderEndedDelisted => 'Avbruten: marknaden avnoterades.';

  @override
  String get hlOrderEndedLiquidated => 'Avbruten: positionen likviderades.';

  @override
  String get hlOrderEndedSelfTrade =>
      'Avbruten: den skulle ha matchats mot en av dina andra ordrar.';

  @override
  String get hlOrderEndedScheduled => 'Avbruten av en schemalagd annullering.';

  @override
  String get hlOrderEndedTriggered =>
      'Utlöst: priset nåddes och ordern skickades.';

  @override
  String get hlOrderEndedRejected => 'Avvisad av Hyperliquid.';

  @override
  String get hlOrderEndedOther => 'Avslutad av Hyperliquid.';

  @override
  String hlBannerFilled(String coin) {
    return 'Order i $coin fylld';
  }

  @override
  String hlBannerTakeProfit(String coin) {
    return 'Take profit i $coin utlöst';
  }

  @override
  String hlBannerStopLoss(String coin) {
    return 'Stop loss i $coin utlöst';
  }

  @override
  String hlBannerTriggered(String coin) {
    return 'Triggerorder i $coin skickad';
  }

  @override
  String hlBannerLiquidated(String coin) {
    return 'Din position i $coin likviderades';
  }

  @override
  String hlBannerLiquidationRisk(String coin, String distance, String price) {
    return '$coin är $distance från sitt likvidationspris ($price). Lägg till marginal eller minska positionen.';
  }

  @override
  String hlBannerFunding(String coin, String amount) {
    return 'Finansieringen för $coin är hög: din position betalar cirka $amount per dag.';
  }

  @override
  String hlBannerOrderCancelled(String coin, String reason) {
    return 'Order i $coin: $reason';
  }

  @override
  String hlNextFundingPay(String time, String amount) {
    return 'Nästa finansiering om $time: du betalar cirka $amount';
  }

  @override
  String hlNextFundingReceive(String time, String amount) {
    return 'Nästa finansiering om $time: du får cirka $amount';
  }

  @override
  String hlMinutesShort(int count) {
    return '$count min';
  }

  @override
  String hlBannerTakeProfitNear(String coin, String distance, String price) {
    return '$coin är $distance från ditt take profit-pris ($price).';
  }

  @override
  String hlBannerStopLossNear(String coin, String distance, String price) {
    return '$coin är $distance från ditt stop loss-pris ($price).';
  }

  @override
  String get hlLayerPressure => 'Köp-/säljtryck';

  @override
  String get hlLayerPressureNote =>
      'Andel köpt och såld de senaste 5 minuterna';

  @override
  String get hlLayerBigTrades => 'Stora affärer';

  @override
  String get hlLayerBigTradesNote =>
      'Ovanligt stora affärer sedan du öppnade diagrammet';

  @override
  String get hlLayerOi => 'Signal för öppet intresse';

  @override
  String get hlLayerOiNote =>
      'Visas efter 10 minuter i diagrammet, när det rör sig kraftigt';

  @override
  String get hlLayerCrowd => 'Nivåer från Prognoser';

  @override
  String get hlLayerCrowdNote => 'Chansen att nå ett pris, från Prognoser';

  @override
  String get hlLayerMacro => 'Fed- och inflationsdatum';

  @override
  String get hlLayerMacroNote =>
      'Nästa Fed-beslut och amerikansk inflationsrapport';

  @override
  String hlChartCrowdLevel(String percent, String date) {
    return '$percent senast $date';
  }

  @override
  String get hlChartFedDecision => 'Fed-beslut';

  @override
  String get hlChartUsInflation => 'USA-inflation';

  @override
  String hlChartOiRising(String percent, int minutes) {
    return 'Öppet intresse stiger: $percent på $minutes min';
  }

  @override
  String hlChartOiFalling(String percent, int minutes) {
    return 'Öppet intresse sjunker: $percent på $minutes min';
  }

  @override
  String get hlMarginAdd => 'Lägg till marginal';

  @override
  String get hlMarginRemove => 'Ta bort marginal';

  @override
  String get hlMarginAddExplain =>
      'Mer marginal flyttar likvidationspriset längre bort. Den tas från dina tillgängliga kontanter.';

  @override
  String get hlMarginRemoveExplain =>
      'Mindre marginal flyttar likvidationspriset närmare. Den går tillbaka till dina tillgängliga kontanter.';

  @override
  String hlMarginCanAdd(String amount) {
    return 'Tillgängligt: $amount';
  }

  @override
  String hlMarginCanRemove(String amount) {
    return 'Kan tas bort: $amount';
  }

  @override
  String get hlMarginLeverageAfter => 'Hävstång efter';

  @override
  String get hlMarginTooMuch => 'Det är mer än du kan flytta.';

  @override
  String get hlMarginAdded => 'Marginal tillagd';

  @override
  String get hlMarginRemoved => 'Marginal borttagen';

  @override
  String hlMarginStepUp(String coin) {
    return 'Ändra marginal för $coin';
  }

  @override
  String get hlPositionMoney => 'Dina pengar i positionen';

  @override
  String get hlIfYouCloseNow => 'Om du stänger nu';

  @override
  String get hlMargin => 'Marginal';

  @override
  String get hlPositionSizeExplain =>
      'Positionsstorleken är beloppet din hävstång styr, inte dina pengar. När du stänger får du tillbaka din marginal plus vinsten eller förlusten.';

  @override
  String get hlLiquidation => 'Likvidation';

  @override
  String hlLiqAway(String percent) {
    return '$percent bort';
  }

  @override
  String get hlNoLiquidationPrice => 'Inget likvidationspris';

  @override
  String get hlMarginModeAdd => 'Lägg till';

  @override
  String get hlMarginModeRemove => 'Ta bort';

  @override
  String hlMarginAddTitle(String coin) {
    return 'Lägg till marginal på $coin';
  }

  @override
  String hlMarginRemoveTitle(String coin) {
    return 'Ta bort marginal från $coin';
  }

  @override
  String hlMarginAddSummary(String amount) {
    return 'Lägger till $amount från ditt saldo i Investera i den här positionen.';
  }

  @override
  String hlMarginRemoveSummary(String amount) {
    return 'Tar ut $amount ur den här positionen tillbaka till ditt saldo i Investera.';
  }

  @override
  String hlMarginLiqMoves(String from, String to) {
    return 'Likvidationspriset går från $from till $to.';
  }

  @override
  String hlMarginCashMoves(String from, String to) {
    return 'Ditt saldo i Investera går från $from till $to.';
  }

  @override
  String hlSlipChangesPosition(String coin) {
    return 'Det här ändrar också hävstången och marginalläget för din öppna position i $coin.';
  }

  @override
  String hlSlipOiCapWarning(String coin) {
    return '$coin har nått sin gräns för öppet intresse. Ordrar som ökar en position kan avvisas. Att minska eller stänga fungerar fortfarande.';
  }

  @override
  String get hlRejectTick =>
      'Priset passar inte marknadens prissteg. Prova ett jämnare pris.';

  @override
  String get hlRejectMinNotional => 'Ordrar måste vara värda minst 10 \$.';

  @override
  String get hlRejectReduceOnly =>
      'Den här ordern kan bara minska din position, men den skulle ha ökat den. Positionen kan redan vara stängd.';

  @override
  String get hlRejectPostOnly =>
      'En order som endast är maker kan inte matchas direkt. Flytta priset bort från marknaden.';

  @override
  String get hlRejectNoLiquidity =>
      'Det fanns ingen motpart till det priset. Försök igen eller tillåt mer slippage.';

  @override
  String get hlRejectTpsl =>
      'Take profit- eller stop loss-priset ligger på fel sida av aktuellt pris.';

  @override
  String get hlRejectOiCap =>
      'Marknaden har nått sin gräns för öppet intresse, så att öka en position är pausat. Du kan fortfarande minska eller stänga.';

  @override
  String get hlRejectOracle => 'Priset ligger för långt från marknadspriset.';

  @override
  String amountMinimumInline(String amount) {
    return 'Minst $amount';
  }

  @override
  String get salSource => 'Källa';

  @override
  String get portfolioStatVolume => 'Handlad volym';

  @override
  String get portfolioStatTrades => 'Affärer';

  @override
  String get investingDeposit => 'Insättning till Investera';

  @override
  String get predictionsDeposit => 'Insättning till Prognoser';

  @override
  String get walletActionsTitle => 'Finanscenter';

  @override
  String portfolioCategoryShare(String percent) {
    return '$percent av totalen';
  }

  @override
  String get shareHeaderLabel => 'Skicka till en vän';

  @override
  String get bragPositionAction => 'Visa upp den här positionen';

  @override
  String get bragPositionActionSub => 'Ett kort med ditt resultat';

  @override
  String get bragPortfolioAction => 'Visa upp din portfölj';

  @override
  String get bragBarLabel => 'Dela och skryt';

  @override
  String get bragPortfolioBarLabel => 'Dela portföljen';

  @override
  String get bragPnlBarLabel => 'Dela vinster';

  @override
  String get bragMyPnl => 'Mina vinster';

  @override
  String bragShareText(String title, String link) {
    return '$title i Kute $link';
  }

  @override
  String get bragMyPortfolio => 'Min portfölj';

  @override
  String bragHoldingsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count till',
      one: '+$count till',
    );
    return '$_temp0';
  }

  @override
  String get bragCodeLabel => 'Kod';

  @override
  String get bragSinceYouBought => 'Sedan köpet';

  @override
  String get bragAboutIt => 'Skryt om det';

  @override
  String get positionShareCardSub =>
      'Skicka marknaden eller visa upp ditt resultat';

  @override
  String get recoverYourAccountTitle => 'Återställ ditt konto';

  @override
  String get barNeedAmount => 'Ange ett belopp';

  @override
  String get barNeedLowerAmount => 'Sänk beloppet';

  @override
  String get barNeedRaiseAmount => 'Höj beloppet';

  @override
  String get barNeedRecipient => 'Lägg till mottagare';

  @override
  String get barNeedNetwork => 'Välj ett nätverk';

  @override
  String get barNeedCoin => 'Välj ett mynt';

  @override
  String get barNeedAddress => 'Klistra in en adress';

  @override
  String get barNeedValidAddress => 'Kontrollera adressen';

  @override
  String get barNeedTick => 'Kryssa i rutan för att fortsätta';

  @override
  String get barNeedPin => 'Ange din 6-siffriga PIN';

  @override
  String get barNeedPinAgain => 'Ange PIN igen';

  @override
  String get barNeedPinCreate => 'Skapa';

  @override
  String get barNeedName => 'Ange ett namn';

  @override
  String get barNeedCode => 'Ange en kod';

  @override
  String get barNeedPhrase => 'Ange dina 12 ord';

  @override
  String get passkeyChoiceHaveWallet => 'Jag har redan en plånbok';

  @override
  String get startLogIn => 'Logga in';

  @override
  String get logInChoiceDescription => 'Välj hur du öppnar din plånbok.';

  @override
  String get logInWithWords => 'Använd dina 12 ord';

  @override
  String get barNeedPublicKey => 'Klistra in en publik nyckel';

  @override
  String get barNeedNote => 'Skriv en anteckning';

  @override
  String get barNeedFee => 'Välj en avgift';

  @override
  String get barNeedPrice => 'Hämtar ett pris…';

  @override
  String get barNeedOption => 'Välj ett alternativ';

  @override
  String get barNeedWallet => 'Välj en plånbok';

  @override
  String get barNeedCheckAmount => 'Kontrollera beloppet';

  @override
  String get barNeedWait => 'Ett ögonblick…';

  @override
  String get searchPredictionsOrManageAi =>
      'Sök prognoser eller hantera med AI';

  @override
  String get searchInvestmentsOrManageAi =>
      'Sök investeringar eller hantera med AI';

  @override
  String get searchOrManageAi => 'Sök eller hantera med AI';

  @override
  String get connectOwnAiTitle => 'Anslut din egen AI';

  @override
  String get connectOwnAiSubtitle =>
      'Låt Claude, ChatGPT eller Grok hantera din plånbok';

  @override
  String get financialHubAndSettings => 'Finanscenter och inställningar';

  @override
  String get portfolioStatsActive => 'Aktiva';

  @override
  String get portfolioStatsHistoric => 'Historik';

  @override
  String get portfolioStatAtStake => 'Insatt belopp';

  @override
  String get portfolioProfitLoss => 'Vinster';

  @override
  String slipCtaAddTo(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Öka long · $amount',
        'other': 'Öka short · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaReduce(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Minska long · $amount',
        'other': 'Minska short · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaClose(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Stäng long',
        'other': 'Stäng short',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaFlip(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Vänd till long · $amount',
        'other': 'Vänd till short · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionAdds(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Du har en long på $size $coin — detta ökar den',
        'other': 'Du har en short på $size $coin — detta ökar den',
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
            'Du har en long på $size $coin — detta minskar den till $remaining $coin',
        'other':
            'Du har en short på $size $coin — detta minskar den till $remaining $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionCloses(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Du har en long på $size $coin — detta stänger den',
        'other': 'Du har en short på $size $coin — detta stänger den',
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
            'Du har en long på $size $coin — detta stänger den och öppnar en short på $remainder $coin',
        'other':
            'Du har en short på $size $coin — detta stänger den och öppnar en long på $remainder $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptAddedTo(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Ökade long',
        'other': 'Ökade short',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptReduced(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Minskade long · $size $coin',
        'other': 'Minskade short · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptClosed(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Stängde long',
        'other': 'Stängde short',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptFlipped(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Vände till long · $size $coin',
        'other': 'Vände till short · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String get investmentsTotal => 'Investeringar totalt';

  @override
  String oneBalanceMovingTo(String amount, String venue) {
    return '$amount flyttas till $venue';
  }

  @override
  String oneBalanceComingBack(String amount, String venue) {
    return '$amount på väg tillbaka från $venue';
  }

  @override
  String oneBalanceWaitingToWithdraw(String amount) {
    return '$amount otillgängligt tills balanseringen är klar';
  }

  @override
  String oneBalanceIncoming(String amount) {
    return 'Inkommande $amount';
  }

  @override
  String slipAddToInvestments(String amount) {
    return 'Lägg till $amount i Dollar';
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
    return 'Lägg minimum på $side';
  }

  @override
  String betAmountOnSide(String amount, String side) {
    return '$amount på $side';
  }

  @override
  String slipAddThenOrder(String amount, String order) {
    return 'Lägg till $amount · $order';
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
        'long': 'Ökar din Long',
        'other': 'Ökar din Short',
      },
    );
    return '$_temp0';
  }

  @override
  String betSlipPaysIfYouWin(String side, String amount) {
    return '$side · betalar $amount om du vinner';
  }

  @override
  String get slipMoveFee => 'Flyttavgift';

  @override
  String get slipMoveFromDollars => 'Flytt från Dollar';

  @override
  String get slipMoveFromBitcoin => 'Flytt från Bitcoin';

  @override
  String get slipMoveFromInvesting => 'Flytt från Investera';

  @override
  String get slipMoveFromPredictions => 'Flytt från Prognoser';

  @override
  String get addMoneyToInvestments => 'Lägg till pengar i Dollar';

  @override
  String get depositFromSpendingWallet => 'Din spendera-plånbok';

  @override
  String depositFromSpendingWalletWithBalance(String amount) {
    return 'Din spendera-plånbok · $amount';
  }

  @override
  String get depositFromAnotherWalletSubtitle =>
      'Få en adress att skicka dollar till';

  @override
  String get portfolioStatOpenPnl => 'Öppna vinster';

  @override
  String multiMoveSendTitle(String amount) {
    return 'Skicka $amount';
  }

  @override
  String multiMoveTitle(String amount, String destination) {
    return 'Flytta $amount till $destination';
  }

  @override
  String multiMoveDeliveredRemaining(String delivered, String remaining) {
    return '$delivered levererat · $remaining kvar';
  }

  @override
  String get activityPartlyDone => 'Delvis klart';

  @override
  String multiMoveStillIn(String amount, String place) {
    return '$amount finns kvar i $place';
  }

  @override
  String multiMovePurchaseWaiting(String amount, String balance) {
    return 'Dina $amount finns i $balance. Tryck för att flytta dem till Bitcoin';
  }

  @override
  String multiMoveSendWaiting(String amount, String balance) {
    return 'Dina $amount finns i $balance. Betalningen skickades inte';
  }

  @override
  String get usdReceiveDepositNow => 'Sätt in nu';

  @override
  String get usdReceiveFromYourWallet => 'Från din plånbok';

  @override
  String get usdReceiveFromAnotherWallet => 'Från en annan plånbok eller börs';

  @override
  String get receiveAnotherCrypto => 'Annan krypto';

  @override
  String anotherCryptoCoinsAndMore(String coins) {
    return '$coins och fler';
  }

  @override
  String anotherCryptoCoinsPair(String first, String second) {
    return '$first och $second';
  }

  @override
  String get usdWithdrawToYourWallet => 'Till din plånbok';

  @override
  String get usdWithdrawToAnotherWallet => 'Till en annan plånbok eller börs';

  @override
  String get usdWithdrawNow => 'Ta ut nu';

  @override
  String slipStepAddingToInvestments(String amount) {
    return 'Lägger till $amount i Dollar';
  }

  @override
  String get slipStepPreparingPrediction => 'Gör din förutsägelse klar';

  @override
  String get slipStepPreparingOrder => 'Gör din order klar';

  @override
  String slipStepPlacingBet(String amount, String side) {
    return 'Lägger $amount på $side';
  }

  @override
  String slipStepOpeningOrder(String amount, String side, String market) {
    return 'Öppnar $amount $side $market';
  }

  @override
  String get slipStepTakingLonger =>
      'Det tar längre tid än väntat. Vänta lite till, snart klart.';

  @override
  String slipFundingReadyToPlace(String amount) {
    return 'Dina $amount finns i Dollar. Tryck för att lägga.';
  }

  @override
  String get slipFundingBitcoinBack =>
      'Det gick inte att lägga till i Dollar. Din bitcoin kommer tillbaka.';

  @override
  String get slipFundingPriceMoved => 'Priset rörde sig för snabbt.';

  @override
  String get slipFundingRoundClosed =>
      'Den här rundan stängde innan dina pengar kom fram.';

  @override
  String slipFundingRoundPriceMoved(String price) {
    return 'Priset ändrades till $price medan dina pengar var på väg.';
  }

  @override
  String slipFundingRoundEnded(String amount) {
    return 'Den här rundan tog slut medan dina pengar var på väg. Dina $amount finns i Prognoser.';
  }

  @override
  String slipFundingInPredictions(String amount) {
    return 'Dina $amount finns i Prognoser. Tryck för att försöka igen.';
  }

  @override
  String slipFundingInInvesting(String amount) {
    return 'Dina $amount finns i Investera. Tryck för att försöka igen.';
  }

  @override
  String hlMarginStepAdding(String amount, String coin) {
    return 'Lägger till $amount marginal på $coin';
  }

  @override
  String hlMarginFundingReady(String amount) {
    return 'Dina $amount finns i Dollar. Tryck för att lägga till marginal.';
  }

  @override
  String get positionProtectIt => 'Skydda den';

  @override
  String hlRiskLiquidationLong(String market, String price, String amount) {
    return 'Om $market faller till $price stängs positionen och du förlorar $amount.';
  }

  @override
  String hlRiskLiquidationShort(String market, String price, String amount) {
    return 'Om $market stiger till $price stängs positionen och du förlorar $amount.';
  }

  @override
  String polyRiskOutcome(String outcome, String cost, String payout) {
    return 'Om $outcome förlorar, förlorar du $cost; om det vinner får du $payout.';
  }

  @override
  String moneyStepMovingFrom(String amount, String source) {
    return 'Flyttar $amount från $source';
  }

  @override
  String moneyStepMovedFrom(String amount, String source) {
    return 'Flyttade $amount från $source';
  }

  @override
  String moneyStepMovingFromTo(
      String amount, String source, String destination) {
    return 'Flyttar $amount från $source → $destination';
  }

  @override
  String moneyStepMovedFromTo(
      String amount, String source, String destination) {
    return 'Flyttade $amount från $source → $destination';
  }

  @override
  String moneyStepMoveFailed(String amount, String source) {
    return '$amount från $source flyttades inte';
  }

  @override
  String moneyStepFellBack(String source, String via) {
    return '$source-rutten är upptagen, går via $via';
  }

  @override
  String moneyStepViaDollars(String source, String via) {
    return '$source går via $via';
  }

  @override
  String moneyStepRouteUnavailable(String source, String via) {
    return '$source-rutten är inte tillgänglig, går via $via';
  }

  @override
  String moneyStepTooSmallDirect(String source, String via) {
    return 'För lite för att gå direkt från $source, går via $via';
  }

  @override
  String multiMoveOrderWaiting(String amount, String balance) {
    return 'Dina $amount finns i $balance. Ordern genomfördes inte';
  }

  @override
  String get moneyStepConverting => 'Konverterar till pUSD';

  @override
  String get moneyStepConverted => 'Konverterat till pUSD';

  @override
  String moneyStepGathering(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Väntar på att allt ska komma fram',
      two: 'Väntar på att båda ska komma fram',
    );
    return '$_temp0';
  }

  @override
  String moneyStepGathered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Allt har kommit fram',
      two: 'Båda har kommit fram',
    );
    return '$_temp0';
  }

  @override
  String moneyStepMovingTwo(
      String amount1, String source1, String amount2, String source2) {
    return 'Flyttar $amount1 från $source1 och $amount2 från $source2';
  }

  @override
  String moneyStepMovingMany(String amount, int count) {
    return 'Flyttar $amount från $count saldon';
  }

  @override
  String get moneyStepApproving => 'Godkänner utgift';

  @override
  String get moneyStepApproved => 'Utgift godkänd';

  @override
  String get moneyStepConfirming => 'Bekräftar saldo';

  @override
  String get moneyStepConfirmed => 'Saldo bekräftat';

  @override
  String get moneyStepCrediting => 'Krediterar handelssaldot';

  @override
  String get moneyStepCredited => 'Krediterat till handelssaldot';

  @override
  String moneyStepBuying(String amount) {
    return 'Flyttar $amount till Bitcoin';
  }

  @override
  String moneyStepBought(String amount) {
    return 'Flyttade $amount till Bitcoin';
  }

  @override
  String get moneyStepArriving => 'Anländer i Bitcoin';

  @override
  String get moneyStepArrived => 'Anlände i Bitcoin';

  @override
  String moneyStepSending(String amount) {
    return 'Skickar $amount';
  }

  @override
  String moneyStepSent(String amount) {
    return 'Skickade $amount';
  }

  @override
  String moneyStepCompact(String source, String destination, String amount) {
    return '$source → $destination · $amount';
  }

  @override
  String moneyJourneyAt(String place) {
    return 'Hos $place';
  }

  @override
  String moneyJourneyArrived(int count, int total) {
    return '$count av $total framme';
  }

  @override
  String get moneyJourneyPlaced => 'Lagd!';

  @override
  String cctpRefundReturnedTo(String network, String address) {
    return 'Återbetalt till din $network-adress $address.';
  }

  @override
  String get cctpRefundMoveWithWallet =>
      'Använd en plånbok som MetaMask med samma återställningsfras för att flytta dem.';

  @override
  String get cctpRefundContactSupport =>
      'Kontakta supporten för att flytta dem.';

  @override
  String get portfolioSectionPnlCharts => 'Vinster';

  @override
  String get portfolioSectionBalances => 'Positioner';

  @override
  String balanceChangePastWeek(String change) {
    return '$change senaste veckan';
  }

  @override
  String balanceChangePastMonth(String change) {
    return '$change senaste månaden';
  }

  @override
  String balanceChangePast3Months(String change) {
    return '$change senaste 3 månaderna';
  }

  @override
  String balanceChangePastYear(String change) {
    return '$change senaste året';
  }

  @override
  String balanceChangeAllTime(String change) {
    return '$change totalt';
  }

  @override
  String balanceChangeSince(String change, String date) {
    return '$change sedan $date';
  }

  @override
  String balanceChangeBetween(String change, String start, String end) {
    return '$change, $start – $end';
  }

  @override
  String get balanceNoChangePastWeek => 'Ingen förändring senaste veckan';

  @override
  String get balanceNoChangePastMonth => 'Ingen förändring senaste månaden';

  @override
  String get balanceNoChangePast3Months =>
      'Ingen förändring senaste 3 månaderna';

  @override
  String get balanceNoChangePastYear => 'Ingen förändring senaste året';

  @override
  String balanceNoChangeSince(String date) {
    return 'Ingen förändring sedan $date';
  }

  @override
  String balanceNoChangeBetween(String start, String end) {
    return 'Ingen förändring, $start – $end';
  }

  @override
  String get balanceChartEmptyBitcoin =>
      'Ditt saldo över tid visas här när du har bitcoin';

  @override
  String get balanceChartEmptyDollars =>
      'Ditt saldo över tid visas här när du har dollar';

  @override
  String get chartPeriodPastDay => 'Senaste dygnet';

  @override
  String get chartPeriodPastWeek => 'Senaste veckan';

  @override
  String get chartPeriodPastMonth => 'Senaste månaden';

  @override
  String get chartPeriodPast3Months => 'Senaste 3 månaderna';

  @override
  String get chartPeriodPastYear => 'Senaste året';

  @override
  String get chartPeriodAllTime => 'All tid';

  @override
  String get chartNoChange => 'Ingen förändring';

  @override
  String get pnlChartNoHistory =>
      'Dina vinster visas efter din första position.';

  @override
  String get balanceChartNoHistory =>
      'Din saldohistorik börjar med din första transaktion.';

  @override
  String get pnlChartEmpty =>
      'Dina vinster visas här när du handlar eller förutsäger';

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
  String get portfolioBuyingPower => 'Tillgängligt att investera';

  @override
  String get portfolioNoOpenPositions => 'Inga öppna positioner';

  @override
  String portfolioRowShares(String shares, String price) {
    return '$shares andelar · snitt $price';
  }

  @override
  String portfolioRowEntry(String price) {
    return 'ingång $price';
  }

  @override
  String get activityOnItsWay => 'På väg';

  @override
  String get investingTradfi => 'Traditionella';

  @override
  String get purchaseShort => 'Köp';

  @override
  String get categoryGroupDiscover => 'Upptäck';

  @override
  String get categoryGroupMarkets => 'Marknader';

  @override
  String get categoryGroupTopics => 'Ämnen';

  @override
  String get categoryGroupTrendingNow => 'Trendar nu';

  @override
  String categoryStatMarkets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count marknader',
      one: '1 marknad',
    );
    return '$_temp0';
  }

  @override
  String get categoryStatMostActive => 'Mest aktiva';

  @override
  String get categoryStatToday => 'idag';

  @override
  String categoryStatVolToday(String amount) {
    return '$amount vol. idag';
  }

  @override
  String categoryAllOf(String group) {
    return 'Allt inom $group';
  }

  @override
  String get searchHomeMovingNow => 'Rör sig nu';

  @override
  String get searchHomeTrendingPredictions => 'Trendande prognoser';

  @override
  String get barPickMarketGroup => 'Välj en marknadsgrupp';

  @override
  String get barPickMarketGroupSub => 'eller be Sal hitta en';

  @override
  String get barShareWithFriends => 'Skicka till en vän';

  @override
  String get barShareMarketSub => 'Skicka marknaden eller en prognos';

  @override
  String get barSharePositionSub => 'Skicka marknaden eller din position';

  @override
  String get shareTheMarket => 'Skicka marknaden';

  @override
  String get shareTheMarketSub => 'De får en länk för att titta på den';

  @override
  String get shareThisPosition => 'Skicka den här positionen';

  @override
  String get shareThisPositionSub => 'Marknaden och hur det går för dig';

  @override
  String get sendThisPrediction => 'Skicka den här prognosen';

  @override
  String get sendThisInvestment => 'Skicka den här investeringen';

  @override
  String get sendThisPickSub => 'De får ditt val, redo att läggas';

  @override
  String sharePickOn(String outcome, String title) {
    return '$outcome på $title';
  }

  @override
  String get portfolioInvestedLabel => 'Investerat';

  @override
  String get portfolioAvailableLabel => 'Tillgängligt';

  @override
  String get balanceNoHistoryTitle => 'Ingen saldohistorik än';

  @override
  String get balanceNoHistorySub => 'Den börjar med din första transaktion.';

  @override
  String balanceGoalLevel(int level) {
    return 'Nivå $level';
  }

  @override
  String get balanceLevelName0 => 'Kute Tupplur';

  @override
  String get balanceLevelName1 => 'Kute Mynt';

  @override
  String get balanceLevelName2 => 'Kute Stapel';

  @override
  String get balanceLevelName3 => 'Kute Prispall';

  @override
  String get balanceLevelName4 => 'Kute Portfölj';

  @override
  String get balanceLevelName5 => 'Kute Valv';

  @override
  String get balanceLevelName6 => 'Kute Torn';

  @override
  String get balanceLevelName7 => 'Kute Tackor';

  @override
  String get balanceLevelName8 => 'Kute Hög';

  @override
  String get balanceLevelName9 => 'Kute Krona';

  @override
  String get balanceLevelName10 => 'Kute Legend';

  @override
  String get balanceLevelName11 => 'Utanför Kute-graferna';

  @override
  String balanceGoalProgress(int percent, String goal) {
    return '$percent % till $goal';
  }

  @override
  String get balanceGoalsHeading => 'Mål';

  @override
  String get balanceGoalsTab => 'Mål';

  @override
  String get balanceLadderTitle => 'Nivåer';

  @override
  String balanceLadderFrom(String amount) {
    return 'Från $amount';
  }

  @override
  String balanceLadderUnder(String amount) {
    return 'Under $amount';
  }

  @override
  String get balanceGoalNext => 'Nästa mål';

  @override
  String balanceGoalToGo(String amount) {
    return '$amount kvar';
  }

  @override
  String balanceGoalChartLabel(String goal) {
    return 'Nästa: $goal';
  }

  @override
  String balanceGoalMove(String amount) {
    return 'Flytta $amount till Dollar';
  }

  @override
  String get balanceGoalMovePlain => 'Flytta till Dollar';

  @override
  String balanceMilestonePassed(String amount) {
    return 'Du passerade $amount';
  }

  @override
  String get balanceMilestonePassedLine =>
      'Bitcoin och dollar tillsammans. Sal låtsas att det inte är något.';

  @override
  String get pnlNoHistoryTitle => 'Inga vinster än';

  @override
  String get pnlByVenue => 'Per plattform';

  @override
  String get portfolioPnlAllVenues => 'Alla';

  @override
  String portfolioOpenPnlNotCharted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count positioner finns inte i diagrammet (ingen historik)',
      one: '1 position finns inte i diagrammet (ingen historik)',
    );
    return '$_temp0';
  }

  @override
  String portfolioHeroUp(String amount) {
    return 'Upp $amount';
  }

  @override
  String portfolioHeroDown(String amount) {
    return 'Ner $amount';
  }

  @override
  String portfolioPnlYoureUp(String amount) {
    return 'Du ligger $amount plus';
  }

  @override
  String portfolioPnlYoureDown(String amount) {
    return 'Du ligger $amount minus';
  }

  @override
  String get portfolioPnlFromClosed => 'Från stängda positioner';

  @override
  String get portfolioPnlOnOpen => 'På öppna positioner';

  @override
  String get portfolioPnlByProduct => 'Per produkt';

  @override
  String get portfolioClosedPositions => 'Stängda positioner';

  @override
  String get portfolioBrowseInvesting => 'Utforska investeringar';

  @override
  String get dollarsStartInvesting => 'Börja investera';

  @override
  String get activityFilterTrades => 'Affärer';

  @override
  String get activityFilterPayouts => 'Utbetalningar';

  @override
  String get activityFilterTransfers => 'Överföringar';

  @override
  String activityRowClosedLong(String coin) {
    return 'Stängd · $coin long';
  }

  @override
  String activityRowClosedShort(String coin) {
    return 'Stängd · $coin short';
  }

  @override
  String get pnlStatRealisedAllTime => 'Realiserat totalt';

  @override
  String get pnlStatUnrealisedAllTime => 'Orealiserat totalt';

  @override
  String portfolioInvestedInVenue(String venue) {
    return 'Investerat i $venue';
  }

  @override
  String get pnlStatWinRate => 'Vinstandel';

  @override
  String get portfolioAllTime => 'All tid';

  @override
  String get barWhatIsThis => 'Vad är det här?';

  @override
  String get barReceiveExplainSub => 'Sal förklarar hur mottagning fungerar';

  @override
  String get barReceiveQuestion =>
      'Förklara den här mottagningsskärmen: QR-koden, Lightning-adressen, Kombinerad vs Endast Bitcoin vs Endast Lightning, och vad ”Tar även emot” betyder';

  @override
  String get barScannerLabel => 'Vad kan jag skanna?';

  @override
  String get barScannerQuestion =>
      'Vad kan jag skanna med Kutes skanner: adresser, fakturor, QR-koder, och vad händer efter en skanning?';

  @override
  String get barBackupLabel => 'Varför säkerhetskopiera?';

  @override
  String get barBackupQuestion =>
      'Varför ska jag säkerhetskopiera min plånbok, vad är återställningsfrasen och hur förvarar jag den säkert?';

  @override
  String get barReceiptLabel => 'Vad hände här?';

  @override
  String get barReceiptQuestion =>
      'Förklara det här transaktionskvittot: vad som flyttades, avgifterna, statusen och vad varje rad betyder';

  @override
  String get barAskSalSub => 'Fråga Sal om den här skärmen';

  @override
  String get barMoveMoney => 'Flytta pengar';

  @override
  String get barMoveMoneySub => 'fråga Sal vart de ska';

  @override
  String get barAskWhatNext => 'Fråga Sal vad som händer sen';

  @override
  String get barAskAboutKute => 'Fråga Sal om Kute';

  @override
  String get searchHomeRecent => 'Senaste';

  @override
  String get searchHomeClear => 'Rensa';

  @override
  String get searchScopeTitle => 'Sök i';

  @override
  String get searchShowMore => 'Visa fler';

  @override
  String get shareSendToAnyone => 'Skicka till vem som helst';

  @override
  String get shareSendToAnyoneSubtitle => 'En länk de hämtar med Kute';

  @override
  String get shareWhoIsItFor => 'Vem är det till?';

  @override
  String get shareFirstNameHint => 'Förnamn (valfritt)';

  @override
  String get shareCreateLink => 'Skapa länk';

  @override
  String get shareCreatingLink => 'Skapar länk';

  @override
  String get shareCreateFailed => 'Kunde inte skapa länken. Försök igen.';

  @override
  String shareAmountInBitcoin(String amount) {
    return '$amount i Bitcoin';
  }

  @override
  String shareMessageNamed(String name, String amount, String url) {
    return '$name, jag har skickat $amount till dig med Kute. Hämta det här: $url';
  }

  @override
  String shareMessageUnnamed(String amount, String url) {
    return 'Jag har skickat $amount till dig med Kute. Hämta det här: $url';
  }

  @override
  String shareMessagePredictionNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, jag har skickat en prognos till dig på Kute: $outcome på $title, $amount. Hämta den: $url';
  }

  @override
  String shareMessagePredictionUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Jag har skickat en prognos till dig på Kute: $outcome på $title, $amount. Hämta den: $url';
  }

  @override
  String shareMessageInvestmentNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, jag har skickat en investering till dig på Kute: $outcome på $title, $amount. Hämta den: $url';
  }

  @override
  String shareMessageInvestmentUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Jag har skickat en investering till dig på Kute: $outcome på $title, $amount. Hämta den: $url';
  }

  @override
  String shareLinkSentWaiting(String name) {
    return 'Länk skickad · väntar på att $name hämtar';
  }

  @override
  String get shareLinkSentWaitingUnnamed =>
      'Länk skickad · väntar på att hämtas';

  @override
  String get shareLinkClaimedReady => 'Hämtad · redo att skicka';

  @override
  String get shareLinkPaid => 'Skickat';

  @override
  String get shareLinkCancelled => 'Avbruten';

  @override
  String get shareLinkExpired => 'Utgången';

  @override
  String get shareLinkCancel => 'Avbryt länk';

  @override
  String get shareLinkCancelFailed => 'Kunde inte avbryta länken. Försök igen.';

  @override
  String get shareLinkShareAgain => 'Dela igen';

  @override
  String get sharePendingLinksTitle => 'Länkar du har skickat';

  @override
  String shareClaimedPromptTitle(String name, String amount) {
    return '$name har hämtat dina $amount';
  }

  @override
  String shareClaimedPromptTitleUnnamed(String amount) {
    return 'Dina $amount har hämtats';
  }

  @override
  String get shareClaimedPromptBody =>
      'Skicka nu för att slutföra. Det lämnar din plånbok först när du bekräftar.';

  @override
  String get shareSendNow => 'Skicka nu';

  @override
  String get shareLater => 'Senare';

  @override
  String get storageWarningBackupTitle => 'Skriv ner dina 12 ord';

  @override
  String get storageWarningBackupBody =>
      'Den här plånboken finns i den här webbläsaren. Webbläsaren kan radera en webbplats data om du inte öppnar den på 7 dagar. Dina 12 ord är det enda sättet att få tillbaka den.';

  @override
  String get storageWarningHomeScreenTitle => 'Lägg till Kute på hemskärmen';

  @override
  String get storageWarningHomeScreenBody =>
      'På hemskärmen behåller Kute sina data även om du inte öppnar den på ett tag. Öppna Dela-menyn och välj Lägg till på hemskärmen. Där startar Kute tom: tryck på Logga in och ange dina 12 ord.';

  @override
  String get storageWarningDockTitle => 'Lägg till Kute i Dock';

  @override
  String get storageWarningDockBody =>
      'Välj Arkiv och sedan Lägg till i Dock i Safari. Kute öppnas då från Dock som en egen app, skild från Safari. Den startar tom: välj Logga in och ange dina 12 ord.';

  @override
  String get shareSendFailed =>
      'Kunde inte skicka. Kute frågar igen nästa gång appen öppnas.';

  @override
  String claimTitle(String sender, String amount) {
    return '$sender har skickat $amount till dig';
  }

  @override
  String get claimSomeone => 'Någon';

  @override
  String claimMarketLine(String market) {
    return 'för en förutsägelse på $market';
  }

  @override
  String get claimButton => 'Hämta';

  @override
  String get claimClaiming => 'Hämtar';

  @override
  String get claimOnItsWay => 'På väg';

  @override
  String claimArrivesWhenOpens(String sender) {
    return 'Det kommer när $sender öppnar Kute.';
  }

  @override
  String claimSentPrediction(String sender) {
    return '$sender har skickat en prognos till dig';
  }

  @override
  String claimSentInvestment(String sender) {
    return '$sender har skickat en investering till dig';
  }

  @override
  String claimPickAmount(String outcome, String amount) {
    return '$outcome · $amount';
  }

  @override
  String claimWaitingForSender(String sender) {
    return 'Väntar på att $sender skickar det';
  }

  @override
  String claimArrivedInDollars(String amount) {
    return '$amount finns i dina Dollar';
  }

  @override
  String get claimPlacePrediction => 'Lägg prognosen';

  @override
  String get claimPlaceInvestment => 'Lägg investeringen';

  @override
  String get claimOpenMarket => 'Öppna marknaden';

  @override
  String get claimAlreadyClaimed => 'Den här länken har redan hämtats.';

  @override
  String get claimExpired => 'Den här länken har gått ut.';

  @override
  String get claimUnavailable => 'Den här länken är inte tillgänglig.';

  @override
  String get claimFailed => 'Kunde inte hämta. Försök igen.';

  @override
  String get claimNeedsWallet =>
      'Din plånbok förbereds fortfarande. Försök igen om en stund.';

  @override
  String get shareMarketShareLink => 'Skicka länken';

  @override
  String shareMarketLookAt(String title, String link) {
    return 'Kolla in det här på Kute: $title $link';
  }

  @override
  String shareMarketChance(String chance) {
    return '$chance % chans';
  }

  @override
  String get sendRecipientSearchHint =>
      'Namn, telefon eller valfri kryptoadress';

  @override
  String get sendRecipientSearchHintNoPhone => 'Namn eller valfri kryptoadress';

  @override
  String get sendMoveToYourDollars => 'Flytta till dina Dollar';

  @override
  String get sendMoveToYourBitcoin => 'Flytta till din Bitcoin';

  @override
  String sendWhatTitle(String name) {
    return 'Skicka till $name';
  }

  @override
  String get sendWhatSubtitle => 'Vad skickar du?';

  @override
  String get sendWhatGift => 'En prognos eller investering';

  @override
  String get sendDollarsTitle => 'Skicka dollar';

  @override
  String sendCoinTitle(String coin) {
    return 'Skicka $coin';
  }

  @override
  String get sendContacts => 'Kontakter';

  @override
  String get sendToAFriend => 'Skicka till en vän';

  @override
  String get sendToAFriendSub => 'De hämtar det med Kute, ingen plånbok behövs';

  @override
  String get sendDollarsToAFriend => 'Skicka dollar till en vän';

  @override
  String get sendSomeoneElse => 'Någon annan';

  @override
  String get sendAllowContactsInSettings => 'Tillåt kontakter i Inställningar';

  @override
  String get sendAllowContactsInSettingsSub =>
      'Kute kan bara visa kontakter du tillåter';

  @override
  String get sendNoContactsMatch => 'Inga kontakter matchar';

  @override
  String get sendContactsSearchHint => 'Sök kontakter';

  @override
  String get sendContactsSeeYours => 'Se dina kontakter';

  @override
  String get sendContactsSeeYoursSub =>
      'Skicka till vänner från din telefonbok';

  @override
  String sendLinkToPhone(String phone) {
    return 'Skicka en länk till $phone';
  }

  @override
  String get sendBadgeKute => 'På Kute';

  @override
  String get sendBadgeLightning => 'Lightning-adress';

  @override
  String get usdReceiveFromYourBitcoin => 'Från din Bitcoin';

  @override
  String get receiveFromYourDollars => 'Från dina Dollar';

  @override
  String usdDollarsBalanceLine(String amount) {
    return '$amount i Dollar';
  }

  @override
  String get receiveBitcoinAndLightning => 'Bitcoin och Lightning';

  @override
  String get sendRailBitcoinOnchain => 'Bitcoin · on-chain';

  @override
  String get sendRailLightning => 'Lightning';

  @override
  String get sendRailSpark => 'Spark';

  @override
  String usdSendNotNetworkAddress(String network) {
    return 'Inte en $network-adress';
  }

  @override
  String usdSendResolvedRail(String network, String asset) {
    return '$network · $asset';
  }

  @override
  String get sendPickMarket => 'Skicka en prognos eller investering';

  @override
  String get sendPickMarketSub => 'Sök en marknad och välj sedan sida';

  @override
  String get sendPickMarketSearchHint => 'Sök prognoser och investeringar';

  @override
  String get sendPickMarketNoResults => 'Inget matchar';

  @override
  String get sendPickSideSub => 'Välj sidan de får';

  @override
  String get shareSendAgainWhatsApp => 'Skicka igen via WhatsApp';

  @override
  String get shareSendAgainSms => 'Skicka igen via sms';

  @override
  String get sendToLabel => 'Skicka till';

  @override
  String get predictionsChance => 'chans';

  @override
  String get actionSoon => 'Snart';

  @override
  String get sendDollarsCaption => '\$ · stocks · ₿';

  @override
  String get buyDollarsAction => 'Köp dollar';

  @override
  String get passkeyPrfUnsupportedTitle =>
      'Den här lösenordshanteraren kan inte hålla din Kute-plånbok';

  @override
  String get passkeyPrfUnsupportedBody =>
      'Den stöder inte nyckeln som Kute behöver, så inget skapades.';

  @override
  String get passkeyPrfUseApplePasswords => 'Använd appen Lösenord';

  @override
  String get passkeyPrfUseGooglePasswordManager =>
      'Använd Googles lösenordshanterare';

  @override
  String get passkeyPrfPickApplePasswords => 'Välj Lösenord när du tillfrågas';

  @override
  String get passkeyPrfPickGooglePasswordManager =>
      'Välj Googles lösenordshanterare när du tillfrågas';

  @override
  String get passkeyPrfUsePhraseInstead =>
      'Använd en återställningsfras i stället';

  @override
  String get passkeyPrfTryAgain => 'Försök igen';

  @override
  String get passkeyPrfSignInTitle =>
      'Den här lösenordshanteraren returnerade inte din Kute-nyckel';

  @override
  String get passkeyPrfSignInBody =>
      'Inget ändrades. Försök igen och välj lösenordshanteraren som har din Kute-nyckel.';

  @override
  String get passkeyPrfRestoreBody =>
      'Den stöder inte nyckeln som Kute behöver för att öppna din plånbok. Återställ med din återställningsfras i stället.';

  @override
  String get passkeyPrfRestoreWithPhrase =>
      'Återställ med din återställningsfras';

  @override
  String get passkeyChoiceWorksWithApple => 'Fungerar med appen Lösenord';

  @override
  String get passkeyChoiceWorksWithGoogle =>
      'Fungerar med Googles lösenordshanterare';

  @override
  String get sendRecipientSendingTo => 'Skickar till';

  @override
  String get sendRecipientChange => 'Ändra';

  @override
  String get sendOtherContacts => 'Andra kontakter';

  @override
  String get chartSheetTitle => 'Diagram';

  @override
  String get chartIndEmaNote => 'Kortsiktig trend som vänder snabbt';

  @override
  String get chartIndBb => 'Bollingerband';

  @override
  String get chartIndBbNote => 'Hur mycket priset brukar svänga';

  @override
  String get chartIndRsiNote => 'Om köp eller sälj har gått för långt';

  @override
  String get chartIndMacdNote => 'Momentum som vänder upp eller ned';

  @override
  String get chartIndVwapNote =>
      'Genomsnittligt betalt pris, viktat efter volym';

  @override
  String get chartIndVolumeNote => 'Hur mycket som handlades varje period';

  @override
  String get chartReset => 'Återställ';

  @override
  String chartPaneLimit(String name) {
    return '$name är av: två får plats under diagrammet';
  }

  @override
  String get chartToolCursor => 'Markör';

  @override
  String get chartToolHorizontalLine => 'Horisontell linje';

  @override
  String get chartToolPriceLine => 'Prislinje';

  @override
  String get chartPriceLines => 'Prislinjer';

  @override
  String get chartPriceLineNew => 'Ny linje';

  @override
  String get chartPriceLineNewNote => 'Kontrolleras bara när Kute är öppet';

  @override
  String get chartPriceLineAbove => 'Över priset';

  @override
  String get chartPriceLineBelow => 'Under priset';

  @override
  String chartPriceLineReachedOn(String when) {
    return 'Nådd $when';
  }

  @override
  String chartPriceLineReachedToast(String coin, String price) {
    return '$coin nådde $price';
  }

  @override
  String chartPriceLineLimit(int count) {
    return 'Du har $count prislinjer. Ta bort en för att lägga till en ny.';
  }

  @override
  String get chartPriceLineAtPrice =>
      'Det är priset nu. Välj en nivå över eller under det.';

  @override
  String get chartPriceLineTooFar =>
      'Det är för långt från priset. Välj en närmare nivå.';

  @override
  String get chartPriceLineRemoveTitle => 'Ta bort den här prislinjen?';

  @override
  String chartPriceLineRemoveBody(String coin, String price) {
    return '$coin vid $price';
  }

  @override
  String get chartPriceLineRemoveCta => 'Ta bort';

  @override
  String get chartMoreTools => 'Mer';

  @override
  String get chartColor => 'Färg';

  @override
  String get chartBlueColor => 'Blå';

  @override
  String get chartLineSolid => 'Heldragen linje';

  @override
  String get chartLineDashed => 'Streckad linje';

  @override
  String get chartExtendLine => 'Förläng åt höger';

  @override
  String get chartLock => 'Lås';

  @override
  String get chartUnlock => 'Lås upp';

  @override
  String get chartDuplicate => 'Duplicera';

  @override
  String chartHintTapFirstPoint(String tool) {
    return 'Tryck på första punkten: $tool';
  }

  @override
  String get chartHintTapSecondPoint => 'Tryck nu på andra punkten.';

  @override
  String chartHintToolKept(String tool) {
    return '$tool förblir valt. Tryck på det för att sluta.';
  }

  @override
  String get chartHintLocked => 'Låst. Lås upp för att flytta.';

  @override
  String get chartHintPickToolKeep =>
      'Välj ett verktyg. Dubbeltryck för att behålla det valt.';

  @override
  String hlAboutTradedOn(String venue, String kind) {
    return 'Handlas på $venue · $kind';
  }

  @override
  String hlAboutMarketLabel(String name, String ticker) {
    return '$name ($ticker)';
  }

  @override
  String hlAboutFallbackBuilder(String market, String kind, String venue) {
    return '$market · $kind som handlas på $venue via Hyperliquid.';
  }

  @override
  String hlAboutFallbackMain(String market, String kind) {
    return '$market · $kind som handlas på Hyperliquid.';
  }

  @override
  String get hlAboutKindCryptoPerp =>
      'ett perpetuellt kontrakt på en kryptotoken';

  @override
  String get hlAboutKindStockPerp => 'ett aktiekopplat perpetuellt kontrakt';

  @override
  String get hlAboutKindCommodityPerp =>
      'ett råvarukopplat perpetuellt kontrakt';

  @override
  String get hlAboutKindIndexPerp => 'ett indexkopplat perpetuellt kontrakt';

  @override
  String get hlAboutKindFxPerp => 'ett perpetuellt kontrakt på ett valutapar';

  @override
  String get hlAboutKindPreIpoPerp =>
      'ett perpetuellt kontrakt på ett privat bolag före börsnotering';

  @override
  String get hlAboutKindRatesPerp => 'ett räntekopplat perpetuellt kontrakt';

  @override
  String get hlAboutKindPerp => 'ett perpetuellt kontrakt';

  @override
  String get hlAboutKindSpot => 'en spot-token';

  @override
  String get hlAboutKindStockSpot => 'en spot-token som följer en aktie';

  @override
  String get hlAboutKindCommoditySpot => 'en spot-token som följer en råvara';

  @override
  String get hlAboutKindIndexSpot => 'en spot-token som följer ett index';

  @override
  String get receiptAskWhatHappened => 'Vad hände här?';

  @override
  String receiptCardOnSide(String side) {
    return 'Jag kör på $side';
  }

  @override
  String get receiptCardEntryChance => 'Chans när jag gick in';

  @override
  String get receiptCardCashedOut => 'Inkasserat';

  @override
  String receiptCardSoldFor(String amount) {
    return 'Sålt för $amount';
  }

  @override
  String get receiptCardNotThisTime => 'Inte den här gången';

  @override
  String get receiptCardPaidOut => 'Utbetalt';

  @override
  String get receiptCardMoved => 'Flyttat';

  @override
  String get receiptEdgeNoBank =>
      'Ingen bank kom till skada vid den här betalningen.';

  @override
  String get receiptEdgeSentNext => 'Skickat. Nästa.';

  @override
  String get receiptEdgeLanded => 'Landat. Inga formulär ifyllda.';

  @override
  String get receiptEdgeIncoming => 'På väg. Tålamod är en funktion.';

  @override
  String get receiptEdgeMoved => 'Samma pengar. Bättre plats.';

  @override
  String get receiptEdgeStacked => 'Staplade lite till.';

  @override
  String get receiptEdgeTookSome => 'Tog lite från bordet.';

  @override
  String get receiptEdgeLockedIn => 'Låst. Nu väntar vi.';

  @override
  String get receiptEdgeOnRecord => 'Min förutsägelse. Officiellt.';

  @override
  String get receiptEdgeTookWin => 'Tog vinsten och gick.';

  @override
  String get receiptEdgeCutIt => 'Kapade. Vidare.';

  @override
  String get receiptEdgeInAndOut => 'In och ut.';

  @override
  String get receiptEdgeWrongToday => 'Fel i dag. Tillbaka i morgon.';

  @override
  String get receiptEdgeLesson => 'Läxan betald i sin helhet.';

  @override
  String get receiptEdgeCollected => 'Förutsåg det. Kammade hem det.';

  @override
  String get receiptEdgeOpened => 'Inne. Nu är det upp till marknaden.';

  @override
  String get receiptResult => 'Resultat';

  @override
  String get categoryFilterPrompt => 'Filter';

  @override
  String activityPaidFrom(String source) {
    return 'Betalt från $source';
  }

  @override
  String activityPaidFromBoth(String first, String second) {
    return 'Betalt från $first och $second';
  }

  @override
  String predictNextWindow(String time) {
    return 'Nästa · $time';
  }

  @override
  String predictRoundWindow(String asset, String start, String end) {
    return '$asset upp eller ner · $start–$end';
  }

  @override
  String predictUpOrDownCompact(String asset, int minutes) {
    return '$asset upp eller ner · $minutes min';
  }

  @override
  String get sendFrequent => 'Frekventa';

  @override
  String get sendAllContacts => 'Alla kontakter';

  @override
  String get shareCardReadyTitle => 'Ditt kort är klart';

  @override
  String shareCardToday(String change) {
    return '$change i dag';
  }

  @override
  String shareCardForNamed(String name) {
    return 'Till $name';
  }

  @override
  String get shareCardForYou => 'Till dig';

  @override
  String shareCardPickForNamed(String name) {
    return '$name, ett tips till dig';
  }

  @override
  String get shareCardPickForYou => 'Ett tips till dig';

  @override
  String get shareCardInvestmentForYou => 'En investering till dig';

  @override
  String shareCardInvestmentForNamed(String name) {
    return '$name, en investering till dig';
  }

  @override
  String shareCardPositionInvest(String side, String asset) {
    return '$side $asset';
  }

  @override
  String shareCardOutcomeToWin(String outcome) {
    return '$outcome vinner';
  }

  @override
  String shareCardInBitcoin(String amount) {
    return 'i bitcoin · $amount';
  }

  @override
  String get shareCardClaimOnKute => 'Hämta ut det på Kute';

  @override
  String get shareEdgeStockEarly => 'Vissa av oss köper före rubrikerna.';

  @override
  String shareEdgeStockWelcome(String change) {
    return 'Upp $change. Varsågod.';
  }

  @override
  String shareEdgeStockToldYou(String name) {
    return '$name. Vad var det jag sa.';
  }

  @override
  String get shareEdgeStockDiscount => 'Rea, inte katastrof.';

  @override
  String get shareEdgeStockPanic => 'Köper medan du får panik.';

  @override
  String shareEdgePredictionEarly(String chance) {
    return '$chance säger att jag är tidig, inte fel ute.';
  }

  @override
  String shareEdgePredictionCrowd(String chance) {
    return '$chance av folket har fel.';
  }

  @override
  String get shareEdgePredictionDare => 'Ta andra sidan. Våga.';

  @override
  String get shareEdgePredictionPolitics =>
      'Opinionsmätningar är åsikter. Det här är pengar.';

  @override
  String shareEdgePredictionSports(String outcome) {
    return '$outcome eller inget.';
  }

  @override
  String get shareEdgeMoneyWisely => 'Spendera klokt. Eller inte.';

  @override
  String get shareEdgeMoneyFlex => 'Se det här som en flex.';

  @override
  String get shareEdgeMoneyBitcoin => 'Gratis bitcoin. Sällsynt syn.';

  @override
  String get shareEdgeBragPattern => 'Inte tur. Mönsterigenkänning.';

  @override
  String shareEdgeBragScrolling(String amount) {
    return '$amount medan du scrollade.';
  }

  @override
  String get shareEdgeBragStillTrading => 'Rejält back, tradear ändå.';

  @override
  String shareEdgeBragCharacter(String amount) {
    return 'Karaktärsbyggande, $amount i taget.';
  }

  @override
  String get shareEdgePatience => 'Tålamod är också en position.';

  @override
  String shareCardChanceOf(String outcome) {
    return 'Chans för $outcome';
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
    return '$name: $price, upp $change i dag';
  }

  @override
  String shareCardHeadlineDown(String name, String price, String change) {
    return '$name: $price, ned $change i dag';
  }

  @override
  String shareCardHeadlineIs(String name, String price) {
    return '$name: $price';
  }

  @override
  String shareCardHeadlinePreIpo(String name, String price) {
    return '$name: implicit pris $price';
  }

  @override
  String shareCardHeadlineBarrel(String name, String price) {
    return '$name: $price per fat';
  }

  @override
  String shareCardHeadlineOunce(String name, String price) {
    return '$name: $price per uns';
  }

  @override
  String shareCardHeadlineAt(String name, String price) {
    return '$name: $price';
  }

  @override
  String shareCardHeadlinePoliticsNamed(String outcome, String chance) {
    return 'Marknaden ger $outcome $chance chans';
  }

  @override
  String shareCardHeadlinePoliticsBinary(String chance) {
    return 'Marknaden ger det $chance chans';
  }

  @override
  String shareCardHeadlineSportsVs(
      String outcome, String chance, String opponent) {
    return 'Favorit: $outcome ($chance) mot $opponent';
  }

  @override
  String shareCardHeadlineSportsFav(String outcome, String chance) {
    return 'Favorit: $outcome ($chance)';
  }

  @override
  String shareCardHeadlineSportsToWin(String outcome, String chance) {
    return '$outcome: $chance chans att vinna';
  }

  @override
  String shareCardHeadlineCryptoBinary(String chance) {
    return '$chance chans att det händer';
  }

  @override
  String shareCardHeadlineCryptoNamed(String chance, String outcome) {
    return '$chance chans på $outcome';
  }

  @override
  String shareCardHeadlineEconomyBinary(String chance) {
    return '$chance sannolikhet att det sker';
  }

  @override
  String shareCardHeadlineEconomyNamed(String chance, String outcome) {
    return '$chance chans för $outcome';
  }

  @override
  String shareCardHeadlineSayYes(String chance) {
    return '$chance säger ja';
  }

  @override
  String shareCardHeadlineSayNo(String chance) {
    return '$chance säger nej';
  }

  @override
  String shareCardHeadlineFallback(String outcome, String chance) {
    return '$outcome: $chance chans';
  }

  @override
  String claimCardFromFriendNamed(String name) {
    return '$name, en vän ger dig';
  }

  @override
  String get claimCardFromFriend => 'En vän ger dig';

  @override
  String claimCardPickNamed(String name) {
    return '$name, ett tips från en vän';
  }

  @override
  String get claimCardPick => 'Ett tips från en vän';

  @override
  String get claimCardTapClaim => 'Det är ditt. Tryck på Hämta.';

  @override
  String get bragWonCaps => 'Vad var det jag sa';

  @override
  String bragWonFrom(String entry) {
    return 'Vann från $entry';
  }

  @override
  String bragWonPaidPayout(String paid, String payout) {
    return 'Betalade $paid · Fick $payout';
  }

  @override
  String get bragWonAction => 'Visa upp den här vinsten';

  @override
  String get bragEdgeWonReceipts => 'Avgjort. Kvitto bifogat.';

  @override
  String bragEdgeWonAgedWell(String entry) {
    return 'In på $entry. Åldrades väl.';
  }

  @override
  String bragEdgeWonRight(String amount) {
    return '$amount för att jag hade rätt.';
  }

  @override
  String get challengeToggle => 'Utmana';

  @override
  String get challengeToggleSub => 'Utmana dem att ta andra sidan';

  @override
  String get challengeCaps => 'Jag utmanar dig';

  @override
  String challengeCapsNamed(String name) {
    return '$name, jag utmanar dig';
  }

  @override
  String get challengeCapsRecipient => 'En vän utmanar dig';

  @override
  String challengeCapsRecipientNamed(String name) {
    return '$name, en utmaning';
  }

  @override
  String get challengeMySide => 'Min sida';

  @override
  String get challengeFriendSide => 'Vännens sida';

  @override
  String get challengeYourSide => 'Din sida?';

  @override
  String challengeStake(String amount) {
    return '$amount att spela för, jag bjuder';
  }

  @override
  String challengeEdgeWrong(String side) {
    return 'Jag är på $side. Tror du att jag har fel? Ta andra sidan.';
  }

  @override
  String challengeEdgeFight(String side) {
    return 'Jag säger $side. Vågar du?';
  }

  @override
  String challengeEdgeProve(String side) {
    return '$side. Bevisa att jag har fel.';
  }

  @override
  String challengeEdgeMove(String side) {
    return 'Jag valde $side. Ditt drag.';
  }

  @override
  String get shareEdgeMoneyNoStrings => 'Inga villkor. Jag har kollat.';

  @override
  String get shareEdgeMoneyMakeItText => 'Pengar, fast som ett sms.';

  @override
  String get shareEdgeMoneyLowBar => 'Snabbare än banken. Låg ribba.';

  @override
  String get shareEdgeMoneyNoForms => 'Inga blanketter. Inget småprat.';

  @override
  String get shareEdgeMoneyActNatural => 'Överraskning. Låtsas som ingenting.';

  @override
  String get shareEdgeMoneyInAdvance => 'Varsågod, i förskott.';

  @override
  String shareEdgeMoneyNoQuestions(String amount) {
    return '$amount, inga frågor ställda.';
  }

  @override
  String get shareEdgeMoneyNotALoan => 'En gåva. Inget lån. Förmodligen.';

  @override
  String get shareEdgeMoneyAllAtOnce => 'Gör inte av med allt på en gång.';

  @override
  String get shareEdgeMoneyGetUsed => 'Vänj dig inte vid det här.';

  @override
  String get shareEdgeMoneyLittleEgo => 'Skickat med kärlek. Och lite ego.';

  @override
  String get shareEdgeMoneyNoBank => 'Ingen bank tillfrågades.';

  @override
  String get shareEdgeMoneyHandlePatience => 'Bitcoin. Hanteras med tålamod.';

  @override
  String get shareEdgeMoneyStackResponsibly => 'Stapla ansvarsfullt.';

  @override
  String get shareEdgeMoneyNoLecture => 'Bitcoin. Ingen predikan ingår.';

  @override
  String get shareEdgeMoneyTinySats => 'Små sats. Stort ansvar.';

  @override
  String get shareEdgeMoneySameDollars => 'Digitala dollar. Samma dollar.';

  @override
  String get shareEdgeMoneyNoEnvelope => 'Kontanter, minus kuvertet.';

  @override
  String get shareEdgeMoneyNoExchange => 'Dollar. Utan flygplatskurs.';

  @override
  String get shareEdgePickScreenshot => 'Min bedömning. Skärmdumpa det.';

  @override
  String get shareEdgePickSaidFirst => 'Arkiverat under: sa det först.';

  @override
  String shareEdgePickFinalAnswer(String side) {
    return '$side. Slutgiltigt svar.';
  }

  @override
  String get shareEdgePickStrongOpinion => 'Inget råd. Bara en stark åsikt.';

  @override
  String get shareEdgePickDidReading => 'Jag gjorde läxan. Nästan.';

  @override
  String get shareEdgePickToldYouSo => 'Sparas till vad-var-det-jag-sa.';

  @override
  String get shareEdgePickConviction => 'Övertygelse klär mig.';

  @override
  String get shareEdgePickNotFree => 'Åsikter är gratis. Inte den här.';

  @override
  String shareEdgePickAmountSays(String amount, String side) {
    return '$amount säger $side.';
  }

  @override
  String get shareEdgePickLowDrama => 'Lite drama. Stark övertygelse.';

  @override
  String get shareEdgePickInsufferable => 'Går den hem blir jag outhärdlig.';

  @override
  String get shareEdgePickRevolutionary => 'Valde favoriten. Banbrytande.';

  @override
  String shareEdgePickSmartCrowd(String chance) {
    return '$chance håller med. Klokt gäng.';
  }

  @override
  String get shareEdgePickSafePick => 'Säkert val. Fortfarande ett val.';

  @override
  String get shareEdgePickWithOdds => 'Följde oddsen. Chockerande.';

  @override
  String get shareEdgePickOnPurpose => 'Underdog. Med flit.';

  @override
  String shareEdgePickOnlySee(String chance) {
    return 'Bara $chance ser det. Gärna för mig.';
  }

  @override
  String get shareEdgePickLongShot => 'Långskott. Kort förklaring.';

  @override
  String get shareEdgePickContrarian => 'Mot strömmen, inte förvirrad.';

  @override
  String get shareEdgeTopicDebates => 'Debatter är brus. Inte odds.';

  @override
  String get shareEdgeTopicCoach => 'Alla är förbundskaptener i dag.';

  @override
  String get shareEdgeTopicVolatility => 'Volatilitet ingår. Helt gratis.';

  @override
  String get shareEdgeTopicMinutes => 'Läs protokollen. Vartenda ett.';

  @override
  String get shareEdgeMarketPickOrWatch => 'Välj sida. Eller titta bara på.';

  @override
  String get shareEdgeMarketHasOdds => 'Åsikter är gratis. Den här har odds.';

  @override
  String get shareEdgeMarketUntilResolves =>
      'Alla är experter tills det avgörs.';

  @override
  String get shareEdgeMarketGroupChat => 'Gruppchatt, möt oddsen.';

  @override
  String get shareEdgeMarketHotTakes => 'Hot takes välkomna. Odds bifogade.';

  @override
  String get shareEdgeMarketJustMarket => 'Inget råd. Bara marknaden.';

  @override
  String get shareEdgeMarketOddsMove => 'Oddsen rör sig. Frågan står kvar.';

  @override
  String get shareEdgeMarketYourCall => 'Ditt val. Ingen press.';

  @override
  String get shareEdgeMarketDiscuss => 'Diskutera. Lugnt.';

  @override
  String get shareEdgeMarketWhereLand => 'Var landar du?';

  @override
  String shareEdgeMarketSayDiscuss(String chance, String side) {
    return '$chance säger $side. Diskutera.';
  }

  @override
  String get shareEdgeMarketHarder => 'Ja eller nej. Svårare än det låter.';

  @override
  String get shareEdgeMarketTwoAnswers => 'En fråga. Två svar.';

  @override
  String shareEdgeMarketNotGuarantee(String chance) {
    return '$chance är ingen garanti.';
  }

  @override
  String get shareEdgeMarketFeelings => 'Enkel fråga. Blandade känslor.';

  @override
  String get shareEdgeMarketLikely => 'Troligt är inte säkert.';

  @override
  String shareEdgeMarketLeads(String leader) {
    return '$leader leder. Inget är avgjort.';
  }

  @override
  String shareEdgeMarketCoronation(String chance) {
    return '$chance är ingen kröning.';
  }

  @override
  String shareEdgeMarketHistoryWait(String leader) {
    return 'Grafen: $leader. Historien: vänta.';
  }

  @override
  String get shareEdgeMarketAskTomorrow => 'Ledare i dag. Fråga igen i morgon.';

  @override
  String get shareEdgeMarketCrowdedField => 'Trångt fält. Ett svar.';

  @override
  String shareEdgeMarketStayTuned(String leader, String chance) {
    return '$leader på $chance. Fortsättning följer.';
  }

  @override
  String get shareEdgeMarketLeadingNotWinning => 'Att leda är inte att vinna.';

  @override
  String get shareEdgeMarketNotSureThing => 'Favorit, inte en självklarhet.';

  @override
  String get shareEdgeMarketUpsets => 'Skrällar händer. Favoriter också.';

  @override
  String get shareEdgeMarketGameDecides => 'Matchen avgör. Inte kommentarerna.';

  @override
  String get shareEdgeMarketOddsDontPlay => 'Odds står inte på planen.';

  @override
  String get shareEdgeMarketScoreboard => 'Snacka nu. Resultattavlan sen.';

  @override
  String challengeEdgeComeAtMe(String side) {
    return '$side. Kom an bara.';
  }

  @override
  String challengeEdgeOnNotice(String side) {
    return 'Jag är på $side. Du är varnad.';
  }

  @override
  String challengeEdgeTalkCheap(String side) {
    return '$side. Prat är gratis. Välj sida.';
  }

  @override
  String challengeEdgeScared(String side) {
    return '$side. Rädd? Förståeligt.';
  }

  @override
  String challengeEdgeKnowBetter(String side) {
    return '$side. Om du inte vet bättre.';
  }

  @override
  String challengeEdgeTurnWrong(String side) {
    return '$side här. Din tur att ha fel.';
  }

  @override
  String challengeEdgeNotSorry(String side) {
    return '$side, och jag ber inte om ursäkt.';
  }

  @override
  String challengeEdgeAllYours(String side) {
    return 'Jag tog $side. Andra sidan är din.';
  }

  @override
  String challengeEdgeConvince(String side) {
    return '$side. Övertyga mig om motsatsen.';
  }

  @override
  String challengeEdgeSeeYou(String side) {
    return '$side. Vi ses vid avgörandet.';
  }

  @override
  String challengeEdgeReceipts(String side) {
    return 'Jag är på $side. Kom med bevis.';
  }

  @override
  String get shareEdgeStockJustChart => 'Inget råd. Bara en graf.';

  @override
  String get shareEdgeStockFeelings => 'Grafer bryr sig inte om känslor.';

  @override
  String shareEdgeStockHeardOfIt(String name) {
    return '$name. Du har nog hört talas om den.';
  }

  @override
  String get shareEdgeStockActNormal => 'Grön dag. Bete dig normalt.';

  @override
  String shareEdgeStockJustChange(String change) {
    return 'Lugn. Det är bara $change.';
  }

  @override
  String get shareEdgeStockIKnew => 'Säger inte att jag visste. Men ja.';

  @override
  String get shareEdgeStockTomorrow => 'Upp i dag. I morgon? Inte mitt bord.';

  @override
  String shareEdgeStockGreenLooks(String name) {
    return 'Grönt klär $name.';
  }

  @override
  String get shareEdgeStockEgoSteady => 'Grafen upp. Egot stabilt.';

  @override
  String get shareEdgeStockDontClap => 'Klappa inte. Titta bara.';

  @override
  String get shareEdgeStockDoubleDigits => 'Tvåsiffrigt. Det tillåter jag.';

  @override
  String shareEdgeStockCheckShorts(String change) {
    return 'Upp $change. Kolla till blankarna.';
  }

  @override
  String get shareEdgeStockCalmAsEver => 'Röd dag. Lugn som alltid.';

  @override
  String shareEdgeStockZoomOut(String change) {
    return 'Ner $change. Zooma ut.';
  }

  @override
  String get shareEdgeStockPanicOptional =>
      'Dippar händer. Panik är frivillig.';

  @override
  String shareEdgeStockCharacterArc(String change) {
    return 'Ner $change. Karaktärsutveckling.';
  }

  @override
  String get shareEdgeStockPlotTwist => 'En dipp, ingen plot twist.';

  @override
  String get shareEdgeStockStillHere => 'Ner i dag. Fortfarande kvar.';

  @override
  String get shareEdgeStockAsIntended => 'Volatilitet: fungerar som tänkt.';

  @override
  String get shareEdgeStockBadDay => 'Alla grafer har en dålig dag.';

  @override
  String shareEdgeStockDeepBreaths(String change) {
    return 'Ner $change. Andas djupt.';
  }

  @override
  String get shareEdgeStockRiveting => 'Inget hände. Fängslande.';

  @override
  String get shareEdgeStockBoringUnderrated =>
      'Platt dag. Tråkigt är underskattat.';

  @override
  String get shareEdgeStockSideways => 'Sidledes är också en riktning.';

  @override
  String get shareEdgeStockSuspicious => 'Inget drama i dag. Suspekt.';

  @override
  String get shareEdgeStockNap => 'Grafen tog en tupplur.';

  @override
  String get shareEdgeStockPaintDry => 'Ser färg torka. Professionellt.';

  @override
  String get shareEdgeStockUnchanged => 'Oförändrad. Oberörd.';

  @override
  String get shareEdgeStockShortUnbothered => 'Short och oberörd.';

  @override
  String get shareEdgeStockNotEverythingUp => 'Allt går inte upp.';

  @override
  String get shareEdgeStockGravity => 'Tyngdkraft är också en strategi.';

  @override
  String get shareEdgeStockShortHype => 'Shortar hajpen. Artigt.';

  @override
  String get shareEdgeStockShortContrarian => 'Mot strömmen, med en graf.';

  @override
  String get shareEdgeStockFlipSide => 'Någon måste ta andra sidan.';

  @override
  String shareEdgeStockAsPlanned(String change) {
    return 'Ner $change. Som planerat.';
  }

  @override
  String get shareEdgeStockICanWait => 'Upp i dag. Jag kan vänta.';

  @override
  String get shareEdgeBragQuietlyGreen => 'Diskret på plus.';

  @override
  String get shareEdgeBragGreenSuits => 'Grönt klär mig.';

  @override
  String get shareEdgeBragCopyMe => 'Förklara? Då härmar du mig.';

  @override
  String get shareEdgeBragHumbleWorking => 'Ödmjuk? Jobbar på det.';

  @override
  String get shareEdgeBragNotVibes => 'Resultat, inte vibbar.';

  @override
  String get shareEdgeBragMildlyPleased => 'Inte förvånad. Måttligt nöjd.';

  @override
  String get shareEdgeBragNotAPromise => 'Tidigare resultat. Inget löfte.';

  @override
  String get shareEdgeBragBeforeItChanges => 'Skärmdump innan det ändras.';

  @override
  String get shareEdgeBragMainCharacter => 'Huvudrollsenergi.';

  @override
  String shareEdgeBragUnbearable(String amount) {
    return '$amount. Nu blir jag outhärdlig.';
  }

  @override
  String get shareEdgeBragBeingCalm => 'Så här ser jag lugn ut.';

  @override
  String get shareEdgeBragAllegedly => 'Stort tal. Litet ego. Sägs det.';

  @override
  String get shareEdgeBragStillAWin => 'Liten vinst. Men en vinst.';

  @override
  String shareEdgeBragRome(String amount) {
    return '$amount. Rom byggdes inte på en dag.';
  }

  @override
  String get shareEdgeBragModest => 'Blygsamt. Precis som jag.';

  @override
  String get shareEdgeBragHumbled => 'Tillfälligt ödmjukad.';

  @override
  String get shareEdgeBragRedPhase => 'Rött är en fas.';

  @override
  String shareEdgeBragLessons(String amount) {
    return 'Back $amount. Lärdomar ingår.';
  }

  @override
  String get shareEdgeBragNotOut => 'Nere, inte ute.';

  @override
  String get shareEdgeBragGrowth => 'Delar mina förluster. Utveckling.';

  @override
  String get shareEdgeBragHumbleEra => 'Det här är min ödmjuka era.';

  @override
  String get shareEdgeBragOnTheChin => 'Tog smällen. Med värdighet.';

  @override
  String get shareEdgeBragNotMyBest => 'Inte min bästa. Inte min sista.';

  @override
  String get shareEdgeBragDignified => 'Rött, men med värdighet.';

  @override
  String get shareEdgeBragTuition => 'Förluster är lärpengar.';

  @override
  String get shareEdgeBragNetCalm => 'Netto noll. Netto lugn.';

  @override
  String get shareEdgeBragBalanced => 'Platt. Perfekt balanserat.';

  @override
  String get shareEdgeBragDidntPanic => 'Inget plus. Inget minus. Ingen panik.';

  @override
  String get shareEdgeBragUndefeated => 'Plus minus noll är obesegrad.';

  @override
  String get shareEdgeBragWithStyle => 'I sidled, med stil.';

  @override
  String get shareEdgeBragSharedAnyway => 'Inget att se. Delar ändå.';

  @override
  String get shareEdgeBragSteadyHands => 'Platt linje. Stadiga händer.';

  @override
  String get shareEdgeBragBlinked => 'Marknaden blinkade. Inte jag.';

  @override
  String get shareEdgeBragEvenTemper => 'Jämnt. Precis som mitt humör.';

  @override
  String get shareEdgeBragNoDrama => 'Noll drama. Noll förändring.';

  @override
  String get bragEdgeWonToldPolitely => 'Sa ju det. Artigt.';

  @override
  String get bragEdgeWonNormal => 'Jag hade rätt. Jag tar det med ro.';

  @override
  String get bragEdgeWonMyFavour => 'Avgjort till min fördel.';

  @override
  String get bragEdgeWonPaysSometimes => 'Att ha rätt lönar sig. Ibland.';

  @override
  String get bragEdgeWonAgreed => 'Marknaden höll med. Till slut.';

  @override
  String get bragEdgeWonMySide => 'Min sida levererade.';

  @override
  String get bragEdgeWonThenPayout => 'Tålamod, sen utbetalning.';

  @override
  String get bragEdgeWonNoNotes => 'Inget att tillägga.';

  @override
  String get bragEdgeWonFutureSelf => 'Skärmdump till mitt framtida jag.';

  @override
  String get bragEdgeWonEarlyThenRight => 'Tidigt ute. Sen hade jag rätt.';

  @override
  String get bragEdgeWonCollecting => 'Kammar hem. I tysthet.';

  @override
  String get bragEdgeWonNotSurprised => 'Förvånad? Jag kunde låtsas.';

  @override
  String get receiptEdgeSentNoHold => 'Skickat. Ingen väntmusik.';

  @override
  String get receiptEdgeSentBeforeBank => 'Klart innan banken öppnade.';

  @override
  String get receiptEdgeSentDrama => 'Pengar flyttade. Drama uteblev.';

  @override
  String get receiptEdgeSentBusinessDays => 'Sekunder, inte bankdagar.';

  @override
  String get receiptEdgeSentThankLater => 'Skickat. Tacka mig sen.';

  @override
  String get receiptEdgeSentEfficient => 'Generös och effektiv.';

  @override
  String get receiptEdgeSentOneTap => 'Ett tryck. Inga formulär.';

  @override
  String get receiptEdgeSentPaidUp => 'Betalt. Vidare.';

  @override
  String get receiptEdgeSentAdult => 'Uppgjort. Som en vuxen.';

  @override
  String receiptEdgeSentGone(String amount) {
    return '$amount, borta på sekunder.';
  }

  @override
  String get receiptEdgeSentSaga => 'Att skicka pengar är ingen följetong.';

  @override
  String get receiptEdgeReceivedCasual => 'Fick betalt. Låtsas som ingenting.';

  @override
  String get receiptEdgeReceivedNoted => 'Mottaget. Noterat. Uppskattat.';

  @override
  String receiptEdgeReceivedRicher(String amount) {
    return '$amount rikare. Oberörd.';
  }

  @override
  String get receiptEdgeReceivedThankYou => 'Landade före tack-sms:et.';

  @override
  String get receiptEdgeReceivedMoodUp => 'Pengar in. Humöret upp.';

  @override
  String get receiptEdgeReceivedGrace => 'Mottaget med stil.';

  @override
  String get receiptEdgeReceivedAskTwice => 'Behövde inte ens tjata.';

  @override
  String get receiptEdgeReceivedUnscheduled => 'Lönedag, oplanerad.';

  @override
  String get receiptEdgeReceivedNoMiddle => 'Framme. Ingen bank emellan.';

  @override
  String get receiptEdgeReceivedCompliments =>
      'Tar emot komplimanger. Och pengar.';

  @override
  String get receiptEdgeIncomingAlmost => 'Nästan framme. Sluta stirra.';

  @override
  String get receiptEdgeIncomingLoading => 'Laddar. Behåll lugnet.';

  @override
  String get receiptEdgeIncomingRefreshing =>
      'På väg. Att uppdatera hjälper inte.';

  @override
  String get receiptEdgeIncomingNotChecking =>
      'Den är på väg. Jag kollar inte.';

  @override
  String get receiptEdgeIncomingPending => 'Väntar. Som de flesta bra saker.';

  @override
  String get receiptEdgeIncomingPatienceMode => 'På väg in. Tålamodsläge på.';

  @override
  String get receiptEdgeIncomingSnacks => 'På väg. Snacks ingår inte.';

  @override
  String get receiptEdgeIncomingMinute => 'Bra saker tar en stund.';

  @override
  String get receiptEdgeIncomingMotion => 'Pengar i rörelse.';

  @override
  String get receiptEdgeIncomingWatched => 'Tittar du, landar den aldrig.';

  @override
  String get receiptEdgeMovedFurniture => 'Möblerar om.';

  @override
  String get receiptEdgeMovedDidntLose => 'Flyttat. Inte tappat.';

  @override
  String get receiptEdgeMovedPockets => 'Vänster ficka, höger ficka.';

  @override
  String get receiptEdgeMovedRelocated => 'Pengar, omplacerade.';

  @override
  String get receiptEdgeMovedNewRoom => 'Samma ägare. Nytt rum.';

  @override
  String get receiptEdgeMovedHousekeeping => 'Storstädning, fast för pengar.';

  @override
  String get receiptEdgeMovedShuffle => 'En strategisk rockad.';

  @override
  String get receiptEdgeMovedGrownUp => 'Flyttar pengar som en vuxen.';

  @override
  String get receiptEdgeMovedOrganised => 'Ordning och reda. En stund.';

  @override
  String get receiptEdgeMovedTidying => 'Städar bara lite.';

  @override
  String get receiptEdgeMovedAllocating => 'Allokerar. Mycket lugnt.';

  @override
  String get receiptEdgeBoughtOverthink => 'Övertänkte det inte.';

  @override
  String get receiptEdgeBoughtPile => 'La på högen.';

  @override
  String get receiptEdgeBoughtAccumulation => 'Tyst ackumulering.';

  @override
  String get receiptEdgeBoughtToldNoOne => 'Berättade för ingen. Förrän nu.';

  @override
  String get receiptEdgeBoughtNotTiming => 'Köper, tajmar inte.';

  @override
  String receiptEdgeBoughtConviction(String amount) {
    return '$amount ren övertygelse.';
  }

  @override
  String get receiptEdgeBoughtPatience => 'Steg ett: köp. Steg två: tålamod.';

  @override
  String get receiptEdgeBoughtNoise => 'Köper. Ignorerar bruset.';

  @override
  String get receiptEdgeBoughtBackToDay => 'Köpt. Tillbaka till min dag.';

  @override
  String get receiptEdgeBoughtShoes => 'Vissa köper skor.';

  @override
  String get receiptEdgeSoldKeptCool => 'Sålde lite. Höll huvudet kallt.';

  @override
  String get receiptEdgeSoldNoRegrets => 'Växlat. Ingen ånger. Än.';

  @override
  String get receiptEdgeSoldDidntCheck => 'Sålt. Kollar inte kursen igen.';

  @override
  String get receiptEdgeSoldLiquidity => 'Likviditet: säkrad.';

  @override
  String get receiptEdgeSoldLeftDrama => 'Tog pengarna. Lämnade dramat.';

  @override
  String get receiptEdgeSoldSleeping => 'Sålt. Sover gott.';

  @override
  String get receiptEdgeSoldCashPosition => 'Kontanter är också en position.';

  @override
  String get receiptEdgeSoldDeliberately => 'Över i kontanter. Med flit.';

  @override
  String get receiptEdgeSoldPressed => 'Säljknappen: intryckt. Lugnt.';

  @override
  String get receiptEdgeSoldLittleCash => 'Lite kontanter har aldrig skadat.';

  @override
  String get receiptEdgePredictedCommitted => 'Fullt engagerad. Nästan.';

  @override
  String get receiptEdgePredictedHardPart => 'Det svåra är att vänta.';

  @override
  String get receiptEdgePredictedSkin => 'En åsikt. Pengarna där munnen är.';

  @override
  String get receiptEdgePredictedNails => 'Lagd. Naglarna intakta.';

  @override
  String get receiptEdgePredictedTookSide => 'Valde sida. Höll huvudet kallt.';

  @override
  String get receiptEdgePredictedJustMySide => 'Inget råd. Bara min sida.';

  @override
  String get receiptEdgePredictedResolution => 'Vi ses vid avgörandet.';

  @override
  String receiptEdgePredictedThatsThePost(String amount, String side) {
    return '$amount på $side. Det var inlägget.';
  }

  @override
  String get receiptEdgeUpInUpOut => 'In. Upp. Ut.';

  @override
  String get receiptEdgeUpEgo => 'Vinsten hemtagen. Egot lämnat kvar.';

  @override
  String get receiptEdgeUpWhileGreen => 'Gick medan det var grönt.';

  @override
  String get receiptEdgeUpWhenToLeave => 'Att gå i tid är en konst.';

  @override
  String receiptEdgeUpDoneHere(String amount) {
    return '$amount. Tack och hej.';
  }

  @override
  String get receiptEdgeUpBooked => 'Bokfört.';

  @override
  String get receiptEdgeUpNoEncore => 'Grön exit. Inget extranummer.';

  @override
  String get receiptEdgeUpGreed => 'Girighet är ingen strategi.';

  @override
  String get receiptEdgeUpDiscipline => 'Gick på plus. Sällsynt disciplin.';

  @override
  String get receiptEdgeUpWinIsWin => 'Vinst är vinst.';

  @override
  String get receiptEdgeDownDignity => 'Tog förlusten. Behöll värdigheten.';

  @override
  String get receiptEdgeDownExits => 'Att kliva av är också en konst.';

  @override
  String get receiptEdgeDownQuick => 'Fel, men snabbt ute.';

  @override
  String get receiptEdgeDownLessonKept => 'Ute tidigt. Läxan behållen.';

  @override
  String get receiptEdgeDownStubborn => 'Hellre ute än envis.';

  @override
  String get receiptEdgeDownTookL => 'Tog förlusten. Sparade kvittot.';

  @override
  String get receiptEdgeDownNotMyDay => 'Stängt. Inte min dag.';

  @override
  String get receiptEdgeDownZeroTears => 'Röd exit. Noll tårar.';

  @override
  String get receiptEdgeDownHalfSkill => 'Att erkänna är halva konsten.';

  @override
  String receiptEdgeDownTuition(String amount) {
    return '$amount. Lärpengar betalda.';
  }

  @override
  String get receiptEdgeFlatRoundTrip => 'Tur och retur. Inga souvenirer.';

  @override
  String get receiptEdgeFlatWiser => 'Tillbaka på ruta ett. Klokare.';

  @override
  String get receiptEdgeFlatZeroStress => 'Nollsumma. Noll stress.';

  @override
  String get receiptEdgeFlatNoHarm => 'Ingen skada skedd.';

  @override
  String get receiptEdgeFlatShrugged => 'Marknaden ryckte på axlarna. Jag med.';

  @override
  String get receiptEdgeFlatStory => 'Nettoresultat: en historia.';

  @override
  String get receiptEdgeLostNextQuestion => 'Nästa fråga.';

  @override
  String get receiptEdgeLostRudely => 'Marknaden höll inte med. Oartigt.';

  @override
  String get receiptEdgeLostHumour => 'Förlorade en. Behöll humorn.';

  @override
  String get receiptEdgeLostCompany => 'Fel, men i gott sällskap.';

  @override
  String get receiptEdgeLostOnMe => 'Den tar jag på mig.';

  @override
  String get receiptEdgeLostConfidence => 'Lättare plånbok. Samma självkänsla.';

  @override
  String get receiptEdgeLostWrongly => 'Förutsåg det. Fel.';

  @override
  String get receiptEdgeLostGraceful => 'Att förlora med stil är en flex.';

  @override
  String get receiptEdgeLostOddsWereOdds => 'Odds är odds.';

  @override
  String get receiptEdgeLostAlreadyMoved => 'Går vidare. Redan vidare.';

  @override
  String get receiptEdgeLostUpLesson => 'Minus en prognos. Plus en läxa.';

  @override
  String get receiptEdgePaidResolved => 'Avgjort. Mottaget.';

  @override
  String get receiptEdgePaidNormal => 'Utbetalt. Beter mig normalt.';

  @override
  String receiptEdgePaidInFull(String amount) {
    return '$amount, betalt i sin helhet.';
  }

  @override
  String get receiptEdgePaidCourtesy => 'Lönedag. Sponsrad av att ha rätt.';

  @override
  String get receiptEdgeOpenedPulse => 'Position öppen. Puls normal.';

  @override
  String get receiptEdgeOpenedCalmly => 'Gick in lugnt. Går ut lugnt.';

  @override
  String receiptEdgeOpenedInAt(String price) {
    return 'In på $price. Noterat.';
  }

  @override
  String get receiptEdgeOpenedNotRefreshing =>
      'Inne. Uppdaterar inte varje minut.';

  @override
  String get receiptEdgeOpenedSized => 'Övertygelse, ansvarsfullt doserad.';

  @override
  String get receiptEdgeOpenedJustMine => 'Inget råd. Bara min trade.';

  @override
  String get receiptEdgeOpenedUnderstanding =>
      'Grafen och jag förstår varandra.';

  @override
  String get receiptEdgeOpenedMyProblem => 'Min entry. Mitt problem.';

  @override
  String get receiptEdgeOpenedEither => 'Redo åt båda hållen.';

  @override
  String shareMessageChallengeNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, mitt val: $outcome på $title. Ta andra sidan eller häng med. $amount bjuder jag på: $url';
  }

  @override
  String shareMessageChallengeUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Mitt val: $outcome på $title. Ta andra sidan eller häng med. $amount bjuder jag på: $url';
  }

  @override
  String get claimChallengeOtherSide => 'Ta andra sidan';

  @override
  String get claimChallengeSameSide => 'Samma sida som din vän';

  @override
  String claimChallengeFriendOn(String outcome) {
    return 'Din vän är på $outcome';
  }

  @override
  String get activityLatest => 'Senaste';

  @override
  String get activityEarlier => 'Tidigare';

  @override
  String polyRowLeads(String leader, String chance) {
    return '$leader leder · $chance';
  }

  @override
  String get predictAboveTarget => 'över målet';

  @override
  String get predictBelowTarget => 'under målet';

  @override
  String get sendAPrediction => 'Skicka en prognos';

  @override
  String get sendAnInvestment => 'Skicka en investering';

  @override
  String get sendAPredictionSub => 'De får prognosen du väljer';

  @override
  String get sendAnInvestmentSub => 'De får investeringen du väljer';

  @override
  String get sendPickOutcomeSub => 'Välj utfallet de får';

  @override
  String get sendPickAmountSub => 'Hur mycket får de?';

  @override
  String get sendToAFriendLabel => 'Till en vän';

  @override
  String get sendPickRowSub =>
      'Eller en investering. Sök en marknad, välj sida';

  @override
  String get chartSheetChartType => 'Diagramtyp';

  @override
  String get chartGroupTrend => 'Trend';

  @override
  String get chartGroupMomentum => 'Momentum';

  @override
  String get chartGroupVolatility => 'Volatilitet';

  @override
  String get chartGroupDisplay => 'Visning';

  @override
  String get chartLogScaleNote => 'Samma % rörelse, samma höjd';

  @override
  String get chartYourTrades => 'Dina affärer';

  @override
  String get chartYourTradesNote => 'Dina köp och sälj här';

  @override
  String get chartIndSmaNote => 'Långsiktig trend som vänder långsamt';

  @override
  String get chartIndStNote => 'En släpande stopp som vänder med trenden';

  @override
  String get chartIndSrsiNote =>
      'Snabba svängningar mellan överköpt och översålt';

  @override
  String get chartIndAtrNote => 'Hur långt en period brukar röra sig';

  @override
  String get chartIndIchimokuNote => 'Trend och nivåer i ett moln';

  @override
  String get chartIndPivotNote => 'Dagens nivåer utifrån gårdagen';

  @override
  String get chartIndAdxNote => 'Hur stark trenden är';

  @override
  String get chartIndObvNote => 'Om volymen stöder rörelsen';

  @override
  String get chartIndVp => 'Volymprofil';

  @override
  String get chartIndVpNote => 'Priser där det handlades mest';

  @override
  String chartPriceLimit(String name) {
    return '$name är av: fyra får plats på priset';
  }

  @override
  String chartIndSettingsTitle(String name) {
    return 'Inställningar för $name';
  }

  @override
  String get chartParamLength => 'Längd';

  @override
  String get chartParamFast => 'Snabb';

  @override
  String get chartParamSlow => 'Långsam';

  @override
  String get chartParamSignal => 'Signal';

  @override
  String get chartParamMultiplier => 'Multiplikator';

  @override
  String get chartParamRsiLength => 'RSI-längd';

  @override
  String get chartParamStochLength => 'Stokastisk längd';

  @override
  String get chartParamSmoothK => '%K-utjämning';

  @override
  String get chartParamSmoothD => '%D-utjämning';

  @override
  String get chartParamRows => 'Rader';

  @override
  String get chartParamSmoothing => 'Utjämning';

  @override
  String get chartParamConversion => 'Konverteringslinje';

  @override
  String get chartParamBase => 'Baslinje';

  @override
  String get chartParamSpanB => 'Span B';

  @override
  String get chartParamDisplacement => 'Förskjutning';

  @override
  String get polyPeriodMatch => 'Match';

  @override
  String get polyPeriodFullGame => 'Hela matchen';

  @override
  String polyPeriodGame(int number) {
    return 'Spel $number';
  }

  @override
  String polyPeriodMap(int number) {
    return 'Karta $number';
  }

  @override
  String polyPeriodSet(int number) {
    return 'Set $number';
  }

  @override
  String get polyPeriodFirstHalf => '1:a halvlek';

  @override
  String get polyPeriodSecondHalf => '2:a halvlek';

  @override
  String polyPeriodQuarter(int number) {
    return 'Q$number';
  }

  @override
  String polyPeriodPeriod(int number) {
    return 'Period $number';
  }

  @override
  String get polyPeriodFirstFive => 'Första 5 inningarna';

  @override
  String get polyPeriodFirstInning => '1:a inningen';

  @override
  String get polyLineSetHandicap => 'Sethandikapp';

  @override
  String get polyLineTotalGames => 'Antal game';

  @override
  String get polyLineTotalSets => 'Antal set';

  @override
  String get polyLineTotalKills => 'Antal kills';

  @override
  String get polyLineTotalRounds => 'Antal rundor';

  @override
  String get polyLineDuration => 'Längd';

  @override
  String get polyLineTeamTotals => 'Lagtotaler';

  @override
  String get polyLinePlayers => 'Spelare';

  @override
  String polyLinesNotTrading(int count) {
    return 'Handlas inte än · $count';
  }

  @override
  String polyLinesSettled(int count) {
    return 'Avgjorda · $count';
  }

  @override
  String get polySideOver => 'Över';

  @override
  String get polySideUnder => 'Under';

  @override
  String get sendPickCardSub => 'Välj marknad, sida och belopp';

  @override
  String get sendPredictionCta => 'Skicka prognos';

  @override
  String get sendInvestmentCta => 'Skicka investering';

  @override
  String get sendPickYourFriend => 'Din vän';

  @override
  String sendPickGets(String who, String amount, String market, String side) {
    return '$who får $amount på $market — $side';
  }

  @override
  String sendPickSideAtChance(String side, String chance) {
    return '$side på $chance';
  }

  @override
  String get sendPickHowItWorks => 'Hämta ut och lägg den med ett tryck';

  @override
  String get shareCardPredictionForYou => 'En prognos till dig';

  @override
  String shareCardPredictionForNamed(String name) {
    return '$name, en prognos till dig';
  }

  @override
  String get slipShareEnterAmount => 'Ange ett belopp att skicka';

  @override
  String slipShareMinimum(String amount) {
    return 'Ange minst $amount för att skicka';
  }

  @override
  String slipShareYesOnly(String outcome) {
    return 'Bara Ja på $outcome kan skickas. Byt till Ja för att skicka.';
  }

  @override
  String get sendPickMarketHow =>
      'Hitta en marknad, välj sida och belopp och tryck sedan på Sal för att skicka';

  @override
  String slipSendCta(String amount, String side) {
    return 'Skicka $amount · $side';
  }

  @override
  String slipSendYesOnly(String outcome) {
    return 'Bara Ja på $outcome kan skickas';
  }

  @override
  String get sendPickChipFriend => 'Skickas till en vän';

  @override
  String get sendPickSearchHint => 'Sök prognoser och investeringar';

  @override
  String get sendPickSheetTitle => 'Välj en present';

  @override
  String sendPickSheetTitleNamed(String name) {
    return 'Välj en present till $name';
  }

  @override
  String sendPickChipForNamed(String name) {
    return 'Till $name';
  }

  @override
  String sendPickTradeSide(String side) {
    return 'Skicka $side';
  }

  @override
  String get sendPickBarPickOutcome => 'Välj ett utfall';

  @override
  String sendPickBarBuyingFor(String name) {
    return 'Du köper den till $name';
  }

  @override
  String get sendPickBarBuyingForFriend => 'Du köper den till en vän';

  @override
  String get inviteCardCaps => 'Du är inbjuden';

  @override
  String inviteCardDiscount(String discount) {
    return '$discount rabatt';
  }

  @override
  String get inviteCardFees => 'på Kutes avgifter';

  @override
  String get inviteCardJoin => 'Häng med på Kute';

  @override
  String get inviteCardUseCode => 'Använd min kod när du går med';

  @override
  String get shareEdgeInviteWelcome => 'Jag tog dig hit. Varsågod.';

  @override
  String get shareEdgeInviteGroupChat => 'Din gruppchatt behövde det här.';

  @override
  String get shareEdgeInviteSurprised =>
      'Du har blivit rekommenderad. Spela förvånad.';

  @override
  String get shareEdgeInviteTwice => 'Tvinga mig inte att fråga två gånger.';

  @override
  String get shareEdgeInviteChainLetter => 'Inget kedjebrev. Lite bättre.';

  @override
  String get shareEdgeInviteCut =>
      'Jag får en del. Du får rabatt. Alla är nöjda.';

  @override
  String get shareEdgeInviteFees => 'Lägre avgifter. Lika många åsikter.';

  @override
  String get shareEdgeInviteDog => 'Rabatten är äkta. Hunden är oberörd.';

  @override
  String get balanceGoalShareMyLevel => 'Dela min nivå';

  @override
  String get goalCardCaps => 'Min nivå';

  @override
  String get shareEdgeGoalNotFlex => 'Inget skryt. Bara en nivå.';

  @override
  String get shareEdgeGoalUnimpressed =>
      'Sal har kollat. Fortfarande inte imponerad.';

  @override
  String get shareEdgeGoalNoRush => 'En nivå i taget. Ingen brådska.';

  @override
  String get shareEdgeGoalNobodyAsked => 'Ingen frågade. Delar ändå.';

  @override
  String get shareEdgeGoalSaysNothing =>
      'Sal säger att det är ingenting. Det säger Sal ofta.';

  @override
  String get shareEdgeGoalOnPurpose => 'Långsam klättring. Med flit.';

  @override
  String get shareEdgeGoalNoTrophy => 'Ingen pokal. Bara en hund och en nivå.';

  @override
  String get shareEdgeGoalYourTurn => 'Din tur. Sal väntar.';

  @override
  String get receiveArrivesAsBitcoin => 'Kommer som bitcoin';

  @override
  String get sendEmailNoLightning => 'E-post, ingen Lightning-adress';

  @override
  String get barNeedLightningAddress => 'Ingen Lightning-adress';

  @override
  String get orderNoticePlacingPrediction => 'Din prognos läggs';

  @override
  String get orderNoticePlacingOrder => 'Din order läggs';

  @override
  String get orderNoticeWaitingMoney => 'Väntar på att dina pengar ska komma';

  @override
  String get orderNoticeConverting => 'Växlar dina dollar';

  @override
  String get orderNoticeSettingUp => 'Ställer in ditt konto';

  @override
  String get orderNoticeSending => 'Skickar din order';

  @override
  String get orderNoticeConfirming => 'Bekräftar med plattformen';

  @override
  String get orderNoticePredictionPlaced => 'Prognos lagd';

  @override
  String get orderNoticeOrderPlaced => 'Order lagd';

  @override
  String get orderNoticePredictionNotPlaced => 'Prognosen lades inte';

  @override
  String get orderNoticeOrderNotPlaced => 'Ordern lades inte';

  @override
  String get orderNoticeNotConfirmed => 'Inte bekräftad ännu';

  @override
  String get orderNoticeOpenToSee => 'Öppna Kute för att se vad som hände.';

  @override
  String get orderNoticeProgressChannel => 'Ordrar som läggs';

  @override
  String get orderNoticeProgressChannelDescription =>
      'Hur en prognos eller order går medan Kute är i bakgrunden.';

  @override
  String get orderNoticeResultChannel => 'Orderresultat';

  @override
  String get orderNoticeResultChannelDescription =>
      'Om en prognos eller order som lades medan Kute var i bakgrunden gick igenom.';

  @override
  String get predictionsInstant => 'Direkt';

  @override
  String get categoryInstantLengths => '5 min · 15 min · 1 timme · 4 timmar';

  @override
  String get categoryFiveMinuteMarkets => '5-minutersmarknader';

  @override
  String predictRoundNow(String time) {
    return 'Nu · $time';
  }

  @override
  String get predictRoundNoPricesYet => 'Inga priser än';

  @override
  String predictQuickWin(String amount, String payout) {
    return '$amount · vinst $payout';
  }

  @override
  String predictUpOrDownLength(String asset, String length) {
    return '$asset upp eller ner · $length';
  }

  @override
  String get standingPlacingPrediction => 'Lägger din förutsägelse';

  @override
  String get standingPlacingOrder => 'Lägger din order';

  @override
  String get standingPlacingInvestment => 'Lägger din investering';

  @override
  String get standingPredictionPlaced => 'Förutsägelse lagd';

  @override
  String get standingOrderPlaced => 'Order lagd';

  @override
  String get standingPredictionFailed =>
      'Din förutsägelse lades inte. Pengarna finns i Förutsägelser, tillgängliga.';

  @override
  String get standingOrderFailed =>
      'Din order lades inte. Pengarna finns i Investera, tillgängliga.';

  @override
  String get standingPredictionCancelled =>
      'Avbrutet. Pengarna stannar i Förutsägelser, tillgängliga.';

  @override
  String get standingOrderCancelled =>
      'Avbrutet. Pengarna stannar i Investera, tillgängliga.';

  @override
  String standingPriceMoved(String price) {
    return 'Priset gick till $price. Tryck för att lägga till det nya priset.';
  }

  @override
  String get standingStagePlacing => 'Lägger';

  @override
  String get standingStageApproval => 'Behöver ditt godkännande';

  @override
  String get activityDollarsYield => 'Avkastning på Dollar';

  @override
  String chartHintPointOf(int current, int total) {
    return 'Punkt $current av $total: tryck på diagrammet.';
  }

  @override
  String get chartHintFinishShape =>
      'Tryck på sista punkten igen för att avsluta.';

  @override
  String get chartToolGroupChannels => 'Kanaler';

  @override
  String get chartToolGroupFibonacci => 'Fibonacci';

  @override
  String get chartToolGroupPositionsMeasure => 'Positioner och mätning';

  @override
  String chartToolGroupShowAll(String group) {
    return 'Alla verktyg: $group';
  }

  @override
  String get chartLineWidth => 'Linjebredd';

  @override
  String get chartFillOpacity => 'Fyllning';

  @override
  String get chartDrawingLabels => 'Etiketter';

  @override
  String get chartTextSize => 'Textstorlek';

  @override
  String get chartFibLevels => 'Nivåer';

  @override
  String chartPositionTarget(String price, String change) {
    return 'Mål $price  $change';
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
      other: '$count staplar',
      one: '1 stapel',
    );
    return '$_temp0 · $duration';
  }

  @override
  String get hlAdvTpNotPlaced => 'Take-profit lades inte.';

  @override
  String get hlAdvSlNotPlaced => 'Stop-loss lades inte.';

  @override
  String get hlAdvTpSlNotPlaced => 'Take-profit och stop-loss lades inte.';

  @override
  String hlAdvScaleLegsPlaced(int placed, int total) {
    return 'Bara $placed av $total order lades.';
  }

  @override
  String get hlAdvPartlyFilled => 'Ordern delvis utförd';

  @override
  String get hlAdvStillOpen => 'Fortfarande öppen';

  @override
  String get hlAdvRestStillOpen => 'Resten av ordern är fortfarande öppen.';

  @override
  String hlAdvTwapMinimum(String amount) {
    return 'En TWAP-order måste vara minst $amount.';
  }

  @override
  String hlAdvTwapRunning(int minutes) {
    return 'Din TWAP-order körs i $minutes min.';
  }

  @override
  String hlAdvScaleCountRange(int min, int max) {
    return 'Skala tar $min till $max order.';
  }

  @override
  String get hlAdvScaleSamePrice => 'Start- och slutpris måste skilja sig.';

  @override
  String get hlAdvScaleBelowPrice =>
      'Båda priserna måste ligga under aktuellt pris.';

  @override
  String get hlAdvScaleAbovePrice =>
      'Båda priserna måste ligga över aktuellt pris.';

  @override
  String get hlAdvSlPastLiquidation =>
      'Denna stop-loss ligger bortom det uppskattade likvidationspriset, så positionen kan likvideras först.';

  @override
  String get hlAdvTrailingNotApproved =>
      'Ordern utfördes, men trailing stop lades inte eftersom den inte godkändes.';

  @override
  String get getAppBannerTitle => 'Hämta Kute-appen';

  @override
  String get getAppBannerSubtitle => 'Finns för iPhone och Android';

  @override
  String get chartPriceScale => 'Prisskala';

  @override
  String get shareOpenInBrowserSafari =>
      'Den här sidan är öppen i en annan app. Öppna den i Safari för Face ID och för att behålla din plånbok.';

  @override
  String get shareOpenInBrowserChrome =>
      'Den här sidan är öppen i en annan app. Öppna den i Chrome för att använda en nyckel och behålla din plånbok.';

  @override
  String get shareOpenInAppBody => 'Har du Kute-appen? Öppna det där.';

  @override
  String get shareOpenInApp => 'Öppna i appen';

  @override
  String get hlLeftLedgerStopsOpen =>
      'Att stänga med en Ledger avbryter inte positionens stop- och take profit-order: varje avbrytande kräver din Ledger. Avbryt dem under Order så att de inte stänger en ny position.';

  @override
  String get maxChoiceDollars => 'Dollar';

  @override
  String get maxChoiceWallet => 'Dollar och Bitcoin';

  @override
  String get maxChoiceWalletNote =>
      'Din Bitcoin växlas till dollar för den här ordern.';

  @override
  String get passkeyFoundTitleOne => 'Vi hittade din plånbok';

  @override
  String get passkeyFoundTitleMany => 'Vi hittade dina plånböcker';

  @override
  String passkeyFoundBodyOne(String method) {
    return 'Den är sparad med $method. Återställ den eller skapa en ny plånbok.';
  }

  @override
  String passkeyFoundBodyMany(String method) {
    return 'De är sparade med $method. Återställ en av dem eller skapa en ny plånbok.';
  }

  @override
  String get passkeyFoundRestore => 'Återställ';

  @override
  String get passkeyFoundCreateNew => 'Skapa en ny plånbok';

  @override
  String get passkeyFoundFindOlder => 'Hitta äldre plånböcker';

  @override
  String get passkeyFoundFindNewer => 'Hitta nyare plånböcker';

  @override
  String get passkeyReadyTitle => 'Skapa din plånbok';

  @override
  String passkeyReadyBody(String method) {
    return '$method är redo. Vill du skapa din plånbok med den?';
  }

  @override
  String get orderWaiting => 'Väntar';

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
    return 'Köp $outcome · för $price eller mindre';
  }

  @override
  String waitingPolySellLine(String outcome, String price) {
    return 'Sälj $outcome · för $price eller mer';
  }

  @override
  String waitingNowFillsAt(String now, String price) {
    return 'Nu $now · fylls till $price';
  }

  @override
  String waitingFillsAt(String price) {
    return 'Fylls till $price';
  }

  @override
  String waitingBuyAt(String price) {
    return 'köp för $price';
  }

  @override
  String waitingSellAt(String price) {
    return 'sälj för $price';
  }

  @override
  String waitingNowAbove(String now, String percent) {
    return 'Nu $now · $percent över ditt pris';
  }

  @override
  String waitingNowBelow(String now, String percent) {
    return 'Nu $now · $percent under ditt pris';
  }

  @override
  String waitingNowAtPrice(String now) {
    return 'Nu $now · på ditt pris';
  }

  @override
  String waitingTwapElapsed(String percent) {
    return '$percent % förflutet';
  }

  @override
  String get orderScreenYourPrice => 'Ditt pris';

  @override
  String get orderScreenNow => 'Nu';

  @override
  String orderScreenAbove(String percent) {
    return '$percent över';
  }

  @override
  String orderScreenBelow(String percent) {
    return '$percent under';
  }

  @override
  String get orderScreenFilledSoFar => 'Fyllt hittills';

  @override
  String get orderScreenChangePrice => 'Ändra pris';

  @override
  String get orderScreenChangePriceSub => 'Dra din prislinje i diagrammet';

  @override
  String get orderScreenCancel => 'Avbryt order';

  @override
  String get orderScreenEnded => 'Väntar inte längre';

  @override
  String get webMovedTitle => 'Kute Money har flyttat';

  @override
  String webMovedBodyPasskey(String address, String method) {
    return 'Kute Money finns nu på $address. Logga in där med $method.';
  }

  @override
  String webMovedBodyPhrase(String address) {
    return 'Kute Money finns nu på $address. Skriv ner dina 12 ord och logga sedan in där med dem.';
  }

  @override
  String webMovedOpen(String address) {
    return 'Öppna $address';
  }

  @override
  String get passkeyChoiceFooterWeb =>
      'Din inloggning sparas som en nyckel av din webbläsare eller lösenordshanterare. Behåll den nyckeln så kan du alltid komma in igen.';

  @override
  String get restoreUsePasskeyWeb => 'Använd din nyckel';

  @override
  String get restorePasskeyFailedWeb =>
      'Kute kunde inte återställa plånboken med din nyckel. Försök igen.';
}
