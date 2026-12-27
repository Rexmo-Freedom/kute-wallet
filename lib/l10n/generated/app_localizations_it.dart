// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String slipFundingInInvestingNormalTicket(String amount) {
    return 'I tuoi $amount sono in Investire. Il ticket torna a un ordine normale a 1x.';
  }

  @override
  String slipFundingInDollarsNormalTicket(String amount) {
    return 'I tuoi $amount sono in Dollari. Il ticket torna a un ordine normale a 1x.';
  }

  @override
  String get slipAdvancedOrderOnItsWay =>
      'Il tuo ordine da Avanzate è ancora in corso. Potrai piazzarne uno nuovo quando sarà concluso.';

  @override
  String get hlNoOrderMoneyInInvesting =>
      'Nessun ordine è stato piazzato. Il denaro è nel tuo saldo investimenti.';

  @override
  String get hlExpoMoveNotReduceOnly =>
      'Questo ordine non è solo in riduzione, quindi non può essere spostato mentre la tua posizione qui usa la leva o un saldo condiviso. Annullalo e piazza un ordine solo in riduzione.';

  @override
  String get slipLiqDependsOnShared =>
      'Dipende dalle altre posizioni che condividono questo saldo';

  @override
  String get slipLiqNoteTiers =>
      'Le posizioni grandi vengono liquidate prima (le fasce di margine della piattaforma).';

  @override
  String get hlExpoReductionNoBracket =>
      'Un ordine che riduce questa posizione parte solo in riduzione, quindi non può avere take profit né stop loss. Rimuovili per piazzarlo.';

  @override
  String get hlLeverageNotAvailable =>
      'La leva non è disponibile in questo momento.';

  @override
  String get hlExpoAboveOffer =>
      'Questa posizione usa più leva di quella offerta qui, quindi puoi solo ridurla o chiuderla.';

  @override
  String get hlExpoCloseFirst =>
      'Questa posizione usa la leva o un saldo condiviso. Chiudila prima di aprire il lato opposto.';

  @override
  String get hlLeverageSettingGone =>
      'La posizione o gli ordini per cui è stato calcolato questo ordine non ci sono più. Rivedi di nuovo l\'ordine.';

  @override
  String hlSimpleTicketPosition(String setting) {
    return 'La tua posizione su questo mercato usa $setting. Per aumentarla usa Avanzate.';
  }

  @override
  String hlSimpleTicketOrders(String setting) {
    return 'I tuoi ordini aperti su questo mercato usano $setting. I nuovi ordini qui si piazzano da Avanzate.';
  }

  @override
  String get slipLiqNotEstimated => 'Non stimato';

  @override
  String get hlExpoCrossPosition =>
      'Questa posizione usa un saldo condiviso, quindi qui puoi solo ridurla o chiuderla.';

  @override
  String hlLeverageAboveMarketMax(int max) {
    return 'Questo mercato consente una leva fino a $max×.';
  }

  @override
  String get hlCrossMarginUnavailable =>
      'Il saldo condiviso non è disponibile per questo ordine.';

  @override
  String hlLeverageSetByPosition(String setting) {
    return 'La tua posizione su questo mercato usa $setting. Un ordine qui deve usare la stessa impostazione.';
  }

  @override
  String hlLeverageSetByOrders(String setting) {
    return 'I tuoi ordini aperti su questo mercato usano $setting. Un ordine qui deve usare la stessa impostazione.';
  }

  @override
  String get hlLeverageSettingUnreadable =>
      'Non è stato possibile verificare la leva di questo mercato. Riprova tra un momento.';

  @override
  String get hlLeverageSettingChecking =>
      'Verifica della leva di questo mercato.';

  @override
  String hlLeverageLossLine(String leverage, String pct) {
    return 'A $leverage×, un movimento di circa il $pct% contro di te fa perdere l\'intero importo.';
  }

  @override
  String get hlLeverageSharedLine =>
      'Con un saldo condiviso, una perdita su questa posizione può portarsi via il resto del tuo denaro in Investimenti, non solo questo importo.';

  @override
  String get hlLeverageLockedPosition =>
      'Impostato dalla tua posizione aperta su questo mercato.';

  @override
  String get hlLeverageLockedOrders =>
      'Impostato dai tuoi ordini aperti su questo mercato.';

  @override
  String get hlExpoLeveragedPosition =>
      'Questa posizione usa la leva, quindi qui puoi solo ridurla o chiuderla.';

  @override
  String get webBiometricOfferBody =>
      'La prossima volta apri Kute senza digitare il PIN. Il PIN continua a funzionare.';

  @override
  String get webBiometricOfferFailed =>
      'Non è stato possibile attivarlo in questo browser. Il PIN continua ad aprire Kute.';

  @override
  String webBiometricOfferWalletTitle(String method) {
    return 'Apri Kute con $method';
  }

  @override
  String webBiometricOfferWalletBody(String method) {
    return 'Usa lo stesso $method del tuo wallet al posto del PIN. Non viene creata nessuna nuova passkey.';
  }

  @override
  String get webBiometricBrowserPasskeyTitle =>
      'Salvare una passkey per questo browser?';

  @override
  String get webBiometricBrowserPasskeyBody =>
      'Attivandolo, nel tuo gestore di password viene salvata una passkey per questo browser. Apre Kute solo qui e il PIN continua a funzionare.';

  @override
  String get hlExpoNothingToReduce =>
      'Qui non c\'è nessuna posizione che questo ordine possa ridurre.';

  @override
  String get hlRejectNoAccount =>
      'Non c\'è ancora denaro per operare. Aggiungi denaro prima di inviare questo ordine.';

  @override
  String get hlExpoPositionUnknown =>
      'Non è stato possibile verificare la tua posizione su questo mercato. Riprova tra un momento.';

  @override
  String get hlProtectStopBelowPrice =>
      'Imposta lo stop loss sotto il prezzo attuale, altrimenti chiude subito la posizione.';

  @override
  String get hlProtectStopAbovePrice =>
      'Imposta lo stop loss sopra il prezzo attuale, altrimenti chiude subito la posizione.';

  @override
  String get hlProtectTakeAbovePrice =>
      'Imposta il take profit sopra il prezzo attuale, altrimenti chiude subito la posizione.';

  @override
  String get hlProtectTakeBelowPrice =>
      'Imposta il take profit sotto il prezzo attuale, altrimenti chiude subito la posizione.';

  @override
  String get hlProtectLimitAtOrBelowTrigger =>
      'Imposta il prezzo limite pari o inferiore al prezzo di attivazione.';

  @override
  String get hlProtectLimitAtOrAboveTrigger =>
      'Imposta il prezzo limite pari o superiore al prezzo di attivazione.';

  @override
  String get hlProtectStopPastLiquidation =>
      'Questo stop è oltre il prezzo di liquidazione: la posizione verrebbe liquidata prima che scatti.';

  @override
  String get hlProtectLimitFillsNow =>
      'Questo prezzo è oltre il prezzo di mercato: viene eseguito subito, con la commissione taker più alta.';

  @override
  String hlProtectCloseCancelsOrders(int count) {
    return 'Chiudendola tutta si annullano anche i suoi ordini stop e take profit ($count).';
  }

  @override
  String get hlProtectOrdersCancelledRow => 'Ordini di protezione annullati';

  @override
  String get hlProtectOrdersNotCancelledRow =>
      'Ordini di protezione ancora aperti';

  @override
  String get hlProtectCancelAfterCloseFailed =>
      'Non è stato possibile annullare i suoi ordini stop e take profit. Annullali in Ordini, così non chiuderanno una nuova posizione.';

  @override
  String get hlProtectReplaceCancelFailed =>
      'Il nuovo stop loss è piazzato, ma quello vecchio non è stato annullato. Annullalo in Ordini.';

  @override
  String hlProtectExistingStop(String price) {
    return 'Questa posizione ha già uno stop loss a $price. Sostituendolo, il vecchio viene annullato solo quando il nuovo è piazzato.';
  }

  @override
  String hlProtectExistingStops(int count) {
    return 'Questa posizione ha già $count stop loss. Sostituendoli, i vecchi vengono annullati solo quando il nuovo è piazzato.';
  }

  @override
  String get hlProtectReplaceStop => 'Sostituiscilo';

  @override
  String get hlProtectAddStop => 'Aggiungine un altro';

  @override
  String get hlProtectCancelAllTitle => 'Annullare tutti gli ordini?';

  @override
  String hlProtectCancelAllCount(int count) {
    return 'Così annulli tutti gli ordini aperti ($count).';
  }

  @override
  String hlProtectCancelAllWithStops(int count, int stops) {
    return 'Così annulli tutti gli ordini aperti ($count), compresi $stops che proteggono una posizione.';
  }

  @override
  String get hlProtectCancelAllPredictionsToo =>
      'Anche i tuoi ordini Predictions vengono annullati.';

  @override
  String hlProtectSizeLeft(String left, String total) {
    return '$left di $total rimanenti';
  }

  @override
  String hlProtectPercentFilled(String percent) {
    return '$percent% eseguito';
  }

  @override
  String get hlProtectTrailPending =>
      'Il tuo ultimo trailing stop su questo mercato non è ancora confermato. Controlla i tuoi ordini aperti. Non è stato inviato un secondo ordine.';

  @override
  String hlProtectStopAt(String price) {
    return 'Stop a $price';
  }

  @override
  String get hlProtectCancelOrderTitle => 'Annullare questo ordine?';

  @override
  String get totalBalance => 'Saldo totale';

  @override
  String get or => 'o';

  @override
  String get recoverAccount => 'Recupera account';

  @override
  String get recoverPickWalletOne => 'Ripristinare questo wallet?';

  @override
  String get recoverPickWalletMany => 'Scegli un wallet da ripristinare';

  @override
  String get setPin => 'Imposta PIN';

  @override
  String get unlock => 'Sblocca';

  @override
  String get exchange => 'Converti';

  @override
  String get pay => 'Paga';

  @override
  String get home => 'Home';

  @override
  String get analytics => 'Analisi';

  @override
  String get currency => 'Valuta';

  @override
  String get language => 'Lingua';

  @override
  String get bitcoinUnit => 'Unità Bitcoin';

  @override
  String get deleteWallet => 'Elimina wallet';

  @override
  String get receiving => 'In ricezione';

  @override
  String get sending => 'In invio';

  @override
  String get portuguese => 'Portoghese';

  @override
  String get english => 'Inglese';

  @override
  String get assets => 'Asset';

  @override
  String get comingSoon => 'Presto disponibile';

  @override
  String get swap => 'Scambia';

  @override
  String get receive => 'Ricevi';

  @override
  String get fastest => 'Più veloce';

  @override
  String get paste => 'Incolla';

  @override
  String get flash => 'Flash';

  @override
  String get sent => 'Inviato';

  @override
  String get received => 'Ricevuto';

  @override
  String get fee => 'Commissione';

  @override
  String get allTransactions => 'Tutte le transazioni';

  @override
  String get confirm => 'Conferma';

  @override
  String get cancel => 'Annulla';

  @override
  String get yes => 'Sì';

  @override
  String get outgoing => 'In uscita';

  @override
  String get incoming => 'In entrata';

  @override
  String get multiple => 'Multiple';

  @override
  String get amount => 'Importo';

  @override
  String get type => 'Tipo';

  @override
  String get invoice => 'Fattura';

  @override
  String get pleaseAuthenticateToOpenTheApp => 'Autenticati per aprire l\'app';

  @override
  String get invalidAddress => 'Indirizzo non valido';

  @override
  String get transactionSent => 'Transazione inviata';

  @override
  String get transactionReceived => 'Transazione ricevuta';

  @override
  String get unconfirmed => 'Non confermata';

  @override
  String get confirmed => 'Confermata';

  @override
  String get unknown => 'Sconosciuto';

  @override
  String get burn => 'Bruciatura';

  @override
  String get settings => 'Impostazioni';

  @override
  String get swaps => 'Scambi';

  @override
  String get orderId => 'ID ordine';

  @override
  String get receivedAt => 'Ricevuto il';

  @override
  String get sendTransaction => 'Invia transazione';

  @override
  String get status => 'Stato';

  @override
  String get confirmations => 'Conferme';

  @override
  String get needed => 'Necessarie';

  @override
  String get processing => 'In elaborazione';

  @override
  String get done => 'Fatto';

  @override
  String get error => 'Errore';

  @override
  String get details => 'Dettagli';

  @override
  String get days => 'Giorni';

  @override
  String get weeks => 'Settimane';

  @override
  String get amountIsTooSmall => 'Importo troppo basso';

  @override
  String get deleted => 'Eliminato';

  @override
  String get delete => 'Elimina';

  @override
  String get claimed => 'Riscosso';

  @override
  String get claim => 'Riscuoti';

  @override
  String get currentBalance => 'Saldo attuale';

  @override
  String get addressCopiedToClipboard => 'Indirizzo copiato negli appunti';

  @override
  String get refund => 'Rimborsa';

  @override
  String get custom => 'Personalizzato';

  @override
  String get spending => 'Uscite';

  @override
  String get income => 'Entrate';

  @override
  String get words => 'parole';

  @override
  String get word => 'Parola';

  @override
  String get backupWallet => 'Backup del wallet';

  @override
  String get verify => 'Verifica';

  @override
  String get incorrectSelectionsPleaseTryAgain => 'Selezioni errate. Riprova.';

  @override
  String get balance => 'Saldo';

  @override
  String get today => ' oggi';

  @override
  String get skip => 'Salta';

  @override
  String get send => 'Invia';

  @override
  String get change => 'variazione';

  @override
  String get services => 'Servizi';

  @override
  String get wallets => 'Wallet';

  @override
  String get security => 'Sicurezza';

  @override
  String get logout => 'Esci';

  @override
  String get networkFee => 'Commissione di rete';

  @override
  String get failed => 'Non riuscito';

  @override
  String get retry => 'Riprova';

  @override
  String get createWallet => 'Crea wallet';

  @override
  String get dashboards => 'Dashboard';

  @override
  String get charts => 'Grafici';

  @override
  String get history => 'cronologia';

  @override
  String get transactionDetails => 'Dettagli transazione';

  @override
  String get date => 'Data';

  @override
  String get pending => 'In attesa';

  @override
  String get origin => 'Origine';

  @override
  String get name => 'Nome';

  @override
  String get completed => 'Completata';

  @override
  String get instant => 'Istantaneo';

  @override
  String get openSupportChat => 'Apri la chat di supporto';

  @override
  String get paymentId => 'ID pagamento';

  @override
  String get welcome => 'Ciao,';

  @override
  String get dailyLimit => 'Limite giornaliero';

  @override
  String get recover => 'Recupera';

  @override
  String get affiliate => 'Affiliato';

  @override
  String get share => 'Condividi';

  @override
  String get copy => 'Copia';

  @override
  String get silver => 'Argento';

  @override
  String get gold => 'Oro';

  @override
  String get registered => 'Registrato:';

  @override
  String get submit => 'Invia';

  @override
  String get affiliateCode => 'Codice affiliato';

  @override
  String get close => 'Chiudi';

  @override
  String get insufficientFunds => 'Fondi insufficienti';

  @override
  String get waiting => 'In attesa';

  @override
  String get amounts => 'Importi';

  @override
  String get fees => 'Commissioni';

  @override
  String get awaitingPayment => 'In attesa di pagamento';

  @override
  String get about => 'Informazioni su ';

  @override
  String get paymentReceived => 'Pagamento ricevuto';

  @override
  String get totalFees => 'Commissioni totali';

  @override
  String get confirmPin => 'Conferma PIN';

  @override
  String get pinsDoNotMatch => 'I PIN non corrispondono';

  @override
  String get attemptsRemaining => 'tentativi rimasti';

  @override
  String get support => 'Supporto';

  @override
  String get price => 'Prezzo: ';

  @override
  String get register => 'Registrati';

  @override
  String get bitcoin => 'Bitcoin';

  @override
  String get username => 'Nome utente';

  @override
  String get payments => 'pagamenti';

  @override
  String get migrate => 'Migra';

  @override
  String get invalidInput => 'Dati non validi';

  @override
  String get warning => 'Attenzione';

  @override
  String get information => 'Informazioni';

  @override
  String get fromAsset => 'Asset di origine';

  @override
  String get toAsset => 'Asset di destinazione';

  @override
  String get providerFee => 'Commissione del fornitore';

  @override
  String get networkFee2 => 'Commissione di rete';

  @override
  String get minAmount => 'Importo minimo';

  @override
  String get price2 => 'Prezzo';

  @override
  String get feeRate => 'Tariffa commissione';

  @override
  String get loading => 'Caricamento...';

  @override
  String get buy => 'Compra';

  @override
  String get sell => 'Vendi';

  @override
  String get deposit => 'Deposita';

  @override
  String get serviceFee => 'Commissione di servizio';

  @override
  String get store => 'Negozio';

  @override
  String get paymentStatus => 'Stato del pagamento';

  @override
  String get paid => 'Pagato';

  @override
  String get asset => 'Asset';

  @override
  String get recipient => 'Destinatario';

  @override
  String get confirmation => 'Conferma';

  @override
  String get transactionId => 'ID transazione';

  @override
  String get copied => 'Copiato';

  @override
  String get blocks => 'blocchi';

  @override
  String get purchase => 'Acquista';

  @override
  String get purchaseBitcoin => 'Acquista Bitcoin';

  @override
  String get next => 'Avanti';

  @override
  String get accounts => 'Conti';

  @override
  String get searchAction => 'Cerca';

  @override
  String get all => 'TUTTI';

  @override
  String get confirmTransaction => 'Conferma transazione';

  @override
  String get syncing => 'Sincronizzazione';

  @override
  String get online => 'Online';

  @override
  String get offline => 'Offline';

  @override
  String get transactions => 'Transazioni';

  @override
  String get optional => '(Facoltativo)';

  @override
  String get recipientAddress => 'Indirizzo del destinatario';

  @override
  String get variation => 'Variazione';

  @override
  String get chatWithSupport => 'Scrivi al supporto';

  @override
  String get id => 'ID';

  @override
  String get from => 'Da';

  @override
  String get to => 'A';

  @override
  String get paymentMethod => 'Metodo di pagamento';

  @override
  String get provider => 'Fornitore';

  @override
  String get sync => 'Sincronizza';

  @override
  String get min => 'Min';

  @override
  String get max => 'Max';

  @override
  String get amountUseMaximum => 'Usa il massimo';

  @override
  String get serviceFee2 => 'Commissione di servizio';

  @override
  String get backupCompleted => 'Backup completato';

  @override
  String get waitingForDeposit => 'In attesa del deposito';

  @override
  String get refundInProgress => 'Rimborso in corso';

  @override
  String get shift => 'Shift';

  @override
  String get expiresAt => 'Scade il';

  @override
  String get coin => 'Moneta';

  @override
  String get network => 'Rete';

  @override
  String get address => 'Indirizzo';

  @override
  String get memo => 'Memo';

  @override
  String get networkFeeUsd => 'Commissione di rete (USD)';

  @override
  String get save => 'Salva';

  @override
  String get copiedToClipboard => 'Copiato negli appunti';

  @override
  String get expired => 'Scaduto';

  @override
  String get receiveAddress => 'Indirizzo di ricezione';

  @override
  String get mandatory => '(Obbligatorio)';

  @override
  String get refreshing => 'Aggiornamento';

  @override
  String get release => 'Rilascia';

  @override
  String get insufficientBalance => 'Saldo insufficiente';

  @override
  String get welcomeBack => 'Bentornato';

  @override
  String get forgotPin2 => 'PIN dimenticato?';

  @override
  String get biometricUnlock => 'Sblocco biometrico';

  @override
  String get createAPin => 'Crea un PIN';

  @override
  String get confirmYourPin => 'Conferma il tuo PIN';

  @override
  String get depositAddress => 'Indirizzo di deposito';

  @override
  String get rate => 'Tasso';

  @override
  String get marketData => 'Dati di mercato';

  @override
  String get swapInitiated => 'Scambio avviato';

  @override
  String get reverse => 'Inverti';

  @override
  String get refunded => 'Rimborsato';

  @override
  String get comment => 'Commento';

  @override
  String get pleaseEnterAValidAmount => 'Inserisci un importo valido';

  @override
  String get usernameUpdatedSuccessfully => 'Nome utente aggiornato!';

  @override
  String get editUsername => 'Modifica nome utente';

  @override
  String get editLightningAddress => 'Modifica indirizzo Lightning';

  @override
  String get pleaseEnterAUsername => 'Inserisci un nome utente.';

  @override
  String get saveChanges => 'Salva modifiche';

  @override
  String get usernameAlreadyExists => 'Nome utente già in uso';

  @override
  String get anErrorOccurredPleaseTryAgain =>
      'Si è verificato un errore. Riprova.';

  @override
  String get paymentPending => 'Pagamento in attesa';

  @override
  String get expires => 'Scade';

  @override
  String get description => 'Descrizione';

  @override
  String get onChainTxid => 'TXID on-chain';

  @override
  String get paymentHash => 'Hash del pagamento';

  @override
  String get sendTx => 'TX di invio';

  @override
  String get verifyBackup => 'Verifica backup';

  @override
  String get slow => 'Lenta';

  @override
  String get fast => 'Veloce';

  @override
  String get edit => 'Modifica';

  @override
  String get transactionIdCopied => 'ID transazione copiato';

  @override
  String get quoting => 'Calcolo preventivo';

  @override
  String get valuation => 'Valutazione';

  @override
  String get allocation => 'Allocazione';

  @override
  String get checking => 'Verifica...';

  @override
  String get comingSoon2 => 'Presto disponibile';

  @override
  String get sendTo => 'Invia a';

  @override
  String get quoteExpired => 'Preventivo scaduto';

  @override
  String get account => 'Conto';

  @override
  String get actionRequired => 'Azione richiesta';

  @override
  String get activeWallet => 'Wallet attivo';

  @override
  String get activity => 'Attività';

  @override
  String get addressCopied => 'Indirizzo copiato';

  @override
  String get addressMismatchTheAddressOnYourJadeDoesNotMatch =>
      'Indirizzo diverso! L\'indirizzo sul tuo Jade non corrisponde.';

  @override
  String get addressMismatchTheAddressOnYourLedgerDoesNotMatch =>
      'Indirizzo diverso! L\'indirizzo sul tuo Ledger non corrisponde.';

  @override
  String get addressVerifiedOnJade => 'Indirizzo verificato su Jade';

  @override
  String get addressVerifiedOnLedger => 'Indirizzo verificato su Ledger';

  @override
  String get afterYourDeviceSignsTheTransactionScanTheSignedQrCodeItDisplays =>
      'Dopo che il dispositivo ha firmato la transazione, scansiona il codice QR firmato che mostra.';

  @override
  String get appPin => 'PIN dell\'app';

  @override
  String get appearance => 'Aspetto';

  @override
  String get available => 'Disponibile';

  @override
  String get avg => 'Media';

  @override
  String get btc => 'BTC';

  @override
  String get back => 'Indietro';

  @override
  String get bitcoinAddress => 'Indirizzo Bitcoin';

  @override
  String get bitcoinNetwork => 'Rete Bitcoin';

  @override
  String get bitcoinLightningSpark => 'Bitcoin, Lightning e Spark';

  @override
  String get blockHeight => 'Altezza del blocco';

  @override
  String get buys => 'Acquisti';

  @override
  String get changeUnlockCode => 'Cambia codice di sblocco';

  @override
  String get chooseWhichWalletsToIncludeInTheReport =>
      'Scegli quali wallet includere nel report.';

  @override
  String get claimDeposit => 'Riscuoti deposito';

  @override
  String get clear => 'Cancella';

  @override
  String get confirmClaim => 'Conferma riscossione';

  @override
  String get connectSign => 'Collega e firma';

  @override
  String get continueLabel => 'Continua';

  @override
  String get createdAt => 'Creato il';

  @override
  String get creatingWallet => 'Creazione del wallet...';

  @override
  String get currentWallet => 'Wallet attuale';

  @override
  String get darkMode => 'Modalità scura';

  @override
  String get deselectAll => 'Deseleziona tutto';

  @override
  String get destinationNetwork => 'Rete di destinazione';

  @override
  String get displayCurrency => 'Valuta visualizzata';

  @override
  String get electrumNode => 'Server Bitcoin';

  @override
  String get encrypted => 'Crittografato';

  @override
  String get ensureTheNodeIsActiveIncorrectNodesMayShowIncorrectBalances =>
      'Assicurati che il nodo sia attivo. Un nodo errato può mostrare saldi errati.';

  @override
  String get enterAmount => 'Inserisci un importo.';

  @override
  String enterAAssetCodeAddress(String assetCode) {
    return 'Inserisci un indirizzo $assetCode';
  }

  @override
  String get enterYourPinOnTheJadeDevice =>
      'Inserisci il PIN sul dispositivo Jade...';

  @override
  String get errorLoadingUtxos => 'Impossibile caricare le monete';

  @override
  String get errorLoadingData => 'Errore nel caricamento dei dati';

  @override
  String get errorLoadingPriceData => 'Errore nel caricamento dei prezzi';

  @override
  String get export => 'Esporta';

  @override
  String get exportPeriod => 'Periodo';

  @override
  String get exportPeriodAllTime => 'Da sempre';

  @override
  String get exportPeriodThisYear => 'Quest\'anno';

  @override
  String get exportPeriodLastYear => 'Anno scorso';

  @override
  String get exportPeriodLast90Days => 'Ultimi 90 giorni';

  @override
  String get exportOrientationOnly =>
      'Questo report è solo un riferimento personale. Non è un documento fiscale e può essere incompleto o inesatto.';

  @override
  String get exportActivitySubtitle =>
      'Report PDF o foglio CSV delle attività di wallet, Investire e Previsioni';

  @override
  String get exportTransactionsSheetTitle => 'Esporta transazioni';

  @override
  String get exported => 'Esportato';

  @override
  String get failedToGetAddress => 'Impossibile ottenere l\'indirizzo';

  @override
  String get failedToLoadUtxos => 'Impossibile caricare le monete';

  @override
  String get fasterIsMoreExpensiveSlowerIsCheaperButTakesLonger =>
      'Più veloce costa di più. Più lento costa meno ma richiede più tempo.';

  @override
  String get feeRate2 => 'Tariffa commissione';

  @override
  String get hlMarketInvestCta => 'Investi';

  @override
  String get financials => 'Dati finanziari';

  @override
  String get createAccount => 'Crea account';

  @override
  String get startTaglineLead => 'Il cambiamento inizia da ';

  @override
  String get startTaglineAccent => 'te.';

  @override
  String get goBack => 'Torna indietro';

  @override
  String get gotIt => 'Ho capito';

  @override
  String get howItWorks2 => 'Come funziona';

  @override
  String get importSignedFile => 'Importa file firmato';

  @override
  String get importTheSignedFileBackFromYourSdCard =>
      'Importa il file firmato dalla scheda SD.';

  @override
  String get incorrectPin => 'PIN errato';

  @override
  String get inputsOutputs => 'Input / Output';

  @override
  String get insufficientBalanceForFees =>
      'Saldo insufficiente per le commissioni';

  @override
  String get invalidAddressOrAmount => 'Indirizzo o importo non valido';

  @override
  String get liquidity => 'LIQUIDITÀ';

  @override
  String get lastUpdated => 'Ultimo aggiornamento';

  @override
  String get lastAttemptWalletWillBeErased =>
      'Ultimo tentativo. Il wallet verrà cancellato.';

  @override
  String get lightMode => 'Modalità chiara';

  @override
  String get lightningBitcoin => 'Lightning Bitcoin';

  @override
  String get loadTheFileOnYourSigningDeviceAndApproveTheTransaction =>
      'Carica il file sul dispositivo di firma e approva la transazione.';

  @override
  String get mustBe6Digits => 'Deve avere 6 cifre';

  @override
  String get netFlow => 'Flusso netto';

  @override
  String get networkSpeed => 'Velocità della rete';

  @override
  String get feeEstimateUnavailable =>
      'Stima della commissione non disponibile. Riprova o imposta una commissione personalizzata.';

  @override
  String get feeRatesStale =>
      'Le commissioni in tempo reale non sono disponibili ora. Queste sono stime recenti.';

  @override
  String feeSpeedTimeRate(String time, String rate) {
    return '$time  ·  $rate sat/vB';
  }

  @override
  String get advanced => 'Avanzate';

  @override
  String customFeeActive(String rate) {
    return 'Commissione personalizzata: $rate sat/vB';
  }

  @override
  String coinSelectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count monete selezionate',
      one: '1 moneta selezionata',
    );
    return '$_temp0';
  }

  @override
  String get coinSelectionToSend => 'Da inviare';

  @override
  String get coinSelectionEstimatedFee => 'Commissione stimata';

  @override
  String get coinSelectionEnough =>
      'Sufficiente per coprire il pagamento e la commissione di rete.';

  @override
  String get coinSelectionNotEnough =>
      'Non basta ancora. Seleziona altre monete.';

  @override
  String get coinSelectionAutomaticHint =>
      'La selezione automatica sceglie le monete per te.';

  @override
  String get coinSelectionDrainHint =>
      'Ogni moneta selezionata verrà inviata per intero.';

  @override
  String get noUtxosAvailable => 'Nessuna moneta disponibile';

  @override
  String get noActiveWalletFound => 'Nessun wallet attivo trovato.';

  @override
  String get noPriceDataForThisRange =>
      'Nessun dato di prezzo per questo intervallo';

  @override
  String get noResults => 'Nessun risultato';

  @override
  String get noTransactionSelected => 'Nessuna transazione selezionata';

  @override
  String get noTransactionsToExport => 'Nessuna transazione da esportare';

  @override
  String get noWalletSelected => 'Nessun wallet selezionato';

  @override
  String get nodeId => 'ID nodo';

  @override
  String get notAvailable => 'Non disponibile';

  @override
  String get onlyLowercaseLettersNumbersAndAreAllowed2 =>
      'Sono ammessi solo lettere minuscole, numeri e \"._-\".';

  @override
  String get out => 'Uscita';

  @override
  String get overview => 'Panoramica';

  @override
  String get pasteSignedTransactionHere =>
      'Incolla qui la transazione firmata...';

  @override
  String get pasteTheSignedTransactionBelowAndSubmit =>
      'Incolla qui sotto la transazione firmata e invia.';

  @override
  String get pleaseEnterAWalletName => 'Inserisci un nome per il wallet';

  @override
  String get pleaseEnterAnAddress => 'Inserisci un indirizzo.';

  @override
  String get pleaseSetUpYourPinFirst => 'Prima imposta il tuo PIN';

  @override
  String get popular => 'Popolari';

  @override
  String get preferences => 'Preferenze';

  @override
  String get preimage => 'Preimmagine';

  @override
  String get private => 'Privato';

  @override
  String get receiveBitcoin => 'Ricevi Bitcoin';

  @override
  String get refunding => 'Rimborso in corso';

  @override
  String get refundingDeposit => 'Rimborso del deposito in corso';

  @override
  String get rename => 'Rinomina';

  @override
  String get renameWallet => 'Rinomina wallet';

  @override
  String get requirements => 'Requisiti:';

  @override
  String get scan => 'Scansiona';

  @override
  String get scanSignedQr => 'Scansiona QR firmato';

  @override
  String get seeAll => 'Vedi tutto';

  @override
  String get selectAll => 'Seleziona tutto';

  @override
  String get selectADateRange => 'Seleziona un intervallo di date.';

  @override
  String get selectTheCorrectWordForEachPosition2 =>
      'Seleziona la parola corretta per ogni posizione';

  @override
  String get sells => 'Vendite';

  @override
  String get signedTransactionDoesNotMatchOriginalBroadcastAborted =>
      'La transazione firmata non corrisponde all\'originale. Trasmissione annullata per sicurezza.';

  @override
  String get showThisQrCodeToYourSigningDeviceAndLetItScanAllFrames =>
      'Mostra questo codice QR al dispositivo di firma e lascia che scansioni tutti i frame.';

  @override
  String get signTheTransactionWithYourExternalToolOrDevice =>
      'Firma la transazione con il tuo strumento o dispositivo esterno.';

  @override
  String get sparkTransfer => 'Trasferimento Spark';

  @override
  String get split => 'Dividi';

  @override
  String get tapBelowToConnectYouLlBePromptedToOpenTheBitcoinAppIfNeeded =>
      'Tocca qui sotto per collegarti. Se serve, ti verrà chiesto di aprire l\'app Bitcoin.';

  @override
  String get technicalDetails => 'Dettagli tecnici';

  @override
  String get timestamp => 'Data e ora';

  @override
  String get total => 'Totale';

  @override
  String get totalFee => 'Commissione totale';

  @override
  String hlYieldAvailableLine(String amount) {
    return '$amount disponibili';
  }

  @override
  String get trackAddress => 'Monitora indirizzo';

  @override
  String get trading => 'Investire';

  @override
  String get turnOnYourJadeAndEnableBluetooth =>
      'Accendi il Jade e attiva il Bluetooth.';

  @override
  String get txId => 'ID Tx';

  @override
  String get unclaimedDeposit => 'Deposito non riscosso';

  @override
  String get verifyYourBackup => 'Verifica il tuo backup';

  @override
  String get verifyOnJade => 'Verifica su Jade';

  @override
  String get verifyOnLedger => 'Verifica su Ledger';

  @override
  String get verifying => 'Verifica in corso...';

  @override
  String get viewInMempool => 'Vedi su Mempool';

  @override
  String get viewOnSparkScan => 'Vedi su Spark Scan';

  @override
  String get volume => 'Volume';

  @override
  String get vout => 'Vout';

  @override
  String get walletCreated => 'Wallet creato';

  @override
  String get walletName => 'Nome del wallet';

  @override
  String get watchOnly => 'Solo lettura';

  @override
  String get withdraw => 'Preleva';

  @override
  String get youReceive => 'Ricevi';

  @override
  String get youSend => 'Invii';

  @override
  String get k10Min => '~10 min';

  @override
  String get k30Min => '~30 min';

  @override
  String get k60Min => '~60 min';

  @override
  String get predictions => 'Previsioni';

  @override
  String get enterPinToContinue => 'Inserisci il PIN per continuare';

  @override
  String get verifyYourIdentity => 'Verifica la tua identità';

  @override
  String get restoreSecretsTitle =>
      'Ripristina i tuoi wallet su questo telefono';

  @override
  String get restoreSecretsBody =>
      'Per sicurezza, la chiave del wallet resta sul vecchio telefono e non è stata trasferita con i tuoi dati. Ripristina ogni wallet per continuare qui.';

  @override
  String get restoreNeedsRecovery => 'Da recuperare';

  @override
  String get restoreWalletRestored => 'Ripristinato';

  @override
  String get restoreEnterPhrase => 'Inserisci la frase di recupero';

  @override
  String restorePhraseMatch(String walletName) {
    return 'Queste parole corrispondono a $walletName.';
  }

  @override
  String get restorePhraseMismatch =>
      'Queste parole appartengono a un altro wallet. Controllale e riprova.';

  @override
  String restorePhraseUnverified(String walletName, String amount) {
    return '$walletName non ha un controllo salvato. Queste parole contengono $amount sulla rete Bitcoin. Usarle per questo wallet?';
  }

  @override
  String get restoreBalanceUnknown => 'un importo sconosciuto';

  @override
  String get restoreAddAsNewWallet => 'Aggiungi come nuovo wallet';

  @override
  String get restoreUseLegacyCopy => 'Usa la copia di recupero salvata';

  @override
  String restoreUsePasskey(String account) {
    return 'Usa $account';
  }

  @override
  String restorePasskeyFailed(String account) {
    return 'Kute non è riuscita a ripristinare questo wallet con $account. Riprova.';
  }

  @override
  String get restoreUsePhraseInstead => 'Usa invece le tue 12 parole';

  @override
  String get restoreStartFresh => 'Ricomincia da zero';

  @override
  String restoreStartFreshConfirm(String word) {
    return 'Digita $word per rimuovere tutti i wallet da questo telefono.';
  }

  @override
  String get restoreStartFreshWord => 'ELIMINA';

  @override
  String get restoreWalletsAction => 'Ripristina wallet';

  @override
  String get seedUnavailableBanner =>
      'Questo wallet deve essere ripristinato su questo telefono.';

  @override
  String get seedUnavailableAction => 'Ripristina';

  @override
  String get storageUnavailableTitle =>
      'Kute non riesce ad accedere all\'archivio sicuro del telefono in questo momento.';

  @override
  String get storageUnavailableBody =>
      'I tuoi wallet sono al sicuro. Riprova tra poco.';

  @override
  String get storageUnavailableRetry => 'Riprova';

  @override
  String get pinSheetLocked => 'Troppi PIN errati. Kute è bloccata per ora.';

  @override
  String get changePinBlocked =>
      'Kute non può cambiare il PIN finché un wallet non è leggibile. Riprova più tardi.';

  @override
  String get backupDoneDeviceBound =>
      'Le tue 12 parole servono a ripristinare questo wallet su un nuovo telefono. I backup e i trasferimenti del telefono non includono la chiave del wallet.';

  @override
  String get walletsShowQr => 'Mostra codice QR';

  @override
  String get seedHiddenWhileRecording =>
      'La frase di recupero è nascosta mentre lo schermo viene registrato.';

  @override
  String get seedScreenshotWarning =>
      'Hai fatto uno screenshot della frase di recupero. Eliminalo dalle tue foto per tenere al sicuro il wallet.';

  @override
  String lockedForTime(String time) {
    return 'Bloccato per $time';
  }

  @override
  String get customFee => 'Commissione personalizzata';

  @override
  String get setLabel => 'Imposta';

  @override
  String get standard => 'Standard';

  @override
  String get sendRouteDetails => 'Dettagli del percorso';

  @override
  String get sendRouteDetailsSubtitle => 'Chi sposta il denaro e dove va';

  @override
  String sendAssetOnNetwork(String asset, String network) {
    return '$asset su $network';
  }

  @override
  String get sendWhichNetworkIsThisAddressOn =>
      'Su quale rete è questo indirizzo?';

  @override
  String get sendTapToChoose => 'Tocca per scegliere';

  @override
  String get sendThisWalletCanOnlySendBitcoin =>
      'Questo wallet può inviare solo Bitcoin.';

  @override
  String get sendWhereTo => 'Dove?';

  @override
  String sendNetworkFeeFor(String speed) {
    return 'Commissione di rete $speed';
  }

  @override
  String get scanOnlyFromSpendingWallet =>
      'Questo codice può essere pagato solo dal tuo wallet di spesa.';

  @override
  String get scanAddressOnAnotherNetwork =>
      'Questo indirizzo è su un\'altra rete. Scegli quale nel passaggio successivo.';

  @override
  String get hwUnsignedTransactionCopied => 'Transazione non firmata copiata';

  @override
  String get hwApproveOnLedger => 'Approva sul tuo Ledger';

  @override
  String get hwApproveOnJade => 'Approva sul tuo Jade';

  @override
  String get hwOtherWaysToSign => 'Altri modi per firmare';

  @override
  String get hwExportUnsignedTransactionStep =>
      'Salva il file della transazione non firmata sulla scheda SD o nella memoria del dispositivo.';

  @override
  String get hwSaveUnsignedTransaction => 'Salva transazione non firmata';

  @override
  String get hwCopyUnsignedTransactionStep =>
      'Copia la transazione non firmata e incollala nel tuo strumento di firma.';

  @override
  String get hwCopyUnsignedTransaction => 'Copia transazione non firmata';

  @override
  String get hwNerdFormat => 'Formato';

  @override
  String get hwNerdSize => 'Dimensione';

  @override
  String hwNerdBytes(String count) {
    return '$count byte';
  }

  @override
  String get hwNerdFingerprint => 'Impronta del wallet';

  @override
  String get hwNerdUnsignedTransaction => 'Transazione non firmata';

  @override
  String get qrHavingTroubleScanning => 'Problemi con la scansione?';

  @override
  String get qrCouldNotBuild =>
      'Impossibile creare il codice QR per questa transazione.';

  @override
  String qrTooLargeSwitchAnimated(String count) {
    return 'Questa transazione è troppo grande per un solo codice QR. Passa ad Animato e il dispositivo di firma scansionerà da solo tutti i $count frame.';
  }

  @override
  String get qrTooLargeUseAnimated =>
      'Questa transazione è troppo grande per un solo codice QR. Usa Animato.';

  @override
  String get sendApproveOnYourDeviceNext =>
      'Poi la approvi sul tuo dispositivo';

  @override
  String get sendPreparingTransaction => 'Preparazione della transazione…';

  @override
  String get sendDetectedLightningPayment => 'Pagamento Lightning';

  @override
  String get sendDetectedLightningAddress => 'Indirizzo Lightning';

  @override
  String get sendVerifiedByBranta => 'Verificato da Branta';

  @override
  String get sendBrantaTampered =>
      'Branta segnala che questo indirizzo è stato sostituito. Controllalo con il destinatario prima di inviare.';

  @override
  String get sendDetectedBitcoinAddress => 'Indirizzo Bitcoin';

  @override
  String get sendDetectedSpendingWalletAddress =>
      'Indirizzo del wallet di spesa';

  @override
  String get sendDetectedEthereumStyleAddress => 'Indirizzo di tipo Ethereum';

  @override
  String get sendDetectedSolanaAddress => 'Indirizzo Solana';

  @override
  String walletImportedWithOthers(String wallet) {
    return '$wallet ora appare insieme agli altri wallet.';
  }

  @override
  String get sendCouldNotSend =>
      'Invio non riuscito. Nulla è uscito dal tuo wallet.';

  @override
  String get sendCouldNotComplete =>
      'Impossibile completare questo invio. Controlla la tua attività prima di riprovare.';

  @override
  String get sendCouldNotEstimateFee =>
      'Impossibile stimare la commissione. Riprova.';

  @override
  String get sendCouldNotPrepare =>
      'Impossibile preparare questo pagamento. Controlla importo e indirizzo, poi riprova.';

  @override
  String get scanCouldNotRead => 'Impossibile leggere il codice. Riprova.';

  @override
  String get scanSecretRefused =>
      'Questo codice sembra una frase di recupero o una chiave privata, non un indirizzo. Tienilo privato.';

  @override
  String get walletImportCouldNotImport =>
      'Impossibile importare questo wallet. Riprova.';

  @override
  String get receiveWithdrawalCouldNotClaim =>
      'Impossibile riscuotere questo prelievo. Riprova.';

  @override
  String get hwCouldNotReadSignedFile =>
      'Impossibile leggere il file. Scegli il file della transazione firmata e riprova.';

  @override
  String get hwCouldNotSignWithJade =>
      'Impossibile firmare con il Jade. Controlla il dispositivo e riprova.';

  @override
  String get jadeErrorWrongDevice =>
      'Questo Jade non è quello abbinato a questo wallet. Non è stato firmato nulla. Collega il Jade abbinato, oppure abbina di nuovo questo aggiornando l\'impronta master del wallet.';

  @override
  String get medium => 'Media';

  @override
  String get claimFeeWarning =>
      'La commissione supera la metà del valore del deposito';

  @override
  String get claimFeeExceedsDeposit =>
      'La commissione supera il valore del deposito';

  @override
  String get btcUsd => 'BTC/USD';

  @override
  String get longLabel => 'Long';

  @override
  String get shortLabel => 'Short';

  @override
  String get upLabel => 'Sale';

  @override
  String get downLabel => 'Scende';

  @override
  String get backUpBannerTitle => 'Fai il backup del wallet';

  @override
  String get backUpBannerSubtitle => 'Nel caso perdessi il telefono';

  @override
  String get backUpBannerAction => 'Backup';

  @override
  String get cancelOrder => 'Annulla ordine';

  @override
  String get requestRefund => 'Richiedi rimborso';

  @override
  String get unspent => 'NON SPESO';

  @override
  String get scanQrCode => 'Scansiona codice QR';

  @override
  String get importFile => 'Importa file';

  @override
  String get confirmImport => 'Conferma importazione';

  @override
  String get openBitcoinApp => 'Apri l\'app Bitcoin';

  @override
  String get addWallet => 'Aggiungi conto';

  @override
  String get recoveryPhrase => 'Frase di recupero';

  @override
  String get qrError => 'Errore QR';

  @override
  String get satVb => 'sat/vB';

  @override
  String get method => 'Metodo';

  @override
  String get payout => 'Pagamento';

  @override
  String get maxSlippage => 'Slippage massimo';

  @override
  String get tapToRetry => 'Tocca per riprovare';

  @override
  String get resolved => 'Risolto';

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
    return 'Errore: $err';
  }

  @override
  String get ledgerBitcoinAppNotOpenMessage =>
      'Il tuo Ledger è collegato, ma l\\\'app Bitcoin non è ancora aperta.\\n\\nApri l\\\'app Bitcoin sul tuo Ledger, poi tocca Riprova.';

  @override
  String get selectWalletType => 'Seleziona il tipo di wallet';

  @override
  String get chooseDeviceForXpub =>
      'Scegli il dispositivo che ha generato questo xpub';

  @override
  String connectViaBluetooth(String device) {
    return 'Collegati a $device via Bluetooth';
  }

  @override
  String get scanBitcoinAddressQr =>
      'Scansiona il codice QR di un indirizzo Bitcoin';

  @override
  String get findBitcoinAddressToTrack =>
      'Trova l\'indirizzo Bitcoin che vuoi monitorare.';

  @override
  String get tapToScanQrCode => 'Tocca qui sotto per scansionare il codice QR.';

  @override
  String get pasteBitcoinAddressFromClipboard =>
      'Incolla un indirizzo Bitcoin dagli appunti';

  @override
  String get searchPredictions => 'Cerca previsioni...';

  @override
  String get labelOptional => 'Etichetta (facoltativa)';

  @override
  String get bluetooth => 'Bluetooth';

  @override
  String get connectJade => 'Collega Jade';

  @override
  String get connectLedger => 'Collega Ledger';

  @override
  String get target => 'Obiettivo';

  @override
  String get attention => 'Attenzione';

  @override
  String get sdCard => 'Scheda SD';

  @override
  String get utxoDust => 'Polvere';

  @override
  String get coinMapAgeTitle => 'Età';

  @override
  String get coinMapAgeDay => 'Meno di un giorno';

  @override
  String get coinMapAgeMonth => 'Meno di un mese';

  @override
  String get coinMapAgeYear => 'Meno di un anno';

  @override
  String get coinMapAgeOlder => 'Più di un anno';

  @override
  String coinMapDustLegend(String sats) {
    return 'Polvere sotto $sats sats';
  }

  @override
  String get coinMapDustCoins => 'Monete polvere';

  @override
  String get coinMapSmallCoins => 'Monete più piccole';

  @override
  String coinMapAgeShortHours(int count) {
    return '$count h';
  }

  @override
  String coinMapAgeShortDays(int count) {
    return '$count g';
  }

  @override
  String coinMapAgeShortMonths(int count) {
    return '$count m';
  }

  @override
  String coinMapAgeShortYears(int count) {
    return '$count a';
  }

  @override
  String get pinsDoNotMatchRetry => 'Non corrisponde. Inseriscilo di nuovo.';

  @override
  String get referrerFriendInvitedYou => 'Un amico ti ha invitato';

  @override
  String accountInviteMoreForRate(int count, String rate) {
    return 'Invita altri $count amici per guadagnare il $rate%';
  }

  @override
  String get restoreReconnectDeviceRow => 'Ricollega il dispositivo';

  @override
  String get restoreAddAddressAgainRow => 'Aggiungi di nuovo l\'indirizzo';

  @override
  String get restoreImportWalletAgainRow => 'Importa di nuovo il wallet';

  @override
  String removeWalletTitle(String name) {
    return 'Rimuovere $name da questo telefono?';
  }

  @override
  String get removeWalletHardwareBody =>
      'I tuoi bitcoin restano sul dispositivo. Puoi aggiungerlo di nuovo quando vuoi.';

  @override
  String get removeWalletViewOnlyBody =>
      'Kute smette di mostrare questo wallet. Nulla viene speso o spostato.';

  @override
  String get removeWalletTrackedBody =>
      'Kute smette di monitorare questo indirizzo. Nulla viene speso o spostato.';

  @override
  String get removeWalletHotBody =>
      'Puoi recuperarlo solo con la sua frase di recupero. Assicurati di averla scritta.';

  @override
  String get removeWalletPasskeyBody =>
      'Puoi aggiungerlo di nuovo più tardi con l\'account con cui l\'hai creato.';

  @override
  String get removeWalletAction => 'Rimuovi';

  @override
  String get forgotPinTitle => 'Hai dimenticato il PIN?';

  @override
  String get forgotPinBody =>
      'Aggiungilo di nuovo con la tua passkey o le tue 12 parole.';

  @override
  String get forgotPinAction => 'Rimuovi e ricomincia';

  @override
  String get walletTypeHardware => 'Hardware wallet';

  @override
  String get walletTypeViewOnly => 'Solo lettura';

  @override
  String get walletTypeTracked => 'Indirizzo monitorato';

  @override
  String get walletTypeBitcoin => 'Wallet Bitcoin';

  @override
  String get walletTypeKute => 'Wallet Kute';

  @override
  String get walletPublicKey => 'Chiave pubblica del wallet';

  @override
  String get walletPublicKeyShowFull => 'Mostra la chiave completa';

  @override
  String get sparkRecoveryNote =>
      'Spark è un livello veloce sopra Bitcoin dove Kute tiene il tuo saldo. Lo controlli solo tu. Un normale wallet Bitcoin non mostrerà questo saldo con queste parole. Per recuperarlo, ripristinale in un wallet che supporta Spark, come Kute, Wallet of Satoshi o Glow di Breez.';

  @override
  String get walletsNeverShareWordsPlain =>
      'Non condividere mai queste parole. Chi le possiede può prendere tutto ciò che c\'è in questo wallet.';

  @override
  String get viewOnlyWalletTitle => 'Wallet in sola lettura';

  @override
  String get seedWordsViewOnlyNote =>
      'Questo wallet è in sola lettura. Le sue chiavi non sono su questo telefono, quindi non c\'è una frase di recupero da mostrare.';

  @override
  String get exportCollectingActivity => 'Raccolta della tua attività';

  @override
  String get exportBuildingReport => 'Creazione del report';

  @override
  String get exportFormatPdf => 'PDF';

  @override
  String get exportFormatCsv => 'CSV';

  @override
  String get settingsAdvancedSubtitle =>
      'Info per il supporto e opzioni tecniche';

  @override
  String get settingsServerDefault => 'Predefinito';

  @override
  String get settingsServerCustom => 'Personalizzato';

  @override
  String get settingsServerCustomSubtitle => 'Il tuo server';

  @override
  String get settingsMoreServers => 'Altri server';

  @override
  String get settingsServerAddress => 'Indirizzo del server';

  @override
  String get settingsServerAddressExample =>
      'Per esempio electrum.example.com:50002';

  @override
  String get settingsServerFormatError =>
      'Inserisci un indirizzo server come electrum.example.com:50002 o un indirizzo https.';

  @override
  String get importScanQrDescription =>
      'Scansiona il codice QR mostrato sul dispositivo';

  @override
  String get importFileDescription =>
      'Carica il file esportato dal dispositivo';

  @override
  String get importPasteDescription => 'Incolla qui la chiave';

  @override
  String get importPasteHint =>
      'Incolla la chiave pubblica dal tuo dispositivo';

  @override
  String get importKeyLooksGood => 'Sembra corretta';

  @override
  String get importCustomPath => 'Personalizzato';

  @override
  String get importWhereIsQr => 'Dove trovo il codice QR?';

  @override
  String get scannerKeepInFrame => 'Tieni il codice nel riquadro';

  @override
  String get trackAddressPasteHint => 'Incolla un indirizzo Bitcoin';

  @override
  String get trackAddressWatchOnlyNote =>
      'Puoi monitorare questo indirizzo, ma non puoi inviare da esso.';

  @override
  String get trackAddressHeroTitle => 'Monitora un indirizzo Bitcoin';

  @override
  String get trackAddressHeroSubtitle => 'Vedi saldo e attività in Kute.';

  @override
  String get settingsBackupAndRecovery => 'Backup e recupero';

  @override
  String get settingsBackupAndRecoverySubtitle =>
      'Vedi la tua frase di recupero';

  @override
  String get recoveryPhraseCopied =>
      'Frase di recupero copiata. Gli appunti si svuotano tra 60 secondi.';

  @override
  String recoveryPhraseLoadFailed(String walletName) {
    return 'Impossibile mostrare la frase di recupero di $walletName. Riprova.';
  }

  @override
  String get recoveryPhraseLoadFailedGeneric =>
      'Impossibile caricare la frase di recupero. Riprova.';

  @override
  String get enterPinToViewRecoveryPhrase =>
      'Inserisci il PIN per vedere la frase di recupero';

  @override
  String get recoveryPhraseInvalid =>
      'Queste parole non formano una frase di recupero valida. Controlla ogni parola e riprova.';

  @override
  String get recoverWithRecoveryPhrase =>
      'Inserisci la frase di recupero per riavere il tuo wallet.';

  @override
  String get recoveryPhraseSectionLabel => 'Frase di recupero';

  @override
  String get recoverChoicePasskeyLookupFailed =>
      'Impossibile trovare il tuo wallet. Riprova o accedi con le tue 12 parole.';

  @override
  String get recoverChoicePasskeyRestoreFailed =>
      'Impossibile aprire quel wallet. Riprova o accedi con le tue 12 parole.';

  @override
  String get recoverChoiceNoPasskeyWallet =>
      'Nessun wallet trovato. Accedi invece con le tue 12 parole.';

  @override
  String passkeyChoiceTitle(String method) {
    return 'Sblocca con $method';
  }

  @override
  String get passkeyChoiceTitleNoBiometrics => 'Configura il tuo wallet';

  @override
  String passkeyChoiceSubtitle(String method) {
    return 'Kute usa $method per proteggere il tuo wallet. Non c\'è niente da scrivere.';
  }

  @override
  String passkeyChoiceToggle(String method) {
    return 'Usa $method';
  }

  @override
  String passkeyChoiceFooter(String account) {
    return 'Il tuo accesso è salvato nel tuo $account. Conserva quell\'account e potrai rientrare da un nuovo telefono.';
  }

  @override
  String get passkeyChoiceAppleAccount => 'account Apple';

  @override
  String get passkeyChoiceGoogleAccount => 'account Google';

  @override
  String get passkeyChoiceCancelled =>
      'Configurazione annullata. Non è stato creato nulla.';

  @override
  String get passkeyBackupSyncing => 'Sincronizzazione del backup…';

  @override
  String get passkeyFinishBackupTitle =>
      'Completa il salvataggio di questo wallet';

  @override
  String get passkeyFinishBackupSubtitle => 'Salva il nome, mai le tue chiavi';

  @override
  String get passkeyFinishBackupBody =>
      'Conferma con la tua passkey per salvare il nome di questo wallet, così un nuovo telefono lo trova. Le tue chiavi non vengono mai condivise.';

  @override
  String get passkeyFinishBackupFailed =>
      'Impossibile salvare il nome di questo wallet. Controlla la connessione e riprova.';

  @override
  String get passkeyCreateNewTitle => 'Nessuna passkey trovata';

  @override
  String passkeyCreateNewBody(String method) {
    return 'Non è stato creato nulla. Creare una nuova passkey per questo wallet con $method?';
  }

  @override
  String get passkeyCreateNewAction => 'Crea una nuova passkey';

  @override
  String passkeyChoiceFallbackWords(String method) {
    return 'Impossibile configurare $method. Il tuo wallet è stato creato con le parole di recupero.';
  }

  @override
  String get biometricFaceId => 'Face ID';

  @override
  String get biometricTouchId => 'Touch ID';

  @override
  String get biometricFingerprint => 'impronta digitale';

  @override
  String get biometricFaceUnlock => 'sblocco con il volto';

  @override
  String get confirmationAddressTracked => 'Indirizzo aggiunto';

  @override
  String get errorCopyCreateWallet => 'Impossibile creare il wallet. Riprova.';

  @override
  String get errorCopySetPin => 'Impossibile salvare il PIN. Riprova.';

  @override
  String get errorCopyUnlock => 'Impossibile sbloccare Kute. Riprova.';

  @override
  String get errorCopyRecoverWallet =>
      'Impossibile recuperare questo wallet. Controlla le parole e riprova.';

  @override
  String get errorCopyImportWallet =>
      'Impossibile aggiungere questo wallet. Riprova.';

  @override
  String get errorCopyTrackAddress =>
      'Impossibile aggiungere questo indirizzo. Riprova.';

  @override
  String get errorCopyReadFile => 'Impossibile leggere il file. Riprova.';

  @override
  String get errorCopyExport => 'Impossibile creare il report. Riprova.';

  @override
  String get errorCopyChangePin => 'Impossibile aggiornare il PIN. Riprova.';

  @override
  String get restoreWriteFailedPlain =>
      'Kute non è riuscita a salvare questo wallet sul telefono. Non è stato eliminato nulla. Riprova.';

  @override
  String get swapRouteTemporarilyUnavailable =>
      'Questo percorso non è momentaneamente disponibile. Riprova più tardi.';

  @override
  String get pleaseSetUpPINFirst => 'Prima imposta il tuo PIN';

  @override
  String connectingToDevice(String device) {
    return 'Connessione a $device...';
  }

  @override
  String get failedToRetrieveWalletData =>
      'Impossibile recuperare i dati del wallet.';

  @override
  String get enterPINOnJadeDevice => 'Inserisci il PIN sul dispositivo Jade...';

  @override
  String get orderCancelled => 'Ordine annullato';

  @override
  String get cannotSellTokenUnavailable =>
      'Impossibile vendere: ID del token non disponibile';

  @override
  String soldShares(String shares, String outcome) {
    return 'Vendute $shares quote di $outcome';
  }

  @override
  String get loadingAccount => 'Caricamento del conto...';

  @override
  String get outcomeNotAvailable =>
      'Questo esito non è ancora disponibile per le operazioni.';

  @override
  String orderPlaced(String shares, String outcome) {
    return 'Ordine inviato: $shares quote di $outcome';
  }

  @override
  String get tradingUnavailableRegion =>
      'Le operazioni sono limitate nella regione in cui sembra trovarsi la tua connessione internet. Se non ti trovi lì, controlla le impostazioni VPN.';

  @override
  String get ohlcOpen => 'Apertura: ';

  @override
  String get ohlcHigh => 'Massimo: ';

  @override
  String get ohlcLow => 'Minimo: ';

  @override
  String get ohlcClose => 'Chiusura: ';

  @override
  String get ok => 'OK';

  @override
  String get betaSurveyTitle => 'Raccontaci qualcosa di te';

  @override
  String get betaSurveySubtitle =>
      'Ci aiuta ad adattare Kute alle persone come te. Del tutto facoltativo.';

  @override
  String get betaSurveyGender => 'GENERE';

  @override
  String get betaSurveyMale => 'Uomo';

  @override
  String get betaSurveyFemale => 'Donna';

  @override
  String get betaSurveyAge => 'FASCIA D\'ETÀ';

  @override
  String get betaSurveyContinue => 'Continua';

  @override
  String get betaSurveySkip => 'Salta questo passaggio';

  @override
  String cashAppMinPerOrder(String amount) {
    return 'Il minimo è $amount per ordine.';
  }

  @override
  String cashAppMaxPerOrder(String amount) {
    return 'Il massimo è $amount per ordine.';
  }

  @override
  String get cashAppWaitingPayment => 'In attesa del tuo pagamento';

  @override
  String get cashAppScanInvoice =>
      'Oppure scansiona la fattura con un qualsiasi wallet Lightning.';

  @override
  String get cashAppCopyInvoice => 'Copia fattura';

  @override
  String get cashAppInvoiceCopied => 'Fattura copiata';

  @override
  String get cashAppWaitingForApp => 'In attesa di Cash App';

  @override
  String get cashAppOpenAgain => 'Riapri Cash App';

  @override
  String get cashAppRefundNote =>
      'Se hai già pagato, l\'importo verrà rimborsato.';

  @override
  String get cashAppPaymentWindowEnded => 'Tempo per il pagamento scaduto';

  @override
  String get cashAppPaymentWindowEndedChecking =>
      'Tempo per il pagamento scaduto. Verifica dello stato finale.';

  @override
  String get cashAppCheckStatus => 'Verifica stato';

  @override
  String get cashAppCreateNewPurchase => 'Crea un nuovo acquisto';

  @override
  String get cashAppPreviousPurchaseTracked =>
      'L\'acquisto precedente resta in Attività. Qualsiasi pagamento già inviato continuerà a essere monitorato.';

  @override
  String get cashAppCancelPurchase => 'Annulla acquisto';

  @override
  String get cashAppCancelPurchaseTitle => 'Annullare questo acquisto?';

  @override
  String get cashAppCancelPurchaseBody =>
      'La fattura viene rimossa da Attività e non ci si aspetta altro. Annulla solo se non hai inviato il pagamento in Cash App. Un pagamento già inviato arriva comunque.';

  @override
  String get cashAppKeepPurchase => 'Mantieni';

  @override
  String get cashAppPurchaseCancelled => 'Acquisto annullato';

  @override
  String get cashAppInvoice => 'Fattura Cash App';

  @override
  String get cashAppBitcoinPurchased => 'Bitcoin acquistati';

  @override
  String get cashAppDollarsPurchased => 'Dollari acquistati';

  @override
  String coldWalletAddressUnavailable(String name) {
    return 'Impossibile ottenere un indirizzo di ricezione per $name. Riprova.';
  }

  @override
  String get openCashApp => 'Apri Cash App';

  @override
  String get purchaseProcessing => 'Elaborazione dell\'acquisto...';

  @override
  String get purchaseFailed => 'Acquisto non riuscito';

  @override
  String get tryAgain => 'Riprova';

  @override
  String get shareLink => 'Condividi';

  @override
  String get deletePayLink => 'Elimina';

  @override
  String get receiveInto => 'Ricevi su';

  @override
  String get receiveScanOrShareSubtitle =>
      'Scansiona o condividi questo codice per farti pagare.';

  @override
  String get receiveSyncingWalletCaption =>
      'Sincronizzazione del wallet. L\'indirizzo apparirà tra poco.';

  @override
  String get receiveBeneficiary => 'Beneficiario';

  @override
  String get receiveFailedToGetRate => 'Impossibile ottenere il tasso';

  @override
  String get receiveNetworkErrorTapToRetry =>
      'Errore di rete. Tocca per riprovare.';

  @override
  String get receiveUsdcWalletNotReady =>
      'Il tuo conto Previsioni è ancora in configurazione. Riprova tra poco.';

  @override
  String get receiveConnectionFailed => 'Connessione non riuscita.';

  @override
  String get receiveAuthenticationFailed => 'Autenticazione non riuscita.';

  @override
  String get receiveFailedToVerifyAddressOnJade =>
      'Impossibile verificare l\'indirizzo su Jade.';

  @override
  String get receivePickANewHandle =>
      'Scegli un nuovo nome che le persone useranno per pagarti.';

  @override
  String get receiveQrFormatUnified => 'Unificato';

  @override
  String get receiveQrFormatBitcoinOnly => 'Solo Bitcoin';

  @override
  String get receiveQrFormatLightningOnly => 'Solo Lightning';

  @override
  String get receiveQrCodeLabel => 'Codice QR';

  @override
  String get receiveCopyAndPaste => 'Copia e incolla';

  @override
  String get receiveSigningCancelledOrFailed =>
      'La firma è stata annullata o non è riuscita.';

  @override
  String get receiveVerifyDetailsMatchDevice =>
      'Verifica che questi dati corrispondano a quanto mostrato dal dispositivo.';

  @override
  String receiveSendingBitcoinTo(String amount, String unit, String address) {
    return 'Invio di $amount $unit di Bitcoin a $address';
  }

  @override
  String get receiveUsingQrPinUnlockJade =>
      'Usi il PIN via QR? Prima sblocca qui il tuo Jade';

  @override
  String get receiveConnecting => 'Connessione...';

  @override
  String get receiveVerifyOnJadeScreenBeforeConfirming =>
      'Verifica indirizzo e importo sullo schermo del Jade prima di confermare.';

  @override
  String get receiveVerifyOnLedgerScreenBeforeConfirming =>
      'Verifica indirizzo e importo sullo schermo del Ledger prima di confermare.';

  @override
  String get receiveWithdrawalNoBalance =>
      'Questa richiesta di prelievo non ha saldo disponibile.';

  @override
  String get receiveLightningWithdrawal => 'Prelievo Lightning';

  @override
  String get receiveWithdrawalLinkAlreadyUsed =>
      'Questo link di prelievo è già stato usato.';

  @override
  String get receiveWithdrawalLinkExpired =>
      'Questo link di prelievo è scaduto.';

  @override
  String get receiveWithdrawalServiceUnreachable =>
      'Impossibile raggiungere il servizio di prelievo. Controlla la connessione e riprova.';

  @override
  String get receiveNoQrCodeFoundInImage =>
      'Nessun codice QR trovato nell\'immagine.';

  @override
  String get receiveCameraUnavailable => 'Fotocamera non disponibile';

  @override
  String get receiveProcessing => 'Elaborazione...';

  @override
  String get receiveGallery => 'Galleria';

  @override
  String get walletsSpendingAccountSection => 'Conto di spesa';

  @override
  String get walletsHardwareWalletsSection => 'Hardware wallet';

  @override
  String get walletsWatchAnAddressSection => 'Monitora un indirizzo';

  @override
  String get walletsBank => 'Banca';

  @override
  String get walletsBankConnectionsComingSoon =>
      'Collegamenti bancari. Presto disponibili.';

  @override
  String get walletsExchange => 'Exchange';

  @override
  String get walletsExchangeImportComingSoon =>
      'Importazione da exchange. Presto disponibile.';

  @override
  String get walletsWalletConnect => 'WalletConnect';

  @override
  String get walletsWalletConnectComingSoon =>
      'WalletConnect. Presto disponibile.';

  @override
  String get walletsNostrWalletConnect => 'Nostr Wallet Connect';

  @override
  String get walletsNostrWalletConnectComingSoon =>
      'Nostr Wallet Connect. Presto disponibile.';

  @override
  String get walletsSoon => 'Presto';

  @override
  String walletsCouldntConnectToDevice(String device) {
    return 'Impossibile collegarsi al tuo $device.';
  }

  @override
  String get walletsConnectionFailed => 'Connessione non riuscita';

  @override
  String get walletsAuthenticationFailed => 'Autenticazione non riuscita';

  @override
  String get walletsJadeUnlockExportXpub =>
      'Sblocca il Jade e vai su Options > Wallet > Export Xpub.';

  @override
  String get walletsUsingQrPinUnlockJade =>
      'Usi il PIN via QR? Prima sblocca qui il tuo Jade';

  @override
  String get walletsJadeQrAppearScan =>
      'Sullo schermo del Jade apparirà un codice QR. Tocca qui sotto per scansionarlo.';

  @override
  String walletsNavigateExportXpubQr(String device) {
    return 'Sul tuo $device, vai su Export Xpub e mostra il codice QR.';
  }

  @override
  String get walletsTapToScanQrFromDevice =>
      'Tocca qui sotto per scansionare il codice QR dal dispositivo.';

  @override
  String get walletsTurnOnJadeBluetoothEnabled =>
      'Accendi il Jade e assicurati che il Bluetooth sia attivo.';

  @override
  String get walletsTapConnectEnterPinJade =>
      'Tocca qui sotto per collegarti. Inserisci il PIN quando il Jade lo chiede.';

  @override
  String get walletsCloseLedgerLiveCompletely =>
      'Chiudi completamente Ledger Live su computer e telefono.';

  @override
  String get walletsTurnOnUnlockLedger => 'Accendi e sblocca il tuo Ledger.';

  @override
  String get walletsAdvanced => 'Avanzate';

  @override
  String get walletsAddressType => 'Tipo di indirizzo';

  @override
  String get walletsAddressTypeHelper =>
      'La maggior parte dei wallet moderni usa Native SegWit. Cambialo solo se te lo indica il dispositivo.';

  @override
  String get walletsDerivationPath => 'Percorso di derivazione';

  @override
  String get walletsUsingCustomPathWarning =>
      'Stai usando un percorso personalizzato. Assicurati che corrisponda al tuo hardware wallet.';

  @override
  String get walletsConnect => 'Collega';

  @override
  String get walletsImportXpubExplainer =>
      'Collega il dispositivo per importare la sua chiave pubblica. Kute può mostrare i saldi e ricevere fondi mentre le chiavi restano sul dispositivo.';

  @override
  String get walletsInvalidKeyHint =>
      'Non sembra ancora una chiave pubblica valida';

  @override
  String get walletsInvalidAddressHint =>
      'Non sembra ancora un indirizzo Bitcoin valido';

  @override
  String get walletsOtherWaysToImport => 'Altri modi per importare';

  @override
  String get walletsFixTurnOnJadeUnlockPin =>
      'Accendi il Jade e sbloccalo con il PIN.';

  @override
  String get walletsFixBluetoothOnBothDevices =>
      'Assicurati che il Bluetooth sia attivo su entrambi i dispositivi.';

  @override
  String get walletsFixKeepJadeClose => 'Tieni il Jade vicino al telefono.';

  @override
  String get walletsFixCloseLedgerLive =>
      'Chiudi Ledger Live su computer e telefono.';

  @override
  String get walletsFixUnlockLedgerOpenBitcoinApp =>
      'Sblocca il Ledger e apri l\'app Bitcoin.';

  @override
  String get walletsTryAgain => 'Riprova';

  @override
  String get walletsSupportedModels => 'Modelli supportati';

  @override
  String walletsExportWalletToFile(String device) {
    return 'Sul tuo $device, esporta il wallet in un file (scheda SD o memoria).';
  }

  @override
  String get walletsTapToImportFile => 'Tocca qui sotto per importare il file.';

  @override
  String get walletsTrackedAddress => 'Indirizzo monitorato';

  @override
  String get walletsNoRecoveryPhraseStored =>
      'Nessuna frase di recupero salvata per questo wallet.';

  @override
  String get walletsNoAddressStored =>
      'Nessun indirizzo salvato per questo wallet.';

  @override
  String get walletsSafeToShareViewOnly =>
      'Puoi condividerlo in sicurezza. Chi lo ha può vedere saldo e cronologia di questo wallet, ma non può spendere.';

  @override
  String get walletsNoXpubStored => 'Nessuno xpub salvato per questo wallet.';

  @override
  String get walletsXpubSafeToShare =>
      'Puoi condividerlo con app in sola lettura. Non dà accesso alla spesa.';

  @override
  String get accountName => 'Nome del conto';

  @override
  String get walletsCheckingYourDevice => 'Verifica del dispositivo…';

  @override
  String get walletsNotAvailableOnDevice =>
      'Non disponibile su questo dispositivo.';

  @override
  String get walletsNoRecoveryPhraseToManage =>
      'Nessuna frase di recupero da gestire.';

  @override
  String get walletsWriteDown12WordsInstead =>
      'Scriverai invece una frase di recupero di 12 parole.';

  @override
  String get walletsShown12WordsWarning =>
      'Ti verrà mostrata una frase di recupero di 12 parole. Chiunque la possieda può accedere al tuo wallet. Scrivila in un posto sicuro.';

  @override
  String walletsShareCodeEarnDescription(String rate) {
    return 'Condividi il tuo codice e guadagna fino al $rate di ciò che Kute guadagna dagli amici che inviti.';
  }

  @override
  String get walletsShareCodeEarnDescriptionNoRate =>
      'Condividi il tuo codice e guadagna una parte di ciò che Kute guadagna dagli amici che inviti.';

  @override
  String walletsShareTextWithLink(String link, String discount) {
    return 'Uso Kute. Iscriviti con il mio link e avrai $discount di sconto sulle commissioni Kute: $link';
  }

  @override
  String walletsShareTextWithLinkNoDiscount(String link) {
    return 'Uso Kute. Iscriviti con il mio link: $link';
  }

  @override
  String walletsShareTextWithCodeNoDiscount(String code) {
    return 'Uso Kute. Iscriviti con il mio codice $code.';
  }

  @override
  String walletsShareTextWithCode(String code, String discount) {
    return 'Uso Kute. Iscriviti con il mio codice $code e avrai $discount di sconto sulle commissioni Kute.';
  }

  @override
  String walletsConfirmFriendInvite(String discount) {
    return 'Conferma l\'invito del tuo amico per avere $discount di sconto sulle commissioni Kute.';
  }

  @override
  String get walletsConfirmFriendInviteNoDiscount =>
      'Conferma l\'invito del tuo amico.';

  @override
  String walletsEnterFriendCodeDescription(String discount) {
    return 'Se un amico ti ha invitato, inserisci il suo codice per avere $discount di sconto sulle commissioni Kute.';
  }

  @override
  String get walletsEnterFriendCodeDescriptionNoDiscount =>
      'Se un amico ti ha invitato, inserisci il suo codice.';

  @override
  String get accountInviteFriendsEarnShare =>
      'Invita amici e guadagna una parte di ciò che Kute guadagna da loro.';

  @override
  String get accountCouldntLoadEarnData =>
      'Impossibile caricare i dati dei Guadagni';

  @override
  String get accountTryAgain => 'Riprova';

  @override
  String get accountCopyLink => 'Copia link';

  @override
  String get accountLinkCopied => 'Link copiato';

  @override
  String get accountCodeCopied => 'Codice copiato';

  @override
  String accountShareTextWithLink(String link, String discount) {
    return 'Uso Kute. Iscriviti con il mio link e avrai $discount di sconto sulle commissioni Kute: $link';
  }

  @override
  String accountShareTextWithCode(String code, String discount) {
    return 'Uso Kute. Iscriviti con il mio codice $code e avrai $discount di sconto sulle commissioni Kute.';
  }

  @override
  String get accountPendingPayout => 'Pagamento in sospeso';

  @override
  String get accountPaidToDate => 'Pagato finora';

  @override
  String get accountEarnings => 'Guadagni';

  @override
  String get accountNotEnoughDataYet => 'Dati ancora insufficienti';

  @override
  String accountDaysAbbrev(int days) {
    return '$days g';
  }

  @override
  String accountRuleEarningsStep(String rate, int count) {
    return '$rate con $count amici';
  }

  @override
  String accountRuleFriendDiscount(String discount) {
    return 'Gli amici hanno $discount di sconto sulle commissioni Kute finché restano con te.';
  }

  @override
  String referralHeroTitle(String rate) {
    return 'Guadagna il $rate delle commissioni dei tuoi amici';
  }

  @override
  String referralHeroLine(String discount) {
    return 'Loro hanno il $discount di sconto sulle commissioni Kute';
  }

  @override
  String get referralShareInvite => 'Condividi invito';

  @override
  String get referralFriendsJoined => 'Amici iscritti';

  @override
  String get referralYourRate => 'La tua percentuale';

  @override
  String get referralTopRate => 'Hai la percentuale massima';

  @override
  String referralTierFriends(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count amici',
      one: '1 amico',
    );
    return '$_temp0';
  }

  @override
  String get referralStepShare => 'Condividi il tuo link';

  @override
  String get referralStepShareLine => 'Invia il tuo link o codice agli amici.';

  @override
  String get referralStepJoin => 'Si iscrivono e fanno trading';

  @override
  String referralStepEarn(String rate) {
    return 'Guadagni il $rate delle loro commissioni';
  }

  @override
  String get accountPayments => 'Pagamenti';

  @override
  String get accountYourFriends => 'I tuoi amici';

  @override
  String accountUserNumber(int number) {
    return 'Utente #$number';
  }

  @override
  String get accountGotAFriendsCode => 'Hai il codice di un amico?';

  @override
  String accountEnterFriendCode(String discount) {
    return 'Inseriscilo per dare credito al tuo amico e avere $discount di sconto sulle commissioni Kute.';
  }

  @override
  String get accountEnterFriendCodeNoDiscount =>
      'Inseriscilo per dare credito al tuo amico.';

  @override
  String get accountCodeHint => 'CODICE';

  @override
  String get accountApplyCode => 'Applica codice';

  @override
  String accountCodeApplied(String discount) {
    return 'Codice applicato. Ora hai $discount di sconto sulle commissioni Kute.';
  }

  @override
  String get accountCodeAppliedNoDiscount => 'Codice applicato.';

  @override
  String get accountCodeDoesntExist => 'Questo codice non esiste.';

  @override
  String get accountFriendCodeAlreadySet =>
      'Hai già impostato un codice amico.';

  @override
  String get accountCodeEntryClosed =>
      'L\'inserimento del codice si chiude dopo 7 giorni.';

  @override
  String get accountCantUseOwnCode => 'Non puoi usare il tuo codice.';

  @override
  String get accountSomethingWentWrong => 'Qualcosa è andato storto. Riprova.';

  @override
  String get accountFollowSystemTheme => 'Segui il tema di sistema';

  @override
  String get accountThemeMatchesDevice => 'Il tema segue il tuo dispositivo';

  @override
  String get accountPreparingExport => 'Preparazione dell\'esportazione...';

  @override
  String accountLoadingWallet(String walletName) {
    return 'Caricamento di $walletName...';
  }

  @override
  String accountWalletNumber(int number) {
    return 'Wallet $number';
  }

  @override
  String get accountSats => 'Sats';

  @override
  String accountCouldntReachNode(String input) {
    return 'Impossibile raggiungere $input. Controlla host e porta, oppure scegli un server predefinito.';
  }

  @override
  String get accountWallet => 'Wallet';

  @override
  String get accountHardwareWallets => 'Hardware wallet';

  @override
  String get accountWatchOnly => 'Sola lettura';

  @override
  String get accountOpenPositions => 'Posizioni aperte';

  @override
  String get accountSpendableBalance => 'Saldo spendibile';

  @override
  String get betCouldNotLoadTopic =>
      'Impossibile caricare questo argomento. Trascina in basso per riprovare.';

  @override
  String get betNoOpenMarketsInTopic =>
      'Al momento non ci sono mercati aperti in questo argomento.';

  @override
  String betMinimumBetIs(String amount) {
    return 'Il minimo è $amount.';
  }

  @override
  String get betOrderTypeSpot => 'Spot';

  @override
  String get betOrderTypeLimit => 'Limite';

  @override
  String get betLimitPrice => 'Prezzo limite';

  @override
  String betMarketPrice(String price) {
    return 'Mercato $price';
  }

  @override
  String get betLimitRestsOnBook =>
      'Può essere eseguito subito al tuo prezzo o a uno migliore. Le quote non eseguite restano in Ordini aperti finché non vengono eseguite o annullate.';

  @override
  String betPlaceLimitCta(String price, String amount) {
    return 'Piazza $amount con limite a $price';
  }

  @override
  String betPredictSide(String side, String amount) {
    return 'Piazza $amount su $side';
  }

  @override
  String betPredictAmount(String amount) {
    return 'Piazza $amount';
  }

  @override
  String get betPredictionPlaced => 'Previsione piazzata';

  @override
  String get betCouldNotPlacePrediction => 'Impossibile piazzare la previsione';

  @override
  String get betFundsSafeRetryOrClose =>
      'I tuoi fondi sono al sicuro. Riprova o chiudi. Non c\'è nulla di bloccato.';

  @override
  String get betPlacingOrder => 'Invio dell\'ordine';

  @override
  String get betSendingBitcoin => 'Invio di bitcoin';

  @override
  String get betContactingPolymarket => 'Contatto con Polymarket';

  @override
  String get betSwitchToSpendingWallet => 'Passa al tuo wallet di spesa';

  @override
  String get betAddSpendingWallet => 'Aggiungi un wallet di spesa';

  @override
  String get betSigningOnlyCantPlaceOrders =>
      'Le previsioni si piazzano dal tuo wallet di spesa. Il conto attuale può solo firmare e non può inviare ordini.';

  @override
  String get betNeedSpendingWallet =>
      'Ti serve un wallet di spesa per piazzare previsioni. I conti hardware, in sola lettura e monitorati non possono firmare ordini.';

  @override
  String get betSwitchWallet => 'Cambia wallet';

  @override
  String get betCreateSpendingWallet => 'Crea wallet di spesa';

  @override
  String betYesPrice(String price) {
    return 'Sì $price';
  }

  @override
  String betNoPrice(String price) {
    return 'No $price';
  }

  @override
  String get betPlacingOrderEllipsis => 'Invio dell\'ordine...';

  @override
  String get betCurrentValue => 'Valore attuale';

  @override
  String betPercentChance(String percent) {
    return '$percent% di probabilità';
  }

  @override
  String get betShares => 'Quote';

  @override
  String get betInvested => 'Investito';

  @override
  String betEndsDate(String date) {
    return 'Termina il $date';
  }

  @override
  String get betNoHistoryYet => 'Ancora nessuno storico';

  @override
  String get betClosingConditions => 'Condizioni di chiusura';

  @override
  String get betMarketCategory => 'Mercato';

  @override
  String get betLiveUpper => 'LIVE';

  @override
  String get betVersus => 'vs';

  @override
  String get betEndsIn => 'Termina tra';

  @override
  String get betYesChance => 'Probabilità del Sì';

  @override
  String get betAwaitingLiquidity => 'Non ancora aperto';

  @override
  String get betNoPricesYet => 'Ancora nessun prezzo';

  @override
  String get betTapMarketToPredict => 'Tocca un mercato per prevedere';

  @override
  String get betMarketsSuffix => 'mercati';

  @override
  String get betNo => 'No';

  @override
  String get betDraw => 'Pareggio';

  @override
  String get bet24hVolume => 'Volume 24h';

  @override
  String get betTotalVolume => 'Volume totale';

  @override
  String get betLiquidity => 'Liquidità';

  @override
  String get betMarketInfo => 'Info sul mercato';

  @override
  String get betLivestream => 'Diretta streaming';

  @override
  String get betAbout => 'Informazioni';

  @override
  String get betResolution => 'Risoluzione';

  @override
  String get betMarketCreated => 'Mercato creato';

  @override
  String get betTradingIsOpen => 'Mercato aperto';

  @override
  String get betTradingActive => 'Mercato attivo';

  @override
  String get betBuyAndSellShares => 'Compra e vendi quote';

  @override
  String get betMarketCloses => 'Chiusura del mercato';

  @override
  String get betDateTbd => 'Data da definire';

  @override
  String get betWinnersPaid => 'I vincitori ricevono \$1,00 per quota';

  @override
  String get betGroupMoneyline => 'Vincente';

  @override
  String get betGroupSpread => 'Handicap';

  @override
  String get betGroupTotals => 'Over/Under';

  @override
  String get betGroupProps => 'Altre previsioni';

  @override
  String get betGroupOther => 'Altro';

  @override
  String betLimitSellPlaced(String price) {
    return 'Vendita limite inviata a $price. Segui le quote non eseguite in Ordini aperti.';
  }

  @override
  String get betPositionSold => 'Posizione venduta';

  @override
  String get betCouldNotSell => 'Impossibile vendere';

  @override
  String get betSharesSafeRetryOrClose =>
      'Le tue quote sono al sicuro. Riprova o chiudi. Non c\'è nulla di bloccato.';

  @override
  String get betSellAt => 'Vendi a';

  @override
  String betSharesCount(String count) {
    return '$count quote';
  }

  @override
  String betAvgNowPrice(String avg, String now) {
    return 'Media $avg  ·  Ora $now';
  }

  @override
  String get betSellingEllipsis => 'Vendita...';

  @override
  String betPlaceLimitAtPrice(String price) {
    return 'Vendi a $price · limite';
  }

  @override
  String get betPlaceLimit => 'Imposta un prezzo limite';

  @override
  String get sellNow => 'Vendi ora';

  @override
  String get betPositionCleared => 'Posizione chiusa';

  @override
  String get predictDustSellError =>
      'Nessuno compra più questo esito. Vale di fatto \$0, quindi queste quote non possono essere vendute. Quando il mercato sarà risolto potrai chiudere la posizione.';

  @override
  String get betAlreadyClaimedRefreshing => 'Già riscosso. Aggiornamento…';

  @override
  String get betClaimNothingHeld =>
      'Già venduta o riscossa. Non resta nulla da riscuotere su questa previsione.';

  @override
  String betClaimResultRecording(String amount) {
    return 'Polymarket sta ancora registrando questo risultato. I tuoi $amount saranno pronti da riscuotere tra pochi minuti.';
  }

  @override
  String get betNoPayout => 'Nessun pagamento';

  @override
  String betClaimAmount(String amount) {
    return 'Riscuoti $amount';
  }

  @override
  String get betClearPosition => 'Chiudi posizione';

  @override
  String get betOpenOrders => 'Ordini aperti';

  @override
  String get betLoadingEllipsis => 'Caricamento…';

  @override
  String get betNoRestingOrders =>
      'Nessun ordine in attesa.\nGli ordini limite che invii appaiono qui.';

  @override
  String get betCouldNotCancel => 'Impossibile annullare. Riprova.';

  @override
  String get betBuyUpper => 'COMPRA';

  @override
  String get betSellUpper => 'VENDI';

  @override
  String get betOrder => 'Ordine';

  @override
  String get betLimitPending => 'Limite · in attesa';

  @override
  String betExecutesAt(String price) {
    return 'Eseguito a $price';
  }

  @override
  String betBuysWhenPriceDrops(String price) {
    return 'Compra quando il prezzo scende a $price';
  }

  @override
  String betBuysWhenPriceReaches(String price) {
    return 'Compra quando il prezzo raggiunge $price';
  }

  @override
  String betSellsWhenPriceRises(String price) {
    return 'Vende quando il prezzo sale a $price';
  }

  @override
  String betSellsWhenPriceReaches(String price) {
    return 'Vende quando il prezzo raggiunge $price';
  }

  @override
  String betBuySharesCost(String count, String cost) {
    return 'Compra $count quote · $cost';
  }

  @override
  String betSellSharesCost(String count, String cost) {
    return 'Vendi $count quote · $cost';
  }

  @override
  String betPercentFilled(String percent) {
    return '$percent% eseguito, abbinato in parte';
  }

  @override
  String get betRestingBuyNote =>
      'In attesa nel book. Non apparirà nelle tue posizioni finché non viene eseguito.';

  @override
  String get betRestingSellNote =>
      'In attesa nel book. Le tue quote restano bloccate finché non viene eseguito.';

  @override
  String get betRoutingToBitcoinWallet => 'Invio al tuo wallet Bitcoin…';

  @override
  String betEndsCountdown(String time) {
    return 'TERMINA $time';
  }

  @override
  String get depositToPickerTitle => 'Deposita su';

  @override
  String get depositPickHowYouWantToPay => 'Scegli come vuoi pagare.';

  @override
  String get homeNavConversionStarted => 'Conversione avviata';

  @override
  String get sendBitcoinLightningOrSparkAddressHint =>
      'Indirizzo Bitcoin, Lightning o Spark';

  @override
  String get sendAutoSwapFromBitcoin => 'Dal tuo Bitcoin';

  @override
  String get sendAddressNotIdentified => 'Indirizzo non riconosciuto';

  @override
  String get sendChooseANetworkFromTheSheetToContinue =>
      'Scegli una rete dal pannello per continuare';

  @override
  String get sendOtherCrypto => 'Altre crypto';

  @override
  String sendFeeTimeTotal(String time, String total) {
    return '$time  ·  ₿$total';
  }

  @override
  String get sendWhereShouldTheMoneyLand => 'Dove devono arrivare i soldi?';

  @override
  String get sendWalletChangedMidPrepare =>
      'Il wallet è cambiato durante la preparazione. Tocca Riprova per ricreare la transazione con il wallet attuale.';

  @override
  String get sendAmountBelowNetworkMinimumOnChain =>
      'Questo importo è sotto il minimo della rete per una transazione on-chain. Prova un importo maggiore o scegli una commissione più bassa.';

  @override
  String get sendNotEnoughBalanceCoverFee =>
      'Saldo insufficiente per coprire importo e commissione di rete. Riduci l\'importo o tocca 100% per inviare tutto.';

  @override
  String get sendFeeChangedTryAgain =>
      'La commissione di rete è cambiata dopo la tua verifica. Nulla è uscito dal tuo wallet. Riprova per vedere il nuovo importo.';

  @override
  String get sendTheDestinationAddressIsInvalid =>
      'L\'indirizzo di destinazione non è valido.';

  @override
  String get sendWalletCantSignLightningDestinationPicker =>
      'Questo wallet invia Bitcoin on-chain. Passa al wallet di spesa per pagare con Lightning.';

  @override
  String get sendFromPickerTitle => 'Invia da';

  @override
  String get sendHowMuchBitcoin => 'Quanti Bitcoin?';

  @override
  String get sendHowMuch => 'Quanto?';

  @override
  String get sendWhereShouldItLand => 'Dove deve arrivare?';

  @override
  String get sendReview => 'Riepilogo';

  @override
  String get sendConfirmTheDetails => 'Conferma i dettagli.';

  @override
  String get sendSign => 'Firma';

  @override
  String get sendSignTheTransactionOnYourDevice =>
      'Firma la transazione sul dispositivo.';

  @override
  String get sendCalculatingEllipsis => 'Calcolo…';

  @override
  String sendLiveQuoteProvider(String provider) {
    return 'Quotazione in tempo reale · $provider';
  }

  @override
  String sendLiveQuoteProviderWithFee(String provider, String fee) {
    return 'Quotazione in tempo reale · $provider · commissione $fee';
  }

  @override
  String sendAvailableBalanceSubtitle(String balance) {
    return 'Disponibile · $balance';
  }

  @override
  String get sendEstimatedTime => 'Tempo stimato';

  @override
  String get sendNetworkSpeed => 'Velocità della rete';

  @override
  String sendNeedHaveBalance(String needed, String available) {
    return 'Servono ₿$needed · hai ₿$available';
  }

  @override
  String get sendAmountTooSmallForOnChainSend =>
      'Importo troppo basso per un invio on-chain. Aumenta l\'importo.';

  @override
  String get sendAmountBelowNetworkMinimum =>
      'L\'importo è sotto il minimo della rete. Aumenta l\'importo.';

  @override
  String get sendDestinationAddressIsInvalid =>
      'L\'indirizzo di destinazione non è valido.';

  @override
  String sendFeeSatsWithFiat(String sats, String fiat) {
    return '$sats sats · $fiat';
  }

  @override
  String get sendRoutingFee => 'Commissione di instradamento';

  @override
  String get sendPaymentRequestOnlySupportsLightning =>
      'Questa richiesta di pagamento supporta solo Lightning. Passa a un wallet compatibile con Lightning per pagare.';

  @override
  String get sendPasteBitcoinAddress => 'Incolla un indirizzo Bitcoin';

  @override
  String get sendPasteAddressOrLightning => 'Incolla indirizzo o @lightning';

  @override
  String get sendWalletCantSignLightningOtherNetwork =>
      'Questo wallet invia Bitcoin on-chain. Passa al wallet di spesa per pagare con Lightning.';

  @override
  String get sendSendingEllipsis => 'Invio…';

  @override
  String get sendFundsLeaveYourWalletImmediately =>
      'I fondi escono subito dal tuo wallet';

  @override
  String get sendBuildingUnsignedTransaction =>
      'Creazione della transazione non firmata…';

  @override
  String get sendCouldntPrepareTheTransaction =>
      'Impossibile preparare la transazione';

  @override
  String get sendUnknownError => 'Errore sconosciuto';

  @override
  String get sendSendFailed => 'Invio non riuscito';

  @override
  String get sendReadyToSend => 'Pronto per l\'invio';

  @override
  String get sendSteps => 'Passaggi';

  @override
  String get sendProgress => 'Avanzamento';

  @override
  String get sendDontCloseTheAppWhileThisFinishes =>
      'Non chiudere l\'app finché non termina.';

  @override
  String get activityTracked => 'Monitorati';

  @override
  String get activitySignerDevices => 'Dispositivi di firma';

  @override
  String get activityNoAccountsMatchAction =>
      'Nessun conto corrisponde a questa azione.';

  @override
  String get activityUtxos => 'Monete';

  @override
  String get activityBitcoinWaiting => 'Bitcoin in attesa';

  @override
  String get activityTapToAddToWallet => 'Tocca per aggiungere al wallet';

  @override
  String get activityDepositWaiting => 'Deposito in attesa';

  @override
  String get activityTapToAddToBalance => 'Tocca per aggiungerlo al saldo';

  @override
  String get activityAddingToBalance => 'In aggiunta al saldo…';

  @override
  String depositStatusConfirming(String current) {
    return 'In conferma · $current di 3';
  }

  @override
  String get depositStatusWaitingFee =>
      'In attesa di una commissione più bassa';

  @override
  String get depositStatusFailed => 'Non ancora aggiunto';

  @override
  String get depositAutoAfterConfirmations =>
      'Viene aggiunto in automatico, spesso in pochi minuti e al più tardi dopo 3 conferme. Dalla prima conferma potresti riscattarlo prima, pagando una commissione.';

  @override
  String get activityClaimNowAvailable => 'Riscattabile ora';

  @override
  String get depositReasonFeeHigh =>
      'La commissione per aggiungerlo adesso è insolitamente alta. Viene aggiunto automaticamente quando scende, oppure puoi riscuoterlo ora.';

  @override
  String get depositReasonFailed =>
      'Non è stato ancora possibile aggiungerlo. Riprova.';

  @override
  String depositClaimNowFee(String fee) {
    return 'Riscuoti ora · commissione $fee';
  }

  @override
  String get depositFeeToClaimNow => 'Commissione per riscuotere ora';

  @override
  String get depositWaitForLowerFee => 'Aspetta una commissione più bassa';

  @override
  String depositHomeWaiting(String amount) {
    return '$amount è in attesa di essere aggiunto al saldo';
  }

  @override
  String stepUpReasonClaimDeposit(String fee) {
    return 'Conferma una commissione fino a $fee';
  }

  @override
  String get depositClaimFailedTitle => 'Impossibile aggiungere i tuoi bitcoin';

  @override
  String get activityAddToWallet => 'Aggiungi al wallet';

  @override
  String get activityArriving => 'In arrivo';

  @override
  String activityConfirmationsOfThree(String current) {
    return '$current di 3 conferme';
  }

  @override
  String activityReadyAfterConfirmations(String current) {
    return '$current di 3 conferme. I tuoi bitcoin sono pronti all\'uso entro la terza, spesso prima.';
  }

  @override
  String get activityFeeLimit => 'Limite commissione';

  @override
  String activityUpToAmount(String amount) {
    return 'Fino a $amount';
  }

  @override
  String get activityFeeQuotedWhenAdded => 'Calcolata quando li aggiungi';

  @override
  String get activityBitcoinAdded => 'Bitcoin aggiunti al tuo wallet';

  @override
  String get activityBitcoinAddedPending =>
      'Potrebbero servire alcuni minuti prima che compaiano nel saldo.';

  @override
  String depositAddFeeAboveLimit(String amount) {
    return 'Per aggiungere questi bitcoin serve una commissione di rete di $amount, oltre il tuo limite. Alza il limite in Avanzate e riprova.';
  }

  @override
  String get receiveMoreOptions => 'Altre opzioni';

  @override
  String get investingTrailingStop => 'Trailing stop';

  @override
  String get receiveCreateRequest => 'Crea richiesta';

  @override
  String get receiveSendUsdcOnPolygonAutoConvert =>
      'Invia USDC su Polygon. Vengono convertiti in bitcoin appena arrivano.';

  @override
  String get receiveSendUsdcOnPolygon => 'Invia USDC su Polygon.';

  @override
  String get receiveBridgedUsdcAccepted =>
      'Sono accettati anche gli USDC bridged (USDC.e).';

  @override
  String get activityChangeOutput => 'Resto';

  @override
  String get activityNetworkFee => 'Commissione di rete';

  @override
  String get activityOtherOutputs => 'Altri';

  @override
  String get activityNeedsAttention => 'Richiede attenzione';

  @override
  String get activityStatusCode => 'Codice di stato';

  @override
  String get activityNoLongerTracked => 'Non più monitorato';

  @override
  String get activityLegacyOrderNote =>
      'Kute non supporta più questo fornitore, quindi questo ordine non viene aggiornato. I dettagli mostrano l\'ultimo stato visto da Kute.';

  @override
  String get activityTrackExchange => 'Segui questo scambio';

  @override
  String get activityViewOnBlockchain => 'Vedi sulla blockchain';

  @override
  String get searchIdlePrompt => 'Cerca transazioni, Previsioni e Investire';

  @override
  String get searchInvestingMarket => 'Mercato di Investire';

  @override
  String get searchCryptoMarkets => 'Mercati crypto';

  @override
  String get activitySender => 'Mittente';

  @override
  String get depositAddFailed =>
      'Impossibile aggiungere questi bitcoin al tuo wallet. Riprova.';

  @override
  String get receiveRequestFailed =>
      'Impossibile creare la richiesta di pagamento. Riprova.';

  @override
  String get receiveDepositAddressFailed =>
      'Impossibile creare un indirizzo di deposito. Riprova.';

  @override
  String get receiveOtherCoinsSpendingOnly =>
      'Le altre monete possono arrivare solo nel wallet di spesa. Passa a quello e riprova.';

  @override
  String get receiveCoinNetworkUnavailable =>
      'Questa moneta e questa rete non sono ancora disponibili per i depositi. Scegline un\'altra.';

  @override
  String get activityStables => 'Stablecoin';

  @override
  String get activityBitcoinWallet => 'Wallet Bitcoin';

  @override
  String get activityNoBalancesYet => 'Ancora nessun saldo';

  @override
  String activityUtxoCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count monete',
      one: '1 moneta',
    );
    return '$_temp0';
  }

  @override
  String get activityLiveLine => 'linea live';

  @override
  String get activityToday => 'Oggi';

  @override
  String get activityYesterday => 'Ieri';

  @override
  String activityRowBought(String name) {
    return 'Acquistato · $name';
  }

  @override
  String activityRowSold(String name) {
    return 'Venduto · $name';
  }

  @override
  String activityRowWon(String name) {
    return 'Vinta · $name';
  }

  @override
  String activityRowLost(String name) {
    return 'Persa · $name';
  }

  @override
  String activityRowPrediction(String name) {
    return 'Previsione · $name';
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
    return 'Ridotto · $coin';
  }

  @override
  String activityRowLiquidated(String coin) {
    return 'Liquidato · $coin';
  }

  @override
  String activityRowTo(String name) {
    return 'verso $name';
  }

  @override
  String activityRowFrom(String name) {
    return 'da $name';
  }

  @override
  String get activityRowDeposit => 'Deposito';

  @override
  String get activityRowWithdraw => 'Prelievo';

  @override
  String get activityNoTransactionsYet => 'Ancora nessuna transazione';

  @override
  String get activityDollar => 'Dollaro';

  @override
  String get activityBlock => 'Blocco';

  @override
  String get activityTxHash => 'Hash della transazione';

  @override
  String get activityOnChain => 'On-chain';

  @override
  String get activityAwaitingDeposit => 'In attesa del deposito';

  @override
  String get activityDepositReceived => 'Deposito ricevuto';

  @override
  String get activityApproved => 'Approvato';

  @override
  String get activityProcessingEllipsis => 'Elaborazione…';

  @override
  String get usdAccountTab => 'Dollari';

  @override
  String activityFromAmount(String amount) {
    return 'da $amount';
  }

  @override
  String get activityUnclaimed => 'Non riscosso';

  @override
  String activitySwapLegs(String from, String to) {
    return '$from → $to';
  }

  @override
  String get activityYourWallet => 'Il tuo wallet';

  @override
  String get activityReference => 'Riferimento';

  @override
  String get activityDepositNetwork => 'Rete di deposito';

  @override
  String get activityReceiveNetwork => 'Rete di ricezione';

  @override
  String get activityWithdrawalAddress => 'Indirizzo di prelievo';

  @override
  String get activityExchangeId => 'ID scambio';

  @override
  String get activityInvoicePaidByCashApp => 'Fattura pagata con Cash App';

  @override
  String get activityDeliveredTo => 'Consegnato a';

  @override
  String get activityRefundAddress => 'Indirizzo di rimborso';

  @override
  String get predictionsCryptoMarkets => 'Mercati crypto';

  @override
  String get activitySettling => 'In regolamento';

  @override
  String get activitySettled => 'Regolata';

  @override
  String activityAmountProfit(String amount) {
    return '$amount di profitto';
  }

  @override
  String activityAmountLoss(String amount) {
    return '$amount di perdita';
  }

  @override
  String get activitySharesLowercase => 'quote';

  @override
  String get activityTrade => 'Operazione';

  @override
  String get activityOutcome => 'Esito';

  @override
  String get activityBacked => 'Previsto';

  @override
  String get activityProfit => 'Profitto';

  @override
  String get activityLoss => 'Perdita';

  @override
  String get activityValueThen => 'Valore allora';

  @override
  String get activityChangeSince => 'Variazione da allora';

  @override
  String get activityNerdData => 'Dati tecnici';

  @override
  String activityInputIndex(String index) {
    return 'Input #$index';
  }

  @override
  String activityOutputIndex(String index) {
    return 'Output #$index';
  }

  @override
  String get activityOnChainDeposit => 'Deposito on-chain';

  @override
  String get predictOrderBookUnavailable => 'Book degli ordini non disponibile';

  @override
  String predictTradeYes(String price) {
    return 'Scegli Sì $price';
  }

  @override
  String predictTradeNo(String price) {
    return 'Scegli No $price';
  }

  @override
  String get predictInfoTab => 'Info';

  @override
  String get predictNewsTab => 'Notizie';

  @override
  String get predictEndDate => 'Data di fine';

  @override
  String get predictTbd => 'Da definire';

  @override
  String get predictPayoutPerShare => '\$1,00 / quota';

  @override
  String get predictJustNow => 'proprio ora';

  @override
  String predictMinutesAgoShort(String minutes) {
    return '$minutes min fa';
  }

  @override
  String predictHoursAgoShort(String hours) {
    return '$hours h fa';
  }

  @override
  String predictDaysAgoShort(String days) {
    return '$days g fa';
  }

  @override
  String get predictNoCommentsYet => 'Ancora nessun commento';

  @override
  String get predictAnonymousUser => 'Anonimo';

  @override
  String get betPlacedJustNow => 'piazzata proprio ora';

  @override
  String betPlacedMinutesAgo(int minutes) {
    return 'piazzata $minutes min fa';
  }

  @override
  String betPlacedHoursAgo(int hours) {
    return 'piazzata $hours h fa';
  }

  @override
  String betPlacedDaysAgo(int days) {
    return 'piazzata $days g fa';
  }

  @override
  String get polyChartBought => 'Acquistato';

  @override
  String polyChartChangePast(String change, String span) {
    return '$change in $span';
  }

  @override
  String get betTbd => 'Da definire';

  @override
  String get betClosed => 'Chiuso';

  @override
  String get betNow => 'Ora';

  @override
  String get homeNavPredictionsWalletNotReadyYet =>
      'Il wallet Previsioni non è ancora pronto. Riprova tra poco.';

  @override
  String get homeNavPredictionsBalance => 'Saldo Previsioni';

  @override
  String get homeNavMasterFingerprint => 'Impronta master';

  @override
  String get homeNavPasteYourHardwareWalletFingerprint =>
      'Incolla l\'impronta di 8 caratteri del tuo hardware wallet. La trovi nelle impostazioni del dispositivo o nel menu identità.';

  @override
  String get homeNavDerivationPath => 'Percorso di derivazione';

  @override
  String get homeNavEnter8HexCharacters => 'Inserisci 8 caratteri esadecimali';

  @override
  String get homeNavMustBeExactly8HexCharacters =>
      'Devono essere esattamente 8 caratteri esadecimali (0-9, a-f)';

  @override
  String get homeNavBankAccount => 'Conto bancario';

  @override
  String get homeNavPredictionsUnavailableHere =>
      'Previsioni non disponibili qui';

  @override
  String get hwScanningForDevices => 'Ricerca dei dispositivi...';

  @override
  String get hwNoDevicesFound => 'Nessun dispositivo trovato';

  @override
  String hwDevicesFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dispositivi trovati',
      one: '1 dispositivo trovato',
    );
    return '$_temp0';
  }

  @override
  String hwLookingForDevices(String brand) {
    return 'Ricerca dei dispositivi $brand...';
  }

  @override
  String hwNoBrandDevicesFound(String brand) {
    return 'Nessun dispositivo $brand trovato';
  }

  @override
  String get hwMakeSureJadeOn =>
      'Assicurati che il Jade sia acceso e con il Bluetooth attivo.';

  @override
  String get hwMakeSureLedgerUnlocked =>
      'Assicurati che il Ledger sia sbloccato e con il Bluetooth attivo.';

  @override
  String get hwJadeDevice => 'Dispositivo Jade';

  @override
  String get hwLedgerDevice => 'Dispositivo Ledger';

  @override
  String get hwUsb => 'USB';

  @override
  String get qrModeAnimated => 'Animato';

  @override
  String get qrModeStatic => 'Statico';

  @override
  String get qrSingleCode => 'Codice QR singolo';

  @override
  String qrDensityBytes(int bytes) {
    return 'Densità: $bytes byte';
  }

  @override
  String qrFrameCount(int count) {
    return '$count codici QR';
  }

  @override
  String get milestones => 'Traguardi';

  @override
  String get milestoneFirstSatTitle => 'Il tuo primo sat';

  @override
  String get milestoneFirstSatSubtitle => 'Hai ricevuto i tuoi primi bitcoin.';

  @override
  String get milestoneHundredKSatsTitle => '100k sats';

  @override
  String get milestoneHundredKSatsSubtitle =>
      'Il tuo saldo ha superato 100.000 sats.';

  @override
  String get milestoneOneMSatsTitle => '1M sats';

  @override
  String get milestoneOneMSatsSubtitle =>
      'Il tuo saldo ha superato 1.000.000 sats.';

  @override
  String get milestoneFirstLightningTitle => 'Primo pagamento Lightning';

  @override
  String get milestoneFirstLightningSubtitle =>
      'Hai pagato con Lightning per la prima volta.';

  @override
  String get milestoneFirstSavingsDepositTitle => 'Primo deposito di risparmio';

  @override
  String get milestoneFirstSavingsDepositSubtitle =>
      'Hai fatto il tuo primo deposito di risparmio.';

  @override
  String get milestoneFirstPredictionTitle => 'Prima previsione';

  @override
  String get milestoneFirstPredictionSubtitle =>
      'Hai fatto la tua prima previsione.';

  @override
  String get milestoneFirstWinTitle => 'Prima previsione vinta';

  @override
  String get milestoneFirstWinSubtitle => 'La tua prima previsione ha pagato.';

  @override
  String get accountYourCode => 'Il tuo codice';

  @override
  String get revealYourRecoveryPhrase => 'Mostra la frase di recupero';

  @override
  String get recoveryPhraseTitle => 'Frase di recupero';

  @override
  String get writeTheseDown => 'Scrivile';

  @override
  String wordsInOrderWarning(int count) {
    return '$count parole in ordine. Chi le possiede controlla il tuo wallet.';
  }

  @override
  String get iHaveWrittenDownMyRecoveryPhrase =>
      'Ho scritto la mia frase di recupero.';

  @override
  String get selectWallet => 'Seleziona wallet';

  @override
  String get couldNotLoadRecoveryPhrase =>
      'Impossibile caricare la frase di recupero.';

  @override
  String get settingsSupportAndFeedback => 'Supporto e feedback';

  @override
  String get settingsRateTheApp => 'Valuta l\'app';

  @override
  String get settingsLeaveAReview => 'Lascia una recensione';

  @override
  String get getHelpFromKuteTeam => 'Ricevi aiuto dal team Kute';

  @override
  String get settingsUnlockWithFaceIdOrTouchId =>
      'Sblocca con Face ID o Touch ID';

  @override
  String get settingsShareUsageAnalytics => 'Condividi dati di utilizzo';

  @override
  String get settingsShareUsageAnalyticsSubtitle =>
      'Aiuta a migliorare Kute con dati su come usi l\'app';

  @override
  String get settingsPickLightOrDarkBelow => 'Scegli chiaro o scuro qui sotto';

  @override
  String get settingsReferralProgram => 'Programma inviti';

  @override
  String get hubReferrals => 'Inviti';

  @override
  String get hubReferralsSubtitle => 'Invita amici';

  @override
  String get hubSupportSubtitle => 'Ricevi aiuto';

  @override
  String get hubSettingsSubtitle => 'Sicurezza e altro';

  @override
  String get settingsEarnAShareOfFees =>
      'Guadagna una parte di ciò che Kute guadagna dai tuoi amici';

  @override
  String get settingsExportTransactions => 'Esporta transazioni';

  @override
  String get settingsGeneratingReport => 'Creazione del report';

  @override
  String get settingsDone => 'Fatto';

  @override
  String get autoLock => 'Blocco automatico';

  @override
  String get autoLockImmediately => 'Subito';

  @override
  String get autoLockAfterOneMinute => 'Dopo 1 minuto';

  @override
  String get autoLockAfterFiveMinutes => 'Dopo 5 minuti';

  @override
  String get changePinEnterCurrent => 'Inserisci il PIN attuale';

  @override
  String get changePinCreateNew => 'Crea un PIN di 6 cifre';

  @override
  String get changePinConfirmNew => 'Conferma il PIN di 6 cifre';

  @override
  String get settingsCustomElectrumNode => 'Server Bitcoin personalizzato';

  @override
  String get maximumClaimFee => 'Commissione massima di riscossione';

  @override
  String get maximumClaimFeeExplanation =>
      'Imposta il costo massimo che accetti per questa riscossione, in sats. È un limite di commissione, non una velocità di conferma. Se la commissione richiesta è più alta, la riscossione si interrompe.';

  @override
  String get depositActionWalletChanged =>
      'Il wallet è cambiato. Riapri il deposito per continuare.';

  @override
  String get depositActionBusy =>
      'Per questo deposito c\'è già un\'azione in corso.';

  @override
  String get depositActionWalletUnavailable =>
      'Il wallet non è pronto. Sblocca l\'app, attendi un momento e riprova.';

  @override
  String get depositActionInvalidDeposit =>
      'Impossibile leggere questo deposito. Aggiorna e riprova.';

  @override
  String get depositActionImmature =>
      'Questo deposito è ancora in attesa di conferme.';

  @override
  String get depositActionRefundInProgress =>
      'Per questo deposito c\'è già un rimborso in corso.';

  @override
  String get depositActionInvalidFee =>
      'La commissione massima di riscossione deve essere maggiore di zero e minore del deposito.';

  @override
  String get depositAlreadyReceived =>
      'Questo deposito è già stato ricevuto. Aggiornamento del saldo.';

  @override
  String get depositNoLongerPending =>
      'Questo deposito non è più in attesa. Aggiornamento dello stato.';

  @override
  String claimFeeLastQuote(String sats) {
    return 'Suggerita in base all\'ultimo preventivo di $sats sats, più un margine.';
  }

  @override
  String claimFeeQuoteExceedsDeposit(String sats) {
    return 'L\'ultimo preventivo di riscossione era di $sats sats, che consumerebbe tutto il deposito. Puoi attendere commissioni più basse o rimborsarlo.';
  }

  @override
  String get depositClaimStatusUnknown =>
      'La riscossione potrebbe essere stata inviata. Verifica dello stato del deposito.';

  @override
  String get confirmationBitcoinSent => 'Bitcoin inviati';

  @override
  String confirmationSentToRecipient(String recipient) {
    return 'A $recipient';
  }

  @override
  String get confirmationWalletBackedUp => 'Backup del wallet completato';

  @override
  String get confirmationPinUpdated => 'PIN aggiornato';

  @override
  String get confirmationWalletRecovered => 'Wallet recuperato';

  @override
  String confirmationSentToWallet(String walletName) {
    return 'Inviato a $walletName';
  }

  @override
  String confirmationMovedToWallet(String walletName) {
    return 'Spostato in $walletName';
  }

  @override
  String confirmationSwappedToWallet(String walletName) {
    return 'Scambiato in $walletName';
  }

  @override
  String get confirmationOrderFilled => 'Ordine eseguito';

  @override
  String get confirmationWinningsClaimed => 'Vincite riscosse';

  @override
  String get guardQuoteRejected =>
      'Non siamo riusciti a verificare questo trasferimento, quindi non è stato inviato nulla. Riprova.';

  @override
  String get guardAmountTooSmall =>
      'Questo trasferimento perderebbe troppo in commissioni, quindi non è stato inviato nulla. Prova un importo maggiore.';

  @override
  String get guardQuoteExpired =>
      'Questo prezzo è scaduto. Controlla l\'importo aggiornato e conferma di nuovo.';

  @override
  String get guardDepositTermsRejected =>
      'I depositi in Investire non sono disponibili ora. Non è stato inviato nulla.';

  @override
  String get guardWithdrawDestinationRejected =>
      'Non è stato possibile verificare questo indirizzo di prelievo, quindi non è stato prelevato nulla.';

  @override
  String get investingAccountNotReady =>
      'Il tuo conto Investire non è ancora pronto. Apri Investire una volta, poi riprova.';

  @override
  String get invalidRecipientNothingSent =>
      'Indirizzo del destinatario non valido. Non è stato inviato nulla.';

  @override
  String get walletSessionUnavailable =>
      'Non siamo riusciti a verificare il tuo wallet ora, quindi non è stato inviato nulla. Riprova tra poco.';

  @override
  String get ledgerErrorLocked =>
      'Il tuo Ledger è bloccato. Sbloccalo e riprova.';

  @override
  String ledgerErrorOpenApp(String app) {
    return 'Apri l\'app $app sul tuo Ledger e riprova.';
  }

  @override
  String ledgerErrorInstallApp(String app) {
    return 'Installa l\'app $app sul tuo Ledger con Ledger Live.';
  }

  @override
  String ledgerErrorUpdateApp(String app) {
    return 'Aggiorna l\'app $app sul tuo Ledger con Ledger Live.';
  }

  @override
  String get ledgerErrorRejected =>
      'Hai rifiutato la richiesta sul Ledger. Non è stato inviato nulla.';

  @override
  String get ledgerErrorDataRejected =>
      'Il Ledger ha rifiutato questi dati. Controlla il tipo di indirizzo del wallet o le impostazioni dell\'app sul Ledger.';

  @override
  String get ledgerErrorPayloadTooLarge =>
      'Questa richiesta è troppo grande per il tuo Ledger.';

  @override
  String get ledgerErrorDisconnected =>
      'Il Ledger si è scollegato prima dell\'approvazione. Non è stato inviato nulla.';

  @override
  String get ledgerErrorWrongDevice =>
      'Questo Ledger non corrisponde a questo conto.';

  @override
  String get ledgerErrorWrongSigner =>
      'La firma del Ledger non corrisponde a questo conto. Non è stato inviato nulla.';

  @override
  String get ledgerErrorTimeout =>
      'Il Ledger non ha risposto in tempo. Riprova.';

  @override
  String get ledgerErrorBusy =>
      'Il Ledger sta ancora gestendo un\'altra richiesta. Completala prima.';

  @override
  String get ledgerErrorPermission =>
      'Consenti l\'accesso Bluetooth a Kute nelle Impostazioni per collegare il Ledger.';

  @override
  String get ledgerErrorUnknown =>
      'Qualcosa è andato storto con il Ledger. Riprova.';

  @override
  String ledgerErrorUnknownCode(String code) {
    return 'Qualcosa è andato storto con il Ledger (codice $code). Riprova.';
  }

  @override
  String get ledgerTransportLabel => 'Collega con';

  @override
  String get ledgerMakeSureUnlockedUsb =>
      'Assicurati che il Ledger sia sbloccato e collegato con un cavo USB.';

  @override
  String get ledgerVenueIconsLabel => 'Funziona con Hyperliquid e Polymarket';

  @override
  String get ledgerConnectTitle => 'Collega Ledger';

  @override
  String get ledgerTabBitcoin => 'Bitcoin';

  @override
  String get ledgerTabInvesting => 'Investire';

  @override
  String get ledgerTabInvestingSemantics => 'Investire, Hyperliquid';

  @override
  String get ledgerTabPredictions => 'Previsioni';

  @override
  String get ledgerTabPredictionsSemantics => 'Previsioni, Polymarket';

  @override
  String get ledgerEnableInvestingTitle => 'Usa questo Ledger per investire';

  @override
  String get ledgerPartialLoad => 'Alcuni saldi non sono stati caricati';

  @override
  String get ledgerRetry => 'Riprova';

  @override
  String get ledgerBalanceUnavailable => 'Non disponibile';

  @override
  String get ledgerInvestCta => 'Collega il Ledger per investire';

  @override
  String get ledgerSetupTurnOnCta => 'Attiva Investire';

  @override
  String get ledgerSetupTurnedOnTitle => 'Investire attivato';

  @override
  String get ledgerSetupBodyPlain =>
      'Il tuo Ledger può custodire anche i conti Investire e Previsioni. Confermalo una volta sul dispositivo. Dopo, ogni investimento e previsione richiede lì la tua approvazione.';

  @override
  String get ledgerSetupStepCheck => 'Verifica questo Ledger';

  @override
  String get ledgerSetupStepConfirm => 'Conferma sul Ledger';

  @override
  String get ledgerEnableInvestingBodyPlain =>
      'Conferma una volta sul Ledger per vedere qui Investire e Previsioni. Ogni azione richiede comunque la tua approvazione sul dispositivo.';

  @override
  String get ledgerTurnOnInvestingFirst =>
      'Prima attiva Investire per questo Ledger.';

  @override
  String get ledgerTransferSubtitlePlain =>
      'Sposta denaro tra la liquidità e il saldo investimenti.';

  @override
  String get ledgerTransferToInvesting => 'Al saldo investimenti';

  @override
  String get ledgerTransferToCash => 'Alla liquidità';

  @override
  String get ledgerHlCash => 'Liquidità';

  @override
  String get ledgerHlInvestingBalance => 'Saldo investimenti';

  @override
  String get ledgerActivityMergedShares => 'Quote unite';

  @override
  String get ledgerActivitySplitShares => 'Quote divise';

  @override
  String get ledgerFeeFree => 'Gratis';

  @override
  String get ledgerFeeRelayerNote =>
      'Il relayer di Kute paga la commissione di rete Polygon. Da questo importo non viene trattenuto nulla.';

  @override
  String get ledgerHowThisWorks => 'Come funziona';

  @override
  String get ledgerFundIntroLine =>
      'Approvi due volte sul Ledger. I fondi sono pronti dopo la conferma della rete, di solito entro un\'ora.';

  @override
  String get ledgerPmFundIntroLine =>
      'Approvi due volte sul Ledger ora, e un\'altra volta quando arrivano i bitcoin.';

  @override
  String get ledgerWithdrawIntroLine =>
      'Confermi sul Ledger l\'indirizzo di ricezione e il prelievo. I bitcoin arrivano dopo la conferma della rete.';

  @override
  String get ledgerWithdrawExplainSteps =>
      'Conferma sul Ledger il tuo indirizzo Bitcoin di ricezione e il prelievo. Spostare denaro dal saldo investimenti può richiedere un\'altra conferma.';

  @override
  String get ledgerFundArrivalPlain =>
      'I bitcoin arrivano sul Ledger dopo la conferma della rete.';

  @override
  String get ledgerFundExplainCashSeparate =>
      'Il denaro arriva come liquidità nel tuo conto Investire. Spostarlo nel saldo investimenti è un passaggio separato.';

  @override
  String get ledgerArrivesAfterNetwork => 'Arriva dopo la conferma della rete.';

  @override
  String get ledgerSubmitPendingPlain =>
      'Inviato. Lo stiamo ancora confermando.';

  @override
  String get ledgerFundReviewProvider => 'Fornitore';

  @override
  String get ledgerPmFundGasTitlePlain => 'Le commissioni di rete sono coperte';

  @override
  String get ledgerPmFundGasBodyPlain =>
      'Kute paga la commissione di rete per questo passaggio. La commissione di conversione è indicata nel preventivo prima che tu approvi.';

  @override
  String get ledgerPmFundSheetGasPlain =>
      'Kute paga la commissione di rete per questo passaggio.';

  @override
  String get ledgerPmWithdrawArrivalBodyPlain =>
      'I bitcoin arrivano dopo la conferma della rete. Può richiedere fino a un\'ora.';

  @override
  String get ledgerWithdrawSentPlain =>
      'Inviato. Arriva dopo la conferma della rete.';

  @override
  String ledgerFailureCodeDetail(String code) {
    return 'Codice Ledger $code';
  }

  @override
  String get ledgerAdvancedTitle => 'Avanzate';

  @override
  String get ledgerActivityEmpty => 'Ancora nessuna attività';

  @override
  String get ledgerSetupStepSave => 'Salva il conto';

  @override
  String get ledgerSetupCompareAddress =>
      'Confronta questo indirizzo con quello sullo schermo del Ledger. Approva sul dispositivo solo se coincidono.';

  @override
  String get ledgerSetupWhyBothApps =>
      'I controlli Bitcoin prima e dopo confermano che lo stesso Ledger e la stessa passphrase custodiscono entrambi i conti.';

  @override
  String get ledgerFundBalanceLabel => 'Saldo';

  @override
  String get ledgerPositionsTitle => 'Posizioni';

  @override
  String get ledgerInvestingEmpty => 'Ancora nessun investimento';

  @override
  String get ledgerSideBuy => 'Acquisto';

  @override
  String get ledgerSideSell => 'Vendita';

  @override
  String ledgerOrderSummary(String side, String size, String price) {
    return '$side $size a $price';
  }

  @override
  String get ledgerClaimCta => 'Collega il Ledger per riscuotere';

  @override
  String get ledgerSellCta => 'Collega il Ledger per vendere';

  @override
  String get ledgerPmLegacyReadOnly =>
      'Questo conto Previsioni non è ancora supportato in Kute. Puoi vederlo qui ma non puoi operarci.';

  @override
  String get ledgerPmClaimable => 'Pronto da riscuotere';

  @override
  String get polyAwaitingResult => 'Terminata · Risultato tra pochi minuti';

  @override
  String get polyAwaitingWon => 'Hai vinto';

  @override
  String get polyAwaitingLost => 'Terminata · Persa';

  @override
  String get polyAwaitingResultSoon => 'Terminata · In attesa del risultato';

  @override
  String get polyAwaitingWonSoon => 'Hai vinto';

  @override
  String polyAwaitingResultInMinutes(int minutes) {
    return 'Terminata · Risultato tra circa $minutes min';
  }

  @override
  String polyAwaitingResultInHours(int hours) {
    return 'Terminata · Risultato tra circa $hours h';
  }

  @override
  String get polyAwaitingResultUnderMinute =>
      'Terminata · Risultato tra meno di un minuto';

  @override
  String polyAwaitingWonInMinutes(int minutes) {
    return 'Hai vinto · Pronto da riscuotere tra circa $minutes min';
  }

  @override
  String polyAwaitingWonInHours(int hours) {
    return 'Hai vinto · Pronto da riscuotere tra circa $hours h';
  }

  @override
  String get polyAwaitingWonUnderMinute =>
      'Hai vinto · Pronto da riscuotere tra meno di un minuto';

  @override
  String get ledgerSetupTitle => 'Investi con il tuo Ledger';

  @override
  String get ledgerSetupTryAgainCta => 'Riprova';

  @override
  String get ledgerSetupBitcoinOnlyCta => 'Mantieni solo Bitcoin';

  @override
  String get ledgerSetupStepConnecting => 'Connessione al Ledger';

  @override
  String get ledgerSetupStepOpenBitcoinApp => 'Apri l\'app Bitcoin sul Ledger';

  @override
  String get ledgerSetupStepCheckingAccount => 'Verifica del conto';

  @override
  String get ledgerSetupStepOpenEthereumApp =>
      'Apri l\'app Ethereum sul Ledger';

  @override
  String get ledgerSetupStepApproveAddress =>
      'Controlla l\'indirizzo sul Ledger e approva';

  @override
  String get ledgerSetupStepSaving => 'Salvataggio';

  @override
  String get ledgerAppAuthReason =>
      'Conferma che sei tu per approvare con il Ledger';

  @override
  String get ledgerApprovalConnectTitle => 'Collega il tuo Ledger';

  @override
  String get ledgerApprovalConnectBody =>
      'Scegli come il Ledger si collega a questo telefono.';

  @override
  String get ledgerApprovalBluetooth => 'Bluetooth';

  @override
  String get ledgerApprovalUsb => 'Cavo USB';

  @override
  String get ledgerApprovalScanningTitle => 'Ricerca del tuo Ledger';

  @override
  String get ledgerApprovalScanningBody =>
      'Accendi il Ledger, sbloccalo e tienilo vicino al telefono.';

  @override
  String get ledgerApprovalNoDevices => 'Nessun Ledger trovato per ora';

  @override
  String get ledgerApprovalScanAgain => 'Cerca di nuovo';

  @override
  String get ledgerApprovalConnectingTitle => 'Connessione';

  @override
  String get ledgerApprovalConnectingBody =>
      'Tieni il Ledger sbloccato e vicino.';

  @override
  String get ledgerUnlockStep => 'Sblocca il tuo Ledger';

  @override
  String get ledgerUnlockStepBody =>
      'Inserisci il PIN sul Ledger, poi tocca Riprova.';

  @override
  String get ledgerOpenAppStep => 'Apri l\'app Ethereum sul Ledger';

  @override
  String get ledgerOpenAppStepBody =>
      'Conferma sul Ledger se ti chiede di aprire l\'app.';

  @override
  String get ledgerOpenAppRetryBody =>
      'Apri l\'app Ethereum sul Ledger, poi tocca Riprova.';

  @override
  String get ledgerInstallAppStep =>
      'Installa l\'app Ethereum sul Ledger con Ledger Live';

  @override
  String get ledgerUpdateAppStep =>
      'Aggiorna l\'app Ethereum sul Ledger con Ledger Live';

  @override
  String get ledgerAppStoreRetryBody => 'Quando hai finito, tocca Riprova.';

  @override
  String get ledgerCheckingAccountStep => 'Verifica del conto';

  @override
  String get ledgerCheckingAccountBody =>
      'Verifichiamo che questo Ledger corrisponda a questo conto.';

  @override
  String get ledgerReviewTitle => 'Riepilogo';

  @override
  String get ledgerReviewBody =>
      'Controlla i dettagli. Non succede nulla finché non approvi sul Ledger.';

  @override
  String get ledgerReadableNote =>
      'Il Ledger mostra questi dettagli. Verifica che coincidano prima di approvare.';

  @override
  String get ledgerOpaqueNote =>
      'Il Ledger mostra un codice, non i dettagli. Controlla i dettagli qui prima di approvare.';

  @override
  String get ledgerApproveStep => 'Approva sul Ledger';

  @override
  String get ledgerApproveStepBody =>
      'Controlla la richiesta sul Ledger e approvala lì.';

  @override
  String get ledgerSubmittingStep => 'Invio';

  @override
  String get ledgerSubmittingBody =>
      'Il Ledger ha approvato. Invio della richiesta in corso.';

  @override
  String get ledgerPendingStatus => 'Inviato. In attesa di conferma.';

  @override
  String get ledgerPendingBody =>
      'Puoi chiudere. Continuiamo a verificare e non lo inviamo mai due volte.';

  @override
  String get ledgerCheckStatus => 'Verifica stato';

  @override
  String get ledgerApprovalFailedTitle => 'Non completato';

  @override
  String get ledgerApproveAgain => 'Approva di nuovo';

  @override
  String get ledgerApprovalClose => 'Chiudi';

  @override
  String get ledgerRejectedAfterSignature =>
      'Hai rifiutato una richiesta sul Ledger. Controlla la tua attività prima di riprovare.';

  @override
  String get ledgerDisconnectedAfterSignature =>
      'Il Ledger si è scollegato dopo l\'approvazione. Controlla la tua attività prima di riprovare.';

  @override
  String get ledgerErrorCheckActivity =>
      'Qualcosa è andato storto dopo l\'approvazione del Ledger. Controlla la tua attività prima di riprovare.';

  @override
  String get ledgerErrorAppAuthDeclined =>
      'Conferma che sei tu per continuare.';

  @override
  String get ledgerErrorActionBlocked =>
      'Questa azione non è ancora disponibile per i conti Ledger.';

  @override
  String get ledgerErrorGeoBlocked =>
      'Investire è limitato nella regione in cui sembra trovarsi la tua connessione internet. Se non ti trovi lì, controlla le impostazioni VPN.';

  @override
  String get ledgerErrorTradingDisabled =>
      'Investire non è momentaneamente disponibile. Riprova più tardi.';

  @override
  String get ledgerErrorAccountUnsupported =>
      'Questo conto Previsioni non è ancora supportato in Kute.';

  @override
  String get ledgerErrorDetailsChanged =>
      'I dettagli sono cambiati. Ricontrolla prima di approvare.';

  @override
  String get ledgerErrorNonceRejected =>
      'La richiesta è scaduta prima di essere accettata. Approva di nuovo per riprovare.';

  @override
  String get ledgerErrorVenueRejected =>
      'La richiesta non è stata accettata. Nel tuo conto non è cambiato nulla.';

  @override
  String get ledgerPriceUnavailable => 'Prezzo non disponibile';

  @override
  String ledgerAvailableAmount(String amount) {
    return 'Disponibile: $amount';
  }

  @override
  String get ledgerSummaryAction => 'Azione';

  @override
  String get ledgerSummaryAmount => 'Importo';

  @override
  String get ledgerSummaryMarket => 'Mercato';

  @override
  String get ledgerSummaryOutcome => 'Esito';

  @override
  String get ledgerSummaryShares => 'Quote';

  @override
  String get ledgerSummaryMinProceeds => 'Ricevi almeno';

  @override
  String get ledgerSummaryDestination => 'Destinazione';

  @override
  String get ledgerSummaryFrom => 'Da';

  @override
  String get ledgerSummaryTo => 'A';

  @override
  String get ledgerSummarySide => 'Lato';

  @override
  String get ledgerSummarySize => 'Dimensione';

  @override
  String get ledgerSummaryLeverage => 'Leva';

  @override
  String get ledgerSummaryPriceType => 'Prezzo';

  @override
  String get ledgerSummaryLimitPrice => 'Prezzo peggiore';

  @override
  String get ledgerSummaryFeeRate => 'Commissione';

  @override
  String get ledgerSummaryBuilder => 'Destinatario della commissione';

  @override
  String get ledgerSellSlippageNote =>
      'Vende subito al miglior prezzo disponibile, al massimo il 5% sotto il bid attuale.';

  @override
  String get ledgerSellTooSmall => 'Questo importo è troppo basso per vendere.';

  @override
  String get ledgerSold => 'Venduto';

  @override
  String get ledgerClaimTitle => 'Riscuoti vincite';

  @override
  String get ledgerClaimSubtitle => 'Ogni riscossione si approva sul Ledger.';

  @override
  String get ledgerClaimOneAtATime =>
      'Le riscossioni si approvano un mercato alla volta.';

  @override
  String get ledgerClaimNotReady =>
      'Questo risultato non è ancora definitivo. Riprova più tardi.';

  @override
  String get ledgerClaimRowSubmitted => 'Inviata';

  @override
  String get ledgerClaimRowPending => 'In attesa';

  @override
  String get ledgerClaimSubmitted =>
      'Riscossione inviata. I fondi arrivano dopo la conferma della rete.';

  @override
  String get ledgerWithdrawTitle => 'Preleva in Bitcoin';

  @override
  String get ledgerWithdrawSubtitle =>
      'Invia la liquidità di Previsioni al conto Bitcoin del tuo Ledger.';

  @override
  String get ledgerWithdrawDestination => 'Il conto Bitcoin del tuo Ledger';

  @override
  String get ledgerWithdrawCta => 'Collega il Ledger per prelevare';

  @override
  String get ledgerWithdrawUnwrapFirst =>
      'Prima rendi questi fondi prelevabili. È un\'approvazione separata sul Ledger.';

  @override
  String get ledgerWithdrawUnwrapCta => 'Rendi i fondi prelevabili';

  @override
  String get ledgerWithdrawNotEnough =>
      'In questo conto non c\'è abbastanza liquidità per questo importo.';

  @override
  String get ledgerUnwrapSummary => 'Rendi i fondi prelevabili';

  @override
  String get ledgerUnwrapDone => 'I fondi sono pronti per il prelievo';

  @override
  String get ledgerTransferTitle => 'Sposta fondi';

  @override
  String get ledgerMoveCta => 'Collega il Ledger per spostare';

  @override
  String get ledgerTransferDone => 'Fondi spostati';

  @override
  String get ledgerOpaqueActionsUnavailable =>
      'Investire con un Ledger non è ancora disponibile. Il Ledger mostrerebbe un codice invece dei dettagli, quindi per ora è disattivato.';

  @override
  String get depositToTrade => 'Deposita per investire';

  @override
  String get depositToPredict => 'Deposita per prevedere';

  @override
  String slipDepositIncoming(String amount) {
    return 'Deposito in arrivo · $amount';
  }

  @override
  String get slipDepositIncomingNote =>
      'Il tuo denaro è in arrivo. Il pulsante si sblocca appena arriva.';

  @override
  String get slipOtherOrderPlacingNote =>
      'Il tuo altro ordine è ancora in fase di piazzamento. Potrai piazzare questo quando sarà completato.';

  @override
  String get betOtherPredictionPlacingNote =>
      'La tua altra previsione è ancora in fase di piazzamento. Potrai piazzare questa quando sarà completata.';

  @override
  String get slipDepositAddMore => 'Aggiungi altro';

  @override
  String get slipDepositFailedNote =>
      'Il tuo deposito non è andato a buon fine. Puoi depositare di nuovo.';

  @override
  String get ledgerOrderStepsNote =>
      'Il Ledger può chiedere fino a tre approvazioni: un\'approvazione unica della commissione, la leva e l\'ordine.';

  @override
  String get ledgerOrderMarketPrice => 'Mercato';

  @override
  String get ledgerOrderTooSmall =>
      'Questo importo è sotto la dimensione minima dell\'ordine.';

  @override
  String get ledgerOrderFilled => 'Eseguito';

  @override
  String get ledgerOrderPlaced => 'Ordine inviato';

  @override
  String get ledgerOrderCancelled => 'Ordine annullato';

  @override
  String get ledgerCancelOrderSummary => 'Annulla ordine';

  @override
  String get ledgerCancelOrderCta => 'Collega il Ledger per annullare';

  @override
  String get ledgerVerifyAddressTitle => 'Controlla l\'indirizzo sul Ledger';

  @override
  String ledgerVerifyAddressSubtitle(String name) {
    return 'I tuoi bitcoin vanno a questo indirizzo su $name. Approva sul Ledger solo se mostra lo stesso indirizzo.';
  }

  @override
  String get ledgerVerifyAddressLabel => 'Indirizzo di consegna';

  @override
  String get ledgerVerifyAddressButton => 'Verifica su Ledger';

  @override
  String get ledgerVerifyAddressWaiting =>
      'Controlla il Ledger. Approva solo se l\'indirizzo coincide.';

  @override
  String get ledgerVerifyAddressMismatch =>
      'L\'indirizzo sul Ledger non coincide. Non è stato acquistato nulla.';

  @override
  String get ledgerVerifyAddressUnavailable =>
      'Questo conto Ledger non può mostrare il suo indirizzo. Non è stato acquistato nulla.';

  @override
  String get ledgerCashAppAddressNotVerified =>
      'Conferma l\'indirizzo sul Ledger per acquistare con Cash App.';

  @override
  String get routeUnavailableNothingSent =>
      'Questo trasferimento non è disponibile ora. Non è stato inviato nulla.';

  @override
  String routeAmountTooSmall(String minimum) {
    return 'Il minimo per questo trasferimento è $minimum.';
  }

  @override
  String routeAmountTooLarge(String maximum) {
    return 'Il massimo per questo trasferimento è $maximum.';
  }

  @override
  String get routeAmountTooSmallGeneric =>
      'Questo importo è sotto il minimo per questo trasferimento.';

  @override
  String get routeAmountTooLargeGeneric =>
      'Questo importo supera il massimo per questo trasferimento.';

  @override
  String get routeAmountLiquidity =>
      'Questo importo è superiore a quanto il percorso può gestire ora. Prova un importo più basso.';

  @override
  String get settlementExpiredNothingSent =>
      'Questo prezzo è scaduto prima dell\'invio. Nulla è uscito dal tuo conto.';

  @override
  String get settlementLedgerExpiredDuringApproval =>
      'Il prezzo è scaduto mentre approvavi sul Ledger. Non è stato inviato nulla. Controlla il nuovo prezzo e approva di nuovo.';

  @override
  String get settlementRegistering =>
      'Inviato. Registrazione del trasferimento.';

  @override
  String get settlementFundingUnknownBody =>
      'Non siamo riusciti a confermare se il trasferimento è partito. Stiamo verificando e non lo invieremo di nuovo.';

  @override
  String get withdrawalStillSettlingBody =>
      'Il tuo prelievo è stato inviato ed è ancora in regolamento. Lo stiamo seguendo e non lo invieremo di nuovo.';

  @override
  String get withdrawalEarlierStillSettlingBody =>
      'Un prelievo precedente è ancora in regolamento, quindi non è stato inviato nulla di nuovo. Riprova quando sarà completato.';

  @override
  String get settlementBlockedPending =>
      'Un trasferimento precedente su questo percorso è ancora in verifica. Riprova quando sarà risolto.';

  @override
  String get settlementQuoteChangedConfirmAgain =>
      'Il prezzo è cambiato prima dell\'invio. Nulla è uscito dal tuo conto. Conferma di nuovo per continuare.';

  @override
  String get ledgerFundInvestingTitle => 'Aggiungi Bitcoin a Investire';

  @override
  String get ledgerFundInvestingSubtitle => 'Dal tuo Ledger';

  @override
  String ledgerFundExplainConfirmations(int count) {
    return 'Il Ledger ti chiederà di confermare $count volte: prima l\'indirizzo di rimborso, poi la transazione Bitcoin.';
  }

  @override
  String get ledgerFundExplainUnavailable =>
      'I fondi non possono essere usati finché la rete Bitcoin non conferma la transazione. Può richiedere un\'ora o più.';

  @override
  String get ledgerFundAmountLabel => 'Importo da inviare';

  @override
  String get ledgerFundConnectCta => 'Collega il Ledger per investire';

  @override
  String get ledgerFundApproveCta => 'Approva sul Ledger';

  @override
  String get ledgerFundStepConnect => 'Collega il Ledger e apri l\'app Bitcoin';

  @override
  String get ledgerFundStepConfirmRefund =>
      'Controlla l\'indirizzo di rimborso sul Ledger e approvalo';

  @override
  String get ledgerFundStepQuote => 'Recupero del prezzo';

  @override
  String get ledgerFundStepPrepare => 'Preparazione della transazione';

  @override
  String get ledgerFundStepSign =>
      'Controlla importo e indirizzo sul Ledger e approva';

  @override
  String get ledgerFundStepBroadcast => 'Invio alla rete Bitcoin';

  @override
  String get ledgerFundReviewRefund => 'Indirizzo di rimborso';

  @override
  String get ledgerFundReviewExpires => 'Prezzo valido per';

  @override
  String ledgerFundReviewSecondsLeft(int seconds) {
    return '$seconds s';
  }

  @override
  String get ledgerFundReviewDeviceNote =>
      'Verifica che indirizzo e importo sul Ledger coincidano con questa schermata prima di approvare.';

  @override
  String get ledgerFundSentMessage => 'Bitcoin inviati';

  @override
  String get ledgerFundSentDetail => 'In attesa di conferme.';

  @override
  String get ledgerFundInvalidAmount => 'Inserisci un importo valido.';

  @override
  String get ledgerFundGenericError =>
      'Qualcosa è andato storto. Non è stato inviato nulla. Riprova.';

  @override
  String get ledgerFundQuoteFailed =>
      'Non siamo riusciti a ottenere un prezzo. Non è stato inviato nulla. Riprova.';

  @override
  String get ledgerFundBuildFailed =>
      'Non siamo riusciti a preparare questa transazione. Non è stato inviato nulla.';

  @override
  String get ledgerFundSignedTxMismatch =>
      'La transazione firmata non corrisponde a quella che hai controllato. Non è stato inviato nulla.';

  @override
  String get ledgerFundAddressMismatch =>
      'L\'indirizzo sul Ledger non corrisponde a questo conto. Non è stato inviato nulla.';

  @override
  String get ledgerFundFingerprintMissing =>
      'Importa di nuovo questo Ledger prima di spostare fondi con esso.';

  @override
  String get ledgerFundRouteUnavailable =>
      'Questo trasferimento non è disponibile ora. Non è stato inviato nulla.';

  @override
  String get ledgerFundOutcomeUnknown =>
      'Non siamo riusciti a confermare se è stato inviato. Controlla il conto Ledger prima di riprovare.';

  @override
  String get ledgerWithdrawInvestingTitle => 'Preleva su Ledger Bitcoin';

  @override
  String get ledgerWithdrawNotAvailableYet =>
      'I prelievi verso il Ledger non sono ancora disponibili.';

  @override
  String get ledgerWithdrawAmountLabel => 'Importo da prelevare';

  @override
  String get ledgerWithdrawBalanceUnavailable =>
      'Impossibile caricare il saldo.';

  @override
  String get ledgerWithdrawExceedsAvailable =>
      'È più di quanto hai disponibile.';

  @override
  String get ledgerWithdrawConnectCta => 'Collega il Ledger per prelevare';

  @override
  String get ledgerWithdrawStepConfirmRecipient =>
      'Controlla l\'indirizzo di ricezione sul Ledger e approvalo';

  @override
  String get ledgerWithdrawStepSend => 'Approva il trasferimento sul Ledger';

  @override
  String get ledgerWithdrawReviewSend => 'Prelevi';

  @override
  String get ledgerWithdrawReviewReceive => 'Ricevi circa';

  @override
  String get ledgerWithdrawReviewTo => 'Al tuo Ledger';

  @override
  String get ledgerWithdrawSentMessage => 'Prelievo inviato';

  @override
  String get ledgerPmFundExplainerTitle => 'Aggiungi bitcoin a Previsioni';

  @override
  String get ledgerPmFundExplainerSubtitle =>
      'Prima di iniziare, ecco come funziona con il tuo Ledger.';

  @override
  String ledgerPmFundApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count approvazioni sul Ledger',
      one: '1 approvazione sul Ledger',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmFundApprovalsBody =>
      'Prima approvi la transazione bitcoin. Quando arriva, approvi un\'altra volta per rendere disponibili i fondi.';

  @override
  String get ledgerPmFundConfirmationsTitle => 'I bitcoin richiedono conferme';

  @override
  String get ledgerPmFundConfirmationsBody =>
      'I tuoi bitcoin arrivano dopo la conferma della rete. Di solito servono da 10 a 60 minuti.';

  @override
  String get ledgerPmFundUnavailableTitle =>
      'I fondi non sono subito utilizzabili';

  @override
  String get ledgerPmFundUnavailableBody =>
      'Finché non li rendi disponibili sul Ledger, i fondi non possono essere usati per le previsioni.';

  @override
  String get ledgerPmDeployConfirmLabel => 'Crea il mio conto Previsioni';

  @override
  String get ledgerPmDeployConfirmBody =>
      'Questo Ledger non ha ancora un conto Previsioni. Kute ne crea uno collegato al tuo Ledger. Non servono approvazioni né commissioni.';

  @override
  String get ledgerPmDeployConfirmHint =>
      'Spunta la casella qui sopra per continuare.';

  @override
  String get ledgerPmExplainerContinue => 'Continua';

  @override
  String get ledgerPmWithdrawExplainerTitle => 'Preleva sul tuo Ledger';

  @override
  String get ledgerPmWithdrawExplainerSubtitle =>
      'La tua liquidità disponibile viene convertita in bitcoin e inviata a un indirizzo Ledger che confermi sul dispositivo.';

  @override
  String get ledgerPmWithdrawUnavailable =>
      'I prelievi verso il Ledger non sono ancora disponibili.';

  @override
  String get ledgerPmWithdrawPositionsTitle =>
      'Le previsioni aperte restano dove sono';

  @override
  String get ledgerPmWithdrawPositionsBody =>
      'Si può prelevare solo la liquidità disponibile. Per includere una previsione, prima vendila o riscuotila.';

  @override
  String ledgerPmWithdrawPositionsOpenBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Hai $count previsioni aperte. Non possono essere prelevate. Prima vendile o riscuotile.',
      one:
          'Hai 1 previsione aperta. Non può essere prelevata. Prima vendila o riscuotila.',
    );
    return '$_temp0';
  }

  @override
  String ledgerPmWithdrawApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count approvazioni sul Ledger',
      one: '1 approvazione sul Ledger',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmWithdrawApprovalsBody =>
      'Se parte della tua liquidità è impegnata nelle previsioni, prima approvi il suo sblocco. Poi approvi il trasferimento.';

  @override
  String get ledgerPmWithdrawOpaqueTitle => 'Il Ledger mostra un codice';

  @override
  String get ledgerPmWithdrawArrivalTitle => 'Arriva dopo le conferme';

  @override
  String get ledgerPmFundSentHeadline => 'Bitcoin inviati';

  @override
  String get ledgerPmFundSentDetail => 'In attesa di conferme.';

  @override
  String get ledgerPmFundsAvailableHeadline => 'Conversione inviata';

  @override
  String get ledgerPmFundsAvailableDetail =>
      'I fondi sono disponibili dopo la conferma della rete.';

  @override
  String get ledgerPmWithdrawSentHeadline => 'Prelievo inviato';

  @override
  String get ledgerPmWithdrawSentDetail =>
      'Arriva dopo la conferma di Orchestra e della rete.';

  @override
  String get ledgerPmFundSheetConfirmations =>
      'Il Ledger ti chiede di approvare due volte ora: l\'indirizzo di rimborso, poi la transazione bitcoin. Quando arrivano i bitcoin, approvi un\'altra volta per rendere disponibili i fondi.';

  @override
  String get ledgerPmFundSheetUnavailable =>
      'I fondi non possono essere usati per le previsioni finché i bitcoin non sono confermati e non li rendi disponibili.';

  @override
  String get ledgerPmFundSheetDeploy =>
      'Prima viene creato il tuo conto Previsioni. Non servono approvazioni né commissioni.';

  @override
  String get ledgerPmFundConnectCta => 'Collega il Ledger per continuare';

  @override
  String get ledgerPmFundStepPlan => 'Verifica del conto Previsioni';

  @override
  String get ledgerPmFundStepQuote =>
      'Controlla l\'indirizzo di rimborso sul Ledger e approvalo. Poi otteniamo un prezzo.';

  @override
  String get ledgerPmFundReviewAccount => 'Conto Previsioni';

  @override
  String get ledgerPmFundReviewNextStep =>
      'Quando arrivano i bitcoin, rendi disponibili i fondi in Previsioni con un\'altra approvazione sul Ledger.';

  @override
  String get ledgerPmFundErrorAccountUnsupported =>
      'Questo conto Previsioni non può ricevere fondi dal tuo Ledger. Non è stato inviato nulla.';

  @override
  String get ledgerPmFundErrorDeployNotConfirmed =>
      'Prima conferma la creazione del conto Previsioni. Non è stato inviato nulla.';

  @override
  String get ledgerPmFundErrorAccountPending =>
      'Il tuo conto Previsioni è ancora in creazione. Riprova tra un minuto. Non è stato inviato nulla.';

  @override
  String get ledgerPmFundErrorAddressNotOwned =>
      'Un indirizzo non corrispondeva a questo Ledger. Non è stato inviato nulla.';

  @override
  String get ledgerPmFundErrorBalanceUnknown =>
      'Non siamo riusciti a leggere il conto Previsioni. Non è stato inviato nulla. Riprova.';

  @override
  String get ledgerPmMakeAvailableCta => 'Rendi disponibili i fondi';

  @override
  String get ledgerPmMakeAvailableTitle => 'Rendi disponibili i fondi';

  @override
  String get ledgerPmMakeAvailableSubtitle =>
      'Usa per le previsioni i fondi arrivati';

  @override
  String get ledgerPmMakeAvailableTabNote =>
      'Sono arrivati dei fondi non ancora utilizzabili per le previsioni.';

  @override
  String get ledgerPmMakeAvailableBody =>
      'I tuoi bitcoin sono arrivati nel conto Previsioni. Un altro passaggio li converte nella liquidità usata per le previsioni.';

  @override
  String get ledgerPmMakeAvailableApproval =>
      'Il Ledger ti chiede di approvare una volta. Mostra un codice, non i dettagli, quindi prima controlla qui l\'importo.';

  @override
  String get ledgerPmMakeAvailableAmountLabel =>
      'Importo da rendere disponibile';

  @override
  String get ledgerPmMakeAvailableNothing =>
      'Nessun fondo arrivato è in attesa di essere reso disponibile.';

  @override
  String get ledgerPmMakeAvailablePending =>
      'Stiamo ancora verificando questa conversione. Non devi approvarla di nuovo.';

  @override
  String get settlementOpenLedgerAccount => 'Apri conto Ledger';

  @override
  String get routePausedBody =>
      'Questa azione è in pausa per ora. I tuoi saldi e i trasferimenti in sospeso non sono interessati.';

  @override
  String get stepUpBiometricUnavailable =>
      'Face ID non è disponibile ora. Inserisci il PIN di Kute per continuare.';

  @override
  String get stepUpBiometricUnavailableAndroid =>
      'L\'impronta digitale non è disponibile ora. Inserisci il PIN di Kute per continuare.';

  @override
  String get stepUpBiometricChanged =>
      'Face ID è cambiato su questo telefono. Inserisci il PIN di Kute per continuare.';

  @override
  String get stepUpDetailsChanged =>
      'Importo, prezzo o destinazione sono cambiati dopo la tua conferma. Controlla i dettagli e conferma di nuovo.';

  @override
  String get stepUpReviewAgain => 'Ricontrolla';

  @override
  String stepUpReasonSend(String amount) {
    return 'Conferma l\'invio di $amount';
  }

  @override
  String stepUpReasonBet(String amount) {
    return 'Conferma una previsione di $amount';
  }

  @override
  String get stepUpReasonSell => 'Conferma la vendita della posizione';

  @override
  String stepUpReasonOrder(String market) {
    return 'Conferma il tuo ordine su $market';
  }

  @override
  String stepUpReasonDeposit(String amount) {
    return 'Conferma il deposito di $amount';
  }

  @override
  String stepUpReasonWithdraw(String amount) {
    return 'Conferma il prelievo di $amount';
  }

  @override
  String get stepUpReasonRevealSeed => 'Mostra la frase di recupero';

  @override
  String stepUpReasonSwitchWallet(String name) {
    return 'Passa a $name';
  }

  @override
  String get stepUpReasonRemoveWallet => 'Rimuovi questo wallet';

  @override
  String get stepUpReasonBiometrics => 'Modifica lo sblocco biometrico';

  @override
  String get removeWalletNotBackedUpTitle => 'Questo wallet non ha un backup';

  @override
  String get removeWalletNotBackedUpBody =>
      'Se lo rimuovi senza le tue 12 parole, non potrai recuperarlo.';

  @override
  String get removeWalletBackUpFirst => 'Prima fai il backup';

  @override
  String get removeWalletAnyway => 'Rimuovi comunque';

  @override
  String get pendingIntentExpired =>
      'Il tuo ordine in coda è scaduto. Confermalo di nuovo per inviarlo.';

  @override
  String stepUpReasonBuilderOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Conferma i $count ordini del portafoglio',
      one: 'Conferma l\'ordine del portafoglio',
    );
    return '$_temp0';
  }

  @override
  String get builderLegApprovalExpired =>
      'La tua approvazione è scaduta. Invia di nuovo questo ordine.';

  @override
  String get stepUpApprovalExpired =>
      'La tua approvazione è scaduta. Conferma di nuovo per continuare.';

  @override
  String get feeUiEstimatedFee => 'Commissione stimata';

  @override
  String get feeUiYouReceiveAtLeast => 'Ricevi almeno';

  @override
  String get feeUiShownBeforeYouConfirm => 'Mostrata prima della conferma';

  @override
  String get feeUiIncludedInTheAmountYouReceive =>
      'Inclusa nell\'importo che ricevi';

  @override
  String get feeUiEstimateExactFeesShownBeforeYouConfirm =>
      'Stima. Le commissioni esatte sono mostrate prima della conferma.';

  @override
  String get feeUiTakenFromTheAmountYouSend =>
      'Detratta dall\'importo che invii.';

  @override
  String feeUiKuteFeeWithRate(String rate) {
    return 'Commissione Kute ($rate)';
  }

  @override
  String feeUiFriendDiscountIncluded(String discount) {
    return 'Include il tuo sconto amico del $discount.';
  }

  @override
  String get feeUiUnavailable => 'Non disponibile';

  @override
  String get feeUiEnterAnAmount => 'Inserisci un importo';

  @override
  String get feeUiCalculating => 'Calcolo…';

  @override
  String get feeUiUnavailableRetry => 'Non disponibile · Riprova';

  @override
  String get feeUiTotalUnavailable => 'Totale non disponibile';

  @override
  String get feeUiExchangeFeeEstimate => 'Stima commissione della piattaforma';

  @override
  String get feeUiKuteFee => 'Commissione Kute';

  @override
  String get feeUiPolymarketFee => 'Commissione Polymarket';

  @override
  String get feeUiEstimatedProceedsAfterFees =>
      'Ricavo stimato al netto delle commissioni';

  @override
  String get feeUiConversionFeeEstimate => 'Stima commissione di conversione';

  @override
  String get feeUiBridgeWithdrawalFee => 'Commissione di prelievo del bridge';

  @override
  String get feeUiNetworkFee => 'Commissione di rete';

  @override
  String get feeUiBitcoinNetworkFee => 'Commissione di rete Bitcoin';

  @override
  String get feeUiShownOnLedgerBeforeSigning =>
      'Mostrata sul Ledger prima della firma';

  @override
  String get feeUiCoveredByRelayer => 'Coperta dal relayer';

  @override
  String get feeUiPaidFee => 'Commissione pagata';

  @override
  String get feeUiFeeRebate => 'Rimborso commissione';

  @override
  String get feeUiPaidTradingFee => 'Commissione di negoziazione pagata';

  @override
  String get feeUiNotReportedInActivity => 'Non riportata nell\'attività';

  @override
  String get feeUiProviderQuote => 'Preventivo del fornitore';

  @override
  String get feeUiEntryHistoryUnavailable =>
      'Storico di ingresso non disponibile';

  @override
  String get feeUiEntryCapitalUnavailable =>
      'Capitale di ingresso non disponibile';

  @override
  String get feeUiAvailableAfterSelling => 'Disponibile dopo la vendita';

  @override
  String get feeUiVsHoldingBitcoin => 'rispetto a tenere Bitcoin';

  @override
  String get feeUiPositionVsHoldingBitcoin =>
      'Posizione rispetto a tenere Bitcoin';

  @override
  String get feeUiEstimatedDailyBitcoinPricesBeforeFees =>
      'Stima · prezzi giornalieri di Bitcoin · al lordo delle commissioni';

  @override
  String get feeUiCurrentPositionDailyEntryBitcoinPricesBeforeFees =>
      'Posizione attuale · prezzi giornalieri di Bitcoin all\'ingresso · al lordo delle commissioni';

  @override
  String get feeUiAheadOfHoldingBitcoin => 'Meglio che tenere Bitcoin.';

  @override
  String get feeUiBehindHoldingBitcoin => 'Peggio che tenere Bitcoin.';

  @override
  String get feeUiIncludedInTheConversionNetworkFeesAndExchangeRateSpreadMayAlsoApply =>
      'Inclusa nella conversione. Possono applicarsi anche commissioni di rete e spread sul tasso di cambio.';

  @override
  String get feeUiIfFilledAsATakerMakerFeesMayBeLower =>
      'Se eseguito come taker. Le commissioni maker possono essere più basse.';

  @override
  String get feeUiFinalFeeDependsOnTheFillPrice =>
      'La commissione finale dipende dal prezzo di esecuzione.';

  @override
  String get feeUiOnFilledTradeValueFinalFeesMayVaryRebatesAreNotDeducted =>
      'Sul valore eseguito. Le commissioni finali possono variare. I rimborsi non sono detratti.';

  @override
  String get feeUiVenueFeeVariesByMarketKuteFeeShownBelow =>
      'La commissione della piattaforma varia in base al mercato. La commissione Kute è indicata sotto.';

  @override
  String get feeUiIncludesAnyKuteBuilderFee =>
      'Include l\'eventuale commissione builder di Kute.';

  @override
  String get feeUiTransferFee => 'Commissione di trasferimento';

  @override
  String get feeUiNotQuotedByVenue => 'Non indicata dalla piattaforma';

  @override
  String get coinLabelHint => 'Dagli un nome';

  @override
  String get coinBlockHeight => 'Altezza del blocco';

  @override
  String get coinsEmptyHint =>
      'Le monete appaiono qui dopo la sincronizzazione del wallet.';

  @override
  String get coinLabelsLocal =>
      'Le etichette restano su questo dispositivo. La frase di recupero non le ripristina.';

  @override
  String get coinLabelInheritedHint =>
      'Lascia vuoto per usare l\'etichetta della transazione.';

  @override
  String get coinLabelSaveFailed =>
      'Impossibile salvare l\'etichetta. Riprova.';

  @override
  String get coinAddTransactionLabel => 'Etichetta transazione';

  @override
  String get coinTransactionLabel => 'Etichetta della transazione';

  @override
  String get coinDetails => 'Dettagli della moneta';

  @override
  String get coinAddLabel => 'Etichetta moneta';

  @override
  String get coinLabel => 'Etichetta della moneta';

  @override
  String get coinOutput => 'Output';

  @override
  String get coinSelection => 'Selezione monete';

  @override
  String get coinSelectionAutomatic => 'Automatica';

  @override
  String get coinSelectionHelp =>
      'Scegli le monete da spendere. Lasciale tutte deselezionate per la selezione automatica.';

  @override
  String get coinSelectionInsufficient =>
      'Le monete selezionate devono coprire il pagamento e la commissione di rete.';

  @override
  String get feeUiAddFundsToContinue => 'Aggiungi fondi per continuare';

  @override
  String get feeUiPriceUnavailable => 'Prezzo non disponibile';

  @override
  String get feeUiEstimateUnavailable => 'Stima non disponibile';

  @override
  String get feeUiVariesByMarket => 'Varia in base al mercato';

  @override
  String get feeUiAvailableAfterAccountSetup =>
      'Disponibile dopo la configurazione del conto';

  @override
  String get feeUiChooseALargerAmount => 'Scegli un importo maggiore';

  @override
  String get feeUiShownInCashApp => 'Mostrata in Cash App';

  @override
  String get feeUiInsufficientBalance => 'Saldo insufficiente';

  @override
  String get feeUiUpdatingBalance => 'Aggiornamento del saldo';

  @override
  String get feeUiBalanceUnavailable => 'Saldo non disponibile';

  @override
  String get walletImportedConfirmation => 'Wallet importato';

  @override
  String get errorCopyGeneric => 'Qualcosa è andato storto. Riprova.';

  @override
  String get errorCopyOffline =>
      'Sembri offline. Controlla la connessione e riprova.';

  @override
  String get errorCopyTimeout => 'Ci è voluto troppo tempo. Riprova.';

  @override
  String get errorCopyLocked => 'Prima sblocca Kute, poi riprova.';

  @override
  String get errorCopyBusy =>
      'Il wallet si sta ancora sincronizzando. Riprova tra poco.';

  @override
  String get errorCopyInsufficientFunds =>
      'Fondi insufficienti per coprire questo importo e la commissione di rete.';

  @override
  String get errorCopyInvalidInput => 'Controlla i dati inseriti e riprova.';

  @override
  String get sendAmountUnitTitle => 'Importo in';

  @override
  String get sendAmountUnitSubtitle =>
      'Scegli l\'unità in cui vuoi digitare l\'importo.';

  @override
  String get sendUnitSats => 'Bitcoin, in sats';

  @override
  String get sendUnitBtc => 'Bitcoin';

  @override
  String get currencyNameUsd => 'Dollaro statunitense';

  @override
  String get currencyNameEur => 'Euro';

  @override
  String get currencyNameBrl => 'Real brasiliano';

  @override
  String get currencyNameGbp => 'Sterlina britannica';

  @override
  String get currencyNameChf => 'Franco svizzero';

  @override
  String get chartToolTrendLine => 'Linea di tendenza';

  @override
  String get chartToolLevel => 'Livello orizzontale';

  @override
  String get chartToolRay => 'Semiretta';

  @override
  String get chartToolRectangle => 'Rettangolo';

  @override
  String get chartToolFibonacci => 'Ritracciamento di Fibonacci';

  @override
  String get chartToolText => 'Nota di testo';

  @override
  String get chartToolHorizontalRay => 'Semiretta orizzontale';

  @override
  String get chartToolVerticalLine => 'Linea verticale';

  @override
  String get chartToolExtendedLine => 'Linea estesa';

  @override
  String get chartToolParallelChannel => 'Canale parallelo';

  @override
  String get chartToolLongPosition => 'Posizione long';

  @override
  String get chartToolShortPosition => 'Posizione short';

  @override
  String get chartToolPriceRange => 'Intervallo di prezzo';

  @override
  String get chartToolDateRange => 'Intervallo di date';

  @override
  String get chartToolDateAndPriceRange => 'Intervallo di date e prezzo';

  @override
  String get chartToolsButton => 'Strumenti';

  @override
  String get chartStyleTitle => 'Stile del grafico';

  @override
  String get hlAdvancedChart => 'Grafico avanzato';

  @override
  String get optionAdvancedChartSub => 'Disegni e indicatori';

  @override
  String get optionAboutMarketSub => 'Statistiche e book degli ordini';

  @override
  String get optionAddMarginSub => 'Più lontano dalla liquidazione';

  @override
  String get optionPositionDetailsSub => 'Dimensione, ingresso e funding';

  @override
  String optionEndsOn(String date) {
    return 'Termina il $date';
  }

  @override
  String optionEndedOn(String date) {
    return 'Terminato il $date';
  }

  @override
  String get optionHowItResolves => 'Come si risolve';

  @override
  String get optionViewMarketSub => 'Grafico e probabilità';

  @override
  String get optionPredictionDetailsSub => 'Quote e prezzo pagato';

  @override
  String get optionProtectSellSub => 'Vendi al tuo prezzo';

  @override
  String get chartStyleCandles => 'Candele';

  @override
  String get chartStyleHollow => 'Candele vuote';

  @override
  String get chartStyleBars => 'Barre';

  @override
  String get chartStyleHeikinAshi => 'Heikin Ashi';

  @override
  String get chartStyleLine => 'Linea';

  @override
  String get chartStyleArea => 'Area';

  @override
  String get chartStyleBaseline => 'Linea di base';

  @override
  String get chartToolGroupLines => 'Linee';

  @override
  String get chartToolGroupShapes => 'Forme';

  @override
  String get chartToolGroupPositions => 'Posizioni';

  @override
  String get chartToolGroupMeasure => 'Misura';

  @override
  String get chartToolGroupNotes => 'Note';

  @override
  String chartHintTapToPlace(String tool) {
    return 'Tocca il grafico per posizionare: $tool';
  }

  @override
  String chartHintDragToPlace(String tool) {
    return 'Trascina sul grafico per disegnare: $tool';
  }

  @override
  String get chartHintAdjust =>
      'Trascina un punto per regolare, trascina la linea per spostarla.';

  @override
  String get chartHintPickTool =>
      'Scegli uno strumento, o tocca un disegno per modificarlo.';

  @override
  String get chartMoveOrderTitle => 'Sposta ordine';

  @override
  String get chartMoveOrderCta => 'Sposta ordine';

  @override
  String chartOrderMoved(String price) {
    return 'Ordine spostato a $price';
  }

  @override
  String get chartOrderMoveFailed =>
      'Impossibile spostare l\'ordine. È ancora dov\'era.';

  @override
  String get chartUndo => 'Annulla';

  @override
  String get chartRedo => 'Ripeti';

  @override
  String get chartDelete => 'Elimina disegno';

  @override
  String get chartMagnet => 'Aggancia ai prezzi delle candele';

  @override
  String get chartNoteHint => 'Aggiungi una nota a questo grafico';

  @override
  String get chartEditNote => 'Modifica nota';

  @override
  String get chartNeutralColor => 'Colore neutro';

  @override
  String get chartUpColor => 'Verde';

  @override
  String get chartDownColor => 'Rosso';

  @override
  String get chartHighlightColor => 'Ambra';

  @override
  String get chartVolume => 'Volume';

  @override
  String get chartLogScale => 'Scala logaritmica';

  @override
  String get chartVwapWindow => 'VWAP sulle candele visualizzate';

  @override
  String get chartIndicators => 'Indicatori';

  @override
  String get chartInterval => 'Intervallo';

  @override
  String get chartIntervalMinute => '1 minuto';

  @override
  String get chartIntervalMinuteHint => 'Movimenti in diretta';

  @override
  String get chartIntervalFiveMinutes => '5 minuti';

  @override
  String get chartIntervalFiveMinutesHint => 'Le oscillazioni di oggi';

  @override
  String get chartIntervalFifteenMinutes => '15 minuti';

  @override
  String get chartIntervalFifteenMinutesHint => 'L\'ultimo giorno';

  @override
  String get chartIntervalHour => '1 ora';

  @override
  String get chartIntervalHourHint => 'Gli ultimi giorni';

  @override
  String get chartIntervalFourHours => '4 ore';

  @override
  String get chartIntervalFourHoursHint => 'Le ultime settimane';

  @override
  String get chartIntervalDay => '1 giorno';

  @override
  String get chartIntervalDayHint => 'Gli ultimi mesi';

  @override
  String get chartIntervalWeek => '1 settimana';

  @override
  String get chartIntervalWeekHint => 'Sul lungo periodo';

  @override
  String get chartSelectTool => 'Seleziona e modifica i disegni';

  @override
  String get chartStopDrawing => 'Smetti di disegnare';

  @override
  String get chartRemoveAllTitle => 'Rimuovi tutti i disegni';

  @override
  String get chartRemoveAllBody =>
      'Tutti i disegni di questo grafico vengono rimossi. Annulla li ripristina finché il grafico resta aperto.';

  @override
  String get chartRemoveAllCta => 'Rimuovi tutti';

  @override
  String get portfolioPerformanceUnavailable => 'Rendimento non disponibile';

  @override
  String get portfolioStatRealized => 'Profitti realizzati';

  @override
  String get portfolioStatAmountPredicted => 'Importo delle previsioni';

  @override
  String get portfolioStatCount => 'Previsioni';

  @override
  String portfolioPredictionEntry(String shares, String price) {
    return '$shares quote a $price';
  }

  @override
  String get ledgerBetReviewTitle => 'Controlla la previsione';

  @override
  String get ledgerBetMaxSpend => 'Spesa massima';

  @override
  String get ledgerBetMinShares => 'Quote minime al lordo delle commissioni';

  @override
  String get ledgerBetWorstPrice => 'Prezzo massimo';

  @override
  String get ledgerBetVerifyCash =>
      'Collega il Ledger per verificare il saldo Previsioni e gli ordini aperti.';

  @override
  String get ledgerBetCashUnavailable =>
      'Non è stato possibile verificare il saldo Previsioni e gli ordini aperti. Riprova.';

  @override
  String get ledgerBetInsufficientCash =>
      'Questa previsione supera la tua liquidità disponibile. Prima deposita o rendi disponibili i fondi arrivati.';

  @override
  String get ledgerBetPending =>
      'Una previsione precedente è ancora in conferma. Controllane lo stato prima di piazzarne un\'altra.';

  @override
  String get ledgerBetSubmitted => 'Previsione inviata';

  @override
  String get ledgerBetDetailsChanged =>
      'I dettagli del mercato o del conto sono cambiati. Ricontrolla la previsione.';

  @override
  String get ledgerBetUnavailable =>
      'Questo conto Ledger non può ancora piazzare previsioni.';

  @override
  String get ledgerBetCheckStatus => 'Verifica lo stato della previsione';

  @override
  String get chartPriceDelayed => 'Prezzo in ritardo';

  @override
  String get chartMaxLeverage => 'Leva massima';

  @override
  String get chartInstrument => 'Strumento';

  @override
  String get chartYourInvestment => 'Il tuo investimento';

  @override
  String get chartBoughtAt => 'Acquistato a';

  @override
  String get chartSoldAt => 'Venduto a';

  @override
  String get chartManage => 'Gestisci';

  @override
  String get chartPositionSize => 'Dimensione della posizione';

  @override
  String get chartLeverage => 'Leva';

  @override
  String get chartLiquidationPrice => 'Prezzo di liquidazione';

  @override
  String get chartYouHold => 'Possiedi';

  @override
  String polyPosIfReaches(String side) {
    return 'Se $side arriva a';
  }

  @override
  String get polyPosWorthNow => 'Vale ora';

  @override
  String get polyPosWorthThen => 'Varrebbe';

  @override
  String get polyPosNow => 'Ora';

  @override
  String polyPosIfWins(String side) {
    return 'Se vince $side';
  }

  @override
  String polyPosSetSellAt(String percent) {
    return 'Imposta una vendita al $percent%';
  }

  @override
  String polyPosSinceBoughtAt(String price) {
    return 'da quando hai comprato a $price';
  }

  @override
  String get polyPosDragHint =>
      'Trascina la lancetta per vedere quanto varrebbe';

  @override
  String polyPosChangeSince(String percent, String price) {
    return '$percent da $price';
  }

  @override
  String polyPosYourAvg(String price) {
    return 'Tua media $price';
  }

  @override
  String get chartNoData => 'Nessun dato per il grafico';

  @override
  String get ledgerBetPrepared =>
      'Spesa abilitata. Controlla la previsione per continuare.';

  @override
  String get moveAddPredictions => 'Aggiungi a Previsioni';

  @override
  String get moveAddInvesting => 'Aggiungi a Investire';

  @override
  String get moveWithdrawPredictions => 'Preleva da Previsioni';

  @override
  String get moveWithdrawInvesting => 'Preleva da Investire';

  @override
  String get moveBuyBitcoin => 'Compra bitcoin';

  @override
  String get dollarDeposit => 'Deposito in Dollari';

  @override
  String get dollarWithdrawal => 'Prelievo in dollari';

  @override
  String get moveSellBitcoin => 'Vendi bitcoin';

  @override
  String get moveTransfer => 'Sposta denaro';

  @override
  String get moveVerb => 'Sposta';

  @override
  String get moveToBitcoin => 'Sposta in Bitcoin';

  @override
  String get moveAdd => 'Aggiungi';

  @override
  String get moveWithdraw => 'Preleva';

  @override
  String get moveBuy => 'Compra';

  @override
  String get moveSell => 'Vendi';

  @override
  String get moveFailure =>
      'Lo spostamento non è stato completato. Controllane lo stato prima di riprovare.';

  @override
  String get moveInvestingBalance => 'Il tuo saldo Investire';

  @override
  String moveAmountArrived(String amount) {
    return '$amount arrivati sul tuo conto di spesa';
  }

  @override
  String moveAmountSentWallet(String amount, String name) {
    return '$amount inviati a $name. In attesa di conferma.';
  }

  @override
  String recoveryCandidateBalance(String amount, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transazioni',
      one: '1 transazione',
    );
    return '$amount · $_temp0';
  }

  @override
  String get ledgerBetEnableSpending => 'Consenti la spesa per le previsioni';

  @override
  String get ledgerSummaryContracts => 'Contratti autorizzati';

  @override
  String get ledgerPmEnableShareTrading => 'Consenti vendita e riscossione';

  @override
  String get feeBitcoinNetwork => 'Rete Bitcoin';

  @override
  String get feeLightningNetwork => 'Pagamento Lightning';

  @override
  String get feePredictions => 'Operazioni sulle previsioni';

  @override
  String get feeConversion => 'Conversione di valuta';

  @override
  String get feeApp => 'Commissione dell\'app';

  @override
  String get feeNoHistory => 'Nessuna commissione in questo periodo';

  @override
  String get feeTotalPaid => 'Commissioni totali';

  @override
  String feeShareOfTotal(String share) {
    return '$share% del totale';
  }

  @override
  String feeTransactionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transazioni',
      one: '1 transazione',
    );
    return '$_temp0';
  }

  @override
  String chartLastMinutes(int count) {
    return 'Ultimi $count minuti';
  }

  @override
  String get investingMinimumOrderUnknown =>
      'Sotto la dimensione minima dell’ordine.';

  @override
  String investingMinimumOrder(String amount) {
    return 'Il minimo è $amount.';
  }

  @override
  String investingMinimumScaleOrder(String amount) {
    return 'Ogni ordine deve essere di almeno $amount.';
  }

  @override
  String investingFundingFromBalance(String amount) {
    return '$amount verranno prelevati dal tuo saldo Investire.';
  }

  @override
  String get investingThinMarket =>
      'Questo mercato ha poca liquidità ora. Potresti ottenere un prezzo peggiore di quello mostrato.';

  @override
  String get investingFeeApprovalFailed =>
      'L\'approvazione della commissione non è stata completata. Riprova.';

  @override
  String get investingFeeSettingsUnavailable =>
      'Non è stato possibile verificare le commissioni di Investire. Riprova.';

  @override
  String get investingViewOrders => 'Vedi ordini';

  @override
  String get investingViewPositions => 'Vedi posizioni';

  @override
  String get investingBought => 'Acquistato';

  @override
  String get investingSold => 'Venduto';

  @override
  String get investingBalanceUpdating => 'Il saldo si aggiornerà tra poco.';

  @override
  String get investingNoFillConfirmed => 'Nessuna esecuzione confermata';

  @override
  String get investingPartiallyClosed => 'Chiusa in parte';

  @override
  String get investingPositionClosed => 'Posizione chiusa';

  @override
  String get investingAmountClosed => 'Importo chiuso';

  @override
  String get investingExitPrice => 'Prezzo di uscita';

  @override
  String get investingProfitBeforeCosts =>
      'Profitto / perdita (al lordo di commissioni e funding)';

  @override
  String get investingStillOpen => 'Ancora aperta';

  @override
  String get investingOrderAccepted => 'Ordine inviato';

  @override
  String get investingCloseOrderAccepted => 'Ordine di chiusura inviato';

  @override
  String get investingOrderPendingFill =>
      'Il tuo ordine è stato accettato. Può essere eseguito nel tempo. Puoi controllarlo o annullarlo in Investire.';

  @override
  String get investingCurrentPrice => 'Prezzo attuale';

  @override
  String get investingInsufficientBalance =>
      'Saldo insufficiente per questa operazione.';

  @override
  String get investingTradeRejected =>
      'La piattaforma ha rifiutato questa richiesta. Controlla i tuoi ordini prima di riprovare.';

  @override
  String get investingSubmissionUnknown =>
      'La piattaforma non ha confermato il risultato. Controlla ordini e saldo prima di riprovare.';

  @override
  String get betConfirmingWithVenue => 'Conferma con Polymarket in corso…';

  @override
  String get investingConfirmingWithExchange =>
      'Conferma con la piattaforma in corso…';

  @override
  String get investingOrderNotPlaced =>
      'Questo ordine non è andato a buon fine. Non è stato inviato nulla.';

  @override
  String get investingApprovalExpired =>
      'Approvazione scaduta. Ricontrolla l\'operazione e approvala di nuovo.';

  @override
  String investingLeverageCapped(int max) {
    return 'Kute limita la leva a ${max}x nella tua regione.';
  }

  @override
  String get investingMarginMode => 'Modalità margine';

  @override
  String get investingCrossMargin => 'Saldo condiviso';

  @override
  String get investingIsolatedMargin => 'Saldo separato';

  @override
  String get investingReturnOnInvestment => 'Rendimento dell\'investimento';

  @override
  String get investingCollateral => 'Garanzia';

  @override
  String get investingFundingPaid => 'Funding pagato';

  @override
  String get investingFundingReceived => 'Funding ricevuto';

  @override
  String get investingDepositsUnavailable =>
      'I depositi in Investire non sono momentaneamente disponibili';

  @override
  String get investingWithdrawalsUnavailable =>
      'I prelievi da Investire non sono momentaneamente disponibili';

  @override
  String get betReceiptCost => 'Costo';

  @override
  String get betReceiptPayout => 'Pagamento se vinci';

  @override
  String get betReceiptUpdating => 'Gli importi finali sono in aggiornamento.';

  @override
  String get betViewPrediction => 'Vedi previsione';

  @override
  String get betSaleProceeds => 'Ricavo al lordo delle commissioni';

  @override
  String get betSaleReturn =>
      'Profitto / perdita stimato al lordo delle commissioni';

  @override
  String get betAddFundsToPredict => 'Aggiungi fondi per prevedere';

  @override
  String get betMarketNotReady =>
      'Questo mercato non è ancora aperto. Riprova tra poco.';

  @override
  String get betSaleNoBuyers =>
      'Nessuno sta comprando questo esito ora. Puoi attendere o tenere le tue quote.';

  @override
  String get betSaleTooThin =>
      'Non ci sono abbastanza acquirenti a questo prezzo. Prova un importo più basso o attendi.';

  @override
  String get betSaleBalanceChanged =>
      'Le tue quote disponibili sono cambiate. Aggiorna la posizione e ricontrolla.';

  @override
  String get betMarketEndedReview =>
      'Questo mercato è terminato. Aggiorna la posizione per vedere le azioni disponibili.';

  @override
  String get betApprovalRefresh =>
      'Non è stato possibile verificare la tua approvazione. Ricontrolla l\'azione.';

  @override
  String get betActionNotCompleted =>
      'Questa azione non è stata completata. Controlla saldo e attività prima di riprovare.';

  @override
  String get investingPerps => 'Perps';

  @override
  String get investingCrypto => 'Crypto';

  @override
  String get investingSpot => 'Spot';

  @override
  String get investingStocks => 'Azioni';

  @override
  String get investingCommodities => 'Materie prime';

  @override
  String get investingIndices => 'Indici';

  @override
  String get investingPrelaunch => 'Pre-lancio';

  @override
  String get investingHip3 => 'HIP-3';

  @override
  String get investingKindOwn => 'Spot';

  @override
  String get investingLowLiquidity => 'Bassa liquidità';

  @override
  String get investingStats => 'Statistiche';

  @override
  String investingAboutMarket(String name) {
    return 'Informazioni su $name';
  }

  @override
  String get investingKindLeveraged => 'Perp';

  @override
  String investingSlipHoldingCost(String amount) {
    return 'Mantenere questa posizione costa circa $amount al giorno al tasso attuale.';
  }

  @override
  String investingSlipHoldingPaid(String amount) {
    return 'Al tasso attuale questa posizione riceve circa $amount al giorno, e può diventare un costo.';
  }

  @override
  String get investingCancelled => 'Ordine annullato';

  @override
  String get investingAllCancelled => 'Ordini annullati';

  @override
  String get investingRecurringStopped => 'Ordine interrotto';

  @override
  String get investingCancelUnconfirmed =>
      'L\'annullamento non è confermato. Controlla gli ordini aperti prima di riprovare.';

  @override
  String get investingOrderType => 'Tipo di ordine';

  @override
  String get investingReference => 'Riferimento dell\'ordine';

  @override
  String get investingCloseRemainderNote =>
      'Il saldo si aggiornerà tra poco. Controlla gli ordini aperti per eventuali ordini di chiusura rimasti.';

  @override
  String get betSalePending => 'Stato della vendita in sospeso';

  @override
  String get betSalePendingDetail =>
      'Nessuna esecuzione è ancora confermata. Controlla posizioni e ordini aperti prima di riprovare.';

  @override
  String get betClaimUpdating =>
      'Riscossione confermata. L\'importo accreditato è in aggiornamento.';

  @override
  String get betClaimAdded => 'Aggiunto al tuo saldo Previsioni.';

  @override
  String get investingCancellationIncomplete =>
      'Alcuni ordini non sono stati identificati. Non è stato annullato nulla. Aggiorna gli ordini e riprova.';

  @override
  String get investingOrderCount => 'Ordini';

  @override
  String get investingCancellationDetails =>
      'Gli importi già eseguiti restano nel tuo conto.';

  @override
  String get betPreviousOrderChecked =>
      'Ordine precedente verificato. Controlla ordini e saldo prima di continuare.';

  @override
  String get walletPortfolioAction => 'Portafoglio';

  @override
  String get seeFullPortfolioAndActivity =>
      'Vedi tutto il portafoglio e le attività';

  @override
  String get walletActionsWalletChanged =>
      'Il wallet è cambiato. Riapri il menu delle azioni per continuare.';

  @override
  String get ledgerBuilderReviewEach =>
      'Controlla ogni previsione sul Ledger. La configurazione o un invio incerto mettono in pausa il portafoglio.';

  @override
  String get ledgerBuilderCashUnknown =>
      'Collega il Ledger per verificare i fondi disponibili.';

  @override
  String get builderRunPaused =>
      'Portafoglio in pausa. Controlla lo stato qui sopra prima di continuare.';

  @override
  String get builderRunReviewRemaining => 'Controlla le previsioni rimanenti';

  @override
  String get builderRunSummary => 'Invii del portafoglio';

  @override
  String get builderOrderStatusPending =>
      'Stato dell\'ordine in sospeso. Controllane lo stato prima di continuare.';

  @override
  String get investingTwapPending =>
      'Il tuo ordine temporizzato precedente potrebbe essere già in esecuzione. I nuovi ordini temporizzati sono bloccati finché il suo stato non è noto. Controlla il tuo conto Hyperliquid prima di continuare.';

  @override
  String get investingTwapPreviouslyAccepted =>
      'L\'ordine temporizzato precedente è stato accettato. Non è stato inviato un nuovo ordine. Controlla il tuo conto prima di inviarne un altro.';

  @override
  String get investingTwapPreviouslyRejected =>
      'L\'ordine temporizzato precedente non è stato accettato. Non è stato inviato un nuovo ordine. Controlla l\'ordine prima di riprovare.';

  @override
  String get investingTwapPreviouslyExpired =>
      'La finestra dell\'ordine temporizzato precedente è terminata e il risultato non è mai stato confermato. Non è stato inviato un nuovo ordine. Controlla le esecuzioni nel tuo conto Hyperliquid prima di inviarne un altro.';

  @override
  String get investingTotal => 'Totale Investire';

  @override
  String get predictionsTotal => 'Totale Previsioni';

  @override
  String investingInOpenOrders(String amount) {
    return '$amount in ordini aperti';
  }

  @override
  String get portfolioTabOpen => 'Aperte';

  @override
  String get portfolioTabOrders => 'Ordini';

  @override
  String get portfolioTabStatistics => 'Statistiche';

  @override
  String get portfolioBalanceDollars => 'Dollari';

  @override
  String get portfolioRebalance => 'Ribilancia';

  @override
  String get portfolioRebalanceMoving => 'Trasferimento in USDB…';

  @override
  String get portfolioRebalanceMovingMinutes =>
      'Trasferimento in USDB… richiede qualche minuto';

  @override
  String get portfolioRebalanceHeldOrders => 'Trattenuto da ordini aperti';

  @override
  String get portfolioRebalanceHeldMargin =>
      'Tenuto come margine per le posizioni aperte';

  @override
  String get portfolioRebalanceBelowMinimum =>
      'Sotto il minimo per il trasferimento';

  @override
  String get portfolioRebalanceNotNow =>
      'Non trasferibile ora. Tocca Ribilancia per riprovare.';

  @override
  String get sendMoreThanAvailable => 'È più di quanto hai disponibile.';

  @override
  String get receiveRequestAmount => 'Richiedi un importo';

  @override
  String get sendRecentRecipients => 'Recenti';

  @override
  String get sendClipboardAddressFound =>
      'Indirizzo trovato negli appunti. Usarlo?';

  @override
  String get useIt => 'Usa';

  @override
  String get sendFailedTitle => 'Pagamento non inviato';

  @override
  String get scannerCameraAccessOff =>
      'L\'accesso alla fotocamera è disattivato. Apri Impostazioni per consentirlo.';

  @override
  String get openSettings => 'Apri Impostazioni';

  @override
  String get sendChooseAccountFirst =>
      'Scegli un conto disponibile prima di inviare.';

  @override
  String get sendWaitForFee =>
      'Attendi la commissione di rete, poi controlla il pagamento.';

  @override
  String get sendFeeEstimateFailed =>
      'Impossibile stimare la commissione di rete.';

  @override
  String get lightningInvoiceMemo => 'Pagamento a un utente Kute';

  @override
  String get sendEstimatedNetworkFee => 'Commissione di rete stimata';

  @override
  String get searchInvestmentsHint => 'Cerca investimenti';

  @override
  String get searchPredictionsHint => 'Cerca previsioni';

  @override
  String get assetDollars => 'Dollari';

  @override
  String get moveSourceDollarsSubtitle => 'Paga con il tuo saldo in Dollari';

  @override
  String hwSignKeepDeviceNearby(String device) {
    return 'Tieni $device vicino e sbloccato.';
  }

  @override
  String get hwSignUnlockJadeTitle => 'Sblocca il tuo Jade';

  @override
  String get hwSignUnlockJadeBody => 'Inserisci il PIN sul dispositivo.';

  @override
  String get hwSignReadyTitle => 'Pronto per l\'invio';

  @override
  String get hwSignReadyBody =>
      'Il dispositivo ha firmato. Nulla esce dal tuo wallet finché non invii.';

  @override
  String get hwSignSendingTitle => 'Invio del pagamento';

  @override
  String get hwSignSendingBody =>
      'Servono alcuni secondi. Tieni l\'app aperta.';

  @override
  String get usdSendTitle => 'Invia dollari';

  @override
  String get usdSendPickCoin =>
      'Scegli cosa riceve il destinatario. I tuoi dollari vengono convertiti in uscita.';

  @override
  String get usdSendAddressHint => 'Incolla l\'indirizzo del destinatario';

  @override
  String usdSendAddressWrongNetwork(String network) {
    return 'Non è un indirizzo $network.';
  }

  @override
  String get usdSendRoutesUnavailable =>
      'Le destinazioni si stanno ancora caricando. Riprova tra poco.';

  @override
  String get usdSendDestinationsUnavailable =>
      'Nessuna destinazione disponibile ora. Controlla la connessione e riprova.';

  @override
  String usdSendMinimum(String amount) {
    return 'L\'importo minimo che puoi inviare è $amount.';
  }

  @override
  String get usdSendNotEnough => 'Non hai abbastanza dollari.';

  @override
  String get usdSendFailed =>
      'Invio non riuscito. I tuoi dollari non si sono mossi.';

  @override
  String get receiveOneOffTag => 'un pagamento';

  @override
  String receiveOneOffExpiresIn(String time) {
    return 'Scade tra $time';
  }

  @override
  String get receiveOneOffLateDepositRepriced =>
      'I depositi in ritardo possono avere un prezzo diverso.';

  @override
  String get quotedReceiveWrongCoinWarning =>
      'Moneta o rete sbagliata? Puoi perdere i tuoi soldi.';

  @override
  String get receiveOneOffNewAddress => 'Ottieni un nuovo indirizzo';

  @override
  String get usdFlowStepCoin => 'Scegli una moneta';

  @override
  String get usdSendAmountSubtitle => 'Quanti dollari stai inviando?';

  @override
  String get usdReceiveTitle => 'Ricevi dollari';

  @override
  String get usdReceivePickCoin =>
      'Scegli cosa ti viene inviato. Arriva nei tuoi dollari.';

  @override
  String get usdReceiveRoutesUnavailable =>
      'Le monete si stanno ancora caricando. Riprova tra poco.';

  @override
  String get usdReceiveCoinsUnavailable =>
      'Nessuna moneta disponibile ora. Controlla la connessione e riprova.';

  @override
  String get usdReceiveShareStep => 'Condividi';

  @override
  String usdReceiveShareSubtitle(String asset, String network) {
    return 'Invia solo $asset su $network a questo indirizzo.';
  }

  @override
  String get usdReceiveCreating => 'Preparazione del tuo indirizzo.';

  @override
  String get receiveAlsoAccepts => 'Accetta anche';

  @override
  String receiveAlsoAcceptsMore(int count) {
    return '+$count';
  }

  @override
  String get receiveCoinsLoading =>
      'Le monete si stanno ancora caricando. Riprova tra poco.';

  @override
  String get receiveAlsoAcceptsSubtitle =>
      'Scegli cosa ti viene inviato. Arriva come bitcoin.';

  @override
  String get receivePickNetwork => 'Quale rete?';

  @override
  String get betAdvancedSale => 'Vendita avanzata';

  @override
  String get betSaleStatusChecked => 'Stato della vendita verificato';

  @override
  String get betSaleStatusCheckedDetail =>
      'Controlla posizioni e ordini aperti per vedere com\'è andata la vendita.';

  @override
  String get betSoldConfirming => 'Venduto · in conferma';

  @override
  String get betSaleNotMatched =>
      'Non c\'erano più acquirenti al tuo prezzo, quindi non è stato venduto nulla. Le tue quote sono al sicuro.';

  @override
  String get betSaleFailedOnChain =>
      'La vendita è stata abbinata ma non è andata a buon fine sulla rete. Le quote sono ancora tue.';

  @override
  String betLimitSellPartial(
      String sold, String total, String price, String remaining) {
    return 'Vendute $sold quote su $total a $price. $remaining quote sono ancora in vendita al tuo prezzo.';
  }

  @override
  String get betSaleSettlingNote =>
      'Regolamento in corso sulla rete. Il tuo saldo si aggiornerà a breve.';

  @override
  String get betPlacingPrediction => 'Invio della previsione…';

  @override
  String get betMatchedConfirming => 'Abbinata · in conferma';

  @override
  String get betSettingUpWallet =>
      'Configurazione del tuo portafoglio Previsioni…';

  @override
  String get betSetupSlow =>
      'Il tuo conto Previsioni è ancora in configurazione. Può richiedere un minuto. Riprova tra poco.';

  @override
  String get betSetupFailed =>
      'Non è stato possibile completare la configurazione del tuo conto Previsioni. I tuoi soldi sono al sicuro. Riprova.';

  @override
  String get betVenueBalanceRefused =>
      'Saldo o autorizzazione insufficienti per questo mercato. I tuoi soldi sono al sicuro. Prova con un importo minore.';

  @override
  String get betVenueSettling =>
      'Polymarket sta ancora regolando un\'operazione precedente sul tuo saldo. I tuoi soldi sono al sicuro. Riprova tra un momento.';

  @override
  String get betDepositStillConverting =>
      'Il tuo deposito è ancora in preparazione. Riprova tra un momento.';

  @override
  String get betPreviousStillPlacing =>
      'La tua ultima previsione è ancora in fase di invio. Controlla il suo stato tra un momento.';

  @override
  String get betApprovingSpend => 'Approvazione…';

  @override
  String betBuyPartialMarket(String bought, String total, String price) {
    return 'Acquistate $bought quote su $total a $price. Non c\'erano altri venditori al tuo prezzo, quindi il resto non è stato acquistato.';
  }

  @override
  String betSellPartialMarket(String sold, String total, String price) {
    return 'Vendute $sold quote su $total a $price. Non c\'erano altri acquirenti al tuo prezzo, quindi il resto non è stato venduto.';
  }

  @override
  String betBuyPartialLimit(String bought, String total, String price) {
    return 'Acquistate $bought quote su $total a $price. Il resto attende al tuo prezzo in Ordini aperti.';
  }

  @override
  String get betBuyNotMatched =>
      'Non c\'erano più venditori al tuo prezzo, quindi non è stato acquistato nulla. Il tuo denaro non è stato speso.';

  @override
  String get betBuyFailedOnChain =>
      'La previsione è stata abbinata ma non è andata a buon fine sulla rete. Il tuo denaro non è stato speso.';

  @override
  String get sendAlsoSendsTo => 'Invia anche a';

  @override
  String get ledgerSellOrderType => 'Tipo di ordine';

  @override
  String get ledgerSellAdvancedFixedNote =>
      'Queste condizioni sono fisse. Il Ledger controlla e firma esattamente questo ordine.';

  @override
  String get betSharesToSell => 'Quote da vendere';

  @override
  String get betPricePerShare => 'Prezzo per quota';

  @override
  String get betOrderDuration => 'Durata';

  @override
  String get betUntilCanceled => 'Fino ad annullamento';

  @override
  String get advancedFillsNow => 'Eseguito subito';

  @override
  String get advancedRests => 'In attesa nel book';

  @override
  String get betLimitOrderFilled => 'Ordine limite eseguito';

  @override
  String betLimitBoughtShares(String shares, String outcome, String price) {
    return 'Acquistate $shares quote di $outcome a $price';
  }

  @override
  String betLimitPriceSteps(String step) {
    return 'Scegli un prezzo a passi di $step.';
  }

  @override
  String betLimitPriceRange(String low, String high) {
    return 'Scegli un prezzo da $low a $high.';
  }

  @override
  String betLimitMinimumShares(String count) {
    return 'L\'ordine più piccolo qui è di $count quote.';
  }

  @override
  String betSharesInOpenOrders(String count) {
    return '$count quote in ordini aperti';
  }

  @override
  String betSellFreeShares(String count) {
    return 'Solo $count quote sono libere da vendere. Il resto è nei tuoi ordini aperti.';
  }

  @override
  String get ordersCancelAllTitle => 'Annullare tutti gli ordini?';

  @override
  String ordersCancelAllBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Questo rimuove $count ordini aperti:',
      one: 'Questo rimuove 1 ordine aperto:',
    );
    return '$_temp0';
  }

  @override
  String get ordersKeep => 'Mantieni ordini';

  @override
  String get betOrderTypeRow => 'Tipo di ordine';

  @override
  String get betReservedRow => 'Riservato';

  @override
  String get betProceedsToPredictions => 'Su Previsioni';

  @override
  String get betYourPosition => 'La tua posizione';

  @override
  String get betAdvancedSaleSellingAll => 'Vendi l\'intera posizione';

  @override
  String get moveWithdrawDestinationHint =>
      'Scegli cosa arriva sul tuo conto di spesa.';

  @override
  String get moveDestDollarsSubtitle => 'Nel tuo saldo in Dollari';

  @override
  String get moveConversionOngoing => 'Conversione in corso';

  @override
  String get quotedReceiveExpired =>
      'Questo indirizzo è scaduto. Non inviare un altro pagamento. Controlla Attività se hai già pagato.';

  @override
  String quotedReceiveExpectedOutput(String amount) {
    return 'Importo previsto in ricezione: $amount';
  }

  @override
  String get quotedReceiveWalletChanged =>
      'Il tuo conto è cambiato. Chiudi e ricomincia.';

  @override
  String get onetimeRefundAddressTitle => 'Indirizzo di restituzione';

  @override
  String get optionalLabel => 'Facoltativo';

  @override
  String get quotedReceiveReturnsTo => 'Restituito a';

  @override
  String activityReturnedTo(String address, String network) {
    return 'Restituito a $address su $network';
  }

  @override
  String stepUpReasonWithdrawWithSourceFee(
      String amount, String fee, String total) {
    return 'Conferma il prelievo di $amount, con una commissione di rete fino a $fee. Addebito massimo: $total.';
  }

  @override
  String get errorCopyActivationFeeUnavailable =>
      'Impossibile verificare la commissione di attivazione della rete. Riprova.';

  @override
  String get errorCopyActivationFeeChanged =>
      'La commissione di attivazione della rete è cambiata. Ricontrolla questo prelievo.';

  @override
  String get errorCopyActivationFeeBalanceRequired =>
      'Lascia 1 USDC disponibile per la commissione di attivazione della rete, poi riprova.';

  @override
  String get salProgressPreparing => 'Preparo la risposta…';

  @override
  String get salProgressReading => 'Leggo la tua domanda…';

  @override
  String get salProgressConnecting => 'Collego i dettagli…';

  @override
  String get salProgressWriting => 'Metto tutto in parole…';

  @override
  String get salProgressChecking => 'Controllo i dettagli…';

  @override
  String get receiveOwnRefundAddress =>
      'Per i rimborsi usa un indirizzo del tuo wallet che non richieda memo o tag.';

  @override
  String get standingDepositsRefund => 'Richiedi rimborso';

  @override
  String get standingDepositsRefundRequested =>
      'Rimborso richiesto. Non è ancora stato inviato.';

  @override
  String get standingDepositsRefundNote =>
      'Restituisci questo deposito a un indirizzo che controlli sulla rete di origine. Possono essere applicate commissioni di rete.';

  @override
  String get standingDepositsOperatorRefund =>
      'Per restituire questo deposito serve l\'intervento del fornitore.';

  @override
  String get standingDepositsUnknownRefund =>
      'Stiamo verificando lo stato del rimborso. Non inviare un\'altra richiesta.';

  @override
  String get activityNeedsReturn => 'Da restituire';

  @override
  String get activityReturnRequested => 'Restituzione richiesta';

  @override
  String get betOrderAcceptedPendingFill =>
      'Ordine accettato. Controlla posizioni e ordini aperti per l\'esecuzione.';

  @override
  String get betAccountUnavailable =>
      'Impossibile verificare il tuo conto Previsioni. Aggiorna Previsioni e riprova.';

  @override
  String get betConnectionUnavailable =>
      'Impossibile raggiungere Polymarket. Controlla la connessione e riprova.';

  @override
  String get betConnectionSlowNotSent =>
      'La tua connessione è lenta e questo ordine non è andato a buon fine.';

  @override
  String get betFeesUnavailable =>
      'Impossibile verificare le commissioni. Aggiorna la stima e riprova.';

  @override
  String get betMarketUnavailable =>
      'Questo mercato non è pronto ad accettare questo ordine. Aggiorna il mercato e riprova.';

  @override
  String get betOrderFormatRejected =>
      'Polymarket ha rifiutato il formato dell\'ordine. Nessun ordine è stato inviato.';

  @override
  String get betBuyLiquidityUnavailable =>
      'Non ci sono abbastanza quote disponibili a questo prezzo. Prova un importo più basso o attendi.';

  @override
  String get betSideMismatchStopped =>
      'L\'ordine non corrispondeva al lato scelto, quindi non è stato piazzato nulla. Controlla la tua scelta e riprova.';

  @override
  String betBuyFillsUpTo(String amount) {
    return 'A questo prezzo ora si possono eseguire fino a $amount. Non è stato acquistato nulla. Prova con questo importo o meno.';
  }

  @override
  String betBuyPriceMoved(String price, String limit) {
    return 'Il prezzo è salito a $price, oltre il tuo limite di $limit, quindi non è stato acquistato nulla. Riprova al nuovo prezzo.';
  }

  @override
  String betSlipMaxAt(String price) {
    return 'Fino a $price per quota';
  }

  @override
  String betRetryAtPrice(String price) {
    return 'Riprova a $price';
  }

  @override
  String betSellPriceMoved(String price, String limit) {
    return 'Il prezzo è sceso a $price, sotto il tuo limite di $limit, quindi non è stato venduto nulla. Riprova al nuovo prezzo.';
  }

  @override
  String get walletsInvestingAndPredictions => 'Investire e Previsioni';

  @override
  String get walletsEvmKey => 'Chiave Investire e Previsioni';

  @override
  String get walletsInvestingAccount => 'Conto Investire';

  @override
  String get walletsInvestingAccountNote =>
      'I tuoi fondi Investire su Hyperliquid si trovano a questo indirizzo. È l\'indirizzo della tua chiave Investire e Previsioni. Puoi condividerlo in sicurezza. Non dà accesso ai tuoi fondi.';

  @override
  String get walletsPredictionsWallet => 'Wallet Previsioni';

  @override
  String get walletsPredictionsWalletNote =>
      'I tuoi fondi Previsioni si trovano in questo smart wallet su Polymarket, controllato dalla tua chiave Investire e Previsioni. Puoi condividerlo in sicurezza. Non dà accesso ai tuoi fondi.';

  @override
  String get walletsEvmNotSetUp => 'Non ancora configurato';

  @override
  String get walletsEvmFormatStandard => 'Formato standard';

  @override
  String get walletsEvmFormatLegacy => 'Formato precedente';

  @override
  String get walletsPrivateKey => 'Chiave privata';

  @override
  String get walletsPrivateKeyWarning =>
      'Chiunque abbia questa chiave controlla i tuoi fondi Investire e Previsioni. Non condividerla mai.';

  @override
  String get walletsShowPrivateKey => 'Mostra chiave';

  @override
  String get walletsPrivateKeyCopied =>
      'Chiave copiata. Gli appunti si svuotano tra 60 secondi.';

  @override
  String get walletsPrivateKeyUnavailable =>
      'Impossibile leggere questa chiave. Riprova.';

  @override
  String get settingsNotifications => 'Notifiche';

  @override
  String get settingsNotificationsOn => 'Attive';

  @override
  String get settingsNotificationsOffTapToTurnOn =>
      'Disattivate · Tocca per attivarle';

  @override
  String get settingsNotificationsOffOpenSystemSettings =>
      'Disattivate · Attivale nelle Impostazioni del dispositivo';

  @override
  String get settingsNotificationsSystemSettingsHint =>
      'Attiva le notifiche di Kute nell\'app Impostazioni del dispositivo.';

  @override
  String get buyUnavailableTitle => 'Acquisto non disponibile';

  @override
  String get buyUnavailableBody =>
      'Al momento non ci sono fornitori di acquisto disponibili.';

  @override
  String get capabilityComingSoon => 'Presto disponibile.';

  @override
  String get capabilityRegionRestricted =>
      'Questa funzione è limitata nella regione in cui sembra trovarsi la tua connessione internet. Se non ti trovi lì, controlla le impostazioni VPN.';

  @override
  String get capabilityUpdateRequired =>
      'Aggiorna Kute all\'ultima versione per usare questa funzione.';

  @override
  String get capabilityDeviceRestricted =>
      'Questa funzione non è disponibile su questo dispositivo.';

  @override
  String get capabilityAccountRestricted =>
      'Questa funzione non è ancora disponibile per il tuo account.';

  @override
  String get capabilityCountryUnknown =>
      'Impossibile verificare la tua regione con Kute. Riprova.';

  @override
  String get capabilityPolicyUnavailable =>
      'Impossibile verificare la disponibilità con Kute. Riprova.';

  @override
  String get capabilityOfflineGrace =>
      'Al momento Kute non è raggiungibile. Questo è ancora disponibile in base al tuo ultimo controllo.';

  @override
  String get capabilityUnavailable =>
      'Questa funzione al momento non è disponibile in Kute.';

  @override
  String leverageCapExceeded(int maxLeverage) {
    return 'Una leva superiore a ${maxLeverage}x non è disponibile nella tua regione.';
  }

  @override
  String providerRegionRestricted(String provider) {
    return '$provider è limitato nella regione in cui sembra trovarsi la tua connessione internet. Se non ti trovi lì, controlla le impostazioni VPN.';
  }

  @override
  String providerAvailabilityUnknown(String provider) {
    return 'Impossibile verificare la disponibilità con $provider. Riprova.';
  }

  @override
  String get tradingNotAvailableInRegion =>
      'Le operazioni non sono disponibili nella tua regione.';

  @override
  String get gateNotAvailableFromConnection =>
      'Non disponibile da questa connessione';

  @override
  String get gatePredictionsUnavailable => 'Previsioni non disponibili';

  @override
  String get gateInvestingUnavailable => 'Investire non disponibile';

  @override
  String get capabilityRegionTitle => 'Non disponibile nella tua regione';

  @override
  String get capabilityNotAvailableNow => 'Non disponibile al momento';

  @override
  String capabilityRegionTitleNamed(String regions) {
    return 'Non disponibile in $regions';
  }

  @override
  String get capabilityRegionCheckVpn =>
      'Se non ti trovi lì, controlla le impostazioni VPN.';

  @override
  String get checkConnection => 'Controlla connessione';

  @override
  String get gateUnavailableTitle => 'Non disponibile';

  @override
  String get ledgerInvestingUnavailable =>
      'Investire con Ledger al momento non è disponibile.';

  @override
  String get ledgerPredictionsUnavailable =>
      'Previsioni con Ledger al momento non è disponibile.';

  @override
  String get salActionUnavailable => 'Questa azione non è disponibile.';

  @override
  String get salPredictionMarketUnavailable =>
      'Questo mercato di previsione non è disponibile.';

  @override
  String get salMarketUnavailable => 'Questo mercato non è disponibile.';

  @override
  String get salOpenFromOrder =>
      'Apri Chiedi a Sal dall\'ordine per usare quel controllo.';

  @override
  String get salCouldNotOpenMarket =>
      'Impossibile aprire quel mercato. Riprova.';

  @override
  String get sendUnsupportedAddressFormat =>
      'Formato dell\'indirizzo non supportato o non valido';

  @override
  String get errorCopyDepositTermsChanged =>
      'Le condizioni del deposito sono cambiate. Riprova.';

  @override
  String get errorCopyReusableDepositTermsChanged =>
      'Le condizioni del deposito riutilizzabile sono cambiate. Usa un indirizzo di deposito monouso.';

  @override
  String get errorCopyFeesUnavailable =>
      'Impossibile caricare le commissioni. Riprova.';

  @override
  String get errorCopyWalletNameLength =>
      'Inserisci un nome per il wallet di massimo 60 caratteri.';

  @override
  String get errorCopyUnsupportedAddressType =>
      'Scegli un tipo di indirizzo Bitcoin supportato.';

  @override
  String get errorCopyInvalidTwelveWords =>
      'Inserisci una frase di recupero valida di 12 parole.';

  @override
  String get feeUiEstimatedFees => 'Commissioni stimate';

  @override
  String get feeUiNetworkActivation => 'Attivazione sulla rete';

  @override
  String get feeUiNetworkActivationUpTo => 'Attivazione sulla rete (fino a)';

  @override
  String get feeUiFeeSettingsUnavailable =>
      'Impostazioni delle commissioni non disponibili';

  @override
  String get fillExecutionPrice => 'Prezzo di esecuzione';

  @override
  String get fillDirection => 'Direzione';

  @override
  String get fillId => 'ID esecuzione';

  @override
  String get ledgerTotalWithdrawal => 'Prelievo totale';

  @override
  String get hlFillLiquidated => 'Posizione liquidata';

  @override
  String get hlFillBoughtAsset => 'Asset acquistato';

  @override
  String get hlFillSoldAsset => 'Asset venduto';

  @override
  String get hlFillOpened => 'Posizione aperta';

  @override
  String get hlFillClosed => 'Posizione chiusa';

  @override
  String get hlFillReversed => 'Posizione invertita';

  @override
  String get hlFillAdded => 'Posizione aumentata';

  @override
  String get hlFillReduced => 'Posizione ridotta';

  @override
  String get hlFillTradeFilled => 'Operazione eseguita';

  @override
  String notificationsNewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nuove notifiche',
      one: '1 nuova notifica',
    );
    return '$_temp0';
  }

  @override
  String get notificationsSheetTitle => 'Le tue notifiche';

  @override
  String get notificationsLoadFailedRetry =>
      'Impossibile caricare le notifiche. Riprova';

  @override
  String get notificationsEmpty =>
      'Qui appaiono le previsioni regolate e le operazioni chiuse.';

  @override
  String get hlActivityRefreshFailedRetry =>
      'Impossibile aggiornare le operazioni. Riprova';

  @override
  String poweredByProvider(String provider) {
    return 'Con tecnologia $provider';
  }

  @override
  String comingSoonWorkingOn(String title) {
    return 'Stiamo lavorando per portare $title su Kute. Resta sintonizzato!';
  }

  @override
  String pendingDepositArriving(String amount) {
    return '≈ $amount in arrivo · deposito in elaborazione';
  }

  @override
  String pendingWithdrawalLeaving(String amount) {
    return '≈ $amount in uscita · prelievo in elaborazione';
  }

  @override
  String get btcPredictPriceToBeat => 'Prezzo da battere';

  @override
  String get liveBadge => 'Live';

  @override
  String get addWalletCreateNew => 'Crea nuovo wallet';

  @override
  String get addWalletCreateNewSubtitle =>
      'Configurazione immediata per le spese di tutti i giorni.';

  @override
  String get addWalletRecover => 'Recupera wallet';

  @override
  String get addWalletRecoverSubtitle =>
      'Ripristina con le 12/24 parole di recupero.';

  @override
  String get addWalletSeedSignerSubtitle => 'Firmatario air-gapped fai da te';

  @override
  String get addWalletKruxSubtitle => 'Firmatario air-gapped open source';

  @override
  String get addWalletOther => 'Altro wallet';

  @override
  String get addWalletOtherSubtitle => 'Codice QR, file o copia e incolla';

  @override
  String get addWalletTrackSubtitle =>
      'Monitora qualsiasi indirizzo Bitcoin (sola lettura).';

  @override
  String addWalletImportDevice(String device) {
    return 'Importa $device';
  }

  @override
  String get addWalletImportWallet => 'Importa wallet';

  @override
  String get btcSetupSubtitle =>
      'Crea un nuovo wallet o ripristinane uno che hai già.';

  @override
  String get btcSetupCreateSubtitle =>
      'Un wallet separato con una nuova frase di recupero di 12 parole.';

  @override
  String get btcSetupRecoverTitle => 'Recupera con 12 parole';

  @override
  String get btcSetupRecoverSubtitle =>
      'Ripristina il tuo wallet Bitcoin con la sua frase di recupero.';

  @override
  String get btcSetupUnlockFirst =>
      'Sblocca Kute prima di aggiungere un wallet.';

  @override
  String get btcSetupCreateFailed =>
      'Impossibile creare il wallet Bitcoin. Controlla il nome e riprova.';

  @override
  String get btcSetupCreateTitle => 'Crea wallet Bitcoin';

  @override
  String get btcSetupCreateBody =>
      'Invia e ricevi Bitcoin con una frase di recupero separata di 12 parole.';

  @override
  String get btcSetupBackupTitle => 'Fai il backup delle tue 12 parole';

  @override
  String get btcSetupBackupBody =>
      'Scrivile in un posto sicuro. Ti servono per recuperare questo wallet.';

  @override
  String get btcSetupCreateOrRecover => 'Crea o recupera con 12 parole';

  @override
  String get kuteTagline01 =>
      'Il vecchio sistema non è stato creato per te. Così ne abbiamo creato uno nuovo.';

  @override
  String get kuteTagline02 =>
      'Hanno reso il denaro complicato. Noi l\'abbiamo reso semplice.';

  @override
  String get kuteTagline03 =>
      'Non ti serve un permesso per costruire ricchezza.';

  @override
  String get kuteTagline04 => 'I tuoi soldi. Il tuo futuro. Le tue regole.';

  @override
  String get kuteTagline05 =>
      'Possiedi un po\' oggi. Possiedi il tuo futuro domani.';

  @override
  String get kuteTagline06 =>
      'Smetti di affittare il tuo futuro. Inizia a possederlo.';

  @override
  String get kuteTagline07 => 'Il futuro appartiene a chi lo costruisce.';

  @override
  String get kuteTagline08 => 'Non sei in ritardo. Stai solo iniziando.';

  @override
  String get kuteTagline09 => 'Le grandi cose iniziano in piccolo.';

  @override
  String get kuteTagline10 =>
      'La parte più difficile è iniziare. L\'hai già fatto.';

  @override
  String get kuteTagline11 =>
      'I giorni migliori non arrivano da soli. Li stai costruendo tu.';

  @override
  String get kuteTagline12 =>
      'Il momento migliore per iniziare era ieri. Il secondo migliore è adesso.';

  @override
  String get splashTagline => 'Il cambiamento inizia da te';

  @override
  String get shareCodeTitle => 'Invita amici, guadagnate insieme';

  @override
  String get shareCodeStartUsing => 'Inizia a usare Kute';

  @override
  String get shareCodeSettingUp => 'Preparazione del tuo codice…';

  @override
  String get shareCodeTimedOut =>
      'Il tuo codice è in fase di creazione. Lo trovi sempre in Impostazioni → Programma inviti.';

  @override
  String get referrerCaptureInvalid =>
      'Non siamo riusciti a verificare il tuo codice invito. Se ne hai uno, inseriscilo a mano.';

  @override
  String get referrerCodeNotFound =>
      'Non abbiamo trovato quel codice. Ricontrollalo con il tuo amico.';

  @override
  String get referrerCodeNetwork =>
      'Impossibile verificare il codice. Controlla la connessione e riprova.';

  @override
  String referrerPartnerInvite(String tier) {
    return 'Invito partner $tier';
  }

  @override
  String get referrerGotCode => 'Hai il codice di un amico?';

  @override
  String get referrerCodeAdded => 'Codice aggiunto';

  @override
  String get referrerAddLater =>
      'Puoi anche aggiungerlo più tardi da Impostazioni → Programma inviti (entro 7 giorni).';

  @override
  String get referrerSkip => 'Salta, non ho un codice';

  @override
  String get recoverBtcFailed =>
      'Impossibile recuperare il wallet Bitcoin. Controlla le 12 parole e riprova.';

  @override
  String get recoverOriginalAddressType => 'Tipo di indirizzo originale';

  @override
  String get recoverOriginalAddressTypeSubtitle =>
      'Scegli il tipo usato dal wallet che stai ripristinando.';

  @override
  String recoverAddressesStartWith(String prefix) {
    return 'Gli indirizzi iniziano con $prefix';
  }

  @override
  String recoverPasskeyCreated(String date) {
    return 'Creato il $date';
  }

  @override
  String get recoverFoundOnDevice =>
      'Trovato su questo dispositivo. Verifica che il saldo sia corretto prima di ripristinare.';

  @override
  String get recoverOlderVersionSection =>
      'Da una versione precedente su questo telefono';

  @override
  String get recoverOlderVersionWallet =>
      'Portafoglio da una versione precedente';

  @override
  String get recoverOlderVersionNeedsPin =>
      'Si apre con il PIN usato da quella versione';

  @override
  String get recoverOlderVersionIcloud => 'Salvata nel portachiavi iCloud';

  @override
  String get recoverOlderVersionEnterPin =>
      'Inserisci il PIN usato da quella versione';

  @override
  String get recoverOlderVersionFailed =>
      'Impossibile ripristinare questa copia.';

  @override
  String get restoreRescueOfferBody =>
      'Su questo telefono ci sono ancora copie dei tuoi portafogli da una versione precedente di Kute. Usarle invece di ricominciare da capo?';

  @override
  String get restoreRescueOfferConfirm => 'Usa le copie salvate';

  @override
  String recoverConfirmWallet(String wallet) {
    return 'Conferma per aprire $wallet.';
  }

  @override
  String get btcSetupCreateTitleShort => 'Crea nuovo wallet';

  @override
  String get btcSetupWalletNameHint => 'Nome del wallet';

  @override
  String get salControlUnavailable =>
      'Quel controllo non è disponibile in questa schermata.';

  @override
  String get salChatWith => 'Chatta con Sal';

  @override
  String get salUnavailable => 'Sal non è disponibile al momento.';

  @override
  String get salDisclaimer =>
      'Informazioni fattuali generate da IA. Non è una consulenza sugli investimenti.';

  @override
  String get salAskQuestionHint => 'Fai una domanda';

  @override
  String get salStopResponse => 'Interrompi risposta';

  @override
  String get salSendQuestion => 'Invia domanda';

  @override
  String get salPrivateDetailsRemoved => 'Dati privati rimossi';

  @override
  String get salPrivateInputBlocked =>
      'Rimuovi i dati privati come indirizzi dei wallet, frasi di recupero, indirizzi email o importi del tuo conto, poi fai una domanda generale.';

  @override
  String get salAlreadyAccepted =>
      'Questa domanda era già stata accettata. Non ha usato un\'altra domanda del tuo limite giornaliero.';

  @override
  String get salResponseStopped => 'Risposta interrotta.';

  @override
  String get salResponseStoppedEarly =>
      'Risposta interrotta prima del completamento.';

  @override
  String get salResetNextDaily => 'al prossimo rinnovo giornaliero';

  @override
  String salResetAt(String time, String day, String month) {
    return 'alle $time del $day/$month';
  }

  @override
  String salDailyLimit(String reset) {
    return 'Hai usato le domande di oggi. Il limite si rinnova $reset. Puoi comunque cercare tra i mercati.';
  }

  @override
  String salRetryInMinutes(int minutes) {
    return 'tra circa $minutes minuti';
  }

  @override
  String get salRetryInAMinute => 'tra circa un minuto';

  @override
  String get salRetryInAMoment => 'tra poco';

  @override
  String salRateLimited(String when) {
    return 'Per ora hai raggiunto il limite di domande. Chiedi di nuovo $when.';
  }

  @override
  String get salCouldNotCompose =>
      'Scusa, non sono riuscito a preparare una risposta ora. Puoi riformulare?';

  @override
  String get salStubReceiveLightning =>
      'In Kute, tocca Ricevi e seleziona il wallet di spesa. Puoi condividere il suo indirizzo Lightning o il QR. Per chiedere un importo preciso, apri “Altre opzioni”, scegli “Richiedi un importo”, inserisci l\'importo e tocca “Crea richiesta”. Condividi la richiesta o il QR con chi invia. Un normale conto Bitcoin, hardware o in sola lettura riceve on-chain. Seleziona il wallet di spesa per ricevere con Lightning.';

  @override
  String get salStubReceiveBitcoin =>
      'In Kute, tocca Ricevi e seleziona il conto che deve ricevere i Bitcoin. Condividi il suo indirizzo Bitcoin o il QR con chi invia. Il wallet di spesa supporta anche Lightning. Un normale conto Bitcoin riceve direttamente on-chain.';

  @override
  String get salStubSendBuy =>
      'In Kute, tocca Ricevi per ottenere Bitcoin da un altro wallet. Per comprare, tocca Acquista nella Home e segui il percorso di acquisto con Cash App. Per inviare, tocca Invia, seleziona il conto di origine, inserisci l\'importo, poi scansiona o incolla il destinatario in “Invia a”. Controlla destinazione e commissione, poi conferma il pagamento. I normali conti Bitcoin inviano on-chain. Il wallet di spesa supporta anche Lightning. Aprire una posizione in Investire su bitcoin non mette Bitcoin in un wallet.';

  @override
  String get salStubWallets =>
      'Kute ha un wallet di spesa per Bitcoin e Lightning. In Aggiungi conto, “Wallet Bitcoin” crea un conto on-chain separato con una nuova frase di recupero di 12 parole, oppure recupera una frase esistente. Il suo backup appare a parte nelle frasi di recupero. I conti in sola lettura monitorano Bitcoin senza conservare chiavi di firma. Tieni private tutte le parole di recupero e inseriscile solo nella schermata di recupero del wallet, mai in Sal.';

  @override
  String get salStubLimitOrder =>
      'Un ordine limite fissa il prezzo massimo che paghi quando compri o il prezzo minimo che accetti quando vendi. Può essere eseguito in parte o restare non eseguito se il mercato non raggiunge quel prezzo.';

  @override
  String get salStubLeverage =>
      'La leva crea un\'esposizione superiore al margine che sostiene una posizione. Amplifica guadagni e perdite. La liquidazione può avvenire quando il margine non soddisfa più il requisito di mantenimento del mercato.';

  @override
  String get salStubFunding =>
      'I contratti perpetui non hanno scadenza. I pagamenti di funding tra posizioni long e short aiutano a mantenere il prezzo del contratto vicino al prezzo di riferimento. Il tasso e chi paga possono cambiare.';

  @override
  String get salStubRecoveryPhrase =>
      'Una frase di recupero può ripristinare l\'accesso a un wallet. Chi la possiede può riuscire a controllare il wallet. Tienila privata e non incollarla mai in Sal o in una chat di supporto.';

  @override
  String get salStubApy =>
      'L\'APY indica un rendimento annualizzato che include la capitalizzazione. Un tasso mostrato può cambiare e non garantisce rendimenti futuri.';

  @override
  String get salStubPredictionMarket =>
      'Un mercato di previsione negozia contratti legati a un evento definito. Le regole di risoluzione pubblicate dal mercato determinano il risultato. I prezzi riflettono l\'attività di negoziazione e non garantiscono l\'esito.';

  @override
  String get salStubStocksPerps =>
      'Un\'azione rappresenta una quota di proprietà di una società. Un contratto perpetuo è un derivato senza scadenza e può comportare funding e rischio di liquidazione. Un perpetuo legato a un\'azione non dà la proprietà delle azioni della società.';

  @override
  String get salStubOffline =>
      'Sal non riesce a ottenere informazioni pubbliche aggiornate in questo momento. Riprova tra poco. Puoi comunque fare una domanda generale su tipi di ordine, leva o mercati di previsione.';

  @override
  String get salStubLiveUnavailable =>
      'Le informazioni in tempo reale non sono disponibili.';

  @override
  String searchNoResultsFor(String query) {
    return 'Nessun risultato per “$query”';
  }

  @override
  String get searchTypeToSearchMarkets => 'Scrivi per cercare mercati';

  @override
  String get searchMarketsHint => 'Cerca mercati';

  @override
  String get searchYourWallet => 'Cerca nel tuo wallet';

  @override
  String get searchNoMatchingActivity => 'Nessuna attività corrispondente';

  @override
  String searchYourPosition(String outcome) {
    return 'La tua posizione · $outcome';
  }

  @override
  String searchMoreWaysToTrade(int count, String ticker) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Altri $count modi per fare trading su $ticker',
      one: '1 altro modo per fare trading su $ticker',
    );
    return '$_temp0';
  }

  @override
  String get searchSearchingMarkets => 'Ricerca dei mercati…';

  @override
  String get searchFilterAll => 'Tutto';

  @override
  String get searchSearching => 'Ricerca in corso…';

  @override
  String get salViewMarket => 'Vedi mercato';

  @override
  String get salPredictionsMarket => 'Mercato Previsioni';

  @override
  String get salMarket => 'Mercato';

  @override
  String get salStockLinkedInvestingMarket =>
      'Mercato Investire legato ad azioni';

  @override
  String get salCryptoInvestingMarket => 'Mercato Investire crypto';

  @override
  String get salSpotMarket => 'Mercato spot';

  @override
  String get salStockLinkedSpotMarket => 'Mercato spot legato ad azioni';

  @override
  String get salInvestingMarket => 'Mercato Investire';

  @override
  String salSemanticsLabel(String label) {
    return 'Sal. $label';
  }

  @override
  String get salSectionPublicActivity => 'Attività pubblica';

  @override
  String get salMarkPrice => 'Prezzo mark';

  @override
  String get salResolutionRules => 'Regole di risoluzione';

  @override
  String get salStockLinkedDisclaimer =>
      'Prodotto legato ad azioni, non dà la proprietà delle azioni sottostanti.';

  @override
  String salAsOf(String date) {
    return 'Al $date';
  }

  @override
  String get salShowLess => 'Mostra meno';

  @override
  String salShowMore(int count) {
    return 'Mostra altri $count';
  }

  @override
  String salTransactionDate(String date) {
    return 'Transazione: $date';
  }

  @override
  String salDisclosedDate(String date) {
    return 'Comunicato: $date';
  }

  @override
  String get salCouldNotOpenSource => 'Impossibile aprire questa fonte.';

  @override
  String get tnPredictionWon => 'Previsione vinta';

  @override
  String get tnPredictionLost => 'Previsione persa';

  @override
  String get tnPredictionSettled => 'Previsione regolata';

  @override
  String get tnPredictionBought => 'Previsione acquistata';

  @override
  String get tnPredictionSold => 'Previsione venduta';

  @override
  String get tnTradeClosedProfit => 'Operazione chiusa in profitto';

  @override
  String get tnTradeClosed => 'Operazione chiusa';

  @override
  String get tnClosingFill => 'Esecuzione di chiusura';

  @override
  String get tnSettlementPayout => 'Pagamento del regolamento';

  @override
  String get tnPositionCostBasis => 'Costo di carico della posizione';

  @override
  String get tnReturnLessCost => 'Rendimento meno il costo di carico';

  @override
  String get tnProfitDetails => 'Dettagli del profitto';

  @override
  String get tnFeesMayAffect =>
      'Altre commissioni possono incidere sul profitto netto';

  @override
  String get tnResult => 'Risultato';

  @override
  String get tnCheckClaimStatus =>
      'Apri Posizioni per verificare lo stato della riscossione';

  @override
  String get tnNetProfit => 'Profitto netto';

  @override
  String get tnTradingPnl => 'Profitti delle operazioni';

  @override
  String get tnAllTradingFees => 'Tutte le commissioni di negoziazione';

  @override
  String get tnFunding => 'Funding ricevuto / pagato';

  @override
  String get tnIncludes => 'Include';

  @override
  String get tnIncludesAllCloses =>
      'Apertura, chiusure parziali e chiusura finale';

  @override
  String get tnClosedPnlExchange => 'Profitti chiusi (piattaforma)';

  @override
  String get tnFillFee => 'Commissione di esecuzione';

  @override
  String get tnFilledSize => 'Quantità eseguita';

  @override
  String get tnFillPrice => 'Prezzo di esecuzione';

  @override
  String get tnAccounting => 'Contabilizzazione';

  @override
  String get tnSeeTradeHistory =>
      'Vedi lo storico delle operazioni per tutte le commissioni e il funding';

  @override
  String get tnClaimCredited => 'Riscossione accreditata';

  @override
  String get tnAverageFillPrice => 'Prezzo medio di esecuzione';

  @override
  String get tnTransaction => 'Transazione';

  @override
  String get tnFullPosition => 'Posizione completa';

  @override
  String get tnPrediction => 'Previsione';

  @override
  String txValueAtTx(String value, String change) {
    return 'Valore alla tx: $value  ($change%)';
  }

  @override
  String get txTypeToken => 'Token';

  @override
  String get txTypeOnChainWithdrawal => 'Prelievo on-chain';

  @override
  String get txTypeOnChain => 'On-chain';

  @override
  String get txTypeUnknown => 'Sconosciuto';

  @override
  String get openInvestPlacementFailed => 'Invio non riuscito';

  @override
  String get openInvestUpdatingPosition => 'Aggiornamento della posizione…';

  @override
  String get openInvestOpenPredictions => 'Previsioni aperte';

  @override
  String get openInvestPositionsUnavailable => 'Posizioni non disponibili';

  @override
  String get openInvestNoOpenPredictions => 'Nessuna previsione aperta';

  @override
  String get openInvestNoOpenInvestments => 'Nessun investimento aperto';

  @override
  String openInvestHeld(String amount) {
    return '$amount detenuti';
  }

  @override
  String get walletNotFound => 'Wallet non trovato';

  @override
  String get settingsSupportInfo => 'Info per il supporto';

  @override
  String get settingsAppVersion => 'Versione dell\'app';

  @override
  String get settingsAffiliateId => 'Numero utente';

  @override
  String get settingsAffiliateIdNotRegistered => 'Non ancora registrato';

  @override
  String get feeVendorLightningRouting => 'Instradamento Lightning';

  @override
  String liveSince(String time) {
    return 'dalle $time';
  }

  @override
  String get jadeBluetoothPermission =>
      'Permesso Bluetooth negato. Attivalo nelle Impostazioni.';

  @override
  String get jadeBluetoothOff =>
      'Bluetooth non disponibile. Attiva il Bluetooth e riprova.';

  @override
  String get jadeScanFailed => 'Ricerca Bluetooth non riuscita. Riprova.';

  @override
  String get jadeDisconnected => 'Jade scollegato. Ricollegalo e riprova.';

  @override
  String get jadePinAuthFailed =>
      'Autenticazione con PIN non riuscita. Riprova.';

  @override
  String get jadeNotConnected => 'Jade non collegato o non autenticato';

  @override
  String get jadeCancelledOnDevice =>
      'Operazione annullata sul dispositivo Jade.';

  @override
  String get jadeBadParams => 'Parametri non validi inviati al Jade. Riprova.';

  @override
  String get jadeCommunicationError =>
      'Errore di comunicazione con il Jade. Ricollegalo.';

  @override
  String get jadeLocked => 'Il Jade non è sbloccato. Inserisci il PIN.';

  @override
  String get jadeWrongPin =>
      'PIN errato. Nota: 3 tentativi falliti ripristinano il dispositivo.';

  @override
  String get jadeNotAJade =>
      'Il dispositivo non è un Blockstream Jade. Controlla il dispositivo.';

  @override
  String get jadeNotFound =>
      'Nessun Jade trovato. Verifica che:\n1. Il Jade sia acceso\n2. Il Bluetooth sia attivo sul Jade e sul telefono\n\nSuggerimento: puoi anche usare la modalità QR per scansionare il tuo xpub.';

  @override
  String get jadePinServerUnreachable =>
      'Impossibile raggiungere il server PIN. Controlla la connessione internet o usa la modalità QR.';

  @override
  String get jadePinServerEmpty =>
      'Il server PIN ha restituito una risposta vuota. Controlla la connessione internet o prova la modalità QR.';

  @override
  String get jadePinServerBlockstream =>
      'Impossibile raggiungere il server PIN di Blockstream. Controlla la connessione internet o usa invece la modalità QR.';

  @override
  String get betConfirmedAppearing =>
      'Confermata. Sta per apparire nelle tue previsioni…';

  @override
  String get hlDepositArrivedPricesMoved =>
      'Il tuo deposito è arrivato. I prezzi sono cambiati dalla tua conferma. Riapri l\'ordine per inviarlo.';

  @override
  String get hlFundsTimeout => 'I fondi non sono arrivati in tempo. Riprova.';

  @override
  String get betAutofireFundsTimeout =>
      'I tuoi fondi sono al sicuro nel saldo Polymarket, ma non è stato possibile piazzare la previsione in automatico. Apri Previsioni e tocca per piazzarla di nuovo. Dovrebbe essere istantaneo.';

  @override
  String get betAutofireBookUnavailable =>
      'Impossibile raggiungere Polymarket per piazzare la previsione. I tuoi fondi sono al sicuro nel saldo Polymarket. Riprova.';

  @override
  String get moveInvestingDepositsUnavailable =>
      'I depositi in Investire non sono momentaneamente disponibili.';

  @override
  String get movePredictionsWalletNotReady =>
      'Il wallet Previsioni non è ancora pronto.';

  @override
  String get predictionsUnreachableNothingSent =>
      'Al momento non è possibile raggiungere Previsioni. Non è stato inviato nulla. Controlla la connessione e riprova.';

  @override
  String get moveDepositRouteUnavailable =>
      'Questo percorso di deposito non è momentaneamente disponibile. Riprova più tardi.';

  @override
  String get moveWalletNotReady =>
      'Wallet non ancora pronto. Riprova tra poco.';

  @override
  String get moveSelectCurrency => 'Seleziona valuta';

  @override
  String get moveLedgerMakeFundsAvailable =>
      'Apri Previsioni e scegli Rendi disponibili i fondi per confermare sul Ledger.';

  @override
  String get moveEstimatedConversionCost => 'Costo di conversione stimato';

  @override
  String get moveNotQuoted => 'Senza preventivo';

  @override
  String get moveCashAppMayCharge =>
      'Cash App può applicare commissioni aggiuntive.';

  @override
  String get moveAvailableCaption => 'disponibili';

  @override
  String moveFeeAbout(String amount) {
    return 'Commissione di circa $amount';
  }

  @override
  String moveActionWithAmount(String action, String amount) {
    return '$action $amount';
  }

  @override
  String moveAmountFrom(String amount, String source) {
    return '$amount da $source';
  }

  @override
  String moveAmountTo(String amount, String destination) {
    return '$amount a $destination';
  }

  @override
  String get moveBankComingSoon => 'I bonifici bancari arriveranno presto.';

  @override
  String get moveShownBeforeSigning => 'Mostrata prima della firma';

  @override
  String get movePurchaseFee => 'Commissione di acquisto';

  @override
  String get moveAddFunds => 'Aggiungi fondi';

  @override
  String get moveHintAWallet => 'un wallet';

  @override
  String moveHintTwo(String first, String second) {
    return '$first o $second';
  }

  @override
  String moveHintFrom(String list) {
    return 'Scegli da dove arriva il denaro: $list.';
  }

  @override
  String get moveBuyFrom => 'Compra da';

  @override
  String get moveMoveFrom => 'Sposta da';

  @override
  String get moveMoveTo => 'Sposta su';

  @override
  String get moveSelectedBadge => 'SELEZIONATO';

  @override
  String durationShortMinutes(int count) {
    return '$count min';
  }

  @override
  String get predictLiveRound => 'Round live';

  @override
  String predictUpOrDown(String asset, int minutes) {
    return '$asset Sale o Scende $minutes min';
  }

  @override
  String predictTargetPrice(String price) {
    return 'Obiettivo $price';
  }

  @override
  String get predictPastRounds => 'Round precedenti';

  @override
  String get predictNoOpenMarketsCategory =>
      'Al momento non ci sono mercati aperti in questa categoria';

  @override
  String predictSharesCount(String count) {
    return '$count quote';
  }

  @override
  String predictStartsIn(String time) {
    return 'Inizia tra $time';
  }

  @override
  String predictLiveEndsIn(String time) {
    return 'Live · Termina tra $time';
  }

  @override
  String predictEndsIn(String time) {
    return 'Termina tra $time';
  }

  @override
  String get predictYesChance => 'Probabilità del Sì';

  @override
  String predictOutcomeLeading(String outcome) {
    return '$outcome in testa';
  }

  @override
  String get betSlipBalanceUpdating => 'Aggiornamento del saldo…';

  @override
  String betSlipAvailableAmount(String amount) {
    return 'Disponibili $amount';
  }

  @override
  String get betSlipAdvancedTitle => 'Previsione avanzata';

  @override
  String betSlipLimitAt(String price) {
    return 'Limite · $price';
  }

  @override
  String get betSlipLimitExplainer =>
      'Resta al tuo prezzo finché non viene eseguito o lo annulli. Potrebbe non essere mai eseguito.';

  @override
  String betSlipMarketExplainer(String slippage) {
    return 'Viene eseguito subito al prezzo di mercato attuale, pagando fino al $slippage% in più se il prezzo si muove prima del completamento.';
  }

  @override
  String get slipExpertSettings => 'Impostazioni avanzate';

  @override
  String get betSlipEstimatedShares => 'Quote stimate';

  @override
  String get betSlipFromPredictions => 'Da Previsioni';

  @override
  String marketCardStartsIn(String time) {
    return 'Inizia tra $time';
  }

  @override
  String marketCardStartsOn(String date) {
    return 'Inizia il $date';
  }

  @override
  String get marketCardSoon => 'a breve';

  @override
  String get pmOrdersConnectLedger =>
      'Collega le operazioni Previsioni per questo Ledger per caricare gli ordini.';

  @override
  String get pmOrdersCancelAllFailed =>
      'Impossibile annullare tutti gli ordini. Riprova.';

  @override
  String get ordersCancelAll => 'Annulla tutti';

  @override
  String get betHistoryTitle => 'Storico previsioni';

  @override
  String get betHistoryEmpty => 'Ancora nessuna previsione';

  @override
  String get betHistoryEmptyBody =>
      'Qui appariranno le tue previsioni piazzate, vinte e perse.';

  @override
  String groupNoMatchesIn(String title) {
    return 'Nessun risultato in $title';
  }

  @override
  String groupSearchIn(String title) {
    return 'Cerca in $title';
  }

  @override
  String get clearRulesTitle => 'Regole del mercato';

  @override
  String get clearRulesUnavailable =>
      'Non è stato possibile caricare ora le regole di risoluzione complete. Puoi comunque chiudere questa posizione.';

  @override
  String get marketResolved => 'Mercato risolto';

  @override
  String get slipDependsOnPosition => 'Dipende dalla tua posizione aperta';

  @override
  String get slipEnterLimitPrice => 'Inserisci un prezzo limite.';

  @override
  String get slipEnterStartEndPrices =>
      'Inserisci il prezzo iniziale e finale.';

  @override
  String get slipScaleMinOrders => 'Uno scale richiede almeno 2 ordini.';

  @override
  String get slipTwapDurationRange =>
      'La durata deve essere tra 5 minuti e 7 giorni.';

  @override
  String get slipEnterTriggerPrice => 'Inserisci un prezzo di attivazione.';

  @override
  String get slipTpAboveEntry =>
      'Il take-profit deve essere sopra l\'ingresso.';

  @override
  String get slipTpBelowEntry =>
      'Il take-profit deve essere sotto l\'ingresso.';

  @override
  String get slipSlBelowEntry => 'Lo stop-loss deve essere sotto l\'ingresso.';

  @override
  String get slipSlAboveEntry => 'Lo stop-loss deve essere sopra l\'ingresso.';

  @override
  String get slipTrailingBelow100 =>
      'Inserisci una distanza di trailing inferiore al 100%.';

  @override
  String get slipEnterTrailingDistance => 'Inserisci una distanza di trailing.';

  @override
  String get slipEnterActivationPrice => 'Inserisci un prezzo di attivazione.';

  @override
  String slipYouHold(String size, String coin, String value) {
    return 'Possiedi $size $coin ($value).';
  }

  @override
  String slipYouHoldNone(String coin) {
    return 'Non possiedi $coin da vendere.';
  }

  @override
  String get slipWaitingForPrice => 'In attesa di un prezzo…';

  @override
  String slipAdvancedTitle(String side, String coin) {
    return '$side $coin · Avanzato';
  }

  @override
  String get slipMarketOrder => 'Ordine a mercato';

  @override
  String get slipLimitOrder => 'Ordine limite';

  @override
  String get slipReduceOnly => 'Solo riduzione';

  @override
  String get slipTakeProfitStopLoss => 'Take profit / stop loss';

  @override
  String get slipPostOnly => 'Solo maker';

  @override
  String slipMaxSlippageSummary(String percent) {
    return 'Slippage massimo $percent%';
  }

  @override
  String get slipScaleOrder => 'Ordine scale';

  @override
  String get slipStopLimit => 'Stop limite';

  @override
  String get slipStopMarket => 'Stop a mercato';

  @override
  String get slipTakeLimit => 'Take limite';

  @override
  String get slipTakeMarket => 'Take a mercato';

  @override
  String get slipTwapOrder => 'Ordine TWAP';

  @override
  String get slipScale => 'Scale';

  @override
  String get slipProtectPosition => 'Proteggi questa posizione';

  @override
  String get slipAttachTrailing => 'Aggiungi trailing stop';

  @override
  String get slipTrailingExplainLong =>
      'Segue il massimo e vende la posizione quando il prezzo scende della tua distanza. Viene inviato appena l\'ordine è eseguito.';

  @override
  String get slipTrailingExplainShort =>
      'Segue il minimo e ricompra la posizione quando il prezzo sale della tua distanza. Viene inviato appena l\'ordine è eseguito.';

  @override
  String get slipPercent => 'Percentuale';

  @override
  String get slipDistancePercent => 'Distanza (%)';

  @override
  String get slipDistance => 'Distanza';

  @override
  String get slipActivationPrice => 'Prezzo di attivazione';

  @override
  String get slipStartFollowingAtPrice => 'Inizia a seguire da un prezzo';

  @override
  String slipTrailingNotPlaced(String reason) {
    return 'L\'ordine è stato eseguito, ma il trailing stop non è stato inviato: $reason';
  }

  @override
  String get slipCross => 'Cross';

  @override
  String get slipIsolated => 'Isolato';

  @override
  String slipMaxLeverage(String leverage) {
    return 'Max ${leverage}x';
  }

  @override
  String get slipIsolatedOnly =>
      'Solo margine isolato. Questo mercato non supporta il margine cross.';

  @override
  String slipHeld(String amount) {
    return 'Detenuti: $amount';
  }

  @override
  String get slipTotalMargin => 'Margine totale';

  @override
  String get slipStartPrice => 'Prezzo iniziale';

  @override
  String get slipEndPrice => 'Prezzo finale';

  @override
  String get slipNumberOfOrders => 'Numero di ordini';

  @override
  String get slipTwapMinutes => 'Durata (minuti, min. 5)';

  @override
  String get slipRandomizeTiming => 'Tempi casuali per i sotto-ordini';

  @override
  String get slipTriggerPrice => 'Prezzo di attivazione';

  @override
  String get slipPostOnlyOption => 'Solo maker (post-only, ALO)';

  @override
  String get slipReduceOnlyOption =>
      'Solo riduzione (non apre mai una nuova posizione)';

  @override
  String get slipTimeInForce => 'Validità';

  @override
  String get slipAttachTpSl => 'Aggiungi take-profit / stop-loss';

  @override
  String get slipTakeProfitPrice => 'Prezzo di take-profit';

  @override
  String get slipStopLossPrice => 'Prezzo di stop-loss';

  @override
  String get slipVerbBuys => 'compra';

  @override
  String get slipVerbSells => 'vende';

  @override
  String get slipVerbGoesLong => 'va long su';

  @override
  String get slipVerbGoesShort => 'va short su';

  @override
  String get slipMarginCross => 'cross';

  @override
  String get slipMarginIsolated => 'isolato';

  @override
  String slipLeverageSuffix(String leverage, String mode) {
    return ' con leva ${leverage}x a margine $mode';
  }

  @override
  String get slipReduceSentence =>
      ' Può solo ridurre la tua posizione, mai aprirne una.';

  @override
  String get slipTpSlSentence =>
      ' Sono associati un take-profit e uno stop-loss che chiudono la posizione quando vengono raggiunti.';

  @override
  String slipAction(String verb, String coin, String leverage) {
    return '$verb $coin$leverage';
  }

  @override
  String slipSliceAction(String verb, String coin, String leverage) {
    return '$verb una parte di $coin$leverage';
  }

  @override
  String slipExplainMarket(String slippage, String action, String extra) {
    return 'Viene eseguito subito al miglior prezzo disponibile, entro il $slippage% dal prezzo attuale: $action.$extra';
  }

  @override
  String get slipTifIoc => ' Ciò che non viene eseguito subito è annullato.';

  @override
  String get slipTifAlo =>
      ' Resta sempre nel book (post-only), quindi paga la commissione maker.';

  @override
  String get slipTifGtc =>
      ' Resta nel book finché non viene eseguito o annullato.';

  @override
  String slipExplainLimit(String price, String action, String extra) {
    return 'Resta a $price e viene eseguito solo a quel prezzo o a uno migliore: $action.$extra';
  }

  @override
  String slipExplainScale(
      int count, String start, String end, String action, String extra) {
    return 'Invia $count ordini limite distribuiti tra $start e $end. Ciascuno $action.$extra';
  }

  @override
  String slipExplainTwap(int minutes, String action, String extra) {
    return 'Divide l\'ordine in piccoli ordini a mercato nell\'arco di $minutes minuti per seguire il prezzo medio: $action.$extra';
  }

  @override
  String slipExplainStopMarket(
      String coin, String trigger, String action, String extra) {
    return 'Attende che $coin sia scambiato a $trigger, poi invia un ordine a mercato che $action.$extra';
  }

  @override
  String slipExplainStopLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return 'Attende che $coin sia scambiato a $trigger, poi invia un ordine limite a $limit che $action.$extra';
  }

  @override
  String slipExplainTakeMarket(
      String coin, String trigger, String action, String extra) {
    return 'Prende profitto: quando $coin raggiunge $trigger, un ordine a mercato $action.$extra';
  }

  @override
  String slipExplainTakeLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return 'Prende profitto: quando $coin raggiunge $trigger, un ordine limite a $limit $action.$extra';
  }

  @override
  String get slipPositionValue => 'Valore della posizione';

  @override
  String get slipEstLiquidation => 'Liquidazione stimata';

  @override
  String get slipNotional => 'Nozionale';

  @override
  String get slipEstEntry => 'Ingresso stimato';

  @override
  String get slipRange => 'Intervallo';

  @override
  String slipLegsCount(int count) {
    return '$count ordini';
  }

  @override
  String get slipOver => 'Nell\'arco di';

  @override
  String slipMinutesValue(int minutes) {
    return '$minutes min';
  }

  @override
  String get slipTrigger => 'Attivazione';

  @override
  String get slipLiqNoteCross =>
      'Stimata in base al patrimonio del conto, alla tua leva e al margine di mantenimento di Hyperliquid (metà del margine iniziale alla leva massima). Altre posizioni, commissioni e funding la modificano. La piattaforma stabilisce il valore finale dopo l\'esecuzione.';

  @override
  String get slipLiqNoteIsolated =>
      'Stimata in base al tuo margine, alla tua leva e al margine di mantenimento di Hyperliquid (metà del margine iniziale alla leva massima). Commissioni, funding e scaglioni per posizioni grandi la modificano. La piattaforma stabilisce il valore finale dopo l\'esecuzione.';

  @override
  String slipWideSpread(String percent) {
    return 'Spread ampio: $percent%. Qui gli ordini a mercato possono essere eseguiti a un prezzo sensibilmente lontano dal prezzo medio.';
  }

  @override
  String slipCtaLimit(String side, String coin) {
    return 'Invia limite $side $coin';
  }

  @override
  String slipCtaScale(int count, String side) {
    return 'Invia $count ordini $side scale';
  }

  @override
  String slipCtaTwap(int minutes) {
    return 'Avvia TWAP · $minutes min';
  }

  @override
  String get slipCtaStop => 'Invia ordine stop';

  @override
  String get slipCtaTakeProfit => 'Invia take-profit';

  @override
  String get closeMarketUnavailable =>
      'Mercato non disponibile. Riprova più tardi.';

  @override
  String get closeOrderDetailsUnavailable =>
      'Dettagli dell\'ordine non disponibili per questo mercato.';

  @override
  String closeTitle(String coin) {
    return 'Chiudi $coin';
  }

  @override
  String closeNowPercent(int percent) {
    return 'Chiudi ora il $percent%';
  }

  @override
  String get closeMarketCta => 'Chiudi a mercato';

  @override
  String get closeLimitCta => 'Chiudi con limite';

  @override
  String get closeStopMarketCta => 'Chiudi con stop a mercato';

  @override
  String get closeStopLimitCta => 'Chiudi con stop limite';

  @override
  String get closeTakeMarketCta => 'Chiudi con take a mercato';

  @override
  String get closeTakeLimitCta => 'Chiudi con take limite';

  @override
  String get closeTwapCta => 'Chiudi con TWAP';

  @override
  String get closeTwapMinutes => 'Durata (minuti, 5–10080)';

  @override
  String get trailingClose => 'Chiudi';

  @override
  String get trailingFollowsLowBuys =>
      'Segue il minimo, poi compra quando il prezzo sale della tua distanza di trailing.';

  @override
  String get trailingFollowsHighSells =>
      'Segue il massimo, poi vende quando il prezzo scende della tua distanza di trailing.';

  @override
  String get trailingDistance => 'Distanza di trailing';

  @override
  String get trailingDistanceUsd => 'Distanza (USD)';

  @override
  String get trailingActivationPriceUsd => 'Prezzo di attivazione (USD)';

  @override
  String get trailingPlace => 'Invia trailing stop';

  @override
  String get hlOrdersEmpty =>
      'Nessun ordine in attesa.\nGli ordini non eseguiti subito appaiono qui.';

  @override
  String get hlOrdersStop => 'Stop';

  @override
  String get hlOrdersReduceOnly => 'Solo riduzione';

  @override
  String get hlOrdersTrailingStopMarket => 'Trailing stop a mercato';

  @override
  String get hlNoHistoryYet => 'Ancora nessuno storico';

  @override
  String get hlClosePosition => 'Chiudi posizione';

  @override
  String get hlLongsPayShorts => 'I long pagano gli short';

  @override
  String get hlShortsPayLongs => 'Gli short pagano i long';

  @override
  String get hlChartEntry => 'Ingresso';

  @override
  String get hlChartLiq => 'Liq.';

  @override
  String hlChartYourEntry(String price) {
    return 'Tuo ingresso $price';
  }

  @override
  String hlChartLiquidationCaption(String price) {
    return 'Liquidazione $price';
  }

  @override
  String get hlPositionYouPutIn => 'Hai investito';

  @override
  String hlPositionLeverage(String leverage) {
    return 'Leva ${leverage}x';
  }

  @override
  String get hlPositionNoLeverage => 'Senza leva';

  @override
  String hlPositionWorthNow(String amount) {
    return 'Vale $amount ora';
  }

  @override
  String hlPositionProfit(String amount, String percent) {
    return 'Profitto $amount ($percent)';
  }

  @override
  String hlPositionLoss(String amount, String percent) {
    return 'Perdita $amount ($percent)';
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
  String get hlBuyLimit => 'Acquisto limite';

  @override
  String get hlSellLimit => 'Vendita limite';

  @override
  String get hlOrderBookUnavailable => 'Book degli ordini non disponibile';

  @override
  String get hlOrderBook => 'Book degli ordini';

  @override
  String get hlEmptyBook => 'Book vuoto';

  @override
  String get hlSpread => 'Spread';

  @override
  String get hlRecentTrades => 'Operazioni recenti';

  @override
  String get hlWaitingNextTrade => 'In attesa della prossima operazione';

  @override
  String get hlMark => 'Mark';

  @override
  String get hlOpenInterest => 'Open interest';

  @override
  String get hlFunding => 'Funding';

  @override
  String hlChartBoughtSize(String size) {
    return 'Acquistati $size';
  }

  @override
  String hlChartSoldSize(String size) {
    return 'Venduti $size';
  }

  @override
  String get hlChartYouTraded => 'Hai operato qui';

  @override
  String get hlChartYouBought => 'Hai comprato qui';

  @override
  String get hlChartYouSold => 'Hai venduto qui';

  @override
  String hlChartOpenedLong(String size) {
    return 'Aperto long $size';
  }

  @override
  String hlChartOpenedShort(String size) {
    return 'Aperto short $size';
  }

  @override
  String hlChartAddedLong(String size) {
    return 'Aggiunto al long $size';
  }

  @override
  String hlChartAddedShort(String size) {
    return 'Aggiunto allo short $size';
  }

  @override
  String hlChartReducedLong(String size) {
    return 'Ridotto long $size';
  }

  @override
  String hlChartReducedShort(String size) {
    return 'Ridotto short $size';
  }

  @override
  String hlChartClosedLong(String size) {
    return 'Chiuso long $size';
  }

  @override
  String hlChartClosedShort(String size) {
    return 'Chiuso short $size';
  }

  @override
  String hlChartFlippedLong(String size) {
    return 'Passato long $size';
  }

  @override
  String hlChartFlippedShort(String size) {
    return 'Passato short $size';
  }

  @override
  String hlChartLiquidatedSize(String size) {
    return 'Liquidato $size';
  }

  @override
  String get hlChartYouWentLong => 'Qui sei andato long';

  @override
  String get hlChartYouWentShort => 'Qui sei andato short';

  @override
  String get hlChartYouClosedHere => 'Qui hai chiuso';

  @override
  String get hlWithdrawalsUnavailable =>
      'I prelievi non sono momentaneamente disponibili. Riprova più tardi.';

  @override
  String get hlNoMarketsNow => 'Nessun mercato da mostrare al momento';

  @override
  String hlChartFillTitle(String action, String coin, String price) {
    return '$action$coin a $price';
  }

  @override
  String get ledgerSummaryOrder => 'Ordine';

  @override
  String get ledgerSummaryReduceOnly => 'Solo riduzione';

  @override
  String get ledgerSummaryTrailingDistance => 'Distanza di trailing';

  @override
  String get ledgerSummaryActivation => 'Attivazione';

  @override
  String get ledgerSummaryImmediately => 'Subito';

  @override
  String get ledgerSummaryActivationFeeMax =>
      'Commissione di attivazione della rete (massimo)';

  @override
  String get ledgerActionMakeFundsAvailable =>
      'Rendi i fondi disponibili per il prelievo';

  @override
  String get ledgerActionWithdrawToBitcoin =>
      'Preleva sul wallet Bitcoin del tuo Ledger';

  @override
  String ledgerTrailingStopSubtitle(String side, String size) {
    return '$side · Trailing stop · $size';
  }

  @override
  String get ledgerFiveMinuteMarkets => 'Mercati a 5 minuti';

  @override
  String get builderSetAmount => 'Imposta importo';

  @override
  String get builderOrderNotPlaced =>
      'Non è stato possibile inviare l\'ordine.';

  @override
  String get builderBetNotPlaced =>
      'Non è stato possibile piazzare la previsione.';

  @override
  String get builderMarketGone => 'Questo mercato non è più disponibile.';

  @override
  String get builderStepBuild => 'Crea portafoglio';

  @override
  String get builderStepAmounts => 'Imposta importi';

  @override
  String get builderStepReview => 'Controlla e invia';

  @override
  String get builderClearSearch => 'Cancella ricerca';

  @override
  String get builderSearchCoinsStocks => 'Cerca crypto e azioni';

  @override
  String get builderNoMarketsNow => 'Nessun mercato al momento.';

  @override
  String get builderNoMarketsFound => 'Nessun mercato trovato.';

  @override
  String get builderMarketsLoadFailed =>
      'Impossibile caricare i mercati. Riprova più tardi.';

  @override
  String get builderSelectMarkets => 'Seleziona mercati';

  @override
  String builderContinueSelected(int count) {
    return 'Continua · $count selezionati';
  }

  @override
  String get builderChooseMarkets =>
      'Scegli i mercati per creare il tuo portafoglio.';

  @override
  String get builderReviewPortfolio => 'Controlla il portafoglio';

  @override
  String builderEditAmountSemantics(String amount) {
    return 'Modifica importo, $amount';
  }

  @override
  String builderBuySpot(String coin) {
    return 'Compra $coin · Spot';
  }

  @override
  String get builderRemoveMarket => 'Rimuovi mercato';

  @override
  String builderFailedCount(int count) {
    return '$count non riusciti. Vedi i dettagli sopra.';
  }

  @override
  String get builderAllPlaced => 'Tutto è stato inviato.';

  @override
  String builderAddToContinue(String amount) {
    return 'Aggiungi $amount per continuare.';
  }

  @override
  String builderPlacingProgress(int done, int total) {
    return 'Invio $done di $total';
  }

  @override
  String builderDoneOfTotal(int done, int total) {
    return '$done di $total';
  }

  @override
  String builderDepositTo(String pool) {
    return 'Deposita su $pool';
  }

  @override
  String builderPlacePredictions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Piazza $count previsioni',
      one: 'Piazza 1 previsione',
    );
    return '$_temp0';
  }

  @override
  String builderPlaceOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Invia $count ordini',
      one: 'Invia 1 ordine',
    );
    return '$_temp0';
  }

  @override
  String builderAvailableIn(String amount, String pool) {
    return '$amount disponibili in $pool';
  }

  @override
  String get importEnterXpub => 'Inserisci un xPub';

  @override
  String get importInvalidXpub =>
      'Formato della chiave pubblica estesa non valido';

  @override
  String importAlreadyImported(String name) {
    return 'Questo wallet è già importato come \"$name\"';
  }

  @override
  String get importEnterAddress => 'Inserisci un indirizzo Bitcoin';

  @override
  String get importInvalidAddress =>
      'Formato dell\'indirizzo Bitcoin non valido';

  @override
  String get pdfNotTaxShort =>
      'Non è un documento fiscale. Solo come riferimento personale.';

  @override
  String pdfPage(String number) {
    return 'Pagina $number';
  }

  @override
  String pdfPageOf(String number, String count) {
    return 'Pagina $number di $count';
  }

  @override
  String get pdfTotalReceived => 'Totale ricevuto';

  @override
  String get pdfTotalSent => 'Totale inviato';

  @override
  String get pdfNetFlow => 'Flusso netto';

  @override
  String get pdfOpeningBalance => 'Saldo iniziale';

  @override
  String pdfBefore(String date) {
    return 'Prima del $date';
  }

  @override
  String get pdfStartOfHistory => 'Inizio dello storico';

  @override
  String get pdfClosingBalance => 'Saldo finale';

  @override
  String get pdfOpeningPlusNet => 'Saldo iniziale più flusso netto';

  @override
  String get pdfFeesPaid => 'Commissioni pagate';

  @override
  String pdfPlusVenueFees(String amount) {
    return 'Più $amount di commissioni delle piattaforme';
  }

  @override
  String get pdfInvestingRealizedPnl => 'P&L realizzato Investire';

  @override
  String get pdfPredictionsNet => 'Netto Previsioni';

  @override
  String get pdfSellsClaimsMinusBets => 'Vendite e riscossioni meno previsioni';

  @override
  String get pdfPredictionsClaimed => 'Previsioni riscosse';

  @override
  String pdfPlacedInBets(String amount) {
    return '$amount in previsioni';
  }

  @override
  String get pdfLargestTransaction => 'Transazione più grande';

  @override
  String get pdfSummary => 'Riepilogo';

  @override
  String get pdfSummaryDesc =>
      'Totali del periodo, saldi, commissioni e risultati realizzati';

  @override
  String get pdfYearlyBreakdown => 'Dettaglio annuale';

  @override
  String get pdfYearlyDesc => 'Totali annuali e trimestrali per categoria';

  @override
  String get pdfPortfolioOverview => 'Panoramica del portafoglio';

  @override
  String get pdfPortfolioDesc =>
      'Ripartizione per wallet e per tipo di transazione';

  @override
  String get pdfActivityAnalysis => 'Analisi dell\'attività';

  @override
  String get pdfActivityDesc => 'Andamento dei volumi e metriche principali';

  @override
  String get pdfActivityLedger => 'Registro delle attività';

  @override
  String get pdfLedgerDesc =>
      'Tabelle per piattaforma con ogni movimento del periodo';

  @override
  String get pdfActivityReport => 'Report delle attività';

  @override
  String pdfPeriodRange(String from, String to) {
    return 'Dal $from al $to';
  }

  @override
  String get pdfGenerated => 'Generato';

  @override
  String get pdfWallets => 'Wallet';

  @override
  String get pdfTransactions => 'Transazioni';

  @override
  String get pdfDays => 'Giorni';

  @override
  String get pdfBtcPrice => 'Prezzo BTC';

  @override
  String get pdfExecutiveSummary => 'Sintesi';

  @override
  String get pdfContents => 'Indice';

  @override
  String pdfCoversOne(String venue) {
    return 'Include $venue.';
  }

  @override
  String pdfCoversMany(String list, String last) {
    return 'Include $list e $last.';
  }

  @override
  String get pdfYear => 'Anno';

  @override
  String get pdfReceived => 'Ricevuto';

  @override
  String get pdfReceivedUsd => 'Ricevuto (USD)';

  @override
  String get pdfSent => 'Inviato';

  @override
  String get pdfSentUsd => 'Inviato (USD)';

  @override
  String get pdfTxs => 'Tx';

  @override
  String get pdfCategory => 'Categoria';

  @override
  String get pdfValueUsd => 'Valore (USD)';

  @override
  String get pdfShare => 'Quota';

  @override
  String get pdfAnnualSummary => 'Riepilogo annuale';

  @override
  String pdfQuarterlyBreakdown(String year) {
    return 'Dettaglio trimestrale ($year)';
  }

  @override
  String get pdfCategoryBreakdown => 'Dettaglio per categoria';

  @override
  String get pdfNotTaxTitle => 'Non è un documento fiscale';

  @override
  String get pdfTaxAdvice =>
      'Rivolgiti a un consulente fiscale qualificato per indicazioni sugli obblighi dichiarativi nella tua giurisdizione. I valori delle transazioni mostrati potrebbero non riflettere il valore esatto in valuta fiat al momento di ciascuna transazione.';

  @override
  String get pdfNoActivity => 'Nessuna attività';

  @override
  String get pdfNet => 'Netto';

  @override
  String get pdfWallet => 'Wallet';

  @override
  String pdfAsOf(String date) {
    return 'Al $date';
  }

  @override
  String get pdfWalletAllocation => 'Ripartizione per wallet';

  @override
  String get pdfTransactionTypes => 'Tipi di transazione';

  @override
  String get pdfWalletBreakdown => 'Dettaglio per wallet';

  @override
  String get pdfType => 'Tipo';

  @override
  String get pdfBalance => 'Saldo';

  @override
  String get pdfAllocation => 'Ripartizione';

  @override
  String get pdfWalletTracked => 'Monitorato';

  @override
  String get pdfWalletHardware => 'Hardware';

  @override
  String get pdfWalletWatchOnly => 'Sola lettura';

  @override
  String get pdfWalletStandard => 'Standard';

  @override
  String get pdfKeyMetrics => 'Metriche principali';

  @override
  String get pdfMostActiveWallet => 'Wallet più attivo';

  @override
  String get pdfMostActiveMonth => 'Mese più attivo';

  @override
  String get pdfLargestReceive => 'Ricezione più grande';

  @override
  String get pdfLargestSend => 'Invio più grande';

  @override
  String get pdfMedianTx => 'Transazione mediana';

  @override
  String get pdfActiveMonths => 'Mesi attivi';

  @override
  String get pdfActivityByDay => 'Attività per giorno';

  @override
  String pdfLedgerIntro(String from, String to) {
    return 'Dal $from al $to. Gli scambi e gli ordini bancari mostrano entrambi gli asset. I relativi trasferimenti di regolamento appaiono separatamente.';
  }

  @override
  String get pdfLedgerContinued => 'Registro delle attività (continua)';

  @override
  String get pdfDate => 'Data';

  @override
  String get pdfMarket => 'Mercato';

  @override
  String get pdfDetails => 'Dettagli';

  @override
  String get pdfAmountUsd => 'Importo (USD)';

  @override
  String get pdfAmount => 'Importo';

  @override
  String get pdfRealizedPnl => 'P&L realizzato';

  @override
  String get pdfFiatUsd => 'Fiat (USD)';

  @override
  String get pdfFee => 'Commissione';

  @override
  String get pdfStatus => 'Stato';

  @override
  String get pdfNoBalanceData => 'Nessun dato sul saldo';

  @override
  String get pdfWeekdaysShort => 'Lun,Mar,Mer,Gio,Ven,Sab,Dom';

  @override
  String get pdfVenueInvesting => 'Investire (Hyperliquid)';

  @override
  String get pdfVenuePredictions => 'Previsioni (Polymarket)';

  @override
  String get pdfOther => 'Altro';

  @override
  String pdfRowSent(String rail) {
    return '$rail inviato';
  }

  @override
  String pdfRowReceived(String rail) {
    return '$rail ricevuto';
  }

  @override
  String pdfRowPurchase(String provider) {
    return 'Acquisto $provider';
  }

  @override
  String pdfRowSwap(String provider) {
    return 'Scambio $provider';
  }

  @override
  String get pdfRowUnclaimedDeposit => 'Deposito non riscosso';

  @override
  String get pdfRowBankPurchase => 'Acquisto tramite banca';

  @override
  String get pdfRowBankWithdrawal => 'Prelievo su banca';

  @override
  String get pdfRowBitcoinDeposit => 'Deposito Bitcoin';

  @override
  String get pdfRowPredictionsReceived => 'Ricevuto in Previsioni';

  @override
  String get pdfRowPredictionsDeposit => 'Deposito in Previsioni';

  @override
  String get pdfRowPredictionsWithdrawal => 'Prelievo da Previsioni';

  @override
  String get pdfRowPredictionsBuy => 'Acquisto in Previsioni';

  @override
  String get pdfRowPredictionsSell => 'Vendita in Previsioni';

  @override
  String get pdfRowPredictionsClaim => 'Riscossione in Previsioni';

  @override
  String get pdfCatExchange => 'Cambio';

  @override
  String get pdfStatusConfirmed => 'Confermata';

  @override
  String get pdfStatusPending => 'In attesa';

  @override
  String get pdfStatusUnclaimed => 'Non riscosso';

  @override
  String get pdfStatusCompleted => 'Completata';

  @override
  String get pdfStatusFilled => 'Eseguito';

  @override
  String get pdfStatusFailed => 'Non riuscita';

  @override
  String pdfFillsFees(int count, String fees) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count esecuzioni',
      one: '1 esecuzione',
    );
    return '$_temp0, $fees di commissioni';
  }

  @override
  String pdfEntriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count movimenti',
      one: '1 movimento',
    );
    return '$_temp0';
  }

  @override
  String pdfBtcPriceSuffix(String price) {
    return '. Prezzo BTC $price';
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
      'Questo report è solo un riferimento personale. Non è un documento fiscale e può essere incompleto o inesatto.';

  @override
  String pdfShareSubject(String disclaimer) {
    return 'Report delle attività kute. $disclaimer';
  }

  @override
  String get hlChartRangeMax => 'Max';

  @override
  String get hlBookPrice => 'Prezzo';

  @override
  String get hlBookSize => 'Quantità';

  @override
  String get hl24hHigh => 'Massimo 24h';

  @override
  String get hl24hLow => 'Minimo 24h';

  @override
  String get hl24hVolume => 'Volume 24h';

  @override
  String hlFundingIn(int minutes) {
    return 'tra $minutes min';
  }

  @override
  String hlFundingRateLine(String payer, String hourly, String annual) {
    return '$payer $hourly/h (≈ $annual annualizzato)';
  }

  @override
  String get chartIndFundingNote => 'Pagamenti tra long e short';

  @override
  String chartFundingNow(String hourly, String annual, String countdown) {
    return '$hourly/h (≈ $annual annualizzato) · $countdown';
  }

  @override
  String chartFundingCumulative(String value) {
    return 'Cumulativo $value';
  }

  @override
  String get chartFundingEmpty => 'Nessun funding per queste date';

  @override
  String get chartFundingError => 'Impossibile caricare il funding';

  @override
  String get hlWideSpreadAck =>
      'Ho capito che questo mercato ha uno spread molto ampio in questo momento.';

  @override
  String hlTwapOver(String size, int minutes) {
    return 'TWAP · $size in $minutes min';
  }

  @override
  String get ledgerNoPositionsYet => 'Ancora nessuna posizione';

  @override
  String get pdfFooterTagline => 'kute. Wallet Bitcoin in autocustodia.';

  @override
  String get psbtShareText => 'Firma questa transazione';

  @override
  String get usdSendAddressUnsupported =>
      'Non è possibile inviare dollari a questo indirizzo.';

  @override
  String get usdSendConvertedFromDollars => 'Convertito dai tuoi dollari';

  @override
  String get polyPillTrending => 'Di tendenza';

  @override
  String get polyPillBreaking => 'Ultim\'ora';

  @override
  String get polyPillNew => 'Nuovi';

  @override
  String get polyPillLive => 'Live';

  @override
  String get polyPillPolitics => 'Politica';

  @override
  String get polyPillSports => 'Sport';

  @override
  String get polyPillCrypto => 'Crypto';

  @override
  String get polyPillEconomy => 'Economia';

  @override
  String get polyPillWorld => 'Mondo';

  @override
  String get polyPillMore => 'Altro';

  @override
  String get polySubAll => 'Tutti';

  @override
  String get polySub5m => '5 min';

  @override
  String get polySub15m => '15 min';

  @override
  String get polySub1h => '1 ora';

  @override
  String get polySub4h => '4 ore';

  @override
  String get polySubDaily => 'Giornalieri';

  @override
  String get polySubWeekly => 'Settimanali';

  @override
  String get polySubMonthly => 'Mensili';

  @override
  String get polySubYearly => 'Annuali';

  @override
  String get polySubPreMarket => 'Pre-mercato';

  @override
  String get polySubFutures => 'Futures';

  @override
  String get polySubFinance => 'Finanza';

  @override
  String get polyPillEsports => 'Esport';

  @override
  String get polyPillGeopolitics => 'Geopolitica';

  @override
  String get polyPillTech => 'Tecnologia';

  @override
  String get polyPillCulture => 'Cultura';

  @override
  String get polyPillWeather => 'Meteo';

  @override
  String get polyPillMentions => 'Menzioni';

  @override
  String get polyPillElections => 'Elezioni';

  @override
  String get polyPillArt => 'Arte';

  @override
  String get polySubTargets => 'Obiettivi di prezzo';

  @override
  String get polySubInstitutions => 'Istituzioni';

  @override
  String get polySubIndustry => 'Settore';

  @override
  String get polySubProtocolMetrics => 'Metriche di protocollo';

  @override
  String get polySubStocks => 'Azioni';

  @override
  String get polySubEarnings => 'Utili';

  @override
  String get polySubIndices => 'Indici';

  @override
  String get polySubCommodities => 'Materie prime';

  @override
  String get polySubForex => 'Forex';

  @override
  String get polySubPrivates => 'Società private';

  @override
  String get polySubAcquisitions => 'Acquisizioni';

  @override
  String get polySubIpos => 'IPO';

  @override
  String get polySubFedRates => 'Tassi Fed';

  @override
  String get polySubPredictionMarkets => 'Mercati di previsione';

  @override
  String get polySubTreasuries => 'Titoli di Stato USA';

  @override
  String get polySubKpis => 'KPI';

  @override
  String get polySubTemperature => 'Temperatura';

  @override
  String get polySubPrecipitation => 'Precipitazioni';

  @override
  String get polySubDrought => 'Siccità';

  @override
  String get polySubGlobal => 'Globale';

  @override
  String get polySubTornadoes => 'Tornado';

  @override
  String get polySubHurricanes => 'Uragani';

  @override
  String get polySubEarthquakes => 'Terremoti';

  @override
  String get polySubVolcanoes => 'Vulcani';

  @override
  String get polySubPandemics => 'Pandemie';

  @override
  String get polySportSoccer => 'Calcio';

  @override
  String get polySportTennis => 'Tennis';

  @override
  String get polySportCricket => 'Cricket';

  @override
  String get polySportBasketball => 'Basket';

  @override
  String get polySportBaseball => 'Baseball';

  @override
  String get polySportFootball => 'Football americano';

  @override
  String get polySportHockey => 'Hockey';

  @override
  String get polySportRugby => 'Rugby';

  @override
  String get polySportTableTennis => 'Ping pong';

  @override
  String get polySportDarts => 'Freccette';

  @override
  String get polySportVolleyball => 'Pallavolo';

  @override
  String get polySportHandball => 'Pallamano';

  @override
  String get polySportGolf => 'Golf';

  @override
  String get polySportCombat => 'Sport da combattimento';

  @override
  String get polySportMotorsports => 'Motori';

  @override
  String get polySportCycling => 'Ciclismo';

  @override
  String get polySportChess => 'Scacchi';

  @override
  String get polyDayTomorrow => 'Domani';

  @override
  String get polyMoreTitle => 'Tutte le categorie';

  @override
  String get polyStatsTitle => 'Statistiche';

  @override
  String get polyStatEnds => 'Termina';

  @override
  String get polyStatEnded => 'Terminato';

  @override
  String get polyRulesAndResolution => 'Regole e risoluzione';

  @override
  String polyCardMoveToday(String move) {
    return '$move oggi';
  }

  @override
  String polyCardMoreOutcomes(int count) {
    return '+$count altri';
  }

  @override
  String polyCardMarkets(int count) {
    return '$count mercati';
  }

  @override
  String polyCardVolume(String amount) {
    return '$amount vol';
  }

  @override
  String get polyCountSoFar => 'Conteggio finora';

  @override
  String get polyCountNow => 'Ora';

  @override
  String get polyMapRepublican => 'Repubblicano';

  @override
  String get polyMapDemocratic => 'Democratico';

  @override
  String get polyMapIndependent => 'Indipendente';

  @override
  String get polyMapNotRepublican => 'Non repubblicano';

  @override
  String get polyMapNotDemocratic => 'Non democratico';

  @override
  String polyMapRepublicansFavoured(int count, int total) {
    return 'Repubblicani in vantaggio in $count stati su $total';
  }

  @override
  String polyMapDemocratsFavoured(int count, int total) {
    return 'Democratici in vantaggio in $count stati su $total';
  }

  @override
  String polyMapYesLeads(int count, int total) {
    return 'Sì in vantaggio in $count stati su $total';
  }

  @override
  String get polyMapNoMarket => 'Nessun mercato aperto';

  @override
  String get polyMapChanceOfYes => 'Probabilità del Sì';

  @override
  String get polyMapTapToBuild => 'Tocca gli stati per costruire la tua mappa';

  @override
  String get polyMapMostLikely => 'Mappa più probabile';

  @override
  String get polyMapYourMap => 'La tua mappa';

  @override
  String get polyMapNoSuchMap => 'Nessun mercato per questa mappa';

  @override
  String get polyMapBackToMostLikely => 'Torna alla mappa più probabile';

  @override
  String polyMapStatePick(String state, String side) {
    return '$state: $side sulla tua mappa';
  }

  @override
  String get polyPillWatchlist => 'Preferiti';

  @override
  String get polyWatchlistAdd => 'Aggiungi ai preferiti';

  @override
  String get polyWatchlistRemove => 'Rimuovi dai preferiti';

  @override
  String get hlWatchlistCreate => 'Crea i preferiti';

  @override
  String get hlWatchlistCreateHint =>
      'Scegli i mercati che segui. Investire si aprirà su di loro.';

  @override
  String get livestreamInMiniPlayer => 'In riproduzione nel mini player';

  @override
  String polyLivePossession(String team) {
    return 'Palla a $team';
  }

  @override
  String get polyMomentumTitle => 'Momentum';

  @override
  String polyPressureLabel(String team) {
    return 'Pressione: $team';
  }

  @override
  String polyPressureCaption(String points, String minutes) {
    return 'Dedotto solo dai prezzi di mercato: probabilità di vittoria salita di $points punti in $minutes min senza cambi nel punteggio.';
  }

  @override
  String polyPressureCaptionTotals(String points, String minutes) {
    return 'Dedotto solo dai prezzi di mercato: probabilità di vittoria salita di $points punti in $minutes min senza cambi nel punteggio, e anche il prezzo dell\'Over sta salendo.';
  }

  @override
  String polyMapsEarlier(String score) {
    return 'Mappe precedenti $score';
  }

  @override
  String get polyGameMoneyline => 'Vincente';

  @override
  String get polyGameSpread => 'Handicap';

  @override
  String get polyGameTotal => 'Totale';

  @override
  String get polyMoreMarkets => 'Altri mercati';

  @override
  String get polyGroupHalves => 'Tempi';

  @override
  String get polyGroupQuarters => 'Quarti';

  @override
  String get polySubStreams => 'Dirette';

  @override
  String polyGameInPlayDelay(String seconds) {
    return 'Durante la partita, gli ordini attendono ${seconds}s prima di arrivare nel book.';
  }

  @override
  String get polyMarkerGoal => 'Gol';

  @override
  String get polyMarkerTouchdown => 'TD';

  @override
  String get polyMarkerFieldGoal => 'FG';

  @override
  String get polyMarkerScore => 'Punto';

  @override
  String get polyMarkerCorrection => 'Punteggio corretto';

  @override
  String get polyMarkerFinal => 'Finale';

  @override
  String polyMarkerFinalOn(String date) {
    return 'Finale · $date';
  }

  @override
  String polyKickoffToday(String time) {
    return 'Oggi $time';
  }

  @override
  String polyKickoffTomorrow(String time) {
    return 'Domani $time';
  }

  @override
  String polyPosEndsTodayAt(String time) {
    return 'Termina oggi alle $time';
  }

  @override
  String polyPosEndsTomorrowAt(String time) {
    return 'Termina domani alle $time';
  }

  @override
  String polyKickoffStartsInMinutes(int minutes) {
    return 'Inizia tra $minutes min';
  }

  @override
  String get polyMarkerHalfTime => 'Intervallo';

  @override
  String get polyMarkerSecondHalf => '2° tempo';

  @override
  String get polyMarkerFullTime => 'Fine partita';

  @override
  String polyMarkerSet(String number) {
    return 'Set $number';
  }

  @override
  String polyMarkerMap(String number) {
    return 'Mappa $number';
  }

  @override
  String polyMarkerMapWon(String number) {
    return 'Mappa $number vinta';
  }

  @override
  String polyMarkerMapWonBy(String number, String team) {
    return 'Mappa $number a $team';
  }

  @override
  String polyMarkerApprox(String label) {
    return '$label (orario approssimativo)';
  }

  @override
  String get livestreamMiniPlayer => 'Mini player';

  @override
  String livestreamOnHost(String host) {
    return 'In diretta su $host';
  }

  @override
  String livestreamNowPlaying(String title) {
    return 'In riproduzione: $title';
  }

  @override
  String get hlPillTrending => 'Di tendenza';

  @override
  String get hlKindAll => 'Tutti';

  @override
  String get comboCombineTitle => 'Combina in un\'unica previsione';

  @override
  String get comboCombineSubtitle =>
      'Un solo importo. Ogni selezione deve vincere, per una vincita più alta.';

  @override
  String get comboStake => 'Importo';

  @override
  String get comboGettingPrice => 'Recupero del prezzo';

  @override
  String get comboPaysIfAllWin => 'Paga se vincono tutte le selezioni';

  @override
  String get comboMultiplier => 'Moltiplicatore';

  @override
  String comboPriceValidFor(int seconds) {
    return 'Prezzo valido per ${seconds}s';
  }

  @override
  String get comboRefreshingPrice => 'Aggiornamento del prezzo';

  @override
  String get comboGetNewPrice => 'Ottieni un nuovo prezzo';

  @override
  String get comboNoPrice =>
      'Nessun prezzo per questa combinata ora. Prova un altro importo o altre selezioni.';

  @override
  String get comboPriceFailed => 'Impossibile ottenere un prezzo. Riprova.';

  @override
  String get comboTooManyPrices =>
      'Troppe richieste di prezzo. Attendi un minuto e riprova.';

  @override
  String get comboPlace => 'Piazza combinata';

  @override
  String get comboPlaced => 'Combinata piazzata';

  @override
  String comboPlacedBody(String amount) {
    return 'Paga $amount se vincono tutte le selezioni.';
  }

  @override
  String get comboSettling =>
      'La tua combinata è in regolamento. Continueremo a verificare.';

  @override
  String get comboDeclined =>
      'Il prezzo è stato ritirato prima che la combinata fosse eseguita. Non è stato speso nulla.';

  @override
  String get comboPriceChanged =>
      'Il prezzo è cambiato. Controlla il nuovo prezzo e conferma di nuovo.';

  @override
  String get comboStillSettling =>
      'Una combinata precedente è ancora in regolamento. Riprova tra poco.';

  @override
  String comboLegsLabel(int count) {
    return 'Combinata · $count selezioni';
  }

  @override
  String stepUpReasonCombo(int count) {
    return 'Conferma la tua combinata di $count selezioni';
  }

  @override
  String get stepUpReasonComboClose => 'Conferma la chiusura della combinata';

  @override
  String get combosTitle => 'Combinate';

  @override
  String get comboPotentialPayout => 'Vincita potenziale';

  @override
  String get comboEstimatedValue => 'Valore stimato';

  @override
  String get comboEstimateNote =>
      'Stima basata sui prezzi delle selezioni. Il prezzo esatto appare quando chiudi.';

  @override
  String comboLegsSettled(int settled, int total) {
    return '$settled di $total selezioni decise';
  }

  @override
  String get comboLegWon => 'Vinta';

  @override
  String get comboLegLost => 'Persa';

  @override
  String get comboLegOpen => 'Aperta';

  @override
  String get comboLegVoid => 'Annullata';

  @override
  String get comboLegs => 'Selezioni';

  @override
  String get comboChartEstimate => 'Valore stimato nel tempo';

  @override
  String get comboChartUnavailable =>
      'Ancora nessun grafico per questa combinata';

  @override
  String get comboClose => 'Chiudi combinata';

  @override
  String comboCloseFor(String amount) {
    return 'Ricevi $amount';
  }

  @override
  String get comboCloseExact => 'Importo esatto al netto delle commissioni';

  @override
  String comboClosed(String amount) {
    return 'Combinata chiusa per $amount';
  }

  @override
  String get comboNoBuyers =>
      'Nessuno sta comprando questa combinata ora. Riprova più tardi.';

  @override
  String comboClaim(String amount) {
    return 'Riscuoti $amount';
  }

  @override
  String get comboLost => 'Questa combinata è persa';

  @override
  String get hlOrdersEndedTitle => 'Chiusi da Hyperliquid';

  @override
  String get hlOrderEndedMargin =>
      'Annullato: il margine non bastava a tenerlo aperto.';

  @override
  String get hlOrderEndedReduceOnly =>
      'Annullato: poteva solo ridurre una posizione che non esiste più.';

  @override
  String get hlOrderEndedSibling =>
      'Annullato: il take-profit o lo stop-loss abbinato è stato eseguito.';

  @override
  String get hlOrderEndedOiCap =>
      'Annullato: questo mercato ha raggiunto il limite di open interest.';

  @override
  String get hlOrderEndedDelisted =>
      'Annullato: questo mercato è stato rimosso.';

  @override
  String get hlOrderEndedLiquidated =>
      'Annullato: la posizione è stata liquidata.';

  @override
  String get hlOrderEndedSelfTrade =>
      'Annullato: sarebbe stato eseguito contro un altro tuo ordine.';

  @override
  String get hlOrderEndedScheduled =>
      'Annullato da un annullamento programmato.';

  @override
  String get hlOrderEndedTriggered =>
      'Attivato: il prezzo è stato raggiunto e l\'ordine è stato inviato.';

  @override
  String get hlOrderEndedRejected => 'Rifiutato da Hyperliquid.';

  @override
  String get hlOrderEndedOther => 'Chiuso da Hyperliquid.';

  @override
  String hlBannerFilled(String coin) {
    return 'Ordine $coin eseguito';
  }

  @override
  String hlBannerTakeProfit(String coin) {
    return 'Take-profit $coin attivato';
  }

  @override
  String hlBannerStopLoss(String coin) {
    return 'Stop-loss $coin attivato';
  }

  @override
  String hlBannerTriggered(String coin) {
    return 'Ordine condizionato $coin inviato';
  }

  @override
  String hlBannerLiquidated(String coin) {
    return 'La tua posizione $coin è stata liquidata';
  }

  @override
  String hlBannerLiquidationRisk(String coin, String distance, String price) {
    return '$coin è a $distance dal prezzo di liquidazione ($price). Aggiungi margine o riduci la posizione.';
  }

  @override
  String hlBannerFunding(String coin, String amount) {
    return 'Il funding di $coin è alto: la tua posizione paga circa $amount al giorno.';
  }

  @override
  String hlBannerOrderCancelled(String coin, String reason) {
    return 'Ordine $coin: $reason';
  }

  @override
  String hlNextFundingPay(String time, String amount) {
    return 'Prossimo funding tra $time: paghi circa $amount';
  }

  @override
  String hlNextFundingReceive(String time, String amount) {
    return 'Prossimo funding tra $time: ricevi circa $amount';
  }

  @override
  String hlMinutesShort(int count) {
    return '$count min';
  }

  @override
  String hlBannerTakeProfitNear(String coin, String distance, String price) {
    return '$coin è a $distance dal tuo prezzo di take-profit ($price).';
  }

  @override
  String hlBannerStopLossNear(String coin, String distance, String price) {
    return '$coin è a $distance dal tuo prezzo di stop-loss ($price).';
  }

  @override
  String get hlLayerPressure => 'Pressione acquisto/vendita';

  @override
  String get hlLayerPressureNote =>
      'Quota acquistata e venduta negli ultimi 5 minuti';

  @override
  String get hlLayerBigTrades => 'Grandi operazioni';

  @override
  String get hlLayerBigTradesNote =>
      'Operazioni insolitamente grandi da quando hai aperto il grafico';

  @override
  String get hlLayerOi => 'Segnale di open interest';

  @override
  String get hlLayerOiNote =>
      'Mostrato dopo 10 minuti sul grafico, quando si muove bruscamente';

  @override
  String get hlLayerCrowd => 'Livelli da Previsioni';

  @override
  String get hlLayerCrowdNote =>
      'Probabilità di raggiungere un prezzo, da Previsioni';

  @override
  String get hlLayerMacro => 'Date Fed e inflazione';

  @override
  String get hlLayerMacroNote =>
      'Prossima decisione della Fed e dato sull\'inflazione USA';

  @override
  String hlChartCrowdLevel(String percent, String date) {
    return '$percent entro il $date';
  }

  @override
  String get hlChartFedDecision => 'Decisione Fed';

  @override
  String get hlChartUsInflation => 'Inflazione USA';

  @override
  String hlChartOiRising(String percent, int minutes) {
    return 'Open interest in aumento: $percent in $minutes min';
  }

  @override
  String hlChartOiFalling(String percent, int minutes) {
    return 'Open interest in calo: $percent in $minutes min';
  }

  @override
  String get hlMarginAdd => 'Aggiungi margine';

  @override
  String get hlMarginRemove => 'Rimuovi margine';

  @override
  String get hlMarginAddExplain =>
      'Più margine allontana il prezzo di liquidazione. Viene preso dalla tua liquidità disponibile.';

  @override
  String get hlMarginRemoveExplain =>
      'Meno margine avvicina il prezzo di liquidazione. Torna nella tua liquidità disponibile.';

  @override
  String hlMarginCanAdd(String amount) {
    return 'Disponibile: $amount';
  }

  @override
  String hlMarginCanRemove(String amount) {
    return 'Rimovibile: $amount';
  }

  @override
  String get hlMarginLeverageAfter => 'Leva dopo';

  @override
  String get hlMarginTooMuch => 'È più di quanto puoi spostare.';

  @override
  String get hlMarginAdded => 'Margine aggiunto';

  @override
  String get hlMarginRemoved => 'Margine rimosso';

  @override
  String hlMarginStepUp(String coin) {
    return 'Modifica il margine su $coin';
  }

  @override
  String get hlPositionMoney => 'I tuoi soldi nella posizione';

  @override
  String get hlIfYouCloseNow => 'Se chiudi ora';

  @override
  String get hlMargin => 'Margine';

  @override
  String get hlPositionSizeExplain =>
      'La dimensione della posizione è l\'importo che la leva controlla, non i tuoi soldi. Chiudendo riprendi il margine più il guadagno o la perdita.';

  @override
  String get hlLiquidation => 'Liquidazione';

  @override
  String hlLiqAway(String percent) {
    return 'a $percent';
  }

  @override
  String get hlNoLiquidationPrice => 'Nessun prezzo di liquidazione';

  @override
  String get hlMarginModeAdd => 'Aggiungi';

  @override
  String get hlMarginModeRemove => 'Rimuovi';

  @override
  String hlMarginAddTitle(String coin) {
    return 'Aggiungi margine a $coin';
  }

  @override
  String hlMarginRemoveTitle(String coin) {
    return 'Rimuovi margine da $coin';
  }

  @override
  String hlMarginAddSummary(String amount) {
    return 'Aggiunge $amount dal tuo saldo Investire a questa posizione.';
  }

  @override
  String hlMarginRemoveSummary(String amount) {
    return 'Toglie $amount da questa posizione e li riporta nel tuo saldo Investire.';
  }

  @override
  String hlMarginLiqMoves(String from, String to) {
    return 'Il prezzo di liquidazione passa da $from a $to.';
  }

  @override
  String hlMarginCashMoves(String from, String to) {
    return 'Il tuo saldo Investire passa da $from a $to.';
  }

  @override
  String hlSlipChangesPosition(String coin) {
    return 'Cambia anche la leva e la modalità di margine della tua posizione aperta su $coin.';
  }

  @override
  String hlSlipOiCapWarning(String coin) {
    return '$coin ha raggiunto il limite di open interest. Gli ordini che aumentano una posizione possono essere rifiutati. Ridurre o chiudere funziona ancora.';
  }

  @override
  String get hlRejectTick =>
      'Il prezzo non rispetta gli scatti di prezzo di questo mercato. Prova un prezzo più tondo.';

  @override
  String get hlRejectMinNotional => 'Gli ordini devono valere almeno \$10.';

  @override
  String get hlRejectReduceOnly =>
      'Questo ordine può solo ridurre la tua posizione, e l\'avrebbe aumentata. La posizione potrebbe essere già chiusa.';

  @override
  String get hlRejectPostOnly =>
      'Un ordine post-only non può essere eseguito subito. Allontana il prezzo da quello di mercato.';

  @override
  String get hlRejectNoLiquidity =>
      'Non c\'era nessuna controparte a quel prezzo. Riprova o consenti più slippage.';

  @override
  String get hlRejectTpsl =>
      'Il prezzo di take-profit o stop-loss è dal lato sbagliato rispetto al prezzo attuale.';

  @override
  String get hlRejectOiCap =>
      'Questo mercato ha raggiunto il limite di open interest, quindi aumentare una posizione è in pausa. Puoi ancora ridurre o chiudere.';

  @override
  String get hlRejectOracle =>
      'Quel prezzo è troppo lontano dal prezzo di mercato.';

  @override
  String amountMinimumInline(String amount) {
    return 'Minimo $amount';
  }

  @override
  String get salSource => 'Fonte';

  @override
  String get portfolioStatVolume => 'Volume scambiato';

  @override
  String get portfolioStatTrades => 'Operazioni';

  @override
  String get investingDeposit => 'Deposito per Investire';

  @override
  String get predictionsDeposit => 'Deposito per Previsioni';

  @override
  String get walletActionsTitle => 'Hub finanziario';

  @override
  String portfolioCategoryShare(String percent) {
    return '$percent del totale';
  }

  @override
  String get shareHeaderLabel => 'Invia a un amico';

  @override
  String get bragPositionAction => 'Sfoggia questa posizione';

  @override
  String get bragPositionActionSub => 'Una card con il tuo risultato';

  @override
  String get bragPortfolioAction => 'Sfoggia il tuo portafoglio';

  @override
  String get bragBarLabel => 'Condividi e vantati';

  @override
  String get bragPortfolioBarLabel => 'Condividi il portafoglio';

  @override
  String get bragPnlBarLabel => 'Condividi i profitti';

  @override
  String get bragMyPnl => 'I miei profitti';

  @override
  String bragShareText(String title, String link) {
    return '$title su Kute $link';
  }

  @override
  String get bragMyPortfolio => 'Il mio portafoglio';

  @override
  String bragHoldingsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count altre',
      one: '+$count altra',
    );
    return '$_temp0';
  }

  @override
  String get bragCodeLabel => 'Codice';

  @override
  String get bragSinceYouBought => 'Dall\'acquisto';

  @override
  String get bragAboutIt => 'Vantatene';

  @override
  String get positionShareCardSub =>
      'Invia il mercato o mostra il tuo risultato';

  @override
  String get recoverYourAccountTitle => 'Recupera il tuo account';

  @override
  String get barNeedAmount => 'Inserisci un importo';

  @override
  String get barNeedLowerAmount => 'Riduci l\'importo';

  @override
  String get barNeedRaiseAmount => 'Aumenta l\'importo';

  @override
  String get barNeedRecipient => 'Aggiungi un destinatario';

  @override
  String get barNeedNetwork => 'Scegli una rete';

  @override
  String get barNeedCoin => 'Scegli una moneta';

  @override
  String get barNeedAddress => 'Incolla un indirizzo';

  @override
  String get barNeedValidAddress => 'Controlla l\'indirizzo';

  @override
  String get barNeedTick => 'Spunta la casella per continuare';

  @override
  String get barNeedPin => 'Inserisci il tuo PIN di 6 cifre';

  @override
  String get barNeedPinAgain => 'Inserisci di nuovo il PIN';

  @override
  String get barNeedPinCreate => 'Crea';

  @override
  String get barNeedName => 'Inserisci un nome';

  @override
  String get barNeedCode => 'Inserisci un codice';

  @override
  String get barNeedPhrase => 'Inserisci le tue 12 parole';

  @override
  String get passkeyChoiceHaveWallet => 'Ho già un wallet';

  @override
  String get startLogIn => 'Accedi';

  @override
  String get logInChoiceDescription => 'Scegli come aprire il tuo wallet.';

  @override
  String get logInWithWords => 'Usa le tue 12 parole';

  @override
  String get barNeedPublicKey => 'Incolla una chiave pubblica';

  @override
  String get barNeedNote => 'Scrivi una nota';

  @override
  String get barNeedFee => 'Scegli una commissione';

  @override
  String get barNeedPrice => 'Recupero del prezzo…';

  @override
  String get barNeedOption => 'Scegli un\'opzione';

  @override
  String get barNeedWallet => 'Scegli un wallet';

  @override
  String get barNeedCheckAmount => 'Controlla l\'importo';

  @override
  String get barNeedWait => 'Un attimo…';

  @override
  String get searchPredictionsOrManageAi =>
      'Cerca previsioni o gestisci con l\'IA';

  @override
  String get searchInvestmentsOrManageAi =>
      'Cerca investimenti o gestisci con l\'IA';

  @override
  String get searchOrManageAi => 'Cerca o gestisci con l\'IA';

  @override
  String get connectOwnAiTitle => 'Collega la tua IA';

  @override
  String get connectOwnAiSubtitle =>
      'Lascia che Claude, ChatGPT o Grok gestiscano il tuo wallet';

  @override
  String get financialHubAndSettings => 'Hub finanziario e impostazioni';

  @override
  String get portfolioStatsActive => 'Attive';

  @override
  String get portfolioStatsHistoric => 'Storico';

  @override
  String get portfolioStatAtStake => 'Importo in gioco';

  @override
  String get portfolioProfitLoss => 'Profitti';

  @override
  String slipCtaAddTo(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Aumenta il long · $amount',
        'other': 'Aumenta il short · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaReduce(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Riduci il long · $amount',
        'other': 'Riduci il short · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaClose(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Chiudi il long',
        'other': 'Chiudi il short',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaFlip(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Passa a long · $amount',
        'other': 'Passa a short · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionAdds(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Hai un long di $size $coin — questo lo aumenta',
        'other': 'Hai un short di $size $coin — questo lo aumenta',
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
            'Hai un long di $size $coin — questo lo riduce a $remaining $coin',
        'other':
            'Hai un short di $size $coin — questo lo riduce a $remaining $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionCloses(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Hai un long di $size $coin — questo lo chiude',
        'other': 'Hai un short di $size $coin — questo lo chiude',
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
            'Hai un long di $size $coin — questo lo chiude e apre un short di $remainder $coin',
        'other':
            'Hai un short di $size $coin — questo lo chiude e apre un long di $remainder $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptAddedTo(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Long aumentato',
        'other': 'Short aumentato',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptReduced(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Long ridotto · $size $coin',
        'other': 'Short ridotto · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptClosed(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Long chiuso',
        'other': 'Short chiuso',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptFlipped(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Passato a long · $size $coin',
        'other': 'Passato a short · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String get investmentsTotal => 'Totale investimenti';

  @override
  String oneBalanceMovingTo(String amount, String venue) {
    return '$amount in trasferimento verso $venue';
  }

  @override
  String oneBalanceComingBack(String amount, String venue) {
    return '$amount in rientro da $venue';
  }

  @override
  String oneBalanceWaitingToWithdraw(String amount) {
    return '$amount non disponibile fino al termine del ribilanciamento';
  }

  @override
  String oneBalanceIncoming(String amount) {
    return '$amount in arrivo';
  }

  @override
  String slipAddToInvestments(String amount) {
    return 'Aggiungi $amount a Dollari';
  }

  @override
  String slipCtaSideCoin(String side, String coin) {
    return '$side $coin';
  }

  @override
  String slipCtaSideMinimum(String side, String coin) {
    return '$side il minimo su $coin';
  }

  @override
  String slipCtaSideAmount(String side, String amount) {
    return '$side $amount';
  }

  @override
  String betPlaceOnSide(String side) {
    return 'Piazza il minimo su $side';
  }

  @override
  String betAmountOnSide(String amount, String side) {
    return '$amount su $side';
  }

  @override
  String slipAddThenOrder(String amount, String order) {
    return 'Aggiungi $amount · $order';
  }

  @override
  String slipShortOfMinimum(String amount) {
    return 'Mancano $amount al minimo';
  }

  @override
  String slipAddsToYourPosition(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Aumenta il tuo Long',
        'other': 'Aumenta il tuo Short',
      },
    );
    return '$_temp0';
  }

  @override
  String betSlipPaysIfYouWin(String side, String amount) {
    return '$side · paga $amount se vinci';
  }

  @override
  String get slipMoveFee => 'Commissione di trasferimento';

  @override
  String get slipMoveFromDollars => 'Trasferimento da Dollari';

  @override
  String get slipMoveFromBitcoin => 'Trasferimento da Bitcoin';

  @override
  String get slipMoveFromInvesting => 'Trasferimento da Investire';

  @override
  String get slipMoveFromPredictions => 'Trasferimento da Previsioni';

  @override
  String get addMoneyToInvestments => 'Aggiungi denaro a Dollari';

  @override
  String get depositFromSpendingWallet => 'Il tuo wallet di spesa';

  @override
  String depositFromSpendingWalletWithBalance(String amount) {
    return 'Il tuo wallet di spesa · $amount';
  }

  @override
  String get depositFromAnotherWalletSubtitle =>
      'Ottieni un indirizzo a cui inviare dollari';

  @override
  String get portfolioStatOpenPnl => 'Profitti aperti';

  @override
  String multiMoveSendTitle(String amount) {
    return 'Invia $amount';
  }

  @override
  String multiMoveTitle(String amount, String destination) {
    return 'Sposta $amount su $destination';
  }

  @override
  String multiMoveDeliveredRemaining(String delivered, String remaining) {
    return '$delivered consegnati · $remaining rimanenti';
  }

  @override
  String get activityPartlyDone => 'Completato in parte';

  @override
  String multiMoveStillIn(String amount, String place) {
    return '$amount è ancora in $place';
  }

  @override
  String multiMovePurchaseWaiting(String amount, String balance) {
    return 'I tuoi $amount sono in $balance. Tocca per spostarli in Bitcoin';
  }

  @override
  String multiMoveSendWaiting(String amount, String balance) {
    return 'I tuoi $amount sono in $balance. L’invio non è andato a buon fine';
  }

  @override
  String get usdReceiveDepositNow => 'Deposita ora';

  @override
  String get usdReceiveFromYourWallet => 'Dal tuo wallet';

  @override
  String get usdReceiveFromAnotherWallet => 'Da un altro wallet o exchange';

  @override
  String get receiveAnotherCrypto => 'Altra crypto';

  @override
  String anotherCryptoCoinsAndMore(String coins) {
    return '$coins e altre';
  }

  @override
  String anotherCryptoCoinsPair(String first, String second) {
    return '$first e $second';
  }

  @override
  String get usdWithdrawToYourWallet => 'Al tuo wallet';

  @override
  String get usdWithdrawToAnotherWallet => 'A un altro wallet o exchange';

  @override
  String get usdWithdrawNow => 'Preleva ora';

  @override
  String slipStepAddingToInvestments(String amount) {
    return 'Aggiunta di $amount a Dollari';
  }

  @override
  String get slipStepPreparingPrediction => 'Prepariamo la tua previsione';

  @override
  String get slipStepPreparingOrder => 'Prepariamo il tuo ordine';

  @override
  String slipStepPlacingBet(String amount, String side) {
    return 'Puntata di $amount su $side';
  }

  @override
  String slipStepOpeningOrder(String amount, String side, String market) {
    return 'Apertura di $amount $side $market';
  }

  @override
  String get slipStepTakingLonger =>
      'Ci vuole più del previsto. Ancora un attimo, quasi fatto.';

  @override
  String slipFundingReadyToPlace(String amount) {
    return 'I tuoi $amount sono in Dollari. Tocca per piazzare.';
  }

  @override
  String get slipFundingBitcoinBack =>
      'L\'aggiunta a Dollari non è andata a buon fine. I tuoi bitcoin stanno tornando.';

  @override
  String get slipFundingPriceMoved => 'Il prezzo si è mosso troppo in fretta.';

  @override
  String get slipFundingRoundClosed =>
      'Questo round si è chiuso prima che arrivassero i tuoi soldi.';

  @override
  String slipFundingRoundPriceMoved(String price) {
    return 'Il prezzo è passato a $price mentre i tuoi soldi si spostavano.';
  }

  @override
  String slipFundingRoundEnded(String amount) {
    return 'Questo round è finito mentre i tuoi soldi si spostavano. I tuoi $amount sono in Previsioni.';
  }

  @override
  String slipFundingInPredictions(String amount) {
    return 'I tuoi $amount sono in Previsioni. Tocca per riprovare.';
  }

  @override
  String slipFundingInInvesting(String amount) {
    return 'I tuoi $amount sono in Investire. Tocca per riprovare.';
  }

  @override
  String hlMarginStepAdding(String amount, String coin) {
    return 'Aggiunta di $amount di margine a $coin';
  }

  @override
  String hlMarginFundingReady(String amount) {
    return 'I tuoi $amount sono in Dollari. Tocca per aggiungere margine.';
  }

  @override
  String get positionProtectIt => 'Proteggila';

  @override
  String hlRiskLiquidationLong(String market, String price, String amount) {
    return 'Se $market scende a $price, questa posizione si chiude e perdi $amount.';
  }

  @override
  String hlRiskLiquidationShort(String market, String price, String amount) {
    return 'Se $market sale a $price, questa posizione si chiude e perdi $amount.';
  }

  @override
  String polyRiskOutcome(String outcome, String cost, String payout) {
    return 'Se $outcome perde, perdi $cost; se vince, ricevi $payout.';
  }

  @override
  String moneyStepMovingFrom(String amount, String source) {
    return 'Spostamento di $amount da $source';
  }

  @override
  String moneyStepMovedFrom(String amount, String source) {
    return '$amount spostati da $source';
  }

  @override
  String moneyStepMovingFromTo(
      String amount, String source, String destination) {
    return 'Spostamento di $amount da $source → $destination';
  }

  @override
  String moneyStepMovedFromTo(
      String amount, String source, String destination) {
    return '$amount spostati da $source → $destination';
  }

  @override
  String moneyStepMoveFailed(String amount, String source) {
    return '$amount da $source non sono stati spostati';
  }

  @override
  String moneyStepFellBack(String source, String via) {
    return 'Percorso $source occupato, passiamo da $via';
  }

  @override
  String moneyStepViaDollars(String source, String via) {
    return '$source passa da $via';
  }

  @override
  String moneyStepRouteUnavailable(String source, String via) {
    return 'Percorso $source non disponibile, passiamo da $via';
  }

  @override
  String moneyStepTooSmallDirect(String source, String via) {
    return 'Importo troppo piccolo per andare diretto da $source, passiamo da $via';
  }

  @override
  String multiMoveOrderWaiting(String amount, String balance) {
    return 'I tuoi $amount sono in $balance. L’ordine non è andato a buon fine';
  }

  @override
  String get moneyStepConverting => 'Conversione in pUSD';

  @override
  String get moneyStepConverted => 'Convertito in pUSD';

  @override
  String moneyStepGathering(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In attesa che arrivi tutto',
      two: 'In attesa che arrivino entrambi',
    );
    return '$_temp0';
  }

  @override
  String moneyStepGathered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Arrivato tutto',
      two: 'Arrivati entrambi',
    );
    return '$_temp0';
  }

  @override
  String moneyStepMovingTwo(
      String amount1, String source1, String amount2, String source2) {
    return 'Spostamento di $amount1 da $source1 e $amount2 da $source2';
  }

  @override
  String moneyStepMovingMany(String amount, int count) {
    return 'Spostamento di $amount da $count saldi';
  }

  @override
  String get moneyStepApproving => 'Approvazione della spesa';

  @override
  String get moneyStepApproved => 'Spesa approvata';

  @override
  String get moneyStepConfirming => 'Conferma del saldo';

  @override
  String get moneyStepConfirmed => 'Saldo confermato';

  @override
  String get moneyStepCrediting => 'Accredito sul saldo di trading';

  @override
  String get moneyStepCredited => 'Accreditato sul saldo di trading';

  @override
  String moneyStepBuying(String amount) {
    return 'Spostamento di $amount in Bitcoin';
  }

  @override
  String moneyStepBought(String amount) {
    return '$amount spostati in Bitcoin';
  }

  @override
  String get moneyStepArriving => 'In arrivo su Bitcoin';

  @override
  String get moneyStepArrived => 'Arrivato su Bitcoin';

  @override
  String moneyStepSending(String amount) {
    return 'Invio di $amount';
  }

  @override
  String moneyStepSent(String amount) {
    return 'Inviati $amount';
  }

  @override
  String moneyStepCompact(String source, String destination, String amount) {
    return '$source → $destination · $amount';
  }

  @override
  String moneyJourneyAt(String place) {
    return 'A $place';
  }

  @override
  String moneyJourneyArrived(int count, int total) {
    return '$count di $total arrivati';
  }

  @override
  String get moneyJourneyPlaced => 'Piazzato!';

  @override
  String cctpRefundReturnedTo(String network, String address) {
    return 'Rimborsato al tuo indirizzo $network $address.';
  }

  @override
  String get cctpRefundMoveWithWallet =>
      'Per spostarlo, usa un wallet come MetaMask con la stessa frase di recupero.';

  @override
  String get cctpRefundContactSupport => 'Per spostarlo, contatta il supporto.';

  @override
  String get portfolioSectionPnlCharts => 'Profitti';

  @override
  String get portfolioSectionBalances => 'Posizioni';

  @override
  String balanceChangePastWeek(String change) {
    return '$change nell\'ultima settimana';
  }

  @override
  String balanceChangePastMonth(String change) {
    return '$change nell\'ultimo mese';
  }

  @override
  String balanceChangePast3Months(String change) {
    return '$change negli ultimi 3 mesi';
  }

  @override
  String balanceChangePastYear(String change) {
    return '$change nell\'ultimo anno';
  }

  @override
  String balanceChangeAllTime(String change) {
    return '$change in totale';
  }

  @override
  String balanceChangeSince(String change, String date) {
    return '$change dal $date';
  }

  @override
  String balanceChangeBetween(String change, String start, String end) {
    return '$change, $start – $end';
  }

  @override
  String get balanceNoChangePastWeek =>
      'Nessuna variazione nell\'ultima settimana';

  @override
  String get balanceNoChangePastMonth => 'Nessuna variazione nell\'ultimo mese';

  @override
  String get balanceNoChangePast3Months =>
      'Nessuna variazione negli ultimi 3 mesi';

  @override
  String get balanceNoChangePastYear => 'Nessuna variazione nell\'ultimo anno';

  @override
  String balanceNoChangeSince(String date) {
    return 'Nessuna variazione dal $date';
  }

  @override
  String balanceNoChangeBetween(String start, String end) {
    return 'Nessuna variazione, $start – $end';
  }

  @override
  String get balanceChartEmptyBitcoin =>
      'Il tuo saldo nel tempo apparirà qui quando avrai bitcoin';

  @override
  String get balanceChartEmptyDollars =>
      'Il tuo saldo nel tempo apparirà qui quando avrai dollari';

  @override
  String get chartPeriodPastDay => 'Ultimo giorno';

  @override
  String get chartPeriodPastWeek => 'Ultima settimana';

  @override
  String get chartPeriodPastMonth => 'Ultimo mese';

  @override
  String get chartPeriodPast3Months => 'Ultimi 3 mesi';

  @override
  String get chartPeriodPastYear => 'Ultimo anno';

  @override
  String get chartPeriodAllTime => 'Da sempre';

  @override
  String get chartNoChange => 'Nessuna variazione';

  @override
  String get pnlChartNoHistory =>
      'I tuoi profitti compaiono dopo la tua prima posizione.';

  @override
  String get balanceChartNoHistory =>
      'Lo storico del saldo inizia con la tua prima transazione.';

  @override
  String get pnlChartEmpty =>
      'I tuoi profitti appariranno qui quando farai trading o previsioni';

  @override
  String portfolioPositionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count posizioni',
      one: '1 posizione',
    );
    return '$_temp0';
  }

  @override
  String get portfolioBuyingPower => 'Disponibile da investire';

  @override
  String get portfolioNoOpenPositions => 'Nessuna posizione aperta';

  @override
  String portfolioRowShares(String shares, String price) {
    return '$shares quote · media $price';
  }

  @override
  String portfolioRowEntry(String price) {
    return 'ingresso $price';
  }

  @override
  String get activityOnItsWay => 'In arrivo';

  @override
  String get investingTradfi => 'Tradizionale';

  @override
  String get purchaseShort => 'Compra';

  @override
  String get categoryGroupDiscover => 'Scopri';

  @override
  String get categoryGroupMarkets => 'Mercati';

  @override
  String get categoryGroupTopics => 'Argomenti';

  @override
  String get categoryGroupTrendingNow => 'Di tendenza ora';

  @override
  String categoryStatMarkets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mercati',
      one: '1 mercato',
    );
    return '$_temp0';
  }

  @override
  String get categoryStatMostActive => 'Più attivi';

  @override
  String get categoryStatToday => 'oggi';

  @override
  String categoryStatVolToday(String amount) {
    return '$amount vol oggi';
  }

  @override
  String categoryAllOf(String group) {
    return 'Tutto in $group';
  }

  @override
  String get searchHomeMovingNow => 'In movimento';

  @override
  String get searchHomeTrendingPredictions => 'Previsioni di tendenza';

  @override
  String get barPickMarketGroup => 'Scegli un gruppo di mercati';

  @override
  String get barPickMarketGroupSub => 'o chiedi a Sal di trovarne uno';

  @override
  String get barShareWithFriends => 'Invia a un amico';

  @override
  String get barShareMarketSub => 'Invia il mercato o una previsione';

  @override
  String get barSharePositionSub => 'Invia il mercato o la tua posizione';

  @override
  String get shareTheMarket => 'Invia il mercato';

  @override
  String get shareTheMarketSub => 'Ricevono un link per guardarlo';

  @override
  String get shareThisPosition => 'Invia questa posizione';

  @override
  String get shareThisPositionSub => 'Il mercato e come sta andando';

  @override
  String get sendThisPrediction => 'Invia questa previsione';

  @override
  String get sendThisInvestment => 'Invia questo investimento';

  @override
  String get sendThisPickSub => 'Ricevono la tua scelta, pronta da piazzare';

  @override
  String sharePickOn(String outcome, String title) {
    return '$outcome su $title';
  }

  @override
  String get portfolioInvestedLabel => 'Investito';

  @override
  String get portfolioAvailableLabel => 'Disponibile';

  @override
  String get balanceNoHistoryTitle => 'Ancora nessuno storico del saldo';

  @override
  String get balanceNoHistorySub => 'Inizia con la tua prima transazione.';

  @override
  String balanceGoalLevel(int level) {
    return 'Livello $level';
  }

  @override
  String get balanceLevelName0 => 'Pisolino Kute';

  @override
  String get balanceLevelName1 => 'Moneta Kute';

  @override
  String get balanceLevelName2 => 'Pila Kute';

  @override
  String get balanceLevelName3 => 'Podio Kute';

  @override
  String get balanceLevelName4 => 'Valigetta Kute';

  @override
  String get balanceLevelName5 => 'Caveau Kute';

  @override
  String get balanceLevelName6 => 'Torre Kute';

  @override
  String get balanceLevelName7 => 'Lingotti Kute';

  @override
  String get balanceLevelName8 => 'Mucchio Kute';

  @override
  String get balanceLevelName9 => 'Corona Kute';

  @override
  String get balanceLevelName10 => 'Leggenda Kute';

  @override
  String get balanceLevelName11 => 'Fuori dai grafici Kute';

  @override
  String balanceGoalProgress(int percent, String goal) {
    return '$percent% verso $goal';
  }

  @override
  String get balanceGoalsHeading => 'Obiettivi';

  @override
  String get balanceGoalsTab => 'Obiettivi';

  @override
  String get balanceLadderTitle => 'Livelli';

  @override
  String balanceLadderFrom(String amount) {
    return 'Da $amount';
  }

  @override
  String balanceLadderUnder(String amount) {
    return 'Meno di $amount';
  }

  @override
  String get balanceGoalNext => 'Prossimo obiettivo';

  @override
  String balanceGoalToGo(String amount) {
    return 'Mancano $amount';
  }

  @override
  String balanceGoalChartLabel(String goal) {
    return 'Prossimo: $goal';
  }

  @override
  String balanceGoalMove(String amount) {
    return 'Sposta $amount in Dollari';
  }

  @override
  String get balanceGoalMovePlain => 'Sposta in Dollari';

  @override
  String balanceMilestonePassed(String amount) {
    return 'Hai superato $amount';
  }

  @override
  String get balanceMilestonePassedLine =>
      'Bitcoin e dollari insieme. Sal fa finta di niente.';

  @override
  String get pnlNoHistoryTitle => 'Ancora nessun profitto';

  @override
  String get pnlByVenue => 'Per piattaforma';

  @override
  String get portfolioPnlAllVenues => 'Tutto';

  @override
  String portfolioOpenPnlNotCharted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count posizioni fuori dal grafico (storico non disponibile)',
      one: '1 posizione fuori dal grafico (storico non disponibile)',
    );
    return '$_temp0';
  }

  @override
  String portfolioHeroUp(String amount) {
    return 'Su di $amount';
  }

  @override
  String portfolioHeroDown(String amount) {
    return 'Giù di $amount';
  }

  @override
  String portfolioPnlYoureUp(String amount) {
    return 'Sei in guadagno di $amount';
  }

  @override
  String portfolioPnlYoureDown(String amount) {
    return 'Sei in perdita di $amount';
  }

  @override
  String get portfolioPnlFromClosed => 'Da posizioni chiuse';

  @override
  String get portfolioPnlOnOpen => 'Su posizioni aperte';

  @override
  String get portfolioPnlByProduct => 'Per prodotto';

  @override
  String get portfolioClosedPositions => 'Posizioni chiuse';

  @override
  String get portfolioBrowseInvesting => 'Esplora gli investimenti';

  @override
  String get dollarsStartInvesting => 'Inizia a investire';

  @override
  String get activityFilterTrades => 'Operazioni';

  @override
  String get activityFilterPayouts => 'Pagamenti';

  @override
  String get activityFilterTransfers => 'Trasferimenti';

  @override
  String activityRowClosedLong(String coin) {
    return 'Chiuso · $coin Long';
  }

  @override
  String activityRowClosedShort(String coin) {
    return 'Chiuso · $coin Short';
  }

  @override
  String get pnlStatRealisedAllTime => 'Realizzato totale';

  @override
  String get pnlStatUnrealisedAllTime => 'Non realizzato totale';

  @override
  String portfolioInvestedInVenue(String venue) {
    return 'Investito in $venue';
  }

  @override
  String get pnlStatWinRate => 'Tasso di successo';

  @override
  String get portfolioAllTime => 'Da sempre';

  @override
  String get barWhatIsThis => 'Cos\'è questo?';

  @override
  String get barReceiveExplainSub => 'Sal spiega come funziona la ricezione';

  @override
  String get barReceiveQuestion =>
      'Spiegami questa schermata di ricezione: il QR, l\'indirizzo Lightning, Unificato vs Solo Bitcoin vs Solo Lightning, e cosa significa «Accetta anche»';

  @override
  String get barScannerLabel => 'Cosa posso scansionare?';

  @override
  String get barScannerQuestion =>
      'Cosa posso scansionare con lo scanner di Kute: indirizzi, fatture, codici QR, e cosa succede dopo una scansione?';

  @override
  String get barBackupLabel => 'Perché fare il backup?';

  @override
  String get barBackupQuestion =>
      'Perché dovrei fare il backup del mio wallet, cos\'è la frase di recupero e come la tengo al sicuro?';

  @override
  String get barReceiptLabel => 'Cos\'è successo qui?';

  @override
  String get barReceiptQuestion =>
      'Spiegami questa ricevuta di transazione: cosa si è mosso, le commissioni, lo stato e cosa significa ogni riga';

  @override
  String get barAskSalSub => 'Chiedi a Sal di questa schermata';

  @override
  String get barMoveMoney => 'Sposta denaro';

  @override
  String get barMoveMoneySub => 'chiedi a Sal dove dovrebbe andare';

  @override
  String get barAskWhatNext => 'Chiedi a Sal cosa succede ora';

  @override
  String get barAskAboutKute => 'Chiedi a Sal di Kute';

  @override
  String get searchHomeRecent => 'Recenti';

  @override
  String get searchHomeClear => 'Cancella';

  @override
  String get searchScopeTitle => 'Cerca in';

  @override
  String get searchShowMore => 'Mostra altri';

  @override
  String get shareSendToAnyone => 'Invia a chiunque';

  @override
  String get shareSendToAnyoneSubtitle => 'Un link da riscuotere con Kute';

  @override
  String get shareWhoIsItFor => 'Per chi è?';

  @override
  String get shareFirstNameHint => 'Nome (facoltativo)';

  @override
  String get shareCreateLink => 'Crea link';

  @override
  String get shareCreatingLink => 'Creazione del link';

  @override
  String get shareCreateFailed => 'Impossibile creare il link. Riprova.';

  @override
  String shareAmountInBitcoin(String amount) {
    return '$amount in Bitcoin';
  }

  @override
  String shareMessageNamed(String name, String amount, String url) {
    return '$name, ti ho inviato $amount con Kute. Riscuoti qui: $url';
  }

  @override
  String shareMessageUnnamed(String amount, String url) {
    return 'Ti ho inviato $amount con Kute. Riscuoti qui: $url';
  }

  @override
  String shareMessagePredictionNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, ti ho inviato una previsione su Kute: $outcome su $title, $amount. Riscuotila: $url';
  }

  @override
  String shareMessagePredictionUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Ti ho inviato una previsione su Kute: $outcome su $title, $amount. Riscuotila: $url';
  }

  @override
  String shareMessageInvestmentNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, ti ho inviato un investimento su Kute: $outcome su $title, $amount. Riscuotilo: $url';
  }

  @override
  String shareMessageInvestmentUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Ti ho inviato un investimento su Kute: $outcome su $title, $amount. Riscuotilo: $url';
  }

  @override
  String shareLinkSentWaiting(String name) {
    return 'Link inviato · in attesa che $name lo riscuota';
  }

  @override
  String get shareLinkSentWaitingUnnamed =>
      'Link inviato · in attesa di riscossione';

  @override
  String get shareLinkClaimedReady => 'Riscosso · pronto da inviare';

  @override
  String get shareLinkPaid => 'Inviato';

  @override
  String get shareLinkCancelled => 'Annullato';

  @override
  String get shareLinkExpired => 'Scaduto';

  @override
  String get shareLinkCancel => 'Annulla link';

  @override
  String get shareLinkCancelFailed => 'Impossibile annullare il link. Riprova.';

  @override
  String get shareLinkShareAgain => 'Condividi di nuovo';

  @override
  String get sharePendingLinksTitle => 'Link che hai inviato';

  @override
  String shareClaimedPromptTitle(String name, String amount) {
    return '$name ha riscosso i tuoi $amount';
  }

  @override
  String shareClaimedPromptTitleUnnamed(String amount) {
    return 'I tuoi $amount sono stati riscossi';
  }

  @override
  String get shareClaimedPromptBody =>
      'Invialo ora per completare. Lascia il tuo wallet solo quando confermi.';

  @override
  String get shareSendNow => 'Invia ora';

  @override
  String get shareLater => 'Più tardi';

  @override
  String get storageWarningBackupTitle => 'Scrivi le tue 12 parole';

  @override
  String get storageWarningBackupBody =>
      'Questo wallet si trova in questo browser. Il browser può cancellare i dati di un sito se non lo apri per 7 giorni. Le tue 12 parole sono l\'unico modo per recuperarlo.';

  @override
  String get storageWarningHomeScreenTitle =>
      'Aggiungi Kute alla schermata Home';

  @override
  String get storageWarningHomeScreenBody =>
      'Nella schermata Home, Kute conserva i suoi dati anche se non lo apri per un po\'. Apri il menu Condividi e scegli Aggiungi alla schermata Home. Lì Kute parte vuoto: tocca Accedi e inserisci le tue 12 parole.';

  @override
  String get storageWarningDockTitle => 'Aggiungi Kute al Dock';

  @override
  String get storageWarningDockBody =>
      'In Safari, scegli File, poi Aggiungi al Dock. Kute si apre quindi dal Dock come un\'app a sé, separata da Safari. Parte vuoto: scegli Accedi e inserisci le tue 12 parole.';

  @override
  String get shareSendFailed =>
      'Invio non riuscito. Kute te lo richiederà alla prossima apertura.';

  @override
  String claimTitle(String sender, String amount) {
    return '$sender ti ha inviato $amount';
  }

  @override
  String get claimSomeone => 'Qualcuno';

  @override
  String claimMarketLine(String market) {
    return 'per una previsione su $market';
  }

  @override
  String get claimButton => 'Riscuoti';

  @override
  String get claimClaiming => 'Riscossione';

  @override
  String get claimOnItsWay => 'In arrivo';

  @override
  String claimArrivesWhenOpens(String sender) {
    return 'Arriva quando $sender apre Kute.';
  }

  @override
  String claimSentPrediction(String sender) {
    return '$sender ti ha inviato una previsione';
  }

  @override
  String claimSentInvestment(String sender) {
    return '$sender ti ha inviato un investimento';
  }

  @override
  String claimPickAmount(String outcome, String amount) {
    return '$outcome · $amount';
  }

  @override
  String claimWaitingForSender(String sender) {
    return 'In attesa che $sender lo invii';
  }

  @override
  String claimArrivedInDollars(String amount) {
    return '$amount è nei tuoi Dollari';
  }

  @override
  String get claimPlacePrediction => 'Piazza la previsione';

  @override
  String get claimPlaceInvestment => 'Piazza l\'investimento';

  @override
  String get claimOpenMarket => 'Apri il mercato';

  @override
  String get claimAlreadyClaimed => 'Questo link è già stato riscosso.';

  @override
  String get claimExpired => 'Questo link è scaduto.';

  @override
  String get claimUnavailable => 'Questo link non è disponibile.';

  @override
  String get claimFailed => 'Riscossione non riuscita. Riprova.';

  @override
  String get claimNeedsWallet =>
      'Il tuo wallet è ancora in preparazione. Riprova tra un attimo.';

  @override
  String get shareMarketShareLink => 'Invia il link';

  @override
  String shareMarketLookAt(String title, String link) {
    return 'Guarda questo su Kute: $title $link';
  }

  @override
  String shareMarketChance(String chance) {
    return '$chance% di probabilità';
  }

  @override
  String get sendRecipientSearchHint => 'Nome, telefono o indirizzo cripto';

  @override
  String get sendRecipientSearchHintNoPhone => 'Nome o indirizzo cripto';

  @override
  String get sendMoveToYourDollars => 'Sposta nei tuoi Dollari';

  @override
  String get sendMoveToYourBitcoin => 'Sposta nel tuo Bitcoin';

  @override
  String sendWhatTitle(String name) {
    return 'Invia a $name';
  }

  @override
  String get sendWhatSubtitle => 'Cosa invii?';

  @override
  String get sendWhatGift => 'Una previsione o un investimento';

  @override
  String get sendDollarsTitle => 'Invia dollari';

  @override
  String sendCoinTitle(String coin) {
    return 'Invia $coin';
  }

  @override
  String get sendContacts => 'Contatti';

  @override
  String get sendToAFriend => 'Invia a un amico';

  @override
  String get sendToAFriendSub =>
      'Lo riscuotono con Kute, senza bisogno di wallet';

  @override
  String get sendDollarsToAFriend => 'Invia dollari a un amico';

  @override
  String get sendSomeoneElse => 'Qualcun altro';

  @override
  String get sendAllowContactsInSettings =>
      'Consenti i contatti nelle Impostazioni';

  @override
  String get sendAllowContactsInSettingsSub =>
      'Kute può mostrare solo i contatti che consenti';

  @override
  String get sendNoContactsMatch => 'Nessun contatto corrispondente';

  @override
  String get sendContactsSearchHint => 'Cerca contatti';

  @override
  String get sendContactsSeeYours => 'Vedi i tuoi contatti';

  @override
  String get sendContactsSeeYoursSub => 'Invia agli amici dalla tua rubrica';

  @override
  String sendLinkToPhone(String phone) {
    return 'Invia un link a $phone';
  }

  @override
  String get sendBadgeKute => 'Su Kute';

  @override
  String get sendBadgeLightning => 'Indirizzo Lightning';

  @override
  String get usdReceiveFromYourBitcoin => 'Dal tuo Bitcoin';

  @override
  String get receiveFromYourDollars => 'Dai tuoi Dollari';

  @override
  String usdDollarsBalanceLine(String amount) {
    return '$amount in Dollari';
  }

  @override
  String get receiveBitcoinAndLightning => 'Bitcoin e Lightning';

  @override
  String get sendRailBitcoinOnchain => 'Bitcoin · on-chain';

  @override
  String get sendRailLightning => 'Lightning';

  @override
  String get sendRailSpark => 'Spark';

  @override
  String usdSendNotNetworkAddress(String network) {
    return 'Non è un indirizzo $network';
  }

  @override
  String usdSendResolvedRail(String network, String asset) {
    return '$network · $asset';
  }

  @override
  String get sendPickMarket => 'Invia una previsione o un investimento';

  @override
  String get sendPickMarketSub => 'Cerca un mercato, poi scegli il lato';

  @override
  String get sendPickMarketSearchHint => 'Cerca in previsioni e investimenti';

  @override
  String get sendPickMarketNoResults => 'Nessun risultato';

  @override
  String get sendPickSideSub => 'Scegli il lato che ricevono';

  @override
  String get shareSendAgainWhatsApp => 'Invia di nuovo via WhatsApp';

  @override
  String get shareSendAgainSms => 'Invia di nuovo via SMS';

  @override
  String get sendToLabel => 'Invia a';

  @override
  String get predictionsChance => 'probabilità';

  @override
  String get actionSoon => 'Presto';

  @override
  String get sendDollarsCaption => '\$ · stocks · ₿';

  @override
  String get buyDollarsAction => 'Compra dollari';

  @override
  String get passkeyPrfUnsupportedTitle =>
      'Questo gestore di password non può contenere il tuo wallet Kute';

  @override
  String get passkeyPrfUnsupportedBody =>
      'Non supporta la chiave di cui Kute ha bisogno, quindi non è stato creato nulla.';

  @override
  String get passkeyPrfUseApplePasswords => 'Usa l\'app Password di Apple';

  @override
  String get passkeyPrfUseGooglePasswordManager =>
      'Usa Gestore delle password di Google';

  @override
  String get passkeyPrfPickApplePasswords => 'Scegli Password quando richiesto';

  @override
  String get passkeyPrfPickGooglePasswordManager =>
      'Scegli Gestore delle password di Google quando richiesto';

  @override
  String get passkeyPrfUsePhraseInstead => 'Usa invece una frase di recupero';

  @override
  String get passkeyPrfTryAgain => 'Riprova';

  @override
  String get passkeyPrfSignInTitle =>
      'Questo gestore di password non ha restituito la tua chiave Kute';

  @override
  String get passkeyPrfSignInBody =>
      'Non è stato modificato nulla. Riprova e scegli il gestore di password che contiene la tua passkey Kute.';

  @override
  String get passkeyPrfRestoreBody =>
      'Non supporta la chiave di cui Kute ha bisogno per aprire il tuo wallet. Ripristina invece con la tua frase di recupero.';

  @override
  String get passkeyPrfRestoreWithPhrase =>
      'Ripristina con la tua frase di recupero';

  @override
  String get passkeyChoiceWorksWithApple =>
      'Funziona con l\'app Password di Apple';

  @override
  String get passkeyChoiceWorksWithGoogle =>
      'Funziona con Gestore delle password di Google';

  @override
  String get sendRecipientSendingTo => 'Invio a';

  @override
  String get sendRecipientChange => 'Cambia';

  @override
  String get sendOtherContacts => 'Altri contatti';

  @override
  String get chartSheetTitle => 'Grafico';

  @override
  String get chartIndEmaNote => 'Trend di breve, cambia in fretta';

  @override
  String get chartIndBb => 'Bande di Bollinger';

  @override
  String get chartIndBbNote => 'Quanto oscilla di solito il prezzo';

  @override
  String get chartIndRsiNote => 'Se acquisti o vendite sono eccessivi';

  @override
  String get chartIndMacdNote => 'Il momentum gira al rialzo o al ribasso';

  @override
  String get chartIndVwapNote => 'Prezzo medio pagato, ponderato per volume';

  @override
  String get chartIndVolumeNote => 'Quanto è stato scambiato in ogni periodo';

  @override
  String get chartReset => 'Ripristina';

  @override
  String chartPaneLimit(String name) {
    return '$name disattivato: sotto il grafico ne stanno due';
  }

  @override
  String get chartToolCursor => 'Cursore';

  @override
  String get chartToolHorizontalLine => 'Linea orizzontale';

  @override
  String get chartToolPriceLine => 'Linea di prezzo';

  @override
  String get chartPriceLines => 'Linee di prezzo';

  @override
  String get chartPriceLineNew => 'Nuova linea';

  @override
  String get chartPriceLineNewNote => 'Controllata solo con Kute aperta';

  @override
  String get chartPriceLineAbove => 'Sopra il prezzo';

  @override
  String get chartPriceLineBelow => 'Sotto il prezzo';

  @override
  String chartPriceLineReachedOn(String when) {
    return 'Raggiunta il $when';
  }

  @override
  String chartPriceLineReachedToast(String coin, String price) {
    return '$coin ha raggiunto $price';
  }

  @override
  String chartPriceLineLimit(int count) {
    return 'Hai $count linee di prezzo. Rimuovine una per aggiungerne un\'altra.';
  }

  @override
  String get chartPriceLineAtPrice =>
      'Questo è il prezzo attuale. Scegli un livello sopra o sotto.';

  @override
  String get chartPriceLineTooFar =>
      'È troppo lontano dal prezzo. Scegli un livello più vicino.';

  @override
  String get chartPriceLineRemoveTitle => 'Rimuovere questa linea di prezzo?';

  @override
  String chartPriceLineRemoveBody(String coin, String price) {
    return '$coin a $price';
  }

  @override
  String get chartPriceLineRemoveCta => 'Rimuovi';

  @override
  String get chartMoreTools => 'Altro';

  @override
  String get chartColor => 'Colore';

  @override
  String get chartBlueColor => 'Blu';

  @override
  String get chartLineSolid => 'Linea continua';

  @override
  String get chartLineDashed => 'Linea tratteggiata';

  @override
  String get chartExtendLine => 'Estendi a destra';

  @override
  String get chartLock => 'Blocca';

  @override
  String get chartUnlock => 'Sblocca';

  @override
  String get chartDuplicate => 'Duplica';

  @override
  String chartHintTapFirstPoint(String tool) {
    return 'Tocca il primo punto: $tool';
  }

  @override
  String get chartHintTapSecondPoint => 'Ora tocca il secondo punto.';

  @override
  String chartHintToolKept(String tool) {
    return '$tool resta attivo. Toccalo per smettere.';
  }

  @override
  String get chartHintLocked => 'Bloccato. Sbloccalo per spostarlo.';

  @override
  String get chartHintPickToolKeep =>
      'Scegli uno strumento. Tocca due volte per tenerlo attivo.';

  @override
  String hlAboutTradedOn(String venue, String kind) {
    return 'Negoziato su $venue · $kind';
  }

  @override
  String hlAboutMarketLabel(String name, String ticker) {
    return '$name ($ticker)';
  }

  @override
  String hlAboutFallbackBuilder(String market, String kind, String venue) {
    return '$market · $kind negoziato su $venue tramite Hyperliquid.';
  }

  @override
  String hlAboutFallbackMain(String market, String kind) {
    return '$market · $kind negoziato su Hyperliquid.';
  }

  @override
  String get hlAboutKindCryptoPerp =>
      'un contratto perpetuo su un token crypto';

  @override
  String get hlAboutKindStockPerp =>
      'un contratto perpetuo legato a un\'azione';

  @override
  String get hlAboutKindCommodityPerp =>
      'un contratto perpetuo legato a una materia prima';

  @override
  String get hlAboutKindIndexPerp => 'un contratto perpetuo legato a un indice';

  @override
  String get hlAboutKindFxPerp =>
      'un contratto perpetuo su una coppia di valute';

  @override
  String get hlAboutKindPreIpoPerp =>
      'un contratto perpetuo su una società privata prima della sua IPO';

  @override
  String get hlAboutKindRatesPerp =>
      'un contratto perpetuo sui tassi di interesse';

  @override
  String get hlAboutKindPerp => 'un contratto perpetuo';

  @override
  String get hlAboutKindSpot => 'un token spot';

  @override
  String get hlAboutKindStockSpot => 'un token spot che segue un\'azione';

  @override
  String get hlAboutKindCommoditySpot =>
      'un token spot che segue una materia prima';

  @override
  String get hlAboutKindIndexSpot => 'un token spot che segue un indice';

  @override
  String get receiptAskWhatHappened => 'Cos\'è successo qui?';

  @override
  String receiptCardOnSide(String side) {
    return 'Sto con $side';
  }

  @override
  String get receiptCardEntryChance => 'Probabilità al mio ingresso';

  @override
  String get receiptCardCashedOut => 'Incassato';

  @override
  String receiptCardSoldFor(String amount) {
    return 'Venduto per $amount';
  }

  @override
  String get receiptCardNotThisTime => 'Non stavolta';

  @override
  String get receiptCardPaidOut => 'Pagato';

  @override
  String get receiptCardMoved => 'Spostato';

  @override
  String get receiptEdgeNoBank => 'Nessuna banca è stata maltrattata.';

  @override
  String get receiptEdgeSentNext => 'Inviato. Avanti il prossimo.';

  @override
  String get receiptEdgeLanded => 'Arrivato. Nessun modulo compilato.';

  @override
  String get receiptEdgeIncoming => 'In arrivo. La pazienza è una funzione.';

  @override
  String get receiptEdgeMoved => 'Stessi soldi. Posto migliore.';

  @override
  String get receiptEdgeStacked => 'Accumulato un altro po\'.';

  @override
  String get receiptEdgeTookSome => 'Tolto qualcosa dal tavolo.';

  @override
  String get receiptEdgeLockedIn => 'Deciso. Ora si aspetta.';

  @override
  String get receiptEdgeOnRecord => 'La mia previsione. Agli atti.';

  @override
  String get receiptEdgeTookWin => 'Preso il guadagno e via.';

  @override
  String get receiptEdgeCutIt => 'Tagliato. Si va avanti.';

  @override
  String get receiptEdgeInAndOut => 'Dentro e fuori.';

  @override
  String get receiptEdgeWrongToday => 'Sbagliato oggi. Si torna domani.';

  @override
  String get receiptEdgeLesson => 'Lezione pagata per intero.';

  @override
  String get receiptEdgeCollected => 'Previsto. Incassato.';

  @override
  String get receiptEdgeOpened => 'Dentro. Ora tocca al mercato.';

  @override
  String get receiptResult => 'Risultato';

  @override
  String get categoryFilterPrompt => 'Filtra';

  @override
  String activityPaidFrom(String source) {
    return 'Pagato da $source';
  }

  @override
  String activityPaidFromBoth(String first, String second) {
    return 'Pagato da $first e $second';
  }

  @override
  String predictNextWindow(String time) {
    return 'Prossimo · $time';
  }

  @override
  String predictRoundWindow(String asset, String start, String end) {
    return '$asset Sale o Scende · $start–$end';
  }

  @override
  String predictUpOrDownCompact(String asset, int minutes) {
    return '$asset sale o scende · $minutes min';
  }

  @override
  String get sendFrequent => 'Frequenti';

  @override
  String get sendAllContacts => 'Tutti i contatti';

  @override
  String get shareCardReadyTitle => 'La tua card è pronta';

  @override
  String shareCardToday(String change) {
    return '$change oggi';
  }

  @override
  String shareCardForNamed(String name) {
    return 'Per $name';
  }

  @override
  String get shareCardForYou => 'Per te';

  @override
  String shareCardPickForNamed(String name) {
    return '$name, una dritta per te';
  }

  @override
  String get shareCardPickForYou => 'Una dritta per te';

  @override
  String get shareCardInvestmentForYou => 'Un investimento per te';

  @override
  String shareCardInvestmentForNamed(String name) {
    return '$name, un investimento per te';
  }

  @override
  String shareCardPositionInvest(String side, String asset) {
    return '$side $asset';
  }

  @override
  String shareCardOutcomeToWin(String outcome) {
    return 'Vince $outcome';
  }

  @override
  String shareCardInBitcoin(String amount) {
    return 'in bitcoin · $amount';
  }

  @override
  String get shareCardClaimOnKute => 'Riscattalo su Kute';

  @override
  String get shareEdgeStockEarly =>
      'Alcuni di noi comprano prima dei titoli dei giornali.';

  @override
  String shareEdgeStockWelcome(String change) {
    return 'Su del $change. Prego.';
  }

  @override
  String shareEdgeStockToldYou(String name) {
    return '$name. Te l\'avevo detto.';
  }

  @override
  String get shareEdgeStockDiscount => 'Uno sconto, non un disastro.';

  @override
  String get shareEdgeStockPanic => 'Compro mentre tu vai nel panico.';

  @override
  String shareEdgePredictionEarly(String chance) {
    return '$chance dice che sono in anticipo, non in errore.';
  }

  @override
  String shareEdgePredictionCrowd(String chance) {
    return 'Il $chance della folla si sbaglia.';
  }

  @override
  String get shareEdgePredictionDare => 'Prendi l’altra parte. Ti sfido.';

  @override
  String get shareEdgePredictionPolitics =>
      'I sondaggi sono opinioni. Questi sono soldi.';

  @override
  String shareEdgePredictionSports(String outcome) {
    return '$outcome o niente.';
  }

  @override
  String get shareEdgeMoneyWisely => 'Spendili con giudizio. O no.';

  @override
  String get shareEdgeMoneyFlex => 'Consideralo un flex.';

  @override
  String get shareEdgeMoneyBitcoin => 'Bitcoin gratis. Roba rara.';

  @override
  String get shareEdgeBragPattern => 'Non è fortuna. È fiuto.';

  @override
  String shareEdgeBragScrolling(String amount) {
    return '$amount mentre scrollavi.';
  }

  @override
  String get shareEdgeBragStillTrading => 'In rosso, ma ancora in partita.';

  @override
  String shareEdgeBragCharacter(String amount) {
    return 'Formazione del carattere, $amount alla volta.';
  }

  @override
  String get shareEdgePatience => 'Anche la pazienza è una posizione.';

  @override
  String shareCardChanceOf(String outcome) {
    return 'Probabilità di $outcome';
  }

  @override
  String shareCardAmountOn(String amount, String outcome) {
    return '$amount su $outcome';
  }

  @override
  String get bragMyPosition => 'La mia posizione';

  @override
  String get shareCardOutcomeYes => 'Sì';

  @override
  String get shareCardOutcomeNo => 'No';

  @override
  String shareCardHeadlineUp(String name, String price, String change) {
    return '$name a $price, in rialzo del $change oggi';
  }

  @override
  String shareCardHeadlineDown(String name, String price, String change) {
    return '$name a $price, in calo del $change oggi';
  }

  @override
  String shareCardHeadlineIs(String name, String price) {
    return '$name vale $price';
  }

  @override
  String shareCardHeadlinePreIpo(String name, String price) {
    return '$name tratta a un prezzo implicito di $price';
  }

  @override
  String shareCardHeadlineBarrel(String name, String price) {
    return '$name a $price al barile';
  }

  @override
  String shareCardHeadlineOunce(String name, String price) {
    return '$name a $price l\'oncia';
  }

  @override
  String shareCardHeadlineAt(String name, String price) {
    return '$name a $price';
  }

  @override
  String shareCardHeadlinePoliticsNamed(String outcome, String chance) {
    return '$outcome: $chance di probabilità secondo i mercati';
  }

  @override
  String shareCardHeadlinePoliticsBinary(String chance) {
    return 'Secondo i mercati: $chance di probabilità';
  }

  @override
  String shareCardHeadlineSportsVs(
      String outcome, String chance, String opponent) {
    return 'Favorito $outcome: $chance contro $opponent';
  }

  @override
  String shareCardHeadlineSportsFav(String outcome, String chance) {
    return 'Favorito $outcome: $chance';
  }

  @override
  String shareCardHeadlineSportsToWin(String outcome, String chance) {
    return '$outcome: $chance di vittoria';
  }

  @override
  String shareCardHeadlineCryptoBinary(String chance) {
    return '$chance di probabilità che accada';
  }

  @override
  String shareCardHeadlineCryptoNamed(String chance, String outcome) {
    return '$chance di probabilità per $outcome';
  }

  @override
  String shareCardHeadlineEconomyBinary(String chance) {
    return '$chance di probabilità che succeda';
  }

  @override
  String shareCardHeadlineEconomyNamed(String chance, String outcome) {
    return '$chance di probabilità per $outcome';
  }

  @override
  String shareCardHeadlineSayYes(String chance) {
    return '$chance per il Sì';
  }

  @override
  String shareCardHeadlineSayNo(String chance) {
    return '$chance per il No';
  }

  @override
  String shareCardHeadlineFallback(String outcome, String chance) {
    return '$outcome: $chance di probabilità';
  }

  @override
  String claimCardFromFriendNamed(String name) {
    return '$name, un amico ti ha inviato';
  }

  @override
  String get claimCardFromFriend => 'Un amico ti ha inviato';

  @override
  String claimCardPickNamed(String name) {
    return '$name, un amico ti ha inviato una dritta';
  }

  @override
  String get claimCardPick => 'Un amico ti ha inviato una dritta';

  @override
  String get claimCardTapClaim => 'È tuo. Tocca Riscuoti.';

  @override
  String get bragWonCaps => 'L\'avevo detto';

  @override
  String bragWonFrom(String entry) {
    return 'Vinta da $entry';
  }

  @override
  String bragWonPaidPayout(String paid, String payout) {
    return 'Pagato $paid · Incassato $payout';
  }

  @override
  String get bragWonAction => 'Sfoggia questa vincita';

  @override
  String get bragEdgeWonReceipts => 'Risolto. Prove allegate.';

  @override
  String bragEdgeWonAgedWell(String entry) {
    return 'Ingresso a $entry. Invecchiata bene.';
  }

  @override
  String bragEdgeWonRight(String amount) {
    return '$amount per aver avuto ragione.';
  }

  @override
  String get challengeToggle => 'Lancia una sfida';

  @override
  String get challengeToggleSub => 'Sfidalo a prendere l’altra parte';

  @override
  String get challengeCaps => 'Ti sfido';

  @override
  String challengeCapsNamed(String name) {
    return '$name, ti sfido';
  }

  @override
  String get challengeCapsRecipient => 'Un amico ti sfida';

  @override
  String challengeCapsRecipientNamed(String name) {
    return '$name, un amico ti sfida';
  }

  @override
  String get challengeMySide => 'La mia parte';

  @override
  String get challengeFriendSide => 'Il tuo amico';

  @override
  String get challengeYourSide => 'La tua parte?';

  @override
  String challengeStake(String amount) {
    return '$amount per giocare, offro io';
  }

  @override
  String challengeEdgeWrong(String side) {
    return 'Sto con $side. Pensi che sbagli? Prendi l’altra parte.';
  }

  @override
  String challengeEdgeFight(String side) {
    return 'Dico $side. Hai il coraggio?';
  }

  @override
  String challengeEdgeProve(String side) {
    return '$side. Dimostrami che sbaglio.';
  }

  @override
  String challengeEdgeMove(String side) {
    return 'Ho scelto $side. Tocca a te.';
  }

  @override
  String get shareEdgeMoneyNoStrings => 'Senza vincoli. Ho controllato.';

  @override
  String get shareEdgeMoneyMakeItText => 'Soldi, ma come un messaggio.';

  @override
  String get shareEdgeMoneyLowBar => 'Più veloce di una banca. Facile.';

  @override
  String get shareEdgeMoneyNoForms => 'Niente moduli. Niente chiacchiere.';

  @override
  String get shareEdgeMoneyActNatural => 'Sorpresa. Fai finta di niente.';

  @override
  String get shareEdgeMoneyInAdvance => 'Prego, in anticipo.';

  @override
  String shareEdgeMoneyNoQuestions(String amount) {
    return '$amount, senza fare domande.';
  }

  @override
  String get shareEdgeMoneyNotALoan => 'Un regalo. Non un prestito. Credo.';

  @override
  String get shareEdgeMoneyAllAtOnce => 'Non spenderli tutti subito.';

  @override
  String get shareEdgeMoneyGetUsed => 'Non ci fare l\'abitudine.';

  @override
  String get shareEdgeMoneyLittleEgo => 'Con affetto. E un po\' di ego.';

  @override
  String get shareEdgeMoneyNoBank => 'Nessuna banca è stata consultata.';

  @override
  String get shareEdgeMoneyHandlePatience =>
      'Bitcoin. Maneggiare con pazienza.';

  @override
  String get shareEdgeMoneyStackResponsibly => 'Accumula con moderazione.';

  @override
  String get shareEdgeMoneyNoLecture => 'Bitcoin. Senza la predica.';

  @override
  String get shareEdgeMoneyTinySats => 'Pochi sats. Grande responsabilità.';

  @override
  String get shareEdgeMoneySameDollars => 'Dollari digitali. Stessi dollari.';

  @override
  String get shareEdgeMoneyNoEnvelope => 'Contanti, senza la busta.';

  @override
  String get shareEdgeMoneyNoExchange => 'Dollari. Niente cambio da aeroporto.';

  @override
  String get shareEdgePickScreenshot => 'La mia scelta. Fai uno screenshot.';

  @override
  String get shareEdgePickSaidFirst => 'Archiviato in: l\'ho detto prima io.';

  @override
  String shareEdgePickFinalAnswer(String side) {
    return '$side. Risposta definitiva.';
  }

  @override
  String get shareEdgePickStrongOpinion =>
      'Non un consiglio. Un\'opinione decisa.';

  @override
  String get shareEdgePickDidReading => 'Ho studiato. Più o meno.';

  @override
  String get shareEdgePickToldYouSo => 'Lo tengo per il «te l\'avevo detto».';

  @override
  String get shareEdgePickConviction => 'La convinzione mi dona.';

  @override
  String get shareEdgePickNotFree => 'Le opinioni sono gratis. Questa no.';

  @override
  String shareEdgePickAmountSays(String amount, String side) {
    return '$amount dicono $side.';
  }

  @override
  String get shareEdgePickLowDrama => 'Poco dramma. Tanta convinzione.';

  @override
  String get shareEdgePickInsufferable => 'Se ci prendo, sarò insopportabile.';

  @override
  String get shareEdgePickRevolutionary => 'Con il favorito. Rivoluzionario.';

  @override
  String shareEdgePickSmartCrowd(String chance) {
    return 'Il $chance è d\'accordo. Folla saggia.';
  }

  @override
  String get shareEdgePickSafePick => 'Scelta sicura. Sempre una scelta.';

  @override
  String get shareEdgePickWithOdds => 'Seguo il pronostico. Che audacia.';

  @override
  String get shareEdgePickOnPurpose => 'Sfavorito. Apposta.';

  @override
  String shareEdgePickOnlySee(String chance) {
    return 'Solo il $chance ci crede. Mi va bene.';
  }

  @override
  String get shareEdgePickLongShot => 'Tiro da lontano. Spiegazione corta.';

  @override
  String get shareEdgePickContrarian => 'Controcorrente, non confuso.';

  @override
  String get shareEdgeTopicDebates => 'I dibattiti sono rumore. I numeri no.';

  @override
  String get shareEdgeTopicCoach => 'Oggi sono tutti CT.';

  @override
  String get shareEdgeTopicVolatility => 'Volatilità inclusa. Nessun extra.';

  @override
  String get shareEdgeTopicMinutes => 'Leggi i verbali. Tutti.';

  @override
  String get shareEdgeMarketPickOrWatch =>
      'Scegli da che parte stare. O guarda.';

  @override
  String get shareEdgeMarketHasOdds => 'Opinioni gratis. Questa ha i numeri.';

  @override
  String get shareEdgeMarketUntilResolves =>
      'Tutti esperti, finché non si risolve.';

  @override
  String get shareEdgeMarketGroupChat => 'Gruppo, vi presento le probabilità.';

  @override
  String get shareEdgeMarketHotTakes => 'Opinioni forti? Numeri allegati.';

  @override
  String get shareEdgeMarketJustMarket => 'Non è un consiglio. È il mercato.';

  @override
  String get shareEdgeMarketOddsMove => 'I numeri cambiano. La domanda no.';

  @override
  String get shareEdgeMarketYourCall => 'Decidi tu. Senza pressione.';

  @override
  String get shareEdgeMarketDiscuss => 'Discutiamone. Con calma.';

  @override
  String get shareEdgeMarketWhereLand => 'E tu, da che parte stai?';

  @override
  String shareEdgeMarketSayDiscuss(String chance, String side) {
    return 'Il $chance dice $side. Discutiamone.';
  }

  @override
  String get shareEdgeMarketHarder => 'Sì o no. Non è così semplice.';

  @override
  String get shareEdgeMarketTwoAnswers => 'Una domanda. Due risposte.';

  @override
  String shareEdgeMarketNotGuarantee(String chance) {
    return 'Il $chance non è una garanzia.';
  }

  @override
  String get shareEdgeMarketFeelings => 'Domanda facile. Emozioni complicate.';

  @override
  String get shareEdgeMarketLikely => 'Probabile non vuol dire certo.';

  @override
  String shareEdgeMarketLeads(String leader) {
    return '$leader è avanti. Nulla è deciso.';
  }

  @override
  String shareEdgeMarketCoronation(String chance) {
    return 'Il $chance non è un\'incoronazione.';
  }

  @override
  String shareEdgeMarketHistoryWait(String leader) {
    return 'Grafico: $leader. Storia: aspetta.';
  }

  @override
  String get shareEdgeMarketAskTomorrow =>
      'Favorito oggi. Ne riparliamo domani.';

  @override
  String get shareEdgeMarketCrowdedField => 'Tanti candidati. Una risposta.';

  @override
  String shareEdgeMarketStayTuned(String leader, String chance) {
    return '$leader al $chance. Da seguire.';
  }

  @override
  String get shareEdgeMarketLeadingNotWinning =>
      'Essere in testa non è vincere.';

  @override
  String get shareEdgeMarketNotSureThing => 'Favorito, non vincitore sicuro.';

  @override
  String get shareEdgeMarketUpsets => 'Capitano le sorprese. E i favoriti.';

  @override
  String get shareEdgeMarketGameDecides => 'Decide la partita. Non i commenti.';

  @override
  String get shareEdgeMarketOddsDontPlay =>
      'Le probabilità non scendono in campo.';

  @override
  String get shareEdgeMarketScoreboard =>
      'Ora le chiacchiere. Poi il tabellone.';

  @override
  String challengeEdgeComeAtMe(String side) {
    return '$side. Fatti sotto.';
  }

  @override
  String challengeEdgeOnNotice(String side) {
    return 'Sto con $side. Sei avvisato.';
  }

  @override
  String challengeEdgeTalkCheap(String side) {
    return '$side. Parlare è facile. Scegli.';
  }

  @override
  String challengeEdgeScared(String side) {
    return '$side. Paura? Ti capisco.';
  }

  @override
  String challengeEdgeKnowBetter(String side) {
    return '$side. Se ne sai di più, dimmelo.';
  }

  @override
  String challengeEdgeTurnWrong(String side) {
    return 'Sto con $side. Tocca a te sbagliare.';
  }

  @override
  String challengeEdgeNotSorry(String side) {
    return '$side, e non mi scuso.';
  }

  @override
  String challengeEdgeAllYours(String side) {
    return 'Ho preso $side. L\'altra parte è tua.';
  }

  @override
  String challengeEdgeConvince(String side) {
    return '$side. Convincimi del contrario.';
  }

  @override
  String challengeEdgeSeeYou(String side) {
    return '$side. Ci vediamo alla risoluzione.';
  }

  @override
  String challengeEdgeReceipts(String side) {
    return 'Sto con $side. Porta le prove.';
  }

  @override
  String get shareEdgeStockJustChart => 'Non un consiglio. Solo un grafico.';

  @override
  String get shareEdgeStockFeelings => 'I grafici non hanno sentimenti.';

  @override
  String shareEdgeStockHeardOfIt(String name) {
    return '$name. Forse ne hai sentito parlare.';
  }

  @override
  String get shareEdgeStockActNormal => 'Giornata verde. Niente scene.';

  @override
  String shareEdgeStockJustChange(String change) {
    return 'Calma. È solo il $change.';
  }

  @override
  String get shareEdgeStockIKnew => 'Non dico che lo sapevo. Ma lo sapevo.';

  @override
  String get shareEdgeStockTomorrow => 'In rialzo oggi. Domani? Affari suoi.';

  @override
  String shareEdgeStockGreenLooks(String name) {
    return 'Il verde dona a $name.';
  }

  @override
  String get shareEdgeStockEgoSteady => 'Grafico su. Ego stabile.';

  @override
  String get shareEdgeStockDontClap => 'Non applaudire. Guarda e basta.';

  @override
  String get shareEdgeStockDoubleDigits => 'Doppia cifra. Concesso.';

  @override
  String shareEdgeStockCheckShorts(String change) {
    return '+$change. Un pensiero per gli short.';
  }

  @override
  String get shareEdgeStockCalmAsEver => 'Giornata rossa. Calmo come sempre.';

  @override
  String shareEdgeStockZoomOut(String change) {
    return 'Giù del $change. Allarga lo sguardo.';
  }

  @override
  String get shareEdgeStockPanicOptional =>
      'Si scende. Il panico è facoltativo.';

  @override
  String shareEdgeStockCharacterArc(String change) {
    return 'Giù del $change. Crescita personale.';
  }

  @override
  String get shareEdgeStockPlotTwist => 'Un calo, non un colpo di scena.';

  @override
  String get shareEdgeStockStillHere => 'Giù oggi. Ancora qui.';

  @override
  String get shareEdgeStockAsIntended => 'Volatilità: funziona come previsto.';

  @override
  String get shareEdgeStockBadDay => 'Ogni grafico ha la sua giornata no.';

  @override
  String shareEdgeStockDeepBreaths(String change) {
    return 'Giù del $change. Respiri profondi.';
  }

  @override
  String get shareEdgeStockRiveting => 'Non è successo niente. Avvincente.';

  @override
  String get shareEdgeStockBoringUnderrated =>
      'Giornata piatta. Noia sottovalutata.';

  @override
  String get shareEdgeStockSideways => 'Anche il laterale è una direzione.';

  @override
  String get shareEdgeStockSuspicious => 'Niente drammi oggi. Sospetto.';

  @override
  String get shareEdgeStockNap => 'Il grafico fa un pisolino.';

  @override
  String get shareEdgeStockPaintDry => 'Guardo l\'erba crescere. Da pro.';

  @override
  String get shareEdgeStockUnchanged => 'Invariato. Imperturbabile.';

  @override
  String get shareEdgeStockShortUnbothered => 'Short e sereno.';

  @override
  String get shareEdgeStockNotEverythingUp => 'Non tutto sale.';

  @override
  String get shareEdgeStockGravity => 'Anche la gravità è una strategia.';

  @override
  String get shareEdgeStockShortHype => 'Short sull\'hype. Con educazione.';

  @override
  String get shareEdgeStockShortContrarian =>
      'Controcorrente, grafico alla mano.';

  @override
  String get shareEdgeStockFlipSide => 'Qualcuno deve stare dall\'altra parte.';

  @override
  String shareEdgeStockAsPlanned(String change) {
    return 'Giù del $change. Come previsto.';
  }

  @override
  String get shareEdgeStockICanWait => 'Su oggi. Posso aspettare.';

  @override
  String get shareEdgeBragQuietlyGreen => 'In verde, senza fare rumore.';

  @override
  String get shareEdgeBragGreenSuits => 'Il verde mi dona.';

  @override
  String get shareEdgeBragCopyMe => 'Te lo spiegherei, ma mi copieresti.';

  @override
  String get shareEdgeBragHumbleWorking => 'Umile? Ci sto lavorando.';

  @override
  String get shareEdgeBragNotVibes => 'Risultati, non vibes.';

  @override
  String get shareEdgeBragMildlyPleased =>
      'Non sorpreso. Vagamente soddisfatto.';

  @override
  String get shareEdgeBragNotAPromise => 'Risultati passati. Non una promessa.';

  @override
  String get shareEdgeBragBeforeItChanges => 'Screenshot prima che cambi.';

  @override
  String get shareEdgeBragMainCharacter => 'Energia da protagonista.';

  @override
  String shareEdgeBragUnbearable(String amount) {
    return '$amount. Ora sarò insopportabile.';
  }

  @override
  String get shareEdgeBragBeingCalm => 'Questo sono io, calmo.';

  @override
  String get shareEdgeBragAllegedly => 'Numero grosso. Ego piccolo. Pare.';

  @override
  String get shareEdgeBragStillAWin => 'Vittoria piccola. Sempre vittoria.';

  @override
  String shareEdgeBragRome(String amount) {
    return '$amount. Chi va piano va lontano.';
  }

  @override
  String get shareEdgeBragModest => 'Modesto. Come me.';

  @override
  String get shareEdgeBragHumbled => 'Temporaneamente umile.';

  @override
  String get shareEdgeBragRedPhase => 'Il rosso è una fase.';

  @override
  String shareEdgeBragLessons(String amount) {
    return '$amount in meno. Lezioni incluse.';
  }

  @override
  String get shareEdgeBragNotOut => 'A terra, non KO.';

  @override
  String get shareEdgeBragGrowth => 'Pubblico le mie perdite. Crescita.';

  @override
  String get shareEdgeBragHumbleEra => 'Questa è la mia era dell\'umiltà.';

  @override
  String get shareEdgeBragOnTheChin => 'Incassato. Con eleganza.';

  @override
  String get shareEdgeBragNotMyBest => 'Non il mio meglio. Non l\'ultimo.';

  @override
  String get shareEdgeBragDignified => 'In rosso, ma con dignità.';

  @override
  String get shareEdgeBragTuition => 'Le perdite sono lezioni pagate.';

  @override
  String get shareEdgeBragNetCalm => 'Saldo zero. Calma totale.';

  @override
  String get shareEdgeBragBalanced => 'Piatto. Perfettamente bilanciato.';

  @override
  String get shareEdgeBragDidntPanic => 'Né vinto. Né perso. Né panico.';

  @override
  String get shareEdgeBragUndefeated => 'Il pareggio è imbattuto.';

  @override
  String get shareEdgeBragWithStyle => 'Laterale, con stile.';

  @override
  String get shareEdgeBragSharedAnyway =>
      'Niente da vedere. Condiviso comunque.';

  @override
  String get shareEdgeBragSteadyHands => 'Linea piatta. Mani ferme.';

  @override
  String get shareEdgeBragBlinked => 'Il mercato ha battuto ciglio. Io no.';

  @override
  String get shareEdgeBragEvenTemper => 'Stabile. Come il mio umore.';

  @override
  String get shareEdgeBragNoDrama => 'Zero drammi. Zero variazioni.';

  @override
  String get bragEdgeWonToldPolitely => 'Te l\'avevo detto. Con garbo.';

  @override
  String get bragEdgeWonNormal => 'Avevo ragione. Resto tranquillo.';

  @override
  String get bragEdgeWonMyFavour => 'Risolto a mio favore.';

  @override
  String get bragEdgeWonPaysSometimes => 'Avere ragione paga. A volte.';

  @override
  String get bragEdgeWonAgreed => 'Il mercato era d\'accordo. Alla fine.';

  @override
  String get bragEdgeWonMySide => 'La mia scelta ha retto.';

  @override
  String get bragEdgeWonThenPayout => 'Pazienza, poi pagamento.';

  @override
  String get bragEdgeWonNoNotes => 'Niente da aggiungere.';

  @override
  String get bragEdgeWonFutureSelf => 'Screenshot per il me del futuro.';

  @override
  String get bragEdgeWonEarlyThenRight => 'In anticipo, poi nel giusto.';

  @override
  String get bragEdgeWonCollecting => 'Incasso in silenzio.';

  @override
  String get bragEdgeWonNotSurprised => 'Farei il sorpreso. Non lo sono.';

  @override
  String get receiptEdgeSentNoHold => 'Inviato. Niente musichetta d\'attesa.';

  @override
  String get receiptEdgeSentBeforeBank => 'Fatto prima che aprisse la banca.';

  @override
  String get receiptEdgeSentDrama => 'Soldi spostati. Drammi no.';

  @override
  String get receiptEdgeSentBusinessDays => 'Secondi, non giorni lavorativi.';

  @override
  String get receiptEdgeSentThankLater => 'Inviato. Mi ringrazierai dopo.';

  @override
  String get receiptEdgeSentEfficient => 'Generoso ed efficiente.';

  @override
  String get receiptEdgeSentOneTap => 'Un tocco. Niente moduli.';

  @override
  String get receiptEdgeSentPaidUp => 'Saldato. Si va avanti.';

  @override
  String get receiptEdgeSentAdult => 'Sistemato. Da adulto.';

  @override
  String receiptEdgeSentGone(String amount) {
    return '$amount, partiti in pochi secondi.';
  }

  @override
  String get receiptEdgeSentSaga => 'Un bonifico, non una saga.';

  @override
  String get receiptEdgeReceivedCasual => 'Pagato. Faccio il vago.';

  @override
  String get receiptEdgeReceivedNoted => 'Ricevuto. Notato. Apprezzato.';

  @override
  String receiptEdgeReceivedRicher(String amount) {
    return '$amount in più. Imperturbabile.';
  }

  @override
  String get receiptEdgeReceivedThankYou => 'Arrivato prima del grazie.';

  @override
  String get receiptEdgeReceivedMoodUp => 'Soldi in entrata. Umore in salita.';

  @override
  String get receiptEdgeReceivedGrace => 'Ricevuto con grazia.';

  @override
  String get receiptEdgeReceivedAskTwice => 'Neanche chiesto due volte.';

  @override
  String get receiptEdgeReceivedUnscheduled =>
      'Giorno di paga, fuori programma.';

  @override
  String get receiptEdgeReceivedNoMiddle => 'Arrivato. Nessuna banca in mezzo.';

  @override
  String get receiptEdgeReceivedCompliments =>
      'Accetto complimenti e bonifici.';

  @override
  String get receiptEdgeIncomingAlmost => 'Quasi qui. Non fissare lo schermo.';

  @override
  String get receiptEdgeIncomingLoading => 'Caricamento. Stai calmo.';

  @override
  String get receiptEdgeIncomingRefreshing =>
      'In arrivo. Aggiornare non serve.';

  @override
  String get receiptEdgeIncomingNotChecking =>
      'È in arrivo. Non sto controllando.';

  @override
  String get receiptEdgeIncomingPending => 'In sospeso. Come le cose belle.';

  @override
  String get receiptEdgeIncomingPatienceMode =>
      'In entrata. Modalità pazienza attiva.';

  @override
  String get receiptEdgeIncomingSnacks => 'In viaggio. Snack non inclusi.';

  @override
  String get receiptEdgeIncomingMinute => 'Le cose belle richiedono tempo.';

  @override
  String get receiptEdgeIncomingMotion => 'Soldi in movimento.';

  @override
  String get receiptEdgeIncomingWatched => 'Tutto arriva a chi sa aspettare.';

  @override
  String get receiptEdgeMovedFurniture => 'Sposto un po\' i mobili.';

  @override
  String get receiptEdgeMovedDidntLose => 'Spostati. Non persi.';

  @override
  String get receiptEdgeMovedPockets => 'Tasca sinistra, tasca destra.';

  @override
  String get receiptEdgeMovedRelocated => 'Soldi, traslocati.';

  @override
  String get receiptEdgeMovedNewRoom => 'Stesso padrone. Stanza nuova.';

  @override
  String get receiptEdgeMovedHousekeeping => 'Pulizie di casa, ma per i soldi.';

  @override
  String get receiptEdgeMovedShuffle => 'Un rimpasto strategico.';

  @override
  String get receiptEdgeMovedGrownUp => 'Sposto soldi da persona adulta.';

  @override
  String get receiptEdgeMovedOrganised => 'Organizzato. Per ora.';

  @override
  String get receiptEdgeMovedTidying => 'Solo un po\' di ordine.';

  @override
  String get receiptEdgeMovedAllocating => 'Allocazione in corso. Con calma.';

  @override
  String get receiptEdgeBoughtOverthink => 'Non ci ho pensato troppo.';

  @override
  String get receiptEdgeBoughtPile => 'Aggiunto al mucchio.';

  @override
  String get receiptEdgeBoughtAccumulation => 'Accumulo silenzioso.';

  @override
  String get receiptEdgeBoughtToldNoOne =>
      'Non l\'ho detto a nessuno. Fino a ora.';

  @override
  String get receiptEdgeBoughtNotTiming => 'Compro, non indovino il momento.';

  @override
  String receiptEdgeBoughtConviction(String amount) {
    return '$amount di convinzione.';
  }

  @override
  String get receiptEdgeBoughtPatience => 'Uno: comprare. Due: pazienza.';

  @override
  String get receiptEdgeBoughtNoise => 'Compro. Ignoro il rumore.';

  @override
  String get receiptEdgeBoughtBackToDay => 'Comprato. Torno alla mia giornata.';

  @override
  String get receiptEdgeBoughtShoes => 'C\'è chi compra scarpe.';

  @override
  String get receiptEdgeSoldKeptCool => 'Venduto un po\'. Calma intatta.';

  @override
  String get receiptEdgeSoldNoRegrets => 'Convertito. Zero rimpianti. Per ora.';

  @override
  String get receiptEdgeSoldDidntCheck => 'Venduto. Non guardo più il prezzo.';

  @override
  String get receiptEdgeSoldLiquidity => 'Liquidità: acquisita.';

  @override
  String get receiptEdgeSoldLeftDrama => 'Presi i soldi. Lasciato il dramma.';

  @override
  String get receiptEdgeSoldSleeping => 'Venduto. Dormo benissimo.';

  @override
  String get receiptEdgeSoldCashPosition => 'Anche il cash è una posizione.';

  @override
  String get receiptEdgeSoldDeliberately => 'Passato al cash. Di proposito.';

  @override
  String get receiptEdgeSoldPressed => 'Tasto vendi: premuto. Con calma.';

  @override
  String get receiptEdgeSoldLittleCash => 'Un po\' di liquidità non guasta.';

  @override
  String get receiptEdgePredictedCommitted => 'Deciso. Più o meno.';

  @override
  String get receiptEdgePredictedHardPart => 'Il difficile è aspettare.';

  @override
  String get receiptEdgePredictedSkin => 'Un\'opinione, con i soldi dietro.';

  @override
  String get receiptEdgePredictedNails => 'Fatto. Unghie intatte.';

  @override
  String get receiptEdgePredictedTookSide => 'Scelta fatta. Calma mantenuta.';

  @override
  String get receiptEdgePredictedJustMySide =>
      'Non un consiglio. Solo la mia scelta.';

  @override
  String get receiptEdgePredictedResolution => 'Ci vediamo alla risoluzione.';

  @override
  String receiptEdgePredictedThatsThePost(String amount, String side) {
    return '$amount su $side. Fine del post.';
  }

  @override
  String get receiptEdgeUpInUpOut => 'Dentro. Su. Fuori.';

  @override
  String get receiptEdgeUpEgo => 'Profitto preso. Ego lasciato a casa.';

  @override
  String get receiptEdgeUpWhileGreen => 'Uscito finché era verde.';

  @override
  String get receiptEdgeUpWhenToLeave => 'Sapere quando uscire è un talento.';

  @override
  String receiptEdgeUpDoneHere(String amount) {
    return '$amount. Qui ho finito.';
  }

  @override
  String get receiptEdgeUpBooked => 'Incassato.';

  @override
  String get receiptEdgeUpNoEncore => 'Uscita in verde. Niente bis.';

  @override
  String get receiptEdgeUpGreed => 'L\'avidità non è una strategia.';

  @override
  String get receiptEdgeUpDiscipline => 'Uscito in attivo. Disciplina rara.';

  @override
  String get receiptEdgeUpWinIsWin => 'Una vittoria è una vittoria.';

  @override
  String get receiptEdgeDownDignity => 'Perdita tagliata. Dignità salva.';

  @override
  String get receiptEdgeDownExits => 'Anche uscire è un talento.';

  @override
  String get receiptEdgeDownQuick => 'Sbagliato, ma veloce a uscire.';

  @override
  String get receiptEdgeDownLessonKept => 'Uscito presto. Lezione imparata.';

  @override
  String get receiptEdgeDownStubborn => 'Meglio fuori che testardo.';

  @override
  String get receiptEdgeDownTookL => 'Perdita incassata. Ricevuta tenuta.';

  @override
  String get receiptEdgeDownNotMyDay => 'Chiuso. Non era la mia giornata.';

  @override
  String get receiptEdgeDownZeroTears => 'Uscita in rosso. Zero lacrime.';

  @override
  String get receiptEdgeDownHalfSkill => 'Ammetterlo è metà del talento.';

  @override
  String receiptEdgeDownTuition(String amount) {
    return '$amount. Lezione pagata.';
  }

  @override
  String get receiptEdgeFlatRoundTrip => 'Andata e ritorno. Niente souvenir.';

  @override
  String get receiptEdgeFlatWiser => 'Al punto di partenza. Più saggio.';

  @override
  String get receiptEdgeFlatZeroStress => 'Somma zero. Zero stress.';

  @override
  String get receiptEdgeFlatNoHarm => 'Nessun danno. Nessun fallo.';

  @override
  String get receiptEdgeFlatShrugged => 'Il mercato fa spallucce. Anch\'io.';

  @override
  String get receiptEdgeFlatStory => 'Risultato netto: un aneddoto.';

  @override
  String get receiptEdgeLostNextQuestion => 'Prossima domanda.';

  @override
  String get receiptEdgeLostRudely => 'Il mercato ha detto no. Bruscamente.';

  @override
  String get receiptEdgeLostHumour => 'Persa una. Umorismo intatto.';

  @override
  String get receiptEdgeLostCompany => 'Sbagliato, ma in buona compagnia.';

  @override
  String get receiptEdgeLostOnMe => 'Questa me la prendo io.';

  @override
  String get receiptEdgeLostConfidence =>
      'Wallet più leggero. Stessa sicurezza.';

  @override
  String get receiptEdgeLostWrongly => 'Previsto. Al contrario.';

  @override
  String get receiptEdgeLostGraceful => 'Perdere con classe è un flex.';

  @override
  String get receiptEdgeLostOddsWereOdds => 'Le probabilità erano quelle.';

  @override
  String get receiptEdgeLostAlreadyMoved => 'Si va avanti. Già fatto.';

  @override
  String get receiptEdgeLostUpLesson => 'Meno una previsione. Più una lezione.';

  @override
  String get receiptEdgePaidResolved => 'Risolto. Incassato.';

  @override
  String get receiptEdgePaidNormal => 'Pagamento arrivato. Resto calmo.';

  @override
  String receiptEdgePaidInFull(String amount) {
    return '$amount, pagati per intero.';
  }

  @override
  String get receiptEdgePaidCourtesy => 'Giorno di paga, grazie al mio fiuto.';

  @override
  String get receiptEdgeOpenedPulse => 'Posizione aperta. Battito normale.';

  @override
  String get receiptEdgeOpenedCalmly => 'Entrato con calma. Uscirò con calma.';

  @override
  String receiptEdgeOpenedInAt(String price) {
    return 'Ingresso a $price. Preso nota.';
  }

  @override
  String get receiptEdgeOpenedNotRefreshing =>
      'Dentro. Non aggiorno ogni minuto.';

  @override
  String get receiptEdgeOpenedSized => 'Convinzione, dosata con giudizio.';

  @override
  String get receiptEdgeOpenedJustMine =>
      'Non un consiglio. Solo il mio trade.';

  @override
  String get receiptEdgeOpenedUnderstanding => 'Io e il grafico ci capiamo.';

  @override
  String get receiptEdgeOpenedMyProblem => 'Il mio ingresso. Il mio problema.';

  @override
  String get receiptEdgeOpenedEither => 'Pronto per entrambe le direzioni.';

  @override
  String shareMessageChallengeNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, la mia scelta: $outcome su $title. Prendi l’altra parte o unisciti a me. $amount offro io: $url';
  }

  @override
  String shareMessageChallengeUnnamed(
      String outcome, String title, String amount, String url) {
    return 'La mia scelta: $outcome su $title. Prendi l’altra parte o unisciti a me. $amount offro io: $url';
  }

  @override
  String get claimChallengeOtherSide => 'Prendi l’altra parte';

  @override
  String get claimChallengeSameSide => 'Stessa parte del tuo amico';

  @override
  String claimChallengeFriendOn(String outcome) {
    return 'Il tuo amico sta con $outcome';
  }

  @override
  String get activityLatest => 'Recenti';

  @override
  String get activityEarlier => 'Precedenti';

  @override
  String polyRowLeads(String leader, String chance) {
    return '$leader in testa · $chance';
  }

  @override
  String get predictAboveTarget => 'sopra l\'obiettivo';

  @override
  String get predictBelowTarget => 'sotto l\'obiettivo';

  @override
  String get sendAPrediction => 'Invia una previsione';

  @override
  String get sendAnInvestment => 'Invia un investimento';

  @override
  String get sendAPredictionSub => 'Ricevono la previsione che scegli';

  @override
  String get sendAnInvestmentSub => 'Ricevono l\'investimento che scegli';

  @override
  String get sendPickOutcomeSub => 'Scegli l\'esito che ricevono';

  @override
  String get sendPickAmountSub => 'Quanto ricevono?';

  @override
  String get sendToAFriendLabel => 'A un amico';

  @override
  String get sendPickRowSub =>
      'O un investimento. Cerca un mercato, scegli il lato';

  @override
  String get chartSheetChartType => 'Tipo di grafico';

  @override
  String get chartGroupTrend => 'Trend';

  @override
  String get chartGroupMomentum => 'Momentum';

  @override
  String get chartGroupVolatility => 'Volatilità';

  @override
  String get chartGroupDisplay => 'Visualizzazione';

  @override
  String get chartLogScaleNote => 'Stessa variazione %, stessa altezza';

  @override
  String get chartYourTrades => 'Le tue operazioni';

  @override
  String get chartYourTradesNote => 'I tuoi acquisti e vendite qui';

  @override
  String get chartIndSmaNote => 'Trend di lungo, cambia lentamente';

  @override
  String get chartIndStNote => 'Uno stop mobile che si gira con il trend';

  @override
  String get chartIndSrsiNote =>
      'Oscillazioni rapide tra ipercomprato e ipervenduto';

  @override
  String get chartIndAtrNote => 'Quanto si muove di solito un periodo';

  @override
  String get chartIndIchimokuNote => 'Trend e livelli in una nuvola';

  @override
  String get chartIndPivotNote => 'I livelli di oggi, dal range di ieri';

  @override
  String get chartIndAdxNote => 'Quanto è forte il trend';

  @override
  String get chartIndObvNote => 'Se il volume sostiene il movimento';

  @override
  String get chartIndVp => 'Profilo volumi';

  @override
  String get chartIndVpNote => 'I prezzi con più scambi';

  @override
  String chartPriceLimit(String name) {
    return '$name disattivato: sul prezzo ne stanno quattro';
  }

  @override
  String chartIndSettingsTitle(String name) {
    return 'Impostazioni $name';
  }

  @override
  String get chartParamLength => 'Lunghezza';

  @override
  String get chartParamFast => 'Veloce';

  @override
  String get chartParamSlow => 'Lenta';

  @override
  String get chartParamSignal => 'Segnale';

  @override
  String get chartParamMultiplier => 'Moltiplicatore';

  @override
  String get chartParamRsiLength => 'Lunghezza RSI';

  @override
  String get chartParamStochLength => 'Lunghezza stocastico';

  @override
  String get chartParamSmoothK => 'Smussamento %K';

  @override
  String get chartParamSmoothD => 'Smussamento %D';

  @override
  String get chartParamRows => 'Righe';

  @override
  String get chartParamSmoothing => 'Smussamento';

  @override
  String get chartParamConversion => 'Linea di conversione';

  @override
  String get chartParamBase => 'Linea base';

  @override
  String get chartParamSpanB => 'Span B';

  @override
  String get chartParamDisplacement => 'Spostamento';

  @override
  String get polyPeriodMatch => 'Incontro';

  @override
  String get polyPeriodFullGame => 'Intero incontro';

  @override
  String polyPeriodGame(int number) {
    return 'Partita $number';
  }

  @override
  String polyPeriodMap(int number) {
    return 'Mappa $number';
  }

  @override
  String polyPeriodSet(int number) {
    return 'Set $number';
  }

  @override
  String get polyPeriodFirstHalf => '1° tempo';

  @override
  String get polyPeriodSecondHalf => '2° tempo';

  @override
  String polyPeriodQuarter(int number) {
    return 'Q$number';
  }

  @override
  String polyPeriodPeriod(int number) {
    return 'Periodo $number';
  }

  @override
  String get polyPeriodFirstFive => 'Primi 5 inning';

  @override
  String get polyPeriodFirstInning => '1° inning';

  @override
  String get polyLineSetHandicap => 'Handicap set';

  @override
  String get polyLineTotalGames => 'Totale game';

  @override
  String get polyLineTotalSets => 'Totale set';

  @override
  String get polyLineTotalKills => 'Totale uccisioni';

  @override
  String get polyLineTotalRounds => 'Totale round';

  @override
  String get polyLineDuration => 'Durata';

  @override
  String get polyLineTeamTotals => 'Totali squadra';

  @override
  String get polyLinePlayers => 'Giocatori';

  @override
  String polyLinesNotTrading(int count) {
    return 'Non ancora scambiato · $count';
  }

  @override
  String polyLinesSettled(int count) {
    return 'Decisi · $count';
  }

  @override
  String get polySideOver => 'Over';

  @override
  String get polySideUnder => 'Under';

  @override
  String get sendPickCardSub => 'Scegli un mercato, il lato e l\'importo';

  @override
  String get sendPredictionCta => 'Invia previsione';

  @override
  String get sendInvestmentCta => 'Invia investimento';

  @override
  String get sendPickYourFriend => 'Il tuo amico';

  @override
  String sendPickGets(String who, String amount, String market, String side) {
    return '$who riceve $amount su $market — $side';
  }

  @override
  String sendPickSideAtChance(String side, String chance) {
    return '$side al $chance';
  }

  @override
  String get sendPickHowItWorks => 'Lo riscuote e lo piazza con un tocco';

  @override
  String get shareCardPredictionForYou => 'Una previsione per te';

  @override
  String shareCardPredictionForNamed(String name) {
    return '$name, una previsione per te';
  }

  @override
  String get slipShareEnterAmount => 'Inserisci un importo da inviare';

  @override
  String slipShareMinimum(String amount) {
    return 'Inserisci almeno $amount per inviare';
  }

  @override
  String slipShareYesOnly(String outcome) {
    return 'Si può inviare solo Sì su $outcome. Passa a Sì per inviarlo.';
  }

  @override
  String get sendPickMarketHow =>
      'Trova un mercato, scegli lato e importo, poi tocca Sal per inviarlo';

  @override
  String slipSendCta(String amount, String side) {
    return 'Invia $amount · $side';
  }

  @override
  String slipSendYesOnly(String outcome) {
    return 'Si può inviare solo Sì su $outcome';
  }

  @override
  String get sendPickChipFriend => 'Invio a un amico';

  @override
  String get sendPickSearchHint => 'Cerca previsioni e investimenti';

  @override
  String get sendPickSheetTitle => 'Scegli un regalo';

  @override
  String sendPickSheetTitleNamed(String name) {
    return 'Scegli un regalo per $name';
  }

  @override
  String sendPickChipForNamed(String name) {
    return 'Per $name';
  }

  @override
  String sendPickTradeSide(String side) {
    return 'Invia $side';
  }

  @override
  String get sendPickBarPickOutcome => 'Scegli un esito';

  @override
  String sendPickBarBuyingFor(String name) {
    return 'Lo compri per $name';
  }

  @override
  String get sendPickBarBuyingForFriend => 'Lo compri per un amico';

  @override
  String get inviteCardCaps => 'Sei invitato';

  @override
  String inviteCardDiscount(String discount) {
    return '$discount di sconto';
  }

  @override
  String get inviteCardFees => 'sulle commissioni Kute';

  @override
  String get inviteCardJoin => 'Unisciti a me su Kute';

  @override
  String get inviteCardUseCode => 'Usa il mio codice quando ti iscrivi';

  @override
  String get shareEdgeInviteWelcome => 'Ti ho portato qui. Prego.';

  @override
  String get shareEdgeInviteGroupChat =>
      'La tua chat di gruppo ne aveva bisogno.';

  @override
  String get shareEdgeInviteSurprised =>
      'Sei stato segnalato. Fai finta di stupirti.';

  @override
  String get shareEdgeInviteTwice => 'Non farmelo chiedere due volte.';

  @override
  String get shareEdgeInviteChainLetter =>
      'Non è una catena. È un po\' meglio.';

  @override
  String get shareEdgeInviteCut =>
      'Io prendo una quota. Tu uno sconto. Stiamo tutti bene.';

  @override
  String get shareEdgeInviteFees =>
      'Commissioni più basse. Stesso numero di opinioni.';

  @override
  String get shareEdgeInviteDog =>
      'Lo sconto è vero. Il cane resta impassibile.';

  @override
  String get balanceGoalShareMyLevel => 'Condividi il mio livello';

  @override
  String get goalCardCaps => 'Il mio livello';

  @override
  String get shareEdgeGoalNotFlex => 'Non è per vantarmi. È solo un livello.';

  @override
  String get shareEdgeGoalUnimpressed =>
      'Sal ha controllato. Ancora non è colpito.';

  @override
  String get shareEdgeGoalNoRush => 'Un livello alla volta. Nessuna fretta.';

  @override
  String get shareEdgeGoalNobodyAsked =>
      'Nessuno l\'ha chiesto. Condivido lo stesso.';

  @override
  String get shareEdgeGoalSaysNothing =>
      'Sal dice che non è niente. Lo dice spesso.';

  @override
  String get shareEdgeGoalOnPurpose => 'Salita lenta. Di proposito.';

  @override
  String get shareEdgeGoalNoTrophy =>
      'Niente trofeo. Solo un cane e un livello.';

  @override
  String get shareEdgeGoalYourTurn => 'Tocca a te. Sal aspetta.';

  @override
  String get receiveArrivesAsBitcoin => 'Arriva come bitcoin';

  @override
  String get sendEmailNoLightning => 'Email, nessun indirizzo Lightning';

  @override
  String get barNeedLightningAddress => 'Nessun indirizzo Lightning';

  @override
  String get orderNoticePlacingPrediction => 'Invio della tua previsione';

  @override
  String get orderNoticePlacingOrder => 'Invio del tuo ordine';

  @override
  String get orderNoticeWaitingMoney => 'In attesa che arrivino i tuoi soldi';

  @override
  String get orderNoticeConverting => 'Conversione dei tuoi dollari';

  @override
  String get orderNoticeSettingUp => 'Configurazione del tuo account';

  @override
  String get orderNoticeSending => 'Invio dell\'ordine alla piattaforma';

  @override
  String get orderNoticeConfirming => 'Conferma con la piattaforma';

  @override
  String get orderNoticePredictionPlaced => 'Previsione inviata';

  @override
  String get orderNoticeOrderPlaced => 'Ordine inviato';

  @override
  String get orderNoticePredictionNotPlaced => 'Previsione non inviata';

  @override
  String get orderNoticeOrderNotPlaced => 'Ordine non inviato';

  @override
  String get orderNoticeNotConfirmed => 'Non ancora confermato';

  @override
  String get orderNoticeOpenToSee => 'Apri Kute per vedere cosa è successo.';

  @override
  String get orderNoticeProgressChannel => 'Ordini in corso';

  @override
  String get orderNoticeProgressChannelDescription =>
      'L\'avanzamento di una previsione o di un ordine mentre Kute è in background.';

  @override
  String get orderNoticeResultChannel => 'Risultati degli ordini';

  @override
  String get orderNoticeResultChannelDescription =>
      'Se una previsione o un ordine inviato mentre Kute era in background è andato a buon fine.';

  @override
  String get predictionsInstant => 'Istantanee';

  @override
  String get categoryInstantLengths => '5 min · 15 min · 1 ora · 4 ore';

  @override
  String get categoryFiveMinuteMarkets => 'Mercati a 5 minuti';

  @override
  String predictRoundNow(String time) {
    return 'Ora · $time';
  }

  @override
  String get predictRoundNoPricesYet => 'Ancora senza prezzi';

  @override
  String predictQuickWin(String amount, String payout) {
    return '$amount · vinci $payout';
  }

  @override
  String predictUpOrDownLength(String asset, String length) {
    return '$asset Sale o Scende · $length';
  }

  @override
  String get standingPlacingPrediction => 'Stiamo piazzando la tua previsione';

  @override
  String get standingPlacingOrder => 'Stiamo piazzando il tuo ordine';

  @override
  String get standingPlacingInvestment =>
      'Stiamo piazzando il tuo investimento';

  @override
  String get standingPredictionPlaced => 'Previsione piazzata';

  @override
  String get standingOrderPlaced => 'Ordine piazzato';

  @override
  String get standingPredictionFailed =>
      'La tua previsione non è stata piazzata. I soldi sono in Previsioni, disponibili.';

  @override
  String get standingOrderFailed =>
      'Il tuo ordine non è stato piazzato. I soldi sono in Investimenti, disponibili.';

  @override
  String get standingPredictionCancelled =>
      'Annullato. I soldi restano in Previsioni, disponibili.';

  @override
  String get standingOrderCancelled =>
      'Annullato. I soldi restano in Investimenti, disponibili.';

  @override
  String standingPriceMoved(String price) {
    return 'Il prezzo è passato a $price. Tocca per piazzare al nuovo prezzo.';
  }

  @override
  String get standingStagePlacing => 'Piazzamento';

  @override
  String get standingStageApproval => 'Serve la tua approvazione';

  @override
  String get activityDollarsYield => 'Rendimento dei Dollari';

  @override
  String chartHintPointOf(int current, int total) {
    return 'Punto $current di $total: tocca il grafico.';
  }

  @override
  String get chartHintFinishShape =>
      'Tocca di nuovo l\'ultimo punto per finire.';

  @override
  String get chartToolGroupChannels => 'Canali';

  @override
  String get chartToolGroupFibonacci => 'Fibonacci';

  @override
  String get chartToolGroupPositionsMeasure => 'Posizioni e misura';

  @override
  String chartToolGroupShowAll(String group) {
    return 'Tutti gli strumenti: $group';
  }

  @override
  String get chartLineWidth => 'Spessore linea';

  @override
  String get chartFillOpacity => 'Riempimento';

  @override
  String get chartDrawingLabels => 'Etichette';

  @override
  String get chartTextSize => 'Dimensione testo';

  @override
  String get chartFibLevels => 'Livelli';

  @override
  String chartPositionTarget(String price, String change) {
    return 'Obiettivo $price  $change';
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
      other: '$count candele',
      one: '1 candela',
    );
    return '$_temp0 · $duration';
  }

  @override
  String get hlAdvTpNotPlaced => 'Il take-profit non è stato piazzato.';

  @override
  String get hlAdvSlNotPlaced => 'Lo stop-loss non è stato piazzato.';

  @override
  String get hlAdvTpSlNotPlaced =>
      'Take-profit e stop-loss non sono stati piazzati.';

  @override
  String hlAdvScaleLegsPlaced(int placed, int total) {
    return 'Sono stati piazzati solo $placed ordini su $total.';
  }

  @override
  String get hlAdvPartlyFilled => 'Ordine eseguito in parte';

  @override
  String get hlAdvStillOpen => 'Ancora aperto';

  @override
  String get hlAdvRestStillOpen => 'Il resto dell\'ordine è ancora aperto.';

  @override
  String hlAdvTwapMinimum(String amount) {
    return 'Un ordine TWAP richiede almeno $amount.';
  }

  @override
  String hlAdvTwapRunning(int minutes) {
    return 'Il tuo ordine TWAP è attivo per $minutes min.';
  }

  @override
  String hlAdvScaleCountRange(int min, int max) {
    return 'Lo scaglionato accetta da $min a $max ordini.';
  }

  @override
  String get hlAdvScaleSamePrice =>
      'Il prezzo iniziale e quello finale devono essere diversi.';

  @override
  String get hlAdvScaleBelowPrice =>
      'Entrambi i prezzi devono essere sotto il prezzo attuale.';

  @override
  String get hlAdvScaleAbovePrice =>
      'Entrambi i prezzi devono essere sopra il prezzo attuale.';

  @override
  String get hlAdvSlPastLiquidation =>
      'Questo stop-loss è oltre il prezzo di liquidazione stimato, quindi la posizione potrebbe essere liquidata prima.';

  @override
  String get hlAdvTrailingNotApproved =>
      'L\'ordine è stato eseguito, ma il trailing stop non è stato piazzato perché non è stato approvato.';

  @override
  String get getAppBannerTitle => 'Scarica l\'app Kute';

  @override
  String get getAppBannerSubtitle => 'Disponibile per iPhone e Android';

  @override
  String get chartPriceScale => 'Scala dei prezzi';

  @override
  String get shareOpenInBrowserSafari =>
      'Questa pagina è aperta dentro un\'altra app. Per Face ID e per conservare il tuo wallet, aprila in Safari.';

  @override
  String get shareOpenInBrowserChrome =>
      'Questa pagina è aperta dentro un\'altra app. Per usare una passkey e conservare il tuo wallet, aprila in Chrome.';

  @override
  String get shareOpenInAppBody => 'Hai l\'app Kute? Aprilo lì.';

  @override
  String get shareOpenInApp => 'Apri nell\'app';

  @override
  String get hlLeftLedgerStopsOpen =>
      'Chiudere con un Ledger non annulla gli ordini stop e take profit della posizione: ogni annullamento richiede il tuo Ledger. Annullali in Ordini, così non chiuderanno una nuova posizione.';

  @override
  String get maxChoiceDollars => 'Dollari';

  @override
  String get maxChoiceWallet => 'Dollari e Bitcoin';

  @override
  String get maxChoiceWalletNote =>
      'I tuoi Bitcoin vengono cambiati in dollari per questo ordine.';

  @override
  String get passkeyFoundTitleOne => 'Abbiamo trovato il tuo wallet';

  @override
  String get passkeyFoundTitleMany => 'Abbiamo trovato i tuoi wallet';

  @override
  String passkeyFoundBodyOne(String method) {
    return 'È salvato con $method. Ripristinalo o crea un nuovo wallet.';
  }

  @override
  String passkeyFoundBodyMany(String method) {
    return 'Sono salvati con $method. Ripristinane uno o crea un nuovo wallet.';
  }

  @override
  String get passkeyFoundRestore => 'Ripristina';

  @override
  String get passkeyFoundCreateNew => 'Crea un nuovo wallet';

  @override
  String get passkeyFoundFindOlder => 'Cerca wallet meno recenti';

  @override
  String get passkeyFoundFindNewer => 'Cerca wallet più recenti';

  @override
  String get passkeyReadyTitle => 'Crea il tuo wallet';

  @override
  String passkeyReadyBody(String method) {
    return '$method è pronto. Vuoi creare il tuo wallet con questo?';
  }

  @override
  String get orderWaiting => 'In attesa';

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
    return 'Compra $outcome · a $price o meno';
  }

  @override
  String waitingPolySellLine(String outcome, String price) {
    return 'Vendi $outcome · a $price o più';
  }

  @override
  String waitingNowFillsAt(String now, String price) {
    return 'Ora $now · eseguito a $price';
  }

  @override
  String waitingFillsAt(String price) {
    return 'Eseguito a $price';
  }

  @override
  String waitingBuyAt(String price) {
    return 'compra a $price';
  }

  @override
  String waitingSellAt(String price) {
    return 'vendi a $price';
  }

  @override
  String waitingNowAbove(String now, String percent) {
    return 'Ora $now · $percent sopra il tuo prezzo';
  }

  @override
  String waitingNowBelow(String now, String percent) {
    return 'Ora $now · $percent sotto il tuo prezzo';
  }

  @override
  String waitingNowAtPrice(String now) {
    return 'Ora $now · al tuo prezzo';
  }

  @override
  String waitingTwapElapsed(String percent) {
    return '$percent% trascorso';
  }

  @override
  String get orderScreenYourPrice => 'Il tuo prezzo';

  @override
  String get orderScreenNow => 'Ora';

  @override
  String orderScreenAbove(String percent) {
    return '$percent sopra';
  }

  @override
  String orderScreenBelow(String percent) {
    return '$percent sotto';
  }

  @override
  String get orderScreenFilledSoFar => 'Eseguito finora';

  @override
  String get orderScreenChangePrice => 'Cambia prezzo';

  @override
  String get orderScreenChangePriceSub =>
      'Trascina la linea del tuo prezzo sul grafico';

  @override
  String get orderScreenCancel => 'Annulla ordine';

  @override
  String get orderScreenEnded => 'Non più in attesa';

  @override
  String get webMovedTitle => 'Kute Money si è spostato';

  @override
  String webMovedBodyPasskey(String address, String method) {
    return 'Kute Money ora è su $address. Accedi lì con $method.';
  }

  @override
  String webMovedBodyPhrase(String address) {
    return 'Kute Money ora è su $address. Scrivi le tue 12 parole, poi accedi lì con quelle.';
  }

  @override
  String webMovedOpen(String address) {
    return 'Apri $address';
  }

  @override
  String get passkeyChoiceFooterWeb =>
      'Il tuo accesso viene salvato come passkey dal browser o dal gestore di password. Conserva quella passkey e potrai sempre rientrare.';

  @override
  String get restoreUsePasskeyWeb => 'Usa la tua passkey';

  @override
  String get restorePasskeyFailedWeb =>
      'Kute non è riuscita a ripristinare questo wallet con la tua passkey. Riprova.';
}
