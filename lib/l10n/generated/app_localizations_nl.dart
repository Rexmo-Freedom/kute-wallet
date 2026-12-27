// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String slipFundingInInvestingNormalTicket(String amount) {
    return 'Je $amount staat in Beleggen. Het ticket is weer een gewone 1x-order.';
  }

  @override
  String slipFundingInDollarsNormalTicket(String amount) {
    return 'Je $amount staat in Dollars. Het ticket is weer een gewone 1x-order.';
  }

  @override
  String get slipAdvancedOrderOnItsWay =>
      'Je order vanuit Geavanceerd is nog onderweg. Een nieuwe order kan zodra hij klaar is.';

  @override
  String get hlNoOrderMoneyInInvesting =>
      'Er is geen order geplaatst. Het geld staat in je beleggingssaldo.';

  @override
  String get hlExpoMoveNotReduceOnly =>
      'Deze order is niet alleen-verkleinend, dus hij kan niet worden verplaatst zolang je positie hier hefboom of een gedeeld saldo gebruikt. Annuleer hem en plaats een alleen-verkleinende order.';

  @override
  String get slipLiqDependsOnShared =>
      'Hangt af van de andere posities die dit saldo delen';

  @override
  String get slipLiqNoteTiers =>
      'Grote posities worden eerder geliquideerd (de margeniveaus van het platform).';

  @override
  String get hlExpoReductionNoBracket =>
      'Een order die deze positie verkleint, gaat alleen-verkleinend uit en kan dus geen take profit of stop loss hebben. Verwijder ze om hem te plaatsen.';

  @override
  String get hlLeverageNotAvailable => 'Hefboom is nu niet beschikbaar.';

  @override
  String get hlExpoAboveOffer =>
      'Deze positie gebruikt meer hefboom dan hier wordt aangeboden, dus je kunt haar alleen verkleinen of sluiten.';

  @override
  String get hlExpoCloseFirst =>
      'Deze positie gebruikt hefboom of een gedeeld saldo. Sluit haar voordat je de andere kant opent.';

  @override
  String get hlLeverageSettingGone =>
      'De positie of orders waarvoor deze order is berekend, zijn er niet meer. Bekijk de order opnieuw.';

  @override
  String hlSimpleTicketPosition(String setting) {
    return 'Je positie in deze markt gebruikt $setting. Bijkopen gaat via Geavanceerd.';
  }

  @override
  String hlSimpleTicketOrders(String setting) {
    return 'Je open orders in deze markt gebruiken $setting. Nieuwe orders hier plaats je via Geavanceerd.';
  }

  @override
  String get slipLiqNotEstimated => 'Niet geschat';

  @override
  String get hlExpoCrossPosition =>
      'Deze positie gebruikt een gedeeld saldo, dus hier kun je haar alleen verkleinen of sluiten.';

  @override
  String hlLeverageAboveMarketMax(int max) {
    return 'Deze markt staat een hefboom tot $max× toe.';
  }

  @override
  String get hlCrossMarginUnavailable =>
      'Gedeeld saldo is niet beschikbaar voor deze order.';

  @override
  String hlLeverageSetByPosition(String setting) {
    return 'Je positie in deze markt gebruikt $setting. Een order hier moet hetzelfde gebruiken.';
  }

  @override
  String hlLeverageSetByOrders(String setting) {
    return 'Je open orders in deze markt gebruiken $setting. Een order hier moet hetzelfde gebruiken.';
  }

  @override
  String get hlLeverageSettingUnreadable =>
      'We konden de hefboom van deze markt niet controleren. Probeer het zo opnieuw.';

  @override
  String get hlLeverageSettingChecking =>
      'Hefboom van deze markt wordt gecontroleerd.';

  @override
  String hlLeverageLossLine(String leverage, String pct) {
    return 'Bij $leverage× kost een beweging van ongeveer $pct% tegen je in het hele bedrag.';
  }

  @override
  String get hlLeverageSharedLine =>
      'Met een gedeeld saldo kan een verlies op deze positie ook de rest van je geld bij Beleggen kosten, niet alleen dit bedrag.';

  @override
  String get hlLeverageLockedPosition =>
      'Ingesteld door je open positie in deze markt.';

  @override
  String get hlLeverageLockedOrders =>
      'Ingesteld door je open orders in deze markt.';

  @override
  String get hlExpoLeveragedPosition =>
      'Deze positie gebruikt hefboom, dus hier kun je haar alleen verkleinen of sluiten.';

  @override
  String get webBiometricOfferBody =>
      'Open Kute de volgende keer zonder je pincode te typen. Je pincode blijft werken.';

  @override
  String get webBiometricOfferFailed =>
      'Het kon in deze browser niet worden ingeschakeld. Je pincode opent Kute nog steeds.';

  @override
  String webBiometricOfferWalletTitle(String method) {
    return 'Open Kute met $method';
  }

  @override
  String webBiometricOfferWalletBody(String method) {
    return 'Gebruik dezelfde $method als voor je wallet in plaats van je pincode. Er wordt geen nieuwe passkey gemaakt.';
  }

  @override
  String get webBiometricBrowserPasskeyTitle =>
      'Een passkey voor deze browser bewaren?';

  @override
  String get webBiometricBrowserPasskeyBody =>
      'Als je dit aanzet, wordt er een passkey voor deze browser in je wachtwoordbeheerder bewaard. Die opent Kute alleen hier, en je pincode blijft werken.';

  @override
  String get hlExpoNothingToReduce =>
      'Er is hier geen positie die deze order kan verkleinen.';

  @override
  String get hlRejectNoAccount =>
      'Er is nog geen geld om mee te handelen. Voeg geld toe voordat je deze order plaatst.';

  @override
  String get hlExpoPositionUnknown =>
      'We konden je positie in deze markt niet controleren. Probeer het zo opnieuw.';

  @override
  String get hlProtectStopBelowPrice =>
      'Zet de stop-loss onder de huidige prijs, anders sluit hij de positie meteen.';

  @override
  String get hlProtectStopAbovePrice =>
      'Zet de stop-loss boven de huidige prijs, anders sluit hij de positie meteen.';

  @override
  String get hlProtectTakeAbovePrice =>
      'Zet de take-profit boven de huidige prijs, anders sluit hij de positie meteen.';

  @override
  String get hlProtectTakeBelowPrice =>
      'Zet de take-profit onder de huidige prijs, anders sluit hij de positie meteen.';

  @override
  String get hlProtectLimitAtOrBelowTrigger =>
      'Zet de limietprijs op of onder de triggerprijs.';

  @override
  String get hlProtectLimitAtOrAboveTrigger =>
      'Zet de limietprijs op of boven de triggerprijs.';

  @override
  String get hlProtectStopPastLiquidation =>
      'Deze stop ligt voorbij de liquidatieprijs: de positie zou worden geliquideerd voordat hij afgaat.';

  @override
  String get hlProtectLimitFillsNow =>
      'Deze prijs ligt voorbij de marktprijs: hij wordt nu uitgevoerd, tegen de hogere takerfee.';

  @override
  String hlProtectCloseCancelsOrders(int count) {
    return 'Alles sluiten annuleert ook de stop- en take-profitorders ($count).';
  }

  @override
  String get hlProtectOrdersCancelledRow => 'Beschermende orders geannuleerd';

  @override
  String get hlProtectOrdersNotCancelledRow => 'Beschermende orders nog open';

  @override
  String get hlProtectCancelAfterCloseFailed =>
      'De stop- en take-profitorders konden niet worden geannuleerd. Annuleer ze bij Orders, zodat ze geen nieuwe positie sluiten.';

  @override
  String get hlProtectReplaceCancelFailed =>
      'Je nieuwe stop-loss staat, maar de oude kon niet worden geannuleerd. Annuleer hem bij Orders.';

  @override
  String hlProtectExistingStop(String price) {
    return 'Deze positie heeft al een stop-loss op $price. Bij vervangen wordt de oude pas geannuleerd als de nieuwe staat.';
  }

  @override
  String hlProtectExistingStops(int count) {
    return 'Deze positie heeft al $count stop-losses. Bij vervangen worden de oude pas geannuleerd als de nieuwe staat.';
  }

  @override
  String get hlProtectReplaceStop => 'Vervangen';

  @override
  String get hlProtectAddStop => 'Nog een toevoegen';

  @override
  String get hlProtectCancelAllTitle => 'Alle orders annuleren?';

  @override
  String hlProtectCancelAllCount(int count) {
    return 'Dit annuleert alle open orders ($count).';
  }

  @override
  String hlProtectCancelAllWithStops(int count, int stops) {
    return 'Dit annuleert alle open orders ($count), waarvan $stops een positie beschermen.';
  }

  @override
  String get hlProtectCancelAllPredictionsToo =>
      'Je Predictions-orders worden ook geannuleerd.';

  @override
  String hlProtectSizeLeft(String left, String total) {
    return '$left van $total over';
  }

  @override
  String hlProtectPercentFilled(String percent) {
    return '$percent% uitgevoerd';
  }

  @override
  String get hlProtectTrailPending =>
      'Je laatste trailing stop in deze markt is nog niet bevestigd. Controleer je open orders. Er is geen tweede order verstuurd.';

  @override
  String hlProtectStopAt(String price) {
    return 'Stop op $price';
  }

  @override
  String get hlProtectCancelOrderTitle => 'Deze order annuleren?';

  @override
  String get totalBalance => 'Totaal saldo';

  @override
  String get or => 'of';

  @override
  String get recoverAccount => 'Account herstellen';

  @override
  String get recoverPickWalletOne => 'Deze wallet herstellen?';

  @override
  String get recoverPickWalletMany => 'Kies een wallet om te herstellen';

  @override
  String get setPin => 'PIN instellen';

  @override
  String get unlock => 'Ontgrendelen';

  @override
  String get exchange => 'Wisselen';

  @override
  String get pay => 'Betalen';

  @override
  String get home => 'Home';

  @override
  String get analytics => 'Analyses';

  @override
  String get currency => 'Valuta';

  @override
  String get language => 'Taal';

  @override
  String get bitcoinUnit => 'Bitcoin-eenheid';

  @override
  String get deleteWallet => 'Wallet verwijderen';

  @override
  String get receiving => 'Ontvangen';

  @override
  String get sending => 'Verzenden';

  @override
  String get portuguese => 'Portugees';

  @override
  String get english => 'Engels';

  @override
  String get assets => 'Activa';

  @override
  String get comingSoon => 'Binnenkort';

  @override
  String get swap => 'Wisselen';

  @override
  String get receive => 'Ontvangen';

  @override
  String get fastest => 'Snelst';

  @override
  String get paste => 'Plakken';

  @override
  String get flash => 'Flits';

  @override
  String get sent => 'Verzonden';

  @override
  String get received => 'Ontvangen';

  @override
  String get fee => 'Kosten';

  @override
  String get allTransactions => 'Alle transacties';

  @override
  String get confirm => 'Bevestigen';

  @override
  String get cancel => 'Annuleren';

  @override
  String get yes => 'Ja';

  @override
  String get outgoing => 'Uitgaand';

  @override
  String get incoming => 'Inkomend';

  @override
  String get multiple => 'Meerdere';

  @override
  String get amount => 'Bedrag';

  @override
  String get type => 'Type';

  @override
  String get invoice => 'Factuur';

  @override
  String get pleaseAuthenticateToOpenTheApp =>
      'Verifieer je om de app te openen';

  @override
  String get invalidAddress => 'Ongeldig adres';

  @override
  String get transactionSent => 'Transactie verzonden';

  @override
  String get transactionReceived => 'Transactie ontvangen';

  @override
  String get unconfirmed => 'Onbevestigd';

  @override
  String get confirmed => 'Bevestigd';

  @override
  String get unknown => 'Onbekend';

  @override
  String get burn => 'Verbranden';

  @override
  String get settings => 'Instellingen';

  @override
  String get swaps => 'Swaps';

  @override
  String get orderId => 'Order-ID';

  @override
  String get receivedAt => 'Ontvangen op';

  @override
  String get sendTransaction => 'Transactie verzenden';

  @override
  String get status => 'Status';

  @override
  String get confirmations => 'Bevestigingen';

  @override
  String get needed => 'Nodig';

  @override
  String get processing => 'Verwerken';

  @override
  String get done => 'Klaar';

  @override
  String get error => 'Fout';

  @override
  String get details => 'Details';

  @override
  String get days => 'Dagen';

  @override
  String get weeks => 'Weken';

  @override
  String get amountIsTooSmall => 'Bedrag is te klein';

  @override
  String get deleted => 'Verwijderd';

  @override
  String get delete => 'Verwijderen';

  @override
  String get claimed => 'Geclaimd';

  @override
  String get claim => 'Claimen';

  @override
  String get currentBalance => 'Huidig saldo';

  @override
  String get addressCopiedToClipboard => 'Adres gekopieerd naar klembord';

  @override
  String get refund => 'Terugbetaling';

  @override
  String get custom => 'Aangepast';

  @override
  String get spending => 'Uitgaven';

  @override
  String get income => 'Inkomsten';

  @override
  String get words => 'woorden';

  @override
  String get word => 'Woord';

  @override
  String get backupWallet => 'Back-up van wallet';

  @override
  String get verify => 'Verifiëren';

  @override
  String get incorrectSelectionsPleaseTryAgain =>
      'Onjuiste keuzes. Probeer het opnieuw.';

  @override
  String get balance => 'Saldo';

  @override
  String get today => ' vandaag';

  @override
  String get skip => 'Overslaan';

  @override
  String get send => 'Versturen';

  @override
  String get change => 'verandering';

  @override
  String get services => 'Diensten';

  @override
  String get wallets => 'Wallets';

  @override
  String get security => 'Beveiliging';

  @override
  String get logout => 'Uitloggen';

  @override
  String get networkFee => 'Netwerkkosten';

  @override
  String get failed => 'Mislukt';

  @override
  String get retry => 'Opnieuw';

  @override
  String get createWallet => 'Wallet aanmaken';

  @override
  String get dashboards => 'Dashboards';

  @override
  String get charts => 'Grafieken';

  @override
  String get history => 'geschiedenis';

  @override
  String get transactionDetails => 'Transactiedetails';

  @override
  String get date => 'Datum';

  @override
  String get pending => 'In behandeling';

  @override
  String get origin => 'Herkomst';

  @override
  String get name => 'Naam';

  @override
  String get completed => 'Voltooid';

  @override
  String get instant => 'Direct';

  @override
  String get openSupportChat => 'Supportchat openen';

  @override
  String get paymentId => 'Betalings-ID';

  @override
  String get welcome => 'Welkom,';

  @override
  String get dailyLimit => 'Daglimiet';

  @override
  String get recover => 'Herstellen';

  @override
  String get affiliate => 'Affiliate';

  @override
  String get share => 'Delen';

  @override
  String get copy => 'Kopiëren';

  @override
  String get silver => 'Zilver';

  @override
  String get gold => 'Goud';

  @override
  String get registered => 'Geregistreerd:';

  @override
  String get submit => 'Indienen';

  @override
  String get affiliateCode => 'Affiliatecode';

  @override
  String get close => 'Sluiten';

  @override
  String get insufficientFunds => 'Onvoldoende saldo';

  @override
  String get waiting => 'Wachten';

  @override
  String get amounts => 'Bedragen';

  @override
  String get fees => 'Kosten';

  @override
  String get awaitingPayment => 'Wacht op betaling';

  @override
  String get about => 'Over ';

  @override
  String get paymentReceived => 'Betaling ontvangen';

  @override
  String get totalFees => 'Totale kosten';

  @override
  String get confirmPin => 'PIN bevestigen';

  @override
  String get pinsDoNotMatch => 'PIN\'s komen niet overeen';

  @override
  String get attemptsRemaining => 'pogingen over';

  @override
  String get support => 'Support';

  @override
  String get price => 'Prijs: ';

  @override
  String get register => 'Registreren';

  @override
  String get bitcoin => 'Bitcoin';

  @override
  String get username => 'Gebruikersnaam';

  @override
  String get payments => 'betalingen';

  @override
  String get migrate => 'Migreren';

  @override
  String get invalidInput => 'Ongeldige invoer';

  @override
  String get warning => 'Waarschuwing';

  @override
  String get information => 'Informatie';

  @override
  String get fromAsset => 'Van asset';

  @override
  String get toAsset => 'Naar asset';

  @override
  String get providerFee => 'Providerkosten';

  @override
  String get networkFee2 => 'Netwerkkosten';

  @override
  String get minAmount => 'Min. bedrag';

  @override
  String get price2 => 'Prijs';

  @override
  String get feeRate => 'Kostentarief';

  @override
  String get loading => 'Laden...';

  @override
  String get buy => 'Kopen';

  @override
  String get sell => 'Verkopen';

  @override
  String get deposit => 'Storten';

  @override
  String get serviceFee => 'Servicekosten';

  @override
  String get store => 'Winkel';

  @override
  String get paymentStatus => 'Betaalstatus';

  @override
  String get paid => 'Betaald';

  @override
  String get asset => 'Asset';

  @override
  String get recipient => 'Ontvanger';

  @override
  String get confirmation => 'Bevestiging';

  @override
  String get transactionId => 'Transactie-ID';

  @override
  String get copied => 'Gekopieerd';

  @override
  String get blocks => 'blokken';

  @override
  String get purchase => 'Aankoop';

  @override
  String get purchaseBitcoin => 'Bitcoin kopen';

  @override
  String get next => 'Volgende';

  @override
  String get accounts => 'Rekeningen';

  @override
  String get searchAction => 'Zoeken';

  @override
  String get all => 'ALLES';

  @override
  String get confirmTransaction => 'Transactie bevestigen';

  @override
  String get syncing => 'Synchroniseren';

  @override
  String get online => 'Online';

  @override
  String get offline => 'Offline';

  @override
  String get transactions => 'Transacties';

  @override
  String get optional => '(Optioneel)';

  @override
  String get recipientAddress => 'Adres ontvanger';

  @override
  String get variation => 'Verandering';

  @override
  String get chatWithSupport => 'Chat met support';

  @override
  String get id => 'ID';

  @override
  String get from => 'Van';

  @override
  String get to => 'Naar';

  @override
  String get paymentMethod => 'Betaalmethode';

  @override
  String get provider => 'Provider';

  @override
  String get sync => 'Synchroniseren';

  @override
  String get min => 'Min';

  @override
  String get max => 'Max';

  @override
  String get amountUseMaximum => 'Maximum gebruiken';

  @override
  String get serviceFee2 => 'Servicekosten';

  @override
  String get backupCompleted => 'Back-up voltooid';

  @override
  String get waitingForDeposit => 'Wacht op storting';

  @override
  String get refundInProgress => 'Terugbetaling bezig';

  @override
  String get shift => 'Shift';

  @override
  String get expiresAt => 'Verloopt op';

  @override
  String get coin => 'Munt';

  @override
  String get network => 'Netwerk';

  @override
  String get address => 'Adres';

  @override
  String get memo => 'Memo';

  @override
  String get networkFeeUsd => 'Netwerkkosten USD';

  @override
  String get save => 'Opslaan';

  @override
  String get copiedToClipboard => 'Gekopieerd naar klembord';

  @override
  String get expired => 'Verlopen';

  @override
  String get receiveAddress => 'Ontvangstadres';

  @override
  String get mandatory => '(Verplicht)';

  @override
  String get refreshing => 'Vernieuwen';

  @override
  String get release => 'Loslaten';

  @override
  String get insufficientBalance => 'Onvoldoende saldo';

  @override
  String get welcomeBack => 'Welkom terug';

  @override
  String get forgotPin2 => 'PIN vergeten?';

  @override
  String get biometricUnlock => 'Biometrisch ontgrendelen';

  @override
  String get createAPin => 'Maak een PIN';

  @override
  String get confirmYourPin => 'Bevestig je PIN';

  @override
  String get depositAddress => 'Stortingsadres';

  @override
  String get rate => 'Koers';

  @override
  String get marketData => 'Marktgegevens';

  @override
  String get swapInitiated => 'Swap gestart';

  @override
  String get reverse => 'Omdraaien';

  @override
  String get refunded => 'Terugbetaald';

  @override
  String get comment => 'Opmerking';

  @override
  String get pleaseEnterAValidAmount => 'Voer een geldig bedrag in';

  @override
  String get usernameUpdatedSuccessfully => 'Gebruikersnaam bijgewerkt!';

  @override
  String get editUsername => 'Gebruikersnaam wijzigen';

  @override
  String get editLightningAddress => 'Lightning-adres wijzigen';

  @override
  String get pleaseEnterAUsername => 'Voer een gebruikersnaam in.';

  @override
  String get saveChanges => 'Wijzigingen opslaan';

  @override
  String get usernameAlreadyExists => 'Gebruikersnaam bestaat al';

  @override
  String get anErrorOccurredPleaseTryAgain =>
      'Er is een fout opgetreden. Probeer het opnieuw.';

  @override
  String get paymentPending => 'Betaling in behandeling';

  @override
  String get expires => 'Verloopt';

  @override
  String get description => 'Beschrijving';

  @override
  String get onChainTxid => 'On-chain TXID';

  @override
  String get paymentHash => 'Betalingshash';

  @override
  String get sendTx => 'TX versturen';

  @override
  String get verifyBackup => 'Back-up verifiëren';

  @override
  String get slow => 'Langzaam';

  @override
  String get fast => 'Snel';

  @override
  String get edit => 'Bewerken';

  @override
  String get transactionIdCopied => 'Transactie-ID gekopieerd';

  @override
  String get quoting => 'Offerte ophalen';

  @override
  String get valuation => 'Waardering';

  @override
  String get allocation => 'Verdeling';

  @override
  String get checking => 'Controleren...';

  @override
  String get comingSoon2 => 'Binnenkort';

  @override
  String get sendTo => 'Versturen naar';

  @override
  String get quoteExpired => 'Offerte verlopen';

  @override
  String get account => 'Account';

  @override
  String get actionRequired => 'Actie vereist';

  @override
  String get activeWallet => 'Actieve wallet';

  @override
  String get activity => 'Activiteit';

  @override
  String get addressCopied => 'Adres gekopieerd';

  @override
  String get addressMismatchTheAddressOnYourJadeDoesNotMatch =>
      'Adres komt niet overeen! Het adres op je Jade komt niet overeen.';

  @override
  String get addressMismatchTheAddressOnYourLedgerDoesNotMatch =>
      'Adres komt niet overeen! Het adres op je Ledger komt niet overeen.';

  @override
  String get addressVerifiedOnJade => 'Adres geverifieerd op Jade';

  @override
  String get addressVerifiedOnLedger => 'Adres geverifieerd op Ledger';

  @override
  String get afterYourDeviceSignsTheTransactionScanTheSignedQrCodeItDisplays =>
      'Scan de ondertekende QR-code zodra je apparaat de transactie heeft ondertekend.';

  @override
  String get appPin => 'App-PIN';

  @override
  String get appearance => 'Weergave';

  @override
  String get available => 'Beschikbaar';

  @override
  String get avg => 'Gem.';

  @override
  String get btc => 'BTC';

  @override
  String get back => 'Terug';

  @override
  String get bitcoinAddress => 'Bitcoin-adres';

  @override
  String get bitcoinNetwork => 'Bitcoin-netwerk';

  @override
  String get bitcoinLightningSpark => 'Bitcoin, Lightning en Spark';

  @override
  String get blockHeight => 'Blokhoogte';

  @override
  String get buys => 'Aankopen';

  @override
  String get changeUnlockCode => 'Ontgrendelcode wijzigen';

  @override
  String get chooseWhichWalletsToIncludeInTheReport =>
      'Kies welke wallets in het rapport komen.';

  @override
  String get claimDeposit => 'Storting claimen';

  @override
  String get clear => 'Wissen';

  @override
  String get confirmClaim => 'Claim bevestigen';

  @override
  String get connectSign => 'Verbinden en ondertekenen';

  @override
  String get continueLabel => 'Doorgaan';

  @override
  String get createdAt => 'Aangemaakt op';

  @override
  String get creatingWallet => 'Wallet aanmaken...';

  @override
  String get currentWallet => 'Huidige wallet';

  @override
  String get darkMode => 'Donkere modus';

  @override
  String get deselectAll => 'Alles deselecteren';

  @override
  String get destinationNetwork => 'Doelnetwerk';

  @override
  String get displayCurrency => 'Weergavevaluta';

  @override
  String get electrumNode => 'Bitcoin-server';

  @override
  String get encrypted => 'Versleuteld';

  @override
  String get ensureTheNodeIsActiveIncorrectNodesMayShowIncorrectBalances =>
      'Zorg dat de node actief is. Een onjuiste node kan een onjuist saldo tonen.';

  @override
  String get enterAmount => 'Voer een bedrag in.';

  @override
  String enterAAssetCodeAddress(String assetCode) {
    return 'Voer een $assetCode-adres in';
  }

  @override
  String get enterYourPinOnTheJadeDevice => 'Voer je PIN in op de Jade...';

  @override
  String get errorLoadingUtxos => 'Kan munten niet laden';

  @override
  String get errorLoadingData => 'Fout bij laden van gegevens';

  @override
  String get errorLoadingPriceData => 'Fout bij laden van koersgegevens';

  @override
  String get export => 'Exporteren';

  @override
  String get exportPeriod => 'Periode';

  @override
  String get exportPeriodAllTime => 'Altijd';

  @override
  String get exportPeriodThisYear => 'Dit jaar';

  @override
  String get exportPeriodLastYear => 'Vorig jaar';

  @override
  String get exportPeriodLast90Days => 'Laatste 90 dagen';

  @override
  String get exportOrientationOnly =>
      'Dit rapport is alleen ter persoonlijke oriëntatie. Het is geen belastingdocument en kan onvolledig of onjuist zijn.';

  @override
  String get exportActivitySubtitle =>
      'PDF-rapport of CSV-bestand van je activiteit in wallet, Beleggen en Voorspellingen';

  @override
  String get exportTransactionsSheetTitle => 'Transacties exporteren';

  @override
  String get exported => 'Geëxporteerd';

  @override
  String get failedToGetAddress => 'Adres ophalen mislukt';

  @override
  String get failedToLoadUtxos => 'Kan munten niet laden';

  @override
  String get fasterIsMoreExpensiveSlowerIsCheaperButTakesLonger =>
      'Sneller is duurder. Langzamer is goedkoper maar duurt langer.';

  @override
  String get feeRate2 => 'Kostentarief';

  @override
  String get hlMarketInvestCta => 'Beleggen';

  @override
  String get financials => 'Financiën';

  @override
  String get createAccount => 'Account aanmaken';

  @override
  String get startTaglineLead => 'Verandering begint bij ';

  @override
  String get startTaglineAccent => 'jou.';

  @override
  String get goBack => 'Ga terug';

  @override
  String get gotIt => 'Begrepen';

  @override
  String get howItWorks2 => 'Hoe het werkt';

  @override
  String get importSignedFile => 'Ondertekend bestand importeren';

  @override
  String get importTheSignedFileBackFromYourSdCard =>
      'Importeer het ondertekende bestand terug van je SD-kaart.';

  @override
  String get incorrectPin => 'Onjuiste PIN';

  @override
  String get inputsOutputs => 'Inputs / outputs';

  @override
  String get insufficientBalanceForFees => 'Onvoldoende saldo voor kosten';

  @override
  String get invalidAddressOrAmount => 'Ongeldig adres of bedrag';

  @override
  String get liquidity => 'LIQUIDITEIT';

  @override
  String get lastUpdated => 'Laatst bijgewerkt';

  @override
  String get lastAttemptWalletWillBeErased =>
      'Laatste poging. De wallet wordt gewist.';

  @override
  String get lightMode => 'Lichte modus';

  @override
  String get lightningBitcoin => 'Lightning Bitcoin';

  @override
  String get loadTheFileOnYourSigningDeviceAndApproveTheTransaction =>
      'Laad het bestand op je ondertekenapparaat en keur de transactie goed.';

  @override
  String get mustBe6Digits => 'Moet 6 cijfers zijn';

  @override
  String get netFlow => 'Netto stroom';

  @override
  String get networkSpeed => 'Netwerksnelheid';

  @override
  String get feeEstimateUnavailable =>
      'Kostenschatting niet beschikbaar. Probeer opnieuw of stel zelf kosten in.';

  @override
  String get feeRatesStale =>
      'Actuele kostentarieven zijn nu niet beschikbaar. Dit zijn recente schattingen.';

  @override
  String feeSpeedTimeRate(String time, String rate) {
    return '$time  ·  $rate sat/vB';
  }

  @override
  String get advanced => 'Geavanceerd';

  @override
  String customFeeActive(String rate) {
    return 'Eigen kosten: $rate sat/vB';
  }

  @override
  String coinSelectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count munten geselecteerd',
      one: '1 munt geselecteerd',
    );
    return '$_temp0';
  }

  @override
  String get coinSelectionToSend => 'Te versturen';

  @override
  String get coinSelectionEstimatedFee => 'Geschatte kosten';

  @override
  String get coinSelectionEnough =>
      'Genoeg voor de betaling en de netwerkkosten.';

  @override
  String get coinSelectionNotEnough =>
      'Nog niet genoeg. Selecteer meer munten.';

  @override
  String get coinSelectionAutomaticHint =>
      'Automatische selectie kiest de munten voor je.';

  @override
  String get coinSelectionDrainHint =>
      'Elke geselecteerde munt wordt volledig verstuurd.';

  @override
  String get noUtxosAvailable => 'Geen munten beschikbaar';

  @override
  String get noActiveWalletFound => 'Geen actieve wallet gevonden.';

  @override
  String get noPriceDataForThisRange => 'Geen koersgegevens voor deze periode';

  @override
  String get noResults => 'Geen resultaten';

  @override
  String get noTransactionSelected => 'Geen transactie geselecteerd';

  @override
  String get noTransactionsToExport => 'Geen transacties om te exporteren';

  @override
  String get noWalletSelected => 'Geen wallet geselecteerd';

  @override
  String get nodeId => 'Node-ID';

  @override
  String get notAvailable => 'Niet beschikbaar';

  @override
  String get onlyLowercaseLettersNumbersAndAreAllowed2 =>
      'Alleen kleine letters, cijfers en \"._-\" zijn toegestaan.';

  @override
  String get out => 'Uit';

  @override
  String get overview => 'Overzicht';

  @override
  String get pasteSignedTransactionHere =>
      'Plak hier de ondertekende transactie...';

  @override
  String get pasteTheSignedTransactionBelowAndSubmit =>
      'Plak de ondertekende transactie hieronder en dien in.';

  @override
  String get pleaseEnterAWalletName => 'Voer een naam voor de wallet in';

  @override
  String get pleaseEnterAnAddress => 'Voer een adres in.';

  @override
  String get pleaseSetUpYourPinFirst => 'Stel eerst je PIN in';

  @override
  String get popular => 'Populair';

  @override
  String get preferences => 'Voorkeuren';

  @override
  String get preimage => 'Preimage';

  @override
  String get private => 'Privé';

  @override
  String get receiveBitcoin => 'Bitcoin ontvangen';

  @override
  String get refunding => 'Terugbetalen';

  @override
  String get refundingDeposit => 'Storting wordt terugbetaald';

  @override
  String get rename => 'Hernoemen';

  @override
  String get renameWallet => 'Wallet hernoemen';

  @override
  String get requirements => 'Vereisten:';

  @override
  String get scan => 'Scannen';

  @override
  String get scanSignedQr => 'Ondertekende QR scannen';

  @override
  String get seeAll => 'Alles zien';

  @override
  String get selectAll => 'Alles selecteren';

  @override
  String get selectADateRange => 'Selecteer een periode.';

  @override
  String get selectTheCorrectWordForEachPosition2 =>
      'Kies het juiste woord voor elke positie';

  @override
  String get sells => 'Verkopen';

  @override
  String get signedTransactionDoesNotMatchOriginalBroadcastAborted =>
      'Ondertekende transactie komt niet overeen met het origineel. Uitzenden is voor de veiligheid afgebroken.';

  @override
  String get showThisQrCodeToYourSigningDeviceAndLetItScanAllFrames =>
      'Toon deze QR-code aan je ondertekenapparaat en laat het alle frames scannen.';

  @override
  String get signTheTransactionWithYourExternalToolOrDevice =>
      'Onderteken de transactie met je externe tool of apparaat.';

  @override
  String get sparkTransfer => 'Spark-overboeking';

  @override
  String get split => 'Splitsen';

  @override
  String get tapBelowToConnectYouLlBePromptedToOpenTheBitcoinAppIfNeeded =>
      'Tik hieronder om te verbinden. Je wordt zo nodig gevraagd de Bitcoin-app te openen.';

  @override
  String get technicalDetails => 'Technische details';

  @override
  String get timestamp => 'Tijdstempel';

  @override
  String get total => 'Totaal';

  @override
  String get totalFee => 'Totale kosten';

  @override
  String hlYieldAvailableLine(String amount) {
    return '$amount beschikbaar';
  }

  @override
  String get trackAddress => 'Adres volgen';

  @override
  String get trading => 'Beleggen';

  @override
  String get turnOnYourJadeAndEnableBluetooth =>
      'Zet je Jade aan en schakel Bluetooth in.';

  @override
  String get txId => 'Tx-ID';

  @override
  String get unclaimedDeposit => 'Niet-geclaimde storting';

  @override
  String get verifyYourBackup => 'Verifieer je back-up';

  @override
  String get verifyOnJade => 'Verifiëren op Jade';

  @override
  String get verifyOnLedger => 'Verifiëren op Ledger';

  @override
  String get verifying => 'Verifiëren...';

  @override
  String get viewInMempool => 'Bekijk in Mempool';

  @override
  String get viewOnSparkScan => 'Bekijk op Spark Scan';

  @override
  String get volume => 'Volume';

  @override
  String get vout => 'Vout';

  @override
  String get walletCreated => 'Wallet aangemaakt';

  @override
  String get walletName => 'Naam wallet';

  @override
  String get watchOnly => 'Alleen bekijken';

  @override
  String get withdraw => 'Opnemen';

  @override
  String get youReceive => 'Je ontvangt';

  @override
  String get youSend => 'Je verstuurt';

  @override
  String get k10Min => '~10 min';

  @override
  String get k30Min => '~30 min';

  @override
  String get k60Min => '~60 min';

  @override
  String get predictions => 'Voorspellingen';

  @override
  String get enterPinToContinue => 'Voer PIN in om door te gaan';

  @override
  String get verifyYourIdentity => 'Verifieer je identiteit';

  @override
  String get restoreSecretsTitle => 'Herstel je wallets op deze telefoon';

  @override
  String get restoreSecretsBody =>
      'Voor je veiligheid blijft je walletsleutel op je oude telefoon. Hij is dus niet meegekomen met je gegevens. Herstel elke wallet om hier verder te gaan.';

  @override
  String get restoreNeedsRecovery => 'Herstel nodig';

  @override
  String get restoreWalletRestored => 'Hersteld';

  @override
  String get restoreEnterPhrase => 'Herstelzin invoeren';

  @override
  String restorePhraseMatch(String walletName) {
    return 'Deze woorden horen bij $walletName.';
  }

  @override
  String get restorePhraseMismatch =>
      'Deze woorden horen bij een andere wallet. Controleer ze en probeer het opnieuw.';

  @override
  String restorePhraseUnverified(String walletName, String amount) {
    return '$walletName heeft geen opgeslagen controle. Deze woorden bevatten $amount op het Bitcoin-netwerk. Gebruiken voor deze wallet?';
  }

  @override
  String get restoreBalanceUnknown => 'een onbekend bedrag';

  @override
  String get restoreAddAsNewWallet => 'Toevoegen als nieuwe wallet';

  @override
  String get restoreUseLegacyCopy => 'Opgeslagen herstelkopie gebruiken';

  @override
  String restoreUsePasskey(String account) {
    return 'Gebruik je $account';
  }

  @override
  String restorePasskeyFailed(String account) {
    return 'Kute kon deze wallet niet herstellen met je $account. Probeer het opnieuw.';
  }

  @override
  String get restoreUsePhraseInstead =>
      'Gebruik in plaats daarvan je 12 woorden';

  @override
  String get restoreStartFresh => 'Opnieuw beginnen';

  @override
  String restoreStartFreshConfirm(String word) {
    return 'Typ $word om alle wallets van deze telefoon te verwijderen.';
  }

  @override
  String get restoreStartFreshWord => 'VERWIJDER';

  @override
  String get restoreWalletsAction => 'Wallets herstellen';

  @override
  String get seedUnavailableBanner =>
      'Deze wallet moet op deze telefoon worden hersteld.';

  @override
  String get seedUnavailableAction => 'Herstellen';

  @override
  String get storageUnavailableTitle =>
      'Kute kan de beveiligde opslag van je telefoon nu niet bereiken.';

  @override
  String get storageUnavailableBody =>
      'Je wallets zijn veilig. Probeer het zo opnieuw.';

  @override
  String get storageUnavailableRetry => 'Opnieuw proberen';

  @override
  String get pinSheetLocked =>
      'Te vaak een verkeerde PIN. Kute is voorlopig vergrendeld.';

  @override
  String get changePinBlocked =>
      'Kute kan je PIN niet wijzigen zolang een wallet niet leesbaar is. Probeer het later opnieuw.';

  @override
  String get backupDoneDeviceBound =>
      'Met je 12 woorden herstel je deze wallet op een nieuwe telefoon. Telefoonback-ups en overzettingen nemen je walletsleutel niet mee.';

  @override
  String get walletsShowQr => 'QR-code tonen';

  @override
  String get seedHiddenWhileRecording =>
      'Je herstelzin is verborgen zolang je scherm wordt opgenomen.';

  @override
  String get seedScreenshotWarning =>
      'Je hebt een screenshot van je herstelzin gemaakt. Verwijder deze uit je foto\'s om je wallet veilig te houden.';

  @override
  String lockedForTime(String time) {
    return 'Vergrendeld voor $time';
  }

  @override
  String get customFee => 'Eigen kosten';

  @override
  String get setLabel => 'Instellen';

  @override
  String get standard => 'Standaard';

  @override
  String get sendRouteDetails => 'Routedetails';

  @override
  String get sendRouteDetailsSubtitle =>
      'Wie het geld verplaatst en waar het heen gaat';

  @override
  String sendAssetOnNetwork(String asset, String network) {
    return '$asset op $network';
  }

  @override
  String get sendWhichNetworkIsThisAddressOn =>
      'Op welk netwerk staat dit adres?';

  @override
  String get sendTapToChoose => 'Tik om te kiezen';

  @override
  String get sendThisWalletCanOnlySendBitcoin =>
      'Deze wallet kan alleen Bitcoin versturen.';

  @override
  String get sendWhereTo => 'Waarheen?';

  @override
  String sendNetworkFeeFor(String speed) {
    return '$speed netwerkkosten';
  }

  @override
  String get scanOnlyFromSpendingWallet =>
      'Deze code kan alleen worden betaald vanuit je bestedingswallet.';

  @override
  String get scanAddressOnAnotherNetwork =>
      'Dit adres staat op een ander netwerk. Kies hierna welk.';

  @override
  String get hwUnsignedTransactionCopied =>
      'Niet-ondertekende transactie gekopieerd';

  @override
  String get hwApproveOnLedger => 'Keur goed op je Ledger';

  @override
  String get hwApproveOnJade => 'Keur goed op je Jade';

  @override
  String get hwOtherWaysToSign => 'Andere manieren om te ondertekenen';

  @override
  String get hwExportUnsignedTransactionStep =>
      'Sla het niet-ondertekende transactiebestand op je SD-kaart of apparaatopslag op.';

  @override
  String get hwSaveUnsignedTransaction =>
      'Niet-ondertekende transactie opslaan';

  @override
  String get hwCopyUnsignedTransactionStep =>
      'Kopieer de niet-ondertekende transactie en plak deze in je ondertekentool.';

  @override
  String get hwCopyUnsignedTransaction =>
      'Niet-ondertekende transactie kopiëren';

  @override
  String get hwNerdFormat => 'Formaat';

  @override
  String get hwNerdSize => 'Grootte';

  @override
  String hwNerdBytes(String count) {
    return '$count bytes';
  }

  @override
  String get hwNerdFingerprint => 'Wallet-fingerprint';

  @override
  String get hwNerdUnsignedTransaction => 'Niet-ondertekende transactie';

  @override
  String get qrHavingTroubleScanning => 'Lukt het scannen niet?';

  @override
  String get qrCouldNotBuild =>
      'Kan de QR-code voor deze transactie niet maken.';

  @override
  String qrTooLargeSwitchAnimated(String count) {
    return 'Deze transactie is te groot voor één QR-code. Schakel over naar Geanimeerd en je ondertekenapparaat scant zelf alle $count frames.';
  }

  @override
  String get qrTooLargeUseAnimated =>
      'Deze transactie is te groot voor één QR-code. Gebruik Geanimeerd.';

  @override
  String get sendApproveOnYourDeviceNext =>
      'Hierna keur je het goed op je apparaat';

  @override
  String get sendPreparingTransaction => 'Transactie voorbereiden…';

  @override
  String get sendDetectedLightningPayment => 'Lightning-betaling';

  @override
  String get sendDetectedLightningAddress => 'Lightning-adres';

  @override
  String get sendVerifiedByBranta => 'Geverifieerd door Branta';

  @override
  String get sendBrantaTampered =>
      'Branta meldt dat dit adres is verwisseld. Controleer het bij de ontvanger voordat je verstuurt.';

  @override
  String get sendDetectedBitcoinAddress => 'Bitcoin-adres';

  @override
  String get sendDetectedSpendingWalletAddress => 'Adres bestedingswallet';

  @override
  String get sendDetectedEthereumStyleAddress => 'Adres in Ethereum-stijl';

  @override
  String get sendDetectedSolanaAddress => 'Solana-adres';

  @override
  String walletImportedWithOthers(String wallet) {
    return '$wallet staat nu bij je andere wallets.';
  }

  @override
  String get sendCouldNotSend =>
      'Versturen mislukt. Er is niets uit je wallet gegaan.';

  @override
  String get sendCouldNotComplete =>
      'Kan deze verzending niet voltooien. Controleer je activiteit voordat je het opnieuw probeert.';

  @override
  String get sendCouldNotEstimateFee =>
      'Kan de kosten niet schatten. Probeer het opnieuw.';

  @override
  String get sendCouldNotPrepare =>
      'Kan deze betaling niet voorbereiden. Controleer het bedrag en adres en probeer het opnieuw.';

  @override
  String get scanCouldNotRead =>
      'Kan die code niet lezen. Probeer het opnieuw.';

  @override
  String get scanSecretRefused =>
      'Deze code lijkt op een herstelzin of privésleutel, niet op een adres. Houd hem privé.';

  @override
  String get walletImportCouldNotImport =>
      'Kan deze wallet niet importeren. Probeer het opnieuw.';

  @override
  String get receiveWithdrawalCouldNotClaim =>
      'Kan deze opname niet claimen. Probeer het opnieuw.';

  @override
  String get hwCouldNotReadSignedFile =>
      'Kan dat bestand niet lezen. Kies het ondertekende transactiebestand en probeer het opnieuw.';

  @override
  String get hwCouldNotSignWithJade =>
      'Ondertekenen met je Jade mislukt. Controleer het apparaat en probeer het opnieuw.';

  @override
  String get jadeErrorWrongDevice =>
      'Deze Jade is niet de Jade die aan deze wallet is gekoppeld. Er is niets ondertekend. Verbind de gekoppelde Jade, of koppel deze opnieuw door de master-fingerprint van de wallet bij te werken.';

  @override
  String get medium => 'Gemiddeld';

  @override
  String get claimFeeWarning => 'Kosten zijn meer dan de helft van de storting';

  @override
  String get claimFeeExceedsDeposit => 'Kosten zijn hoger dan de storting';

  @override
  String get btcUsd => 'BTC/USD';

  @override
  String get longLabel => 'Long';

  @override
  String get shortLabel => 'Short';

  @override
  String get upLabel => 'Omhoog';

  @override
  String get downLabel => 'Omlaag';

  @override
  String get backUpBannerTitle => 'Maak een back-up van je wallet';

  @override
  String get backUpBannerSubtitle => 'Voor als je je telefoon kwijtraakt';

  @override
  String get backUpBannerAction => 'Back-up maken';

  @override
  String get cancelOrder => 'Order annuleren';

  @override
  String get requestRefund => 'Terugbetaling aanvragen';

  @override
  String get unspent => 'NIET UITGEGEVEN';

  @override
  String get scanQrCode => 'QR-code scannen';

  @override
  String get importFile => 'Bestand importeren';

  @override
  String get confirmImport => 'Import bevestigen';

  @override
  String get openBitcoinApp => 'Bitcoin-app openen';

  @override
  String get addWallet => 'Rekening toevoegen';

  @override
  String get recoveryPhrase => 'Herstelzin';

  @override
  String get qrError => 'QR-fout';

  @override
  String get satVb => 'sat/vB';

  @override
  String get method => 'Methode';

  @override
  String get payout => 'Uitbetaling';

  @override
  String get maxSlippage => 'Max. slippage';

  @override
  String get tapToRetry => 'Tik om opnieuw te proberen';

  @override
  String get resolved => 'Afgehandeld';

  @override
  String get bid => 'Bied';

  @override
  String get ask => 'Laat';

  @override
  String feeAmountSats(String fee) {
    return '$fee sats';
  }

  @override
  String errorMessage(String err) {
    return 'Fout: $err';
  }

  @override
  String get ledgerBitcoinAppNotOpenMessage =>
      'Je Ledger is verbonden, maar de Bitcoin-app is nog niet open.\\n\\nOpen de Bitcoin-app op je Ledger en tik dan op Opnieuw.';

  @override
  String get selectWalletType => 'Kies type wallet';

  @override
  String get chooseDeviceForXpub =>
      'Kies het apparaat dat deze xpub heeft gemaakt';

  @override
  String connectViaBluetooth(String device) {
    return 'Verbinden met $device via Bluetooth';
  }

  @override
  String get scanBitcoinAddressQr => 'Scan de QR-code van een Bitcoin-adres';

  @override
  String get findBitcoinAddressToTrack =>
      'Zoek het Bitcoin-adres dat je wilt volgen.';

  @override
  String get tapToScanQrCode => 'Tik hieronder om de QR-code te scannen.';

  @override
  String get pasteBitcoinAddressFromClipboard =>
      'Plak een Bitcoin-adres van het klembord';

  @override
  String get searchPredictions => 'Zoek voorspellingen...';

  @override
  String get labelOptional => 'Label (optioneel)';

  @override
  String get bluetooth => 'Bluetooth';

  @override
  String get connectJade => 'Jade verbinden';

  @override
  String get connectLedger => 'Ledger verbinden';

  @override
  String get target => 'Doel';

  @override
  String get attention => 'Let op';

  @override
  String get sdCard => 'SD-kaart';

  @override
  String get utxoDust => 'Stof';

  @override
  String get coinMapAgeTitle => 'Leeftijd';

  @override
  String get coinMapAgeDay => 'Minder dan een dag';

  @override
  String get coinMapAgeMonth => 'Minder dan een maand';

  @override
  String get coinMapAgeYear => 'Minder dan een jaar';

  @override
  String get coinMapAgeOlder => 'Meer dan een jaar';

  @override
  String coinMapDustLegend(String sats) {
    return 'Stof onder $sats sats';
  }

  @override
  String get coinMapDustCoins => 'Stofmunten';

  @override
  String get coinMapSmallCoins => 'Kleinere munten';

  @override
  String coinMapAgeShortHours(int count) {
    return '${count}u';
  }

  @override
  String coinMapAgeShortDays(int count) {
    return '${count}d';
  }

  @override
  String coinMapAgeShortMonths(int count) {
    return '${count}mnd';
  }

  @override
  String coinMapAgeShortYears(int count) {
    return '${count}j';
  }

  @override
  String get pinsDoNotMatchRetry =>
      'Dat kwam niet overeen. Voer hem opnieuw in.';

  @override
  String get referrerFriendInvitedYou => 'Een vriend heeft je uitgenodigd';

  @override
  String accountInviteMoreForRate(int count, String rate) {
    return 'Nodig nog $count vrienden uit om $rate% te verdienen';
  }

  @override
  String get restoreReconnectDeviceRow => 'Verbind je apparaat opnieuw';

  @override
  String get restoreAddAddressAgainRow => 'Voeg het adres opnieuw toe';

  @override
  String get restoreImportWalletAgainRow => 'Importeer de wallet opnieuw';

  @override
  String removeWalletTitle(String name) {
    return '$name van deze telefoon verwijderen?';
  }

  @override
  String get removeWalletHardwareBody =>
      'Je bitcoin blijft op je apparaat. Je kunt hem altijd opnieuw toevoegen.';

  @override
  String get removeWalletViewOnlyBody =>
      'Kute toont deze wallet niet meer. Er wordt niets uitgegeven of verplaatst.';

  @override
  String get removeWalletTrackedBody =>
      'Kute volgt dit adres niet meer. Er wordt niets uitgegeven of verplaatst.';

  @override
  String get removeWalletHotBody =>
      'Je krijgt hem alleen terug met de herstelzin. Zorg dat je die hebt opgeschreven.';

  @override
  String get removeWalletPasskeyBody =>
      'Je kunt hem later weer toevoegen met het account waarmee je hem hebt aangemaakt.';

  @override
  String get removeWalletAction => 'Verwijderen';

  @override
  String get forgotPinTitle => 'PIN vergeten?';

  @override
  String get forgotPinBody =>
      'Voeg hem opnieuw toe met je passkey of je 12 woorden.';

  @override
  String get forgotPinAction => 'Verwijderen en opnieuw beginnen';

  @override
  String get walletTypeHardware => 'Hardware wallet';

  @override
  String get walletTypeViewOnly => 'Alleen bekijken';

  @override
  String get walletTypeTracked => 'Gevolgd adres';

  @override
  String get walletTypeBitcoin => 'Bitcoin-wallet';

  @override
  String get walletTypeKute => 'Kute-wallet';

  @override
  String get walletPublicKey => 'Publieke sleutel wallet';

  @override
  String get walletPublicKeyShowFull => 'Volledige sleutel tonen';

  @override
  String get sparkRecoveryNote =>
      'Spark is een snelle laag bovenop Bitcoin waar Kute je saldo bewaart. Alleen jij hebt er controle over. Een gewone Bitcoin-wallet toont dit saldo niet met deze woorden. Herstel ze in een wallet die Spark ondersteunt, zoals Kute, Wallet of Satoshi of Glow van Breez.';

  @override
  String get walletsNeverShareWordsPlain =>
      'Deel deze woorden nooit. Wie ze heeft, kan alles uit deze wallet halen.';

  @override
  String get viewOnlyWalletTitle => 'Wallet alleen bekijken';

  @override
  String get seedWordsViewOnlyNote =>
      'Deze wallet is alleen te bekijken. De sleutels staan niet op deze telefoon, dus er is geen herstelzin om te tonen.';

  @override
  String get exportCollectingActivity => 'Je activiteit verzamelen';

  @override
  String get exportBuildingReport => 'Je rapport maken';

  @override
  String get exportFormatPdf => 'PDF';

  @override
  String get exportFormatCsv => 'CSV';

  @override
  String get settingsAdvancedSubtitle => 'Supportinfo en technische opties';

  @override
  String get settingsServerDefault => 'Standaard';

  @override
  String get settingsServerCustom => 'Aangepast';

  @override
  String get settingsServerCustomSubtitle => 'Je eigen server';

  @override
  String get settingsMoreServers => 'Meer servers';

  @override
  String get settingsServerAddress => 'Serveradres';

  @override
  String get settingsServerAddressExample =>
      'Bijvoorbeeld electrum.example.com:50002';

  @override
  String get settingsServerFormatError =>
      'Voer een serveradres in zoals electrum.example.com:50002 of een https-adres.';

  @override
  String get importScanQrDescription => 'Scan de QR-code op je apparaat';

  @override
  String get importFileDescription =>
      'Laad het bestand dat je apparaat heeft geëxporteerd';

  @override
  String get importPasteDescription => 'Plak de sleutel hier';

  @override
  String get importPasteHint => 'Plak de publieke sleutel van je apparaat';

  @override
  String get importKeyLooksGood => 'Ziet er goed uit';

  @override
  String get importCustomPath => 'Aangepast';

  @override
  String get importWhereIsQr => 'Waar vind ik de QR-code?';

  @override
  String get scannerKeepInFrame => 'Houd de code in beeld';

  @override
  String get trackAddressPasteHint => 'Plak een Bitcoin-adres';

  @override
  String get trackAddressWatchOnlyNote =>
      'Je kunt dit adres volgen, maar er niet vanaf versturen.';

  @override
  String get trackAddressHeroTitle => 'Volg een Bitcoin-adres';

  @override
  String get trackAddressHeroSubtitle =>
      'Zie het saldo en de activiteit in Kute.';

  @override
  String get settingsBackupAndRecovery => 'Back-up en herstel';

  @override
  String get settingsBackupAndRecoverySubtitle => 'Bekijk je herstelzin';

  @override
  String get recoveryPhraseCopied =>
      'Herstelzin gekopieerd. Het klembord wordt over 60 seconden gewist.';

  @override
  String recoveryPhraseLoadFailed(String walletName) {
    return 'Kan de herstelzin voor $walletName niet tonen. Probeer het opnieuw.';
  }

  @override
  String get recoveryPhraseLoadFailedGeneric =>
      'Kan je herstelzin niet laden. Probeer het opnieuw.';

  @override
  String get enterPinToViewRecoveryPhrase =>
      'Voer je PIN in om de herstelzin te bekijken';

  @override
  String get recoveryPhraseInvalid =>
      'Deze woorden vormen geen geldige herstelzin. Controleer elk woord en probeer het opnieuw.';

  @override
  String get recoverWithRecoveryPhrase =>
      'Voer je herstelzin in om je wallet terug te halen.';

  @override
  String get recoveryPhraseSectionLabel => 'Herstelzin';

  @override
  String get recoverChoicePasskeyLookupFailed =>
      'Je wallet is niet gevonden. Probeer het opnieuw of log in met je 12 woorden.';

  @override
  String get recoverChoicePasskeyRestoreFailed =>
      'Die wallet kon niet worden geopend. Probeer het opnieuw of log in met je 12 woorden.';

  @override
  String get recoverChoiceNoPasskeyWallet =>
      'Geen wallet gevonden. Log in met je 12 woorden.';

  @override
  String passkeyChoiceTitle(String method) {
    return 'Ontgrendelen met $method';
  }

  @override
  String get passkeyChoiceTitleNoBiometrics => 'Stel je wallet in';

  @override
  String passkeyChoiceSubtitle(String method) {
    return 'Kute beschermt je wallet met $method. Je hoeft niets op te schrijven.';
  }

  @override
  String passkeyChoiceToggle(String method) {
    return '$method gebruiken';
  }

  @override
  String passkeyChoiceFooter(String account) {
    return 'Je login wordt opgeslagen bij je $account. Houd dat account en je komt ook op een nieuwe telefoon weer binnen.';
  }

  @override
  String get passkeyChoiceAppleAccount => 'Apple-account';

  @override
  String get passkeyChoiceGoogleAccount => 'Google-account';

  @override
  String get passkeyChoiceCancelled =>
      'Instellen geannuleerd. Er is niets aangemaakt.';

  @override
  String get passkeyBackupSyncing => 'Je back-up wordt gesynchroniseerd…';

  @override
  String get passkeyFinishBackupTitle => 'Rond het opslaan van deze wallet af';

  @override
  String get passkeyFinishBackupSubtitle =>
      'Slaat de naam op, nooit je sleutels';

  @override
  String get passkeyFinishBackupBody =>
      'Bevestig met je passkey om de naam van deze wallet op te slaan, zodat een nieuwe telefoon hem vindt. Je sleutels worden nooit gedeeld.';

  @override
  String get passkeyFinishBackupFailed =>
      'De naam van deze wallet kon niet worden opgeslagen. Controleer je verbinding en probeer het opnieuw.';

  @override
  String get passkeyCreateNewTitle => 'Geen passkey gevonden';

  @override
  String passkeyCreateNewBody(String method) {
    return 'Er is niets aangemaakt. In plaats daarvan een nieuwe passkey voor deze wallet maken met $method?';
  }

  @override
  String get passkeyCreateNewAction => 'Nieuwe passkey maken';

  @override
  String passkeyChoiceFallbackWords(String method) {
    return 'Kan $method niet instellen. Je wallet is in plaats daarvan met herstelwoorden aangemaakt.';
  }

  @override
  String get biometricFaceId => 'Face ID';

  @override
  String get biometricTouchId => 'Touch ID';

  @override
  String get biometricFingerprint => 'vingerafdruk';

  @override
  String get biometricFaceUnlock => 'gezichtsontgrendeling';

  @override
  String get confirmationAddressTracked => 'Adres toegevoegd';

  @override
  String get errorCopyCreateWallet =>
      'Kan je wallet niet aanmaken. Probeer het opnieuw.';

  @override
  String get errorCopySetPin => 'Kan je PIN niet opslaan. Probeer het opnieuw.';

  @override
  String get errorCopyUnlock =>
      'Kan Kute niet ontgrendelen. Probeer het opnieuw.';

  @override
  String get errorCopyRecoverWallet =>
      'Kan deze wallet niet herstellen. Controleer de woorden en probeer het opnieuw.';

  @override
  String get errorCopyImportWallet =>
      'Kan deze wallet niet toevoegen. Probeer het opnieuw.';

  @override
  String get errorCopyTrackAddress =>
      'Kan dit adres niet toevoegen. Probeer het opnieuw.';

  @override
  String get errorCopyReadFile =>
      'Kan dat bestand niet lezen. Probeer het opnieuw.';

  @override
  String get errorCopyExport =>
      'Kan je rapport niet maken. Probeer het opnieuw.';

  @override
  String get errorCopyChangePin =>
      'Kan je PIN niet bijwerken. Probeer het opnieuw.';

  @override
  String get restoreWriteFailedPlain =>
      'Kute kon deze wallet niet op deze telefoon opslaan. Er is niets verwijderd. Probeer het opnieuw.';

  @override
  String get swapRouteTemporarilyUnavailable =>
      'Deze route is tijdelijk niet beschikbaar. Probeer het later opnieuw.';

  @override
  String get pleaseSetUpPINFirst => 'Stel eerst je PIN in';

  @override
  String connectingToDevice(String device) {
    return 'Verbinden met $device...';
  }

  @override
  String get failedToRetrieveWalletData => 'Walletgegevens ophalen mislukt.';

  @override
  String get enterPINOnJadeDevice => 'Voer je PIN in op de Jade...';

  @override
  String get orderCancelled => 'Order geannuleerd';

  @override
  String get cannotSellTokenUnavailable =>
      'Kan niet verkopen: token-ID niet beschikbaar';

  @override
  String soldShares(String shares, String outcome) {
    return '$shares aandelen van $outcome verkocht';
  }

  @override
  String get loadingAccount => 'Je account laden...';

  @override
  String get outcomeNotAvailable =>
      'Deze uitkomst is nog niet beschikbaar om te handelen.';

  @override
  String orderPlaced(String shares, String outcome) {
    return 'Order geplaatst: $shares aandelen van $outcome';
  }

  @override
  String get tradingUnavailableRegion =>
      'Handelen is beperkt in de regio waar je internetverbinding lijkt te zijn. Ben je daar niet? Controleer je VPN-instellingen.';

  @override
  String get ohlcOpen => 'Open: ';

  @override
  String get ohlcHigh => 'Hoog: ';

  @override
  String get ohlcLow => 'Laag: ';

  @override
  String get ohlcClose => 'Slot: ';

  @override
  String get ok => 'OK';

  @override
  String get betaSurveyTitle => 'Vertel iets over jezelf';

  @override
  String get betaSurveySubtitle =>
      'Zo kunnen we Kute afstemmen op mensen zoals jij. Helemaal optioneel.';

  @override
  String get betaSurveyGender => 'GESLACHT';

  @override
  String get betaSurveyMale => 'Man';

  @override
  String get betaSurveyFemale => 'Vrouw';

  @override
  String get betaSurveyAge => 'LEEFTIJD';

  @override
  String get betaSurveyContinue => 'Doorgaan';

  @override
  String get betaSurveySkip => 'Deze stap overslaan';

  @override
  String cashAppMinPerOrder(String amount) {
    return 'Het minimum is $amount per order.';
  }

  @override
  String cashAppMaxPerOrder(String amount) {
    return 'Het maximum is $amount per order.';
  }

  @override
  String get cashAppWaitingPayment => 'Wacht op je betaling';

  @override
  String get cashAppScanInvoice =>
      'Of scan de factuur met een Lightning-wallet.';

  @override
  String get cashAppCopyInvoice => 'Factuur kopiëren';

  @override
  String get cashAppInvoiceCopied => 'Factuur gekopieerd';

  @override
  String get cashAppWaitingForApp => 'Wacht op Cash App';

  @override
  String get cashAppOpenAgain => 'Cash App opnieuw openen';

  @override
  String get cashAppRefundNote =>
      'Heb je al betaald? Dan wordt het bedrag terugbetaald.';

  @override
  String get cashAppPaymentWindowEnded => 'Betaaltermijn verlopen';

  @override
  String get cashAppPaymentWindowEndedChecking =>
      'Betaaltermijn verlopen. Eindstatus wordt gecontroleerd.';

  @override
  String get cashAppCheckStatus => 'Status controleren';

  @override
  String get cashAppCreateNewPurchase => 'Nieuwe aankoop maken';

  @override
  String get cashAppPreviousPurchaseTracked =>
      'De vorige aankoop blijft in Activiteit staan. Een al verstuurde betaling wordt nog steeds gevolgd.';

  @override
  String get cashAppCancelPurchase => 'Aankoop annuleren';

  @override
  String get cashAppCancelPurchaseTitle => 'Deze aankoop annuleren?';

  @override
  String get cashAppCancelPurchaseBody =>
      'De factuur wordt uit Activiteit verwijderd en er wordt niets meer van verwacht. Annuleer alleen als je de betaling in Cash App nog niet hebt verstuurd. Een al verstuurde betaling komt nog steeds aan.';

  @override
  String get cashAppKeepPurchase => 'Behouden';

  @override
  String get cashAppPurchaseCancelled => 'Aankoop geannuleerd';

  @override
  String get cashAppInvoice => 'Cash App-factuur';

  @override
  String get cashAppBitcoinPurchased => 'Bitcoin gekocht';

  @override
  String get cashAppDollarsPurchased => 'Dollars gekocht';

  @override
  String coldWalletAddressUnavailable(String name) {
    return 'Kan geen ontvangstadres voor $name krijgen. Probeer het opnieuw.';
  }

  @override
  String get openCashApp => 'Cash App openen';

  @override
  String get purchaseProcessing => 'Je aankoop wordt verwerkt...';

  @override
  String get purchaseFailed => 'Aankoop mislukt';

  @override
  String get tryAgain => 'Opnieuw proberen';

  @override
  String get shareLink => 'Delen';

  @override
  String get deletePayLink => 'Verwijderen';

  @override
  String get receiveInto => 'Ontvangen op';

  @override
  String get receiveScanOrShareSubtitle =>
      'Scan of deel deze code om betaald te krijgen.';

  @override
  String get receiveSyncingWalletCaption =>
      'Je wallet synchroniseert. Het adres verschijnt zo.';

  @override
  String get receiveBeneficiary => 'Begunstigde';

  @override
  String get receiveFailedToGetRate => 'Koers ophalen mislukt';

  @override
  String get receiveNetworkErrorTapToRetry =>
      'Netwerkfout. Tik om opnieuw te proberen.';

  @override
  String get receiveUsdcWalletNotReady =>
      'Je Voorspellingen-rekening wordt nog ingesteld. Probeer het zo opnieuw.';

  @override
  String get receiveConnectionFailed => 'Verbinding mislukt.';

  @override
  String get receiveAuthenticationFailed => 'Verificatie mislukt.';

  @override
  String get receiveFailedToVerifyAddressOnJade =>
      'Adres verifiëren op Jade mislukt.';

  @override
  String get receivePickANewHandle =>
      'Kies een nieuwe naam waarmee mensen je betalen.';

  @override
  String get receiveQrFormatUnified => 'Gecombineerd';

  @override
  String get receiveQrFormatBitcoinOnly => 'Alleen Bitcoin';

  @override
  String get receiveQrFormatLightningOnly => 'Alleen Lightning';

  @override
  String get receiveQrCodeLabel => 'QR-code';

  @override
  String get receiveCopyAndPaste => 'Kopiëren en plakken';

  @override
  String get receiveSigningCancelledOrFailed =>
      'Ondertekenen geannuleerd of mislukt.';

  @override
  String get receiveVerifyDetailsMatchDevice =>
      'Controleer of deze gegevens overeenkomen met wat je apparaat toont.';

  @override
  String receiveSendingBitcoinTo(String amount, String unit, String address) {
    return '$amount $unit Bitcoin versturen naar $address';
  }

  @override
  String get receiveUsingQrPinUnlockJade =>
      'QR-PIN? Ontgrendel je Jade eerst hier';

  @override
  String get receiveConnecting => 'Verbinden...';

  @override
  String get receiveVerifyOnJadeScreenBeforeConfirming =>
      'Controleer het adres en bedrag op het scherm van je Jade voordat je bevestigt.';

  @override
  String get receiveVerifyOnLedgerScreenBeforeConfirming =>
      'Controleer het adres en bedrag op het scherm van je Ledger voordat je bevestigt.';

  @override
  String get receiveWithdrawalNoBalance =>
      'Dit opnameverzoek heeft geen beschikbaar saldo.';

  @override
  String get receiveLightningWithdrawal => 'Lightning-opname';

  @override
  String get receiveWithdrawalLinkAlreadyUsed =>
      'Deze opnamelink is al gebruikt.';

  @override
  String get receiveWithdrawalLinkExpired => 'Deze opnamelink is verlopen.';

  @override
  String get receiveWithdrawalServiceUnreachable =>
      'Kan de opnamedienst niet bereiken. Controleer je verbinding en probeer het opnieuw.';

  @override
  String get receiveNoQrCodeFoundInImage =>
      'Geen QR-code gevonden in die afbeelding.';

  @override
  String get receiveCameraUnavailable => 'Camera niet beschikbaar';

  @override
  String get receiveProcessing => 'Verwerken...';

  @override
  String get receiveGallery => 'Galerij';

  @override
  String get walletsSpendingAccountSection => 'Bestedingsrekening';

  @override
  String get walletsHardwareWalletsSection => 'Hardware wallets';

  @override
  String get walletsWatchAnAddressSection => 'Een adres volgen';

  @override
  String get walletsBank => 'Bank';

  @override
  String get walletsBankConnectionsComingSoon => 'Bankkoppelingen. Binnenkort.';

  @override
  String get walletsExchange => 'Exchange';

  @override
  String get walletsExchangeImportComingSoon => 'Exchange-import. Binnenkort.';

  @override
  String get walletsWalletConnect => 'WalletConnect';

  @override
  String get walletsWalletConnectComingSoon => 'WalletConnect. Binnenkort.';

  @override
  String get walletsNostrWalletConnect => 'Nostr Wallet Connect';

  @override
  String get walletsNostrWalletConnectComingSoon =>
      'Nostr Wallet Connect. Binnenkort.';

  @override
  String get walletsSoon => 'Binnenkort';

  @override
  String walletsCouldntConnectToDevice(String device) {
    return 'We konden geen verbinding maken met je $device.';
  }

  @override
  String get walletsConnectionFailed => 'Verbinding mislukt';

  @override
  String get walletsAuthenticationFailed => 'Verificatie mislukt';

  @override
  String get walletsJadeUnlockExportXpub =>
      'Ontgrendel je Jade en ga naar Options > Wallet > Export Xpub.';

  @override
  String get walletsUsingQrPinUnlockJade =>
      'QR-PIN? Ontgrendel je Jade eerst hier';

  @override
  String get walletsJadeQrAppearScan =>
      'Er verschijnt een QR-code op het scherm van de Jade. Tik hieronder om die te scannen.';

  @override
  String walletsNavigateExportXpubQr(String device) {
    return 'Ga op je $device naar Export Xpub en toon de QR-code.';
  }

  @override
  String get walletsTapToScanQrFromDevice =>
      'Tik hieronder om de QR-code van je apparaat te scannen.';

  @override
  String get walletsTurnOnJadeBluetoothEnabled =>
      'Zet je Jade aan en zorg dat Bluetooth aan staat.';

  @override
  String get walletsTapConnectEnterPinJade =>
      'Tik hieronder om te verbinden. Voer je PIN in als de Jade erom vraagt.';

  @override
  String get walletsCloseLedgerLiveCompletely =>
      'Sluit Ledger Live volledig af op je computer en telefoon.';

  @override
  String get walletsTurnOnUnlockLedger =>
      'Zet je Ledger aan en ontgrendel hem.';

  @override
  String get walletsAdvanced => 'Geavanceerd';

  @override
  String get walletsAddressType => 'Adrestype';

  @override
  String get walletsAddressTypeHelper =>
      'De meeste moderne wallets gebruiken Native SegWit. Wijzig dit alleen als je apparaat dat aangeeft.';

  @override
  String get walletsDerivationPath => 'Afleidingspad';

  @override
  String get walletsUsingCustomPathWarning =>
      'Aangepast pad in gebruik. Zorg dat het overeenkomt met je hardware wallet.';

  @override
  String get walletsConnect => 'Verbinden';

  @override
  String get walletsImportXpubExplainer =>
      'Verbind je apparaat om de publieke sleutel te importeren. Kute kan saldi tonen en geld ontvangen, terwijl je sleutels op het apparaat blijven.';

  @override
  String get walletsInvalidKeyHint =>
      'Dit lijkt nog geen geldige publieke sleutel';

  @override
  String get walletsInvalidAddressHint =>
      'Dit lijkt nog geen geldig Bitcoin-adres';

  @override
  String get walletsOtherWaysToImport => 'Andere manieren om te importeren';

  @override
  String get walletsFixTurnOnJadeUnlockPin =>
      'Zet je Jade aan en ontgrendel hem met je PIN.';

  @override
  String get walletsFixBluetoothOnBothDevices =>
      'Zorg dat Bluetooth op beide apparaten aan staat.';

  @override
  String get walletsFixKeepJadeClose => 'Houd de Jade dicht bij je telefoon.';

  @override
  String get walletsFixCloseLedgerLive =>
      'Sluit Ledger Live op je computer en telefoon.';

  @override
  String get walletsFixUnlockLedgerOpenBitcoinApp =>
      'Ontgrendel je Ledger en open de Bitcoin-app.';

  @override
  String get walletsTryAgain => 'Opnieuw proberen';

  @override
  String get walletsSupportedModels => 'Ondersteunde modellen';

  @override
  String walletsExportWalletToFile(String device) {
    return 'Exporteer je wallet op je $device naar een bestand (SD-kaart of opslag).';
  }

  @override
  String get walletsTapToImportFile =>
      'Tik hieronder om het bestand te importeren.';

  @override
  String get walletsTrackedAddress => 'Gevolgd adres';

  @override
  String get walletsNoRecoveryPhraseStored =>
      'Geen herstelzin opgeslagen voor deze wallet.';

  @override
  String get walletsNoAddressStored =>
      'Geen adres opgeslagen voor deze wallet.';

  @override
  String get walletsSafeToShareViewOnly =>
      'Veilig om te delen. Wie dit heeft, kan het saldo en de geschiedenis van deze wallet zien, maar niets uitgeven.';

  @override
  String get walletsNoXpubStored => 'Geen xpub opgeslagen voor deze wallet.';

  @override
  String get walletsXpubSafeToShare =>
      'Veilig om te delen met watch-only apps. Geeft geen toegang om uit te geven.';

  @override
  String get accountName => 'Accountnaam';

  @override
  String get walletsCheckingYourDevice => 'Je apparaat controleren…';

  @override
  String get walletsNotAvailableOnDevice => 'Niet beschikbaar op dit apparaat.';

  @override
  String get walletsNoRecoveryPhraseToManage =>
      'Geen herstelzin om te beheren.';

  @override
  String get walletsWriteDown12WordsInstead =>
      'Je schrijft in plaats daarvan een herstelzin van 12 woorden op.';

  @override
  String get walletsShown12WordsWarning =>
      'Je krijgt een herstelzin van 12 woorden te zien. Wie die heeft, heeft toegang tot je wallet. Schrijf hem op een veilige plek op.';

  @override
  String walletsShareCodeEarnDescription(String rate) {
    return 'Deel je code en verdien tot $rate van wat Kute verdient aan vrienden die je uitnodigt.';
  }

  @override
  String get walletsShareCodeEarnDescriptionNoRate =>
      'Deel je code en verdien een deel van wat Kute verdient aan vrienden die je uitnodigt.';

  @override
  String walletsShareTextWithLink(String link, String discount) {
    return 'Ik gebruik Kute. Doe mee via mijn link en krijg $discount korting op Kute-kosten: $link';
  }

  @override
  String walletsShareTextWithLinkNoDiscount(String link) {
    return 'Ik gebruik Kute. Doe mee via mijn link: $link';
  }

  @override
  String walletsShareTextWithCodeNoDiscount(String code) {
    return 'Ik gebruik Kute. Doe mee met mijn code $code.';
  }

  @override
  String walletsShareTextWithCode(String code, String discount) {
    return 'Ik gebruik Kute. Doe mee met mijn code $code en krijg $discount korting op Kute-kosten.';
  }

  @override
  String walletsConfirmFriendInvite(String discount) {
    return 'Bevestig de uitnodiging van je vriend en krijg $discount korting op Kute-kosten.';
  }

  @override
  String get walletsConfirmFriendInviteNoDiscount =>
      'Bevestig de uitnodiging van je vriend.';

  @override
  String walletsEnterFriendCodeDescription(String discount) {
    return 'Heeft een vriend je uitgenodigd? Voer zijn of haar code in en krijg $discount korting op Kute-kosten.';
  }

  @override
  String get walletsEnterFriendCodeDescriptionNoDiscount =>
      'Heeft een vriend je uitgenodigd? Voer zijn of haar code in.';

  @override
  String get accountInviteFriendsEarnShare =>
      'Nodig vrienden uit en verdien een deel van wat Kute aan hen verdient.';

  @override
  String get accountCouldntLoadEarnData =>
      'Kan je Verdienen-gegevens niet laden';

  @override
  String get accountTryAgain => 'Opnieuw proberen';

  @override
  String get accountCopyLink => 'Link kopiëren';

  @override
  String get accountLinkCopied => 'Link gekopieerd';

  @override
  String get accountCodeCopied => 'Code gekopieerd';

  @override
  String accountShareTextWithLink(String link, String discount) {
    return 'Ik gebruik Kute. Doe mee via mijn link en krijg $discount korting op Kute-kosten: $link';
  }

  @override
  String accountShareTextWithCode(String code, String discount) {
    return 'Ik gebruik Kute. Doe mee met mijn code $code en krijg $discount korting op Kute-kosten.';
  }

  @override
  String get accountPendingPayout => 'Uitbetaling in behandeling';

  @override
  String get accountPaidToDate => 'Tot nu toe betaald';

  @override
  String get accountEarnings => 'Verdiensten';

  @override
  String get accountNotEnoughDataYet => 'Nog niet genoeg gegevens';

  @override
  String accountDaysAbbrev(int days) {
    return '${days}d';
  }

  @override
  String accountRuleEarningsStep(String rate, int count) {
    return '$rate bij $count vrienden';
  }

  @override
  String accountRuleFriendDiscount(String discount) {
    return 'Vrienden krijgen $discount korting op Kute-kosten zolang ze bij jou horen.';
  }

  @override
  String referralHeroTitle(String rate) {
    return 'Verdien $rate van de kosten van je vrienden';
  }

  @override
  String referralHeroLine(String discount) {
    return 'Zij krijgen $discount korting op Kute-kosten';
  }

  @override
  String get referralShareInvite => 'Uitnodiging delen';

  @override
  String get referralFriendsJoined => 'Aangemelde vrienden';

  @override
  String get referralYourRate => 'Jouw percentage';

  @override
  String get referralTopRate => 'Je zit op het hoogste percentage';

  @override
  String referralTierFriends(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vrienden',
      one: '1 vriend',
    );
    return '$_temp0';
  }

  @override
  String get referralStepShare => 'Deel je link';

  @override
  String get referralStepShareLine => 'Stuur je link of code naar vrienden.';

  @override
  String get referralStepJoin => 'Ze melden zich aan en handelen';

  @override
  String referralStepEarn(String rate) {
    return 'Je verdient $rate van hun kosten';
  }

  @override
  String get accountPayments => 'Betalingen';

  @override
  String get accountYourFriends => 'Je vrienden';

  @override
  String accountUserNumber(int number) {
    return 'Gebruiker #$number';
  }

  @override
  String get accountGotAFriendsCode => 'Code van een vriend?';

  @override
  String accountEnterFriendCode(String discount) {
    return 'Voer hem in om je vriend te belonen en krijg $discount korting op Kute-kosten.';
  }

  @override
  String get accountEnterFriendCodeNoDiscount =>
      'Voer hem in om je vriend te belonen.';

  @override
  String get accountCodeHint => 'CODE';

  @override
  String get accountApplyCode => 'Code toepassen';

  @override
  String accountCodeApplied(String discount) {
    return 'Code toegepast. Je krijgt nu $discount korting op Kute-kosten.';
  }

  @override
  String get accountCodeAppliedNoDiscount => 'Code toegepast.';

  @override
  String get accountCodeDoesntExist => 'Die code bestaat niet.';

  @override
  String get accountFriendCodeAlreadySet =>
      'Je hebt al een vriendencode ingesteld.';

  @override
  String get accountCodeEntryClosed =>
      'Na 7 dagen kun je geen code meer invoeren.';

  @override
  String get accountCantUseOwnCode => 'Je kunt je eigen code niet gebruiken.';

  @override
  String get accountSomethingWentWrong =>
      'Er ging iets mis. Probeer het opnieuw.';

  @override
  String get accountFollowSystemTheme => 'Systeemthema volgen';

  @override
  String get accountThemeMatchesDevice => 'Thema volgt je apparaat';

  @override
  String get accountPreparingExport => 'Export voorbereiden...';

  @override
  String accountLoadingWallet(String walletName) {
    return '$walletName laden...';
  }

  @override
  String accountWalletNumber(int number) {
    return 'Wallet $number';
  }

  @override
  String get accountSats => 'Sats';

  @override
  String accountCouldntReachNode(String input) {
    return 'Kan $input niet bereiken. Controleer host en poort, of kies een vooraf ingestelde server.';
  }

  @override
  String get accountWallet => 'Wallet';

  @override
  String get accountHardwareWallets => 'Hardware wallets';

  @override
  String get accountWatchOnly => 'Watch-only';

  @override
  String get accountOpenPositions => 'Open posities';

  @override
  String get accountSpendableBalance => 'Besteedbaar saldo';

  @override
  String get betCouldNotLoadTopic =>
      'Kan dit onderwerp niet laden. Trek omlaag om het opnieuw te proberen.';

  @override
  String get betNoOpenMarketsInTopic =>
      'Nu geen open markten in dit onderwerp.';

  @override
  String betMinimumBetIs(String amount) {
    return 'Het minimum is $amount.';
  }

  @override
  String get betOrderTypeSpot => 'Spot';

  @override
  String get betOrderTypeLimit => 'Limiet';

  @override
  String get betLimitPrice => 'Limietprijs';

  @override
  String betMarketPrice(String price) {
    return 'Markt $price';
  }

  @override
  String get betLimitRestsOnBook =>
      'Kan direct worden uitgevoerd tegen jouw prijs of beter. Niet-uitgevoerde aandelen blijven in Open orders tot ze worden uitgevoerd of geannuleerd.';

  @override
  String betPlaceLimitCta(String price, String amount) {
    return 'Plaats $amount limiet op $price';
  }

  @override
  String betPredictSide(String side, String amount) {
    return 'Voorspel $side voor $amount';
  }

  @override
  String betPredictAmount(String amount) {
    return 'Voorspel voor $amount';
  }

  @override
  String get betPredictionPlaced => 'Voorspelling geplaatst';

  @override
  String get betCouldNotPlacePrediction => 'Kan voorspelling niet plaatsen';

  @override
  String get betFundsSafeRetryOrClose =>
      'Je geld is veilig. Probeer opnieuw of sluit. Er zit niets vast.';

  @override
  String get betPlacingOrder => 'Order plaatsen';

  @override
  String get betSendingBitcoin => 'Bitcoin versturen';

  @override
  String get betContactingPolymarket => 'Contact met Polymarket';

  @override
  String get betSwitchToSpendingWallet => 'Wissel naar je bestedingswallet';

  @override
  String get betAddSpendingWallet => 'Bestedingswallet toevoegen';

  @override
  String get betSigningOnlyCantPlaceOrders =>
      'Voorspellingen worden geplaatst vanuit je bestedingswallet. Je huidige rekening kan alleen ondertekenen en geen orders plaatsen.';

  @override
  String get betNeedSpendingWallet =>
      'Je hebt een bestedingswallet nodig om voorspellingen te plaatsen. Hardware-, watch-only en gevolgde rekeningen kunnen geen orders ondertekenen.';

  @override
  String get betSwitchWallet => 'Wallet wisselen';

  @override
  String get betCreateSpendingWallet => 'Bestedingswallet aanmaken';

  @override
  String betYesPrice(String price) {
    return 'Ja $price';
  }

  @override
  String betNoPrice(String price) {
    return 'Nee $price';
  }

  @override
  String get betPlacingOrderEllipsis => 'Order plaatsen...';

  @override
  String get betCurrentValue => 'Huidige waarde';

  @override
  String betPercentChance(String percent) {
    return '$percent% kans';
  }

  @override
  String get betShares => 'Aandelen';

  @override
  String get betInvested => 'Geïnvesteerd';

  @override
  String betEndsDate(String date) {
    return 'Eindigt $date';
  }

  @override
  String get betNoHistoryYet => 'Nog geen geschiedenis';

  @override
  String get betClosingConditions => 'Sluitingsvoorwaarden';

  @override
  String get betMarketCategory => 'Markt';

  @override
  String get betLiveUpper => 'LIVE';

  @override
  String get betVersus => 'vs';

  @override
  String get betEndsIn => 'Eindigt over';

  @override
  String get betYesChance => 'Kans op ja';

  @override
  String get betAwaitingLiquidity => 'Nog niet open';

  @override
  String get betNoPricesYet => 'Nog geen prijzen';

  @override
  String get betTapMarketToPredict => 'Tik op een markt om te voorspellen';

  @override
  String get betMarketsSuffix => 'markten';

  @override
  String get betNo => 'Nee';

  @override
  String get betDraw => 'Gelijkspel';

  @override
  String get bet24hVolume => '24u-volume';

  @override
  String get betTotalVolume => 'Totaal volume';

  @override
  String get betLiquidity => 'Liquiditeit';

  @override
  String get betMarketInfo => 'Marktinfo';

  @override
  String get betLivestream => 'Livestream';

  @override
  String get betAbout => 'Over';

  @override
  String get betResolution => 'Uitslag';

  @override
  String get betMarketCreated => 'Markt aangemaakt';

  @override
  String get betTradingIsOpen => 'Handel is open';

  @override
  String get betTradingActive => 'Handel actief';

  @override
  String get betBuyAndSellShares => 'Aandelen kopen en verkopen';

  @override
  String get betMarketCloses => 'Markt sluit';

  @override
  String get betDateTbd => 'Datum nog niet bekend';

  @override
  String get betWinnersPaid => 'Winnaars krijgen \$1,00 per aandeel';

  @override
  String get betGroupMoneyline => 'Winnaar';

  @override
  String get betGroupSpread => 'Handicap';

  @override
  String get betGroupTotals => 'Over/onder';

  @override
  String get betGroupProps => 'Overige voorspellingen';

  @override
  String get betGroupOther => 'Overig';

  @override
  String betLimitSellPlaced(String price) {
    return 'Limietverkoop ingediend op $price. Volg niet-uitgevoerde aandelen in Open orders.';
  }

  @override
  String get betPositionSold => 'Positie verkocht';

  @override
  String get betCouldNotSell => 'Kan niet verkopen';

  @override
  String get betSharesSafeRetryOrClose =>
      'Je aandelen zijn veilig. Probeer opnieuw of sluit. Er zit niets vast.';

  @override
  String get betSellAt => 'Verkopen voor';

  @override
  String betSharesCount(String count) {
    return '$count aandelen';
  }

  @override
  String betAvgNowPrice(String avg, String now) {
    return 'Gem. $avg  ·  Nu $now';
  }

  @override
  String get betSellingEllipsis => 'Verkopen...';

  @override
  String betPlaceLimitAtPrice(String price) {
    return 'Verkopen voor $price · limiet';
  }

  @override
  String get betPlaceLimit => 'Stel een limietprijs in';

  @override
  String get sellNow => 'Nu verkopen';

  @override
  String get betPositionCleared => 'Positie gewist';

  @override
  String get predictDustSellError =>
      'Niemand koopt deze uitkomst nog. De prijs is feitelijk \$0, dus deze aandelen kunnen niet worden verkocht. Zodra de markt is afgehandeld, kun je de positie wissen.';

  @override
  String get betAlreadyClaimedRefreshing => 'Al geclaimd. Vernieuwen…';

  @override
  String get betClaimNothingHeld =>
      'Al verkocht of geclaimd. Er valt op deze voorspelling niets meer te claimen.';

  @override
  String betClaimResultRecording(String amount) {
    return 'Polymarket legt deze uitslag nog vast. Je $amount is over een paar minuten te claimen.';
  }

  @override
  String get betNoPayout => 'Geen uitbetaling';

  @override
  String betClaimAmount(String amount) {
    return '$amount claimen';
  }

  @override
  String get betClearPosition => 'Positie wissen';

  @override
  String get betOpenOrders => 'Open orders';

  @override
  String get betLoadingEllipsis => 'Laden…';

  @override
  String get betNoRestingOrders =>
      'Geen openstaande orders.\nLimietorders die je plaatst, verschijnen hier.';

  @override
  String get betCouldNotCancel => 'Kan niet annuleren. Probeer het opnieuw.';

  @override
  String get betBuyUpper => 'KOPEN';

  @override
  String get betSellUpper => 'VERKOPEN';

  @override
  String get betOrder => 'Order';

  @override
  String get betLimitPending => 'Limiet · in behandeling';

  @override
  String betExecutesAt(String price) {
    return 'Wordt uitgevoerd op $price';
  }

  @override
  String betBuysWhenPriceDrops(String price) {
    return 'Koopt als de prijs daalt naar $price';
  }

  @override
  String betBuysWhenPriceReaches(String price) {
    return 'Koopt als de prijs $price bereikt';
  }

  @override
  String betSellsWhenPriceRises(String price) {
    return 'Verkoopt als de prijs stijgt naar $price';
  }

  @override
  String betSellsWhenPriceReaches(String price) {
    return 'Verkoopt als de prijs $price bereikt';
  }

  @override
  String betBuySharesCost(String count, String cost) {
    return 'Koop $count aandelen · $cost';
  }

  @override
  String betSellSharesCost(String count, String cost) {
    return 'Verkoop $count aandelen · $cost';
  }

  @override
  String betPercentFilled(String percent) {
    return '$percent% uitgevoerd, gedeeltelijk gematcht';
  }

  @override
  String get betRestingBuyNote =>
      'Staat in het orderboek. Verschijnt pas in je posities als de order is uitgevoerd.';

  @override
  String get betRestingSellNote =>
      'Staat in het orderboek. Je aandelen blijven vastgehouden tot de order is uitgevoerd.';

  @override
  String get betRoutingToBitcoinWallet => 'Naar je Bitcoin-wallet sturen…';

  @override
  String betEndsCountdown(String time) {
    return 'EINDIGT $time';
  }

  @override
  String get depositToPickerTitle => 'Storten op';

  @override
  String get depositPickHowYouWantToPay => 'Kies hoe je wilt betalen.';

  @override
  String get homeNavConversionStarted => 'Omzetting gestart';

  @override
  String get sendBitcoinLightningOrSparkAddressHint =>
      'Bitcoin-, Lightning- of Spark-adres';

  @override
  String get sendAutoSwapFromBitcoin => 'Vanuit je Bitcoin';

  @override
  String get sendAddressNotIdentified => 'Adres niet herkend';

  @override
  String get sendChooseANetworkFromTheSheetToContinue =>
      'Kies een netwerk in het venster om door te gaan';

  @override
  String get sendOtherCrypto => 'Andere crypto';

  @override
  String sendFeeTimeTotal(String time, String total) {
    return '$time  ·  ₿$total';
  }

  @override
  String get sendWhereShouldTheMoneyLand => 'Waar moet het geld heen?';

  @override
  String get sendWalletChangedMidPrepare =>
      'De wallet is tijdens het voorbereiden gewijzigd. Tik op Opnieuw proberen om opnieuw op te bouwen met de huidige wallet.';

  @override
  String get sendAmountBelowNetworkMinimumOnChain =>
      'Dit bedrag is lager dan het netwerkminimum voor een on-chain transactie. Probeer een hoger bedrag of kies lagere kosten.';

  @override
  String get sendNotEnoughBalanceCoverFee =>
      'Niet genoeg saldo voor het bedrag plus de netwerkkosten. Verlaag het bedrag, of tik op 100% om alles te versturen.';

  @override
  String get sendFeeChangedTryAgain =>
      'De netwerkkosten zijn gewijzigd sinds je controle. Er is niets uit je wallet gegaan. Probeer opnieuw om het nieuwe bedrag te zien.';

  @override
  String get sendTheDestinationAddressIsInvalid =>
      'Het bestemmingsadres is ongeldig.';

  @override
  String get sendWalletCantSignLightningDestinationPicker =>
      'Deze wallet verstuurt on-chain Bitcoin. Wissel naar je bestedingswallet om met Lightning te betalen.';

  @override
  String get sendFromPickerTitle => 'Versturen vanaf';

  @override
  String get sendHowMuchBitcoin => 'Hoeveel Bitcoin?';

  @override
  String get sendHowMuch => 'Hoeveel?';

  @override
  String get sendWhereShouldItLand => 'Waar moet het heen?';

  @override
  String get sendReview => 'Controleren';

  @override
  String get sendConfirmTheDetails => 'Bevestig de gegevens.';

  @override
  String get sendSign => 'Ondertekenen';

  @override
  String get sendSignTheTransactionOnYourDevice =>
      'Onderteken de transactie op je apparaat.';

  @override
  String get sendCalculatingEllipsis => 'Berekenen…';

  @override
  String sendLiveQuoteProvider(String provider) {
    return 'Live offerte · $provider';
  }

  @override
  String sendLiveQuoteProviderWithFee(String provider, String fee) {
    return 'Live offerte · $provider · $fee kosten';
  }

  @override
  String sendAvailableBalanceSubtitle(String balance) {
    return 'Beschikbaar · $balance';
  }

  @override
  String get sendEstimatedTime => 'Geschatte tijd';

  @override
  String get sendNetworkSpeed => 'Netwerksnelheid';

  @override
  String sendNeedHaveBalance(String needed, String available) {
    return 'Nodig ₿$needed · beschikbaar ₿$available';
  }

  @override
  String get sendAmountTooSmallForOnChainSend =>
      'Bedrag te klein voor een on-chain verzending. Verhoog het bedrag.';

  @override
  String get sendAmountBelowNetworkMinimum =>
      'Bedrag ligt onder het netwerkminimum. Verhoog het bedrag.';

  @override
  String get sendDestinationAddressIsInvalid => 'Bestemmingsadres is ongeldig.';

  @override
  String sendFeeSatsWithFiat(String sats, String fiat) {
    return '$sats sats · $fiat';
  }

  @override
  String get sendRoutingFee => 'Routeringskosten';

  @override
  String get sendPaymentRequestOnlySupportsLightning =>
      'Dit betaalverzoek ondersteunt alleen Lightning. Wissel naar een wallet met Lightning om te betalen.';

  @override
  String get sendPasteBitcoinAddress => 'Bitcoin-adres plakken';

  @override
  String get sendPasteAddressOrLightning => 'Plak adres of @lightning';

  @override
  String get sendWalletCantSignLightningOtherNetwork =>
      'Deze wallet verstuurt on-chain Bitcoin. Wissel naar je bestedingswallet om met Lightning te betalen.';

  @override
  String get sendSendingEllipsis => 'Versturen…';

  @override
  String get sendFundsLeaveYourWalletImmediately =>
      'Het geld verlaat je wallet direct';

  @override
  String get sendBuildingUnsignedTransaction =>
      'Niet-ondertekende transactie opbouwen…';

  @override
  String get sendCouldntPrepareTheTransaction =>
      'Kan de transactie niet voorbereiden';

  @override
  String get sendUnknownError => 'Onbekende fout';

  @override
  String get sendSendFailed => 'Versturen mislukt';

  @override
  String get sendReadyToSend => 'Klaar om te versturen';

  @override
  String get sendSteps => 'Stappen';

  @override
  String get sendProgress => 'Voortgang';

  @override
  String get sendDontCloseTheAppWhileThisFinishes =>
      'Sluit de app niet terwijl dit wordt afgerond.';

  @override
  String get activityTracked => 'Gevolgd';

  @override
  String get activitySignerDevices => 'Ondertekenapparaten';

  @override
  String get activityNoAccountsMatchAction =>
      'Geen rekeningen passen bij deze actie.';

  @override
  String get activityUtxos => 'Munten';

  @override
  String get activityBitcoinWaiting => 'Bitcoin wacht';

  @override
  String get activityTapToAddToWallet => 'Tik om aan wallet toe te voegen';

  @override
  String get activityDepositWaiting => 'Storting wacht';

  @override
  String get activityTapToAddToBalance =>
      'Tik om hem aan je saldo toe te voegen';

  @override
  String get activityAddingToBalance => 'Wordt aan je saldo toegevoegd…';

  @override
  String depositStatusConfirming(String current) {
    return 'Bevestigen · $current van 3';
  }

  @override
  String get depositStatusWaitingFee => 'Wacht op lagere kosten';

  @override
  String get depositStatusFailed => 'Nog niet toegevoegd';

  @override
  String get depositAutoAfterConfirmations =>
      'Wordt automatisch bijgeschreven, vaak binnen een paar minuten en uiterlijk na 3 bevestigingen. Vanaf de eerste bevestiging kun je het misschien eerder ophalen, tegen een vergoeding.';

  @override
  String get activityClaimNowAvailable => 'Nu op te halen';

  @override
  String get depositReasonFeeHigh =>
      'De kosten om hem nu toe te voegen zijn ongewoon hoog. Hij wordt automatisch toegevoegd zodra ze dalen, of je claimt hem nu.';

  @override
  String get depositReasonFailed =>
      'Hij kon nog niet worden toegevoegd. Probeer het opnieuw.';

  @override
  String depositClaimNowFee(String fee) {
    return 'Nu claimen · $fee kosten';
  }

  @override
  String get depositFeeToClaimNow => 'Kosten om nu te claimen';

  @override
  String get depositWaitForLowerFee => 'Wachten op lagere kosten';

  @override
  String depositHomeWaiting(String amount) {
    return '$amount wacht om aan je saldo te worden toegevoegd';
  }

  @override
  String stepUpReasonClaimDeposit(String fee) {
    return 'Bevestig kosten tot $fee';
  }

  @override
  String get depositClaimFailedTitle => 'Je bitcoin kon niet worden toegevoegd';

  @override
  String get activityAddToWallet => 'Aan wallet toevoegen';

  @override
  String get activityArriving => 'Onderweg';

  @override
  String activityConfirmationsOfThree(String current) {
    return '$current van 3 bevestigingen';
  }

  @override
  String activityReadyAfterConfirmations(String current) {
    return '$current van 3 bevestigingen. Je bitcoin is bruikbaar bij de derde, vaak eerder.';
  }

  @override
  String get activityFeeLimit => 'Kostenlimiet';

  @override
  String activityUpToAmount(String amount) {
    return 'Tot $amount';
  }

  @override
  String get activityFeeQuotedWhenAdded => 'Bepaald bij toevoegen';

  @override
  String get activityBitcoinAdded => 'Bitcoin aan je wallet toegevoegd';

  @override
  String get activityBitcoinAddedPending =>
      'Het kan een paar minuten duren voordat het in je saldo staat.';

  @override
  String depositAddFeeAboveLimit(String amount) {
    return 'Deze bitcoin toevoegen kost $amount aan netwerkkosten, boven je limiet. Verhoog de limiet onder Geavanceerd en probeer het opnieuw.';
  }

  @override
  String get receiveMoreOptions => 'Meer opties';

  @override
  String get investingTrailingStop => 'Trailing stop';

  @override
  String get receiveCreateRequest => 'Verzoek maken';

  @override
  String get receiveSendUsdcOnPolygonAutoConvert =>
      'Stuur USDC op Polygon. Het wordt bij aankomst omgezet naar bitcoin.';

  @override
  String get receiveSendUsdcOnPolygon => 'Stuur USDC op Polygon.';

  @override
  String get receiveBridgedUsdcAccepted =>
      'Gebridgede USDC (USDC.e) wordt ook geaccepteerd.';

  @override
  String get activityChangeOutput => 'Wisselgeld';

  @override
  String get activityNetworkFee => 'Netwerkkosten';

  @override
  String get activityOtherOutputs => 'Overige';

  @override
  String get activityNeedsAttention => 'Vraagt aandacht';

  @override
  String get activityStatusCode => 'Statuscode';

  @override
  String get activityNoLongerTracked => 'Niet meer gevolgd';

  @override
  String get activityLegacyOrderNote =>
      'Kute ondersteunt deze provider niet meer, dus deze order wordt niet bijgewerkt. De details tonen de laatste status die Kute zag.';

  @override
  String get activityTrackExchange => 'Deze wissel volgen';

  @override
  String get activityViewOnBlockchain => 'Bekijk op de blockchain';

  @override
  String get searchIdlePrompt => 'Zoek transacties, Voorspellingen en Beleggen';

  @override
  String get searchInvestingMarket => 'Beleggingsmarkt';

  @override
  String get searchCryptoMarkets => 'Cryptomarkten';

  @override
  String get activitySender => 'Afzender';

  @override
  String get depositAddFailed =>
      'Kan deze bitcoin niet aan je wallet toevoegen. Probeer het opnieuw.';

  @override
  String get receiveRequestFailed =>
      'Kan het betaalverzoek niet maken. Probeer het opnieuw.';

  @override
  String get receiveDepositAddressFailed =>
      'Kan geen stortingsadres maken. Probeer het opnieuw.';

  @override
  String get receiveOtherCoinsSpendingOnly =>
      'Andere munten kunnen alleen in je bestedingswallet binnenkomen. Wissel daarnaar en probeer het opnieuw.';

  @override
  String get receiveCoinNetworkUnavailable =>
      'Deze munt en dit netwerk zijn nog niet beschikbaar voor stortingen. Kies een andere.';

  @override
  String get activityStables => 'Stablecoins';

  @override
  String get activityBitcoinWallet => 'Bitcoin-wallet';

  @override
  String get activityNoBalancesYet => 'Nog geen saldi';

  @override
  String activityUtxoCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count munten',
      one: '1 munt',
    );
    return '$_temp0';
  }

  @override
  String get activityLiveLine => 'live lijn';

  @override
  String get activityToday => 'Vandaag';

  @override
  String get activityYesterday => 'Gisteren';

  @override
  String activityRowBought(String name) {
    return 'Gekocht · $name';
  }

  @override
  String activityRowSold(String name) {
    return 'Verkocht · $name';
  }

  @override
  String activityRowWon(String name) {
    return 'Gewonnen · $name';
  }

  @override
  String activityRowLost(String name) {
    return 'Verloren · $name';
  }

  @override
  String activityRowPrediction(String name) {
    return 'Voorspelling · $name';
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
    return 'Verkleind · $coin';
  }

  @override
  String activityRowLiquidated(String coin) {
    return 'Geliquideerd · $coin';
  }

  @override
  String activityRowTo(String name) {
    return 'naar $name';
  }

  @override
  String activityRowFrom(String name) {
    return 'van $name';
  }

  @override
  String get activityRowDeposit => 'Storting';

  @override
  String get activityRowWithdraw => 'Opname';

  @override
  String get activityNoTransactionsYet => 'Nog geen transacties';

  @override
  String get activityDollar => 'Dollar';

  @override
  String get activityBlock => 'Blok';

  @override
  String get activityTxHash => 'Tx-hash';

  @override
  String get activityOnChain => 'On-chain';

  @override
  String get activityAwaitingDeposit => 'Wacht op storting';

  @override
  String get activityDepositReceived => 'Storting ontvangen';

  @override
  String get activityApproved => 'Goedgekeurd';

  @override
  String get activityProcessingEllipsis => 'Verwerken…';

  @override
  String get usdAccountTab => 'Dollars';

  @override
  String activityFromAmount(String amount) {
    return 'van $amount';
  }

  @override
  String get activityUnclaimed => 'Niet geclaimd';

  @override
  String activitySwapLegs(String from, String to) {
    return '$from → $to';
  }

  @override
  String get activityYourWallet => 'Je wallet';

  @override
  String get activityReference => 'Referentie';

  @override
  String get activityDepositNetwork => 'Stortingsnetwerk';

  @override
  String get activityReceiveNetwork => 'Ontvangstnetwerk';

  @override
  String get activityWithdrawalAddress => 'Opnameadres';

  @override
  String get activityExchangeId => 'Wissel-ID';

  @override
  String get activityInvoicePaidByCashApp => 'Factuur betaald via Cash App';

  @override
  String get activityDeliveredTo => 'Geleverd aan';

  @override
  String get activityRefundAddress => 'Terugbetalingsadres';

  @override
  String get predictionsCryptoMarkets => 'Cryptomarkten';

  @override
  String get activitySettling => 'Wordt afgewikkeld';

  @override
  String get activitySettled => 'Afgewikkeld';

  @override
  String activityAmountProfit(String amount) {
    return '$amount winst';
  }

  @override
  String activityAmountLoss(String amount) {
    return '$amount verlies';
  }

  @override
  String get activitySharesLowercase => 'aandelen';

  @override
  String get activityTrade => 'Transactie';

  @override
  String get activityOutcome => 'Uitkomst';

  @override
  String get activityBacked => 'Voorspeld';

  @override
  String get activityProfit => 'Winst';

  @override
  String get activityLoss => 'Verlies';

  @override
  String get activityValueThen => 'Waarde toen';

  @override
  String get activityChangeSince => 'Verandering sindsdien';

  @override
  String get activityNerdData => 'Nerdgegevens';

  @override
  String activityInputIndex(String index) {
    return 'Input #$index';
  }

  @override
  String activityOutputIndex(String index) {
    return 'Output #$index';
  }

  @override
  String get activityOnChainDeposit => 'On-chain storting';

  @override
  String get predictOrderBookUnavailable => 'Orderboek niet beschikbaar';

  @override
  String predictTradeYes(String price) {
    return 'Ja $price';
  }

  @override
  String predictTradeNo(String price) {
    return 'Nee $price';
  }

  @override
  String get predictInfoTab => 'Info';

  @override
  String get predictNewsTab => 'Nieuws';

  @override
  String get predictEndDate => 'Einddatum';

  @override
  String get predictTbd => 'Nog onbekend';

  @override
  String get predictPayoutPerShare => '\$1,00 / aandeel';

  @override
  String get predictJustNow => 'zojuist';

  @override
  String predictMinutesAgoShort(String minutes) {
    return '$minutes min geleden';
  }

  @override
  String predictHoursAgoShort(String hours) {
    return '${hours}u geleden';
  }

  @override
  String predictDaysAgoShort(String days) {
    return '${days}d geleden';
  }

  @override
  String get predictNoCommentsYet => 'Nog geen reacties';

  @override
  String get predictAnonymousUser => 'Anoniem';

  @override
  String get betPlacedJustNow => 'zojuist geplaatst';

  @override
  String betPlacedMinutesAgo(int minutes) {
    return '$minutes min geleden geplaatst';
  }

  @override
  String betPlacedHoursAgo(int hours) {
    return '${hours}u geleden geplaatst';
  }

  @override
  String betPlacedDaysAgo(int days) {
    return '${days}d geleden geplaatst';
  }

  @override
  String get polyChartBought => 'Gekocht';

  @override
  String polyChartChangePast(String change, String span) {
    return '$change afgelopen $span';
  }

  @override
  String get betTbd => 'Nog onbekend';

  @override
  String get betClosed => 'Gesloten';

  @override
  String get betNow => 'Nu';

  @override
  String get homeNavPredictionsWalletNotReadyYet =>
      'Voorspellingen-wallet is nog niet klaar. Probeer het zo opnieuw.';

  @override
  String get homeNavPredictionsBalance => 'Saldo Voorspellingen';

  @override
  String get homeNavMasterFingerprint => 'Master-fingerprint';

  @override
  String get homeNavPasteYourHardwareWalletFingerprint =>
      'Plak de fingerprint van 8 tekens van je hardware wallet. Je vindt hem in de instellingen of het identiteitsmenu van je apparaat.';

  @override
  String get homeNavDerivationPath => 'Afleidingspad';

  @override
  String get homeNavEnter8HexCharacters => 'Voer 8 hex-tekens in';

  @override
  String get homeNavMustBeExactly8HexCharacters =>
      'Moet precies 8 hex-tekens zijn (0-9, a-f)';

  @override
  String get homeNavBankAccount => 'Bankrekening';

  @override
  String get homeNavPredictionsUnavailableHere =>
      'Voorspellingen hier niet beschikbaar';

  @override
  String get hwScanningForDevices => 'Zoeken naar apparaten...';

  @override
  String get hwNoDevicesFound => 'Geen apparaten gevonden';

  @override
  String hwDevicesFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count apparaten gevonden',
      one: '1 apparaat gevonden',
    );
    return '$_temp0';
  }

  @override
  String hwLookingForDevices(String brand) {
    return 'Zoeken naar $brand-apparaten...';
  }

  @override
  String hwNoBrandDevicesFound(String brand) {
    return 'Geen $brand-apparaten gevonden';
  }

  @override
  String get hwMakeSureJadeOn =>
      'Zorg dat je Jade aan staat en Bluetooth is ingeschakeld.';

  @override
  String get hwMakeSureLedgerUnlocked =>
      'Zorg dat je Ledger is ontgrendeld en Bluetooth is ingeschakeld.';

  @override
  String get hwJadeDevice => 'Jade-apparaat';

  @override
  String get hwLedgerDevice => 'Ledger-apparaat';

  @override
  String get hwUsb => 'USB';

  @override
  String get qrModeAnimated => 'Geanimeerd';

  @override
  String get qrModeStatic => 'Statisch';

  @override
  String get qrSingleCode => 'Eén QR-code';

  @override
  String qrDensityBytes(int bytes) {
    return 'Dichtheid: $bytes bytes';
  }

  @override
  String qrFrameCount(int count) {
    return '$count QR-codes';
  }

  @override
  String get milestones => 'Mijlpalen';

  @override
  String get milestoneFirstSatTitle => 'Je eerste sat';

  @override
  String get milestoneFirstSatSubtitle =>
      'Je hebt je eerste bitcoin ontvangen.';

  @override
  String get milestoneHundredKSatsTitle => '100k sats';

  @override
  String get milestoneHundredKSatsSubtitle =>
      'Je saldo is de 100.000 sats gepasseerd.';

  @override
  String get milestoneOneMSatsTitle => '1M sats';

  @override
  String get milestoneOneMSatsSubtitle =>
      'Je saldo is de 1.000.000 sats gepasseerd.';

  @override
  String get milestoneFirstLightningTitle => 'Eerste Lightning-betaling';

  @override
  String get milestoneFirstLightningSubtitle =>
      'Je hebt voor het eerst via Lightning betaald.';

  @override
  String get milestoneFirstSavingsDepositTitle => 'Eerste spaarstorting';

  @override
  String get milestoneFirstSavingsDepositSubtitle =>
      'Je hebt je eerste spaarstorting gedaan.';

  @override
  String get milestoneFirstPredictionTitle => 'Eerste voorspelling';

  @override
  String get milestoneFirstPredictionSubtitle =>
      'Je hebt je eerste voorspelling gedaan.';

  @override
  String get milestoneFirstWinTitle => 'Eerste winnende voorspelling';

  @override
  String get milestoneFirstWinSubtitle =>
      'Je eerste voorspelling heeft uitbetaald.';

  @override
  String get accountYourCode => 'Jouw code';

  @override
  String get revealYourRecoveryPhrase => 'Toon je herstelzin';

  @override
  String get recoveryPhraseTitle => 'Herstelzin';

  @override
  String get writeTheseDown => 'Schrijf deze op';

  @override
  String wordsInOrderWarning(int count) {
    return '$count woorden op volgorde. Wie ze heeft, beheert je wallet.';
  }

  @override
  String get iHaveWrittenDownMyRecoveryPhrase =>
      'Ik heb mijn herstelzin opgeschreven.';

  @override
  String get selectWallet => 'Wallet kiezen';

  @override
  String get couldNotLoadRecoveryPhrase => 'Kan je herstelzin niet laden.';

  @override
  String get settingsSupportAndFeedback => 'Support en feedback';

  @override
  String get settingsRateTheApp => 'Beoordeel de app';

  @override
  String get settingsLeaveAReview => 'Laat een review achter';

  @override
  String get getHelpFromKuteTeam => 'Krijg hulp van het Kute-team';

  @override
  String get settingsUnlockWithFaceIdOrTouchId =>
      'Ontgrendel met Face ID of Touch ID';

  @override
  String get settingsShareUsageAnalytics => 'Gebruiksgegevens delen';

  @override
  String get settingsShareUsageAnalyticsSubtitle =>
      'Help Kute verbeteren met gegevens over hoe je de app gebruikt';

  @override
  String get settingsPickLightOrDarkBelow => 'Kies hieronder licht of donker';

  @override
  String get settingsReferralProgram => 'Verwijsprogramma';

  @override
  String get hubReferrals => 'Verwijzingen';

  @override
  String get hubReferralsSubtitle => 'Nodig vrienden uit';

  @override
  String get hubSupportSubtitle => 'Krijg hulp';

  @override
  String get hubSettingsSubtitle => 'Beveiliging en meer';

  @override
  String get settingsEarnAShareOfFees =>
      'Verdien een deel van wat Kute aan je vrienden verdient';

  @override
  String get settingsExportTransactions => 'Transacties exporteren';

  @override
  String get settingsGeneratingReport => 'Rapport maken';

  @override
  String get settingsDone => 'Klaar';

  @override
  String get autoLock => 'Automatisch vergrendelen';

  @override
  String get autoLockImmediately => 'Direct';

  @override
  String get autoLockAfterOneMinute => 'Na 1 minuut';

  @override
  String get autoLockAfterFiveMinutes => 'Na 5 minuten';

  @override
  String get changePinEnterCurrent => 'Voer je huidige PIN in';

  @override
  String get changePinCreateNew => 'Maak een PIN van 6 cijfers';

  @override
  String get changePinConfirmNew => 'Bevestig je PIN van 6 cijfers';

  @override
  String get settingsCustomElectrumNode => 'Eigen Bitcoin-server';

  @override
  String get maximumClaimFee => 'Maximale claimkosten';

  @override
  String get maximumClaimFeeExplanation =>
      'Stel in hoeveel deze claim maximaal mag kosten, in sats. Dit is een kostenlimiet, geen bevestigingssnelheid. Zijn de vereiste kosten hoger, dan stopt de claim.';

  @override
  String get depositActionWalletChanged =>
      'De wallet is gewijzigd. Open de storting opnieuw om door te gaan.';

  @override
  String get depositActionBusy => 'Voor deze storting loopt al een actie.';

  @override
  String get depositActionWalletUnavailable =>
      'De wallet is niet klaar. Ontgrendel de app, wacht even en probeer het opnieuw.';

  @override
  String get depositActionInvalidDeposit =>
      'Deze storting kon niet worden gelezen. Vernieuw en probeer het opnieuw.';

  @override
  String get depositActionImmature =>
      'Deze storting wacht nog op bevestigingen.';

  @override
  String get depositActionRefundInProgress =>
      'Voor deze storting loopt al een terugbetaling.';

  @override
  String get depositActionInvalidFee =>
      'De maximale claimkosten moeten boven nul en lager dan de storting zijn.';

  @override
  String get depositAlreadyReceived =>
      'Deze storting is al ontvangen. Je saldo wordt bijgewerkt.';

  @override
  String get depositNoLongerPending =>
      'Deze storting is niet meer in behandeling. De status wordt vernieuwd.';

  @override
  String claimFeeLastQuote(String sats) {
    return 'Voorgesteld op basis van de laatste offerte van $sats sats, plus wat marge.';
  }

  @override
  String claimFeeQuoteExceedsDeposit(String sats) {
    return 'De laatste claimofferte was $sats sats. Dat zou deze storting opmaken. Je kunt wachten op lagere kosten of hem terugbetalen.';
  }

  @override
  String get depositClaimStatusUnknown =>
      'Je claim is mogelijk ingediend. De status van de storting wordt gecontroleerd.';

  @override
  String get confirmationBitcoinSent => 'Bitcoin verstuurd';

  @override
  String confirmationSentToRecipient(String recipient) {
    return 'Aan $recipient';
  }

  @override
  String get confirmationWalletBackedUp => 'Back-up van wallet gemaakt';

  @override
  String get confirmationPinUpdated => 'PIN bijgewerkt';

  @override
  String get confirmationWalletRecovered => 'Wallet hersteld';

  @override
  String confirmationSentToWallet(String walletName) {
    return 'Verstuurd naar $walletName';
  }

  @override
  String confirmationMovedToWallet(String walletName) {
    return 'Verplaatst naar $walletName';
  }

  @override
  String confirmationSwappedToWallet(String walletName) {
    return 'Gewisseld naar $walletName';
  }

  @override
  String get confirmationOrderFilled => 'Order uitgevoerd';

  @override
  String get confirmationWinningsClaimed => 'Winst geclaimd';

  @override
  String get guardQuoteRejected =>
      'We konden deze overboeking niet verifiëren, dus er is niets verstuurd. Probeer het opnieuw.';

  @override
  String get guardAmountTooSmall =>
      'Deze overboeking zou te veel aan kosten verliezen, dus er is niets verstuurd. Probeer een hoger bedrag.';

  @override
  String get guardQuoteExpired =>
      'Deze prijs is verlopen. Controleer het bijgewerkte bedrag en bevestig opnieuw.';

  @override
  String get guardDepositTermsRejected =>
      'Stortingen in Beleggen zijn nu niet beschikbaar. Er is niets verstuurd.';

  @override
  String get guardWithdrawDestinationRejected =>
      'Dit opnameadres kon niet worden geverifieerd, dus er is niets opgenomen.';

  @override
  String get investingAccountNotReady =>
      'Je Beleggen-rekening is nog niet klaar. Open Beleggen één keer en probeer het opnieuw.';

  @override
  String get invalidRecipientNothingSent =>
      'Ongeldig ontvangstadres. Er is niets verstuurd.';

  @override
  String get walletSessionUnavailable =>
      'We konden je wallet nu niet verifiëren, dus er is niets verstuurd. Probeer het zo opnieuw.';

  @override
  String get ledgerErrorLocked =>
      'Je Ledger is vergrendeld. Ontgrendel hem en probeer het opnieuw.';

  @override
  String ledgerErrorOpenApp(String app) {
    return 'Open de $app-app op je Ledger en probeer het opnieuw.';
  }

  @override
  String ledgerErrorInstallApp(String app) {
    return 'Installeer de $app-app op je Ledger met Ledger Live.';
  }

  @override
  String ledgerErrorUpdateApp(String app) {
    return 'Werk de $app-app op je Ledger bij met Ledger Live.';
  }

  @override
  String get ledgerErrorRejected =>
      'Je hebt het verzoek op je Ledger afgewezen. Er is niets verstuurd.';

  @override
  String get ledgerErrorDataRejected =>
      'Je Ledger heeft deze gegevens afgewezen. Controleer het adrestype van de wallet of de app-instellingen op je Ledger.';

  @override
  String get ledgerErrorPayloadTooLarge =>
      'Dit verzoek is te groot voor je Ledger.';

  @override
  String get ledgerErrorDisconnected =>
      'Je Ledger werd losgekoppeld voordat je goedkeurde. Er is niets verstuurd.';

  @override
  String get ledgerErrorWrongDevice =>
      'Deze Ledger hoort niet bij deze rekening.';

  @override
  String get ledgerErrorWrongSigner =>
      'De handtekening van je Ledger hoort niet bij deze rekening. Er is niets verstuurd.';

  @override
  String get ledgerErrorTimeout =>
      'Je Ledger reageerde niet op tijd. Probeer het opnieuw.';

  @override
  String get ledgerErrorBusy =>
      'Je Ledger is nog bezig met een ander verzoek. Rond dat eerst af.';

  @override
  String get ledgerErrorPermission =>
      'Geef Kute Bluetooth-toegang in Instellingen om je Ledger te verbinden.';

  @override
  String get ledgerErrorUnknown =>
      'Er ging iets mis met je Ledger. Probeer het opnieuw.';

  @override
  String ledgerErrorUnknownCode(String code) {
    return 'Er ging iets mis met je Ledger (code $code). Probeer het opnieuw.';
  }

  @override
  String get ledgerTransportLabel => 'Verbinden via';

  @override
  String get ledgerMakeSureUnlockedUsb =>
      'Zorg dat je Ledger is ontgrendeld en met een USB-kabel is verbonden.';

  @override
  String get ledgerVenueIconsLabel => 'Werkt met Hyperliquid en Polymarket';

  @override
  String get ledgerConnectTitle => 'Ledger verbinden';

  @override
  String get ledgerTabBitcoin => 'Bitcoin';

  @override
  String get ledgerTabInvesting => 'Beleggen';

  @override
  String get ledgerTabInvestingSemantics => 'Beleggen, Hyperliquid';

  @override
  String get ledgerTabPredictions => 'Voorspellingen';

  @override
  String get ledgerTabPredictionsSemantics => 'Voorspellingen, Polymarket';

  @override
  String get ledgerEnableInvestingTitle =>
      'Deze Ledger gebruiken om te beleggen';

  @override
  String get ledgerPartialLoad => 'Sommige saldi konden niet laden';

  @override
  String get ledgerRetry => 'Opnieuw';

  @override
  String get ledgerBalanceUnavailable => 'Niet beschikbaar';

  @override
  String get ledgerInvestCta => 'Verbind Ledger om te beleggen';

  @override
  String get ledgerSetupTurnOnCta => 'Beleggen aanzetten';

  @override
  String get ledgerSetupTurnedOnTitle => 'Beleggen staat aan';

  @override
  String get ledgerSetupBodyPlain =>
      'Je Ledger kan ook je rekeningen voor Beleggen en Voorspellingen beheren. Bevestig dit één keer op het apparaat. Daarna moet je elke belegging en voorspelling daar goedkeuren.';

  @override
  String get ledgerSetupStepCheck => 'Deze Ledger controleren';

  @override
  String get ledgerSetupStepConfirm => 'Bevestigen op Ledger';

  @override
  String get ledgerEnableInvestingBodyPlain =>
      'Bevestig één keer op je Ledger om Beleggen en Voorspellingen hier te zien. Elke actie moet je nog steeds op het apparaat goedkeuren.';

  @override
  String get ledgerTurnOnInvestingFirst =>
      'Zet eerst Beleggen aan voor deze Ledger.';

  @override
  String get ledgerTransferSubtitlePlain =>
      'Verplaats geld tussen cash en je beleggingssaldo.';

  @override
  String get ledgerTransferToInvesting => 'Naar beleggingssaldo';

  @override
  String get ledgerTransferToCash => 'Naar cash';

  @override
  String get ledgerHlCash => 'Cash';

  @override
  String get ledgerHlInvestingBalance => 'Beleggingssaldo';

  @override
  String get ledgerActivityMergedShares => 'Aandelen samengevoegd';

  @override
  String get ledgerActivitySplitShares => 'Aandelen gesplitst';

  @override
  String get ledgerFeeFree => 'Gratis';

  @override
  String get ledgerFeeRelayerNote =>
      'De relayer van Kute betaalt de netwerkkosten van Polygon. Er gaat niets van dit bedrag af.';

  @override
  String get ledgerHowThisWorks => 'Hoe dit werkt';

  @override
  String get ledgerFundIntroLine =>
      'Je keurt twee keer goed op je Ledger. Het geld is klaar nadat het netwerk bevestigt, meestal binnen een uur.';

  @override
  String get ledgerPmFundIntroLine =>
      'Je keurt nu twee keer goed op je Ledger, en nog één keer als de bitcoin aankomt.';

  @override
  String get ledgerWithdrawIntroLine =>
      'Je bevestigt het ontvangstadres en de opname op je Ledger. Bitcoin komt aan nadat het netwerk bevestigt.';

  @override
  String get ledgerWithdrawExplainSteps =>
      'Bevestig je Bitcoin-ontvangstadres en de opname op je Ledger. Geld uit je beleggingssaldo halen kan nog één bevestiging vragen.';

  @override
  String get ledgerFundArrivalPlain =>
      'Bitcoin komt op je Ledger aan nadat het netwerk bevestigt.';

  @override
  String get ledgerFundExplainCashSeparate =>
      'Het geld komt als cash op je Beleggen-rekening. Het naar je beleggingssaldo verplaatsen is een aparte stap.';

  @override
  String get ledgerArrivesAfterNetwork =>
      'Komt aan nadat het netwerk bevestigt.';

  @override
  String get ledgerSubmitPendingPlain =>
      'Verstuurd. We zijn het nog aan het bevestigen.';

  @override
  String get ledgerFundReviewProvider => 'Provider';

  @override
  String get ledgerPmFundGasTitlePlain => 'Netwerkkosten worden betaald';

  @override
  String get ledgerPmFundGasBodyPlain =>
      'Kute betaalt de netwerkkosten voor deze stap. De omzettingskosten staan in de offerte voordat je goedkeurt.';

  @override
  String get ledgerPmFundSheetGasPlain =>
      'Kute betaalt de netwerkkosten voor deze stap.';

  @override
  String get ledgerPmWithdrawArrivalBodyPlain =>
      'Bitcoin komt aan nadat het netwerk bevestigt. Dit kan tot een uur duren.';

  @override
  String get ledgerWithdrawSentPlain =>
      'Verstuurd. Komt aan nadat het netwerk bevestigt.';

  @override
  String ledgerFailureCodeDetail(String code) {
    return 'Ledger-code $code';
  }

  @override
  String get ledgerAdvancedTitle => 'Geavanceerd';

  @override
  String get ledgerActivityEmpty => 'Nog geen activiteit';

  @override
  String get ledgerSetupStepSave => 'Rekening opslaan';

  @override
  String get ledgerSetupCompareAddress =>
      'Vergelijk dit adres met het adres op het scherm van je Ledger. Keur alleen goed op het apparaat als ze overeenkomen.';

  @override
  String get ledgerSetupWhyBothApps =>
      'De Bitcoin-controles vooraf en achteraf bevestigen dat dezelfde Ledger en passphrase beide rekeningen beheren.';

  @override
  String get ledgerFundBalanceLabel => 'Saldo';

  @override
  String get ledgerPositionsTitle => 'Posities';

  @override
  String get ledgerInvestingEmpty => 'Nog geen beleggingen';

  @override
  String get ledgerSideBuy => 'Kopen';

  @override
  String get ledgerSideSell => 'Verkopen';

  @override
  String ledgerOrderSummary(String side, String size, String price) {
    return '$side $size voor $price';
  }

  @override
  String get ledgerClaimCta => 'Verbind Ledger om te claimen';

  @override
  String get ledgerSellCta => 'Verbind Ledger om te verkopen';

  @override
  String get ledgerPmLegacyReadOnly =>
      'Deze Voorspellingen-rekening wordt nog niet ondersteund in Kute. Je kunt hem hier zien, maar er niets mee doen.';

  @override
  String get ledgerPmClaimable => 'Klaar om te claimen';

  @override
  String get polyAwaitingResult => 'Afgelopen · Uitslag over een paar minuten';

  @override
  String get polyAwaitingWon => 'Je hebt gewonnen';

  @override
  String get polyAwaitingLost => 'Afgelopen · Verloren';

  @override
  String get polyAwaitingResultSoon => 'Afgelopen · Wacht op de uitslag';

  @override
  String get polyAwaitingWonSoon => 'Je hebt gewonnen';

  @override
  String polyAwaitingResultInMinutes(int minutes) {
    return 'Afgelopen · Uitslag over ongeveer $minutes min';
  }

  @override
  String polyAwaitingResultInHours(int hours) {
    return 'Afgelopen · Uitslag over ongeveer $hours u';
  }

  @override
  String get polyAwaitingResultUnderMinute =>
      'Afgelopen · Uitslag binnen een minuut';

  @override
  String polyAwaitingWonInMinutes(int minutes) {
    return 'Je hebt gewonnen · Over ongeveer $minutes min te claimen';
  }

  @override
  String polyAwaitingWonInHours(int hours) {
    return 'Je hebt gewonnen · Over ongeveer $hours u te claimen';
  }

  @override
  String get polyAwaitingWonUnderMinute =>
      'Je hebt gewonnen · Binnen een minuut te claimen';

  @override
  String get ledgerSetupTitle => 'Beleggen met je Ledger';

  @override
  String get ledgerSetupTryAgainCta => 'Opnieuw proberen';

  @override
  String get ledgerSetupBitcoinOnlyCta => 'Alleen Bitcoin houden';

  @override
  String get ledgerSetupStepConnecting => 'Verbinden met je Ledger';

  @override
  String get ledgerSetupStepOpenBitcoinApp =>
      'Open de Bitcoin-app op je Ledger';

  @override
  String get ledgerSetupStepCheckingAccount => 'Rekening controleren';

  @override
  String get ledgerSetupStepOpenEthereumApp =>
      'Open de Ethereum-app op je Ledger';

  @override
  String get ledgerSetupStepApproveAddress =>
      'Controleer het adres op je Ledger en keur goed';

  @override
  String get ledgerSetupStepSaving => 'Opslaan';

  @override
  String get ledgerAppAuthReason =>
      'Bevestig dat jij het bent om met je Ledger goed te keuren';

  @override
  String get ledgerApprovalConnectTitle => 'Verbind je Ledger';

  @override
  String get ledgerApprovalConnectBody =>
      'Kies hoe je Ledger met deze telefoon verbindt.';

  @override
  String get ledgerApprovalBluetooth => 'Bluetooth';

  @override
  String get ledgerApprovalUsb => 'USB-kabel';

  @override
  String get ledgerApprovalScanningTitle => 'Je Ledger zoeken';

  @override
  String get ledgerApprovalScanningBody =>
      'Zet je Ledger aan, ontgrendel hem en houd hem dicht bij je telefoon.';

  @override
  String get ledgerApprovalNoDevices => 'Nog geen Ledger gevonden';

  @override
  String get ledgerApprovalScanAgain => 'Opnieuw zoeken';

  @override
  String get ledgerApprovalConnectingTitle => 'Verbinden';

  @override
  String get ledgerApprovalConnectingBody =>
      'Houd je Ledger ontgrendeld en in de buurt.';

  @override
  String get ledgerUnlockStep => 'Ontgrendel je Ledger';

  @override
  String get ledgerUnlockStepBody =>
      'Voer je PIN in op de Ledger en tik dan op Opnieuw proberen.';

  @override
  String get ledgerOpenAppStep => 'Open de Ethereum-app op je Ledger';

  @override
  String get ledgerOpenAppStepBody =>
      'Bevestig op je Ledger als die vraagt om de app te openen.';

  @override
  String get ledgerOpenAppRetryBody =>
      'Open de Ethereum-app op je Ledger en tik dan op Opnieuw proberen.';

  @override
  String get ledgerInstallAppStep =>
      'Installeer de Ethereum-app op je Ledger met Ledger Live';

  @override
  String get ledgerUpdateAppStep =>
      'Werk de Ethereum-app op je Ledger bij met Ledger Live';

  @override
  String get ledgerAppStoreRetryBody =>
      'Tik op Opnieuw proberen als dat klaar is.';

  @override
  String get ledgerCheckingAccountStep => 'Rekening controleren';

  @override
  String get ledgerCheckingAccountBody =>
      'Controleren of deze Ledger bij deze rekening hoort.';

  @override
  String get ledgerReviewTitle => 'Controleren';

  @override
  String get ledgerReviewBody =>
      'Controleer de gegevens. Er gebeurt niets totdat je goedkeurt op je Ledger.';

  @override
  String get ledgerReadableNote =>
      'Je Ledger toont deze gegevens. Controleer of ze overeenkomen voordat je goedkeurt.';

  @override
  String get ledgerOpaqueNote =>
      'Je Ledger toont een code, niet de gegevens. Controleer de gegevens hier voordat je goedkeurt.';

  @override
  String get ledgerApproveStep => 'Goedkeuren op Ledger';

  @override
  String get ledgerApproveStepBody =>
      'Controleer het verzoek op je Ledger en keur het daar goed.';

  @override
  String get ledgerSubmittingStep => 'Indienen';

  @override
  String get ledgerSubmittingBody =>
      'Je Ledger heeft goedgekeurd. Het verzoek wordt nu verstuurd.';

  @override
  String get ledgerPendingStatus => 'Ingediend. Wacht op bevestiging.';

  @override
  String get ledgerPendingBody =>
      'Je kunt dit sluiten. We blijven controleren en versturen het nooit twee keer.';

  @override
  String get ledgerCheckStatus => 'Status controleren';

  @override
  String get ledgerApprovalFailedTitle => 'Niet voltooid';

  @override
  String get ledgerApproveAgain => 'Opnieuw goedkeuren';

  @override
  String get ledgerApprovalClose => 'Sluiten';

  @override
  String get ledgerRejectedAfterSignature =>
      'Je hebt een verzoek op je Ledger afgewezen. Controleer je activiteit voordat je het opnieuw probeert.';

  @override
  String get ledgerDisconnectedAfterSignature =>
      'Je Ledger werd na het goedkeuren losgekoppeld. Controleer je activiteit voordat je het opnieuw probeert.';

  @override
  String get ledgerErrorCheckActivity =>
      'Er ging iets mis nadat je Ledger had goedgekeurd. Controleer je activiteit voordat je het opnieuw probeert.';

  @override
  String get ledgerErrorAppAuthDeclined =>
      'Bevestig dat jij het bent om door te gaan.';

  @override
  String get ledgerErrorActionBlocked =>
      'Deze actie is nog niet beschikbaar voor Ledger-rekeningen.';

  @override
  String get ledgerErrorGeoBlocked =>
      'Beleggen is beperkt in de regio waar je internetverbinding lijkt te zijn. Ben je daar niet? Controleer je VPN-instellingen.';

  @override
  String get ledgerErrorTradingDisabled =>
      'Beleggen is tijdelijk niet beschikbaar. Probeer het later opnieuw.';

  @override
  String get ledgerErrorAccountUnsupported =>
      'Deze Voorspellingen-rekening wordt nog niet ondersteund in Kute.';

  @override
  String get ledgerErrorDetailsChanged =>
      'De gegevens zijn gewijzigd. Controleer opnieuw voordat je goedkeurt.';

  @override
  String get ledgerErrorNonceRejected =>
      'Het verzoek is verlopen voordat het werd geaccepteerd. Keur opnieuw goed om het nog eens te proberen.';

  @override
  String get ledgerErrorVenueRejected =>
      'Het verzoek is niet geaccepteerd. Er is niets veranderd op je rekening.';

  @override
  String get ledgerPriceUnavailable => 'Prijs niet beschikbaar';

  @override
  String ledgerAvailableAmount(String amount) {
    return 'Beschikbaar: $amount';
  }

  @override
  String get ledgerSummaryAction => 'Actie';

  @override
  String get ledgerSummaryAmount => 'Bedrag';

  @override
  String get ledgerSummaryMarket => 'Markt';

  @override
  String get ledgerSummaryOutcome => 'Uitkomst';

  @override
  String get ledgerSummaryShares => 'Aandelen';

  @override
  String get ledgerSummaryMinProceeds => 'Je ontvangt minstens';

  @override
  String get ledgerSummaryDestination => 'Bestemming';

  @override
  String get ledgerSummaryFrom => 'Van';

  @override
  String get ledgerSummaryTo => 'Naar';

  @override
  String get ledgerSummarySide => 'Kant';

  @override
  String get ledgerSummarySize => 'Grootte';

  @override
  String get ledgerSummaryLeverage => 'Hefboom';

  @override
  String get ledgerSummaryPriceType => 'Prijs';

  @override
  String get ledgerSummaryLimitPrice => 'Slechtste prijs';

  @override
  String get ledgerSummaryFeeRate => 'Kostentarief';

  @override
  String get ledgerSummaryBuilder => 'Ontvanger kosten';

  @override
  String get ledgerSellSlippageNote =>
      'Verkoopt nu tegen de beste beschikbare prijs, maximaal 5% onder het huidige bod.';

  @override
  String get ledgerSellTooSmall => 'Dit bedrag is te klein om te verkopen.';

  @override
  String get ledgerSold => 'Verkocht';

  @override
  String get ledgerClaimTitle => 'Winst claimen';

  @override
  String get ledgerClaimSubtitle => 'Elke claim keur je goed op je Ledger.';

  @override
  String get ledgerClaimOneAtATime => 'Claims worden per markt goedgekeurd.';

  @override
  String get ledgerClaimNotReady =>
      'Deze uitslag is nog niet definitief. Probeer het later opnieuw.';

  @override
  String get ledgerClaimRowSubmitted => 'Ingediend';

  @override
  String get ledgerClaimRowPending => 'Wachten';

  @override
  String get ledgerClaimSubmitted =>
      'Claim ingediend. Het geld komt aan nadat het netwerk bevestigt.';

  @override
  String get ledgerWithdrawTitle => 'Opnemen naar Bitcoin';

  @override
  String get ledgerWithdrawSubtitle =>
      'Stuurt je Voorspellingen-cash naar je Ledger Bitcoin-rekening.';

  @override
  String get ledgerWithdrawDestination => 'Je Ledger Bitcoin-rekening';

  @override
  String get ledgerWithdrawCta => 'Verbind Ledger om op te nemen';

  @override
  String get ledgerWithdrawUnwrapFirst =>
      'Maak dit geld eerst opneembaar. Dit is een aparte goedkeuring op je Ledger.';

  @override
  String get ledgerWithdrawUnwrapCta => 'Geld opneembaar maken';

  @override
  String get ledgerWithdrawNotEnough =>
      'Er staat niet genoeg cash op deze rekening voor dit bedrag.';

  @override
  String get ledgerUnwrapSummary => 'Geld opneembaar maken';

  @override
  String get ledgerUnwrapDone => 'Geld is klaar om op te nemen';

  @override
  String get ledgerTransferTitle => 'Geld verplaatsen';

  @override
  String get ledgerMoveCta => 'Verbind Ledger om te verplaatsen';

  @override
  String get ledgerTransferDone => 'Geld verplaatst';

  @override
  String get ledgerOpaqueActionsUnavailable =>
      'Beleggen met een Ledger is nog niet beschikbaar. Je Ledger zou een code tonen in plaats van de gegevens, dus dit staat voorlopig uit.';

  @override
  String get depositToTrade => 'Stort om te beleggen';

  @override
  String get depositToPredict => 'Stort om te voorspellen';

  @override
  String slipDepositIncoming(String amount) {
    return 'Storting onderweg · $amount';
  }

  @override
  String get slipDepositIncomingNote =>
      'Je geld is onderweg. Deze knop wordt actief zodra het binnen is.';

  @override
  String get slipOtherOrderPlacingNote =>
      'Je andere order wordt nog geplaatst. Je kunt deze plaatsen zodra die klaar is.';

  @override
  String get betOtherPredictionPlacingNote =>
      'Je andere voorspelling wordt nog geplaatst. Je kunt deze plaatsen zodra die klaar is.';

  @override
  String get slipDepositAddMore => 'Meer toevoegen';

  @override
  String get slipDepositFailedNote =>
      'Je storting is niet gelukt. Je kunt opnieuw storten.';

  @override
  String get ledgerOrderStepsNote =>
      'Je Ledger kan om maximaal drie goedkeuringen vragen: een eenmalige kostengoedkeuring, de hefboom en de order.';

  @override
  String get ledgerOrderMarketPrice => 'Markt';

  @override
  String get ledgerOrderTooSmall =>
      'Dit bedrag ligt onder de minimale ordergrootte.';

  @override
  String get ledgerOrderFilled => 'Uitgevoerd';

  @override
  String get ledgerOrderPlaced => 'Order geplaatst';

  @override
  String get ledgerOrderCancelled => 'Order geannuleerd';

  @override
  String get ledgerCancelOrderSummary => 'Order annuleren';

  @override
  String get ledgerCancelOrderCta => 'Verbind Ledger om te annuleren';

  @override
  String get ledgerVerifyAddressTitle => 'Controleer het adres op je Ledger';

  @override
  String ledgerVerifyAddressSubtitle(String name) {
    return 'Je bitcoin gaat naar dit adres op $name. Keur alleen goed op je Ledger als die hetzelfde adres toont.';
  }

  @override
  String get ledgerVerifyAddressLabel => 'Afleveradres';

  @override
  String get ledgerVerifyAddressButton => 'Verifiëren op Ledger';

  @override
  String get ledgerVerifyAddressWaiting =>
      'Kijk op je Ledger. Keur alleen goed als het adres overeenkomt.';

  @override
  String get ledgerVerifyAddressMismatch =>
      'Het adres op je Ledger komt niet overeen. Er is niets gekocht.';

  @override
  String get ledgerVerifyAddressUnavailable =>
      'Deze Ledger-rekening kan het adres niet tonen. Er is niets gekocht.';

  @override
  String get ledgerCashAppAddressNotVerified =>
      'Bevestig het adres op je Ledger om met Cash App te kopen.';

  @override
  String get routeUnavailableNothingSent =>
      'Deze overboeking is nu niet beschikbaar. Er is niets verstuurd.';

  @override
  String routeAmountTooSmall(String minimum) {
    return 'Het minimum voor deze overboeking is $minimum.';
  }

  @override
  String routeAmountTooLarge(String maximum) {
    return 'Het maximum voor deze overboeking is $maximum.';
  }

  @override
  String get routeAmountTooSmallGeneric =>
      'Dit bedrag ligt onder het minimum voor deze overboeking.';

  @override
  String get routeAmountTooLargeGeneric =>
      'Dit bedrag ligt boven het maximum voor deze overboeking.';

  @override
  String get routeAmountLiquidity =>
      'Dit bedrag is meer dan de route nu aankan. Probeer een kleiner bedrag.';

  @override
  String get settlementExpiredNothingSent =>
      'Deze prijs is verlopen voordat er iets werd verstuurd. Er is niets van je rekening gegaan.';

  @override
  String get settlementLedgerExpiredDuringApproval =>
      'De prijs is verlopen terwijl je goedkeurde op je Ledger. Er is niets verstuurd. Controleer de nieuwe prijs en keur opnieuw goed.';

  @override
  String get settlementRegistering =>
      'Verstuurd. Je overboeking wordt geregistreerd.';

  @override
  String get settlementFundingUnknownBody =>
      'We konden niet bevestigen of je overboeking is vertrokken. We controleren het en versturen hem niet opnieuw.';

  @override
  String get withdrawalStillSettlingBody =>
      'Je opname is verstuurd en wordt nog afgewikkeld. We volgen hem en versturen hem niet opnieuw.';

  @override
  String get withdrawalEarlierStillSettlingBody =>
      'Een eerdere opname wordt nog afgewikkeld, dus er is niets nieuws verstuurd. Probeer het opnieuw zodra die klaar is.';

  @override
  String get settlementBlockedPending =>
      'Een eerdere overboeking via deze route wordt nog gecontroleerd. Probeer het opnieuw zodra die is afgehandeld.';

  @override
  String get settlementQuoteChangedConfirmAgain =>
      'De prijs is gewijzigd voordat er iets werd verstuurd. Er is niets van je rekening gegaan. Bevestig opnieuw om door te gaan.';

  @override
  String get ledgerFundInvestingTitle => 'Bitcoin toevoegen aan Beleggen';

  @override
  String get ledgerFundInvestingSubtitle => 'Vanaf je Ledger';

  @override
  String ledgerFundExplainConfirmations(int count) {
    return 'Je Ledger vraagt je $count keer te bevestigen: eerst het terugbetalingsadres, dan de Bitcoin-transactie.';
  }

  @override
  String get ledgerFundExplainUnavailable =>
      'Het geld is pas bruikbaar als het Bitcoin-netwerk de transactie bevestigt. Dit kan een uur of langer duren.';

  @override
  String get ledgerFundAmountLabel => 'Te versturen bedrag';

  @override
  String get ledgerFundConnectCta => 'Verbind Ledger om te beleggen';

  @override
  String get ledgerFundApproveCta => 'Goedkeuren op Ledger';

  @override
  String get ledgerFundStepConnect =>
      'Verbind je Ledger en open de Bitcoin-app';

  @override
  String get ledgerFundStepConfirmRefund =>
      'Controleer het terugbetalingsadres op je Ledger en keur het goed';

  @override
  String get ledgerFundStepQuote => 'Prijs ophalen';

  @override
  String get ledgerFundStepPrepare => 'Transactie voorbereiden';

  @override
  String get ledgerFundStepSign =>
      'Controleer het bedrag en adres op je Ledger en keur goed';

  @override
  String get ledgerFundStepBroadcast => 'Versturen naar het Bitcoin-netwerk';

  @override
  String get ledgerFundReviewRefund => 'Terugbetalingsadres';

  @override
  String get ledgerFundReviewExpires => 'Prijs geldig voor';

  @override
  String ledgerFundReviewSecondsLeft(int seconds) {
    return '$seconds s';
  }

  @override
  String get ledgerFundReviewDeviceNote =>
      'Controleer of het adres en bedrag op je Ledger overeenkomen met dit scherm voordat je goedkeurt.';

  @override
  String get ledgerFundSentMessage => 'Bitcoin verstuurd';

  @override
  String get ledgerFundSentDetail => 'Wacht op bevestigingen.';

  @override
  String get ledgerFundInvalidAmount => 'Voer een geldig bedrag in.';

  @override
  String get ledgerFundGenericError =>
      'Er ging iets mis. Er is niets verstuurd. Probeer het opnieuw.';

  @override
  String get ledgerFundQuoteFailed =>
      'We konden geen prijs krijgen. Er is niets verstuurd. Probeer het opnieuw.';

  @override
  String get ledgerFundBuildFailed =>
      'We konden deze transactie niet voorbereiden. Er is niets verstuurd.';

  @override
  String get ledgerFundSignedTxMismatch =>
      'De ondertekende transactie komt niet overeen met wat je hebt gecontroleerd. Er is niets verstuurd.';

  @override
  String get ledgerFundAddressMismatch =>
      'Het adres op je Ledger hoort niet bij deze rekening. Er is niets verstuurd.';

  @override
  String get ledgerFundFingerprintMissing =>
      'Importeer deze Ledger opnieuw voordat je er geld mee verplaatst.';

  @override
  String get ledgerFundRouteUnavailable =>
      'Deze overboeking is nu niet beschikbaar. Er is niets verstuurd.';

  @override
  String get ledgerFundOutcomeUnknown =>
      'We konden niet bevestigen of dit is verstuurd. Controleer je Ledger-rekening voordat je het opnieuw probeert.';

  @override
  String get ledgerWithdrawInvestingTitle => 'Opnemen naar Ledger Bitcoin';

  @override
  String get ledgerWithdrawNotAvailableYet =>
      'Opnemen naar je Ledger is nog niet beschikbaar.';

  @override
  String get ledgerWithdrawAmountLabel => 'Op te nemen bedrag';

  @override
  String get ledgerWithdrawBalanceUnavailable => 'Je saldo kon niet laden.';

  @override
  String get ledgerWithdrawExceedsAvailable =>
      'Dit is meer dan je beschikbaar hebt.';

  @override
  String get ledgerWithdrawConnectCta => 'Verbind Ledger om op te nemen';

  @override
  String get ledgerWithdrawStepConfirmRecipient =>
      'Controleer het ontvangstadres op je Ledger en keur het goed';

  @override
  String get ledgerWithdrawStepSend => 'Keur de overboeking goed op je Ledger';

  @override
  String get ledgerWithdrawReviewSend => 'Je neemt op';

  @override
  String get ledgerWithdrawReviewReceive => 'Je ontvangt ongeveer';

  @override
  String get ledgerWithdrawReviewTo => 'Naar je Ledger';

  @override
  String get ledgerWithdrawSentMessage => 'Opname verstuurd';

  @override
  String get ledgerPmFundExplainerTitle =>
      'Bitcoin toevoegen aan Voorspellingen';

  @override
  String get ledgerPmFundExplainerSubtitle =>
      'Zo werkt dit met je Ledger, voordat je begint.';

  @override
  String ledgerPmFundApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count goedkeuringen op je Ledger',
      one: '1 goedkeuring op je Ledger',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmFundApprovalsBody =>
      'Eerst keur je de bitcointransactie goed. Als die is aangekomen, keur je nog één keer goed om het geld beschikbaar te maken.';

  @override
  String get ledgerPmFundConfirmationsTitle =>
      'Bitcoin heeft bevestigingen nodig';

  @override
  String get ledgerPmFundConfirmationsBody =>
      'Je bitcoin komt aan nadat het netwerk hem bevestigt. Dit duurt meestal 10 tot 60 minuten.';

  @override
  String get ledgerPmFundUnavailableTitle => 'Geld is niet direct bruikbaar';

  @override
  String get ledgerPmFundUnavailableBody =>
      'Totdat je het beschikbaar maakt op je Ledger, kan het geld niet worden gebruikt voor voorspellingen.';

  @override
  String get ledgerPmDeployConfirmLabel =>
      'Mijn Voorspellingen-rekening aanmaken';

  @override
  String get ledgerPmDeployConfirmBody =>
      'Deze Ledger heeft nog geen Voorspellingen-rekening. Kute maakt er een aan die aan je Ledger is gekoppeld. Er is geen goedkeuring of betaling nodig.';

  @override
  String get ledgerPmDeployConfirmHint =>
      'Vink het vakje hierboven aan om door te gaan.';

  @override
  String get ledgerPmExplainerContinue => 'Doorgaan';

  @override
  String get ledgerPmWithdrawExplainerTitle => 'Opnemen naar je Ledger';

  @override
  String get ledgerPmWithdrawExplainerSubtitle =>
      'Je beschikbare cash wordt omgezet naar bitcoin en verstuurd naar een Ledger-adres dat je op het apparaat bevestigt.';

  @override
  String get ledgerPmWithdrawUnavailable =>
      'Opnemen naar je Ledger is nog niet beschikbaar.';

  @override
  String get ledgerPmWithdrawPositionsTitle =>
      'Open voorspellingen blijven staan';

  @override
  String get ledgerPmWithdrawPositionsBody =>
      'Alleen beschikbare cash kan worden opgenomen. Verkoop of claim eerst een voorspelling om die mee te nemen.';

  @override
  String ledgerPmWithdrawPositionsOpenBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Je hebt $count open voorspellingen. Die kunnen niet worden opgenomen. Verkoop of claim ze eerst.',
      one:
          'Je hebt 1 open voorspelling. Die kan niet worden opgenomen. Verkoop of claim hem eerst.',
    );
    return '$_temp0';
  }

  @override
  String ledgerPmWithdrawApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count goedkeuringen op je Ledger',
      one: '1 goedkeuring op je Ledger',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmWithdrawApprovalsBody =>
      'Wordt een deel van je cash gebruikt voor voorspellingen? Dan keur je eerst goed dat het wordt vrijgegeven. Daarna keur je de overboeking goed.';

  @override
  String get ledgerPmWithdrawOpaqueTitle => 'Je Ledger toont een code';

  @override
  String get ledgerPmWithdrawArrivalTitle => 'Komt aan na bevestigingen';

  @override
  String get ledgerPmFundSentHeadline => 'Bitcoin verstuurd';

  @override
  String get ledgerPmFundSentDetail => 'Wacht op bevestigingen.';

  @override
  String get ledgerPmFundsAvailableHeadline => 'Omzetting ingediend';

  @override
  String get ledgerPmFundsAvailableDetail =>
      'Je geld is beschikbaar nadat het netwerk bevestigt.';

  @override
  String get ledgerPmWithdrawSentHeadline => 'Opname verstuurd';

  @override
  String get ledgerPmWithdrawSentDetail =>
      'Komt aan nadat Orchestra en het netwerk bevestigen.';

  @override
  String get ledgerPmFundSheetConfirmations =>
      'Je Ledger vraagt je nu twee keer goed te keuren: het terugbetalingsadres en dan de bitcointransactie. Als de bitcoin is aangekomen, keur je nog één keer goed om het geld beschikbaar te maken.';

  @override
  String get ledgerPmFundSheetUnavailable =>
      'Het geld kan niet worden gebruikt voor voorspellingen totdat de bitcoin is bevestigd en je het beschikbaar maakt.';

  @override
  String get ledgerPmFundSheetDeploy =>
      'Eerst wordt je Voorspellingen-rekening aangemaakt. Er is geen goedkeuring of betaling nodig.';

  @override
  String get ledgerPmFundConnectCta => 'Verbind Ledger om door te gaan';

  @override
  String get ledgerPmFundStepPlan => 'Je Voorspellingen-rekening controleren';

  @override
  String get ledgerPmFundStepQuote =>
      'Controleer het terugbetalingsadres op je Ledger en keur het goed. Daarna halen we een prijs op.';

  @override
  String get ledgerPmFundReviewAccount => 'Voorspellingen-rekening';

  @override
  String get ledgerPmFundReviewNextStep =>
      'Maak het geld na aankomst van de bitcoin beschikbaar in Voorspellingen met nog één goedkeuring op je Ledger.';

  @override
  String get ledgerPmFundErrorAccountUnsupported =>
      'Deze Voorspellingen-rekening kan geen geld van je Ledger ontvangen. Er is niets verstuurd.';

  @override
  String get ledgerPmFundErrorDeployNotConfirmed =>
      'Bevestig eerst het aanmaken van je Voorspellingen-rekening. Er is niets verstuurd.';

  @override
  String get ledgerPmFundErrorAccountPending =>
      'Je Voorspellingen-rekening wordt nog aangemaakt. Probeer het over een minuut opnieuw. Er is niets verstuurd.';

  @override
  String get ledgerPmFundErrorAddressNotOwned =>
      'Een adres hoorde niet bij deze Ledger. Er is niets verstuurd.';

  @override
  String get ledgerPmFundErrorBalanceUnknown =>
      'We konden je Voorspellingen-rekening niet lezen. Er is niets verstuurd. Probeer het opnieuw.';

  @override
  String get ledgerPmMakeAvailableCta => 'Geld beschikbaar maken';

  @override
  String get ledgerPmMakeAvailableTitle => 'Geld beschikbaar maken';

  @override
  String get ledgerPmMakeAvailableSubtitle =>
      'Gebruik het aangekomen geld voor voorspellingen';

  @override
  String get ledgerPmMakeAvailableTabNote =>
      'Er is geld aangekomen dat nog niet bruikbaar is voor voorspellingen.';

  @override
  String get ledgerPmMakeAvailableBody =>
      'Je bitcoin is aangekomen op je Voorspellingen-rekening. Nog één stap zet hem om in de cash die voorspellingen gebruiken.';

  @override
  String get ledgerPmMakeAvailableApproval =>
      'Je Ledger vraagt je één keer goed te keuren. Hij toont een code, niet de gegevens, dus controleer eerst hier het bedrag.';

  @override
  String get ledgerPmMakeAvailableAmountLabel => 'Beschikbaar te maken bedrag';

  @override
  String get ledgerPmMakeAvailableNothing =>
      'Er wacht geen aangekomen geld om beschikbaar gemaakt te worden.';

  @override
  String get ledgerPmMakeAvailablePending =>
      'We controleren deze omzetting nog. Je hoeft niet opnieuw goed te keuren.';

  @override
  String get settlementOpenLedgerAccount => 'Ledger-rekening openen';

  @override
  String get routePausedBody =>
      'Deze actie is voorlopig gepauzeerd. Je saldi en lopende overboekingen worden niet beïnvloed.';

  @override
  String get stepUpBiometricUnavailable =>
      'Face ID is nu niet beschikbaar. Voer je Kute-PIN in om door te gaan.';

  @override
  String get stepUpBiometricUnavailableAndroid =>
      'Je vingerafdruk is nu niet beschikbaar. Voer je Kute-PIN in om door te gaan.';

  @override
  String get stepUpBiometricChanged =>
      'Face ID is gewijzigd op deze telefoon. Voer je Kute-PIN in om door te gaan.';

  @override
  String get stepUpDetailsChanged =>
      'Het bedrag, de prijs of de bestemming is gewijzigd nadat je bevestigde. Controleer de gegevens en bevestig opnieuw.';

  @override
  String get stepUpReviewAgain => 'Opnieuw controleren';

  @override
  String stepUpReasonSend(String amount) {
    return 'Bevestig het versturen van $amount';
  }

  @override
  String stepUpReasonBet(String amount) {
    return 'Bevestig een voorspelling van $amount';
  }

  @override
  String get stepUpReasonSell => 'Bevestig het verkopen van je positie';

  @override
  String stepUpReasonOrder(String market) {
    return 'Bevestig je $market-order';
  }

  @override
  String stepUpReasonDeposit(String amount) {
    return 'Bevestig je storting van $amount';
  }

  @override
  String stepUpReasonWithdraw(String amount) {
    return 'Bevestig je opname van $amount';
  }

  @override
  String get stepUpReasonRevealSeed => 'Toon je herstelzin';

  @override
  String stepUpReasonSwitchWallet(String name) {
    return 'Wissel naar $name';
  }

  @override
  String get stepUpReasonRemoveWallet => 'Deze wallet verwijderen';

  @override
  String get stepUpReasonBiometrics => 'Biometrisch ontgrendelen wijzigen';

  @override
  String get removeWalletNotBackedUpTitle =>
      'Er is geen back-up van deze wallet';

  @override
  String get removeWalletNotBackedUpBody =>
      'Verwijder je hem zonder je 12 woorden, dan krijg je hem niet meer terug.';

  @override
  String get removeWalletBackUpFirst => 'Eerst back-up maken';

  @override
  String get removeWalletAnyway => 'Toch verwijderen';

  @override
  String get pendingIntentExpired =>
      'Je wachtende order is verlopen. Bevestig opnieuw om hem te plaatsen.';

  @override
  String stepUpReasonBuilderOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bevestig je $count portfolio-orders',
      one: 'Bevestig je portfolio-order',
    );
    return '$_temp0';
  }

  @override
  String get builderLegApprovalExpired =>
      'Je goedkeuring is verlopen. Plaats deze order opnieuw.';

  @override
  String get stepUpApprovalExpired =>
      'Je goedkeuring is verlopen. Bevestig opnieuw om door te gaan.';

  @override
  String get feeUiEstimatedFee => 'Geschatte kosten';

  @override
  String get feeUiYouReceiveAtLeast => 'Je ontvangt minstens';

  @override
  String get feeUiShownBeforeYouConfirm => 'Getoond voordat je bevestigt';

  @override
  String get feeUiIncludedInTheAmountYouReceive =>
      'Inbegrepen in het bedrag dat je ontvangt';

  @override
  String get feeUiEstimateExactFeesShownBeforeYouConfirm =>
      'Schatting. De exacte kosten worden getoond voordat je bevestigt.';

  @override
  String get feeUiTakenFromTheAmountYouSend =>
      'Afgetrokken van het bedrag dat je verstuurt.';

  @override
  String feeUiKuteFeeWithRate(String rate) {
    return 'Kute-kosten ($rate)';
  }

  @override
  String feeUiFriendDiscountIncluded(String discount) {
    return 'Inclusief je vriendenkorting van $discount.';
  }

  @override
  String get feeUiUnavailable => 'Niet beschikbaar';

  @override
  String get feeUiEnterAnAmount => 'Voer een bedrag in';

  @override
  String get feeUiCalculating => 'Berekenen…';

  @override
  String get feeUiUnavailableRetry => 'Niet beschikbaar · Opnieuw';

  @override
  String get feeUiTotalUnavailable => 'Totaal niet beschikbaar';

  @override
  String get feeUiExchangeFeeEstimate => 'Geschatte wisselkosten';

  @override
  String get feeUiKuteFee => 'Kute-kosten';

  @override
  String get feeUiPolymarketFee => 'Polymarket-kosten';

  @override
  String get feeUiEstimatedProceedsAfterFees => 'Geschatte opbrengst na kosten';

  @override
  String get feeUiConversionFeeEstimate => 'Geschatte omzettingskosten';

  @override
  String get feeUiBridgeWithdrawalFee => 'Opnamekosten bridge';

  @override
  String get feeUiNetworkFee => 'Netwerkkosten';

  @override
  String get feeUiBitcoinNetworkFee => 'Bitcoin-netwerkkosten';

  @override
  String get feeUiShownOnLedgerBeforeSigning =>
      'Getoond op Ledger vóór ondertekenen';

  @override
  String get feeUiCoveredByRelayer => 'Betaald door relayer';

  @override
  String get feeUiPaidFee => 'Betaalde kosten';

  @override
  String get feeUiFeeRebate => 'Kostenrestitutie';

  @override
  String get feeUiPaidTradingFee => 'Betaalde orderkosten';

  @override
  String get feeUiNotReportedInActivity => 'Niet vermeld in activiteit';

  @override
  String get feeUiProviderQuote => 'Offerte provider';

  @override
  String get feeUiEntryHistoryUnavailable =>
      'Instapgeschiedenis niet beschikbaar';

  @override
  String get feeUiEntryCapitalUnavailable => 'Instapkapitaal niet beschikbaar';

  @override
  String get feeUiAvailableAfterSelling => 'Beschikbaar na verkoop';

  @override
  String get feeUiVsHoldingBitcoin => 'vs Bitcoin aanhouden';

  @override
  String get feeUiPositionVsHoldingBitcoin => 'Positie vs Bitcoin aanhouden';

  @override
  String get feeUiEstimatedDailyBitcoinPricesBeforeFees =>
      'Schatting · dagelijkse Bitcoin-koersen · vóór kosten';

  @override
  String get feeUiCurrentPositionDailyEntryBitcoinPricesBeforeFees =>
      'Huidige positie · dagelijkse instapkoersen Bitcoin · vóór kosten';

  @override
  String get feeUiAheadOfHoldingBitcoin => 'Beter dan Bitcoin aanhouden.';

  @override
  String get feeUiBehindHoldingBitcoin => 'Slechter dan Bitcoin aanhouden.';

  @override
  String get feeUiIncludedInTheConversionNetworkFeesAndExchangeRateSpreadMayAlsoApply =>
      'Inbegrepen in de omzetting. Er kunnen ook netwerkkosten en een wisselkoersspread gelden.';

  @override
  String get feeUiIfFilledAsATakerMakerFeesMayBeLower =>
      'Bij uitvoering als taker. Makerkosten kunnen lager zijn.';

  @override
  String get feeUiFinalFeeDependsOnTheFillPrice =>
      'De uiteindelijke kosten hangen af van de uitvoeringsprijs.';

  @override
  String get feeUiOnFilledTradeValueFinalFeesMayVaryRebatesAreNotDeducted =>
      'Over de uitgevoerde orderwaarde. Uiteindelijke kosten kunnen variëren. Restituties worden niet afgetrokken.';

  @override
  String get feeUiVenueFeeVariesByMarketKuteFeeShownBelow =>
      'Platformkosten verschillen per markt. Kute-kosten staan hieronder.';

  @override
  String get feeUiIncludesAnyKuteBuilderFee =>
      'Inclusief eventuele Kute-builderkosten.';

  @override
  String get feeUiTransferFee => 'Overboekingskosten';

  @override
  String get feeUiNotQuotedByVenue => 'Niet opgegeven door platform';

  @override
  String get coinLabelHint => 'Geef dit een naam';

  @override
  String get coinBlockHeight => 'Blokhoogte';

  @override
  String get coinsEmptyHint =>
      'Munten verschijnen hier zodra deze wallet is gesynchroniseerd.';

  @override
  String get coinLabelsLocal =>
      'Labels blijven op dit apparaat. Je herstelzin zet ze niet terug.';

  @override
  String get coinLabelInheritedHint =>
      'Laat leeg om het transactielabel te gebruiken.';

  @override
  String get coinLabelSaveFailed =>
      'Kan het label niet opslaan. Probeer het opnieuw.';

  @override
  String get coinAddTransactionLabel => 'Transactie labelen';

  @override
  String get coinTransactionLabel => 'Transactielabel';

  @override
  String get coinDetails => 'Muntdetails';

  @override
  String get coinAddLabel => 'Munt labelen';

  @override
  String get coinLabel => 'Muntlabel';

  @override
  String get coinOutput => 'Output';

  @override
  String get coinSelection => 'Muntselectie';

  @override
  String get coinSelectionAutomatic => 'Automatisch';

  @override
  String get coinSelectionHelp =>
      'Kies de munten die je wilt uitgeven. Selecteer niets voor automatische selectie.';

  @override
  String get coinSelectionInsufficient =>
      'Geselecteerde munten moeten de betaling en netwerkkosten dekken.';

  @override
  String get feeUiAddFundsToContinue => 'Voeg geld toe om door te gaan';

  @override
  String get feeUiPriceUnavailable => 'Prijs niet beschikbaar';

  @override
  String get feeUiEstimateUnavailable => 'Schatting niet beschikbaar';

  @override
  String get feeUiVariesByMarket => 'Verschilt per markt';

  @override
  String get feeUiAvailableAfterAccountSetup =>
      'Beschikbaar na instellen rekening';

  @override
  String get feeUiChooseALargerAmount => 'Kies een hoger bedrag';

  @override
  String get feeUiShownInCashApp => 'Getoond in Cash App';

  @override
  String get feeUiInsufficientBalance => 'Onvoldoende saldo';

  @override
  String get feeUiUpdatingBalance => 'Saldo bijwerken';

  @override
  String get feeUiBalanceUnavailable => 'Saldo niet beschikbaar';

  @override
  String get walletImportedConfirmation => 'Wallet geïmporteerd';

  @override
  String get errorCopyGeneric => 'Er ging iets mis. Probeer het opnieuw.';

  @override
  String get errorCopyOffline =>
      'Je lijkt offline te zijn. Controleer je verbinding en probeer het opnieuw.';

  @override
  String get errorCopyTimeout => 'Dat duurde te lang. Probeer het opnieuw.';

  @override
  String get errorCopyLocked =>
      'Ontgrendel eerst Kute en probeer het dan opnieuw.';

  @override
  String get errorCopyBusy =>
      'Je wallet synchroniseert nog. Probeer het zo opnieuw.';

  @override
  String get errorCopyInsufficientFunds =>
      'Niet genoeg saldo voor dit bedrag en de netwerkkosten.';

  @override
  String get errorCopyInvalidInput =>
      'Controleer wat je hebt ingevoerd en probeer het opnieuw.';

  @override
  String get sendAmountUnitTitle => 'Bedrag in';

  @override
  String get sendAmountUnitSubtitle =>
      'Kies de eenheid waarin je het bedrag wilt typen.';

  @override
  String get sendUnitSats => 'Bitcoin, in sats';

  @override
  String get sendUnitBtc => 'Bitcoin';

  @override
  String get currencyNameUsd => 'Amerikaanse dollar';

  @override
  String get currencyNameEur => 'Euro';

  @override
  String get currencyNameBrl => 'Braziliaanse real';

  @override
  String get currencyNameGbp => 'Brits pond';

  @override
  String get currencyNameChf => 'Zwitserse frank';

  @override
  String get chartToolTrendLine => 'Trendlijn';

  @override
  String get chartToolLevel => 'Horizontaal niveau';

  @override
  String get chartToolRay => 'Straal';

  @override
  String get chartToolRectangle => 'Rechthoek';

  @override
  String get chartToolFibonacci => 'Fibonacci-retracement';

  @override
  String get chartToolText => 'Tekstnotitie';

  @override
  String get chartToolHorizontalRay => 'Horizontale straal';

  @override
  String get chartToolVerticalLine => 'Verticale lijn';

  @override
  String get chartToolExtendedLine => 'Verlengde lijn';

  @override
  String get chartToolParallelChannel => 'Parallel kanaal';

  @override
  String get chartToolLongPosition => 'Longpositie';

  @override
  String get chartToolShortPosition => 'Shortpositie';

  @override
  String get chartToolPriceRange => 'Prijsbereik';

  @override
  String get chartToolDateRange => 'Datumbereik';

  @override
  String get chartToolDateAndPriceRange => 'Datum- en prijsbereik';

  @override
  String get chartToolsButton => 'Tools';

  @override
  String get chartStyleTitle => 'Grafiekstijl';

  @override
  String get hlAdvancedChart => 'Geavanceerde grafiek';

  @override
  String get optionAdvancedChartSub => 'Tekeningen en indicatoren';

  @override
  String get optionAboutMarketSub => 'Statistieken en orderboek';

  @override
  String get optionAddMarginSub => 'Verder van liquidatie';

  @override
  String get optionPositionDetailsSub => 'Omvang, instap en funding';

  @override
  String optionEndsOn(String date) {
    return 'Eindigt $date';
  }

  @override
  String optionEndedOn(String date) {
    return 'Afgelopen op $date';
  }

  @override
  String get optionHowItResolves => 'Hoe de uitslag wordt bepaald';

  @override
  String get optionViewMarketSub => 'Grafiek en kansen';

  @override
  String get optionPredictionDetailsSub => 'Aandelen en betaalde prijs';

  @override
  String get optionProtectSellSub => 'Verkopen voor je eigen prijs';

  @override
  String get chartStyleCandles => 'Candles';

  @override
  String get chartStyleHollow => 'Holle candles';

  @override
  String get chartStyleBars => 'Staven';

  @override
  String get chartStyleHeikinAshi => 'Heikin Ashi';

  @override
  String get chartStyleLine => 'Lijn';

  @override
  String get chartStyleArea => 'Vlak';

  @override
  String get chartStyleBaseline => 'Basislijn';

  @override
  String get chartToolGroupLines => 'Lijnen';

  @override
  String get chartToolGroupShapes => 'Vormen';

  @override
  String get chartToolGroupPositions => 'Posities';

  @override
  String get chartToolGroupMeasure => 'Meten';

  @override
  String get chartToolGroupNotes => 'Notities';

  @override
  String chartHintTapToPlace(String tool) {
    return 'Tik op de grafiek om te plaatsen: $tool';
  }

  @override
  String chartHintDragToPlace(String tool) {
    return 'Sleep over de grafiek om te tekenen: $tool';
  }

  @override
  String get chartHintAdjust =>
      'Sleep een handgreep om aan te passen. Sleep de lijn om hem te verplaatsen.';

  @override
  String get chartHintPickTool =>
      'Kies een tool, of tik op een tekening om die te bewerken.';

  @override
  String get chartMoveOrderTitle => 'Order verplaatsen';

  @override
  String get chartMoveOrderCta => 'Order verplaatsen';

  @override
  String chartOrderMoved(String price) {
    return 'Order verplaatst naar $price';
  }

  @override
  String get chartOrderMoveFailed =>
      'De order kon niet worden verplaatst. Hij staat nog op dezelfde plek.';

  @override
  String get chartUndo => 'Ongedaan maken';

  @override
  String get chartRedo => 'Opnieuw doen';

  @override
  String get chartDelete => 'Tekening verwijderen';

  @override
  String get chartMagnet => 'Uitlijnen op candleprijzen';

  @override
  String get chartNoteHint => 'Voeg een notitie toe aan deze grafiek';

  @override
  String get chartEditNote => 'Notitie bewerken';

  @override
  String get chartNeutralColor => 'Neutrale kleur';

  @override
  String get chartUpColor => 'Groen';

  @override
  String get chartDownColor => 'Rood';

  @override
  String get chartHighlightColor => 'Amber';

  @override
  String get chartVolume => 'Volume';

  @override
  String get chartLogScale => 'Logschaal';

  @override
  String get chartVwapWindow => 'VWAP over de getoonde candles';

  @override
  String get chartIndicators => 'Indicatoren';

  @override
  String get chartInterval => 'Interval';

  @override
  String get chartIntervalMinute => '1 minuut';

  @override
  String get chartIntervalMinuteHint => 'Live bewegingen';

  @override
  String get chartIntervalFiveMinutes => '5 minuten';

  @override
  String get chartIntervalFiveMinutesHint => 'Bewegingen vandaag';

  @override
  String get chartIntervalFifteenMinutes => '15 minuten';

  @override
  String get chartIntervalFifteenMinutesHint => 'De laatste dag';

  @override
  String get chartIntervalHour => '1 uur';

  @override
  String get chartIntervalHourHint => 'De afgelopen dagen';

  @override
  String get chartIntervalFourHours => '4 uur';

  @override
  String get chartIntervalFourHoursHint => 'De laatste weken';

  @override
  String get chartIntervalDay => '1 dag';

  @override
  String get chartIntervalDayHint => 'De afgelopen maanden';

  @override
  String get chartIntervalWeek => '1 week';

  @override
  String get chartIntervalWeekHint => 'Op de lange termijn';

  @override
  String get chartSelectTool => 'Tekeningen selecteren en bewerken';

  @override
  String get chartStopDrawing => 'Stoppen met tekenen';

  @override
  String get chartRemoveAllTitle => 'Alle tekeningen verwijderen';

  @override
  String get chartRemoveAllBody =>
      'Alle tekeningen op deze grafiek worden verwijderd. Met Ongedaan maken haal je ze terug zolang de grafiek open blijft.';

  @override
  String get chartRemoveAllCta => 'Alles verwijderen';

  @override
  String get portfolioPerformanceUnavailable => 'Rendement niet beschikbaar';

  @override
  String get portfolioStatRealized => 'Gerealiseerde winst';

  @override
  String get portfolioStatAmountPredicted => 'Bedrag in voorspellingen';

  @override
  String get portfolioStatCount => 'Voorspellingen';

  @override
  String portfolioPredictionEntry(String shares, String price) {
    return '$shares aandelen voor $price';
  }

  @override
  String get ledgerBetReviewTitle => 'Voorspelling controleren';

  @override
  String get ledgerBetMaxSpend => 'Maximale uitgave';

  @override
  String get ledgerBetMinShares => 'Minimum aandelen vóór kosten';

  @override
  String get ledgerBetWorstPrice => 'Maximale prijs';

  @override
  String get ledgerBetVerifyCash =>
      'Verbind Ledger om je Voorspellingen-saldo en open orders te verifiëren.';

  @override
  String get ledgerBetCashUnavailable =>
      'Je Voorspellingen-saldo en open orders konden niet worden geverifieerd. Probeer het opnieuw.';

  @override
  String get ledgerBetInsufficientCash =>
      'Deze voorspelling is hoger dan je beschikbare cash. Stort eerst of maak aangekomen geld beschikbaar.';

  @override
  String get ledgerBetPending =>
      'Een eerdere voorspelling wordt nog bevestigd. Controleer de status voordat je een nieuwe plaatst.';

  @override
  String get ledgerBetSubmitted => 'Voorspelling ingediend';

  @override
  String get ledgerBetDetailsChanged =>
      'De markt- of rekeninggegevens zijn gewijzigd. Controleer de voorspelling opnieuw.';

  @override
  String get ledgerBetUnavailable =>
      'Deze Ledger-rekening kan nog geen voorspellingen plaatsen.';

  @override
  String get ledgerBetCheckStatus => 'Status voorspelling controleren';

  @override
  String get chartPriceDelayed => 'Prijs vertraagd';

  @override
  String get chartMaxLeverage => 'Maximale hefboom';

  @override
  String get chartInstrument => 'Instrument';

  @override
  String get chartYourInvestment => 'Je belegging';

  @override
  String get chartBoughtAt => 'Gekocht voor';

  @override
  String get chartSoldAt => 'Verkocht voor';

  @override
  String get chartManage => 'Beheren';

  @override
  String get chartPositionSize => 'Positiegrootte';

  @override
  String get chartLeverage => 'Hefboom';

  @override
  String get chartLiquidationPrice => 'Liquidatieprijs';

  @override
  String get chartYouHold => 'Je bezit';

  @override
  String polyPosIfReaches(String side) {
    return 'Als $side staat op';
  }

  @override
  String get polyPosWorthNow => 'Nu waard';

  @override
  String get polyPosWorthThen => 'Dan waard';

  @override
  String get polyPosNow => 'Nu';

  @override
  String polyPosIfWins(String side) {
    return 'Als $side wint';
  }

  @override
  String polyPosSetSellAt(String percent) {
    return 'Verkoop instellen op $percent%';
  }

  @override
  String polyPosSinceBoughtAt(String price) {
    return 'sinds je kocht voor $price';
  }

  @override
  String get polyPosDragHint =>
      'Sleep de naald om te zien wat het waard zou zijn';

  @override
  String polyPosChangeSince(String percent, String price) {
    return '$percent sinds $price';
  }

  @override
  String polyPosYourAvg(String price) {
    return 'Jouw gem. $price';
  }

  @override
  String get chartNoData => 'Geen grafiekgegevens';

  @override
  String get ledgerBetPrepared =>
      'Uitgeven ingeschakeld. Controleer je voorspelling om door te gaan.';

  @override
  String get moveAddPredictions => 'Toevoegen aan Voorspellingen';

  @override
  String get moveAddInvesting => 'Toevoegen aan Beleggen';

  @override
  String get moveWithdrawPredictions => 'Opnemen uit Voorspellingen';

  @override
  String get moveWithdrawInvesting => 'Opnemen uit Beleggen';

  @override
  String get moveBuyBitcoin => 'Bitcoin kopen';

  @override
  String get dollarDeposit => 'Storting in Dollars';

  @override
  String get dollarWithdrawal => 'Dollaropname';

  @override
  String get moveSellBitcoin => 'Bitcoin verkopen';

  @override
  String get moveTransfer => 'Geld verplaatsen';

  @override
  String get moveVerb => 'Verplaatsen';

  @override
  String get moveToBitcoin => 'Naar Bitcoin zetten';

  @override
  String get moveAdd => 'Toevoegen';

  @override
  String get moveWithdraw => 'Opnemen';

  @override
  String get moveBuy => 'Kopen';

  @override
  String get moveSell => 'Verkopen';

  @override
  String get moveFailure =>
      'De verplaatsing kon niet worden voltooid. Controleer de status voordat je het opnieuw probeert.';

  @override
  String get moveInvestingBalance => 'Je Beleggen-saldo';

  @override
  String moveAmountArrived(String amount) {
    return '$amount aangekomen op je bestedingsrekening';
  }

  @override
  String moveAmountSentWallet(String amount, String name) {
    return '$amount verstuurd naar $name. Wacht op bevestiging.';
  }

  @override
  String recoveryCandidateBalance(String amount, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transacties',
      one: '1 transactie',
    );
    return '$amount · $_temp0';
  }

  @override
  String get ledgerBetEnableSpending => 'Uitgeven voor voorspellingen toestaan';

  @override
  String get ledgerSummaryContracts => 'Toegestane contracten';

  @override
  String get ledgerPmEnableShareTrading => 'Verkopen en uitbetalen toestaan';

  @override
  String get feeBitcoinNetwork => 'Bitcoin-netwerk';

  @override
  String get feeLightningNetwork => 'Lightning-betaling';

  @override
  String get feePredictions => 'Handel in voorspellingen';

  @override
  String get feeConversion => 'Valutaomzetting';

  @override
  String get feeApp => 'App-kosten';

  @override
  String get feeNoHistory => 'Geen kosten in deze periode';

  @override
  String get feeTotalPaid => 'Totale kosten';

  @override
  String feeShareOfTotal(String share) {
    return '$share% van totaal';
  }

  @override
  String feeTransactionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transacties',
      one: '1 transactie',
    );
    return '$_temp0';
  }

  @override
  String chartLastMinutes(int count) {
    return 'Laatste $count minuten';
  }

  @override
  String get investingMinimumOrderUnknown => 'Onder de minimale ordergrootte.';

  @override
  String investingMinimumOrder(String amount) {
    return 'Het minimum is $amount.';
  }

  @override
  String investingMinimumScaleOrder(String amount) {
    return 'Elke order moet minstens $amount zijn.';
  }

  @override
  String investingFundingFromBalance(String amount) {
    return '$amount wordt van je Beleggen-saldo afgehaald.';
  }

  @override
  String get investingThinMarket =>
      'Deze markt is nu dun. Je kunt een slechtere prijs krijgen dan getoond.';

  @override
  String get investingFeeApprovalFailed =>
      'Kostengoedkeuring is niet voltooid. Probeer het opnieuw.';

  @override
  String get investingFeeSettingsUnavailable =>
      'Kosteninstellingen voor Beleggen konden niet worden geverifieerd. Probeer het opnieuw.';

  @override
  String get investingViewOrders => 'Orders bekijken';

  @override
  String get investingViewPositions => 'Posities bekijken';

  @override
  String get investingBought => 'Gekocht';

  @override
  String get investingSold => 'Verkocht';

  @override
  String get investingBalanceUpdating => 'Je saldo wordt zo bijgewerkt.';

  @override
  String get investingNoFillConfirmed => 'Geen uitvoering bevestigd';

  @override
  String get investingPartiallyClosed => 'Gedeeltelijk gesloten';

  @override
  String get investingPositionClosed => 'Positie gesloten';

  @override
  String get investingAmountClosed => 'Gesloten bedrag';

  @override
  String get investingExitPrice => 'Uitstapprijs';

  @override
  String get investingProfitBeforeCosts =>
      'Winst / verlies (vóór kosten en funding)';

  @override
  String get investingStillOpen => 'Nog open';

  @override
  String get investingOrderAccepted => 'Order geplaatst';

  @override
  String get investingCloseOrderAccepted => 'Sluitorder geplaatst';

  @override
  String get investingOrderPendingFill =>
      'Je order is geaccepteerd. Hij kan geleidelijk worden uitgevoerd. Je kunt hem bekijken of annuleren in Beleggen.';

  @override
  String get investingCurrentPrice => 'Huidige prijs';

  @override
  String get investingInsufficientBalance =>
      'Niet genoeg saldo voor deze order.';

  @override
  String get investingTradeRejected =>
      'Het platform heeft dit verzoek afgewezen. Controleer je orders voordat je het opnieuw probeert.';

  @override
  String get investingSubmissionUnknown =>
      'Het platform heeft het resultaat niet bevestigd. Controleer je orders en saldo voordat je het opnieuw probeert.';

  @override
  String get betConfirmingWithVenue => 'Bevestigen bij Polymarket…';

  @override
  String get investingConfirmingWithExchange => 'Bevestigen bij het platform…';

  @override
  String get investingOrderNotPlaced =>
      'Deze order is niet doorgegaan. Er is niets geplaatst.';

  @override
  String get investingApprovalExpired =>
      'Goedkeuring verlopen. Controleer de order en keur hem opnieuw goed.';

  @override
  String investingLeverageCapped(int max) {
    return 'Kute beperkt de hefboom in jouw regio tot ${max}x.';
  }

  @override
  String get investingMarginMode => 'Margemodus';

  @override
  String get investingCrossMargin => 'Gedeeld saldo';

  @override
  String get investingIsolatedMargin => 'Apart saldo';

  @override
  String get investingReturnOnInvestment => 'Rendement op belegging';

  @override
  String get investingCollateral => 'Onderpand';

  @override
  String get investingFundingPaid => 'Funding betaald';

  @override
  String get investingFundingReceived => 'Funding ontvangen';

  @override
  String get investingDepositsUnavailable =>
      'Stortingen in Beleggen zijn tijdelijk niet beschikbaar';

  @override
  String get investingWithdrawalsUnavailable =>
      'Opnames uit Beleggen zijn tijdelijk niet beschikbaar';

  @override
  String get betReceiptCost => 'Kosten';

  @override
  String get betReceiptPayout => 'Uitbetaling als je wint';

  @override
  String get betReceiptUpdating => 'Eindbedragen worden bijgewerkt.';

  @override
  String get betViewPrediction => 'Voorspelling bekijken';

  @override
  String get betSaleProceeds => 'Opbrengst vóór kosten';

  @override
  String get betSaleReturn => 'Geschatte winst / verlies vóór kosten';

  @override
  String get betAddFundsToPredict => 'Voeg geld toe om te voorspellen';

  @override
  String get betMarketNotReady =>
      'Deze markt is nog niet open. Probeer het zo opnieuw.';

  @override
  String get betSaleNoBuyers =>
      'Niemand koopt deze uitkomst op dit moment. Je kunt wachten of je aandelen houden.';

  @override
  String get betSaleTooThin =>
      'Er zijn niet genoeg kopers tegen deze prijs. Probeer een kleiner bedrag of wacht.';

  @override
  String get betSaleBalanceChanged =>
      'Je beschikbare aandelen zijn gewijzigd. Vernieuw je positie en controleer opnieuw.';

  @override
  String get betMarketEndedReview =>
      'Deze markt is afgelopen. Vernieuw je positie om de beschikbare acties te zien.';

  @override
  String get betApprovalRefresh =>
      'Je goedkeuring kon niet worden geverifieerd. Controleer de actie opnieuw.';

  @override
  String get betActionNotCompleted =>
      'Deze actie is niet voltooid. Controleer je saldo en activiteit voordat je het opnieuw probeert.';

  @override
  String get investingPerps => 'Perps';

  @override
  String get investingCrypto => 'Crypto';

  @override
  String get investingSpot => 'Spot';

  @override
  String get investingStocks => 'Aandelen';

  @override
  String get investingCommodities => 'Grondstoffen';

  @override
  String get investingIndices => 'Indices';

  @override
  String get investingPrelaunch => 'Pre-launch';

  @override
  String get investingHip3 => 'HIP-3';

  @override
  String get investingKindOwn => 'Spot';

  @override
  String get investingLowLiquidity => 'Lage liquiditeit';

  @override
  String get investingStats => 'Statistieken';

  @override
  String investingAboutMarket(String name) {
    return 'Over $name';
  }

  @override
  String get investingKindLeveraged => 'Perp';

  @override
  String investingSlipHoldingCost(String amount) {
    return 'Aanhouden kost tegen het huidige tarief ongeveer $amount per dag.';
  }

  @override
  String investingSlipHoldingPaid(String amount) {
    return 'Tegen het huidige tarief ontvangt deze positie ongeveer $amount per dag, en dat kan omslaan in kosten.';
  }

  @override
  String get investingCancelled => 'Order geannuleerd';

  @override
  String get investingAllCancelled => 'Orders geannuleerd';

  @override
  String get investingRecurringStopped => 'Order gestopt';

  @override
  String get investingCancelUnconfirmed =>
      'Annulering is niet bevestigd. Controleer je open orders voordat je het opnieuw probeert.';

  @override
  String get investingOrderType => 'Ordertype';

  @override
  String get investingReference => 'Orderreferentie';

  @override
  String get investingCloseRemainderNote =>
      'Je saldo wordt zo bijgewerkt. Controleer open orders op een resterende sluitorder.';

  @override
  String get betSalePending => 'Verkoopstatus in behandeling';

  @override
  String get betSalePendingDetail =>
      'Er is nog geen uitvoering bevestigd. Controleer je posities en open orders voordat je het opnieuw probeert.';

  @override
  String get betClaimUpdating =>
      'Claim bevestigd. Het bijgeschreven bedrag wordt bijgewerkt.';

  @override
  String get betClaimAdded => 'Toegevoegd aan je Voorspellingen-saldo.';

  @override
  String get investingCancellationIncomplete =>
      'Sommige orders konden niet worden herkend. Er is niets geannuleerd. Vernieuw je orders en probeer het opnieuw.';

  @override
  String get investingOrderCount => 'Orders';

  @override
  String get investingCancellationDetails =>
      'Bedragen die al zijn uitgevoerd, blijven op je rekening.';

  @override
  String get betPreviousOrderChecked =>
      'Vorige order gecontroleerd. Controleer je orders en saldo voordat je doorgaat.';

  @override
  String get walletPortfolioAction => 'Portfolio';

  @override
  String get seeFullPortfolioAndActivity =>
      'Volledig portfolio en activiteit zien';

  @override
  String get walletActionsWalletChanged =>
      'De wallet is gewijzigd. Open het actiemenu opnieuw om door te gaan.';

  @override
  String get ledgerBuilderReviewEach =>
      'Controleer elke voorspelling op je Ledger. Een instelstap of onzekere indiening pauzeert het portfolio.';

  @override
  String get ledgerBuilderCashUnknown =>
      'Verbind je Ledger om het beschikbare geld te verifiëren.';

  @override
  String get builderRunPaused =>
      'Portfolio gepauzeerd. Controleer de status hierboven voordat je doorgaat.';

  @override
  String get builderRunReviewRemaining =>
      'Resterende voorspellingen controleren';

  @override
  String get builderRunSummary => 'Portfolio-indieningen';

  @override
  String get builderOrderStatusPending =>
      'Orderstatus in behandeling. Controleer de status voordat je doorgaat.';

  @override
  String get investingTwapPending =>
      'Je vorige getimede order loopt mogelijk al. Nieuwe getimede orders zijn geblokkeerd tot de status bekend is. Controleer je Hyperliquid-account voordat je doorgaat.';

  @override
  String get investingTwapPreviouslyAccepted =>
      'De vorige getimede order is geaccepteerd. Er is geen nieuwe order verstuurd. Controleer je account voordat je er nog een plaatst.';

  @override
  String get investingTwapPreviouslyRejected =>
      'De vorige getimede order is niet geaccepteerd. Er is geen nieuwe order verstuurd. Controleer de order voordat je het opnieuw probeert.';

  @override
  String get investingTwapPreviouslyExpired =>
      'De periode van de vorige getimede order is afgelopen en het resultaat is nooit bevestigd. Er is geen nieuwe order verstuurd. Controleer je Hyperliquid-account op uitvoeringen voordat je er nog een plaatst.';

  @override
  String get investingTotal => 'Totaal Beleggen';

  @override
  String get predictionsTotal => 'Totaal Voorspellingen';

  @override
  String investingInOpenOrders(String amount) {
    return '$amount in open orders';
  }

  @override
  String get portfolioTabOpen => 'Open';

  @override
  String get portfolioTabOrders => 'Orders';

  @override
  String get portfolioTabStatistics => 'Statistieken';

  @override
  String get portfolioBalanceDollars => 'Dollars';

  @override
  String get portfolioRebalance => 'Herbalanceren';

  @override
  String get portfolioRebalanceMoving => 'Naar USDB onderweg…';

  @override
  String get portfolioRebalanceMovingMinutes =>
      'Naar USDB onderweg… duurt een paar minuten';

  @override
  String get portfolioRebalanceHeldOrders => 'Vastgehouden door open orders';

  @override
  String get portfolioRebalanceHeldMargin =>
      'Aangehouden als marge voor open posities';

  @override
  String get portfolioRebalanceBelowMinimum =>
      'Onder het minimum om te verplaatsen';

  @override
  String get portfolioRebalanceNotNow =>
      'Kon nu niet verplaatsen. Tik op Herbalanceren om het opnieuw te proberen.';

  @override
  String get sendMoreThanAvailable => 'Dat is meer dan je beschikbaar hebt.';

  @override
  String get receiveRequestAmount => 'Bedrag vragen';

  @override
  String get sendRecentRecipients => 'Recent';

  @override
  String get sendClipboardAddressFound =>
      'Adres gevonden op klembord. Gebruiken?';

  @override
  String get useIt => 'Gebruiken';

  @override
  String get sendFailedTitle => 'Betaling niet verstuurd';

  @override
  String get scannerCameraAccessOff =>
      'Cameratoegang staat uit. Open Instellingen om die toe te staan.';

  @override
  String get openSettings => 'Instellingen openen';

  @override
  String get sendChooseAccountFirst =>
      'Kies een beschikbare rekening voordat je verstuurt.';

  @override
  String get sendWaitForFee =>
      'Wacht op de netwerkkosten en controleer dan de betaling.';

  @override
  String get sendFeeEstimateFailed => 'Kan de netwerkkosten niet schatten.';

  @override
  String get lightningInvoiceMemo => 'Betaling aan een Kute-gebruiker';

  @override
  String get sendEstimatedNetworkFee => 'Geschatte netwerkkosten';

  @override
  String get searchInvestmentsHint => 'Zoek beleggingen';

  @override
  String get searchPredictionsHint => 'Zoek voorspellingen';

  @override
  String get assetDollars => 'Dollars';

  @override
  String get moveSourceDollarsSubtitle => 'Betaal met je Dollars-saldo';

  @override
  String hwSignKeepDeviceNearby(String device) {
    return 'Houd $device in de buurt en ontgrendeld.';
  }

  @override
  String get hwSignUnlockJadeTitle => 'Ontgrendel je Jade';

  @override
  String get hwSignUnlockJadeBody => 'Voer je PIN in op het apparaat.';

  @override
  String get hwSignReadyTitle => 'Klaar om te versturen';

  @override
  String get hwSignReadyBody =>
      'Je apparaat heeft ondertekend. Er gaat niets uit je wallet totdat je verstuurt.';

  @override
  String get hwSignSendingTitle => 'Je betaling versturen';

  @override
  String get hwSignSendingBody =>
      'Dit duurt een paar seconden. Houd de app open.';

  @override
  String get usdSendTitle => 'Dollars versturen';

  @override
  String get usdSendPickCoin =>
      'Kies wat de ontvanger krijgt. Je dollars worden onderweg omgezet.';

  @override
  String get usdSendAddressHint => 'Plak het adres van de ontvanger';

  @override
  String usdSendAddressWrongNetwork(String network) {
    return 'Dat is geen $network-adres.';
  }

  @override
  String get usdSendRoutesUnavailable =>
      'Bestemmingen worden nog geladen. Probeer het zo opnieuw.';

  @override
  String get usdSendDestinationsUnavailable =>
      'Nu geen bestemmingen beschikbaar. Controleer je verbinding en probeer het opnieuw.';

  @override
  String usdSendMinimum(String amount) {
    return 'Je kunt minimaal $amount versturen.';
  }

  @override
  String get usdSendNotEnough => 'Je hebt niet zoveel dollars.';

  @override
  String get usdSendFailed =>
      'Versturen mislukt. Je dollars zijn niet verplaatst.';

  @override
  String get receiveOneOffTag => 'één betaling';

  @override
  String receiveOneOffExpiresIn(String time) {
    return 'Verloopt over $time';
  }

  @override
  String get receiveOneOffLateDepositRepriced =>
      'Late stortingen kunnen een andere prijs krijgen.';

  @override
  String get quotedReceiveWrongCoinWarning =>
      'Verkeerde munt of netwerk? Je geld kan verloren gaan.';

  @override
  String get receiveOneOffNewAddress => 'Nieuw adres aanvragen';

  @override
  String get usdFlowStepCoin => 'Kies een munt';

  @override
  String get usdSendAmountSubtitle => 'Hoeveel dollars verstuur je?';

  @override
  String get usdReceiveTitle => 'Dollars ontvangen';

  @override
  String get usdReceivePickCoin =>
      'Kies wat er naar je wordt verstuurd. Het komt binnen als dollars.';

  @override
  String get usdReceiveRoutesUnavailable =>
      'Munten worden nog geladen. Probeer het zo opnieuw.';

  @override
  String get usdReceiveCoinsUnavailable =>
      'Nu geen munten beschikbaar. Controleer je verbinding en probeer het opnieuw.';

  @override
  String get usdReceiveShareStep => 'Deel dit';

  @override
  String usdReceiveShareSubtitle(String asset, String network) {
    return 'Stuur alleen $asset op $network naar dit adres.';
  }

  @override
  String get usdReceiveCreating => 'Je adres wordt ingesteld.';

  @override
  String get receiveAlsoAccepts => 'Accepteert ook';

  @override
  String receiveAlsoAcceptsMore(int count) {
    return '+$count';
  }

  @override
  String get receiveCoinsLoading =>
      'Munten worden nog geladen. Probeer het zo opnieuw.';

  @override
  String get receiveAlsoAcceptsSubtitle =>
      'Kies wat er naar je wordt verstuurd. Het komt binnen als bitcoin.';

  @override
  String get receivePickNetwork => 'Welk netwerk?';

  @override
  String get betAdvancedSale => 'Geavanceerde verkoop';

  @override
  String get betSaleStatusChecked => 'Verkoopstatus gecontroleerd';

  @override
  String get betSaleStatusCheckedDetail =>
      'Bekijk je posities en open orders om te zien waar de verkoop is beland.';

  @override
  String get betSoldConfirming => 'Verkocht · bevestigen';

  @override
  String get betSaleNotMatched =>
      'Er waren geen kopers meer tegen jouw prijs, dus er is niets verkocht. Je aandelen zijn veilig.';

  @override
  String get betSaleFailedOnChain =>
      'De verkoop is gematcht, maar ging niet door op het netwerk. Je aandelen zijn nog steeds van jou.';

  @override
  String betLimitSellPartial(
      String sold, String total, String price, String remaining) {
    return '$sold van $total aandelen verkocht tegen $price. $remaining aandelen staan nog te koop tegen jouw prijs.';
  }

  @override
  String get betSaleSettlingNote =>
      'Wordt afgewikkeld op het netwerk. Je saldo wordt zo bijgewerkt.';

  @override
  String get betPlacingPrediction => 'Voorspelling plaatsen…';

  @override
  String get betMatchedConfirming => 'Gematcht · bevestigen';

  @override
  String get betSettingUpWallet => 'Je voorspellingenwallet wordt ingesteld…';

  @override
  String get betSetupSlow =>
      'Je Voorspellingen-rekening wordt nog ingesteld. Dit kan een minuut duren. Probeer het zo opnieuw.';

  @override
  String get betSetupFailed =>
      'Je Voorspellingen-rekening kon niet volledig worden ingesteld. Je geld is veilig. Probeer het opnieuw.';

  @override
  String get betVenueBalanceRefused =>
      'Niet genoeg saldo of toestemming voor deze markt. Je geld is veilig. Probeer een kleiner bedrag.';

  @override
  String get betVenueSettling =>
      'Polymarket verrekent nog een eerdere transactie op je saldo. Je geld is veilig. Probeer het zo meteen opnieuw.';

  @override
  String get betDepositStillConverting =>
      'Je storting wordt nog klaargemaakt voor gebruik. Probeer het zo opnieuw.';

  @override
  String get betPreviousStillPlacing =>
      'Je laatste voorspelling wordt nog geplaatst. Controleer zo de status.';

  @override
  String get betApprovingSpend => 'Goedkeuren…';

  @override
  String betBuyPartialMarket(String bought, String total, String price) {
    return '$bought van $total aandelen gekocht tegen $price. Er waren geen verkopers meer tegen jouw prijs, dus de rest is niet gekocht.';
  }

  @override
  String betSellPartialMarket(String sold, String total, String price) {
    return '$sold van $total aandelen verkocht tegen $price. Er waren geen kopers meer tegen jouw prijs, dus de rest is niet verkocht.';
  }

  @override
  String betBuyPartialLimit(String bought, String total, String price) {
    return '$bought van $total aandelen gekocht tegen $price. De rest wacht tegen jouw prijs in Open orders.';
  }

  @override
  String get betBuyNotMatched =>
      'Er waren geen verkopers meer tegen jouw prijs, dus er is niets gekocht. Je geld is niet uitgegeven.';

  @override
  String get betBuyFailedOnChain =>
      'De voorspelling is gematcht, maar ging niet door op het netwerk. Je geld is niet uitgegeven.';

  @override
  String get sendAlsoSendsTo => 'Verstuurt ook naar';

  @override
  String get ledgerSellOrderType => 'Ordertype';

  @override
  String get ledgerSellAdvancedFixedNote =>
      'Deze voorwaarden liggen vast. Je Ledger controleert en ondertekent precies deze order.';

  @override
  String get betSharesToSell => 'Te verkopen aandelen';

  @override
  String get betPricePerShare => 'Prijs per aandeel';

  @override
  String get betOrderDuration => 'Looptijd';

  @override
  String get betUntilCanceled => 'Tot annulering';

  @override
  String get advancedFillsNow => 'Direct uitgevoerd';

  @override
  String get advancedRests => 'Wacht in het boek';

  @override
  String get betLimitOrderFilled => 'Limietorder uitgevoerd';

  @override
  String betLimitBoughtShares(String shares, String outcome, String price) {
    return '$shares aandelen $outcome gekocht voor $price';
  }

  @override
  String betLimitPriceSteps(String step) {
    return 'Kies een prijs in stappen van $step.';
  }

  @override
  String betLimitPriceRange(String low, String high) {
    return 'Kies een prijs van $low tot $high.';
  }

  @override
  String betLimitMinimumShares(String count) {
    return 'De kleinste order hier is $count aandelen.';
  }

  @override
  String betSharesInOpenOrders(String count) {
    return '$count aandelen in open orders';
  }

  @override
  String betSellFreeShares(String count) {
    return 'Er zijn maar $count aandelen vrij om te verkopen. De rest zit in je open orders.';
  }

  @override
  String get ordersCancelAllTitle => 'Alle orders annuleren?';

  @override
  String ordersCancelAllBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dit verwijdert $count open orders:',
      one: 'Dit verwijdert 1 open order:',
    );
    return '$_temp0';
  }

  @override
  String get ordersKeep => 'Orders houden';

  @override
  String get betOrderTypeRow => 'Ordertype';

  @override
  String get betReservedRow => 'Gereserveerd';

  @override
  String get betProceedsToPredictions => 'Naar Voorspellingen';

  @override
  String get betYourPosition => 'Je positie';

  @override
  String get betAdvancedSaleSellingAll => 'Je hele positie verkopen';

  @override
  String get moveWithdrawDestinationHint =>
      'Kies wat er op je bestedingsrekening binnenkomt.';

  @override
  String get moveDestDollarsSubtitle => 'Naar je Dollars-saldo';

  @override
  String get moveConversionOngoing => 'Omzetting bezig';

  @override
  String get quotedReceiveExpired =>
      'Dit adres is verlopen. Stuur geen nieuwe betaling. Controleer Activiteit als je al hebt betaald.';

  @override
  String quotedReceiveExpectedOutput(String amount) {
    return 'Verwacht te ontvangen: $amount';
  }

  @override
  String get quotedReceiveWalletChanged =>
      'Je rekening is gewijzigd. Sluit dit en begin opnieuw.';

  @override
  String get onetimeRefundAddressTitle => 'Retouradres';

  @override
  String get optionalLabel => 'Optioneel';

  @override
  String get quotedReceiveReturnsTo => 'Retour naar';

  @override
  String activityReturnedTo(String address, String network) {
    return 'Teruggestuurd naar $address op $network';
  }

  @override
  String stepUpReasonWithdrawWithSourceFee(
      String amount, String fee, String total) {
    return 'Bevestig opname van $amount, met maximaal $fee netwerkkosten. Maximale afschrijving: $total.';
  }

  @override
  String get errorCopyActivationFeeUnavailable =>
      'Kan de activeringskosten van het netwerk niet controleren. Probeer het opnieuw.';

  @override
  String get errorCopyActivationFeeChanged =>
      'De activeringskosten van het netwerk zijn gewijzigd. Controleer deze opname opnieuw.';

  @override
  String get errorCopyActivationFeeBalanceRequired =>
      'Laat 1 USDC beschikbaar voor de activeringskosten van het netwerk en probeer het opnieuw.';

  @override
  String get salProgressPreparing => 'Je antwoord voorbereiden…';

  @override
  String get salProgressReading => 'Je vraag lezen…';

  @override
  String get salProgressConnecting => 'De details verbinden…';

  @override
  String get salProgressWriting => 'Het onder woorden brengen…';

  @override
  String get salProgressChecking => 'De details controleren…';

  @override
  String get receiveOwnRefundAddress =>
      'Gebruik voor terugbetalingen je eigen walletadres dat geen memo of tag vereist.';

  @override
  String get standingDepositsRefund => 'Terugbetaling aanvragen';

  @override
  String get standingDepositsRefundRequested =>
      'Terugbetaling aangevraagd. Hij is nog niet verstuurd.';

  @override
  String get standingDepositsRefundNote =>
      'Stuur deze storting terug naar een adres dat je zelf beheert op het bronnetwerk. Er kunnen netwerkkosten gelden.';

  @override
  String get standingDepositsOperatorRefund =>
      'Voor het terugsturen van deze storting is hulp van de provider nodig.';

  @override
  String get standingDepositsUnknownRefund =>
      'De status van de terugbetaling wordt gecontroleerd. Dien geen nieuw verzoek in.';

  @override
  String get activityNeedsReturn => 'Terugsturen nodig';

  @override
  String get activityReturnRequested => 'Terugsturen aangevraagd';

  @override
  String get betOrderAcceptedPendingFill =>
      'Order geaccepteerd. Controleer je posities en open orders op de uitvoering.';

  @override
  String get betAccountUnavailable =>
      'Kan je Voorspellingen-rekening niet verifiëren. Vernieuw Voorspellingen en probeer het opnieuw.';

  @override
  String get betConnectionUnavailable =>
      'Kan Polymarket niet bereiken. Controleer je verbinding en probeer het opnieuw.';

  @override
  String get betConnectionSlowNotSent =>
      'Je verbinding is traag en deze order is niet doorgegaan.';

  @override
  String get betFeesUnavailable =>
      'Kan de handelskosten niet verifiëren. Vernieuw de schatting en probeer het opnieuw.';

  @override
  String get betMarketUnavailable =>
      'Deze markt kan deze order nog niet accepteren. Vernieuw de markt en probeer het opnieuw.';

  @override
  String get betOrderFormatRejected =>
      'Polymarket heeft het orderformaat afgewezen. Er is geen order geplaatst.';

  @override
  String get betBuyLiquidityUnavailable =>
      'Er zijn niet genoeg aandelen beschikbaar tegen deze prijs. Probeer een kleiner bedrag of wacht.';

  @override
  String get betSideMismatchStopped =>
      'De order kwam niet overeen met de gekozen kant, dus er is niets geplaatst. Controleer je keuze en probeer het opnieuw.';

  @override
  String betBuyFillsUpTo(String amount) {
    return 'Tot $amount kan nu tegen deze prijs worden uitgevoerd. Er is niets gekocht. Probeer dat bedrag of minder.';
  }

  @override
  String betBuyPriceMoved(String price, String limit) {
    return 'De prijs ging naar $price, boven je limiet van $limit, dus er is niets gekocht. Probeer het opnieuw tegen de nieuwe prijs.';
  }

  @override
  String betSlipMaxAt(String price) {
    return 'Tot $price per aandeel';
  }

  @override
  String betRetryAtPrice(String price) {
    return 'Opnieuw tegen $price';
  }

  @override
  String betSellPriceMoved(String price, String limit) {
    return 'De prijs ging naar $price, onder je limiet van $limit, dus er is niets verkocht. Probeer het opnieuw tegen de nieuwe prijs.';
  }

  @override
  String get walletsInvestingAndPredictions => 'Beleggen en Voorspellingen';

  @override
  String get walletsEvmKey => 'Sleutel Beleggen en Voorspellingen';

  @override
  String get walletsInvestingAccount => 'Beleggen-rekening';

  @override
  String get walletsInvestingAccountNote =>
      'Je Beleggen-geld op Hyperliquid staat op dit adres. Het is het adres van je sleutel voor Beleggen en Voorspellingen. Veilig om te delen. Het geeft geen toegang tot je geld.';

  @override
  String get walletsPredictionsWallet => 'Voorspellingen-wallet';

  @override
  String get walletsPredictionsWalletNote =>
      'Je Voorspellingen-geld staat in deze smart wallet op Polymarket, beheerd door je sleutel voor Beleggen en Voorspellingen. Veilig om te delen. Het geeft geen toegang tot je geld.';

  @override
  String get walletsEvmNotSetUp => 'Nog niet ingesteld';

  @override
  String get walletsEvmFormatStandard => 'Standaardformaat';

  @override
  String get walletsEvmFormatLegacy => 'Ouder formaat';

  @override
  String get walletsPrivateKey => 'Privésleutel';

  @override
  String get walletsPrivateKeyWarning =>
      'Wie deze sleutel heeft, beheert je geld in Beleggen en Voorspellingen. Deel hem nooit.';

  @override
  String get walletsShowPrivateKey => 'Sleutel tonen';

  @override
  String get walletsPrivateKeyCopied =>
      'Sleutel gekopieerd. Het klembord wordt over 60 seconden gewist.';

  @override
  String get walletsPrivateKeyUnavailable =>
      'Kan deze sleutel niet lezen. Probeer het opnieuw.';

  @override
  String get settingsNotifications => 'Meldingen';

  @override
  String get settingsNotificationsOn => 'Aan';

  @override
  String get settingsNotificationsOffTapToTurnOn =>
      'Uit · Tik om aan te zetten';

  @override
  String get settingsNotificationsOffOpenSystemSettings =>
      'Uit · Zet aan in de Instellingen van je apparaat';

  @override
  String get settingsNotificationsSystemSettingsHint =>
      'Zet meldingen voor Kute aan in de Instellingen-app van je apparaat.';

  @override
  String get buyUnavailableTitle => 'Kopen niet beschikbaar';

  @override
  String get buyUnavailableBody =>
      'Er zijn op dit moment geen aankoopproviders beschikbaar.';

  @override
  String get capabilityComingSoon => 'Binnenkort.';

  @override
  String get capabilityRegionRestricted =>
      'Deze functie is beperkt in de regio waar je internetverbinding lijkt te zijn. Ben je daar niet? Controleer je VPN-instellingen.';

  @override
  String get capabilityUpdateRequired =>
      'Werk Kute bij naar de nieuwste versie om deze functie te gebruiken.';

  @override
  String get capabilityDeviceRestricted =>
      'Deze functie is niet beschikbaar op dit apparaat.';

  @override
  String get capabilityAccountRestricted =>
      'Deze functie is nog niet beschikbaar voor je account.';

  @override
  String get capabilityCountryUnknown =>
      'Kute kan je regio niet verifiëren. Probeer het opnieuw.';

  @override
  String get capabilityPolicyUnavailable =>
      'Kute kan de beschikbaarheid niet controleren. Probeer het opnieuw.';

  @override
  String get capabilityOfflineGrace =>
      'Kute is op dit moment niet bereikbaar. Dit is nog steeds beschikbaar op basis van je laatste controle.';

  @override
  String get capabilityUnavailable =>
      'Deze functie is momenteel niet beschikbaar in Kute.';

  @override
  String leverageCapExceeded(int maxLeverage) {
    return 'Een hefboom boven ${maxLeverage}x is niet beschikbaar in je regio.';
  }

  @override
  String providerRegionRestricted(String provider) {
    return '$provider is beperkt in de regio waar je internetverbinding lijkt te zijn. Ben je daar niet? Controleer je VPN-instellingen.';
  }

  @override
  String providerAvailabilityUnknown(String provider) {
    return 'Kan de beschikbaarheid bij $provider niet verifiëren. Probeer het opnieuw.';
  }

  @override
  String get tradingNotAvailableInRegion =>
      'Dit is niet beschikbaar in je regio.';

  @override
  String get gateNotAvailableFromConnection =>
      'Niet beschikbaar via deze verbinding';

  @override
  String get gatePredictionsUnavailable => 'Voorspellingen niet beschikbaar';

  @override
  String get gateInvestingUnavailable => 'Beleggen niet beschikbaar';

  @override
  String get capabilityRegionTitle => 'Niet beschikbaar in je regio';

  @override
  String get capabilityNotAvailableNow => 'Op dit moment niet beschikbaar';

  @override
  String capabilityRegionTitleNamed(String regions) {
    return 'Niet beschikbaar in $regions';
  }

  @override
  String get capabilityRegionCheckVpn =>
      'Ben je daar niet? Controleer je VPN-instellingen.';

  @override
  String get checkConnection => 'Verbinding controleren';

  @override
  String get gateUnavailableTitle => 'Niet beschikbaar';

  @override
  String get ledgerInvestingUnavailable =>
      'Beleggen met Ledger is momenteel niet beschikbaar.';

  @override
  String get ledgerPredictionsUnavailable =>
      'Voorspellingen met Ledger is momenteel niet beschikbaar.';

  @override
  String get salActionUnavailable => 'Die actie is niet beschikbaar.';

  @override
  String get salPredictionMarketUnavailable =>
      'Deze voorspellingsmarkt is niet beschikbaar.';

  @override
  String get salMarketUnavailable => 'Deze markt is niet beschikbaar.';

  @override
  String get salOpenFromOrder =>
      'Open Vraag Sal vanuit de order om die bediening te gebruiken.';

  @override
  String get salCouldNotOpenMarket =>
      'Kan die markt niet openen. Probeer het opnieuw.';

  @override
  String get sendUnsupportedAddressFormat =>
      'Niet-ondersteund of ongeldig adresformaat';

  @override
  String get errorCopyDepositTermsChanged =>
      'De stortingsvoorwaarden zijn gewijzigd. Probeer het opnieuw.';

  @override
  String get errorCopyReusableDepositTermsChanged =>
      'De voorwaarden voor herbruikbare stortingen zijn gewijzigd. Gebruik een eenmalig stortingsadres.';

  @override
  String get errorCopyFeesUnavailable =>
      'Kan kosten niet laden. Probeer het opnieuw.';

  @override
  String get errorCopyWalletNameLength =>
      'Voer een walletnaam in van maximaal 60 tekens.';

  @override
  String get errorCopyUnsupportedAddressType =>
      'Kies een ondersteund Bitcoin-adrestype.';

  @override
  String get errorCopyInvalidTwelveWords =>
      'Voer een geldige herstelzin van 12 woorden in.';

  @override
  String get feeUiEstimatedFees => 'Geschatte kosten';

  @override
  String get feeUiNetworkActivation => 'Netwerkactivering';

  @override
  String get feeUiNetworkActivationUpTo => 'Netwerkactivering (maximaal)';

  @override
  String get feeUiFeeSettingsUnavailable =>
      'Kosteninstellingen niet beschikbaar';

  @override
  String get fillExecutionPrice => 'Uitvoeringsprijs';

  @override
  String get fillDirection => 'Richting';

  @override
  String get fillId => 'Uitvoerings-ID';

  @override
  String get ledgerTotalWithdrawal => 'Totale opname';

  @override
  String get hlFillLiquidated => 'Positie geliquideerd';

  @override
  String get hlFillBoughtAsset => 'Asset gekocht';

  @override
  String get hlFillSoldAsset => 'Asset verkocht';

  @override
  String get hlFillOpened => 'Positie geopend';

  @override
  String get hlFillClosed => 'Positie gesloten';

  @override
  String get hlFillReversed => 'Positie omgedraaid';

  @override
  String get hlFillAdded => 'Positie vergroot';

  @override
  String get hlFillReduced => 'Positie verkleind';

  @override
  String get hlFillTradeFilled => 'Order uitgevoerd';

  @override
  String notificationsNewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nieuwe meldingen',
      one: '1 nieuwe melding',
    );
    return '$_temp0';
  }

  @override
  String get notificationsSheetTitle => 'Je meldingen';

  @override
  String get notificationsLoadFailedRetry =>
      'Kan meldingen niet laden. Opnieuw';

  @override
  String get notificationsEmpty =>
      'Afgewikkelde voorspellingen en gesloten posities verschijnen hier.';

  @override
  String get hlActivityRefreshFailedRetry =>
      'Kan orders niet vernieuwen. Opnieuw';

  @override
  String poweredByProvider(String provider) {
    return 'Mogelijk gemaakt door $provider';
  }

  @override
  String comingSoonWorkingOn(String title) {
    return 'We werken hard om $title naar Kute te brengen. Houd het in de gaten!';
  }

  @override
  String pendingDepositArriving(String amount) {
    return '≈ $amount onderweg · storting wordt verwerkt';
  }

  @override
  String pendingWithdrawalLeaving(String amount) {
    return '≈ $amount vertrekt · opname wordt verwerkt';
  }

  @override
  String get btcPredictPriceToBeat => 'Te verslaan prijs';

  @override
  String get liveBadge => 'Live';

  @override
  String get addWalletCreateNew => 'Nieuwe wallet aanmaken';

  @override
  String get addWalletCreateNewSubtitle =>
      'Direct klaar voor dagelijkse uitgaven.';

  @override
  String get addWalletRecover => 'Wallet herstellen';

  @override
  String get addWalletRecoverSubtitle => 'Herstellen met 12/24 herstelwoorden.';

  @override
  String get addWalletSeedSignerSubtitle => 'Air-gapped doe-het-zelf-signer';

  @override
  String get addWalletKruxSubtitle => 'Open-source air-gapped signer';

  @override
  String get addWalletOther => 'Andere wallet';

  @override
  String get addWalletOtherSubtitle => 'QR-code, bestand of plakken';

  @override
  String get addWalletTrackSubtitle =>
      'Volg elk Bitcoin-adres (alleen bekijken).';

  @override
  String addWalletImportDevice(String device) {
    return '$device importeren';
  }

  @override
  String get addWalletImportWallet => 'Wallet importeren';

  @override
  String get btcSetupSubtitle =>
      'Maak een nieuwe wallet aan of herstel een bestaande.';

  @override
  String get btcSetupCreateSubtitle =>
      'Een aparte wallet met een nieuwe herstelzin van 12 woorden.';

  @override
  String get btcSetupRecoverTitle => 'Herstellen met 12 woorden';

  @override
  String get btcSetupRecoverSubtitle =>
      'Herstel je Bitcoin-wallet met de herstelzin.';

  @override
  String get btcSetupUnlockFirst =>
      'Ontgrendel Kute voordat je een wallet toevoegt.';

  @override
  String get btcSetupCreateFailed =>
      'Kan de Bitcoin-wallet niet aanmaken. Controleer de naam en probeer het opnieuw.';

  @override
  String get btcSetupCreateTitle => 'Bitcoin-wallet aanmaken';

  @override
  String get btcSetupCreateBody =>
      'Verstuur en ontvang Bitcoin met een aparte herstelzin van 12 woorden.';

  @override
  String get btcSetupBackupTitle => 'Maak een back-up van je 12 woorden';

  @override
  String get btcSetupBackupBody =>
      'Schrijf ze op een veilige plek op. Je hebt ze nodig om deze wallet te herstellen.';

  @override
  String get btcSetupCreateOrRecover => 'Aanmaken of herstellen met 12 woorden';

  @override
  String get kuteTagline01 =>
      'Het oude systeem is niet voor jou gebouwd. Dus bouwden wij een nieuw.';

  @override
  String get kuteTagline02 =>
      'Zij maakten geld ingewikkeld. Wij maakten het simpel.';

  @override
  String get kuteTagline03 =>
      'Je hebt geen toestemming nodig om vermogen op te bouwen.';

  @override
  String get kuteTagline04 => 'Jouw geld. Jouw toekomst. Jouw voorwaarden.';

  @override
  String get kuteTagline05 =>
      'Bezit vandaag een beetje. Bezit morgen je toekomst.';

  @override
  String get kuteTagline06 =>
      'Stop met je toekomst huren. Begin met hem bezitten.';

  @override
  String get kuteTagline07 => 'De toekomst is van de mensen die hem bouwen.';

  @override
  String get kuteTagline08 => 'Je loopt niet achter. Je bent net begonnen.';

  @override
  String get kuteTagline09 => 'Grote dingen beginnen klein.';

  @override
  String get kuteTagline10 =>
      'Beginnen is het moeilijkst. Dat heb je al gedaan.';

  @override
  String get kuteTagline11 => 'Betere tijden komen niet vanzelf. Jij bouwt ze.';

  @override
  String get kuteTagline12 =>
      'Het beste moment om te beginnen was gisteren. Het op één na beste is nu.';

  @override
  String get splashTagline => 'Verandering begint bij jou';

  @override
  String get shareCodeTitle => 'Nodig vrienden uit, verdien samen';

  @override
  String get shareCodeStartUsing => 'Begin met Kute';

  @override
  String get shareCodeSettingUp => 'Je code wordt ingesteld…';

  @override
  String get shareCodeTimedOut =>
      'Je code wordt aangemaakt. Je vindt hem altijd in Instellingen → Verwijsprogramma.';

  @override
  String get referrerCaptureInvalid =>
      'We konden je uitnodigingscode niet verifiëren. Voer hem handmatig in als je er een hebt.';

  @override
  String get referrerCodeNotFound =>
      'We konden die code niet vinden. Check het nog even bij je vriend.';

  @override
  String get referrerCodeNetwork =>
      'Kan de code niet verifiëren. Controleer je verbinding en probeer het opnieuw.';

  @override
  String referrerPartnerInvite(String tier) {
    return '$tier-partneruitnodiging';
  }

  @override
  String get referrerGotCode => 'Code van een vriend?';

  @override
  String get referrerCodeAdded => 'Code toegevoegd';

  @override
  String get referrerAddLater =>
      'Je kunt hem ook later toevoegen via Instellingen → Verwijsprogramma (binnen 7 dagen).';

  @override
  String get referrerSkip => 'Overslaan, ik heb geen code';

  @override
  String get recoverBtcFailed =>
      'Kan de Bitcoin-wallet niet herstellen. Controleer de 12 woorden en probeer het opnieuw.';

  @override
  String get recoverOriginalAddressType => 'Oorspronkelijk adrestype';

  @override
  String get recoverOriginalAddressTypeSubtitle =>
      'Kies het type dat de wallet gebruikt die je herstelt.';

  @override
  String recoverAddressesStartWith(String prefix) {
    return 'Adressen beginnen met $prefix';
  }

  @override
  String recoverPasskeyCreated(String date) {
    return 'Aangemaakt op $date';
  }

  @override
  String get recoverFoundOnDevice =>
      'Gevonden op dit apparaat. Controleer of het saldo klopt voordat je herstelt.';

  @override
  String get recoverOlderVersionSection =>
      'Van een oudere versie op deze telefoon';

  @override
  String get recoverOlderVersionWallet => 'Wallet van een oudere versie';

  @override
  String get recoverOlderVersionNeedsPin =>
      'Opent met de pincode die die versie gebruikte';

  @override
  String get recoverOlderVersionIcloud => 'Opgeslagen in iCloud-sleutelhanger';

  @override
  String get recoverOlderVersionEnterPin =>
      'Voer de pincode in die die versie gebruikte';

  @override
  String get recoverOlderVersionFailed =>
      'Deze kopie kon niet worden hersteld.';

  @override
  String get restoreRescueOfferBody =>
      'Er staan nog kopieën van je wallets uit een oudere versie van Kute op deze telefoon. Deze gebruiken in plaats van opnieuw te beginnen?';

  @override
  String get restoreRescueOfferConfirm => 'Opgeslagen kopieën gebruiken';

  @override
  String recoverConfirmWallet(String wallet) {
    return 'Bevestig om $wallet te openen.';
  }

  @override
  String get btcSetupCreateTitleShort => 'Nieuwe wallet aanmaken';

  @override
  String get btcSetupWalletNameHint => 'Naam wallet';

  @override
  String get salControlUnavailable =>
      'Die bediening is niet beschikbaar op dit scherm.';

  @override
  String get salChatWith => 'Chat met Sal';

  @override
  String get salUnavailable => 'Sal is nu niet beschikbaar.';

  @override
  String get salDisclaimer =>
      'Feitelijke AI-informatie. Geen beleggingsadvies.';

  @override
  String get salAskQuestionHint => 'Stel een vraag';

  @override
  String get salStopResponse => 'Antwoord stoppen';

  @override
  String get salSendQuestion => 'Vraag versturen';

  @override
  String get salPrivateDetailsRemoved => 'Privégegevens verwijderd';

  @override
  String get salPrivateInputBlocked =>
      'Verwijder privégegevens zoals walletadressen, herstelzinnen, e-mailadressen of persoonlijke rekeningbedragen, en stel dan een algemene vraag.';

  @override
  String get salAlreadyAccepted =>
      'Deze vraag was al geaccepteerd. Er is geen extra vraag van je dagtegoed gebruikt.';

  @override
  String get salResponseStopped => 'Antwoord gestopt.';

  @override
  String get salResponseStoppedEarly =>
      'Antwoord gestopt voordat het klaar was.';

  @override
  String get salResetNextDaily => 'bij de volgende dagelijkse reset';

  @override
  String salResetAt(String time, String day, String month) {
    return 'om $time op $day/$month';
  }

  @override
  String salDailyLimit(String reset) {
    return 'Je hebt je vragen voor vandaag gebruikt. Je tegoed wordt $reset gereset. Je kunt nog wel markten zoeken.';
  }

  @override
  String salRetryInMinutes(int minutes) {
    return 'over ongeveer $minutes minuten';
  }

  @override
  String get salRetryInAMinute => 'over ongeveer een minuut';

  @override
  String get salRetryInAMoment => 'zo meteen';

  @override
  String salRateLimited(String when) {
    return 'Je hebt je vragenlimiet voorlopig bereikt. Stel je vraag $when opnieuw.';
  }

  @override
  String get salCouldNotCompose =>
      'Sorry, dat lukte me nu niet. Kun je het anders formuleren?';

  @override
  String get salStubReceiveLightning =>
      'Tik in Kute op Ontvangen en kies de bestedingswallet. Je kunt het Lightning-adres of de QR-code delen. Wil je om een specifiek bedrag vragen? Open “Meer opties”, kies “Een specifiek bedrag vragen”, voer het bedrag in en tik op “Verzoek maken”. Deel het verzoek of de QR-code met de afzender. Een gewone Bitcoin-, hardware- of watch-only rekening ontvangt on-chain. Kies de bestedingswallet om via Lightning te ontvangen.';

  @override
  String get salStubReceiveBitcoin =>
      'Tik in Kute op Ontvangen en kies de rekening die de Bitcoin moet ontvangen. Deel het Bitcoin-adres of de QR-code met de afzender. De bestedingswallet ondersteunt ook Lightning. Een gewone Bitcoin-rekening ontvangt direct on-chain.';

  @override
  String get salStubSendBuy =>
      'Tik in Kute op Ontvangen om Bitcoin uit een andere wallet te krijgen. Om te kopen tik je op Kopen op Home en volg je de aankoopstappen van Cash App. Om te versturen tik je op Versturen, kies je de bronrekening, voer je het bedrag in en scan of plak je de ontvanger bij “Versturen naar”. Controleer de bestemming en kosten en bevestig dan de betaling. Gewone Bitcoin-rekeningen versturen on-chain. De bestedingswallet ondersteunt ook Lightning. Een Beleggen-positie op bitcoin openen zet geen Bitcoin in een wallet.';

  @override
  String get salStubWallets =>
      'Kute heeft een bestedingswallet voor Bitcoin en Lightning. Bij Wallet toevoegen maakt “Bitcoin-wallet” een aparte on-chain rekening met een nieuwe herstelzin van 12 woorden, of herstelt een bestaande zin. De back-up daarvan staat apart bij Seeds. Watch-only rekeningen volgen Bitcoin zonder ondertekensleutels op te slaan. Houd alle herstelwoorden privé en voer ze alleen in op het herstelscherm van de wallet, nooit bij Sal.';

  @override
  String get salStubLimitOrder =>
      'Een limietorder bepaalt de hoogste prijs die je betaalt bij kopen of de laagste prijs die je accepteert bij verkopen. Hij kan gedeeltelijk worden uitgevoerd of niet worden uitgevoerd als de markt die prijs niet bereikt.';

  @override
  String get salStubLeverage =>
      'Met een hefboom heb je een blootstelling die groter is dan de marge achter een positie. Winsten en verliezen worden vergroot. Liquidatie kan plaatsvinden als de marge niet meer voldoet aan de onderhoudseis van de markt.';

  @override
  String get salStubFunding =>
      'Perpetual contracten hebben geen vervaldatum. Fundingbetalingen tussen long- en shortposities helpen de contractprijs dicht bij de referentieprijs te houden. Het tarief en wie betaalt kunnen veranderen.';

  @override
  String get salStubRecoveryPhrase =>
      'Met een herstelzin kun je de toegang tot een wallet herstellen. Wie hem heeft, kan de wallet mogelijk beheren. Houd hem privé en plak hem nooit bij Sal of in een supportchat.';

  @override
  String get salStubApy =>
      'APY beschrijft een jaarlijks rendement inclusief rente-op-rente. Een getoond tarief kan veranderen en garandeert geen toekomstig rendement.';

  @override
  String get salStubPredictionMarket =>
      'Een voorspellingsmarkt verhandelt contracten die aan een benoemde gebeurtenis zijn gekoppeld. De gepubliceerde uitslagregels van de markt bepalen het resultaat. Prijzen weerspiegelen handelsactiviteit en zijn geen garantie voor de uitkomst.';

  @override
  String get salStubStocksPerps =>
      'Een aandeel vertegenwoordigt eigendom in een bedrijf. Een perpetual contract is een derivaat zonder vervaldatum en kan funding- en liquidatierisico met zich meebrengen. Een perpetual gekoppeld aan een aandeel geeft geen eigendom van de aandelen van het bedrijf.';

  @override
  String get salStubOffline =>
      'Sal kan nu geen actuele openbare informatie ophalen. Probeer het zo opnieuw. Je kunt nog wel een algemene vraag stellen over ordertypes, hefboom of voorspellingsmarkten.';

  @override
  String get salStubLiveUnavailable => 'Live-informatie is niet beschikbaar.';

  @override
  String searchNoResultsFor(String query) {
    return 'Geen resultaten voor “$query”';
  }

  @override
  String get searchTypeToSearchMarkets => 'Typ om markten te zoeken';

  @override
  String get searchMarketsHint => 'Zoek markten';

  @override
  String get searchYourWallet => 'Zoek in je wallet';

  @override
  String get searchNoMatchingActivity => 'Geen bijpassende activiteit';

  @override
  String searchYourPosition(String outcome) {
    return 'Je positie · $outcome';
  }

  @override
  String searchMoreWaysToTrade(int count, String ticker) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nog $count manieren om $ticker te verhandelen',
      one: 'Nog 1 manier om $ticker te verhandelen',
    );
    return '$_temp0';
  }

  @override
  String get searchSearchingMarkets => 'Markten zoeken…';

  @override
  String get searchFilterAll => 'Alles';

  @override
  String get searchSearching => 'Zoeken…';

  @override
  String get salViewMarket => 'Markt bekijken';

  @override
  String get salPredictionsMarket => 'Voorspellingsmarkt';

  @override
  String get salMarket => 'Markt';

  @override
  String get salStockLinkedInvestingMarket =>
      'Beleggingsmarkt gekoppeld aan aandeel';

  @override
  String get salCryptoInvestingMarket => 'Crypto-beleggingsmarkt';

  @override
  String get salSpotMarket => 'Spotmarkt';

  @override
  String get salStockLinkedSpotMarket => 'Spotmarkt gekoppeld aan aandeel';

  @override
  String get salInvestingMarket => 'Beleggingsmarkt';

  @override
  String salSemanticsLabel(String label) {
    return 'Sal. $label';
  }

  @override
  String get salSectionPublicActivity => 'Openbare activiteit';

  @override
  String get salMarkPrice => 'Markprijs';

  @override
  String get salResolutionRules => 'Uitslagregels';

  @override
  String get salStockLinkedDisclaimer =>
      'Product gekoppeld aan een aandeel, geen eigendom van de onderliggende aandelen.';

  @override
  String salAsOf(String date) {
    return 'Per $date';
  }

  @override
  String get salShowLess => 'Minder tonen';

  @override
  String salShowMore(int count) {
    return 'Nog $count tonen';
  }

  @override
  String salTransactionDate(String date) {
    return 'Transactie: $date';
  }

  @override
  String salDisclosedDate(String date) {
    return 'Gemeld: $date';
  }

  @override
  String get salCouldNotOpenSource => 'Kan deze bron niet openen.';

  @override
  String get tnPredictionWon => 'Voorspelling gewonnen';

  @override
  String get tnPredictionLost => 'Voorspelling verloren';

  @override
  String get tnPredictionSettled => 'Voorspelling afgewikkeld';

  @override
  String get tnPredictionBought => 'Voorspelling gekocht';

  @override
  String get tnPredictionSold => 'Voorspelling verkocht';

  @override
  String get tnTradeClosedProfit => 'Positie met winst gesloten';

  @override
  String get tnTradeClosed => 'Positie gesloten';

  @override
  String get tnClosingFill => 'Sluitende uitvoering';

  @override
  String get tnSettlementPayout => 'Uitbetaling bij afwikkeling';

  @override
  String get tnPositionCostBasis => 'Kostprijs positie';

  @override
  String get tnReturnLessCost => 'Opbrengst min kostprijs';

  @override
  String get tnProfitDetails => 'Winstdetails';

  @override
  String get tnFeesMayAffect => 'Extra kosten kunnen de nettowinst beïnvloeden';

  @override
  String get tnResult => 'Resultaat';

  @override
  String get tnCheckClaimStatus =>
      'Open Posities om de claimstatus te controleren';

  @override
  String get tnNetProfit => 'Nettowinst';

  @override
  String get tnTradingPnl => 'Winst uit orders';

  @override
  String get tnAllTradingFees => 'Alle orderkosten';

  @override
  String get tnFunding => 'Funding ontvangen / betaald';

  @override
  String get tnIncludes => 'Inclusief';

  @override
  String get tnIncludesAllCloses =>
      'Openen, gedeeltelijke sluitingen en eindsluiting';

  @override
  String get tnClosedPnlExchange => 'Gesloten winst (platform)';

  @override
  String get tnFillFee => 'Uitvoeringskosten';

  @override
  String get tnFilledSize => 'Uitgevoerde grootte';

  @override
  String get tnFillPrice => 'Uitvoeringsprijs';

  @override
  String get tnAccounting => 'Boekhouding';

  @override
  String get tnSeeTradeHistory =>
      'Zie de ordergeschiedenis voor alle kosten en funding';

  @override
  String get tnClaimCredited => 'Claim bijgeschreven';

  @override
  String get tnAverageFillPrice => 'Gemiddelde uitvoeringsprijs';

  @override
  String get tnTransaction => 'Transactie';

  @override
  String get tnFullPosition => 'Volledige positie';

  @override
  String get tnPrediction => 'Voorspelling';

  @override
  String txValueAtTx(String value, String change) {
    return 'Waarde bij tx: $value  ($change%)';
  }

  @override
  String get txTypeToken => 'Token';

  @override
  String get txTypeOnChainWithdrawal => 'On-chain opname';

  @override
  String get txTypeOnChain => 'On-chain';

  @override
  String get txTypeUnknown => 'Onbekend';

  @override
  String get openInvestPlacementFailed => 'Plaatsen mislukt';

  @override
  String get openInvestUpdatingPosition => 'Positie bijwerken…';

  @override
  String get openInvestOpenPredictions => 'Open voorspellingen';

  @override
  String get openInvestPositionsUnavailable => 'Posities niet beschikbaar';

  @override
  String get openInvestNoOpenPredictions => 'Geen open voorspellingen';

  @override
  String get openInvestNoOpenInvestments => 'Geen open beleggingen';

  @override
  String openInvestHeld(String amount) {
    return '$amount in bezit';
  }

  @override
  String get walletNotFound => 'Wallet niet gevonden';

  @override
  String get settingsSupportInfo => 'Supportinfo';

  @override
  String get settingsAppVersion => 'App-versie';

  @override
  String get settingsAffiliateId => 'Gebruikersnummer';

  @override
  String get settingsAffiliateIdNotRegistered => 'Nog niet geregistreerd';

  @override
  String get feeVendorLightningRouting => 'Lightning-routering';

  @override
  String liveSince(String time) {
    return 'sinds $time';
  }

  @override
  String get jadeBluetoothPermission =>
      'Bluetooth-toestemming geweigerd. Schakel die in via Instellingen.';

  @override
  String get jadeBluetoothOff =>
      'Bluetooth is niet beschikbaar. Zet Bluetooth aan en probeer het opnieuw.';

  @override
  String get jadeScanFailed => 'Bluetooth-scan mislukt. Probeer het opnieuw.';

  @override
  String get jadeDisconnected =>
      'Jade losgekoppeld. Verbind opnieuw en probeer het nog eens.';

  @override
  String get jadePinAuthFailed =>
      'PIN-verificatie mislukt. Probeer het opnieuw.';

  @override
  String get jadeNotConnected => 'Jade niet verbonden of niet geverifieerd';

  @override
  String get jadeCancelledOnDevice => 'De handeling is geannuleerd op de Jade.';

  @override
  String get jadeBadParams =>
      'Ongeldige parameters naar Jade gestuurd. Probeer het opnieuw.';

  @override
  String get jadeCommunicationError =>
      'Communicatiefout met Jade. Verbind opnieuw.';

  @override
  String get jadeLocked => 'Jade is niet ontgrendeld. Voer je PIN in.';

  @override
  String get jadeWrongPin =>
      'Verkeerde PIN ingevoerd. Let op: na 3 mislukte pogingen wordt het apparaat gereset.';

  @override
  String get jadeNotAJade =>
      'Dit apparaat is geen Blockstream Jade. Controleer je apparaat.';

  @override
  String get jadeNotFound =>
      'Geen Jade gevonden. Controleer:\n1. De Jade staat aan\n2. Bluetooth staat aan op de Jade en je telefoon\n\nTip: je kunt ook QR-modus gebruiken om je xpub te scannen.';

  @override
  String get jadePinServerUnreachable =>
      'Kan PIN-server niet bereiken. Controleer je internet of gebruik QR-modus.';

  @override
  String get jadePinServerEmpty =>
      'PIN-server gaf een leeg antwoord. Controleer je internetverbinding of probeer QR-modus.';

  @override
  String get jadePinServerBlockstream =>
      'Kan de PIN-server van Blockstream niet bereiken. Controleer je internetverbinding of gebruik QR-modus.';

  @override
  String get betConfirmedAppearing =>
      'Bevestigd. Verschijnt bij je voorspellingen…';

  @override
  String get hlDepositArrivedPricesMoved =>
      'Je storting is aangekomen. De prijzen zijn veranderd sinds je bevestigde. Open de order opnieuw om hem te plaatsen.';

  @override
  String get hlFundsTimeout =>
      'Het geld is niet op tijd aangekomen. Probeer het opnieuw.';

  @override
  String get betAutofireFundsTimeout =>
      'Je geld staat veilig op je Polymarket-saldo, maar de voorspelling kon niet automatisch worden geplaatst. Open Voorspellingen en tik om hem opnieuw te plaatsen. Dat zou direct moeten gaan.';

  @override
  String get betAutofireBookUnavailable =>
      'Kan Polymarket niet bereiken om de voorspelling te plaatsen. Je geld staat veilig op je Polymarket-saldo. Probeer het opnieuw.';

  @override
  String get moveInvestingDepositsUnavailable =>
      'Stortingen in Beleggen zijn tijdelijk niet beschikbaar.';

  @override
  String get movePredictionsWalletNotReady =>
      'De Voorspellingen-wallet is nog niet klaar.';

  @override
  String get predictionsUnreachableNothingSent =>
      'Voorspellingen is nu niet bereikbaar. Er is niets verzonden. Controleer je verbinding en probeer het opnieuw.';

  @override
  String get moveDepositRouteUnavailable =>
      'Deze stortingsroute is tijdelijk niet beschikbaar. Probeer het later opnieuw.';

  @override
  String get moveWalletNotReady =>
      'Wallet nog niet klaar. Probeer het zo opnieuw.';

  @override
  String get moveSelectCurrency => 'Kies valuta';

  @override
  String get moveLedgerMakeFundsAvailable =>
      'Open Voorspellingen en kies Geld beschikbaar maken om te bevestigen op je Ledger.';

  @override
  String get moveEstimatedConversionCost => 'Geschatte omzettingskosten';

  @override
  String get moveNotQuoted => 'Niet opgegeven';

  @override
  String get moveCashAppMayCharge => 'Cash App kan extra kosten rekenen.';

  @override
  String get moveAvailableCaption => 'beschikbaar';

  @override
  String moveFeeAbout(String amount) {
    return 'Kosten ongeveer $amount';
  }

  @override
  String moveActionWithAmount(String action, String amount) {
    return '$action $amount';
  }

  @override
  String moveAmountFrom(String amount, String source) {
    return '$amount van $source';
  }

  @override
  String moveAmountTo(String amount, String destination) {
    return '$amount naar $destination';
  }

  @override
  String get moveBankComingSoon => 'Bankoverschrijvingen komen binnenkort.';

  @override
  String get moveShownBeforeSigning => 'Getoond vóór ondertekenen';

  @override
  String get movePurchaseFee => 'Aankoopkosten';

  @override
  String get moveAddFunds => 'Geld toevoegen';

  @override
  String get moveHintAWallet => 'een wallet';

  @override
  String moveHintTwo(String first, String second) {
    return '$first of $second';
  }

  @override
  String moveHintFrom(String list) {
    return 'Kies waar het geld vandaan komt: $list.';
  }

  @override
  String get moveBuyFrom => 'Kopen vanaf';

  @override
  String get moveMoveFrom => 'Verplaatsen vanaf';

  @override
  String get moveMoveTo => 'Verplaatsen naar';

  @override
  String get moveSelectedBadge => 'GEKOZEN';

  @override
  String durationShortMinutes(int count) {
    return '$count min';
  }

  @override
  String get predictLiveRound => 'Live ronde';

  @override
  String predictUpOrDown(String asset, int minutes) {
    return '$asset omhoog of omlaag $minutes min';
  }

  @override
  String predictTargetPrice(String price) {
    return 'Doel $price';
  }

  @override
  String get predictPastRounds => 'Vorige rondes';

  @override
  String get predictNoOpenMarketsCategory =>
      'Nu geen open markten in deze categorie';

  @override
  String predictSharesCount(String count) {
    return '$count aandelen';
  }

  @override
  String predictStartsIn(String time) {
    return 'Begint over $time';
  }

  @override
  String predictLiveEndsIn(String time) {
    return 'Live · Eindigt over $time';
  }

  @override
  String predictEndsIn(String time) {
    return 'Eindigt over $time';
  }

  @override
  String get predictYesChance => 'Kans op ja';

  @override
  String predictOutcomeLeading(String outcome) {
    return '$outcome ligt voor';
  }

  @override
  String get betSlipBalanceUpdating => 'Saldo bijwerken…';

  @override
  String betSlipAvailableAmount(String amount) {
    return 'Beschikbaar $amount';
  }

  @override
  String get betSlipAdvancedTitle => 'Geavanceerde voorspelling';

  @override
  String betSlipLimitAt(String price) {
    return 'Limiet · $price';
  }

  @override
  String get betSlipLimitExplainer =>
      'Blijft staan op jouw prijs tot hij wordt uitgevoerd of je annuleert. Mogelijk wordt hij nooit uitgevoerd.';

  @override
  String betSlipMarketExplainer(String slippage) {
    return 'Wordt direct uitgevoerd tegen de huidige kansen. Je betaalt tot $slippage% meer als de prijs verandert voordat de order binnenkomt.';
  }

  @override
  String get slipExpertSettings => 'Expertinstellingen';

  @override
  String get betSlipEstimatedShares => 'Geschatte aandelen';

  @override
  String get betSlipFromPredictions => 'Vanuit Voorspellingen';

  @override
  String marketCardStartsIn(String time) {
    return 'Begint over $time';
  }

  @override
  String marketCardStartsOn(String date) {
    return 'Begint $date';
  }

  @override
  String get marketCardSoon => 'binnenkort';

  @override
  String get pmOrdersConnectLedger =>
      'Verbind Voorspellingen voor deze Ledger om orders te laden.';

  @override
  String get pmOrdersCancelAllFailed =>
      'Kan niet alle orders annuleren. Probeer het opnieuw.';

  @override
  String get ordersCancelAll => 'Alles annuleren';

  @override
  String get betHistoryTitle => 'Geschiedenis voorspellingen';

  @override
  String get betHistoryEmpty => 'Nog geen voorspellingen';

  @override
  String get betHistoryEmptyBody =>
      'Je geplaatste, gewonnen en verloren voorspellingen verschijnen hier.';

  @override
  String groupNoMatchesIn(String title) {
    return 'Geen resultaten in $title';
  }

  @override
  String groupSearchIn(String title) {
    return 'Zoek in $title';
  }

  @override
  String get clearRulesTitle => 'Marktregels';

  @override
  String get clearRulesUnavailable =>
      'De volledige uitslagregels konden nu niet worden geladen. Je kunt deze positie nog steeds wissen.';

  @override
  String get marketResolved => 'Markt afgehandeld';

  @override
  String get slipDependsOnPosition => 'Hangt af van je open positie';

  @override
  String get slipEnterLimitPrice => 'Voer een limietprijs in.';

  @override
  String get slipEnterStartEndPrices => 'Voer start- en eindprijzen in.';

  @override
  String get slipScaleMinOrders =>
      'Een scale-order heeft minstens 2 orders nodig.';

  @override
  String get slipTwapDurationRange =>
      'De looptijd moet tussen 5 minuten en 7 dagen liggen.';

  @override
  String get slipEnterTriggerPrice => 'Voer een triggerprijs in.';

  @override
  String get slipTpAboveEntry =>
      'Take-profit moet boven de instapprijs liggen.';

  @override
  String get slipTpBelowEntry =>
      'Take-profit moet onder de instapprijs liggen.';

  @override
  String get slipSlBelowEntry => 'Stop-loss moet onder de instapprijs liggen.';

  @override
  String get slipSlAboveEntry => 'Stop-loss moet boven de instapprijs liggen.';

  @override
  String get slipTrailingBelow100 => 'Voer een trailingafstand onder 100% in.';

  @override
  String get slipEnterTrailingDistance => 'Voer een trailingafstand in.';

  @override
  String get slipEnterActivationPrice => 'Voer een activeringsprijs in.';

  @override
  String slipYouHold(String size, String coin, String value) {
    return 'Je bezit $size $coin ($value).';
  }

  @override
  String slipYouHoldNone(String coin) {
    return 'Je bezit geen $coin om te verkopen.';
  }

  @override
  String get slipWaitingForPrice => 'Wachten op een prijs…';

  @override
  String slipAdvancedTitle(String side, String coin) {
    return '$side $coin · Geavanceerd';
  }

  @override
  String get slipMarketOrder => 'Marktorder';

  @override
  String get slipLimitOrder => 'Limietorder';

  @override
  String get slipReduceOnly => 'Alleen verkleinen';

  @override
  String get slipTakeProfitStopLoss => 'Take-profit / stop-loss';

  @override
  String get slipPostOnly => 'Post-only';

  @override
  String slipMaxSlippageSummary(String percent) {
    return '$percent% max. slippage';
  }

  @override
  String get slipScaleOrder => 'Scale-order';

  @override
  String get slipStopLimit => 'Stop-limit';

  @override
  String get slipStopMarket => 'Stop-market';

  @override
  String get slipTakeLimit => 'Take-limit';

  @override
  String get slipTakeMarket => 'Take-market';

  @override
  String get slipTwapOrder => 'TWAP-order';

  @override
  String get slipScale => 'Scale';

  @override
  String get slipProtectPosition => 'Deze positie beschermen';

  @override
  String get slipAttachTrailing => 'Trailing stop toevoegen';

  @override
  String get slipTrailingExplainLong =>
      'Volgt de top en verkoopt de positie als de prijs met jouw afstand daalt. Wordt geplaatst zodra de order is uitgevoerd.';

  @override
  String get slipTrailingExplainShort =>
      'Volgt de bodem en koopt de positie terug als de prijs met jouw afstand stijgt. Wordt geplaatst zodra de order is uitgevoerd.';

  @override
  String get slipPercent => 'Procent';

  @override
  String get slipDistancePercent => 'Afstand (%)';

  @override
  String get slipDistance => 'Afstand';

  @override
  String get slipActivationPrice => 'Activeringsprijs';

  @override
  String get slipStartFollowingAtPrice => 'Begin met volgen bij een prijs';

  @override
  String slipTrailingNotPlaced(String reason) {
    return 'De order is uitgevoerd, maar de trailing stop is niet geplaatst: $reason';
  }

  @override
  String get slipCross => 'Cross';

  @override
  String get slipIsolated => 'Geïsoleerd';

  @override
  String slipMaxLeverage(String leverage) {
    return 'Max. ${leverage}x';
  }

  @override
  String get slipIsolatedOnly =>
      'Alleen geïsoleerde marge. Deze markt ondersteunt geen cross-marge.';

  @override
  String slipHeld(String amount) {
    return 'In bezit: $amount';
  }

  @override
  String get slipTotalMargin => 'Totale marge';

  @override
  String get slipStartPrice => 'Startprijs';

  @override
  String get slipEndPrice => 'Eindprijs';

  @override
  String get slipNumberOfOrders => 'Aantal orders';

  @override
  String get slipTwapMinutes => 'Looptijd (minuten, min. 5)';

  @override
  String get slipRandomizeTiming => 'Timing van deelorders willekeurig maken';

  @override
  String get slipTriggerPrice => 'Triggerprijs';

  @override
  String get slipPostOnlyOption => 'Post-only (maker, ALO)';

  @override
  String get slipReduceOnlyOption =>
      'Alleen verkleinen (opent nooit een nieuwe positie)';

  @override
  String get slipTimeInForce => 'Geldigheidsduur';

  @override
  String get slipAttachTpSl => 'Take-profit / stop-loss toevoegen';

  @override
  String get slipTakeProfitPrice => 'Take-profitprijs';

  @override
  String get slipStopLossPrice => 'Stop-lossprijs';

  @override
  String get slipVerbBuys => 'koopt';

  @override
  String get slipVerbSells => 'verkoopt';

  @override
  String get slipVerbGoesLong => 'gaat long in';

  @override
  String get slipVerbGoesShort => 'gaat short in';

  @override
  String get slipMarginCross => 'cross';

  @override
  String get slipMarginIsolated => 'geïsoleerde';

  @override
  String slipLeverageSuffix(String leverage, String mode) {
    return ' met ${leverage}x hefboom en $mode marge';
  }

  @override
  String get slipReduceSentence =>
      ' Hij kan je positie alleen verkleinen, nooit een nieuwe openen.';

  @override
  String get slipTpSlSentence =>
      ' Er zijn een take-profit en stop-loss gekoppeld die de positie sluiten als ze worden geraakt.';

  @override
  String slipAction(String verb, String coin, String leverage) {
    return '$verb $coin$leverage';
  }

  @override
  String slipSliceAction(String verb, String coin, String leverage) {
    return '$verb telkens een deel van $coin$leverage';
  }

  @override
  String slipExplainMarket(String slippage, String action, String extra) {
    return 'Wordt nu uitgevoerd tegen de beste beschikbare prijs, tot $slippage% van de huidige prijs. De order $action.$extra';
  }

  @override
  String get slipTifIoc =>
      ' Wat niet direct wordt uitgevoerd, wordt geannuleerd.';

  @override
  String get slipTifAlo =>
      ' Hij staat alleen in het orderboek (post-only), dus je betaalt de makerkosten.';

  @override
  String get slipTifGtc =>
      ' Hij blijft in het orderboek tot hij wordt uitgevoerd of geannuleerd.';

  @override
  String slipExplainLimit(String price, String action, String extra) {
    return 'Staat op $price en wordt alleen uitgevoerd tegen die prijs of beter. De order $action.$extra';
  }

  @override
  String slipExplainScale(
      int count, String start, String end, String action, String extra) {
    return 'Plaatst $count limietorders verspreid tussen $start en $end. Elke order $action.$extra';
  }

  @override
  String slipExplainTwap(int minutes, String action, String extra) {
    return 'Verdeelt de order over $minutes minuten in kleine marktorders om de gemiddelde prijs te volgen. De order $action.$extra';
  }

  @override
  String slipExplainStopMarket(
      String coin, String trigger, String action, String extra) {
    return 'Wacht tot $coin op $trigger staat en stuurt dan een marktorder. Deze order $action.$extra';
  }

  @override
  String slipExplainStopLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return 'Wacht tot $coin op $trigger staat en plaatst dan een limietorder op $limit. Deze order $action.$extra';
  }

  @override
  String slipExplainTakeMarket(
      String coin, String trigger, String action, String extra) {
    return 'Neemt winst zodra $coin $trigger bereikt. Een marktorder $action.$extra';
  }

  @override
  String slipExplainTakeLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return 'Neemt winst zodra $coin $trigger bereikt. Een limietorder op $limit $action.$extra';
  }

  @override
  String get slipPositionValue => 'Positiewaarde';

  @override
  String get slipEstLiquidation => 'Geschatte liquidatie';

  @override
  String get slipNotional => 'Nominale waarde';

  @override
  String get slipEstEntry => 'Geschatte instap';

  @override
  String get slipRange => 'Bereik';

  @override
  String slipLegsCount(int count) {
    return '$count delen';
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
      'Geschat op basis van je accountvermogen, je hefboom en de onderhoudsmarge van Hyperliquid (de helft van de initiële marge bij maximale hefboom). Andere posities, kosten en funding beïnvloeden dit. Het platform bepaalt het definitieve cijfer na uitvoering.';

  @override
  String get slipLiqNoteIsolated =>
      'Geschat op basis van je marge, je hefboom en de onderhoudsmarge van Hyperliquid (de helft van de initiële marge bij maximale hefboom). Kosten, funding en niveaus voor grote posities beïnvloeden dit. Het platform bepaalt het definitieve cijfer na uitvoering.';

  @override
  String slipWideSpread(String percent) {
    return 'Grote spread: $percent%. Marktorders kunnen hier merkbaar afwijken van de middenprijs.';
  }

  @override
  String slipCtaLimit(String side, String coin) {
    return '$side $coin limiet plaatsen';
  }

  @override
  String slipCtaScale(int count, String side) {
    return '$count gespreide $side-orders plaatsen';
  }

  @override
  String slipCtaTwap(int minutes) {
    return 'TWAP starten · $minutes min';
  }

  @override
  String get slipCtaStop => 'Stoporder plaatsen';

  @override
  String get slipCtaTakeProfit => 'Take-profit plaatsen';

  @override
  String get closeMarketUnavailable =>
      'Markt niet beschikbaar. Probeer het later opnieuw.';

  @override
  String get closeOrderDetailsUnavailable =>
      'Ordergegevens niet beschikbaar voor deze markt.';

  @override
  String closeTitle(String coin) {
    return '$coin sluiten';
  }

  @override
  String closeNowPercent(int percent) {
    return 'Nu $percent% sluiten';
  }

  @override
  String get closeMarketCta => 'Sluiten tegen marktprijs';

  @override
  String get closeLimitCta => 'Limiet-sluiting plaatsen';

  @override
  String get closeStopMarketCta => 'Stop-market-sluiting plaatsen';

  @override
  String get closeStopLimitCta => 'Stop-limit-sluiting plaatsen';

  @override
  String get closeTakeMarketCta => 'Take-market-sluiting plaatsen';

  @override
  String get closeTakeLimitCta => 'Take-limit-sluiting plaatsen';

  @override
  String get closeTwapCta => 'TWAP-sluiting plaatsen';

  @override
  String get closeTwapMinutes => 'Looptijd (minuten, 5–10080)';

  @override
  String get trailingClose => 'Sluiten';

  @override
  String get trailingFollowsLowBuys =>
      'Volgt de bodem en koopt als de prijs met je trailingafstand stijgt.';

  @override
  String get trailingFollowsHighSells =>
      'Volgt de top en verkoopt als de prijs met je trailingafstand daalt.';

  @override
  String get trailingDistance => 'Trailingafstand';

  @override
  String get trailingDistanceUsd => 'Afstand (USD)';

  @override
  String get trailingActivationPriceUsd => 'Activeringsprijs (USD)';

  @override
  String get trailingPlace => 'Trailing stop plaatsen';

  @override
  String get hlOrdersEmpty =>
      'Geen openstaande orders.\nOrders die niet direct worden uitgevoerd, verschijnen hier.';

  @override
  String get hlOrdersStop => 'Stop';

  @override
  String get hlOrdersReduceOnly => 'Alleen verkleinen';

  @override
  String get hlOrdersTrailingStopMarket => 'Trailing stop-market';

  @override
  String get hlNoHistoryYet => 'Nog geen geschiedenis';

  @override
  String get hlClosePosition => 'Positie sluiten';

  @override
  String get hlLongsPayShorts => 'Longs betalen shorts';

  @override
  String get hlShortsPayLongs => 'Shorts betalen longs';

  @override
  String get hlChartEntry => 'Instap';

  @override
  String get hlChartLiq => 'Liq';

  @override
  String hlChartYourEntry(String price) {
    return 'Jouw instap $price';
  }

  @override
  String hlChartLiquidationCaption(String price) {
    return 'Liquidatie $price';
  }

  @override
  String get hlPositionYouPutIn => 'Jouw inleg';

  @override
  String hlPositionLeverage(String leverage) {
    return '${leverage}x hefboom';
  }

  @override
  String get hlPositionNoLeverage => 'Geen hefboom';

  @override
  String hlPositionWorthNow(String amount) {
    return 'Nu $amount waard';
  }

  @override
  String hlPositionProfit(String amount, String percent) {
    return 'Winst $amount ($percent)';
  }

  @override
  String hlPositionLoss(String amount, String percent) {
    return 'Verlies $amount ($percent)';
  }

  @override
  String get hlChartTrail => 'Trail';

  @override
  String get hlChartStop => 'Stop';

  @override
  String get hlTakeProfit => 'Take-profit';

  @override
  String get hlStopLoss => 'Stop-loss';

  @override
  String get hlBuyLimit => 'Kooplimiet';

  @override
  String get hlSellLimit => 'Verkooplimiet';

  @override
  String get hlOrderBookUnavailable => 'Orderboek niet beschikbaar';

  @override
  String get hlOrderBook => 'Orderboek';

  @override
  String get hlEmptyBook => 'Leeg orderboek';

  @override
  String get hlSpread => 'Spread';

  @override
  String get hlRecentTrades => 'Recente transacties';

  @override
  String get hlWaitingNextTrade => 'Wachten op de volgende transactie';

  @override
  String get hlMark => 'Mark';

  @override
  String get hlOpenInterest => 'Open interest';

  @override
  String get hlFunding => 'Funding';

  @override
  String hlChartBoughtSize(String size) {
    return '$size gekocht';
  }

  @override
  String hlChartSoldSize(String size) {
    return '$size verkocht';
  }

  @override
  String get hlChartYouTraded => 'Hier had je een order';

  @override
  String get hlChartYouBought => 'Hier kocht je';

  @override
  String get hlChartYouSold => 'Hier verkocht je';

  @override
  String hlChartOpenedLong(String size) {
    return 'Long geopend $size';
  }

  @override
  String hlChartOpenedShort(String size) {
    return 'Short geopend $size';
  }

  @override
  String hlChartAddedLong(String size) {
    return 'Long uitgebreid $size';
  }

  @override
  String hlChartAddedShort(String size) {
    return 'Short uitgebreid $size';
  }

  @override
  String hlChartReducedLong(String size) {
    return 'Long verkleind $size';
  }

  @override
  String hlChartReducedShort(String size) {
    return 'Short verkleind $size';
  }

  @override
  String hlChartClosedLong(String size) {
    return 'Long gesloten $size';
  }

  @override
  String hlChartClosedShort(String size) {
    return 'Short gesloten $size';
  }

  @override
  String hlChartFlippedLong(String size) {
    return 'Gedraaid naar long $size';
  }

  @override
  String hlChartFlippedShort(String size) {
    return 'Gedraaid naar short $size';
  }

  @override
  String hlChartLiquidatedSize(String size) {
    return 'Geliquideerd $size';
  }

  @override
  String get hlChartYouWentLong => 'Hier ging je long';

  @override
  String get hlChartYouWentShort => 'Hier ging je short';

  @override
  String get hlChartYouClosedHere => 'Hier sloot je';

  @override
  String get hlWithdrawalsUnavailable =>
      'Opnames zijn tijdelijk niet beschikbaar. Probeer het later opnieuw.';

  @override
  String get hlNoMarketsNow => 'Nu geen markten om te tonen';

  @override
  String hlChartFillTitle(String action, String coin, String price) {
    return '$action$coin op $price';
  }

  @override
  String get ledgerSummaryOrder => 'Order';

  @override
  String get ledgerSummaryReduceOnly => 'Alleen verkleinen';

  @override
  String get ledgerSummaryTrailingDistance => 'Trailingafstand';

  @override
  String get ledgerSummaryActivation => 'Activering';

  @override
  String get ledgerSummaryImmediately => 'Direct';

  @override
  String get ledgerSummaryActivationFeeMax =>
      'Netwerkactiveringskosten (maximaal)';

  @override
  String get ledgerActionMakeFundsAvailable =>
      'Geld beschikbaar maken voor opname';

  @override
  String get ledgerActionWithdrawToBitcoin =>
      'Opnemen naar je Ledger Bitcoin-wallet';

  @override
  String ledgerTrailingStopSubtitle(String side, String size) {
    return '$side · Trailing stop · $size';
  }

  @override
  String get ledgerFiveMinuteMarkets => '5-minutenmarkten';

  @override
  String get builderSetAmount => 'Bedrag instellen';

  @override
  String get builderOrderNotPlaced => 'De order kon niet worden geplaatst.';

  @override
  String get builderBetNotPlaced =>
      'De voorspelling kon niet worden geplaatst.';

  @override
  String get builderMarketGone => 'Deze markt is niet meer beschikbaar.';

  @override
  String get builderStepBuild => 'Portfolio samenstellen';

  @override
  String get builderStepAmounts => 'Bedragen instellen';

  @override
  String get builderStepReview => 'Controleren en plaatsen';

  @override
  String get builderClearSearch => 'Zoekopdracht wissen';

  @override
  String get builderSearchCoinsStocks => 'Zoek munten en aandelen';

  @override
  String get builderNoMarketsNow => 'Nu geen markten.';

  @override
  String get builderNoMarketsFound => 'Geen markten gevonden.';

  @override
  String get builderMarketsLoadFailed =>
      'Markten konden niet worden geladen. Probeer het later opnieuw.';

  @override
  String get builderSelectMarkets => 'Markten kiezen';

  @override
  String builderContinueSelected(int count) {
    return 'Doorgaan · $count gekozen';
  }

  @override
  String get builderChooseMarkets =>
      'Kies markten om je portfolio samen te stellen.';

  @override
  String get builderReviewPortfolio => 'Portfolio controleren';

  @override
  String builderEditAmountSemantics(String amount) {
    return 'Bedrag bewerken, $amount';
  }

  @override
  String builderBuySpot(String coin) {
    return '$coin kopen · Spot';
  }

  @override
  String get builderRemoveMarket => 'Markt verwijderen';

  @override
  String builderFailedCount(int count) {
    return '$count mislukt. Zie details hierboven.';
  }

  @override
  String get builderAllPlaced => 'Alles is geplaatst.';

  @override
  String builderAddToContinue(String amount) {
    return 'Voeg $amount toe om door te gaan.';
  }

  @override
  String builderPlacingProgress(int done, int total) {
    return '$done van $total plaatsen';
  }

  @override
  String builderDoneOfTotal(int done, int total) {
    return '$done van $total';
  }

  @override
  String builderDepositTo(String pool) {
    return 'Storten op $pool';
  }

  @override
  String builderPlacePredictions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count voorspellingen plaatsen',
      one: '1 voorspelling plaatsen',
    );
    return '$_temp0';
  }

  @override
  String builderPlaceOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count orders plaatsen',
      one: '1 order plaatsen',
    );
    return '$_temp0';
  }

  @override
  String builderAvailableIn(String amount, String pool) {
    return '$amount beschikbaar in $pool';
  }

  @override
  String get importEnterXpub => 'Voer een xPub in';

  @override
  String get importInvalidXpub => 'Ongeldig formaat voor Extended Public Key';

  @override
  String importAlreadyImported(String name) {
    return 'Deze wallet is al geïmporteerd als \"$name\"';
  }

  @override
  String get importEnterAddress => 'Voer een Bitcoin-adres in';

  @override
  String get importInvalidAddress => 'Ongeldig formaat voor Bitcoin-adres';

  @override
  String get pdfNotTaxShort =>
      'Geen belastingdocument. Alleen ter persoonlijke oriëntatie.';

  @override
  String pdfPage(String number) {
    return 'Pagina $number';
  }

  @override
  String pdfPageOf(String number, String count) {
    return 'Pagina $number van $count';
  }

  @override
  String get pdfTotalReceived => 'Totaal ontvangen';

  @override
  String get pdfTotalSent => 'Totaal verstuurd';

  @override
  String get pdfNetFlow => 'Netto stroom';

  @override
  String get pdfOpeningBalance => 'Beginsaldo';

  @override
  String pdfBefore(String date) {
    return 'Vóór $date';
  }

  @override
  String get pdfStartOfHistory => 'Begin van geschiedenis';

  @override
  String get pdfClosingBalance => 'Eindsaldo';

  @override
  String get pdfOpeningPlusNet => 'Beginsaldo plus netto stroom';

  @override
  String get pdfFeesPaid => 'Betaalde kosten';

  @override
  String pdfPlusVenueFees(String amount) {
    return 'Plus $amount platformkosten';
  }

  @override
  String get pdfInvestingRealizedPnl => 'Gerealiseerde winst/verlies Beleggen';

  @override
  String get pdfPredictionsNet => 'Netto Voorspellingen';

  @override
  String get pdfSellsClaimsMinusBets => 'Verkopen en claims min voorspellingen';

  @override
  String get pdfPredictionsClaimed => 'Geclaimde voorspellingen';

  @override
  String pdfPlacedInBets(String amount) {
    return '$amount in voorspellingen geplaatst';
  }

  @override
  String get pdfLargestTransaction => 'Grootste transactie';

  @override
  String get pdfSummary => 'Samenvatting';

  @override
  String get pdfSummaryDesc =>
      'Totalen over de periode, saldi, kosten en gerealiseerde resultaten';

  @override
  String get pdfYearlyBreakdown => 'Uitsplitsing per jaar';

  @override
  String get pdfYearlyDesc => 'Jaar- en kwartaaltotalen per categorie';

  @override
  String get pdfPortfolioOverview => 'Portfolio-overzicht';

  @override
  String get pdfPortfolioDesc =>
      'Verdeling over wallets en verdeling van transactietypes';

  @override
  String get pdfActivityAnalysis => 'Activiteitsanalyse';

  @override
  String get pdfActivityDesc => 'Volumepatronen en kerncijfers';

  @override
  String get pdfActivityLedger => 'Activiteitenregister';

  @override
  String get pdfLedgerDesc =>
      'Tabellen per platform met elke boeking in de periode';

  @override
  String get pdfActivityReport => 'Activiteitenrapport';

  @override
  String pdfPeriodRange(String from, String to) {
    return '$from tot $to';
  }

  @override
  String get pdfGenerated => 'Gemaakt';

  @override
  String get pdfWallets => 'Wallets';

  @override
  String get pdfTransactions => 'Transacties';

  @override
  String get pdfDays => 'Dagen';

  @override
  String get pdfBtcPrice => 'BTC-koers';

  @override
  String get pdfExecutiveSummary => 'Managementsamenvatting';

  @override
  String get pdfContents => 'Inhoud';

  @override
  String pdfCoversOne(String venue) {
    return 'Omvat $venue.';
  }

  @override
  String pdfCoversMany(String list, String last) {
    return 'Omvat $list en $last.';
  }

  @override
  String get pdfYear => 'Jaar';

  @override
  String get pdfReceived => 'Ontvangen';

  @override
  String get pdfReceivedUsd => 'Ontvangen (USD)';

  @override
  String get pdfSent => 'Verstuurd';

  @override
  String get pdfSentUsd => 'Verstuurd (USD)';

  @override
  String get pdfTxs => 'Tx\'s';

  @override
  String get pdfCategory => 'Categorie';

  @override
  String get pdfValueUsd => 'Waarde (USD)';

  @override
  String get pdfShare => 'Aandeel';

  @override
  String get pdfAnnualSummary => 'Jaaroverzicht';

  @override
  String pdfQuarterlyBreakdown(String year) {
    return 'Uitsplitsing per kwartaal ($year)';
  }

  @override
  String get pdfCategoryBreakdown => 'Uitsplitsing per categorie';

  @override
  String get pdfNotTaxTitle => 'Geen belastingdocument';

  @override
  String get pdfTaxAdvice =>
      'Raadpleeg een gekwalificeerde belastingadviseur over de aangifteverplichtingen in jouw rechtsgebied. Getoonde transactiewaarden komen mogelijk niet overeen met de exacte fiatwaarde op het moment van elke transactie.';

  @override
  String get pdfNoActivity => 'Geen activiteit';

  @override
  String get pdfNet => 'Netto';

  @override
  String get pdfWallet => 'Wallet';

  @override
  String pdfAsOf(String date) {
    return 'Per $date';
  }

  @override
  String get pdfWalletAllocation => 'Verdeling over wallets';

  @override
  String get pdfTransactionTypes => 'Transactietypes';

  @override
  String get pdfWalletBreakdown => 'Uitsplitsing per wallet';

  @override
  String get pdfType => 'Type';

  @override
  String get pdfBalance => 'Saldo';

  @override
  String get pdfAllocation => 'Verdeling';

  @override
  String get pdfWalletTracked => 'Gevolgd';

  @override
  String get pdfWalletHardware => 'Hardware';

  @override
  String get pdfWalletWatchOnly => 'Watch-only';

  @override
  String get pdfWalletStandard => 'Standaard';

  @override
  String get pdfKeyMetrics => 'Kerncijfers';

  @override
  String get pdfMostActiveWallet => 'Meest actieve wallet';

  @override
  String get pdfMostActiveMonth => 'Meest actieve maand';

  @override
  String get pdfLargestReceive => 'Grootste ontvangst';

  @override
  String get pdfLargestSend => 'Grootste verzending';

  @override
  String get pdfMedianTx => 'Mediane tx-grootte';

  @override
  String get pdfActiveMonths => 'Actieve maanden';

  @override
  String get pdfActivityByDay => 'Activiteit per dag';

  @override
  String pdfLedgerIntro(String from, String to) {
    return '$from tot $to. Swap- en bankorders tonen beide assets. De bijbehorende overboekingen staan apart vermeld.';
  }

  @override
  String get pdfLedgerContinued => 'Activiteitenregister (vervolg)';

  @override
  String get pdfDate => 'Datum';

  @override
  String get pdfMarket => 'Markt';

  @override
  String get pdfDetails => 'Details';

  @override
  String get pdfAmountUsd => 'Bedrag (USD)';

  @override
  String get pdfAmount => 'Bedrag';

  @override
  String get pdfRealizedPnl => 'Gerealiseerde winst/verlies';

  @override
  String get pdfFiatUsd => 'Fiat (USD)';

  @override
  String get pdfFee => 'Kosten';

  @override
  String get pdfStatus => 'Status';

  @override
  String get pdfNoBalanceData => 'Geen saldogegevens';

  @override
  String get pdfWeekdaysShort => 'Ma,Di,Wo,Do,Vr,Za,Zo';

  @override
  String get pdfVenueInvesting => 'Beleggen (Hyperliquid)';

  @override
  String get pdfVenuePredictions => 'Voorspellingen (Polymarket)';

  @override
  String get pdfOther => 'Overig';

  @override
  String pdfRowSent(String rail) {
    return '$rail verstuurd';
  }

  @override
  String pdfRowReceived(String rail) {
    return '$rail ontvangen';
  }

  @override
  String pdfRowPurchase(String provider) {
    return '$provider-aankoop';
  }

  @override
  String pdfRowSwap(String provider) {
    return '$provider-swap';
  }

  @override
  String get pdfRowUnclaimedDeposit => 'Niet-geclaimde storting';

  @override
  String get pdfRowBankPurchase => 'Bankaankoop';

  @override
  String get pdfRowBankWithdrawal => 'Bankopname';

  @override
  String get pdfRowBitcoinDeposit => 'Bitcoin-storting';

  @override
  String get pdfRowPredictionsReceived => 'Voorspellingen ontvangen';

  @override
  String get pdfRowPredictionsDeposit => 'Storting Voorspellingen';

  @override
  String get pdfRowPredictionsWithdrawal => 'Opname Voorspellingen';

  @override
  String get pdfRowPredictionsBuy => 'Aankoop Voorspellingen';

  @override
  String get pdfRowPredictionsSell => 'Verkoop Voorspellingen';

  @override
  String get pdfRowPredictionsClaim => 'Claim Voorspellingen';

  @override
  String get pdfCatExchange => 'Wissel';

  @override
  String get pdfStatusConfirmed => 'Bevestigd';

  @override
  String get pdfStatusPending => 'In behandeling';

  @override
  String get pdfStatusUnclaimed => 'Niet geclaimd';

  @override
  String get pdfStatusCompleted => 'Voltooid';

  @override
  String get pdfStatusFilled => 'Uitgevoerd';

  @override
  String get pdfStatusFailed => 'Mislukt';

  @override
  String pdfFillsFees(int count, String fees) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uitvoeringen',
      one: '1 uitvoering',
    );
    return '$_temp0, $fees kosten';
  }

  @override
  String pdfEntriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count boekingen',
      one: '1 boeking',
    );
    return '$_temp0';
  }

  @override
  String pdfBtcPriceSuffix(String price) {
    return '. BTC-koers $price';
  }

  @override
  String pdfTxCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tx\'s',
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
      'Dit rapport is alleen ter persoonlijke oriëntatie. Het is geen belastingdocument en kan onvolledig of onjuist zijn.';

  @override
  String pdfShareSubject(String disclaimer) {
    return 'kute-activiteitenrapport. $disclaimer';
  }

  @override
  String get hlChartRangeMax => 'Max';

  @override
  String get hlBookPrice => 'Prijs';

  @override
  String get hlBookSize => 'Grootte';

  @override
  String get hl24hHigh => '24u hoog';

  @override
  String get hl24hLow => '24u laag';

  @override
  String get hl24hVolume => '24u-volume';

  @override
  String hlFundingIn(int minutes) {
    return 'over $minutes min';
  }

  @override
  String hlFundingRateLine(String payer, String hourly, String annual) {
    return '$payer $hourly/u (≈ $annual op jaarbasis)';
  }

  @override
  String get chartIndFundingNote => 'Betalingen tussen longs en shorts';

  @override
  String chartFundingNow(String hourly, String annual, String countdown) {
    return '$hourly/u (≈ $annual op jaarbasis) · $countdown';
  }

  @override
  String chartFundingCumulative(String value) {
    return 'Cumulatief $value';
  }

  @override
  String get chartFundingEmpty => 'Geen funding voor deze data';

  @override
  String get chartFundingError => 'Funding kon niet worden geladen';

  @override
  String get hlWideSpreadAck =>
      'Ik begrijp dat deze markt nu een zeer grote spread heeft.';

  @override
  String hlTwapOver(String size, int minutes) {
    return 'TWAP · $size over $minutes min';
  }

  @override
  String get ledgerNoPositionsYet => 'Nog geen posities';

  @override
  String get pdfFooterTagline => 'kute. Self-custodial Bitcoin-wallet.';

  @override
  String get psbtShareText => 'Onderteken deze transactie';

  @override
  String get usdSendAddressUnsupported =>
      'Dollars kunnen niet naar dit adres worden verstuurd.';

  @override
  String get usdSendConvertedFromDollars => 'Omgezet vanuit je dollars';

  @override
  String get polyPillTrending => 'Trending';

  @override
  String get polyPillBreaking => 'Breaking';

  @override
  String get polyPillNew => 'Nieuw';

  @override
  String get polyPillLive => 'Live';

  @override
  String get polyPillPolitics => 'Politiek';

  @override
  String get polyPillSports => 'Sport';

  @override
  String get polyPillCrypto => 'Crypto';

  @override
  String get polyPillEconomy => 'Economie';

  @override
  String get polyPillWorld => 'Wereld';

  @override
  String get polyPillMore => 'Meer';

  @override
  String get polySubAll => 'Alles';

  @override
  String get polySub5m => '5 min';

  @override
  String get polySub15m => '15 min';

  @override
  String get polySub1h => '1 uur';

  @override
  String get polySub4h => '4 uur';

  @override
  String get polySubDaily => 'Dagelijks';

  @override
  String get polySubWeekly => 'Wekelijks';

  @override
  String get polySubMonthly => 'Maandelijks';

  @override
  String get polySubYearly => 'Jaarlijks';

  @override
  String get polySubPreMarket => 'Pre-market';

  @override
  String get polySubFutures => 'Futures';

  @override
  String get polySubFinance => 'Financiën';

  @override
  String get polyPillEsports => 'Esports';

  @override
  String get polyPillGeopolitics => 'Geopolitiek';

  @override
  String get polyPillTech => 'Tech';

  @override
  String get polyPillCulture => 'Cultuur';

  @override
  String get polyPillWeather => 'Weer';

  @override
  String get polyPillMentions => 'Vermeldingen';

  @override
  String get polyPillElections => 'Verkiezingen';

  @override
  String get polyPillArt => 'Kunst';

  @override
  String get polySubTargets => 'Doelen';

  @override
  String get polySubInstitutions => 'Instellingen';

  @override
  String get polySubIndustry => 'Industrie';

  @override
  String get polySubProtocolMetrics => 'Protocolcijfers';

  @override
  String get polySubStocks => 'Aandelen';

  @override
  String get polySubEarnings => 'Winstcijfers';

  @override
  String get polySubIndices => 'Indices';

  @override
  String get polySubCommodities => 'Grondstoffen';

  @override
  String get polySubForex => 'Forex';

  @override
  String get polySubPrivates => 'Privébedrijven';

  @override
  String get polySubAcquisitions => 'Overnames';

  @override
  String get polySubIpos => 'Beursgangen';

  @override
  String get polySubFedRates => 'Fed-rente';

  @override
  String get polySubPredictionMarkets => 'Voorspellingsmarkten';

  @override
  String get polySubTreasuries => 'Staatsobligaties';

  @override
  String get polySubKpis => 'KPI\'s';

  @override
  String get polySubTemperature => 'Temperatuur';

  @override
  String get polySubPrecipitation => 'Neerslag';

  @override
  String get polySubDrought => 'Droogte';

  @override
  String get polySubGlobal => 'Wereldwijd';

  @override
  String get polySubTornadoes => 'Tornado\'s';

  @override
  String get polySubHurricanes => 'Orkanen';

  @override
  String get polySubEarthquakes => 'Aardbevingen';

  @override
  String get polySubVolcanoes => 'Vulkanen';

  @override
  String get polySubPandemics => 'Pandemieën';

  @override
  String get polySportSoccer => 'Voetbal';

  @override
  String get polySportTennis => 'Tennis';

  @override
  String get polySportCricket => 'Cricket';

  @override
  String get polySportBasketball => 'Basketbal';

  @override
  String get polySportBaseball => 'Honkbal';

  @override
  String get polySportFootball => 'American football';

  @override
  String get polySportHockey => 'IJshockey';

  @override
  String get polySportRugby => 'Rugby';

  @override
  String get polySportTableTennis => 'Tafeltennis';

  @override
  String get polySportDarts => 'Darts';

  @override
  String get polySportVolleyball => 'Volleybal';

  @override
  String get polySportHandball => 'Handbal';

  @override
  String get polySportGolf => 'Golf';

  @override
  String get polySportCombat => 'Vechtsport';

  @override
  String get polySportMotorsports => 'Motorsport';

  @override
  String get polySportCycling => 'Wielrennen';

  @override
  String get polySportChess => 'Schaken';

  @override
  String get polyDayTomorrow => 'Morgen';

  @override
  String get polyMoreTitle => 'Alle categorieën';

  @override
  String get polyStatsTitle => 'Statistieken';

  @override
  String get polyStatEnds => 'Eindigt';

  @override
  String get polyStatEnded => 'Afgelopen';

  @override
  String get polyRulesAndResolution => 'Regels en uitslag';

  @override
  String polyCardMoveToday(String move) {
    return '$move vandaag';
  }

  @override
  String polyCardMoreOutcomes(int count) {
    return '+$count meer';
  }

  @override
  String polyCardMarkets(int count) {
    return '$count markten';
  }

  @override
  String polyCardVolume(String amount) {
    return '$amount vol.';
  }

  @override
  String get polyCountSoFar => 'Telling tot nu toe';

  @override
  String get polyCountNow => 'Nu';

  @override
  String get polyMapRepublican => 'Republikeins';

  @override
  String get polyMapDemocratic => 'Democratisch';

  @override
  String get polyMapIndependent => 'Onafhankelijk';

  @override
  String get polyMapNotRepublican => 'Niet Republikeins';

  @override
  String get polyMapNotDemocratic => 'Niet Democratisch';

  @override
  String polyMapRepublicansFavoured(int count, int total) {
    return 'Republikeinen voor in $count van $total staten';
  }

  @override
  String polyMapDemocratsFavoured(int count, int total) {
    return 'Democraten voor in $count van $total staten';
  }

  @override
  String polyMapYesLeads(int count, int total) {
    return 'Ja voor in $count van $total staten';
  }

  @override
  String get polyMapNoMarket => 'Geen open markt';

  @override
  String get polyMapChanceOfYes => 'Kans op Ja';

  @override
  String get polyMapTapToBuild => 'Tik op de staten om je kaart te maken';

  @override
  String get polyMapMostLikely => 'Meest waarschijnlijke kaart';

  @override
  String get polyMapYourMap => 'Jouw kaart';

  @override
  String get polyMapNoSuchMap => 'Geen markt voor deze kaart';

  @override
  String get polyMapBackToMostLikely =>
      'Terug naar de meest waarschijnlijke kaart';

  @override
  String polyMapStatePick(String state, String side) {
    return '$state: $side op jouw kaart';
  }

  @override
  String get polyPillWatchlist => 'Volglijst';

  @override
  String get polyWatchlistAdd => 'Aan volglijst toevoegen';

  @override
  String get polyWatchlistRemove => 'Van volglijst verwijderen';

  @override
  String get hlWatchlistCreate => 'Volglijst maken';

  @override
  String get hlWatchlistCreateHint =>
      'Kies de markten die je volgt. Beleggen opent ermee.';

  @override
  String get livestreamInMiniPlayer => 'Speelt af in de minispeler';

  @override
  String polyLivePossession(String team) {
    return '$team heeft de bal';
  }

  @override
  String get polyMomentumTitle => 'Momentum';

  @override
  String polyPressureLabel(String team) {
    return 'Druk: $team';
  }

  @override
  String polyPressureCaption(String points, String minutes) {
    return 'Alleen afgeleid uit de kansen: winkans $points punten omhoog in $minutes min zonder verandering in de stand.';
  }

  @override
  String polyPressureCaptionTotals(String points, String minutes) {
    return 'Alleen afgeleid uit de kansen: winkans $points punten omhoog in $minutes min zonder verandering in de stand, en de Over-prijs stijgt ook.';
  }

  @override
  String polyMapsEarlier(String score) {
    return 'Eerdere maps $score';
  }

  @override
  String get polyGameMoneyline => 'Winnaar';

  @override
  String get polyGameSpread => 'Spread';

  @override
  String get polyGameTotal => 'Totaal';

  @override
  String get polyMoreMarkets => 'Meer markten';

  @override
  String get polyGroupHalves => 'Helften';

  @override
  String get polyGroupQuarters => 'Kwarten';

  @override
  String get polySubStreams => 'Streams';

  @override
  String polyGameInPlayDelay(String seconds) {
    return 'Zolang de wedstrijd live is, wachten orders ${seconds}s voordat ze het orderboek bereiken.';
  }

  @override
  String get polyMarkerGoal => 'Doelpunt';

  @override
  String get polyMarkerTouchdown => 'TD';

  @override
  String get polyMarkerFieldGoal => 'FG';

  @override
  String get polyMarkerScore => 'Score';

  @override
  String get polyMarkerCorrection => 'Stand gecorrigeerd';

  @override
  String get polyMarkerFinal => 'Einde';

  @override
  String polyMarkerFinalOn(String date) {
    return 'Einde · $date';
  }

  @override
  String polyKickoffToday(String time) {
    return 'Vandaag $time';
  }

  @override
  String polyKickoffTomorrow(String time) {
    return 'Morgen $time';
  }

  @override
  String polyPosEndsTodayAt(String time) {
    return 'Eindigt vandaag om $time';
  }

  @override
  String polyPosEndsTomorrowAt(String time) {
    return 'Eindigt morgen om $time';
  }

  @override
  String polyKickoffStartsInMinutes(int minutes) {
    return 'Begint over $minutes min';
  }

  @override
  String get polyMarkerHalfTime => 'Rust';

  @override
  String get polyMarkerSecondHalf => '2e helft';

  @override
  String get polyMarkerFullTime => 'Eindstand';

  @override
  String polyMarkerSet(String number) {
    return 'Set $number';
  }

  @override
  String polyMarkerMap(String number) {
    return 'Map $number';
  }

  @override
  String polyMarkerMapWon(String number) {
    return 'Map $number gewonnen';
  }

  @override
  String polyMarkerMapWonBy(String number, String team) {
    return 'Map $number naar $team';
  }

  @override
  String polyMarkerApprox(String label) {
    return '$label (tijd bij benadering)';
  }

  @override
  String get livestreamMiniPlayer => 'Minispeler';

  @override
  String livestreamOnHost(String host) {
    return 'Live op $host';
  }

  @override
  String livestreamNowPlaying(String title) {
    return 'Speelt nu: $title';
  }

  @override
  String get hlPillTrending => 'Trending';

  @override
  String get hlKindAll => 'Alles';

  @override
  String get comboCombineTitle => 'Combineer tot één voorspelling';

  @override
  String get comboCombineSubtitle =>
      'Eén bedrag. Elk onderdeel moet winnen, voor een hogere uitbetaling.';

  @override
  String get comboStake => 'Bedrag';

  @override
  String get comboGettingPrice => 'Prijs ophalen';

  @override
  String get comboPaysIfAllWin => 'Betaalt uit als elk onderdeel wint';

  @override
  String get comboMultiplier => 'Vermenigvuldiger';

  @override
  String comboPriceValidFor(int seconds) {
    return 'Prijs geldig voor ${seconds}s';
  }

  @override
  String get comboRefreshingPrice => 'Prijs vernieuwen';

  @override
  String get comboGetNewPrice => 'Nieuwe prijs ophalen';

  @override
  String get comboNoPrice =>
      'Nu geen prijs voor deze combi. Probeer een ander bedrag of andere onderdelen.';

  @override
  String get comboPriceFailed => 'Kan geen prijs ophalen. Probeer het opnieuw.';

  @override
  String get comboTooManyPrices =>
      'Te veel prijzen opgevraagd. Wacht een minuut en probeer het opnieuw.';

  @override
  String get comboPlace => 'Combi plaatsen';

  @override
  String get comboPlaced => 'Combi geplaatst';

  @override
  String comboPlacedBody(String amount) {
    return 'Betaalt $amount uit als elk onderdeel wint.';
  }

  @override
  String get comboSettling =>
      'Je combi wordt afgewikkeld. We blijven het controleren.';

  @override
  String get comboDeclined =>
      'De prijs is ingetrokken voordat je combi werd uitgevoerd. Er is niets uitgegeven.';

  @override
  String get comboPriceChanged =>
      'De prijs is gewijzigd. Controleer de nieuwe prijs en bevestig opnieuw.';

  @override
  String get comboStillSettling =>
      'Een eerdere combi wordt nog afgewikkeld. Probeer het zo opnieuw.';

  @override
  String comboLegsLabel(int count) {
    return 'Combi · $count onderdelen';
  }

  @override
  String stepUpReasonCombo(int count) {
    return 'Bevestig je combi met $count onderdelen';
  }

  @override
  String get stepUpReasonComboClose => 'Bevestig het sluiten van je combi';

  @override
  String get combosTitle => 'Combi\'s';

  @override
  String get comboPotentialPayout => 'Mogelijke uitbetaling';

  @override
  String get comboEstimatedValue => 'Geschatte waarde';

  @override
  String get comboEstimateNote =>
      'Schatting op basis van de prijzen van de onderdelen. De exacte prijs zie je bij het sluiten.';

  @override
  String comboLegsSettled(int settled, int total) {
    return '$settled van $total onderdelen afgewikkeld';
  }

  @override
  String get comboLegWon => 'Gewonnen';

  @override
  String get comboLegLost => 'Verloren';

  @override
  String get comboLegOpen => 'Open';

  @override
  String get comboLegVoid => 'Vervallen';

  @override
  String get comboLegs => 'Onderdelen';

  @override
  String get comboChartEstimate => 'Geschatte waarde in de tijd';

  @override
  String get comboChartUnavailable => 'Nog geen grafiek voor deze combi';

  @override
  String get comboClose => 'Combi sluiten';

  @override
  String comboCloseFor(String amount) {
    return 'Je ontvangt $amount';
  }

  @override
  String get comboCloseExact => 'Exact bedrag na kosten';

  @override
  String comboClosed(String amount) {
    return 'Combi gesloten voor $amount';
  }

  @override
  String get comboNoBuyers =>
      'Niemand koopt deze combi op dit moment. Probeer het later opnieuw.';

  @override
  String comboClaim(String amount) {
    return '$amount claimen';
  }

  @override
  String get comboLost => 'Deze combi heeft verloren';

  @override
  String get hlOrdersEndedTitle => 'Beëindigd door Hyperliquid';

  @override
  String get hlOrderEndedMargin =>
      'Geannuleerd: er was niet genoeg marge om hem open te houden.';

  @override
  String get hlOrderEndedReduceOnly =>
      'Geannuleerd: hij kon alleen een positie verkleinen die er niet meer is.';

  @override
  String get hlOrderEndedSibling =>
      'Geannuleerd: de bijbehorende take-profit of stop-loss is uitgevoerd.';

  @override
  String get hlOrderEndedOiCap =>
      'Geannuleerd: deze markt heeft zijn open-interestlimiet bereikt.';

  @override
  String get hlOrderEndedDelisted =>
      'Geannuleerd: deze markt is van de lijst gehaald.';

  @override
  String get hlOrderEndedLiquidated =>
      'Geannuleerd: de positie is geliquideerd.';

  @override
  String get hlOrderEndedSelfTrade =>
      'Geannuleerd: hij zou zijn uitgevoerd tegen een andere order van jou.';

  @override
  String get hlOrderEndedScheduled =>
      'Geannuleerd door een geplande annulering.';

  @override
  String get hlOrderEndedTriggered =>
      'Geactiveerd: de prijs is bereikt en de order is verstuurd.';

  @override
  String get hlOrderEndedRejected => 'Afgewezen door Hyperliquid.';

  @override
  String get hlOrderEndedOther => 'Beëindigd door Hyperliquid.';

  @override
  String hlBannerFilled(String coin) {
    return '$coin-order uitgevoerd';
  }

  @override
  String hlBannerTakeProfit(String coin) {
    return '$coin take-profit geactiveerd';
  }

  @override
  String hlBannerStopLoss(String coin) {
    return '$coin stop-loss geactiveerd';
  }

  @override
  String hlBannerTriggered(String coin) {
    return '$coin triggerorder verstuurd';
  }

  @override
  String hlBannerLiquidated(String coin) {
    return 'Je $coin-positie is geliquideerd';
  }

  @override
  String hlBannerLiquidationRisk(String coin, String distance, String price) {
    return '$coin staat $distance van de liquidatieprijs ($price). Voeg marge toe of verklein de positie.';
  }

  @override
  String hlBannerFunding(String coin, String amount) {
    return '$coin-funding is hoog: je positie betaalt ongeveer $amount per dag.';
  }

  @override
  String hlBannerOrderCancelled(String coin, String reason) {
    return '$coin-order: $reason';
  }

  @override
  String hlNextFundingPay(String time, String amount) {
    return 'Volgende funding over $time: je betaalt ongeveer $amount';
  }

  @override
  String hlNextFundingReceive(String time, String amount) {
    return 'Volgende funding over $time: je ontvangt ongeveer $amount';
  }

  @override
  String hlMinutesShort(int count) {
    return '$count min';
  }

  @override
  String hlBannerTakeProfitNear(String coin, String distance, String price) {
    return '$coin staat $distance van je take-profitprijs ($price).';
  }

  @override
  String hlBannerStopLossNear(String coin, String distance, String price) {
    return '$coin staat $distance van je stop-lossprijs ($price).';
  }

  @override
  String get hlLayerPressure => 'Koop-/verkoopdruk';

  @override
  String get hlLayerPressureNote =>
      'Aandeel gekocht en verkocht in de laatste 5 minuten';

  @override
  String get hlLayerBigTrades => 'Grote transacties';

  @override
  String get hlLayerBigTradesNote =>
      'Ongewoon grote transacties sinds je de grafiek opende';

  @override
  String get hlLayerOi => 'Open-interestsignaal';

  @override
  String get hlLayerOiNote =>
      'Getoond na 10 minuten op de grafiek, als het sterk beweegt';

  @override
  String get hlLayerCrowd => 'Niveaus uit Voorspellingen';

  @override
  String get hlLayerCrowdNote =>
      'Kans om een prijs te bereiken, volgens Voorspellingen';

  @override
  String get hlLayerMacro => 'Fed- en inflatiedata';

  @override
  String get hlLayerMacroNote =>
      'Volgend Fed-besluit en Amerikaans inflatierapport';

  @override
  String hlChartCrowdLevel(String percent, String date) {
    return '$percent vóór $date';
  }

  @override
  String get hlChartFedDecision => 'Fed-besluit';

  @override
  String get hlChartUsInflation => 'VS-inflatie';

  @override
  String hlChartOiRising(String percent, int minutes) {
    return 'Open interest stijgt: $percent in $minutes min';
  }

  @override
  String hlChartOiFalling(String percent, int minutes) {
    return 'Open interest daalt: $percent in $minutes min';
  }

  @override
  String get hlMarginAdd => 'Marge toevoegen';

  @override
  String get hlMarginRemove => 'Marge verwijderen';

  @override
  String get hlMarginAddExplain =>
      'Meer marge zet de liquidatieprijs verder weg. Het komt uit je beschikbare cash.';

  @override
  String get hlMarginRemoveExplain =>
      'Minder marge brengt de liquidatieprijs dichterbij. Het gaat terug naar je beschikbare cash.';

  @override
  String hlMarginCanAdd(String amount) {
    return 'Beschikbaar: $amount';
  }

  @override
  String hlMarginCanRemove(String amount) {
    return 'Kan verwijderen: $amount';
  }

  @override
  String get hlMarginLeverageAfter => 'Hefboom daarna';

  @override
  String get hlMarginTooMuch => 'Dat is meer dan je kunt verplaatsen.';

  @override
  String get hlMarginAdded => 'Marge toegevoegd';

  @override
  String get hlMarginRemoved => 'Marge verwijderd';

  @override
  String hlMarginStepUp(String coin) {
    return 'Marge op $coin wijzigen';
  }

  @override
  String get hlPositionMoney => 'Je geld in de positie';

  @override
  String get hlIfYouCloseNow => 'Als je nu sluit';

  @override
  String get hlMargin => 'Marge';

  @override
  String get hlPositionSizeExplain =>
      'De positiegrootte is het bedrag dat je hefboom aanstuurt, niet je geld. Bij sluiten krijg je je marge terug plus de winst of het verlies.';

  @override
  String get hlLiquidation => 'Liquidatie';

  @override
  String hlLiqAway(String percent) {
    return '$percent verwijderd';
  }

  @override
  String get hlNoLiquidationPrice => 'Geen liquidatieprijs';

  @override
  String get hlMarginModeAdd => 'Toevoegen';

  @override
  String get hlMarginModeRemove => 'Verwijderen';

  @override
  String hlMarginAddTitle(String coin) {
    return 'Marge toevoegen aan $coin';
  }

  @override
  String hlMarginRemoveTitle(String coin) {
    return 'Marge verwijderen van $coin';
  }

  @override
  String hlMarginAddSummary(String amount) {
    return 'Voegt $amount van je Beleggen-saldo toe aan deze positie.';
  }

  @override
  String hlMarginRemoveSummary(String amount) {
    return 'Haalt $amount uit deze positie terug naar je Beleggen-saldo.';
  }

  @override
  String hlMarginLiqMoves(String from, String to) {
    return 'De liquidatieprijs gaat van $from naar $to.';
  }

  @override
  String hlMarginCashMoves(String from, String to) {
    return 'Je Beleggen-saldo gaat van $from naar $to.';
  }

  @override
  String hlSlipChangesPosition(String coin) {
    return 'Dit wijzigt ook de hefboom en margemodus van je open $coin-positie.';
  }

  @override
  String hlSlipOiCapWarning(String coin) {
    return '$coin zit op zijn open-interestlimiet. Orders die een positie vergroten, kunnen worden afgewezen. Verkleinen of sluiten werkt nog.';
  }

  @override
  String get hlRejectTick =>
      'De prijs past niet bij de prijsstappen van deze markt. Probeer een rondere prijs.';

  @override
  String get hlRejectMinNotional => 'Orders moeten minstens \$10 waard zijn.';

  @override
  String get hlRejectReduceOnly =>
      'Deze order kan je positie alleen verkleinen, maar zou hem hebben vergroot. De positie is mogelijk al gesloten.';

  @override
  String get hlRejectPostOnly =>
      'Een post-only order kan niet direct worden uitgevoerd. Zet de prijs verder van de markt.';

  @override
  String get hlRejectNoLiquidity =>
      'Er was niemand die tegen die prijs wilde kopen of verkopen. Probeer opnieuw of sta meer slippage toe.';

  @override
  String get hlRejectTpsl =>
      'De take-profit- of stop-lossprijs ligt aan de verkeerde kant van de huidige prijs.';

  @override
  String get hlRejectOiCap =>
      'Deze markt zit op zijn open-interestlimiet, dus het vergroten van posities is gepauzeerd. Je kunt nog wel verkleinen of sluiten.';

  @override
  String get hlRejectOracle => 'Die prijs ligt te ver van de marktprijs.';

  @override
  String amountMinimumInline(String amount) {
    return 'Minimum $amount';
  }

  @override
  String get salSource => 'Bron';

  @override
  String get portfolioStatVolume => 'Verhandeld volume';

  @override
  String get portfolioStatTrades => 'Orders';

  @override
  String get investingDeposit => 'Storting voor Beleggen';

  @override
  String get predictionsDeposit => 'Storting voor Voorspellingen';

  @override
  String get walletActionsTitle => 'Financiële hub';

  @override
  String portfolioCategoryShare(String percent) {
    return '$percent van het totaal';
  }

  @override
  String get shareHeaderLabel => 'Stuur naar een vriend';

  @override
  String get bragPositionAction => 'Pronk met deze positie';

  @override
  String get bragPositionActionSub => 'Een kaart met je resultaat';

  @override
  String get bragPortfolioAction => 'Pronk met je portfolio';

  @override
  String get bragBarLabel => 'Delen en opscheppen';

  @override
  String get bragPortfolioBarLabel => 'Portfolio delen';

  @override
  String get bragPnlBarLabel => 'Winst delen';

  @override
  String get bragMyPnl => 'Mijn winst';

  @override
  String bragShareText(String title, String link) {
    return '$title op Kute $link';
  }

  @override
  String get bragMyPortfolio => 'Mijn portfolio';

  @override
  String bragHoldingsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count meer',
      one: '+$count meer',
    );
    return '$_temp0';
  }

  @override
  String get bragCodeLabel => 'Code';

  @override
  String get bragSinceYouBought => 'Sinds aankoop';

  @override
  String get bragAboutIt => 'Schep erover op';

  @override
  String get positionShareCardSub =>
      'Stuur de markt of schep op over je resultaat';

  @override
  String get recoverYourAccountTitle => 'Herstel je account';

  @override
  String get barNeedAmount => 'Voer een bedrag in';

  @override
  String get barNeedLowerAmount => 'Verlaag het bedrag';

  @override
  String get barNeedRaiseAmount => 'Verhoog het bedrag';

  @override
  String get barNeedRecipient => 'Kies een ontvanger';

  @override
  String get barNeedNetwork => 'Kies een netwerk';

  @override
  String get barNeedCoin => 'Kies een munt';

  @override
  String get barNeedAddress => 'Plak een adres';

  @override
  String get barNeedValidAddress => 'Controleer het adres';

  @override
  String get barNeedTick => 'Vink het vakje aan om door te gaan';

  @override
  String get barNeedPin => 'Voer je 6-cijferige PIN in';

  @override
  String get barNeedPinAgain => 'Voer de PIN opnieuw in';

  @override
  String get barNeedPinCreate => 'Aanmaken';

  @override
  String get barNeedName => 'Voer een naam in';

  @override
  String get barNeedCode => 'Voer een code in';

  @override
  String get barNeedPhrase => 'Voer je 12 woorden in';

  @override
  String get passkeyChoiceHaveWallet => 'Ik heb al een wallet';

  @override
  String get startLogIn => 'Inloggen';

  @override
  String get logInChoiceDescription => 'Kies hoe je je wallet opent.';

  @override
  String get logInWithWords => 'Gebruik je 12 woorden';

  @override
  String get barNeedPublicKey => 'Plak een publieke sleutel';

  @override
  String get barNeedNote => 'Schrijf een notitie';

  @override
  String get barNeedFee => 'Kies de kosten';

  @override
  String get barNeedPrice => 'Prijs ophalen…';

  @override
  String get barNeedOption => 'Kies een optie';

  @override
  String get barNeedWallet => 'Kies een wallet';

  @override
  String get barNeedCheckAmount => 'Controleer het bedrag';

  @override
  String get barNeedWait => 'Een moment…';

  @override
  String get searchPredictionsOrManageAi =>
      'Zoek voorspellingen of beheer met AI';

  @override
  String get searchInvestmentsOrManageAi => 'Zoek beleggingen of beheer met AI';

  @override
  String get searchOrManageAi => 'Zoek of beheer met AI';

  @override
  String get connectOwnAiTitle => 'Koppel je eigen AI';

  @override
  String get connectOwnAiSubtitle =>
      'Laat Claude, ChatGPT of Grok je wallet beheren';

  @override
  String get financialHubAndSettings => 'Financiële hub en instellingen';

  @override
  String get portfolioStatsActive => 'Actief';

  @override
  String get portfolioStatsHistoric => 'Historie';

  @override
  String get portfolioStatAtStake => 'Ingezet bedrag';

  @override
  String get portfolioProfitLoss => 'Winst';

  @override
  String slipCtaAddTo(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'long vergroten · $amount',
        'other': 'short vergroten · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaReduce(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'long verkleinen · $amount',
        'other': 'short verkleinen · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaClose(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'long sluiten',
        'other': 'short sluiten',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaFlip(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Omdraaien naar long · $amount',
        'other': 'Omdraaien naar short · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionAdds(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Je hebt een long van $size $coin — dit vergroot hem',
        'other': 'Je hebt een short van $size $coin — dit vergroot hem',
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
            'Je hebt een long van $size $coin — dit verkleint hem tot $remaining $coin',
        'other':
            'Je hebt een short van $size $coin — dit verkleint hem tot $remaining $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionCloses(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Je hebt een long van $size $coin — dit sluit hem',
        'other': 'Je hebt een short van $size $coin — dit sluit hem',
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
            'Je hebt een long van $size $coin — dit sluit hem en opent een short van $remainder $coin',
        'other':
            'Je hebt een short van $size $coin — dit sluit hem en opent een long van $remainder $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptAddedTo(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'long vergroot',
        'other': 'short vergroot',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptReduced(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'long verkleind · $size $coin',
        'other': 'short verkleind · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptClosed(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'long gesloten',
        'other': 'short gesloten',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptFlipped(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Omgedraaid naar long · $size $coin',
        'other': 'Omgedraaid naar short · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String get investmentsTotal => 'Totaal beleggingen';

  @override
  String oneBalanceMovingTo(String amount, String venue) {
    return '$amount onderweg naar $venue';
  }

  @override
  String oneBalanceComingBack(String amount, String venue) {
    return '$amount komt terug van $venue';
  }

  @override
  String oneBalanceWaitingToWithdraw(String amount) {
    return '$amount niet beschikbaar tot het herbalanceren klaar is';
  }

  @override
  String oneBalanceIncoming(String amount) {
    return 'Inkomend $amount';
  }

  @override
  String slipAddToInvestments(String amount) {
    return '$amount toevoegen aan Dollars';
  }

  @override
  String slipCtaSideCoin(String side, String coin) {
    return '$side $coin';
  }

  @override
  String slipCtaSideMinimum(String side, String coin) {
    return '$side minimum op $coin';
  }

  @override
  String slipCtaSideAmount(String side, String amount) {
    return '$side $amount';
  }

  @override
  String betPlaceOnSide(String side) {
    return 'Voorspel minimum op $side';
  }

  @override
  String betAmountOnSide(String amount, String side) {
    return '$amount op $side';
  }

  @override
  String slipAddThenOrder(String amount, String order) {
    return '$amount toevoegen · $order';
  }

  @override
  String slipShortOfMinimum(String amount) {
    return '$amount te weinig voor het minimum';
  }

  @override
  String slipAddsToYourPosition(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Vergroot je Long',
        'other': 'Vergroot je Short',
      },
    );
    return '$_temp0';
  }

  @override
  String betSlipPaysIfYouWin(String side, String amount) {
    return '$side · betaalt $amount uit als je wint';
  }

  @override
  String get slipMoveFee => 'Verplaatsingskosten';

  @override
  String get slipMoveFromDollars => 'Verplaatsen vanuit Dollars';

  @override
  String get slipMoveFromBitcoin => 'Verplaatsen vanuit Bitcoin';

  @override
  String get slipMoveFromInvesting => 'Verplaatsen vanuit Beleggen';

  @override
  String get slipMoveFromPredictions => 'Verplaatsen vanuit Voorspellingen';

  @override
  String get addMoneyToInvestments => 'Geld toevoegen aan Dollars';

  @override
  String get depositFromSpendingWallet => 'Je bestedingswallet';

  @override
  String depositFromSpendingWalletWithBalance(String amount) {
    return 'Je bestedingswallet · $amount';
  }

  @override
  String get depositFromAnotherWalletSubtitle =>
      'Krijg een adres om dollars naartoe te sturen';

  @override
  String get portfolioStatOpenPnl => 'Open winst';

  @override
  String multiMoveSendTitle(String amount) {
    return '$amount versturen';
  }

  @override
  String multiMoveTitle(String amount, String destination) {
    return '$amount naar $destination verplaatsen';
  }

  @override
  String multiMoveDeliveredRemaining(String delivered, String remaining) {
    return '$delivered aangekomen · $remaining resterend';
  }

  @override
  String get activityPartlyDone => 'Gedeeltelijk voltooid';

  @override
  String multiMoveStillIn(String amount, String place) {
    return '$amount staat nog in $place';
  }

  @override
  String multiMovePurchaseWaiting(String amount, String balance) {
    return 'Je $amount staat in $balance. Tik om het naar Bitcoin te verplaatsen';
  }

  @override
  String multiMoveSendWaiting(String amount, String balance) {
    return 'Je $amount staat in $balance. Het versturen is niet gelukt';
  }

  @override
  String get usdReceiveDepositNow => 'Nu storten';

  @override
  String get usdReceiveFromYourWallet => 'Vanuit je wallet';

  @override
  String get usdReceiveFromAnotherWallet =>
      'Vanuit een andere wallet of exchange';

  @override
  String get receiveAnotherCrypto => 'Andere crypto';

  @override
  String anotherCryptoCoinsAndMore(String coins) {
    return '$coins en meer';
  }

  @override
  String anotherCryptoCoinsPair(String first, String second) {
    return '$first en $second';
  }

  @override
  String get usdWithdrawToYourWallet => 'Naar je wallet';

  @override
  String get usdWithdrawToAnotherWallet => 'Naar een andere wallet of exchange';

  @override
  String get usdWithdrawNow => 'Nu opnemen';

  @override
  String slipStepAddingToInvestments(String amount) {
    return '$amount toevoegen aan Dollars';
  }

  @override
  String get slipStepPreparingPrediction => 'Je voorspelling wordt klaargezet';

  @override
  String get slipStepPreparingOrder => 'Je order wordt klaargezet';

  @override
  String slipStepPlacingBet(String amount, String side) {
    return '$amount inzetten op $side';
  }

  @override
  String slipStepOpeningOrder(String amount, String side, String market) {
    return '$amount $side $market openen';
  }

  @override
  String get slipStepTakingLonger =>
      'Dit duurt langer dan verwacht. Even geduld, bijna klaar.';

  @override
  String slipFundingReadyToPlace(String amount) {
    return 'Je $amount staat in Dollars. Tik om te plaatsen.';
  }

  @override
  String get slipFundingBitcoinBack =>
      'Toevoegen aan Dollars is niet gelukt. Je bitcoin komt terug.';

  @override
  String get slipFundingPriceMoved => 'De prijs bewoog te snel.';

  @override
  String get slipFundingRoundClosed =>
      'Deze ronde sloot voordat je geld aankwam.';

  @override
  String slipFundingRoundPriceMoved(String price) {
    return 'De prijs veranderde naar $price terwijl je geld onderweg was.';
  }

  @override
  String slipFundingRoundEnded(String amount) {
    return 'Deze ronde eindigde terwijl je geld onderweg was. Je $amount staat in Voorspellingen.';
  }

  @override
  String slipFundingInPredictions(String amount) {
    return 'Je $amount staat in Voorspellingen. Tik om het opnieuw te proberen.';
  }

  @override
  String slipFundingInInvesting(String amount) {
    return 'Je $amount staat in Beleggen. Tik om het opnieuw te proberen.';
  }

  @override
  String hlMarginStepAdding(String amount, String coin) {
    return '$amount marge toevoegen aan $coin';
  }

  @override
  String hlMarginFundingReady(String amount) {
    return 'Je $amount staat in Dollars. Tik om marge toe te voegen.';
  }

  @override
  String get positionProtectIt => 'Beschermen';

  @override
  String hlRiskLiquidationLong(String market, String price, String amount) {
    return 'Als $market daalt naar $price, wordt deze positie gesloten en verlies je $amount.';
  }

  @override
  String hlRiskLiquidationShort(String market, String price, String amount) {
    return 'Als $market stijgt naar $price, wordt deze positie gesloten en verlies je $amount.';
  }

  @override
  String polyRiskOutcome(String outcome, String cost, String payout) {
    return 'Als $outcome verliest, verlies je $cost; als het wint, krijg je $payout.';
  }

  @override
  String moneyStepMovingFrom(String amount, String source) {
    return '$amount verplaatsen van $source';
  }

  @override
  String moneyStepMovedFrom(String amount, String source) {
    return '$amount verplaatst van $source';
  }

  @override
  String moneyStepMovingFromTo(
      String amount, String source, String destination) {
    return '$amount verplaatsen van $source → $destination';
  }

  @override
  String moneyStepMovedFromTo(
      String amount, String source, String destination) {
    return '$amount verplaatst van $source → $destination';
  }

  @override
  String moneyStepMoveFailed(String amount, String source) {
    return '$amount van $source is niet verplaatst';
  }

  @override
  String moneyStepFellBack(String source, String via) {
    return 'Route via $source bezet, we gaan via $via';
  }

  @override
  String moneyStepViaDollars(String source, String via) {
    return '$source gaat via $via';
  }

  @override
  String moneyStepRouteUnavailable(String source, String via) {
    return 'Route via $source niet beschikbaar, we gaan via $via';
  }

  @override
  String moneyStepTooSmallDirect(String source, String via) {
    return 'Te weinig om direct vanuit $source te gaan, we gaan via $via';
  }

  @override
  String multiMoveOrderWaiting(String amount, String balance) {
    return 'Je $amount staat in $balance. De order is niet gelukt';
  }

  @override
  String get moneyStepConverting => 'Omzetten naar pUSD';

  @override
  String get moneyStepConverted => 'Omgezet naar pUSD';

  @override
  String moneyStepGathering(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wachten tot alles binnen is',
      two: 'Wachten tot beide binnen zijn',
    );
    return '$_temp0';
  }

  @override
  String moneyStepGathered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alles binnen',
      two: 'Beide binnen',
    );
    return '$_temp0';
  }

  @override
  String moneyStepMovingTwo(
      String amount1, String source1, String amount2, String source2) {
    return '$amount1 van $source1 en $amount2 van $source2 worden verplaatst';
  }

  @override
  String moneyStepMovingMany(String amount, int count) {
    return '$amount van $count saldi wordt verplaatst';
  }

  @override
  String get moneyStepApproving => 'Uitgave goedkeuren';

  @override
  String get moneyStepApproved => 'Uitgave goedgekeurd';

  @override
  String get moneyStepConfirming => 'Saldo bevestigen';

  @override
  String get moneyStepConfirmed => 'Saldo bevestigd';

  @override
  String get moneyStepCrediting => 'Bijschrijven op handelssaldo';

  @override
  String get moneyStepCredited => 'Bijgeschreven op handelssaldo';

  @override
  String moneyStepBuying(String amount) {
    return '$amount verplaatsen naar Bitcoin';
  }

  @override
  String moneyStepBought(String amount) {
    return '$amount verplaatst naar Bitcoin';
  }

  @override
  String get moneyStepArriving => 'Komt binnen in Bitcoin';

  @override
  String get moneyStepArrived => 'Binnen in Bitcoin';

  @override
  String moneyStepSending(String amount) {
    return '$amount versturen';
  }

  @override
  String moneyStepSent(String amount) {
    return '$amount verstuurd';
  }

  @override
  String moneyStepCompact(String source, String destination, String amount) {
    return '$source → $destination · $amount';
  }

  @override
  String moneyJourneyAt(String place) {
    return 'Bij $place';
  }

  @override
  String moneyJourneyArrived(int count, int total) {
    return '$count van $total aangekomen';
  }

  @override
  String get moneyJourneyPlaced => 'Geplaatst!';

  @override
  String cctpRefundReturnedTo(String network, String address) {
    return 'Terugbetaald naar je $network-adres $address.';
  }

  @override
  String get cctpRefundMoveWithWallet =>
      'Gebruik een wallet zoals MetaMask met dezelfde herstelzin om het te verplaatsen.';

  @override
  String get cctpRefundContactSupport =>
      'Neem contact op met support om het te verplaatsen.';

  @override
  String get portfolioSectionPnlCharts => 'Winst';

  @override
  String get portfolioSectionBalances => 'Posities';

  @override
  String balanceChangePastWeek(String change) {
    return '$change afgelopen week';
  }

  @override
  String balanceChangePastMonth(String change) {
    return '$change afgelopen maand';
  }

  @override
  String balanceChangePast3Months(String change) {
    return '$change afgelopen 3 maanden';
  }

  @override
  String balanceChangePastYear(String change) {
    return '$change afgelopen jaar';
  }

  @override
  String balanceChangeAllTime(String change) {
    return '$change in totaal';
  }

  @override
  String balanceChangeSince(String change, String date) {
    return '$change sinds $date';
  }

  @override
  String balanceChangeBetween(String change, String start, String end) {
    return '$change, $start – $end';
  }

  @override
  String get balanceNoChangePastWeek => 'Geen verandering afgelopen week';

  @override
  String get balanceNoChangePastMonth => 'Geen verandering afgelopen maand';

  @override
  String get balanceNoChangePast3Months =>
      'Geen verandering afgelopen 3 maanden';

  @override
  String get balanceNoChangePastYear => 'Geen verandering afgelopen jaar';

  @override
  String balanceNoChangeSince(String date) {
    return 'Geen verandering sinds $date';
  }

  @override
  String balanceNoChangeBetween(String start, String end) {
    return 'Geen verandering, $start – $end';
  }

  @override
  String get balanceChartEmptyBitcoin =>
      'Je saldo door de tijd verschijnt hier zodra je bitcoin hebt';

  @override
  String get balanceChartEmptyDollars =>
      'Je saldo door de tijd verschijnt hier zodra je dollars hebt';

  @override
  String get chartPeriodPastDay => 'Afgelopen dag';

  @override
  String get chartPeriodPastWeek => 'Afgelopen week';

  @override
  String get chartPeriodPastMonth => 'Afgelopen maand';

  @override
  String get chartPeriodPast3Months => 'Afgelopen 3 maanden';

  @override
  String get chartPeriodPastYear => 'Afgelopen jaar';

  @override
  String get chartPeriodAllTime => 'Altijd';

  @override
  String get chartNoChange => 'Geen verandering';

  @override
  String get pnlChartNoHistory => 'Je winst verschijnt na je eerste positie.';

  @override
  String get balanceChartNoHistory =>
      'Je saldogeschiedenis begint bij je eerste transactie.';

  @override
  String get pnlChartEmpty =>
      'Je winst verschijnt hier zodra je handelt of voorspelt';

  @override
  String portfolioPositionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count posities',
      one: '1 positie',
    );
    return '$_temp0';
  }

  @override
  String get portfolioBuyingPower => 'Beschikbaar om te beleggen';

  @override
  String get portfolioNoOpenPositions => 'Geen open posities';

  @override
  String portfolioRowShares(String shares, String price) {
    return '$shares aandelen · gem. $price';
  }

  @override
  String portfolioRowEntry(String price) {
    return 'instap $price';
  }

  @override
  String get activityOnItsWay => 'Onderweg';

  @override
  String get investingTradfi => 'Traditioneel';

  @override
  String get purchaseShort => 'Kopen';

  @override
  String get categoryGroupDiscover => 'Ontdekken';

  @override
  String get categoryGroupMarkets => 'Markten';

  @override
  String get categoryGroupTopics => 'Onderwerpen';

  @override
  String get categoryGroupTrendingNow => 'Nu populair';

  @override
  String categoryStatMarkets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count markten',
      one: '1 markt',
    );
    return '$_temp0';
  }

  @override
  String get categoryStatMostActive => 'Meest actief';

  @override
  String get categoryStatToday => 'vandaag';

  @override
  String categoryStatVolToday(String amount) {
    return '$amount vol. vandaag';
  }

  @override
  String categoryAllOf(String group) {
    return 'Alles in $group';
  }

  @override
  String get searchHomeMovingNow => 'Nu in beweging';

  @override
  String get searchHomeTrendingPredictions => 'Populaire voorspellingen';

  @override
  String get barPickMarketGroup => 'Kies een marktgroep';

  @override
  String get barPickMarketGroupSub => 'of laat Sal er een vinden';

  @override
  String get barShareWithFriends => 'Stuur naar een vriend';

  @override
  String get barShareMarketSub => 'Stuur de markt of een voorspelling';

  @override
  String get barSharePositionSub => 'Stuur de markt of je positie';

  @override
  String get shareTheMarket => 'Stuur de markt';

  @override
  String get shareTheMarketSub => 'Ze krijgen een link om hem te bekijken';

  @override
  String get shareThisPosition => 'Stuur deze positie';

  @override
  String get shareThisPositionSub => 'De markt en hoe het je vergaat';

  @override
  String get sendThisPrediction => 'Deze voorspelling versturen';

  @override
  String get sendThisInvestment => 'Deze belegging versturen';

  @override
  String get sendThisPickSub => 'Ze krijgen je keuze, klaar om te plaatsen';

  @override
  String sharePickOn(String outcome, String title) {
    return '$outcome op $title';
  }

  @override
  String get portfolioInvestedLabel => 'Belegd';

  @override
  String get portfolioAvailableLabel => 'Beschikbaar';

  @override
  String get balanceNoHistoryTitle => 'Nog geen saldogeschiedenis';

  @override
  String get balanceNoHistorySub => 'Die begint bij je eerste transactie.';

  @override
  String balanceGoalLevel(int level) {
    return 'Niveau $level';
  }

  @override
  String get balanceLevelName0 => 'Kute Dutje';

  @override
  String get balanceLevelName1 => 'Kute Munt';

  @override
  String get balanceLevelName2 => 'Kute Stapel';

  @override
  String get balanceLevelName3 => 'Kute Podium';

  @override
  String get balanceLevelName4 => 'Kute Aktetas';

  @override
  String get balanceLevelName5 => 'Kute Kluis';

  @override
  String get balanceLevelName6 => 'Kute Toren';

  @override
  String get balanceLevelName7 => 'Kute Baren';

  @override
  String get balanceLevelName8 => 'Kute Berg';

  @override
  String get balanceLevelName9 => 'Kute Kroon';

  @override
  String get balanceLevelName10 => 'Kute Legende';

  @override
  String get balanceLevelName11 => 'Buiten de Kute-grafieken';

  @override
  String balanceGoalProgress(int percent, String goal) {
    return '$percent% naar $goal';
  }

  @override
  String get balanceGoalsHeading => 'Doelen';

  @override
  String get balanceGoalsTab => 'Doelen';

  @override
  String get balanceLadderTitle => 'Niveaus';

  @override
  String balanceLadderFrom(String amount) {
    return 'Vanaf $amount';
  }

  @override
  String balanceLadderUnder(String amount) {
    return 'Onder $amount';
  }

  @override
  String get balanceGoalNext => 'Volgend doel';

  @override
  String balanceGoalToGo(String amount) {
    return 'Nog $amount';
  }

  @override
  String balanceGoalChartLabel(String goal) {
    return 'Volgende: $goal';
  }

  @override
  String balanceGoalMove(String amount) {
    return 'Zet $amount naar Dollars';
  }

  @override
  String get balanceGoalMovePlain => 'Naar Dollars zetten';

  @override
  String balanceMilestonePassed(String amount) {
    return 'Je bent voorbij $amount';
  }

  @override
  String get balanceMilestonePassedLine =>
      'Bitcoin en dollars samen. Sal doet alsof het niks is.';

  @override
  String get pnlNoHistoryTitle => 'Nog geen winst';

  @override
  String get pnlByVenue => 'Per platform';

  @override
  String get portfolioPnlAllVenues => 'Alles';

  @override
  String portfolioOpenPnlNotCharted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count posities niet in de grafiek (geen historie)',
      one: '1 positie niet in de grafiek (geen historie)',
    );
    return '$_temp0';
  }

  @override
  String portfolioHeroUp(String amount) {
    return 'Omhoog $amount';
  }

  @override
  String portfolioHeroDown(String amount) {
    return 'Omlaag $amount';
  }

  @override
  String portfolioPnlYoureUp(String amount) {
    return 'Je staat $amount in de plus';
  }

  @override
  String portfolioPnlYoureDown(String amount) {
    return 'Je staat $amount in de min';
  }

  @override
  String get portfolioPnlFromClosed => 'Uit gesloten posities';

  @override
  String get portfolioPnlOnOpen => 'Op open posities';

  @override
  String get portfolioPnlByProduct => 'Per product';

  @override
  String get portfolioClosedPositions => 'Gesloten posities';

  @override
  String get portfolioBrowseInvesting => 'Bekijk Beleggen';

  @override
  String get dollarsStartInvesting => 'Begin met beleggen';

  @override
  String get activityFilterTrades => 'Trades';

  @override
  String get activityFilterPayouts => 'Uitbetalingen';

  @override
  String get activityFilterTransfers => 'Overboekingen';

  @override
  String activityRowClosedLong(String coin) {
    return 'Gesloten · $coin long';
  }

  @override
  String activityRowClosedShort(String coin) {
    return 'Gesloten · $coin short';
  }

  @override
  String get pnlStatRealisedAllTime => 'Gerealiseerd, altijd';

  @override
  String get pnlStatUnrealisedAllTime => 'Ongerealiseerd, altijd';

  @override
  String portfolioInvestedInVenue(String venue) {
    return 'Belegd in $venue';
  }

  @override
  String get pnlStatWinRate => 'Winstratio';

  @override
  String get portfolioAllTime => 'Altijd';

  @override
  String get barWhatIsThis => 'Wat is dit?';

  @override
  String get barReceiveExplainSub => 'Sal legt uit hoe ontvangen werkt';

  @override
  String get barReceiveQuestion =>
      'Leg dit ontvangstscherm uit: de QR-code, het Lightning-adres, Gecombineerd vs Alleen Bitcoin vs Alleen Lightning, en wat \'Accepteert ook\' betekent';

  @override
  String get barScannerLabel => 'Wat kan ik scannen?';

  @override
  String get barScannerQuestion =>
      'Wat kan ik scannen met de scanner van Kute: adressen, facturen, QR-codes, en wat gebeurt er na een scan?';

  @override
  String get barBackupLabel => 'Waarom een back-up?';

  @override
  String get barBackupQuestion =>
      'Waarom moet ik een back-up van mijn wallet maken, wat is de herstelzin en hoe bewaar ik die veilig?';

  @override
  String get barReceiptLabel => 'Wat is hier gebeurd?';

  @override
  String get barReceiptQuestion =>
      'Leg dit transactiebewijs uit: wat er is verplaatst, de kosten, de status en wat elke regel betekent';

  @override
  String get barAskSalSub => 'Vraag Sal over dit scherm';

  @override
  String get barMoveMoney => 'Geld verplaatsen';

  @override
  String get barMoveMoneySub => 'vraag Sal waar het heen moet';

  @override
  String get barAskWhatNext => 'Vraag Sal wat er nu gebeurt';

  @override
  String get barAskAboutKute => 'Vraag Sal over Kute';

  @override
  String get searchHomeRecent => 'Recent';

  @override
  String get searchHomeClear => 'Wissen';

  @override
  String get searchScopeTitle => 'Zoeken in';

  @override
  String get searchShowMore => 'Meer tonen';

  @override
  String get shareSendToAnyone => 'Naar iedereen sturen';

  @override
  String get shareSendToAnyoneSubtitle => 'Een link die ze claimen met Kute';

  @override
  String get shareWhoIsItFor => 'Voor wie is het?';

  @override
  String get shareFirstNameHint => 'Voornaam (optioneel)';

  @override
  String get shareCreateLink => 'Link maken';

  @override
  String get shareCreatingLink => 'Link wordt gemaakt';

  @override
  String get shareCreateFailed =>
      'Kan de link niet maken. Probeer het opnieuw.';

  @override
  String shareAmountInBitcoin(String amount) {
    return '$amount in Bitcoin';
  }

  @override
  String shareMessageNamed(String name, String amount, String url) {
    return '$name, ik heb je $amount gestuurd met Kute. Claim het hier: $url';
  }

  @override
  String shareMessageUnnamed(String amount, String url) {
    return 'Ik heb je $amount gestuurd met Kute. Claim het hier: $url';
  }

  @override
  String shareMessagePredictionNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, ik heb je een voorspelling gestuurd op Kute: $outcome op $title, $amount. Claim hem: $url';
  }

  @override
  String shareMessagePredictionUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Ik heb je een voorspelling gestuurd op Kute: $outcome op $title, $amount. Claim hem: $url';
  }

  @override
  String shareMessageInvestmentNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, ik heb je een belegging gestuurd op Kute: $outcome op $title, $amount. Claim hem: $url';
  }

  @override
  String shareMessageInvestmentUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Ik heb je een belegging gestuurd op Kute: $outcome op $title, $amount. Claim hem: $url';
  }

  @override
  String shareLinkSentWaiting(String name) {
    return 'Link verstuurd · wacht tot $name claimt';
  }

  @override
  String get shareLinkSentWaitingUnnamed => 'Link verstuurd · wacht op claim';

  @override
  String get shareLinkClaimedReady => 'Geclaimd · klaar om te versturen';

  @override
  String get shareLinkPaid => 'Verstuurd';

  @override
  String get shareLinkCancelled => 'Geannuleerd';

  @override
  String get shareLinkExpired => 'Verlopen';

  @override
  String get shareLinkCancel => 'Link annuleren';

  @override
  String get shareLinkCancelFailed =>
      'Kan de link niet annuleren. Probeer het opnieuw.';

  @override
  String get shareLinkShareAgain => 'Opnieuw delen';

  @override
  String get sharePendingLinksTitle => 'Links die je hebt gestuurd';

  @override
  String shareClaimedPromptTitle(String name, String amount) {
    return '$name heeft je $amount geclaimd';
  }

  @override
  String shareClaimedPromptTitleUnnamed(String amount) {
    return 'Je $amount is geclaimd';
  }

  @override
  String get shareClaimedPromptBody =>
      'Verstuur het nu om af te ronden. Het verlaat je wallet pas als je bevestigt.';

  @override
  String get shareSendNow => 'Nu versturen';

  @override
  String get shareLater => 'Later';

  @override
  String get storageWarningBackupTitle => 'Schrijf je 12 woorden op';

  @override
  String get storageWarningBackupBody =>
      'Deze wallet staat in deze browser. De browser kan de gegevens van een site wissen als je die 7 dagen niet opent. Je 12 woorden zijn de enige manier om hem terug te krijgen.';

  @override
  String get storageWarningHomeScreenTitle => 'Zet Kute op je beginscherm';

  @override
  String get storageWarningHomeScreenBody =>
      'Op je beginscherm houdt Kute zijn gegevens, ook als je het een tijdje niet opent. Open het deelmenu en kies Zet op beginscherm. Daar begint Kute leeg: tik op Inloggen en vul je 12 woorden in.';

  @override
  String get storageWarningDockTitle => 'Zet Kute in je Dock';

  @override
  String get storageWarningDockBody =>
      'Kies in Safari Archief en daarna Voeg toe aan Dock. Kute opent dan vanuit je Dock als eigen app, los van Safari. Het begint leeg: kies Inloggen en vul je 12 woorden in.';

  @override
  String get shareSendFailed =>
      'Versturen mislukt. Kute vraagt het opnieuw zodra de app weer opent.';

  @override
  String claimTitle(String sender, String amount) {
    return '$sender heeft je $amount gestuurd';
  }

  @override
  String get claimSomeone => 'Iemand';

  @override
  String claimMarketLine(String market) {
    return 'voor een voorspelling op $market';
  }

  @override
  String get claimButton => 'Claimen';

  @override
  String get claimClaiming => 'Bezig met claimen';

  @override
  String get claimOnItsWay => 'Onderweg';

  @override
  String claimArrivesWhenOpens(String sender) {
    return 'Het komt aan zodra $sender Kute opent.';
  }

  @override
  String claimSentPrediction(String sender) {
    return '$sender heeft je een voorspelling gestuurd';
  }

  @override
  String claimSentInvestment(String sender) {
    return '$sender heeft je een belegging gestuurd';
  }

  @override
  String claimPickAmount(String outcome, String amount) {
    return '$outcome · $amount';
  }

  @override
  String claimWaitingForSender(String sender) {
    return 'Wachten tot $sender het verstuurt';
  }

  @override
  String claimArrivedInDollars(String amount) {
    return '$amount staat in je Dollars';
  }

  @override
  String get claimPlacePrediction => 'Voorspelling plaatsen';

  @override
  String get claimPlaceInvestment => 'Belegging plaatsen';

  @override
  String get claimOpenMarket => 'Markt openen';

  @override
  String get claimAlreadyClaimed => 'Deze link is al geclaimd.';

  @override
  String get claimExpired => 'Deze link is verlopen.';

  @override
  String get claimUnavailable => 'Deze link is niet beschikbaar.';

  @override
  String get claimFailed => 'Claimen mislukt. Probeer het opnieuw.';

  @override
  String get claimNeedsWallet =>
      'Je wallet wordt nog klaargezet. Probeer het zo opnieuw.';

  @override
  String get shareMarketShareLink => 'Stuur de link';

  @override
  String shareMarketLookAt(String title, String link) {
    return 'Kijk hier eens naar op Kute: $title $link';
  }

  @override
  String shareMarketChance(String chance) {
    return '$chance% kans';
  }

  @override
  String get sendRecipientSearchHint => 'Naam, telefoon of elk crypto-adres';

  @override
  String get sendRecipientSearchHintNoPhone => 'Naam of elk crypto-adres';

  @override
  String get sendMoveToYourDollars => 'Verplaats naar je Dollars';

  @override
  String get sendMoveToYourBitcoin => 'Verplaats naar je Bitcoin';

  @override
  String sendWhatTitle(String name) {
    return 'Versturen naar $name';
  }

  @override
  String get sendWhatSubtitle => 'Wat verstuur je?';

  @override
  String get sendWhatGift => 'Een voorspelling of belegging';

  @override
  String get sendDollarsTitle => 'Dollars versturen';

  @override
  String sendCoinTitle(String coin) {
    return '$coin versturen';
  }

  @override
  String get sendContacts => 'Contacten';

  @override
  String get sendToAFriend => 'Stuur naar een vriend';

  @override
  String get sendToAFriendSub => 'Ze claimen het met Kute, geen wallet nodig';

  @override
  String get sendDollarsToAFriend => 'Stuur dollars naar een vriend';

  @override
  String get sendSomeoneElse => 'Iemand anders';

  @override
  String get sendAllowContactsInSettings => 'Sta contacten toe in Instellingen';

  @override
  String get sendAllowContactsInSettingsSub =>
      'Kute kan alleen contacten tonen die je toestaat';

  @override
  String get sendNoContactsMatch => 'Geen contacten gevonden';

  @override
  String get sendContactsSearchHint => 'Contacten zoeken';

  @override
  String get sendContactsSeeYours => 'Bekijk je contacten';

  @override
  String get sendContactsSeeYoursSub => 'Stuur naar vrienden uit je adresboek';

  @override
  String sendLinkToPhone(String phone) {
    return 'Stuur een link naar $phone';
  }

  @override
  String get sendBadgeKute => 'Op Kute';

  @override
  String get sendBadgeLightning => 'Lightning-adres';

  @override
  String get usdReceiveFromYourBitcoin => 'Vanuit je Bitcoin';

  @override
  String get receiveFromYourDollars => 'Vanuit je Dollars';

  @override
  String usdDollarsBalanceLine(String amount) {
    return '$amount in Dollars';
  }

  @override
  String get receiveBitcoinAndLightning => 'Bitcoin en Lightning';

  @override
  String get sendRailBitcoinOnchain => 'Bitcoin · on-chain';

  @override
  String get sendRailLightning => 'Lightning';

  @override
  String get sendRailSpark => 'Spark';

  @override
  String usdSendNotNetworkAddress(String network) {
    return 'Geen $network-adres';
  }

  @override
  String usdSendResolvedRail(String network, String asset) {
    return '$network · $asset';
  }

  @override
  String get sendPickMarket => 'Stuur een voorspelling of belegging';

  @override
  String get sendPickMarketSub => 'Zoek een markt en kies dan de kant';

  @override
  String get sendPickMarketSearchHint => 'Zoek in voorspellingen en beleggen';

  @override
  String get sendPickMarketNoResults => 'Niets gevonden';

  @override
  String get sendPickSideSub => 'Kies de kant die ze krijgen';

  @override
  String get shareSendAgainWhatsApp => 'Opnieuw sturen via WhatsApp';

  @override
  String get shareSendAgainSms => 'Opnieuw sturen via sms';

  @override
  String get sendToLabel => 'Versturen naar';

  @override
  String get predictionsChance => 'kans';

  @override
  String get actionSoon => 'Binnenkort';

  @override
  String get sendDollarsCaption => '\$ · stocks · ₿';

  @override
  String get buyDollarsAction => 'Dollars kopen';

  @override
  String get passkeyPrfUnsupportedTitle =>
      'Deze wachtwoordbeheerder kan je Kute-wallet niet bewaren';

  @override
  String get passkeyPrfUnsupportedBody =>
      'Hij ondersteunt de sleutel die Kute nodig heeft niet, dus er is niets aangemaakt.';

  @override
  String get passkeyPrfUseApplePasswords => 'Gebruik de Wachtwoorden-app';

  @override
  String get passkeyPrfUseGooglePasswordManager =>
      'Gebruik Google Wachtwoordmanager';

  @override
  String get passkeyPrfPickApplePasswords =>
      'Kies Wachtwoorden als erom gevraagd wordt';

  @override
  String get passkeyPrfPickGooglePasswordManager =>
      'Kies Google Wachtwoordmanager als erom gevraagd wordt';

  @override
  String get passkeyPrfUsePhraseInstead => 'Gebruik liever een herstelzin';

  @override
  String get passkeyPrfTryAgain => 'Opnieuw proberen';

  @override
  String get passkeyPrfSignInTitle =>
      'Deze wachtwoordbeheerder gaf je Kute-sleutel niet terug';

  @override
  String get passkeyPrfSignInBody =>
      'Er is niets gewijzigd. Probeer het opnieuw en kies de wachtwoordbeheerder waarin je Kute-passkey staat.';

  @override
  String get passkeyPrfRestoreBody =>
      'Hij ondersteunt de sleutel die Kute nodig heeft om je wallet te openen niet. Herstel in plaats daarvan met je herstelzin.';

  @override
  String get passkeyPrfRestoreWithPhrase => 'Herstellen met je herstelzin';

  @override
  String get passkeyChoiceWorksWithApple => 'Werkt met de Wachtwoorden-app';

  @override
  String get passkeyChoiceWorksWithGoogle =>
      'Werkt met Google Wachtwoordmanager';

  @override
  String get sendRecipientSendingTo => 'Versturen naar';

  @override
  String get sendRecipientChange => 'Wijzigen';

  @override
  String get sendOtherContacts => 'Andere contacten';

  @override
  String get chartSheetTitle => 'Grafiek';

  @override
  String get chartIndEmaNote => 'Kortetermijntrend die snel draait';

  @override
  String get chartIndBb => 'Bollinger Bands';

  @override
  String get chartIndBbNote => 'Hoe ver de prijs gewoonlijk schommelt';

  @override
  String get chartIndRsiNote => 'Of kopen of verkopen overdreven is';

  @override
  String get chartIndMacdNote => 'Momentum dat omhoog of omlaag draait';

  @override
  String get chartIndVwapNote =>
      'Gemiddeld betaalde prijs, gewogen naar volume';

  @override
  String get chartIndVolumeNote => 'Hoeveel er per periode werd verhandeld';

  @override
  String get chartReset => 'Herstellen';

  @override
  String chartPaneLimit(String name) {
    return '$name staat uit: er passen er twee onder de grafiek';
  }

  @override
  String get chartToolCursor => 'Cursor';

  @override
  String get chartToolHorizontalLine => 'Horizontale lijn';

  @override
  String get chartToolPriceLine => 'Prijslijn';

  @override
  String get chartPriceLines => 'Prijslijnen';

  @override
  String get chartPriceLineNew => 'Nieuwe lijn';

  @override
  String get chartPriceLineNewNote => 'Alleen gecontroleerd als Kute open is';

  @override
  String get chartPriceLineAbove => 'Boven de prijs';

  @override
  String get chartPriceLineBelow => 'Onder de prijs';

  @override
  String chartPriceLineReachedOn(String when) {
    return 'Bereikt op $when';
  }

  @override
  String chartPriceLineReachedToast(String coin, String price) {
    return '$coin heeft $price bereikt';
  }

  @override
  String chartPriceLineLimit(int count) {
    return 'Je hebt $count prijslijnen. Verwijder er een om een andere toe te voegen.';
  }

  @override
  String get chartPriceLineAtPrice =>
      'Dat is de huidige prijs. Kies een niveau erboven of eronder.';

  @override
  String get chartPriceLineTooFar =>
      'Dat is te ver van de prijs. Kies een dichterbij gelegen niveau.';

  @override
  String get chartPriceLineRemoveTitle => 'Deze prijslijn verwijderen?';

  @override
  String chartPriceLineRemoveBody(String coin, String price) {
    return '$coin op $price';
  }

  @override
  String get chartPriceLineRemoveCta => 'Verwijderen';

  @override
  String get chartMoreTools => 'Meer';

  @override
  String get chartColor => 'Kleur';

  @override
  String get chartBlueColor => 'Blauw';

  @override
  String get chartLineSolid => 'Doorgetrokken lijn';

  @override
  String get chartLineDashed => 'Stippellijn';

  @override
  String get chartExtendLine => 'Naar rechts verlengen';

  @override
  String get chartLock => 'Vergrendelen';

  @override
  String get chartUnlock => 'Ontgrendelen';

  @override
  String get chartDuplicate => 'Dupliceren';

  @override
  String chartHintTapFirstPoint(String tool) {
    return 'Tik op het eerste punt: $tool';
  }

  @override
  String get chartHintTapSecondPoint => 'Tik nu op het tweede punt.';

  @override
  String chartHintToolKept(String tool) {
    return '$tool blijft aan. Tik erop om te stoppen.';
  }

  @override
  String get chartHintLocked => 'Vergrendeld. Ontgrendel om te verplaatsen.';

  @override
  String get chartHintPickToolKeep =>
      'Kies een tool. Dubbeltik om hem aan te laten.';

  @override
  String hlAboutTradedOn(String venue, String kind) {
    return 'Verhandeld op $venue · $kind';
  }

  @override
  String hlAboutMarketLabel(String name, String ticker) {
    return '$name ($ticker)';
  }

  @override
  String hlAboutFallbackBuilder(String market, String kind, String venue) {
    return '$market · $kind, verhandeld op $venue via Hyperliquid.';
  }

  @override
  String hlAboutFallbackMain(String market, String kind) {
    return '$market · $kind, verhandeld op Hyperliquid.';
  }

  @override
  String get hlAboutKindCryptoPerp => 'een perpetual op een cryptotoken';

  @override
  String get hlAboutKindStockPerp => 'een aan aandelen gekoppelde perpetual';

  @override
  String get hlAboutKindCommodityPerp =>
      'een aan grondstoffen gekoppelde perpetual';

  @override
  String get hlAboutKindIndexPerp => 'een aan een index gekoppelde perpetual';

  @override
  String get hlAboutKindFxPerp => 'een perpetual op een valutapaar';

  @override
  String get hlAboutKindPreIpoPerp =>
      'een perpetual op een privébedrijf vóór de beursgang';

  @override
  String get hlAboutKindRatesPerp => 'een perpetual op een rente';

  @override
  String get hlAboutKindPerp => 'een perpetual';

  @override
  String get hlAboutKindSpot => 'een spottoken';

  @override
  String get hlAboutKindStockSpot => 'een spottoken dat een aandeel volgt';

  @override
  String get hlAboutKindCommoditySpot =>
      'een spottoken dat een grondstof volgt';

  @override
  String get hlAboutKindIndexSpot => 'een spottoken dat een index volgt';

  @override
  String get receiptAskWhatHappened => 'Wat is hier gebeurd?';

  @override
  String receiptCardOnSide(String side) {
    return 'Ik ga voor $side';
  }

  @override
  String get receiptCardEntryChance => 'Kans toen ik instapte';

  @override
  String get receiptCardCashedOut => 'Uitgestapt';

  @override
  String receiptCardSoldFor(String amount) {
    return 'Verkocht voor $amount';
  }

  @override
  String get receiptCardNotThisTime => 'Niet deze keer';

  @override
  String get receiptCardPaidOut => 'Uitbetaald';

  @override
  String get receiptCardMoved => 'Verplaatst';

  @override
  String get receiptEdgeNoBank =>
      'Bij deze betaling raakte geen enkele bank gewond.';

  @override
  String get receiptEdgeSentNext => 'Verstuurd. Volgende.';

  @override
  String get receiptEdgeLanded => 'Binnen. Geen formulier ingevuld.';

  @override
  String get receiptEdgeIncoming => 'Onderweg. Geduld is een feature.';

  @override
  String get receiptEdgeMoved => 'Zelfde geld. Betere plek.';

  @override
  String get receiptEdgeStacked => 'Weer wat bijgestapeld.';

  @override
  String get receiptEdgeTookSome => 'Wat van tafel gehaald.';

  @override
  String get receiptEdgeLockedIn => 'Vastgelegd. Nu wachten we.';

  @override
  String get receiptEdgeOnRecord => 'Mijn voorspelling. Officieel.';

  @override
  String get receiptEdgeTookWin => 'Winst gepakt en weg.';

  @override
  String get receiptEdgeCutIt => 'Afgekapt. Door.';

  @override
  String get receiptEdgeInAndOut => 'In en uit.';

  @override
  String get receiptEdgeWrongToday => 'Vandaag mis. Morgen weer.';

  @override
  String get receiptEdgeLesson => 'Leergeld volledig betaald.';

  @override
  String get receiptEdgeCollected => 'Voorspeld. Geïnd.';

  @override
  String get receiptEdgeOpened => 'Erin. Nu is de markt aan zet.';

  @override
  String get receiptResult => 'Resultaat';

  @override
  String get categoryFilterPrompt => 'Filter';

  @override
  String activityPaidFrom(String source) {
    return 'Betaald uit $source';
  }

  @override
  String activityPaidFromBoth(String first, String second) {
    return 'Betaald uit $first en $second';
  }

  @override
  String predictNextWindow(String time) {
    return 'Volgende · $time';
  }

  @override
  String predictRoundWindow(String asset, String start, String end) {
    return '$asset omhoog of omlaag · $start–$end';
  }

  @override
  String predictUpOrDownCompact(String asset, int minutes) {
    return '$asset omhoog of omlaag · ${minutes}m';
  }

  @override
  String get sendFrequent => 'Vaak';

  @override
  String get sendAllContacts => 'Alle contacten';

  @override
  String get shareCardReadyTitle => 'Je kaart is klaar';

  @override
  String shareCardToday(String change) {
    return '$change vandaag';
  }

  @override
  String shareCardForNamed(String name) {
    return 'Voor $name';
  }

  @override
  String get shareCardForYou => 'Voor jou';

  @override
  String shareCardPickForNamed(String name) {
    return '$name, een tip voor jou';
  }

  @override
  String get shareCardPickForYou => 'Een tip voor jou';

  @override
  String get shareCardInvestmentForYou => 'Een investering voor jou';

  @override
  String shareCardInvestmentForNamed(String name) {
    return '$name, een investering voor jou';
  }

  @override
  String shareCardPositionInvest(String side, String asset) {
    return '$side $asset';
  }

  @override
  String shareCardOutcomeToWin(String outcome) {
    return '$outcome wint';
  }

  @override
  String shareCardInBitcoin(String amount) {
    return 'in bitcoin · $amount';
  }

  @override
  String get shareCardClaimOnKute => 'Claim het op Kute';

  @override
  String get shareEdgeStockEarly => 'Sommigen kopen vóór de krantenkoppen.';

  @override
  String shareEdgeStockWelcome(String change) {
    return '$change omhoog. Graag gedaan.';
  }

  @override
  String shareEdgeStockToldYou(String name) {
    return '$name. Zei ik toch.';
  }

  @override
  String get shareEdgeStockDiscount => 'Korting, geen ramp.';

  @override
  String get shareEdgeStockPanic => 'Ik koop terwijl jij in paniek raakt.';

  @override
  String shareEdgePredictionEarly(String chance) {
    return '$chance zegt dat ik vroeg ben, niet fout.';
  }

  @override
  String shareEdgePredictionCrowd(String chance) {
    return '$chance van de massa zit fout.';
  }

  @override
  String get shareEdgePredictionDare => 'Kies de andere kant. Durf het.';

  @override
  String get shareEdgePredictionPolitics =>
      'Peilingen zijn meningen. Dit is geld.';

  @override
  String shareEdgePredictionSports(String outcome) {
    return '$outcome of niks.';
  }

  @override
  String get shareEdgeMoneyWisely => 'Geef het verstandig uit. Of niet.';

  @override
  String get shareEdgeMoneyFlex => 'Zie dit maar als een flex.';

  @override
  String get shareEdgeMoneyBitcoin => 'Gratis bitcoin. Zie je niet vaak.';

  @override
  String get shareEdgeBragPattern => 'Geen geluk. Patroonherkenning.';

  @override
  String shareEdgeBragScrolling(String amount) {
    return '$amount terwijl jij aan het scrollen was.';
  }

  @override
  String get shareEdgeBragStillTrading =>
      'Flink in de min, nog steeds aan het traden.';

  @override
  String shareEdgeBragCharacter(String amount) {
    return 'Karaktervorming, $amount per keer.';
  }

  @override
  String get shareEdgePatience => 'Geduld is ook een positie.';

  @override
  String shareCardChanceOf(String outcome) {
    return 'Kans op $outcome';
  }

  @override
  String shareCardAmountOn(String amount, String outcome) {
    return '$amount op $outcome';
  }

  @override
  String get bragMyPosition => 'Mijn positie';

  @override
  String get shareCardOutcomeYes => 'Ja';

  @override
  String get shareCardOutcomeNo => 'Nee';

  @override
  String shareCardHeadlineUp(String name, String price, String change) {
    return '$name staat op $price, vandaag $change hoger';
  }

  @override
  String shareCardHeadlineDown(String name, String price, String change) {
    return '$name staat op $price, vandaag $change lager';
  }

  @override
  String shareCardHeadlineIs(String name, String price) {
    return '$name staat op $price';
  }

  @override
  String shareCardHeadlinePreIpo(String name, String price) {
    return '$name: impliciete prijs $price';
  }

  @override
  String shareCardHeadlineBarrel(String name, String price) {
    return '$name op $price per vat';
  }

  @override
  String shareCardHeadlineOunce(String name, String price) {
    return '$name op $price per ounce';
  }

  @override
  String shareCardHeadlineAt(String name, String price) {
    return '$name op $price';
  }

  @override
  String shareCardHeadlinePoliticsNamed(String outcome, String chance) {
    return 'Markten geven $outcome $chance kans';
  }

  @override
  String shareCardHeadlinePoliticsBinary(String chance) {
    return 'Markten geven het $chance kans';
  }

  @override
  String shareCardHeadlineSportsVs(
      String outcome, String chance, String opponent) {
    return '$outcome is favoriet: $chance tegen $opponent';
  }

  @override
  String shareCardHeadlineSportsFav(String outcome, String chance) {
    return '$outcome is favoriet: $chance';
  }

  @override
  String shareCardHeadlineSportsToWin(String outcome, String chance) {
    return '$outcome: $chance kans op winst';
  }

  @override
  String shareCardHeadlineCryptoBinary(String chance) {
    return '$chance kans dat het gebeurt';
  }

  @override
  String shareCardHeadlineCryptoNamed(String chance, String outcome) {
    return '$chance kans op $outcome';
  }

  @override
  String shareCardHeadlineEconomyBinary(String chance) {
    return '$chance kans dat het gebeurt';
  }

  @override
  String shareCardHeadlineEconomyNamed(String chance, String outcome) {
    return '$chance kans op $outcome';
  }

  @override
  String shareCardHeadlineSayYes(String chance) {
    return '$chance zegt ja';
  }

  @override
  String shareCardHeadlineSayNo(String chance) {
    return '$chance zegt nee';
  }

  @override
  String shareCardHeadlineFallback(String outcome, String chance) {
    return '$outcome: $chance kans';
  }

  @override
  String claimCardFromFriendNamed(String name) {
    return '$name, een vriend stuurt je';
  }

  @override
  String get claimCardFromFriend => 'Een vriend stuurt je';

  @override
  String claimCardPickNamed(String name) {
    return '$name, een vriend stuurt je een tip';
  }

  @override
  String get claimCardPick => 'Een vriend stuurt je een tip';

  @override
  String get claimCardTapClaim => 'Het is van jou. Tik op Claimen.';

  @override
  String get bragWonCaps => 'Zei ik toch';

  @override
  String bragWonFrom(String entry) {
    return 'Gewonnen vanaf $entry';
  }

  @override
  String bragWonPaidPayout(String paid, String payout) {
    return 'Betaald $paid · Uitbetaald $payout';
  }

  @override
  String get bragWonAction => 'Pronk met deze winst';

  @override
  String get bragEdgeWonReceipts => 'Beslist. Bewijs bijgevoegd.';

  @override
  String bragEdgeWonAgedWell(String entry) {
    return 'Ingestapt op $entry. Goed verouderd.';
  }

  @override
  String bragEdgeWonRight(String amount) {
    return '$amount voor gelijk hebben.';
  }

  @override
  String get challengeToggle => 'Daag ze uit';

  @override
  String get challengeToggleSub => 'Daag ze uit de andere kant te kiezen';

  @override
  String get challengeCaps => 'Ik daag je uit';

  @override
  String challengeCapsNamed(String name) {
    return '$name, ik daag je uit';
  }

  @override
  String get challengeCapsRecipient => 'Een vriend daagt je uit';

  @override
  String challengeCapsRecipientNamed(String name) {
    return '$name, een uitdaging';
  }

  @override
  String get challengeMySide => 'Mijn kant';

  @override
  String get challengeFriendSide => 'Je vriend';

  @override
  String get challengeYourSide => 'Jouw kant?';

  @override
  String challengeStake(String amount) {
    return '$amount om mee te spelen, van mij';
  }

  @override
  String challengeEdgeWrong(String side) {
    return 'Ik zit op $side. Fout? Kies de andere kant.';
  }

  @override
  String challengeEdgeFight(String side) {
    return 'Ik zeg $side. Durf je?';
  }

  @override
  String challengeEdgeProve(String side) {
    return '$side. Bewijs maar dat ik het mis heb.';
  }

  @override
  String challengeEdgeMove(String side) {
    return 'Ik koos $side. Jouw zet.';
  }

  @override
  String get shareEdgeMoneyNoStrings => 'Geen addertje. Ik heb gecheckt.';

  @override
  String get shareEdgeMoneyMakeItText => 'Geld, maar dan als appje.';

  @override
  String get shareEdgeMoneyLowBar => 'Sneller dan de bank. Geen kunst.';

  @override
  String get shareEdgeMoneyNoForms => 'Geen formulieren. Geen smalltalk.';

  @override
  String get shareEdgeMoneyActNatural => 'Verrassing. Doe maar gewoon.';

  @override
  String get shareEdgeMoneyInAdvance => 'Graag gedaan, alvast.';

  @override
  String shareEdgeMoneyNoQuestions(String amount) {
    return '$amount, zonder vragen.';
  }

  @override
  String get shareEdgeMoneyNotALoan => 'Cadeau, geen lening. Denk ik.';

  @override
  String get shareEdgeMoneyAllAtOnce => 'Niet alles in één keer uitgeven.';

  @override
  String get shareEdgeMoneyGetUsed => 'Wen er maar niet aan.';

  @override
  String get shareEdgeMoneyLittleEgo => 'Met liefde gestuurd. En wat ego.';

  @override
  String get shareEdgeMoneyNoBank => 'Er is geen bank geraadpleegd.';

  @override
  String get shareEdgeMoneyHandlePatience => 'Bitcoin. Met geduld behandelen.';

  @override
  String get shareEdgeMoneyStackResponsibly => 'Verantwoord stapelen.';

  @override
  String get shareEdgeMoneyNoLecture => 'Bitcoin. Preek niet inbegrepen.';

  @override
  String get shareEdgeMoneyTinySats =>
      'Kleine sats. Grote verantwoordelijkheid.';

  @override
  String get shareEdgeMoneySameDollars => 'Digitale dollars. Dezelfde dollars.';

  @override
  String get shareEdgeMoneyNoEnvelope => 'Cash, maar dan zonder envelop.';

  @override
  String get shareEdgeMoneyNoExchange => 'Dollars. Geen Schiphol-wisselkoers.';

  @override
  String get shareEdgePickScreenshot => 'Zeg ik nu al. Maak een screenshot.';

  @override
  String get shareEdgePickSaidFirst => 'Categorie: zei ik als eerste.';

  @override
  String shareEdgePickFinalAnswer(String side) {
    return '$side. Definitief antwoord.';
  }

  @override
  String get shareEdgePickStrongOpinion =>
      'Geen advies. Wel een sterke mening.';

  @override
  String get shareEdgePickDidReading => 'Ik heb me ingelezen. Grotendeels.';

  @override
  String get shareEdgePickToldYouSo => 'Bewaard voor het zei-ik-toch-moment.';

  @override
  String get shareEdgePickConviction => 'Overtuiging staat me goed.';

  @override
  String get shareEdgePickNotFree => 'Meningen zijn gratis. Deze niet.';

  @override
  String shareEdgePickAmountSays(String amount, String side) {
    return '$amount zegt $side.';
  }

  @override
  String get shareEdgePickLowDrama => 'Weinig drama. Veel overtuiging.';

  @override
  String get shareEdgePickInsufferable =>
      'Klopt dit, dan word ik onuitstaanbaar.';

  @override
  String get shareEdgePickRevolutionary => 'Voor de favoriet. Revolutionair.';

  @override
  String shareEdgePickSmartCrowd(String chance) {
    return '$chance is het eens. Slimme club.';
  }

  @override
  String get shareEdgePickSafePick => 'Veilige keuze. Nog steeds een keuze.';

  @override
  String get shareEdgePickWithOdds => 'Met de kansen mee. Schokkend.';

  @override
  String get shareEdgePickOnPurpose => 'Underdog. Met opzet.';

  @override
  String shareEdgePickOnlySee(String chance) {
    return 'Maar $chance ziet het. Mij best.';
  }

  @override
  String get shareEdgePickLongShot => 'Afstandsschot. Korte uitleg.';

  @override
  String get shareEdgePickContrarian => 'Tegendraads, niet verward.';

  @override
  String get shareEdgeTopicDebates => 'Debatten zijn ruis. Kansen niet.';

  @override
  String get shareEdgeTopicCoach => 'Vandaag is iedereen bondscoach.';

  @override
  String get shareEdgeTopicVolatility => 'Volatiliteit inbegrepen. Gratis.';

  @override
  String get shareEdgeTopicMinutes => 'De notulen gelezen. Allemaal.';

  @override
  String get shareEdgeMarketPickOrWatch => 'Kies een kant. Of kijk gewoon toe.';

  @override
  String get shareEdgeMarketHasOdds => 'Meningen genoeg. Deze heeft cijfers.';

  @override
  String get shareEdgeMarketUntilResolves =>
      'Iedereen is expert tot de uitslag.';

  @override
  String get shareEdgeMarketGroupChat =>
      'Groepsapp, maak kennis met de kansen.';

  @override
  String get shareEdgeMarketHotTakes => 'Hot takes welkom. Kansen bijgevoegd.';

  @override
  String get shareEdgeMarketJustMarket => 'Geen advies. Gewoon de markt.';

  @override
  String get shareEdgeMarketOddsMove => 'De kansen bewegen. De vraag niet.';

  @override
  String get shareEdgeMarketYourCall => 'Jouw keuze. Geen druk.';

  @override
  String get shareEdgeMarketDiscuss => 'Discussiëren. Rustig graag.';

  @override
  String get shareEdgeMarketWhereLand => 'Waar sta jij?';

  @override
  String shareEdgeMarketSayDiscuss(String chance, String side) {
    return '$chance zegt $side. Discussiëren.';
  }

  @override
  String get shareEdgeMarketHarder => 'Ja of nee. Lastiger dan het klinkt.';

  @override
  String get shareEdgeMarketTwoAnswers => 'Eén vraag. Twee antwoorden.';

  @override
  String shareEdgeMarketNotGuarantee(String chance) {
    return '$chance is geen garantie.';
  }

  @override
  String get shareEdgeMarketFeelings => 'Simpele vraag. Gemengde gevoelens.';

  @override
  String get shareEdgeMarketLikely => 'Waarschijnlijk is niet zeker.';

  @override
  String shareEdgeMarketLeads(String leader) {
    return '$leader staat voor. Nog niks beslist.';
  }

  @override
  String shareEdgeMarketCoronation(String chance) {
    return '$chance is nog geen kroning.';
  }

  @override
  String shareEdgeMarketHistoryWait(String leader) {
    return 'Grafiek: $leader. Historie: afwachten.';
  }

  @override
  String get shareEdgeMarketAskTomorrow =>
      'Vandaag voorop. Vraag morgen opnieuw.';

  @override
  String get shareEdgeMarketCrowdedField => 'Veel kandidaten. Eén antwoord.';

  @override
  String shareEdgeMarketStayTuned(String leader, String chance) {
    return '$leader op $chance. Blijf kijken.';
  }

  @override
  String get shareEdgeMarketLeadingNotWinning =>
      'Voorstaan is nog geen winnen.';

  @override
  String get shareEdgeMarketNotSureThing => 'Favoriet, geen uitgemaakte zaak.';

  @override
  String get shareEdgeMarketUpsets => 'Verrassingen gebeuren. Favorieten ook.';

  @override
  String get shareEdgeMarketGameDecides =>
      'Het spel beslist. Niet de reacties.';

  @override
  String get shareEdgeMarketOddsDontPlay => 'Kansen spelen niet mee.';

  @override
  String get shareEdgeMarketScoreboard => 'Nu praten. Straks het scorebord.';

  @override
  String challengeEdgeComeAtMe(String side) {
    return '$side. Kom maar op.';
  }

  @override
  String challengeEdgeOnNotice(String side) {
    return 'Ik zeg $side. Je bent gewaarschuwd.';
  }

  @override
  String challengeEdgeTalkCheap(String side) {
    return '$side. Praatjes vullen geen gaatjes.';
  }

  @override
  String challengeEdgeScared(String side) {
    return '$side. Bang? Begrijpelijk.';
  }

  @override
  String challengeEdgeKnowBetter(String side) {
    return '$side. Tenzij jij het beter weet.';
  }

  @override
  String challengeEdgeTurnWrong(String side) {
    return 'Ik zeg $side. Nu mag jij fout zitten.';
  }

  @override
  String challengeEdgeNotSorry(String side) {
    return '$side, en het spijt me niet.';
  }

  @override
  String challengeEdgeAllYours(String side) {
    return 'Ik neem $side. Jij mag de rest.';
  }

  @override
  String challengeEdgeConvince(String side) {
    return '$side. Overtuig me van het tegendeel.';
  }

  @override
  String challengeEdgeSeeYou(String side) {
    return '$side. Tot bij de uitslag.';
  }

  @override
  String challengeEdgeReceipts(String side) {
    return 'Ik zeg $side. Kom met bewijs.';
  }

  @override
  String get shareEdgeStockJustChart => 'Geen advies. Gewoon een grafiek.';

  @override
  String get shareEdgeStockFeelings => 'Grafieken geven niks om gevoelens.';

  @override
  String shareEdgeStockHeardOfIt(String name) {
    return '$name. Misschien al van gehoord.';
  }

  @override
  String get shareEdgeStockActNormal => 'Groene dag. Doe normaal.';

  @override
  String shareEdgeStockJustChange(String change) {
    return 'Rustig. Het is maar $change.';
  }

  @override
  String get shareEdgeStockIKnew => 'Ik zeg niks. Maar ik wist het.';

  @override
  String get shareEdgeStockTomorrow => 'Vandaag omhoog. Morgen zien we wel.';

  @override
  String shareEdgeStockGreenLooks(String name) {
    return 'Groen staat $name goed.';
  }

  @override
  String get shareEdgeStockEgoSteady => 'Grafiek omhoog. Ego stabiel.';

  @override
  String get shareEdgeStockDontClap => 'Niet klappen. Alleen kijken.';

  @override
  String get shareEdgeStockDoubleDigits => 'Dubbele cijfers. Mag van mij.';

  @override
  String shareEdgeStockCheckShorts(String change) {
    return 'Plus $change. Sterkte, shorters.';
  }

  @override
  String get shareEdgeStockCalmAsEver => 'Rode dag. Rustig als altijd.';

  @override
  String shareEdgeStockZoomOut(String change) {
    return '$change omlaag. Zoom uit.';
  }

  @override
  String get shareEdgeStockPanicOptional =>
      'Dips gebeuren. Paniek is optioneel.';

  @override
  String shareEdgeStockCharacterArc(String change) {
    return '$change omlaag. Karaktervorming.';
  }

  @override
  String get shareEdgeStockPlotTwist => 'Een dip, geen plotwending.';

  @override
  String get shareEdgeStockStillHere => 'Vandaag omlaag. Nog steeds hier.';

  @override
  String get shareEdgeStockAsIntended => 'Volatiliteit: werkt zoals bedoeld.';

  @override
  String get shareEdgeStockBadDay => 'Ook grafieken hebben slechte dagen.';

  @override
  String shareEdgeStockDeepBreaths(String change) {
    return '$change omlaag. Diep ademhalen.';
  }

  @override
  String get shareEdgeStockRiveting => 'Niks gebeurd. Bloedstollend.';

  @override
  String get shareEdgeStockBoringUnderrated =>
      'Vlakke dag. Saai is onderschat.';

  @override
  String get shareEdgeStockSideways => 'Zijwaarts is ook een richting.';

  @override
  String get shareEdgeStockSuspicious => 'Vandaag geen drama. Verdacht.';

  @override
  String get shareEdgeStockNap => 'De grafiek doet een dutje.';

  @override
  String get shareEdgeStockPaintDry => 'Verf zien drogen. Beroepsmatig.';

  @override
  String get shareEdgeStockUnchanged => 'Onveranderd. Onbewogen.';

  @override
  String get shareEdgeStockShortUnbothered => 'Short en pijnloos.';

  @override
  String get shareEdgeStockNotEverythingUp => 'Niet alles gaat omhoog.';

  @override
  String get shareEdgeStockGravity => 'Zwaartekracht is ook een strategie.';

  @override
  String get shareEdgeStockShortHype => 'Ik short de hype. Beleefd.';

  @override
  String get shareEdgeStockShortContrarian => 'Tegendraads, met grafiek.';

  @override
  String get shareEdgeStockFlipSide => 'Iemand moet er tegenin gaan.';

  @override
  String shareEdgeStockAsPlanned(String change) {
    return '$change omlaag. Zoals gepland.';
  }

  @override
  String get shareEdgeStockICanWait => 'Vandaag omhoog. Ik kan wachten.';

  @override
  String get shareEdgeBragQuietlyGreen => 'Stilletjes in de plus.';

  @override
  String get shareEdgeBragGreenSuits => 'Groen staat me goed.';

  @override
  String get shareEdgeBragCopyMe => 'Uitleggen? Dan doe je me na.';

  @override
  String get shareEdgeBragHumbleWorking => 'Bescheiden? Ik werk eraan.';

  @override
  String get shareEdgeBragNotVibes => 'Resultaten, geen vibes.';

  @override
  String get shareEdgeBragMildlyPleased => 'Niet verrast. Licht tevreden.';

  @override
  String get shareEdgeBragNotAPromise => 'Behaalde resultaten. Geen garantie.';

  @override
  String get shareEdgeBragBeforeItChanges =>
      'Screenshot voordat het verandert.';

  @override
  String get shareEdgeBragMainCharacter => 'Hoofdpersonage-energie.';

  @override
  String shareEdgeBragUnbearable(String amount) {
    return '$amount. Ik ben nu niet te harden.';
  }

  @override
  String get shareEdgeBragBeingCalm => 'Zo zie ik eruit als ik rustig ben.';

  @override
  String get shareEdgeBragAllegedly => 'Groot getal. Klein ego. Zogenaamd.';

  @override
  String get shareEdgeBragStillAWin => 'Kleine winst. Toch winst.';

  @override
  String shareEdgeBragRome(String amount) {
    return '$amount. Alle beetjes helpen.';
  }

  @override
  String get shareEdgeBragModest => 'Bescheiden. Net als ik.';

  @override
  String get shareEdgeBragHumbled => 'Tijdelijk een toontje lager.';

  @override
  String get shareEdgeBragRedPhase => 'Rood is maar een fase.';

  @override
  String shareEdgeBragLessons(String amount) {
    return '$amount lichter. Les inbegrepen.';
  }

  @override
  String get shareEdgeBragNotOut => 'Aangeslagen, niet uitgeteld.';

  @override
  String get shareEdgeBragGrowth => 'Ik post mijn verlies. Groei.';

  @override
  String get shareEdgeBragHumbleEra => 'Dit is mijn bescheiden era.';

  @override
  String get shareEdgeBragOnTheChin => 'Geïncasseerd. Met stijl.';

  @override
  String get shareEdgeBragNotMyBest => 'Niet mijn beste. Niet mijn laatste.';

  @override
  String get shareEdgeBragDignified => 'Rood, maar met waardigheid.';

  @override
  String get shareEdgeBragTuition => 'Verlies is leergeld.';

  @override
  String get shareEdgeBragNetCalm => 'Netto nul. Netto kalm.';

  @override
  String get shareEdgeBragBalanced => 'Vlak. Perfect in balans.';

  @override
  String get shareEdgeBragDidntPanic =>
      'Geen winst. Geen verlies. Geen paniek.';

  @override
  String get shareEdgeBragUndefeated => 'Quitte blijft ongeslagen.';

  @override
  String get shareEdgeBragWithStyle => 'Zijwaarts, met stijl.';

  @override
  String get shareEdgeBragSharedAnyway => 'Niks te zien. Toch gedeeld.';

  @override
  String get shareEdgeBragSteadyHands => 'Vlakke lijn. Vaste hand.';

  @override
  String get shareEdgeBragBlinked => 'De markt knipperde. Ik niet.';

  @override
  String get shareEdgeBragEvenTemper => 'In evenwicht. Net als ik.';

  @override
  String get shareEdgeBragNoDrama => 'Nul drama. Nul verandering.';

  @override
  String get bragEdgeWonToldPolitely => 'Zei ik toch. Beleefd.';

  @override
  String get bragEdgeWonNormal => 'Gelijk gehad. Ik doe er normaal over.';

  @override
  String get bragEdgeWonMyFavour => 'In mijn voordeel beslist.';

  @override
  String get bragEdgeWonPaysSometimes => 'Gelijk hebben loont. Soms.';

  @override
  String get bragEdgeWonAgreed => 'De markt gaf me gelijk. Uiteindelijk.';

  @override
  String get bragEdgeWonMySide => 'Mijn kant heeft geleverd.';

  @override
  String get bragEdgeWonThenPayout => 'Eerst geduld, dan uitbetaling.';

  @override
  String get bragEdgeWonNoNotes => 'Geen opmerkingen.';

  @override
  String get bragEdgeWonFutureSelf => 'Screenshot voor mijn toekomstige ik.';

  @override
  String get bragEdgeWonEarlyThenRight => 'Eerst vroeg, dan gelijk.';

  @override
  String get bragEdgeWonCollecting => 'In stilte aan het innen.';

  @override
  String get bragEdgeWonNotSurprised => 'Ik zou verrast doen. Ben ik niet.';

  @override
  String get receiptEdgeSentNoHold => 'Verstuurd. Zonder wachtmuziekje.';

  @override
  String get receiptEdgeSentBeforeBank => 'Klaar voordat de bank openging.';

  @override
  String get receiptEdgeSentDrama => 'Geld verplaatst. Drama niet.';

  @override
  String get receiptEdgeSentBusinessDays => 'Seconden, geen werkdagen.';

  @override
  String get receiptEdgeSentThankLater => 'Verstuurd. Bedank me later.';

  @override
  String get receiptEdgeSentEfficient => 'Gul en efficiënt.';

  @override
  String get receiptEdgeSentOneTap => 'Eén tik. Geen formulieren.';

  @override
  String get receiptEdgeSentPaidUp => 'Betaald. Op naar het volgende.';

  @override
  String get receiptEdgeSentAdult => 'Vereffend. Als een volwassene.';

  @override
  String receiptEdgeSentGone(String amount) {
    return '$amount, in seconden weg.';
  }

  @override
  String get receiptEdgeSentSaga => 'Geld sturen hoort geen saga te zijn.';

  @override
  String get receiptEdgeReceivedCasual => 'Betaald gekregen. Heel gewoon doen.';

  @override
  String get receiptEdgeReceivedNoted => 'Ontvangen. Genoteerd. Gewaardeerd.';

  @override
  String receiptEdgeReceivedRicher(String amount) {
    return '$amount rijker. Onbewogen.';
  }

  @override
  String get receiptEdgeReceivedThankYou =>
      'Eerder binnen dan het bedankappje.';

  @override
  String get receiptEdgeReceivedMoodUp => 'Geld binnen. Humeur omhoog.';

  @override
  String get receiptEdgeReceivedGrace => 'Met gratie ontvangen.';

  @override
  String get receiptEdgeReceivedAskTwice =>
      'Niet eens twee keer hoeven vragen.';

  @override
  String get receiptEdgeReceivedUnscheduled => 'Betaaldag, ongepland.';

  @override
  String get receiptEdgeReceivedNoMiddle => 'Aangekomen. Geen bank ertussen.';

  @override
  String get receiptEdgeReceivedCompliments =>
      'Complimenten en overboekingen welkom.';

  @override
  String get receiptEdgeIncomingAlmost => 'Bijna binnen. Niet zo dringen.';

  @override
  String get receiptEdgeIncomingLoading => 'Laden. Blijf kalm.';

  @override
  String get receiptEdgeIncomingRefreshing => 'Onderweg. Verversen helpt niet.';

  @override
  String get receiptEdgeIncomingNotChecking => 'Het is onderweg. Ik kijk niet.';

  @override
  String get receiptEdgeIncomingPending => 'In afwachting. Zoals al het goede.';

  @override
  String get receiptEdgeIncomingPatienceMode => 'In aantocht. Geduldmodus aan.';

  @override
  String get receiptEdgeIncomingSnacks => 'Onderweg. Snacks niet inbegrepen.';

  @override
  String get receiptEdgeIncomingMinute => 'Goede dingen kosten tijd.';

  @override
  String get receiptEdgeIncomingMotion => 'Geld in beweging.';

  @override
  String get receiptEdgeIncomingWatched =>
      'Wie blijft kijken, wacht het langst.';

  @override
  String get receiptEdgeMovedFurniture => 'Even de meubels verschuiven.';

  @override
  String get receiptEdgeMovedDidntLose => 'Verplaatst. Niet kwijt.';

  @override
  String get receiptEdgeMovedPockets => 'Van de ene zak in de andere.';

  @override
  String get receiptEdgeMovedRelocated => 'Geld, verhuisd.';

  @override
  String get receiptEdgeMovedNewRoom => 'Zelfde eigenaar. Nieuwe kamer.';

  @override
  String get receiptEdgeMovedHousekeeping => 'Huishouden, maar dan voor geld.';

  @override
  String get receiptEdgeMovedShuffle => 'Strategisch geschoven.';

  @override
  String get receiptEdgeMovedGrownUp => 'Geld verplaatsen als een volwassene.';

  @override
  String get receiptEdgeMovedOrganised => 'Georganiseerd. Even.';

  @override
  String get receiptEdgeMovedTidying => 'Gewoon wat opruimen.';

  @override
  String get receiptEdgeMovedAllocating => 'Herverdeeld. Heel rustig.';

  @override
  String get receiptEdgeBoughtOverthink => 'Niet te lang over nagedacht.';

  @override
  String get receiptEdgeBoughtPile => 'Weer wat op de stapel.';

  @override
  String get receiptEdgeBoughtAccumulation => 'Stilletjes stapelen.';

  @override
  String get receiptEdgeBoughtToldNoOne => 'Niemand verteld. Tot nu.';

  @override
  String get receiptEdgeBoughtNotTiming => 'Kopen, niet timen.';

  @override
  String receiptEdgeBoughtConviction(String amount) {
    return '$amount aan overtuiging.';
  }

  @override
  String get receiptEdgeBoughtPatience => 'Stap één: kopen. Stap twee: geduld.';

  @override
  String get receiptEdgeBoughtNoise => 'Kopen. De ruis negeren.';

  @override
  String get receiptEdgeBoughtBackToDay => 'Gekocht. Gewoon weer door.';

  @override
  String get receiptEdgeBoughtShoes => 'Anderen kopen schoenen.';

  @override
  String get receiptEdgeSoldKeptCool => 'Wat verkocht. Rustig gebleven.';

  @override
  String get receiptEdgeSoldNoRegrets => 'Omgezet. Geen spijt. Nog niet.';

  @override
  String get receiptEdgeSoldDidntCheck => 'Verkocht. Koers kijk ik niet meer.';

  @override
  String get receiptEdgeSoldLiquidity => 'Liquiditeit, verworven.';

  @override
  String get receiptEdgeSoldLeftDrama => 'Geld gepakt. Drama laten liggen.';

  @override
  String get receiptEdgeSoldSleeping => 'Verkocht. Slaap prima.';

  @override
  String get receiptEdgeSoldCashPosition => 'Cash is ook een positie.';

  @override
  String get receiptEdgeSoldDeliberately => 'Naar cash. Bewust.';

  @override
  String get receiptEdgeSoldPressed => 'Verkoopknop: ingedrukt. Rustig.';

  @override
  String get receiptEdgeSoldLittleCash => 'Beetje cash kan nooit kwaad.';

  @override
  String get receiptEdgePredictedCommitted => 'Vastgelegd. Zo goed als.';

  @override
  String get receiptEdgePredictedHardPart => 'Wachten is het moeilijkste.';

  @override
  String get receiptEdgePredictedSkin => 'Een mening, nu met eigen geld erin.';

  @override
  String get receiptEdgePredictedNails => 'Geplaatst. Nagels nog heel.';

  @override
  String get receiptEdgePredictedTookSide => 'Kant gekozen. Kalm gebleven.';

  @override
  String get receiptEdgePredictedJustMySide => 'Geen advies. Gewoon mijn kant.';

  @override
  String get receiptEdgePredictedResolution => 'Tot bij de uitslag.';

  @override
  String receiptEdgePredictedThatsThePost(String amount, String side) {
    return '$amount voor $side. Dat is de post.';
  }

  @override
  String get receiptEdgeUpInUpOut => 'Erin. Omhoog. Eruit.';

  @override
  String get receiptEdgeUpEgo => 'Winst mee. Ego thuisgelaten.';

  @override
  String get receiptEdgeUpWhileGreen => 'Weg zolang het groen was.';

  @override
  String get receiptEdgeUpWhenToLeave => 'Weten wanneer je gaat is een kunst.';

  @override
  String receiptEdgeUpDoneHere(String amount) {
    return '$amount. Klaar hier.';
  }

  @override
  String get receiptEdgeUpBooked => 'Geboekt.';

  @override
  String get receiptEdgeUpNoEncore => 'Groene exit. Geen toegift.';

  @override
  String get receiptEdgeUpGreed => 'Hebzucht is geen strategie.';

  @override
  String get receiptEdgeUpDiscipline => 'Met winst weg. Zeldzame discipline.';

  @override
  String get receiptEdgeUpWinIsWin => 'Winst is winst.';

  @override
  String get receiptEdgeDownDignity => 'Verlies beperkt. Waardigheid behouden.';

  @override
  String get receiptEdgeDownExits => 'Uitstappen is ook een vak.';

  @override
  String get receiptEdgeDownQuick => 'Fout, maar wel snel.';

  @override
  String get receiptEdgeDownLessonKept => 'Vroeg eruit. Les onthouden.';

  @override
  String get receiptEdgeDownStubborn => 'Liever eruit dan koppig.';

  @override
  String get receiptEdgeDownTookL => 'L gepakt. Bonnetje bewaard.';

  @override
  String get receiptEdgeDownNotMyDay => 'Gesloten. Niet mijn dag.';

  @override
  String get receiptEdgeDownZeroTears => 'Rode exit. Nul tranen.';

  @override
  String get receiptEdgeDownHalfSkill => 'Toegeven is het halve werk.';

  @override
  String receiptEdgeDownTuition(String amount) {
    return '$amount. Leergeld betaald.';
  }

  @override
  String get receiptEdgeFlatRoundTrip => 'Retourtje. Geen souvenirs.';

  @override
  String get receiptEdgeFlatWiser => 'Terug bij af. Wel wijzer.';

  @override
  String get receiptEdgeFlatZeroStress => 'Nulsom. Nul stress.';

  @override
  String get receiptEdgeFlatNoHarm => 'Geen schade, geen schande.';

  @override
  String get receiptEdgeFlatShrugged => 'Markt haalt schouders op. Ik ook.';

  @override
  String get receiptEdgeFlatStory => 'Onder de streep: een verhaal.';

  @override
  String get receiptEdgeLostNextQuestion => 'Volgende vraag.';

  @override
  String get receiptEdgeLostRudely => 'De markt dacht er anders over. Bot.';

  @override
  String get receiptEdgeLostHumour => 'Eentje verloren. Humor behouden.';

  @override
  String get receiptEdgeLostCompany => 'Fout, maar in goed gezelschap.';

  @override
  String get receiptEdgeLostOnMe => 'Die is voor mijn rekening.';

  @override
  String get receiptEdgeLostConfidence => 'Wallet lichter. Ego intact.';

  @override
  String get receiptEdgeLostWrongly => 'Voorspeld. Verkeerd.';

  @override
  String get receiptEdgeLostGraceful => 'Met stijl verliezen is een flex.';

  @override
  String get receiptEdgeLostOddsWereOdds => 'Kansen zijn kansen.';

  @override
  String get receiptEdgeLostAlreadyMoved => 'Verder. Ik ben al verder.';

  @override
  String get receiptEdgeLostUpLesson => 'Voorspelling kwijt. Les rijker.';

  @override
  String get receiptEdgePaidResolved => 'Beslist. Ontvangen.';

  @override
  String get receiptEdgePaidNormal => 'Uitbetaling binnen. Ik doe normaal.';

  @override
  String receiptEdgePaidInFull(String amount) {
    return '$amount, volledig uitbetaald.';
  }

  @override
  String get receiptEdgePaidCourtesy => 'Betaaldag, dankzij gelijk hebben.';

  @override
  String get receiptEdgeOpenedPulse => 'Positie open. Hartslag normaal.';

  @override
  String get receiptEdgeOpenedCalmly => 'Rustig erin. Rustig eruit.';

  @override
  String receiptEdgeOpenedInAt(String price) {
    return 'Ingestapt op $price. Genoteerd.';
  }

  @override
  String get receiptEdgeOpenedNotRefreshing =>
      'Erin. Ik ververs niet elke minuut.';

  @override
  String get receiptEdgeOpenedSized => 'Overtuiging, verantwoord gedoseerd.';

  @override
  String get receiptEdgeOpenedJustMine => 'Geen advies. Gewoon mijn trade.';

  @override
  String get receiptEdgeOpenedUnderstanding =>
      'De grafiek en ik begrijpen elkaar.';

  @override
  String get receiptEdgeOpenedMyProblem => 'Mijn instap. Mijn probleem.';

  @override
  String get receiptEdgeOpenedEither => 'Klaar voor beide richtingen.';

  @override
  String shareMessageChallengeNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, mijn keuze: $outcome op $title. Kies de andere kant of doe mee. $amount van mij: $url';
  }

  @override
  String shareMessageChallengeUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Mijn keuze: $outcome op $title. Kies de andere kant of doe mee. $amount van mij: $url';
  }

  @override
  String get claimChallengeOtherSide => 'Kies de andere kant';

  @override
  String get claimChallengeSameSide => 'Zelfde kant als je vriend';

  @override
  String claimChallengeFriendOn(String outcome) {
    return 'Je vriend zit op $outcome';
  }

  @override
  String get activityLatest => 'Nieuwste';

  @override
  String get activityEarlier => 'Eerder';

  @override
  String polyRowLeads(String leader, String chance) {
    return '$leader voor · $chance';
  }

  @override
  String get predictAboveTarget => 'boven doel';

  @override
  String get predictBelowTarget => 'onder doel';

  @override
  String get sendAPrediction => 'Stuur een voorspelling';

  @override
  String get sendAnInvestment => 'Stuur een belegging';

  @override
  String get sendAPredictionSub => 'Ze krijgen de voorspelling die jij kiest';

  @override
  String get sendAnInvestmentSub => 'Ze krijgen de belegging die jij kiest';

  @override
  String get sendPickOutcomeSub => 'Kies de uitkomst die ze krijgen';

  @override
  String get sendPickAmountSub => 'Hoeveel krijgen ze?';

  @override
  String get sendToAFriendLabel => 'Naar een vriend';

  @override
  String get sendPickRowSub => 'Of een belegging. Zoek een markt, kies de kant';

  @override
  String get chartSheetChartType => 'Grafiektype';

  @override
  String get chartGroupTrend => 'Trend';

  @override
  String get chartGroupMomentum => 'Momentum';

  @override
  String get chartGroupVolatility => 'Volatiliteit';

  @override
  String get chartGroupDisplay => 'Weergave';

  @override
  String get chartLogScaleNote => 'Gelijke % beweging, gelijke hoogte';

  @override
  String get chartYourTrades => 'Jouw trades';

  @override
  String get chartYourTradesNote => 'Jouw aankopen en verkopen hier';

  @override
  String get chartIndSmaNote => 'Langetermijntrend die langzaam draait';

  @override
  String get chartIndStNote => 'Een meebewegende stop die met de trend omslaat';

  @override
  String get chartIndSrsiNote =>
      'Snelle uitslagen tussen overgekocht en oververkocht';

  @override
  String get chartIndAtrNote => 'Hoe ver één periode gewoonlijk beweegt';

  @override
  String get chartIndIchimokuNote => 'Trend en niveaus in één wolk';

  @override
  String get chartIndPivotNote => 'Niveaus van vandaag, uit gisteren';

  @override
  String get chartIndAdxNote => 'Hoe sterk de trend is';

  @override
  String get chartIndObvNote => 'Of het volume de beweging steunt';

  @override
  String get chartIndVp => 'Volumeprofiel';

  @override
  String get chartIndVpNote => 'Prijzen waar het meest werd verhandeld';

  @override
  String chartPriceLimit(String name) {
    return '$name staat uit: er passen er vier op de prijs';
  }

  @override
  String chartIndSettingsTitle(String name) {
    return 'Instellingen $name';
  }

  @override
  String get chartParamLength => 'Lengte';

  @override
  String get chartParamFast => 'Snel';

  @override
  String get chartParamSlow => 'Langzaam';

  @override
  String get chartParamSignal => 'Signaal';

  @override
  String get chartParamMultiplier => 'Vermenigvuldiger';

  @override
  String get chartParamRsiLength => 'RSI-lengte';

  @override
  String get chartParamStochLength => 'Stochastische lengte';

  @override
  String get chartParamSmoothK => '%K-afvlakking';

  @override
  String get chartParamSmoothD => '%D-afvlakking';

  @override
  String get chartParamRows => 'Rijen';

  @override
  String get chartParamSmoothing => 'Afvlakking';

  @override
  String get chartParamConversion => 'Conversielijn';

  @override
  String get chartParamBase => 'Basislijn';

  @override
  String get chartParamSpanB => 'Span B';

  @override
  String get chartParamDisplacement => 'Verschuiving';

  @override
  String get polyPeriodMatch => 'Wedstrijd';

  @override
  String get polyPeriodFullGame => 'Hele wedstrijd';

  @override
  String polyPeriodGame(int number) {
    return 'Game $number';
  }

  @override
  String polyPeriodMap(int number) {
    return 'Map $number';
  }

  @override
  String polyPeriodSet(int number) {
    return 'Set $number';
  }

  @override
  String get polyPeriodFirstHalf => '1e helft';

  @override
  String get polyPeriodSecondHalf => '2e helft';

  @override
  String polyPeriodQuarter(int number) {
    return 'Q$number';
  }

  @override
  String polyPeriodPeriod(int number) {
    return '${number}e periode';
  }

  @override
  String get polyPeriodFirstFive => 'Eerste 5 innings';

  @override
  String get polyPeriodFirstInning => '1e inning';

  @override
  String get polyLineSetHandicap => 'Sethandicap';

  @override
  String get polyLineTotalGames => 'Totaal games';

  @override
  String get polyLineTotalSets => 'Totaal sets';

  @override
  String get polyLineTotalKills => 'Totaal kills';

  @override
  String get polyLineTotalRounds => 'Totaal rondes';

  @override
  String get polyLineDuration => 'Duur';

  @override
  String get polyLineTeamTotals => 'Teamtotalen';

  @override
  String get polyLinePlayers => 'Spelers';

  @override
  String polyLinesNotTrading(int count) {
    return 'Nog geen handel · $count';
  }

  @override
  String polyLinesSettled(int count) {
    return 'Beslist · $count';
  }

  @override
  String get polySideOver => 'Over';

  @override
  String get polySideUnder => 'Onder';

  @override
  String get sendPickCardSub => 'Kies een markt, kant en bedrag';

  @override
  String get sendPredictionCta => 'Voorspelling versturen';

  @override
  String get sendInvestmentCta => 'Belegging versturen';

  @override
  String get sendPickYourFriend => 'Je vriend';

  @override
  String sendPickGets(String who, String amount, String market, String side) {
    return '$who krijgt $amount op $market — $side';
  }

  @override
  String sendPickSideAtChance(String side, String chance) {
    return '$side op $chance';
  }

  @override
  String get sendPickHowItWorks => 'Claimen en met één tik plaatsen';

  @override
  String get shareCardPredictionForYou => 'Een voorspelling voor jou';

  @override
  String shareCardPredictionForNamed(String name) {
    return '$name, een voorspelling voor jou';
  }

  @override
  String get slipShareEnterAmount => 'Vul een bedrag in om te versturen';

  @override
  String slipShareMinimum(String amount) {
    return 'Vul minstens $amount in om te versturen';
  }

  @override
  String slipShareYesOnly(String outcome) {
    return 'Alleen Ja op $outcome kan worden verstuurd. Kies Ja om het te versturen.';
  }

  @override
  String get sendPickMarketHow =>
      'Zoek een markt, kies een kant en bedrag en tik dan op Sal om te versturen';

  @override
  String slipSendCta(String amount, String side) {
    return '$amount sturen · $side';
  }

  @override
  String slipSendYesOnly(String outcome) {
    return 'Alleen Ja op $outcome kan worden verstuurd';
  }

  @override
  String get sendPickChipFriend => 'Naar een vriend';

  @override
  String get sendPickSearchHint => 'Zoek voorspellingen en beleggingen';

  @override
  String get sendPickSheetTitle => 'Kies een cadeau';

  @override
  String sendPickSheetTitleNamed(String name) {
    return 'Kies een cadeau voor $name';
  }

  @override
  String sendPickChipForNamed(String name) {
    return 'Voor $name';
  }

  @override
  String sendPickTradeSide(String side) {
    return '$side sturen';
  }

  @override
  String get sendPickBarPickOutcome => 'Kies een uitkomst';

  @override
  String sendPickBarBuyingFor(String name) {
    return 'Je koopt het voor $name';
  }

  @override
  String get sendPickBarBuyingForFriend => 'Je koopt het voor een vriend';

  @override
  String get inviteCardCaps => 'Je bent uitgenodigd';

  @override
  String inviteCardDiscount(String discount) {
    return '$discount korting';
  }

  @override
  String get inviteCardFees => 'op Kute-kosten';

  @override
  String get inviteCardJoin => 'Doe mee op Kute';

  @override
  String get inviteCardUseCode => 'Gebruik mijn code als je je aanmeldt';

  @override
  String get shareEdgeInviteWelcome =>
      'Ik heb je hierheen gebracht. Graag gedaan.';

  @override
  String get shareEdgeInviteGroupChat => 'Je groepschat had dit nodig.';

  @override
  String get shareEdgeInviteSurprised => 'Je bent aanbevolen. Doe verbaasd.';

  @override
  String get shareEdgeInviteTwice => 'Laat me het niet twee keer vragen.';

  @override
  String get shareEdgeInviteChainLetter => 'Geen kettingbrief. Iets beter.';

  @override
  String get shareEdgeInviteCut =>
      'Ik krijg een deel. Jij korting. Iedereen tevreden.';

  @override
  String get shareEdgeInviteFees => 'Lagere kosten. Evenveel meningen.';

  @override
  String get shareEdgeInviteDog =>
      'De korting is echt. De hond blijft onverstoorbaar.';

  @override
  String get balanceGoalShareMyLevel => 'Deel mijn level';

  @override
  String get goalCardCaps => 'Mijn level';

  @override
  String get shareEdgeGoalNotFlex => 'Geen opschepperij. Gewoon een level.';

  @override
  String get shareEdgeGoalUnimpressed =>
      'Sal heeft gekeken. Nog steeds niet onder de indruk.';

  @override
  String get shareEdgeGoalNoRush => 'Eén level tegelijk. Geen haast.';

  @override
  String get shareEdgeGoalNobodyAsked =>
      'Niemand vroeg erom. Ik deel het toch.';

  @override
  String get shareEdgeGoalSaysNothing =>
      'Sal zegt dat het niks is. Dat zegt Sal vaak.';

  @override
  String get shareEdgeGoalOnPurpose => 'Langzame klim. Expres.';

  @override
  String get shareEdgeGoalNoTrophy =>
      'Geen trofee. Alleen een hond en een level.';

  @override
  String get shareEdgeGoalYourTurn => 'Jouw beurt. Sal wacht wel.';

  @override
  String get receiveArrivesAsBitcoin => 'Komt binnen als bitcoin';

  @override
  String get sendEmailNoLightning => 'E-mail, geen Lightning-adres';

  @override
  String get barNeedLightningAddress => 'Geen Lightning-adres';

  @override
  String get orderNoticePlacingPrediction => 'Je voorspelling wordt geplaatst';

  @override
  String get orderNoticePlacingOrder => 'Je order wordt geplaatst';

  @override
  String get orderNoticeWaitingMoney => 'Wachten tot je geld binnen is';

  @override
  String get orderNoticeConverting => 'Je dollars worden omgezet';

  @override
  String get orderNoticeSettingUp => 'Je account wordt ingesteld';

  @override
  String get orderNoticeSending => 'Je order wordt verzonden';

  @override
  String get orderNoticeConfirming => 'Bevestigen bij het platform';

  @override
  String get orderNoticePredictionPlaced => 'Voorspelling geplaatst';

  @override
  String get orderNoticeOrderPlaced => 'Order geplaatst';

  @override
  String get orderNoticePredictionNotPlaced => 'Voorspelling niet geplaatst';

  @override
  String get orderNoticeOrderNotPlaced => 'Order niet geplaatst';

  @override
  String get orderNoticeNotConfirmed => 'Nog niet bevestigd';

  @override
  String get orderNoticeOpenToSee => 'Open Kute om te zien wat er is gebeurd.';

  @override
  String get orderNoticeProgressChannel => 'Orders in behandeling';

  @override
  String get orderNoticeProgressChannelDescription =>
      'De voortgang van een voorspelling of order terwijl Kute op de achtergrond is.';

  @override
  String get orderNoticeResultChannel => 'Orderresultaten';

  @override
  String get orderNoticeResultChannelDescription =>
      'Of een voorspelling of order die is geplaatst terwijl Kute op de achtergrond was, is gelukt.';

  @override
  String get predictionsInstant => 'Direct';

  @override
  String get categoryInstantLengths => '5 min · 15 min · 1 uur · 4 uur';

  @override
  String get categoryFiveMinuteMarkets => '5-minutenmarkten';

  @override
  String predictRoundNow(String time) {
    return 'Nu · $time';
  }

  @override
  String get predictRoundNoPricesYet => 'Nog geen prijzen';

  @override
  String predictQuickWin(String amount, String payout) {
    return '$amount · winst $payout';
  }

  @override
  String predictUpOrDownLength(String asset, String length) {
    return '$asset omhoog of omlaag · $length';
  }

  @override
  String get standingPlacingPrediction => 'Je voorspelling wordt geplaatst';

  @override
  String get standingPlacingOrder => 'Je order wordt geplaatst';

  @override
  String get standingPlacingInvestment => 'Je belegging wordt geplaatst';

  @override
  String get standingPredictionPlaced => 'Voorspelling geplaatst';

  @override
  String get standingOrderPlaced => 'Order geplaatst';

  @override
  String get standingPredictionFailed =>
      'Je voorspelling is niet geplaatst. Het geld staat in Voorspellingen, beschikbaar.';

  @override
  String get standingOrderFailed =>
      'Je order is niet geplaatst. Het geld staat in Beleggen, beschikbaar.';

  @override
  String get standingPredictionCancelled =>
      'Geannuleerd. Het geld blijft in Voorspellingen, beschikbaar.';

  @override
  String get standingOrderCancelled =>
      'Geannuleerd. Het geld blijft in Beleggen, beschikbaar.';

  @override
  String standingPriceMoved(String price) {
    return 'De prijs ging naar $price. Tik om tegen de nieuwe prijs te plaatsen.';
  }

  @override
  String get standingStagePlacing => 'Wordt geplaatst';

  @override
  String get standingStageApproval => 'Wacht op je goedkeuring';

  @override
  String get activityDollarsYield => 'Rendement op Dollars';

  @override
  String chartHintPointOf(int current, int total) {
    return 'Punt $current van $total: tik op de grafiek.';
  }

  @override
  String get chartHintFinishShape =>
      'Tik nog eens op het laatste punt om af te ronden.';

  @override
  String get chartToolGroupChannels => 'Kanalen';

  @override
  String get chartToolGroupFibonacci => 'Fibonacci';

  @override
  String get chartToolGroupPositionsMeasure => 'Posities en meten';

  @override
  String chartToolGroupShowAll(String group) {
    return 'Alle tools: $group';
  }

  @override
  String get chartLineWidth => 'Lijndikte';

  @override
  String get chartFillOpacity => 'Vulling';

  @override
  String get chartDrawingLabels => 'Labels';

  @override
  String get chartTextSize => 'Tekstgrootte';

  @override
  String get chartFibLevels => 'Niveaus';

  @override
  String chartPositionTarget(String price, String change) {
    return 'Doel $price  $change';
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
      other: '$count candles',
      one: '1 candle',
    );
    return '$_temp0 · $duration';
  }

  @override
  String get hlAdvTpNotPlaced => 'De take-profit is niet geplaatst.';

  @override
  String get hlAdvSlNotPlaced => 'De stop-loss is niet geplaatst.';

  @override
  String get hlAdvTpSlNotPlaced =>
      'De take-profit en stop-loss zijn niet geplaatst.';

  @override
  String hlAdvScaleLegsPlaced(int placed, int total) {
    return 'Slechts $placed van $total orders zijn geplaatst.';
  }

  @override
  String get hlAdvPartlyFilled => 'Order deels uitgevoerd';

  @override
  String get hlAdvStillOpen => 'Nog open';

  @override
  String get hlAdvRestStillOpen => 'De rest van de order staat nog open.';

  @override
  String hlAdvTwapMinimum(String amount) {
    return 'Een TWAP-order moet minstens $amount zijn.';
  }

  @override
  String hlAdvTwapRunning(int minutes) {
    return 'Je TWAP-order loopt $minutes min.';
  }

  @override
  String hlAdvScaleCountRange(int min, int max) {
    return 'Gespreid neemt $min tot $max orders.';
  }

  @override
  String get hlAdvScaleSamePrice => 'Begin- en eindprijs moeten verschillen.';

  @override
  String get hlAdvScaleBelowPrice =>
      'Beide prijzen moeten onder de huidige prijs liggen.';

  @override
  String get hlAdvScaleAbovePrice =>
      'Beide prijzen moeten boven de huidige prijs liggen.';

  @override
  String get hlAdvSlPastLiquidation =>
      'Deze stop-loss ligt voorbij de geschatte liquidatieprijs, dus de positie kan eerst worden geliquideerd.';

  @override
  String get hlAdvTrailingNotApproved =>
      'De order is uitgevoerd, maar de trailing stop is niet geplaatst omdat die niet is goedgekeurd.';

  @override
  String get getAppBannerTitle => 'Download de Kute-app';

  @override
  String get getAppBannerSubtitle => 'Beschikbaar voor iPhone en Android';

  @override
  String get chartPriceScale => 'Prijsschaal';

  @override
  String get shareOpenInBrowserSafari =>
      'Deze pagina is geopend in een andere app. Open hem in Safari voor Face ID en om je wallet te houden.';

  @override
  String get shareOpenInBrowserChrome =>
      'Deze pagina is geopend in een andere app. Open hem in Chrome om een toegangssleutel te gebruiken en je wallet te houden.';

  @override
  String get shareOpenInAppBody => 'Heb je de Kute-app? Open het daar.';

  @override
  String get shareOpenInApp => 'Openen in de app';

  @override
  String get hlLeftLedgerStopsOpen =>
      'Sluiten met een Ledger annuleert de stop- en take-profitorders van de positie niet: elke annulering vraagt je Ledger. Annuleer ze bij Orders, zodat ze geen nieuwe positie sluiten.';

  @override
  String get maxChoiceDollars => 'Dollars';

  @override
  String get maxChoiceWallet => 'Dollars en Bitcoin';

  @override
  String get maxChoiceWalletNote =>
      'Je Bitcoin wordt voor deze order omgewisseld naar dollars.';

  @override
  String get passkeyFoundTitleOne => 'We hebben je wallet gevonden';

  @override
  String get passkeyFoundTitleMany => 'We hebben je wallets gevonden';

  @override
  String passkeyFoundBodyOne(String method) {
    return 'Hij is bewaard met $method. Herstel hem of maak een nieuwe wallet.';
  }

  @override
  String passkeyFoundBodyMany(String method) {
    return 'Ze zijn bewaard met $method. Herstel er een of maak een nieuwe wallet.';
  }

  @override
  String get passkeyFoundRestore => 'Herstellen';

  @override
  String get passkeyFoundCreateNew => 'Nieuwe wallet maken';

  @override
  String get passkeyFoundFindOlder => 'Oudere wallets zoeken';

  @override
  String get passkeyFoundFindNewer => 'Nieuwere wallets zoeken';

  @override
  String get passkeyReadyTitle => 'Maak je wallet';

  @override
  String passkeyReadyBody(String method) {
    return '$method is klaar. Je wallet hiermee maken?';
  }

  @override
  String get orderWaiting => 'Wacht';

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
    return '$outcome kopen · voor $price of minder';
  }

  @override
  String waitingPolySellLine(String outcome, String price) {
    return '$outcome verkopen · voor $price of meer';
  }

  @override
  String waitingNowFillsAt(String now, String price) {
    return 'Nu $now · uitgevoerd bij $price';
  }

  @override
  String waitingFillsAt(String price) {
    return 'Uitgevoerd bij $price';
  }

  @override
  String waitingBuyAt(String price) {
    return 'kopen voor $price';
  }

  @override
  String waitingSellAt(String price) {
    return 'verkopen voor $price';
  }

  @override
  String waitingNowAbove(String now, String percent) {
    return 'Nu $now · $percent boven je prijs';
  }

  @override
  String waitingNowBelow(String now, String percent) {
    return 'Nu $now · $percent onder je prijs';
  }

  @override
  String waitingNowAtPrice(String now) {
    return 'Nu $now · op je prijs';
  }

  @override
  String waitingTwapElapsed(String percent) {
    return '$percent% verstreken';
  }

  @override
  String get orderScreenYourPrice => 'Jouw prijs';

  @override
  String get orderScreenNow => 'Nu';

  @override
  String orderScreenAbove(String percent) {
    return '$percent hoger';
  }

  @override
  String orderScreenBelow(String percent) {
    return '$percent lager';
  }

  @override
  String get orderScreenFilledSoFar => 'Tot nu toe uitgevoerd';

  @override
  String get orderScreenChangePrice => 'Prijs wijzigen';

  @override
  String get orderScreenChangePriceSub => 'Sleep je prijslijn in de grafiek';

  @override
  String get orderScreenCancel => 'Order annuleren';

  @override
  String get orderScreenEnded => 'Wacht niet meer';

  @override
  String get webMovedTitle => 'Kute Money is verhuisd';

  @override
  String webMovedBodyPasskey(String address, String method) {
    return 'Kute Money staat nu op $address. Log daar in met $method.';
  }

  @override
  String webMovedBodyPhrase(String address) {
    return 'Kute Money staat nu op $address. Schrijf je 12 woorden op en log daar daarna mee in.';
  }

  @override
  String webMovedOpen(String address) {
    return '$address openen';
  }

  @override
  String get passkeyChoiceFooterWeb =>
      'Je login wordt door je browser of wachtwoordbeheerder als passkey bewaard. Houd die passkey en je komt altijd weer binnen.';

  @override
  String get restoreUsePasskeyWeb => 'Gebruik je passkey';

  @override
  String get restorePasskeyFailedWeb =>
      'Kute kon deze wallet niet herstellen met je passkey. Probeer het opnieuw.';
}
