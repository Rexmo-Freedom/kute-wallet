// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class AppLocalizationsRo extends AppLocalizations {
  AppLocalizationsRo([String locale = 'ro']) : super(locale);

  @override
  String slipFundingInInvestingNormalTicket(String amount) {
    return 'Cei $amount ai tăi sunt în Investiții. Formularul a revenit la un ordin obișnuit de 1x.';
  }

  @override
  String slipFundingInDollarsNormalTicket(String amount) {
    return 'Cei $amount ai tăi sunt în Dolari. Formularul a revenit la un ordin obișnuit de 1x.';
  }

  @override
  String get slipAdvancedOrderOnItsWay =>
      'Ordinul tău din Avansat este încă pe drum. Poți plasa unul nou după ce se termină.';

  @override
  String get hlNoOrderMoneyInInvesting =>
      'Niciun ordin nu a fost plasat. Banii sunt în soldul tău de investiții.';

  @override
  String get hlExpoMoveNotReduceOnly =>
      'Acest ordin nu este doar pentru reducere, așa că nu poate fi mutat cât timp poziția ta de aici folosește levier sau un sold comun. Anulează-l și plasează un ordin doar pentru reducere.';

  @override
  String get slipLiqDependsOnShared =>
      'Depinde de celelalte poziții care împart acest sold';

  @override
  String get slipLiqNoteTiers =>
      'Pozițiile mari sunt lichidate mai devreme (treptele de marjă ale platformei).';

  @override
  String get hlExpoReductionNoBracket =>
      'Un ordin care reduce această poziție pleacă doar pentru reducere, așa că nu poate avea take profit sau stop loss. Elimină-le ca să-l plasezi.';

  @override
  String get hlLeverageNotAvailable => 'Levierul nu este disponibil acum.';

  @override
  String get hlExpoAboveOffer =>
      'Această poziție folosește un levier mai mare decât cel oferit aici, așa că o poți doar reduce sau închide.';

  @override
  String get hlExpoCloseFirst =>
      'Această poziție folosește levier sau un sold comun. Închide-o înainte de a deschide partea opusă.';

  @override
  String get hlLeverageSettingGone =>
      'Poziția sau ordinele pentru care a fost calculat acest ordin nu mai există. Verifică din nou ordinul.';

  @override
  String hlSimpleTicketPosition(String setting) {
    return 'Poziția ta pe această piață folosește $setting. O poți mări din Avansat.';
  }

  @override
  String hlSimpleTicketOrders(String setting) {
    return 'Ordinele tale deschise pe această piață folosesc $setting. Ordinele noi aici se plasează din Avansat.';
  }

  @override
  String get slipLiqNotEstimated => 'Neestimat';

  @override
  String get hlExpoCrossPosition =>
      'Această poziție folosește un sold comun, așa că aici o poți doar reduce sau închide.';

  @override
  String hlLeverageAboveMarketMax(int max) {
    return 'Această piață permite un levier de până la $max×.';
  }

  @override
  String get hlCrossMarginUnavailable =>
      'Soldul comun nu este disponibil pentru acest ordin.';

  @override
  String hlLeverageSetByPosition(String setting) {
    return 'Poziția ta pe această piață folosește $setting. Un ordin aici trebuie să folosească același lucru.';
  }

  @override
  String hlLeverageSetByOrders(String setting) {
    return 'Ordinele tale deschise pe această piață folosesc $setting. Un ordin aici trebuie să folosească același lucru.';
  }

  @override
  String get hlLeverageSettingUnreadable =>
      'Nu am putut verifica levierul acestei piețe. Încearcă din nou peste câteva momente.';

  @override
  String get hlLeverageSettingChecking => 'Se verifică levierul acestei piețe.';

  @override
  String hlLeverageLossLine(String leverage, String pct) {
    return 'La $leverage×, o mișcare de aproximativ $pct% împotriva ta pierde toată suma.';
  }

  @override
  String get hlLeverageSharedLine =>
      'Cu un sold comun, o pierdere pe această poziție poate lua și restul banilor tăi din Investiții, nu doar această sumă.';

  @override
  String get hlLeverageLockedPosition =>
      'Stabilit de poziția ta deschisă pe această piață.';

  @override
  String get hlLeverageLockedOrders =>
      'Stabilit de ordinele tale deschise pe această piață.';

  @override
  String get hlExpoLeveragedPosition =>
      'Această poziție folosește efect de levier, așa că aici o poți doar reduce sau închide.';

  @override
  String get webBiometricOfferBody =>
      'Data viitoare, deschide Kute fără să tastezi codul PIN. Codul PIN funcționează în continuare.';

  @override
  String get webBiometricOfferFailed =>
      'Nu s-a putut activa în acest browser. Codul PIN deschide în continuare Kute.';

  @override
  String webBiometricOfferWalletTitle(String method) {
    return 'Deschide Kute cu $method';
  }

  @override
  String webBiometricOfferWalletBody(String method) {
    return 'Folosește același $method ca pentru portofel în locul codului PIN. Nu se creează nicio cheie de acces nouă.';
  }

  @override
  String get webBiometricBrowserPasskeyTitle =>
      'Salvezi o cheie de acces pentru acest browser?';

  @override
  String get webBiometricBrowserPasskeyBody =>
      'Dacă activezi, în managerul de parole se salvează o cheie de acces pentru acest browser. Deschide Kute doar aici, iar codul PIN funcționează în continuare.';

  @override
  String get hlExpoNothingToReduce =>
      'Aici nu există nicio poziție pe care acest ordin să o poată reduce.';

  @override
  String get hlRejectNoAccount =>
      'Încă nu există bani pentru tranzacționare. Adaugă bani înainte de a plasa acest ordin.';

  @override
  String get hlExpoPositionUnknown =>
      'Nu am putut verifica poziția ta pe această piață. Încearcă din nou peste câteva momente.';

  @override
  String get hlProtectStopBelowPrice =>
      'Setați stop loss-ul sub prețul actual, altfel închide poziția imediat.';

  @override
  String get hlProtectStopAbovePrice =>
      'Setați stop loss-ul peste prețul actual, altfel închide poziția imediat.';

  @override
  String get hlProtectTakeAbovePrice =>
      'Setați take profit-ul peste prețul actual, altfel închide poziția imediat.';

  @override
  String get hlProtectTakeBelowPrice =>
      'Setați take profit-ul sub prețul actual, altfel închide poziția imediat.';

  @override
  String get hlProtectLimitAtOrBelowTrigger =>
      'Setați prețul limită egal cu prețul de declanșare sau sub el.';

  @override
  String get hlProtectLimitAtOrAboveTrigger =>
      'Setați prețul limită egal cu prețul de declanșare sau peste el.';

  @override
  String get hlProtectStopPastLiquidation =>
      'Acest stop este dincolo de prețul de lichidare: poziția ar fi lichidată înainte să se declanșeze.';

  @override
  String get hlProtectLimitFillsNow =>
      'Acest preț este dincolo de prețul pieței: se execută acum, cu comisionul taker mai mare.';

  @override
  String hlProtectCloseCancelsOrders(int count) {
    return 'Închiderea completă anulează și ordinele stop și take profit ($count).';
  }

  @override
  String get hlProtectOrdersCancelledRow => 'Ordine de protecție anulate';

  @override
  String get hlProtectOrdersNotCancelledRow =>
      'Ordine de protecție încă deschise';

  @override
  String get hlProtectCancelAfterCloseFailed =>
      'Ordinele stop și take profit nu au putut fi anulate. Anulați-le în Ordine ca să nu închidă o poziție nouă.';

  @override
  String get hlProtectReplaceCancelFailed =>
      'Noul stop loss este plasat, dar cel vechi nu a putut fi anulat. Anulați-l în Ordine.';

  @override
  String hlProtectExistingStop(String price) {
    return 'Această poziție are deja un stop loss la $price. La înlocuire, cel vechi se anulează doar după ce noul e plasat.';
  }

  @override
  String hlProtectExistingStops(int count) {
    return 'Această poziție are deja stop loss-uri: $count. La înlocuire, cele vechi se anulează doar după ce noul e plasat.';
  }

  @override
  String get hlProtectReplaceStop => 'Înlocuiește';

  @override
  String get hlProtectAddStop => 'Adaugă încă unul';

  @override
  String get hlProtectCancelAllTitle => 'Anulați toate ordinele?';

  @override
  String hlProtectCancelAllCount(int count) {
    return 'Astfel anulați toate ordinele deschise ($count).';
  }

  @override
  String hlProtectCancelAllWithStops(int count, int stops) {
    return 'Astfel anulați toate ordinele deschise ($count), inclusiv $stops care protejează o poziție.';
  }

  @override
  String get hlProtectCancelAllPredictionsToo =>
      'Ordinele dvs. din Predictions sunt anulate și ele.';

  @override
  String hlProtectSizeLeft(String left, String total) {
    return 'Rămas $left din $total';
  }

  @override
  String hlProtectPercentFilled(String percent) {
    return 'Executat $percent%';
  }

  @override
  String get hlProtectTrailPending =>
      'Ultimul dvs. trailing stop pe această piață nu este încă confirmat. Verificați ordinele deschise. Nu a fost trimis un al doilea ordin.';

  @override
  String hlProtectStopAt(String price) {
    return 'Stop la $price';
  }

  @override
  String get hlProtectCancelOrderTitle => 'Anulați acest ordin?';

  @override
  String get totalBalance => 'Sold total';

  @override
  String get or => 'sau';

  @override
  String get recoverAccount => 'Recuperează contul';

  @override
  String get recoverPickWalletOne => 'Restaurezi acest portofel?';

  @override
  String get recoverPickWalletMany => 'Alege un portofel de restaurat';

  @override
  String get setPin => 'Setează PIN';

  @override
  String get unlock => 'Deblochează';

  @override
  String get exchange => 'Schimb';

  @override
  String get pay => 'Plătește';

  @override
  String get home => 'Acasă';

  @override
  String get analytics => 'Analiză';

  @override
  String get currency => 'Monedă';

  @override
  String get language => 'Limbă';

  @override
  String get bitcoinUnit => 'Unitate Bitcoin';

  @override
  String get deleteWallet => 'Șterge portofelul';

  @override
  String get receiving => 'Primire';

  @override
  String get sending => 'Trimitere';

  @override
  String get portuguese => 'Portugheză';

  @override
  String get english => 'Engleză';

  @override
  String get assets => 'Active';

  @override
  String get comingSoon => 'În curând';

  @override
  String get swap => 'Schimbă';

  @override
  String get receive => 'Primește';

  @override
  String get fastest => 'Cel mai rapid';

  @override
  String get paste => 'Lipește';

  @override
  String get flash => 'Bliț';

  @override
  String get sent => 'Trimis';

  @override
  String get received => 'Primit';

  @override
  String get fee => 'Comision';

  @override
  String get allTransactions => 'Toate tranzacțiile';

  @override
  String get confirm => 'Confirmă';

  @override
  String get cancel => 'Anulează';

  @override
  String get yes => 'Da';

  @override
  String get outgoing => 'Ieșiri';

  @override
  String get incoming => 'Intrări';

  @override
  String get multiple => 'Multiple';

  @override
  String get amount => 'Sumă';

  @override
  String get type => 'Tip';

  @override
  String get invoice => 'Factură';

  @override
  String get pleaseAuthenticateToOpenTheApp =>
      'Autentifică-te pentru a deschide aplicația';

  @override
  String get invalidAddress => 'Adresă invalidă';

  @override
  String get transactionSent => 'Tranzacție trimisă';

  @override
  String get transactionReceived => 'Tranzacție primită';

  @override
  String get unconfirmed => 'Neconfirmată';

  @override
  String get confirmed => 'Confirmată';

  @override
  String get unknown => 'Necunoscut';

  @override
  String get burn => 'Ardere';

  @override
  String get settings => 'Setări';

  @override
  String get swaps => 'Schimburi';

  @override
  String get orderId => 'ID comandă';

  @override
  String get receivedAt => 'Primit la';

  @override
  String get sendTransaction => 'Trimite tranzacția';

  @override
  String get status => 'Stare';

  @override
  String get confirmations => 'Confirmări';

  @override
  String get needed => 'Necesare';

  @override
  String get processing => 'Se procesează';

  @override
  String get done => 'Gata';

  @override
  String get error => 'Eroare';

  @override
  String get details => 'Detalii';

  @override
  String get days => 'Zile';

  @override
  String get weeks => 'Săptămâni';

  @override
  String get amountIsTooSmall => 'Suma este prea mică';

  @override
  String get deleted => 'Șters';

  @override
  String get delete => 'Șterge';

  @override
  String get claimed => 'Revendicat';

  @override
  String get claim => 'Revendică';

  @override
  String get currentBalance => 'Sold curent';

  @override
  String get addressCopiedToClipboard => 'Adresă copiată în clipboard';

  @override
  String get refund => 'Rambursare';

  @override
  String get custom => 'Personalizat';

  @override
  String get spending => 'Cheltuieli';

  @override
  String get income => 'Venituri';

  @override
  String get words => 'cuvinte';

  @override
  String get word => 'Cuvânt';

  @override
  String get backupWallet => 'Backup portofel';

  @override
  String get verify => 'Verifică';

  @override
  String get incorrectSelectionsPleaseTryAgain =>
      'Selecții incorecte. Încearcă din nou.';

  @override
  String get balance => 'Sold';

  @override
  String get today => ' azi';

  @override
  String get skip => 'Omite';

  @override
  String get send => 'Trimite';

  @override
  String get change => 'rest';

  @override
  String get services => 'Servicii';

  @override
  String get wallets => 'Portofele';

  @override
  String get security => 'Securitate';

  @override
  String get logout => 'Deconectare';

  @override
  String get networkFee => 'Comision de rețea';

  @override
  String get failed => 'Eșuat';

  @override
  String get retry => 'Reîncearcă';

  @override
  String get createWallet => 'Creează portofel';

  @override
  String get dashboards => 'Panouri';

  @override
  String get charts => 'Grafice';

  @override
  String get history => 'istoric';

  @override
  String get transactionDetails => 'Detalii tranzacție';

  @override
  String get date => 'Data';

  @override
  String get pending => 'În așteptare';

  @override
  String get origin => 'Origine';

  @override
  String get name => 'Nume';

  @override
  String get completed => 'Finalizat';

  @override
  String get instant => 'Instant';

  @override
  String get openSupportChat => 'Deschide chatul de suport';

  @override
  String get paymentId => 'ID plată';

  @override
  String get welcome => 'Bun venit,';

  @override
  String get dailyLimit => 'Limită zilnică';

  @override
  String get recover => 'Recuperează';

  @override
  String get affiliate => 'Afiliat';

  @override
  String get share => 'Distribuie';

  @override
  String get copy => 'Copiază';

  @override
  String get silver => 'Silver';

  @override
  String get gold => 'Gold';

  @override
  String get registered => 'Înregistrat:';

  @override
  String get submit => 'Trimite';

  @override
  String get affiliateCode => 'Cod de afiliat';

  @override
  String get close => 'Închide';

  @override
  String get insufficientFunds => 'Fonduri insuficiente';

  @override
  String get waiting => 'În așteptare';

  @override
  String get amounts => 'Sume';

  @override
  String get fees => 'Comisioane';

  @override
  String get awaitingPayment => 'Se așteaptă plata';

  @override
  String get about => 'Despre ';

  @override
  String get paymentReceived => 'Plată primită';

  @override
  String get totalFees => 'Comisioane totale';

  @override
  String get confirmPin => 'Confirmă PIN-ul';

  @override
  String get pinsDoNotMatch => 'PIN-urile nu coincid';

  @override
  String get attemptsRemaining => 'încercări rămase';

  @override
  String get support => 'Suport';

  @override
  String get price => 'Preț: ';

  @override
  String get register => 'Înregistrează-te';

  @override
  String get bitcoin => 'Bitcoin';

  @override
  String get username => 'Nume de utilizator';

  @override
  String get payments => 'plăți';

  @override
  String get migrate => 'Migrează';

  @override
  String get invalidInput => 'Date invalide';

  @override
  String get warning => 'Atenție';

  @override
  String get information => 'Informații';

  @override
  String get fromAsset => 'Din activul';

  @override
  String get toAsset => 'În activul';

  @override
  String get providerFee => 'Comision furnizor';

  @override
  String get networkFee2 => 'Comision de rețea';

  @override
  String get minAmount => 'Sumă minimă';

  @override
  String get price2 => 'Preț';

  @override
  String get feeRate => 'Rată comision';

  @override
  String get loading => 'Se încarcă...';

  @override
  String get buy => 'Cumpără';

  @override
  String get sell => 'Vinde';

  @override
  String get deposit => 'Depune';

  @override
  String get serviceFee => 'Comision de serviciu';

  @override
  String get store => 'Magazin';

  @override
  String get paymentStatus => 'Starea plății';

  @override
  String get paid => 'Plătit';

  @override
  String get asset => 'Activ';

  @override
  String get recipient => 'Destinatar';

  @override
  String get confirmation => 'Confirmare';

  @override
  String get transactionId => 'ID tranzacție';

  @override
  String get copied => 'Copiat';

  @override
  String get blocks => 'blocuri';

  @override
  String get purchase => 'Cumpărare';

  @override
  String get purchaseBitcoin => 'Cumpără Bitcoin';

  @override
  String get next => 'Înainte';

  @override
  String get accounts => 'Conturi';

  @override
  String get searchAction => 'Caută';

  @override
  String get all => 'TOATE';

  @override
  String get confirmTransaction => 'Confirmă tranzacția';

  @override
  String get syncing => 'Se sincronizează';

  @override
  String get online => 'Online';

  @override
  String get offline => 'Offline';

  @override
  String get transactions => 'Tranzacții';

  @override
  String get optional => '(Opțional)';

  @override
  String get recipientAddress => 'Adresa destinatarului';

  @override
  String get variation => 'Variație';

  @override
  String get chatWithSupport => 'Scrie-ne la suport';

  @override
  String get id => 'ID';

  @override
  String get from => 'De la';

  @override
  String get to => 'Către';

  @override
  String get paymentMethod => 'Metodă de plată';

  @override
  String get provider => 'Furnizor';

  @override
  String get sync => 'Sincronizează';

  @override
  String get min => 'Min';

  @override
  String get max => 'Max';

  @override
  String get amountUseMaximum => 'Folosește maximul';

  @override
  String get serviceFee2 => 'Comision de serviciu';

  @override
  String get backupCompleted => 'Backup finalizat';

  @override
  String get waitingForDeposit => 'Se așteaptă depunerea';

  @override
  String get refundInProgress => 'Rambursare în curs';

  @override
  String get shift => 'Schimb';

  @override
  String get expiresAt => 'Expiră la';

  @override
  String get coin => 'Monedă';

  @override
  String get network => 'Rețea';

  @override
  String get address => 'Adresă';

  @override
  String get memo => 'Memo';

  @override
  String get networkFeeUsd => 'Comision de rețea USD';

  @override
  String get save => 'Salvează';

  @override
  String get copiedToClipboard => 'Copiat în clipboard';

  @override
  String get expired => 'Expirat';

  @override
  String get receiveAddress => 'Adresă de primire';

  @override
  String get mandatory => '(Obligatoriu)';

  @override
  String get refreshing => 'Se actualizează';

  @override
  String get release => 'Eliberează';

  @override
  String get insufficientBalance => 'Sold insuficient';

  @override
  String get welcomeBack => 'Bine ai revenit';

  @override
  String get forgotPin2 => 'Ai uitat PIN-ul?';

  @override
  String get biometricUnlock => 'Deblocare biometrică';

  @override
  String get createAPin => 'Creează un PIN';

  @override
  String get confirmYourPin => 'Confirmă PIN-ul';

  @override
  String get depositAddress => 'Adresă de depunere';

  @override
  String get rate => 'Curs';

  @override
  String get marketData => 'Date de piață';

  @override
  String get swapInitiated => 'Schimb inițiat';

  @override
  String get reverse => 'Inversează';

  @override
  String get refunded => 'Rambursat';

  @override
  String get comment => 'Comentariu';

  @override
  String get pleaseEnterAValidAmount => 'Introdu o sumă validă';

  @override
  String get usernameUpdatedSuccessfully =>
      'Numele de utilizator a fost actualizat!';

  @override
  String get editUsername => 'Editează numele de utilizator';

  @override
  String get editLightningAddress => 'Editează adresa Lightning';

  @override
  String get pleaseEnterAUsername => 'Introdu un nume de utilizator.';

  @override
  String get saveChanges => 'Salvează modificările';

  @override
  String get usernameAlreadyExists => 'Numele de utilizator există deja';

  @override
  String get anErrorOccurredPleaseTryAgain =>
      'A apărut o eroare. Încearcă din nou.';

  @override
  String get paymentPending => 'Plată în așteptare';

  @override
  String get expires => 'Expiră';

  @override
  String get description => 'Descriere';

  @override
  String get onChainTxid => 'TXID on-chain';

  @override
  String get paymentHash => 'Hash plată';

  @override
  String get sendTx => 'Trimite TX';

  @override
  String get verifyBackup => 'Verifică backupul';

  @override
  String get slow => 'Lent';

  @override
  String get fast => 'Rapid';

  @override
  String get edit => 'Editează';

  @override
  String get transactionIdCopied => 'ID tranzacție copiat';

  @override
  String get quoting => 'Se calculează oferta';

  @override
  String get valuation => 'Evaluare';

  @override
  String get allocation => 'Alocare';

  @override
  String get checking => 'Se verifică...';

  @override
  String get comingSoon2 => 'În curând';

  @override
  String get sendTo => 'Trimite către';

  @override
  String get quoteExpired => 'Oferta a expirat';

  @override
  String get account => 'Cont';

  @override
  String get actionRequired => 'Acțiune necesară';

  @override
  String get activeWallet => 'Portofel activ';

  @override
  String get activity => 'Activitate';

  @override
  String get addressCopied => 'Adresă copiată';

  @override
  String get addressMismatchTheAddressOnYourJadeDoesNotMatch =>
      'Adresele nu coincid! Adresa de pe Jade nu se potrivește.';

  @override
  String get addressMismatchTheAddressOnYourLedgerDoesNotMatch =>
      'Adresele nu coincid! Adresa de pe Ledger nu se potrivește.';

  @override
  String get addressVerifiedOnJade => 'Adresă verificată pe Jade';

  @override
  String get addressVerifiedOnLedger => 'Adresă verificată pe Ledger';

  @override
  String get afterYourDeviceSignsTheTransactionScanTheSignedQrCodeItDisplays =>
      'După ce dispozitivul semnează tranzacția, scanează codul QR semnat afișat.';

  @override
  String get appPin => 'PIN aplicație';

  @override
  String get appearance => 'Aspect';

  @override
  String get available => 'Disponibil';

  @override
  String get avg => 'Medie';

  @override
  String get btc => 'BTC';

  @override
  String get back => 'Înapoi';

  @override
  String get bitcoinAddress => 'Adresă Bitcoin';

  @override
  String get bitcoinNetwork => 'Rețeaua Bitcoin';

  @override
  String get bitcoinLightningSpark => 'Bitcoin, Lightning și Spark';

  @override
  String get blockHeight => 'Înălțime bloc';

  @override
  String get buys => 'Cumpărări';

  @override
  String get changeUnlockCode => 'Schimbă codul de deblocare';

  @override
  String get chooseWhichWalletsToIncludeInTheReport =>
      'Alege portofelele incluse în raport.';

  @override
  String get claimDeposit => 'Revendică depunerea';

  @override
  String get clear => 'Șterge';

  @override
  String get confirmClaim => 'Confirmă revendicarea';

  @override
  String get connectSign => 'Conectează și semnează';

  @override
  String get continueLabel => 'Continuă';

  @override
  String get createdAt => 'Creat la';

  @override
  String get creatingWallet => 'Se creează portofelul...';

  @override
  String get currentWallet => 'Portofel curent';

  @override
  String get darkMode => 'Mod întunecat';

  @override
  String get deselectAll => 'Deselectează tot';

  @override
  String get destinationNetwork => 'Rețea de destinație';

  @override
  String get displayCurrency => 'Moneda afișată';

  @override
  String get electrumNode => 'Server Bitcoin';

  @override
  String get encrypted => 'Criptat';

  @override
  String get ensureTheNodeIsActiveIncorrectNodesMayShowIncorrectBalances =>
      'Asigură-te că nodul este activ. Un nod greșit poate afișa solduri greșite.';

  @override
  String get enterAmount => 'Introdu o sumă.';

  @override
  String enterAAssetCodeAddress(String assetCode) {
    return 'Introdu o adresă $assetCode';
  }

  @override
  String get enterYourPinOnTheJadeDevice =>
      'Introdu PIN-ul pe dispozitivul Jade...';

  @override
  String get errorLoadingUtxos => 'Nu s-au putut încărca monedele';

  @override
  String get errorLoadingData => 'Eroare la încărcarea datelor';

  @override
  String get errorLoadingPriceData => 'Eroare la încărcarea prețurilor';

  @override
  String get export => 'Exportă';

  @override
  String get exportPeriod => 'Perioadă';

  @override
  String get exportPeriodAllTime => 'Tot istoricul';

  @override
  String get exportPeriodThisYear => 'Anul acesta';

  @override
  String get exportPeriodLastYear => 'Anul trecut';

  @override
  String get exportPeriodLast90Days => 'Ultimele 90 de zile';

  @override
  String get exportOrientationOnly =>
      'Acest raport este doar orientativ, pentru uz personal. Nu este un document fiscal și poate fi incomplet sau inexact.';

  @override
  String get exportActivitySubtitle =>
      'Raport PDF sau tabel CSV cu activitatea din portofel, Investiții și Predicții';

  @override
  String get exportTransactionsSheetTitle => 'Exportă tranzacțiile';

  @override
  String get exported => 'Exportat';

  @override
  String get failedToGetAddress => 'Nu s-a putut obține adresa';

  @override
  String get failedToLoadUtxos => 'Nu s-au putut încărca monedele';

  @override
  String get fasterIsMoreExpensiveSlowerIsCheaperButTakesLonger =>
      'Mai rapid costă mai mult. Mai lent e mai ieftin, dar durează mai mult.';

  @override
  String get feeRate2 => 'Rată comision';

  @override
  String get hlMarketInvestCta => 'Investește';

  @override
  String get financials => 'Date financiare';

  @override
  String get createAccount => 'Creează cont';

  @override
  String get startTaglineLead => 'Schimbarea începe cu ';

  @override
  String get startTaglineAccent => 'tine.';

  @override
  String get goBack => 'Înapoi';

  @override
  String get gotIt => 'Am înțeles';

  @override
  String get howItWorks2 => 'Cum funcționează';

  @override
  String get importSignedFile => 'Importă fișierul semnat';

  @override
  String get importTheSignedFileBackFromYourSdCard =>
      'Importă fișierul semnat de pe cardul SD.';

  @override
  String get incorrectPin => 'PIN incorect';

  @override
  String get inputsOutputs => 'Intrări / Ieșiri';

  @override
  String get insufficientBalanceForFees => 'Sold insuficient pentru comisioane';

  @override
  String get invalidAddressOrAmount => 'Adresă sau sumă invalidă';

  @override
  String get liquidity => 'LICHIDITATE';

  @override
  String get lastUpdated => 'Ultima actualizare';

  @override
  String get lastAttemptWalletWillBeErased =>
      'Ultima încercare. Portofelul va fi șters.';

  @override
  String get lightMode => 'Mod luminos';

  @override
  String get lightningBitcoin => 'Lightning Bitcoin';

  @override
  String get loadTheFileOnYourSigningDeviceAndApproveTheTransaction =>
      'Încarcă fișierul pe dispozitivul de semnare și aprobă tranzacția.';

  @override
  String get mustBe6Digits => 'Trebuie să aibă 6 cifre';

  @override
  String get netFlow => 'Flux net';

  @override
  String get networkSpeed => 'Viteza rețelei';

  @override
  String get feeEstimateUnavailable =>
      'Estimarea comisionului nu e disponibilă. Reîncearcă sau setează un comision personalizat.';

  @override
  String get feeRatesStale =>
      'Ratele comisioanelor în timp real nu sunt disponibile acum. Acestea sunt estimări recente.';

  @override
  String feeSpeedTimeRate(String time, String rate) {
    return '$time  ·  $rate sat/vB';
  }

  @override
  String get advanced => 'Avansat';

  @override
  String customFeeActive(String rate) {
    return 'Comision personalizat: $rate sat/vB';
  }

  @override
  String coinSelectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de monede selectate',
      few: '$count monede selectate',
      one: '1 monedă selectată',
    );
    return '$_temp0';
  }

  @override
  String get coinSelectionToSend => 'De trimis';

  @override
  String get coinSelectionEstimatedFee => 'Comision estimat';

  @override
  String get coinSelectionEnough =>
      'Suficient pentru plată și comisionul de rețea.';

  @override
  String get coinSelectionNotEnough =>
      'Încă nu e suficient. Selectează mai multe monede.';

  @override
  String get coinSelectionAutomaticHint =>
      'Selecția automată alege monedele pentru tine.';

  @override
  String get coinSelectionDrainHint =>
      'Fiecare monedă selectată va fi trimisă integral.';

  @override
  String get noUtxosAvailable => 'Nicio monedă disponibilă';

  @override
  String get noActiveWalletFound => 'Nu s-a găsit niciun portofel activ.';

  @override
  String get noPriceDataForThisRange =>
      'Nu există prețuri pentru acest interval';

  @override
  String get noResults => 'Niciun rezultat';

  @override
  String get noTransactionSelected => 'Nicio tranzacție selectată';

  @override
  String get noTransactionsToExport => 'Nicio tranzacție de exportat';

  @override
  String get noWalletSelected => 'Niciun portofel selectat';

  @override
  String get nodeId => 'ID nod';

  @override
  String get notAvailable => 'Indisponibil';

  @override
  String get onlyLowercaseLettersNumbersAndAreAllowed2 =>
      'Sunt permise doar litere mici, cifre și \"._-\".';

  @override
  String get out => 'Ieșire';

  @override
  String get overview => 'Prezentare generală';

  @override
  String get pasteSignedTransactionHere => 'Lipește aici tranzacția semnată...';

  @override
  String get pasteTheSignedTransactionBelowAndSubmit =>
      'Lipește mai jos tranzacția semnată și trimite.';

  @override
  String get pleaseEnterAWalletName => 'Introdu un nume pentru portofel';

  @override
  String get pleaseEnterAnAddress => 'Introdu o adresă.';

  @override
  String get pleaseSetUpYourPinFirst => 'Setează mai întâi PIN-ul';

  @override
  String get popular => 'Populare';

  @override
  String get preferences => 'Preferințe';

  @override
  String get preimage => 'Preimagine';

  @override
  String get private => 'Privat';

  @override
  String get receiveBitcoin => 'Primește Bitcoin';

  @override
  String get refunding => 'Se rambursează';

  @override
  String get refundingDeposit => 'Se rambursează depunerea';

  @override
  String get rename => 'Redenumește';

  @override
  String get renameWallet => 'Redenumește portofelul';

  @override
  String get requirements => 'Cerințe:';

  @override
  String get scan => 'Scanează';

  @override
  String get scanSignedQr => 'Scanează QR-ul semnat';

  @override
  String get seeAll => 'Vezi tot';

  @override
  String get selectAll => 'Selectează tot';

  @override
  String get selectADateRange => 'Selectează un interval de date.';

  @override
  String get selectTheCorrectWordForEachPosition2 =>
      'Selectează cuvântul corect pentru fiecare poziție';

  @override
  String get sells => 'Vânzări';

  @override
  String get signedTransactionDoesNotMatchOriginalBroadcastAborted =>
      'Tranzacția semnată nu corespunde cu originalul. Transmiterea a fost oprită din motive de siguranță.';

  @override
  String get showThisQrCodeToYourSigningDeviceAndLetItScanAllFrames =>
      'Arată acest cod QR dispozitivului de semnare și lasă-l să scaneze toate cadrele.';

  @override
  String get signTheTransactionWithYourExternalToolOrDevice =>
      'Semnează tranzacția cu instrumentul sau dispozitivul extern.';

  @override
  String get sparkTransfer => 'Transfer Spark';

  @override
  String get split => 'Împarte';

  @override
  String get tapBelowToConnectYouLlBePromptedToOpenTheBitcoinAppIfNeeded =>
      'Atinge mai jos pentru a te conecta. Dacă e nevoie, ți se va cere să deschizi aplicația Bitcoin.';

  @override
  String get technicalDetails => 'Detalii tehnice';

  @override
  String get timestamp => 'Marcaj temporal';

  @override
  String get total => 'Total';

  @override
  String get totalFee => 'Comision total';

  @override
  String hlYieldAvailableLine(String amount) {
    return '$amount disponibil';
  }

  @override
  String get trackAddress => 'Urmărește adresa';

  @override
  String get trading => 'Investiții';

  @override
  String get turnOnYourJadeAndEnableBluetooth =>
      'Pornește Jade și activează Bluetooth.';

  @override
  String get txId => 'ID Tx';

  @override
  String get unclaimedDeposit => 'Depunere nerevendicată';

  @override
  String get verifyYourBackup => 'Verifică backupul';

  @override
  String get verifyOnJade => 'Verifică pe Jade';

  @override
  String get verifyOnLedger => 'Verifică pe Ledger';

  @override
  String get verifying => 'Se verifică...';

  @override
  String get viewInMempool => 'Vezi în Mempool';

  @override
  String get viewOnSparkScan => 'Vezi pe Spark Scan';

  @override
  String get volume => 'Volum';

  @override
  String get vout => 'Vout';

  @override
  String get walletCreated => 'Portofel creat';

  @override
  String get walletName => 'Numele portofelului';

  @override
  String get watchOnly => 'Doar vizualizare';

  @override
  String get withdraw => 'Retrage';

  @override
  String get youReceive => 'Primești';

  @override
  String get youSend => 'Trimiți';

  @override
  String get k10Min => '~10 min';

  @override
  String get k30Min => '~30 min';

  @override
  String get k60Min => '~60 min';

  @override
  String get predictions => 'Predicții';

  @override
  String get enterPinToContinue => 'Introdu PIN-ul pentru a continua';

  @override
  String get verifyYourIdentity => 'Confirmă-ți identitatea';

  @override
  String get restoreSecretsTitle => 'Restaurează portofelele pe acest telefon';

  @override
  String get restoreSecretsBody =>
      'Pentru siguranța ta, cheia portofelului rămâne pe telefonul vechi, așa că nu s-a mutat odată cu datele. Restaurează fiecare portofel ca să continui aici.';

  @override
  String get restoreNeedsRecovery => 'Necesită recuperare';

  @override
  String get restoreWalletRestored => 'Restaurat';

  @override
  String get restoreEnterPhrase => 'Introdu fraza de recuperare';

  @override
  String restorePhraseMatch(String walletName) {
    return 'Aceste cuvinte corespund cu $walletName.';
  }

  @override
  String get restorePhraseMismatch =>
      'Aceste cuvinte aparțin altui portofel. Verifică-le și încearcă din nou.';

  @override
  String restorePhraseUnverified(String walletName, String amount) {
    return '$walletName nu are o verificare salvată. Aceste cuvinte dețin $amount în rețeaua Bitcoin. Le folosești pentru acest portofel?';
  }

  @override
  String get restoreBalanceUnknown => 'o sumă necunoscută';

  @override
  String get restoreAddAsNewWallet => 'Adaugă ca portofel nou';

  @override
  String get restoreUseLegacyCopy => 'Folosește copia de recuperare salvată';

  @override
  String restoreUsePasskey(String account) {
    return 'Folosește $account';
  }

  @override
  String restorePasskeyFailed(String account) {
    return 'Kute nu a putut restaura acest portofel cu $account. Încearcă din nou.';
  }

  @override
  String get restoreUsePhraseInstead => 'Folosește cele 12 cuvinte';

  @override
  String get restoreStartFresh => 'Începe de la zero';

  @override
  String restoreStartFreshConfirm(String word) {
    return 'Scrie $word pentru a elimina toate portofelele de pe acest telefon.';
  }

  @override
  String get restoreStartFreshWord => 'ȘTERGE';

  @override
  String get restoreWalletsAction => 'Restaurează portofelele';

  @override
  String get seedUnavailableBanner =>
      'Acest portofel trebuie restaurat pe acest telefon.';

  @override
  String get seedUnavailableAction => 'Restaurează';

  @override
  String get storageUnavailableTitle =>
      'Kute nu poate accesa acum spațiul de stocare securizat al telefonului.';

  @override
  String get storageUnavailableBody =>
      'Portofelele tale sunt în siguranță. Încearcă din nou în câteva momente.';

  @override
  String get storageUnavailableRetry => 'Încearcă din nou';

  @override
  String get pinSheetLocked =>
      'Prea multe PIN-uri greșite. Kute este blocat deocamdată.';

  @override
  String get changePinBlocked =>
      'Kute nu poate schimba PIN-ul cât timp un portofel nu poate fi citit. Încearcă mai târziu.';

  @override
  String get backupDoneDeviceBound =>
      'Cele 12 cuvinte îți permit să restaurezi acest portofel pe un telefon nou. Backupurile și transferurile telefonului nu includ cheia portofelului.';

  @override
  String get walletsShowQr => 'Arată codul QR';

  @override
  String get seedHiddenWhileRecording =>
      'Fraza de recuperare e ascunsă cât timp ecranul este înregistrat.';

  @override
  String get seedScreenshotWarning =>
      'Ai făcut o captură de ecran a frazei de recuperare. Șterge-o din poze ca să-ți păstrezi portofelul în siguranță.';

  @override
  String lockedForTime(String time) {
    return 'Blocat pentru $time';
  }

  @override
  String get customFee => 'Comision personalizat';

  @override
  String get setLabel => 'Setează';

  @override
  String get standard => 'Standard';

  @override
  String get sendRouteDetails => 'Detalii rută';

  @override
  String get sendRouteDetailsSubtitle => 'Cine mută banii și unde ajung';

  @override
  String sendAssetOnNetwork(String asset, String network) {
    return '$asset pe $network';
  }

  @override
  String get sendWhichNetworkIsThisAddressOn =>
      'Pe ce rețea este această adresă?';

  @override
  String get sendTapToChoose => 'Atinge pentru a alege';

  @override
  String get sendThisWalletCanOnlySendBitcoin =>
      'Acest portofel poate trimite doar Bitcoin.';

  @override
  String get sendWhereTo => 'Unde trimiți?';

  @override
  String sendNetworkFeeFor(String speed) {
    return 'Comision de rețea $speed';
  }

  @override
  String get scanOnlyFromSpendingWallet =>
      'Acest cod poate fi plătit doar din portofelul de cheltuieli.';

  @override
  String get scanAddressOnAnotherNetwork =>
      'Această adresă este pe altă rețea. Alege rețeaua în pasul următor.';

  @override
  String get hwUnsignedTransactionCopied => 'Tranzacție nesemnată copiată';

  @override
  String get hwApproveOnLedger => 'Aprobă pe Ledger';

  @override
  String get hwApproveOnJade => 'Aprobă pe Jade';

  @override
  String get hwOtherWaysToSign => 'Alte moduri de semnare';

  @override
  String get hwExportUnsignedTransactionStep =>
      'Salvează fișierul tranzacției nesemnate pe cardul SD sau în memoria dispozitivului.';

  @override
  String get hwSaveUnsignedTransaction => 'Salvează tranzacția nesemnată';

  @override
  String get hwCopyUnsignedTransactionStep =>
      'Copiază tranzacția nesemnată și lipește-o în instrumentul de semnare.';

  @override
  String get hwCopyUnsignedTransaction => 'Copiază tranzacția nesemnată';

  @override
  String get hwNerdFormat => 'Format';

  @override
  String get hwNerdSize => 'Dimensiune';

  @override
  String hwNerdBytes(String count) {
    return '$count octeți';
  }

  @override
  String get hwNerdFingerprint => 'Amprenta portofelului';

  @override
  String get hwNerdUnsignedTransaction => 'Tranzacție nesemnată';

  @override
  String get qrHavingTroubleScanning => 'Ai probleme la scanare?';

  @override
  String get qrCouldNotBuild =>
      'Nu s-a putut genera codul QR pentru această tranzacție.';

  @override
  String qrTooLargeSwitchAnimated(String count) {
    return 'Tranzacția e prea mare pentru un singur cod QR. Treci la Animat și dispozitivul de semnare va scana singur toate cele $count cadre.';
  }

  @override
  String get qrTooLargeUseAnimated =>
      'Tranzacția e prea mare pentru un singur cod QR. Folosește Animat.';

  @override
  String get sendApproveOnYourDeviceNext => 'Urmează să aprobi pe dispozitiv';

  @override
  String get sendPreparingTransaction => 'Se pregătește tranzacția…';

  @override
  String get sendDetectedLightningPayment => 'Plată Lightning';

  @override
  String get sendDetectedLightningAddress => 'Adresă Lightning';

  @override
  String get sendVerifiedByBranta => 'Verificat de Branta';

  @override
  String get sendBrantaTampered =>
      'Branta semnalează că această adresă a fost înlocuită. Verific-o cu destinatarul înainte să trimiți.';

  @override
  String get sendDetectedBitcoinAddress => 'Adresă Bitcoin';

  @override
  String get sendDetectedSpendingWalletAddress =>
      'Adresa portofelului de cheltuieli';

  @override
  String get sendDetectedEthereumStyleAddress => 'Adresă de tip Ethereum';

  @override
  String get sendDetectedSolanaAddress => 'Adresă Solana';

  @override
  String walletImportedWithOthers(String wallet) {
    return '$wallet apare acum lângă celelalte portofele.';
  }

  @override
  String get sendCouldNotSend =>
      'Nu s-a putut trimite. Nu a ieșit nimic din portofel.';

  @override
  String get sendCouldNotComplete =>
      'Trimiterea nu s-a putut finaliza. Verifică activitatea înainte să încerci din nou.';

  @override
  String get sendCouldNotEstimateFee =>
      'Nu s-a putut estima comisionul. Încearcă din nou.';

  @override
  String get sendCouldNotPrepare =>
      'Plata nu s-a putut pregăti. Verifică suma și adresa, apoi încearcă din nou.';

  @override
  String get scanCouldNotRead => 'Codul nu a putut fi citit. Încearcă din nou.';

  @override
  String get scanSecretRefused =>
      'Acest cod pare o frază de recuperare sau o cheie privată, nu o adresă. Păstrează-l privat.';

  @override
  String get walletImportCouldNotImport =>
      'Portofelul nu a putut fi importat. Încearcă din nou.';

  @override
  String get receiveWithdrawalCouldNotClaim =>
      'Retragerea nu a putut fi revendicată. Încearcă din nou.';

  @override
  String get hwCouldNotReadSignedFile =>
      'Fișierul nu a putut fi citit. Alege fișierul tranzacției semnate și încearcă din nou.';

  @override
  String get hwCouldNotSignWithJade =>
      'Nu s-a putut semna cu Jade. Verifică dispozitivul și încearcă din nou.';

  @override
  String get jadeErrorWrongDevice =>
      'Acest Jade nu este cel asociat cu portofelul. Nu s-a semnat nimic. Conectează Jade-ul asociat sau asociază-l pe acesta actualizând amprenta principală a portofelului.';

  @override
  String get medium => 'Mediu';

  @override
  String get claimFeeWarning =>
      'Comisionul depășește jumătate din valoarea depunerii';

  @override
  String get claimFeeExceedsDeposit =>
      'Comisionul depășește valoarea depunerii';

  @override
  String get btcUsd => 'BTC/USD';

  @override
  String get longLabel => 'Long';

  @override
  String get shortLabel => 'Short';

  @override
  String get upLabel => 'Sus';

  @override
  String get downLabel => 'Jos';

  @override
  String get backUpBannerTitle => 'Fă backup portofelului';

  @override
  String get backUpBannerSubtitle => 'În caz că pierzi telefonul';

  @override
  String get backUpBannerAction => 'Fă backup';

  @override
  String get cancelOrder => 'Anulează ordinul';

  @override
  String get requestRefund => 'Cere rambursare';

  @override
  String get unspent => 'NECHELTUIT';

  @override
  String get scanQrCode => 'Scanează codul QR';

  @override
  String get importFile => 'Importă fișier';

  @override
  String get confirmImport => 'Confirmă importul';

  @override
  String get openBitcoinApp => 'Deschide aplicația Bitcoin';

  @override
  String get addWallet => 'Adaugă cont';

  @override
  String get recoveryPhrase => 'Frază de recuperare';

  @override
  String get qrError => 'Eroare QR';

  @override
  String get satVb => 'sat/vB';

  @override
  String get method => 'Metodă';

  @override
  String get payout => 'Plată';

  @override
  String get maxSlippage => 'Alunecare max.';

  @override
  String get tapToRetry => 'Atinge pentru a reîncerca';

  @override
  String get resolved => 'Rezolvat';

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
    return 'Eroare: $err';
  }

  @override
  String get ledgerBitcoinAppNotOpenMessage =>
      'Ledger-ul este conectat, dar aplicația Bitcoin nu este încă deschisă.\\n\\nDeschide aplicația Bitcoin pe dispozitivul Ledger, apoi atinge Reîncearcă.';

  @override
  String get selectWalletType => 'Alege tipul de portofel';

  @override
  String get chooseDeviceForXpub =>
      'Alege dispozitivul care a generat acest xpub';

  @override
  String connectViaBluetooth(String device) {
    return 'Conectează $device prin Bluetooth';
  }

  @override
  String get scanBitcoinAddressQr => 'Scanează codul QR al unei adrese Bitcoin';

  @override
  String get findBitcoinAddressToTrack =>
      'Găsește adresa Bitcoin pe care vrei s-o urmărești.';

  @override
  String get tapToScanQrCode => 'Atinge mai jos pentru a scana codul QR.';

  @override
  String get pasteBitcoinAddressFromClipboard =>
      'Lipește o adresă Bitcoin din clipboard';

  @override
  String get searchPredictions => 'Caută predicții...';

  @override
  String get labelOptional => 'Etichetă (opțional)';

  @override
  String get bluetooth => 'Bluetooth';

  @override
  String get connectJade => 'Conectează Jade';

  @override
  String get connectLedger => 'Conectează Ledger';

  @override
  String get target => 'Țintă';

  @override
  String get attention => 'Atenție';

  @override
  String get sdCard => 'Card SD';

  @override
  String get utxoDust => 'Praf';

  @override
  String get coinMapAgeTitle => 'Vechime';

  @override
  String get coinMapAgeDay => 'Sub o zi';

  @override
  String get coinMapAgeMonth => 'Sub o lună';

  @override
  String get coinMapAgeYear => 'Sub un an';

  @override
  String get coinMapAgeOlder => 'Peste un an';

  @override
  String coinMapDustLegend(String sats) {
    return 'Praf sub $sats sats';
  }

  @override
  String get coinMapDustCoins => 'Monede praf';

  @override
  String get coinMapSmallCoins => 'Monede mai mici';

  @override
  String coinMapAgeShortHours(int count) {
    return '$count h';
  }

  @override
  String coinMapAgeShortDays(int count) {
    return '$count z';
  }

  @override
  String coinMapAgeShortMonths(int count) {
    return '$count l';
  }

  @override
  String coinMapAgeShortYears(int count) {
    return '$count a';
  }

  @override
  String get pinsDoNotMatchRetry => 'Nu s-a potrivit. Introdu-l din nou.';

  @override
  String get referrerFriendInvitedYou => 'Un prieten te-a invitat';

  @override
  String accountInviteMoreForRate(int count, String rate) {
    return 'Invită încă $count prieteni ca să câștigi $rate%';
  }

  @override
  String get restoreReconnectDeviceRow => 'Conectează din nou dispozitivul';

  @override
  String get restoreAddAddressAgainRow => 'Adaugă din nou adresa';

  @override
  String get restoreImportWalletAgainRow => 'Importă din nou portofelul';

  @override
  String removeWalletTitle(String name) {
    return 'Elimini $name de pe acest telefon?';
  }

  @override
  String get removeWalletHardwareBody =>
      'Bitcoinul rămâne pe dispozitivul tău. Îl poți adăuga din nou oricând.';

  @override
  String get removeWalletViewOnlyBody =>
      'Kute nu va mai afișa acest portofel. Nimic nu este cheltuit sau mutat.';

  @override
  String get removeWalletTrackedBody =>
      'Kute nu va mai urmări această adresă. Nimic nu este cheltuit sau mutat.';

  @override
  String get removeWalletHotBody =>
      'Îl poți recupera doar cu fraza de recuperare. Asigură-te că o ai notată.';

  @override
  String get removeWalletPasskeyBody =>
      'Îl poți adăuga mai târziu cu contul cu care l-ai creat.';

  @override
  String get removeWalletAction => 'Elimină';

  @override
  String get forgotPinTitle => 'Ai uitat PIN-ul?';

  @override
  String get forgotPinBody =>
      'Adaugă-l din nou cu cheia de acces sau cu cele 12 cuvinte.';

  @override
  String get forgotPinAction => 'Elimină și începe din nou';

  @override
  String get walletTypeHardware => 'Portofel hardware';

  @override
  String get walletTypeViewOnly => 'Doar vizualizare';

  @override
  String get walletTypeTracked => 'Adresă urmărită';

  @override
  String get walletTypeBitcoin => 'Portofel Bitcoin';

  @override
  String get walletTypeKute => 'Portofel Kute';

  @override
  String get walletPublicKey => 'Cheia publică a portofelului';

  @override
  String get walletPublicKeyShowFull => 'Arată cheia completă';

  @override
  String get sparkRecoveryNote =>
      'Spark este un strat rapid peste Bitcoin unde Kute îți ține soldul. Doar tu îl controlezi. Un portofel Bitcoin obișnuit nu va arăta acest sold din aceste cuvinte. Pentru a-l recupera, restaurează-le într-un portofel care acceptă Spark, cum ar fi Kute, Wallet of Satoshi sau Glow de la Breez.';

  @override
  String get walletsNeverShareWordsPlain =>
      'Nu împărtăși niciodată aceste cuvinte. Oricine le are poate lua tot din acest portofel.';

  @override
  String get viewOnlyWalletTitle => 'Portofel doar pentru vizualizare';

  @override
  String get seedWordsViewOnlyNote =>
      'Acest portofel este doar pentru vizualizare. Cheile nu sunt pe acest telefon, deci nu există frază de recuperare de afișat.';

  @override
  String get exportCollectingActivity => 'Se colectează activitatea';

  @override
  String get exportBuildingReport => 'Se generează raportul';

  @override
  String get exportFormatPdf => 'PDF';

  @override
  String get exportFormatCsv => 'CSV';

  @override
  String get settingsAdvancedSubtitle =>
      'Informații de suport și opțiuni tehnice';

  @override
  String get settingsServerDefault => 'Implicit';

  @override
  String get settingsServerCustom => 'Personalizat';

  @override
  String get settingsServerCustomSubtitle => 'Serverul tău';

  @override
  String get settingsMoreServers => 'Mai multe servere';

  @override
  String get settingsServerAddress => 'Adresa serverului';

  @override
  String get settingsServerAddressExample =>
      'De exemplu electrum.example.com:50002';

  @override
  String get settingsServerFormatError =>
      'Introdu o adresă de server ca electrum.example.com:50002 sau o adresă https.';

  @override
  String get importScanQrDescription =>
      'Scanează codul QR afișat pe dispozitiv';

  @override
  String get importFileDescription => 'Încarcă fișierul exportat de dispozitiv';

  @override
  String get importPasteDescription => 'Lipește cheia aici';

  @override
  String get importPasteHint => 'Lipește cheia publică de pe dispozitiv';

  @override
  String get importKeyLooksGood => 'Arată bine';

  @override
  String get importCustomPath => 'Personalizat';

  @override
  String get importWhereIsQr => 'Unde găsesc codul QR?';

  @override
  String get scannerKeepInFrame => 'Ține codul în cadru';

  @override
  String get trackAddressPasteHint => 'Lipește o adresă Bitcoin';

  @override
  String get trackAddressWatchOnlyNote =>
      'Poți urmări această adresă, dar nu poți trimite din ea.';

  @override
  String get trackAddressHeroTitle => 'Urmărește o adresă Bitcoin';

  @override
  String get trackAddressHeroSubtitle =>
      'Vezi soldul și activitatea ei în Kute.';

  @override
  String get settingsBackupAndRecovery => 'Backup și recuperare';

  @override
  String get settingsBackupAndRecoverySubtitle => 'Vezi fraza de recuperare';

  @override
  String get recoveryPhraseCopied =>
      'Frază de recuperare copiată. Clipboardul se golește în 60 de secunde.';

  @override
  String recoveryPhraseLoadFailed(String walletName) {
    return 'Fraza de recuperare pentru $walletName nu a putut fi afișată. Încearcă din nou.';
  }

  @override
  String get recoveryPhraseLoadFailedGeneric =>
      'Fraza de recuperare nu a putut fi încărcată. Încearcă din nou.';

  @override
  String get enterPinToViewRecoveryPhrase =>
      'Introdu PIN-ul pentru a vedea fraza de recuperare';

  @override
  String get recoveryPhraseInvalid =>
      'Aceste cuvinte nu formează o frază de recuperare validă. Verifică fiecare cuvânt și încearcă din nou.';

  @override
  String get recoverWithRecoveryPhrase =>
      'Introdu fraza de recuperare ca să-ți recuperezi portofelul.';

  @override
  String get recoveryPhraseSectionLabel => 'Frază de recuperare';

  @override
  String get recoverChoicePasskeyLookupFailed =>
      'Portofelul tău nu a fost găsit. Încearcă din nou sau conectează-te cu cele 12 cuvinte.';

  @override
  String get recoverChoicePasskeyRestoreFailed =>
      'Portofelul nu a putut fi deschis. Încearcă din nou sau conectează-te cu cele 12 cuvinte.';

  @override
  String get recoverChoiceNoPasskeyWallet =>
      'Nu s-a găsit niciun portofel. Conectează-te cu cele 12 cuvinte.';

  @override
  String passkeyChoiceTitle(String method) {
    return 'Deblochează cu $method';
  }

  @override
  String get passkeyChoiceTitleNoBiometrics => 'Configurează portofelul';

  @override
  String passkeyChoiceSubtitle(String method) {
    return 'Kute folosește $method pentru a-ți proteja portofelul. Nu trebuie să notezi nimic.';
  }

  @override
  String passkeyChoiceToggle(String method) {
    return 'Folosește $method';
  }

  @override
  String passkeyChoiceFooter(String account) {
    return 'Datele de autentificare sunt salvate în $account. Păstrează acel cont și vei putea intra din nou de pe un telefon nou.';
  }

  @override
  String get passkeyChoiceAppleAccount => 'contul Apple';

  @override
  String get passkeyChoiceGoogleAccount => 'contul Google';

  @override
  String get passkeyChoiceCancelled =>
      'Configurare anulată. Nu s-a creat nimic.';

  @override
  String get passkeyBackupSyncing => 'Se sincronizează copia de rezervă…';

  @override
  String get passkeyFinishBackupTitle =>
      'Finalizează salvarea acestui portofel';

  @override
  String get passkeyFinishBackupSubtitle =>
      'Salvează numele, niciodată cheile private';

  @override
  String get passkeyFinishBackupBody =>
      'Confirmă cu cheia de acces pentru a salva numele acestui portofel, ca un telefon nou să-l găsească. Cheile tale private nu sunt partajate niciodată.';

  @override
  String get passkeyFinishBackupFailed =>
      'Numele acestui portofel nu a putut fi salvat. Verifică conexiunea și încearcă din nou.';

  @override
  String get passkeyCreateNewTitle => 'Nicio cheie de acces găsită';

  @override
  String passkeyCreateNewBody(String method) {
    return 'Nu s-a creat nimic. Creezi o cheie de acces nouă pentru acest portofel cu $method?';
  }

  @override
  String get passkeyCreateNewAction => 'Creează o cheie de acces nouă';

  @override
  String passkeyChoiceFallbackWords(String method) {
    return '$method nu a putut fi configurat. Portofelul a fost creat în schimb cu cuvinte de recuperare.';
  }

  @override
  String get biometricFaceId => 'Face ID';

  @override
  String get biometricTouchId => 'Touch ID';

  @override
  String get biometricFingerprint => 'amprentă';

  @override
  String get biometricFaceUnlock => 'deblocare facială';

  @override
  String get confirmationAddressTracked => 'Adresă adăugată';

  @override
  String get errorCopyCreateWallet =>
      'Portofelul nu a putut fi creat. Încearcă din nou.';

  @override
  String get errorCopySetPin =>
      'PIN-ul nu a putut fi salvat. Încearcă din nou.';

  @override
  String get errorCopyUnlock =>
      'Kute nu a putut fi deblocat. Încearcă din nou.';

  @override
  String get errorCopyRecoverWallet =>
      'Portofelul nu a putut fi recuperat. Verifică cuvintele și încearcă din nou.';

  @override
  String get errorCopyImportWallet =>
      'Portofelul nu a putut fi adăugat. Încearcă din nou.';

  @override
  String get errorCopyTrackAddress =>
      'Adresa nu a putut fi adăugată. Încearcă din nou.';

  @override
  String get errorCopyReadFile =>
      'Fișierul nu a putut fi citit. Încearcă din nou.';

  @override
  String get errorCopyExport =>
      'Raportul nu a putut fi generat. Încearcă din nou.';

  @override
  String get errorCopyChangePin =>
      'PIN-ul nu a putut fi actualizat. Încearcă din nou.';

  @override
  String get restoreWriteFailedPlain =>
      'Kute nu a putut salva acest portofel pe telefon. Nu s-a șters nimic. Încearcă din nou.';

  @override
  String get swapRouteTemporarilyUnavailable =>
      'Această rută este temporar indisponibilă. Încearcă mai târziu.';

  @override
  String get pleaseSetUpPINFirst => 'Setează mai întâi PIN-ul';

  @override
  String connectingToDevice(String device) {
    return 'Se conectează la $device...';
  }

  @override
  String get failedToRetrieveWalletData =>
      'Datele portofelului nu au putut fi obținute.';

  @override
  String get enterPINOnJadeDevice => 'Introdu PIN-ul pe dispozitivul Jade...';

  @override
  String get orderCancelled => 'Ordin anulat';

  @override
  String get cannotSellTokenUnavailable =>
      'Nu se poate vinde: ID-ul tokenului nu e disponibil';

  @override
  String soldShares(String shares, String outcome) {
    return 'Ai vândut $shares unități de $outcome';
  }

  @override
  String get loadingAccount => 'Se încarcă contul...';

  @override
  String get outcomeNotAvailable =>
      'Acest rezultat nu este încă disponibil pentru tranzacționare.';

  @override
  String orderPlaced(String shares, String outcome) {
    return 'Ordin plasat: $shares unități de $outcome';
  }

  @override
  String get tradingUnavailableRegion =>
      'Tranzacționarea este restricționată în regiunea în care pare să fie conexiunea ta la internet. Dacă nu ești acolo, verifică setările VPN.';

  @override
  String get ohlcOpen => 'Deschidere: ';

  @override
  String get ohlcHigh => 'Maxim: ';

  @override
  String get ohlcLow => 'Minim: ';

  @override
  String get ohlcClose => 'Închidere: ';

  @override
  String get ok => 'OK';

  @override
  String get betaSurveyTitle => 'Spune-ne puțin despre tine';

  @override
  String get betaSurveySubtitle =>
      'Ne ajută să adaptăm Kute pentru oameni ca tine. Complet opțional.';

  @override
  String get betaSurveyGender => 'GEN';

  @override
  String get betaSurveyMale => 'Masculin';

  @override
  String get betaSurveyFemale => 'Feminin';

  @override
  String get betaSurveyAge => 'VÂRSTĂ';

  @override
  String get betaSurveyContinue => 'Continuă';

  @override
  String get betaSurveySkip => 'Omite acest pas';

  @override
  String cashAppMinPerOrder(String amount) {
    return 'Minimul este $amount per comandă.';
  }

  @override
  String cashAppMaxPerOrder(String amount) {
    return 'Maximul este $amount per comandă.';
  }

  @override
  String get cashAppWaitingPayment => 'Se așteaptă plata ta';

  @override
  String get cashAppScanInvoice =>
      'Sau scanează factura cu orice portofel Lightning.';

  @override
  String get cashAppCopyInvoice => 'Copiază factura';

  @override
  String get cashAppInvoiceCopied => 'Factură copiată';

  @override
  String get cashAppWaitingForApp => 'Se așteaptă Cash App';

  @override
  String get cashAppOpenAgain => 'Deschide din nou Cash App';

  @override
  String get cashAppRefundNote => 'Dacă ai plătit deja, suma va fi rambursată.';

  @override
  String get cashAppPaymentWindowEnded => 'Intervalul de plată s-a încheiat';

  @override
  String get cashAppPaymentWindowEndedChecking =>
      'Intervalul de plată s-a încheiat. Se verifică starea finală.';

  @override
  String get cashAppCheckStatus => 'Verifică starea';

  @override
  String get cashAppCreateNewPurchase => 'Creează o cumpărare nouă';

  @override
  String get cashAppPreviousPurchaseTracked =>
      'Cumpărarea anterioară rămâne în Activitate. Orice plată deja trimisă va fi urmărită în continuare.';

  @override
  String get cashAppCancelPurchase => 'Anulează cumpărarea';

  @override
  String get cashAppCancelPurchaseTitle => 'Anulezi această cumpărare?';

  @override
  String get cashAppCancelPurchaseBody =>
      'Factura este eliminată din Activitate și nu se mai așteaptă nimic de la ea. Anulează doar dacă nu ai trimis plata în Cash App. O plată deja trimisă va ajunge oricum.';

  @override
  String get cashAppKeepPurchase => 'Păstrează';

  @override
  String get cashAppPurchaseCancelled => 'Cumpărare anulată';

  @override
  String get cashAppInvoice => 'Factură Cash App';

  @override
  String get cashAppBitcoinPurchased => 'Bitcoin cumpărat';

  @override
  String get cashAppDollarsPurchased => 'Dolari cumpărați';

  @override
  String coldWalletAddressUnavailable(String name) {
    return 'Nu s-a putut obține o adresă de primire pentru $name. Încearcă din nou.';
  }

  @override
  String get openCashApp => 'Deschide Cash App';

  @override
  String get purchaseProcessing => 'Se procesează cumpărarea...';

  @override
  String get purchaseFailed => 'Cumpărare eșuată';

  @override
  String get tryAgain => 'Încearcă din nou';

  @override
  String get shareLink => 'Distribuie';

  @override
  String get deletePayLink => 'Șterge';

  @override
  String get receiveInto => 'Primește în';

  @override
  String get receiveScanOrShareSubtitle =>
      'Scanează sau distribuie acest cod ca să fii plătit.';

  @override
  String get receiveSyncingWalletCaption =>
      'Se sincronizează portofelul. Adresa va apărea în câteva momente.';

  @override
  String get receiveBeneficiary => 'Beneficiar';

  @override
  String get receiveFailedToGetRate => 'Cursul nu a putut fi obținut';

  @override
  String get receiveNetworkErrorTapToRetry =>
      'Eroare de rețea. Atinge pentru a reîncerca.';

  @override
  String get receiveUsdcWalletNotReady =>
      'Contul tău de Predicții încă se configurează. Încearcă din nou în câteva momente.';

  @override
  String get receiveConnectionFailed => 'Conexiune eșuată.';

  @override
  String get receiveAuthenticationFailed => 'Autentificare eșuată.';

  @override
  String get receiveFailedToVerifyAddressOnJade =>
      'Adresa nu a putut fi verificată pe Jade.';

  @override
  String get receivePickANewHandle =>
      'Alege un nou nume pe care îl vor folosi alții ca să te plătească.';

  @override
  String get receiveQrFormatUnified => 'Unificat';

  @override
  String get receiveQrFormatBitcoinOnly => 'Doar Bitcoin';

  @override
  String get receiveQrFormatLightningOnly => 'Doar Lightning';

  @override
  String get receiveQrCodeLabel => 'Cod QR';

  @override
  String get receiveCopyAndPaste => 'Copiază și lipește';

  @override
  String get receiveSigningCancelledOrFailed =>
      'Semnarea a fost anulată sau a eșuat.';

  @override
  String get receiveVerifyDetailsMatchDevice =>
      'Verifică dacă aceste detalii corespund cu cele afișate pe dispozitiv.';

  @override
  String receiveSendingBitcoinTo(String amount, String unit, String address) {
    return 'Se trimit $amount $unit Bitcoin către $address';
  }

  @override
  String get receiveUsingQrPinUnlockJade =>
      'Folosești PIN prin QR? Deblochează mai întâi Jade aici';

  @override
  String get receiveConnecting => 'Se conectează...';

  @override
  String get receiveVerifyOnJadeScreenBeforeConfirming =>
      'Verifică adresa și suma pe ecranul Jade înainte de confirmare.';

  @override
  String get receiveVerifyOnLedgerScreenBeforeConfirming =>
      'Verifică adresa și suma pe ecranul Ledger înainte de confirmare.';

  @override
  String get receiveWithdrawalNoBalance =>
      'Această cerere de retragere nu are sold disponibil.';

  @override
  String get receiveLightningWithdrawal => 'Retragere Lightning';

  @override
  String get receiveWithdrawalLinkAlreadyUsed =>
      'Acest link de retragere a fost deja folosit.';

  @override
  String get receiveWithdrawalLinkExpired =>
      'Acest link de retragere a expirat.';

  @override
  String get receiveWithdrawalServiceUnreachable =>
      'Serviciul de retragere nu a putut fi accesat. Verifică conexiunea și încearcă din nou.';

  @override
  String get receiveNoQrCodeFoundInImage =>
      'Nu s-a găsit niciun cod QR în imagine.';

  @override
  String get receiveCameraUnavailable => 'Camera nu este disponibilă';

  @override
  String get receiveProcessing => 'Se procesează...';

  @override
  String get receiveGallery => 'Galerie';

  @override
  String get walletsSpendingAccountSection => 'Cont de cheltuieli';

  @override
  String get walletsHardwareWalletsSection => 'Portofele hardware';

  @override
  String get walletsWatchAnAddressSection => 'Urmărește o adresă';

  @override
  String get walletsBank => 'Bancă';

  @override
  String get walletsBankConnectionsComingSoon =>
      'Conexiuni bancare. În curând.';

  @override
  String get walletsExchange => 'Exchange';

  @override
  String get walletsExchangeImportComingSoon =>
      'Import din exchange. În curând.';

  @override
  String get walletsWalletConnect => 'WalletConnect';

  @override
  String get walletsWalletConnectComingSoon => 'WalletConnect. În curând.';

  @override
  String get walletsNostrWalletConnect => 'Nostr Wallet Connect';

  @override
  String get walletsNostrWalletConnectComingSoon =>
      'Nostr Wallet Connect. În curând.';

  @override
  String get walletsSoon => 'Curând';

  @override
  String walletsCouldntConnectToDevice(String device) {
    return 'Nu ne-am putut conecta la $device.';
  }

  @override
  String get walletsConnectionFailed => 'Conexiune eșuată';

  @override
  String get walletsAuthenticationFailed => 'Autentificare eșuată';

  @override
  String get walletsJadeUnlockExportXpub =>
      'Deblochează Jade și mergi la Options > Wallet > Export Xpub.';

  @override
  String get walletsUsingQrPinUnlockJade =>
      'Folosești PIN prin QR? Deblochează mai întâi Jade aici';

  @override
  String get walletsJadeQrAppearScan =>
      'Pe ecranul Jade va apărea un cod QR. Atinge mai jos pentru a-l scana.';

  @override
  String walletsNavigateExportXpubQr(String device) {
    return 'Pe $device, mergi la Export Xpub și afișează codul QR.';
  }

  @override
  String get walletsTapToScanQrFromDevice =>
      'Atinge mai jos pentru a scana codul QR de pe dispozitiv.';

  @override
  String get walletsTurnOnJadeBluetoothEnabled =>
      'Pornește Jade și asigură-te că Bluetooth este activat.';

  @override
  String get walletsTapConnectEnterPinJade =>
      'Atinge mai jos pentru a te conecta. Introdu PIN-ul când ți se cere pe Jade.';

  @override
  String get walletsCloseLedgerLiveCompletely =>
      'Închide complet Ledger Live pe computer și pe telefon.';

  @override
  String get walletsTurnOnUnlockLedger =>
      'Pornește și deblochează dispozitivul Ledger.';

  @override
  String get walletsAdvanced => 'Avansat';

  @override
  String get walletsAddressType => 'Tip de adresă';

  @override
  String get walletsAddressTypeHelper =>
      'Majoritatea portofelelor moderne folosesc Native SegWit. Schimbă doar dacă îți cere dispozitivul.';

  @override
  String get walletsDerivationPath => 'Cale de derivare';

  @override
  String get walletsUsingCustomPathWarning =>
      'Folosești o cale personalizată. Asigură-te că se potrivește cu portofelul hardware.';

  @override
  String get walletsConnect => 'Conectează';

  @override
  String get walletsImportXpubExplainer =>
      'Conectează dispozitivul pentru a-i importa cheia publică. Kute poate afișa solduri și primi fonduri, iar cheile rămân pe dispozitiv.';

  @override
  String get walletsInvalidKeyHint =>
      'Aceasta nu pare încă o cheie publică validă';

  @override
  String get walletsInvalidAddressHint =>
      'Aceasta nu pare încă o adresă Bitcoin validă';

  @override
  String get walletsOtherWaysToImport => 'Alte moduri de import';

  @override
  String get walletsFixTurnOnJadeUnlockPin =>
      'Pornește Jade și deblochează-l cu PIN-ul.';

  @override
  String get walletsFixBluetoothOnBothDevices =>
      'Asigură-te că Bluetooth este pornit pe ambele dispozitive.';

  @override
  String get walletsFixKeepJadeClose => 'Ține Jade aproape de telefon.';

  @override
  String get walletsFixCloseLedgerLive =>
      'Închide Ledger Live pe computer și pe telefon.';

  @override
  String get walletsFixUnlockLedgerOpenBitcoinApp =>
      'Deblochează Ledger și deschide aplicația Bitcoin.';

  @override
  String get walletsTryAgain => 'Încearcă din nou';

  @override
  String get walletsSupportedModels => 'Modele compatibile';

  @override
  String walletsExportWalletToFile(String device) {
    return 'Pe $device, exportă portofelul într-un fișier (card SD sau memorie).';
  }

  @override
  String get walletsTapToImportFile =>
      'Atinge mai jos pentru a importa fișierul.';

  @override
  String get walletsTrackedAddress => 'Adresă urmărită';

  @override
  String get walletsNoRecoveryPhraseStored =>
      'Nu există frază de recuperare salvată pentru acest portofel.';

  @override
  String get walletsNoAddressStored =>
      'Nu există adresă salvată pentru acest portofel.';

  @override
  String get walletsSafeToShareViewOnly =>
      'Poate fi distribuit în siguranță. Oricine îl are poate vedea soldul și istoricul acestui portofel, dar nu poate cheltui.';

  @override
  String get walletsNoXpubStored =>
      'Nu există xpub salvat pentru acest portofel.';

  @override
  String get walletsXpubSafeToShare =>
      'Poate fi distribuit în siguranță aplicațiilor doar de vizualizare. Nu permite cheltuirea.';

  @override
  String get accountName => 'Numele contului';

  @override
  String get walletsCheckingYourDevice => 'Se verifică dispozitivul…';

  @override
  String get walletsNotAvailableOnDevice => 'Indisponibil pe acest dispozitiv.';

  @override
  String get walletsNoRecoveryPhraseToManage =>
      'Nu există frază de recuperare de gestionat.';

  @override
  String get walletsWriteDown12WordsInstead =>
      'Vei nota în schimb o frază de recuperare de 12 cuvinte.';

  @override
  String get walletsShown12WordsWarning =>
      'Vei vedea o frază de recuperare de 12 cuvinte. Oricine o are poate accesa portofelul. Noteaz-o într-un loc sigur.';

  @override
  String walletsShareCodeEarnDescription(String rate) {
    return 'Distribuie codul și câștigă până la $rate din ce câștigă Kute de la prietenii invitați.';
  }

  @override
  String get walletsShareCodeEarnDescriptionNoRate =>
      'Distribuie codul și câștigă o parte din ce câștigă Kute de la prietenii invitați.';

  @override
  String walletsShareTextWithLink(String link, String discount) {
    return 'Folosesc Kute. Intră cu linkul meu și primești $discount reducere la comisioanele Kute: $link';
  }

  @override
  String walletsShareTextWithLinkNoDiscount(String link) {
    return 'Folosesc Kute. Intră cu linkul meu: $link';
  }

  @override
  String walletsShareTextWithCodeNoDiscount(String code) {
    return 'Folosesc Kute. Intră cu codul meu $code.';
  }

  @override
  String walletsShareTextWithCode(String code, String discount) {
    return 'Folosesc Kute. Intră cu codul meu $code și primești $discount reducere la comisioanele Kute.';
  }

  @override
  String walletsConfirmFriendInvite(String discount) {
    return 'Confirmă invitația prietenului ca să primești $discount reducere la comisioanele Kute.';
  }

  @override
  String get walletsConfirmFriendInviteNoDiscount =>
      'Confirmă invitația prietenului.';

  @override
  String walletsEnterFriendCodeDescription(String discount) {
    return 'Dacă te-a invitat un prieten, introdu codul lui ca să primești $discount reducere la comisioanele Kute.';
  }

  @override
  String get walletsEnterFriendCodeDescriptionNoDiscount =>
      'Dacă te-a invitat un prieten, introdu codul lui.';

  @override
  String get accountInviteFriendsEarnShare =>
      'Invită prieteni și câștigă o parte din ce câștigă Kute de la ei.';

  @override
  String get accountCouldntLoadEarnData =>
      'Datele despre câștiguri nu au putut fi încărcate';

  @override
  String get accountTryAgain => 'Încearcă din nou';

  @override
  String get accountCopyLink => 'Copiază linkul';

  @override
  String get accountLinkCopied => 'Link copiat';

  @override
  String get accountCodeCopied => 'Cod copiat';

  @override
  String accountShareTextWithLink(String link, String discount) {
    return 'Folosesc Kute. Intră cu linkul meu și primești $discount reducere la comisioanele Kute: $link';
  }

  @override
  String accountShareTextWithCode(String code, String discount) {
    return 'Folosesc Kute. Intră cu codul meu $code și primești $discount reducere la comisioanele Kute.';
  }

  @override
  String get accountPendingPayout => 'Plată în așteptare';

  @override
  String get accountPaidToDate => 'Plătit până acum';

  @override
  String get accountEarnings => 'Câștiguri';

  @override
  String get accountNotEnoughDataYet => 'Încă nu sunt suficiente date';

  @override
  String accountDaysAbbrev(int days) {
    return '$days z';
  }

  @override
  String accountRuleEarningsStep(String rate, int count) {
    return '$rate la $count prieteni';
  }

  @override
  String accountRuleFriendDiscount(String discount) {
    return 'Prietenii primesc $discount reducere la comisioanele Kute cât timp sunt cu tine.';
  }

  @override
  String referralHeroTitle(String rate) {
    return 'Câștigă $rate din comisioanele prietenilor tăi';
  }

  @override
  String referralHeroLine(String discount) {
    return 'Ei primesc $discount reducere la comisioanele Kute';
  }

  @override
  String get referralShareInvite => 'Distribuie invitația';

  @override
  String get referralFriendsJoined => 'Prieteni înscriși';

  @override
  String get referralYourRate => 'Procentul tău';

  @override
  String get referralTopRate => 'Ai procentul maxim';

  @override
  String referralTierFriends(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de prieteni',
      few: '$count prieteni',
      one: '1 prieten',
    );
    return '$_temp0';
  }

  @override
  String get referralStepShare => 'Distribuie linkul tău';

  @override
  String get referralStepShareLine =>
      'Trimite-le prietenilor linkul sau codul tău.';

  @override
  String get referralStepJoin => 'Se înscriu și tranzacționează';

  @override
  String referralStepEarn(String rate) {
    return 'Câștigi $rate din comisioanele lor';
  }

  @override
  String get accountPayments => 'Plăți';

  @override
  String get accountYourFriends => 'Prietenii tăi';

  @override
  String accountUserNumber(int number) {
    return 'Utilizator #$number';
  }

  @override
  String get accountGotAFriendsCode => 'Ai codul unui prieten?';

  @override
  String accountEnterFriendCode(String discount) {
    return 'Introdu-l ca prietenul tău să primească creditul și tu $discount reducere la comisioanele Kute.';
  }

  @override
  String get accountEnterFriendCodeNoDiscount =>
      'Introdu-l ca prietenul tău să primească creditul.';

  @override
  String get accountCodeHint => 'COD';

  @override
  String get accountApplyCode => 'Aplică codul';

  @override
  String accountCodeApplied(String discount) {
    return 'Cod aplicat. Acum ai $discount reducere la comisioanele Kute.';
  }

  @override
  String get accountCodeAppliedNoDiscount => 'Cod aplicat.';

  @override
  String get accountCodeDoesntExist => 'Acest cod nu există.';

  @override
  String get accountFriendCodeAlreadySet => 'Ai deja setat codul unui prieten.';

  @override
  String get accountCodeEntryClosed =>
      'Codul nu mai poate fi introdus după 7 zile.';

  @override
  String get accountCantUseOwnCode => 'Nu-ți poți folosi propriul cod.';

  @override
  String get accountSomethingWentWrong => 'Ceva nu a mers. Încearcă din nou.';

  @override
  String get accountFollowSystemTheme => 'Urmează tema sistemului';

  @override
  String get accountThemeMatchesDevice => 'Tema se potrivește cu dispozitivul';

  @override
  String get accountPreparingExport => 'Se pregătește exportul...';

  @override
  String accountLoadingWallet(String walletName) {
    return 'Se încarcă $walletName...';
  }

  @override
  String accountWalletNumber(int number) {
    return 'Portofel $number';
  }

  @override
  String get accountSats => 'Sats';

  @override
  String accountCouldntReachNode(String input) {
    return '$input nu a putut fi accesat. Verifică hostul și portul sau alege un server presetat.';
  }

  @override
  String get accountWallet => 'Portofel';

  @override
  String get accountHardwareWallets => 'Portofele hardware';

  @override
  String get accountWatchOnly => 'Doar vizualizare';

  @override
  String get accountOpenPositions => 'Poziții deschise';

  @override
  String get accountSpendableBalance => 'Sold disponibil';

  @override
  String get betCouldNotLoadTopic =>
      'Subiectul nu a putut fi încărcat. Trage în jos pentru a reîncerca.';

  @override
  String get betNoOpenMarketsInTopic =>
      'Nicio piață deschisă pe acest subiect acum.';

  @override
  String betMinimumBetIs(String amount) {
    return 'Minimul este $amount.';
  }

  @override
  String get betOrderTypeSpot => 'Spot';

  @override
  String get betOrderTypeLimit => 'Limită';

  @override
  String get betLimitPrice => 'Preț limită';

  @override
  String betMarketPrice(String price) {
    return 'Piață $price';
  }

  @override
  String get betLimitRestsOnBook =>
      'Se poate executa imediat la prețul tău sau mai bun. Unitățile neexecutate rămân în Ordine deschise până sunt executate sau anulate.';

  @override
  String betPlaceLimitCta(String price, String amount) {
    return 'Plasează $amount limită la $price';
  }

  @override
  String betPredictSide(String side, String amount) {
    return 'Plasează $amount pe $side';
  }

  @override
  String betPredictAmount(String amount) {
    return 'Plasează $amount';
  }

  @override
  String get betPredictionPlaced => 'Predicție plasată';

  @override
  String get betCouldNotPlacePrediction => 'Predicția nu a putut fi plasată';

  @override
  String get betFundsSafeRetryOrClose =>
      'Fondurile tale sunt în siguranță. Reîncearcă sau închide. Nimic nu e blocat.';

  @override
  String get betPlacingOrder => 'Se plasează ordinul';

  @override
  String get betSendingBitcoin => 'Se trimite bitcoin';

  @override
  String get betContactingPolymarket => 'Se contactează Polymarket';

  @override
  String get betSwitchToSpendingWallet => 'Treci la portofelul de cheltuieli';

  @override
  String get betAddSpendingWallet => 'Adaugă un portofel de cheltuieli';

  @override
  String get betSigningOnlyCantPlaceOrders =>
      'Predicțiile se plasează din portofelul de cheltuieli. Contul curent este doar pentru semnare și nu poate plasa ordine.';

  @override
  String get betNeedSpendingWallet =>
      'Ai nevoie de un portofel de cheltuieli ca să plasezi predicții. Conturile hardware, doar de vizualizare și urmărite nu pot semna ordine.';

  @override
  String get betSwitchWallet => 'Schimbă portofelul';

  @override
  String get betCreateSpendingWallet => 'Creează portofel de cheltuieli';

  @override
  String betYesPrice(String price) {
    return 'Da $price';
  }

  @override
  String betNoPrice(String price) {
    return 'Nu $price';
  }

  @override
  String get betPlacingOrderEllipsis => 'Se plasează ordinul...';

  @override
  String get betCurrentValue => 'Valoare curentă';

  @override
  String betPercentChance(String percent) {
    return '$percent% șanse';
  }

  @override
  String get betShares => 'Unități';

  @override
  String get betInvested => 'Investit';

  @override
  String betEndsDate(String date) {
    return 'Se încheie $date';
  }

  @override
  String get betNoHistoryYet => 'Încă nu există istoric';

  @override
  String get betClosingConditions => 'Condiții de închidere';

  @override
  String get betMarketCategory => 'Piață';

  @override
  String get betLiveUpper => 'LIVE';

  @override
  String get betVersus => 'vs';

  @override
  String get betEndsIn => 'Se încheie în';

  @override
  String get betYesChance => 'Șanse Da';

  @override
  String get betAwaitingLiquidity => 'Încă nu e deschisă';

  @override
  String get betNoPricesYet => 'Încă nu sunt prețuri';

  @override
  String get betTapMarketToPredict => 'Atinge o piață ca să faci o predicție';

  @override
  String get betMarketsSuffix => 'piețe';

  @override
  String get betNo => 'Nu';

  @override
  String get betDraw => 'Egal';

  @override
  String get bet24hVolume => 'Volum 24h';

  @override
  String get betTotalVolume => 'Volum total';

  @override
  String get betLiquidity => 'Lichiditate';

  @override
  String get betMarketInfo => 'Info piață';

  @override
  String get betLivestream => 'Transmisiune live';

  @override
  String get betAbout => 'Despre';

  @override
  String get betResolution => 'Rezoluție';

  @override
  String get betMarketCreated => 'Piață creată';

  @override
  String get betTradingIsOpen => 'Tranzacționarea e deschisă';

  @override
  String get betTradingActive => 'Tranzacționare activă';

  @override
  String get betBuyAndSellShares => 'Cumpără și vinde unități';

  @override
  String get betMarketCloses => 'Piața se închide';

  @override
  String get betDateTbd => 'Dată de stabilit';

  @override
  String get betWinnersPaid => 'Câștigătorii primesc \$1.00 per unitate';

  @override
  String get betGroupMoneyline => 'Câștigător';

  @override
  String get betGroupSpread => 'Handicap';

  @override
  String get betGroupTotals => 'Peste/Sub';

  @override
  String get betGroupProps => 'Alte predicții';

  @override
  String get betGroupOther => 'Altele';

  @override
  String betLimitSellPlaced(String price) {
    return 'Vânzare limită trimisă la $price. Urmărește unitățile neexecutate în Ordine deschise.';
  }

  @override
  String get betPositionSold => 'Poziție vândută';

  @override
  String get betCouldNotSell => 'Nu s-a putut vinde';

  @override
  String get betSharesSafeRetryOrClose =>
      'Unitățile tale sunt în siguranță. Reîncearcă sau închide. Nimic nu e blocat.';

  @override
  String get betSellAt => 'Vinde la';

  @override
  String betSharesCount(String count) {
    return '$count unități';
  }

  @override
  String betAvgNowPrice(String avg, String now) {
    return 'Medie $avg  ·  Acum $now';
  }

  @override
  String get betSellingEllipsis => 'Se vinde...';

  @override
  String betPlaceLimitAtPrice(String price) {
    return 'Vinde la $price · limită';
  }

  @override
  String get betPlaceLimit => 'Setează un preț limită';

  @override
  String get sellNow => 'Vinde acum';

  @override
  String get betPositionCleared => 'Poziție închisă';

  @override
  String get predictDustSellError =>
      'Nimeni nu mai cumpără acest rezultat. Se tranzacționează practic la \$0, deci aceste unități nu pot fi vândute. După rezolvarea pieței poți închide poziția.';

  @override
  String get betAlreadyClaimedRefreshing => 'Deja revendicat. Se actualizează…';

  @override
  String get betClaimNothingHeld =>
      'Deja vândută sau revendicată. Nu a mai rămas nimic de revendicat la această predicție.';

  @override
  String betClaimResultRecording(String amount) {
    return 'Polymarket încă înregistrează acest rezultat. Cei $amount vor fi gata de revendicat în câteva minute.';
  }

  @override
  String get betNoPayout => 'Fără plată';

  @override
  String betClaimAmount(String amount) {
    return 'Revendică $amount';
  }

  @override
  String get betClearPosition => 'Închide poziția';

  @override
  String get betOpenOrders => 'Ordine deschise';

  @override
  String get betLoadingEllipsis => 'Se încarcă…';

  @override
  String get betNoRestingOrders =>
      'Niciun ordin în așteptare.\nOrdinele limită plasate apar aici.';

  @override
  String get betCouldNotCancel => 'Nu s-a putut anula. Încearcă din nou.';

  @override
  String get betBuyUpper => 'CUMPĂRĂ';

  @override
  String get betSellUpper => 'VINDE';

  @override
  String get betOrder => 'Ordin';

  @override
  String get betLimitPending => 'Limită · în așteptare';

  @override
  String betExecutesAt(String price) {
    return 'Se execută la $price';
  }

  @override
  String betBuysWhenPriceDrops(String price) {
    return 'Cumpără când prețul scade la $price';
  }

  @override
  String betBuysWhenPriceReaches(String price) {
    return 'Cumpără când prețul ajunge la $price';
  }

  @override
  String betSellsWhenPriceRises(String price) {
    return 'Vinde când prețul crește la $price';
  }

  @override
  String betSellsWhenPriceReaches(String price) {
    return 'Vinde când prețul ajunge la $price';
  }

  @override
  String betBuySharesCost(String count, String cost) {
    return 'Cumpără $count unități · $cost';
  }

  @override
  String betSellSharesCost(String count, String cost) {
    return 'Vinde $count unități · $cost';
  }

  @override
  String betPercentFilled(String percent) {
    return '$percent% executat, potrivit parțial';
  }

  @override
  String get betRestingBuyNote =>
      'Așteaptă în registrul de ordine. Nu apare în poziții până nu se execută.';

  @override
  String get betRestingSellNote =>
      'Așteaptă în registrul de ordine. Unitățile rămân blocate până se execută.';

  @override
  String get betRoutingToBitcoinWallet => 'Se trimite în portofelul Bitcoin…';

  @override
  String betEndsCountdown(String time) {
    return 'SE ÎNCHEIE $time';
  }

  @override
  String get depositToPickerTitle => 'Depune în';

  @override
  String get depositPickHowYouWantToPay => 'Alege cum vrei să plătești.';

  @override
  String get homeNavConversionStarted => 'Conversie începută';

  @override
  String get sendBitcoinLightningOrSparkAddressHint =>
      'Adresă Bitcoin, Lightning sau Spark';

  @override
  String get sendAutoSwapFromBitcoin => 'Din Bitcoin-ul tău';

  @override
  String get sendAddressNotIdentified => 'Adresă neidentificată';

  @override
  String get sendChooseANetworkFromTheSheetToContinue =>
      'Alege o rețea din listă pentru a continua';

  @override
  String get sendOtherCrypto => 'Alte criptomonede';

  @override
  String sendFeeTimeTotal(String time, String total) {
    return '$time  ·  ₿$total';
  }

  @override
  String get sendWhereShouldTheMoneyLand => 'Unde să ajungă banii?';

  @override
  String get sendWalletChangedMidPrepare =>
      'Portofelul s-a schimbat în timpul pregătirii. Atinge Încearcă din nou pentru a reface tranzacția cu portofelul curent.';

  @override
  String get sendAmountBelowNetworkMinimumOnChain =>
      'Suma este sub minimul rețelei pentru o tranzacție on-chain. Încearcă o sumă mai mare sau un comision mai mic.';

  @override
  String get sendNotEnoughBalanceCoverFee =>
      'Sold insuficient pentru sumă plus comisionul de rețea. Micșorează suma sau atinge 100% ca să trimiți tot.';

  @override
  String get sendFeeChangedTryAgain =>
      'Comisionul de rețea s-a schimbat de la verificare. Nu a ieșit nimic din portofel. Încearcă din nou ca să vezi noua sumă.';

  @override
  String get sendTheDestinationAddressIsInvalid =>
      'Adresa de destinație este invalidă.';

  @override
  String get sendWalletCantSignLightningDestinationPicker =>
      'Acest portofel trimite Bitcoin on-chain. Treci la portofelul de cheltuieli ca să plătești prin Lightning.';

  @override
  String get sendFromPickerTitle => 'Trimite din';

  @override
  String get sendHowMuchBitcoin => 'Cât Bitcoin?';

  @override
  String get sendHowMuch => 'Cât?';

  @override
  String get sendWhereShouldItLand => 'Unde să ajungă?';

  @override
  String get sendReview => 'Verifică';

  @override
  String get sendConfirmTheDetails => 'Confirmă detaliile.';

  @override
  String get sendSign => 'Semnează';

  @override
  String get sendSignTheTransactionOnYourDevice =>
      'Semnează tranzacția pe dispozitiv.';

  @override
  String get sendCalculatingEllipsis => 'Se calculează…';

  @override
  String sendLiveQuoteProvider(String provider) {
    return 'Ofertă live · $provider';
  }

  @override
  String sendLiveQuoteProviderWithFee(String provider, String fee) {
    return 'Ofertă live · $provider · comision $fee';
  }

  @override
  String sendAvailableBalanceSubtitle(String balance) {
    return 'Disponibil · $balance';
  }

  @override
  String get sendEstimatedTime => 'Timp estimat';

  @override
  String get sendNetworkSpeed => 'Viteza rețelei';

  @override
  String sendNeedHaveBalance(String needed, String available) {
    return 'Necesar ₿$needed · ai ₿$available';
  }

  @override
  String get sendAmountTooSmallForOnChainSend =>
      'Suma e prea mică pentru o trimitere on-chain. Mărește suma.';

  @override
  String get sendAmountBelowNetworkMinimum =>
      'Suma este sub minimul rețelei. Mărește suma.';

  @override
  String get sendDestinationAddressIsInvalid =>
      'Adresa de destinație este invalidă.';

  @override
  String sendFeeSatsWithFiat(String sats, String fiat) {
    return '$sats sats · $fiat';
  }

  @override
  String get sendRoutingFee => 'Comision de rutare';

  @override
  String get sendPaymentRequestOnlySupportsLightning =>
      'Această cerere de plată acceptă doar Lightning. Treci la un portofel compatibil Lightning ca să plătești.';

  @override
  String get sendPasteBitcoinAddress => 'Lipește adresa Bitcoin';

  @override
  String get sendPasteAddressOrLightning => 'Lipește adresa sau @lightning';

  @override
  String get sendWalletCantSignLightningOtherNetwork =>
      'Acest portofel trimite Bitcoin on-chain. Treci la portofelul de cheltuieli ca să plătești prin Lightning.';

  @override
  String get sendSendingEllipsis => 'Se trimite…';

  @override
  String get sendFundsLeaveYourWalletImmediately =>
      'Fondurile ies imediat din portofel';

  @override
  String get sendBuildingUnsignedTransaction =>
      'Se construiește tranzacția nesemnată…';

  @override
  String get sendCouldntPrepareTheTransaction =>
      'Tranzacția nu a putut fi pregătită';

  @override
  String get sendUnknownError => 'Eroare necunoscută';

  @override
  String get sendSendFailed => 'Trimitere eșuată';

  @override
  String get sendReadyToSend => 'Gata de trimis';

  @override
  String get sendSteps => 'Pași';

  @override
  String get sendProgress => 'Progres';

  @override
  String get sendDontCloseTheAppWhileThisFinishes =>
      'Nu închide aplicația până se termină.';

  @override
  String get activityTracked => 'Urmărit';

  @override
  String get activitySignerDevices => 'Dispozitive de semnare';

  @override
  String get activityNoAccountsMatchAction =>
      'Niciun cont nu corespunde acestei acțiuni.';

  @override
  String get activityUtxos => 'Monede';

  @override
  String get activityBitcoinWaiting => 'Bitcoin în așteptare';

  @override
  String get activityTapToAddToWallet => 'Atinge pentru a adăuga în portofel';

  @override
  String get activityDepositWaiting => 'Depunere în așteptare';

  @override
  String get activityTapToAddToBalance => 'Atinge pentru a o adăuga în sold';

  @override
  String get activityAddingToBalance => 'Se adaugă în sold…';

  @override
  String depositStatusConfirming(String current) {
    return 'Se confirmă · $current din 3';
  }

  @override
  String get depositStatusWaitingFee => 'Așteaptă un comision mai mic';

  @override
  String get depositStatusFailed => 'Nu a putut fi adăugată încă';

  @override
  String get depositAutoAfterConfirmations =>
      'Se adaugă automat, adesea în câteva minute și cel târziu după 3 confirmări. De la prima confirmare îl poți revendica mai devreme, contra unei taxe.';

  @override
  String get activityClaimNowAvailable => 'Poate fi revendicat acum';

  @override
  String get depositReasonFeeHigh =>
      'Comisionul pentru adăugare este acum neobișnuit de mare. Se adaugă automat imediat ce scade, sau îl poți revendica acum.';

  @override
  String get depositReasonFailed =>
      'Nu a putut fi adăugată încă. Încearcă din nou.';

  @override
  String depositClaimNowFee(String fee) {
    return 'Revendică acum · comision $fee';
  }

  @override
  String get depositFeeToClaimNow => 'Comision pentru revendicare acum';

  @override
  String get depositWaitForLowerFee => 'Așteaptă un comision mai mic';

  @override
  String depositHomeWaiting(String amount) {
    return '$amount așteaptă să fie adăugat în sold';
  }

  @override
  String stepUpReasonClaimDeposit(String fee) {
    return 'Confirmă un comision de până la $fee';
  }

  @override
  String get depositClaimFailedTitle => 'Nu am putut adăuga bitcoinul tău';

  @override
  String get activityAddToWallet => 'Adaugă în portofel';

  @override
  String get activityArriving => 'Pe drum';

  @override
  String activityConfirmationsOfThree(String current) {
    return '$current din 3 confirmări';
  }

  @override
  String activityReadyAfterConfirmations(String current) {
    return '$current din 3 confirmări. Bitcoinul poate fi folosit de la a treia, adesea mai devreme.';
  }

  @override
  String get activityFeeLimit => 'Limită comision';

  @override
  String activityUpToAmount(String amount) {
    return 'Până la $amount';
  }

  @override
  String get activityFeeQuotedWhenAdded => 'Calculat când îl adaugi';

  @override
  String get activityBitcoinAdded => 'Bitcoin adăugat în portofel';

  @override
  String get activityBitcoinAddedPending =>
      'Poate dura câteva minute până apare în sold.';

  @override
  String depositAddFeeAboveLimit(String amount) {
    return 'Adăugarea acestui bitcoin necesită un comision de rețea de $amount, peste limita ta. Mărește limita din Avansat și încearcă din nou.';
  }

  @override
  String get receiveMoreOptions => 'Mai multe opțiuni';

  @override
  String get investingTrailingStop => 'Trailing stop';

  @override
  String get receiveCreateRequest => 'Creează cerere';

  @override
  String get receiveSendUsdcOnPolygonAutoConvert =>
      'Trimite USDC pe Polygon. Se convertește în bitcoin când ajunge.';

  @override
  String get receiveSendUsdcOnPolygon => 'Trimite USDC pe Polygon.';

  @override
  String get receiveBridgedUsdcAccepted =>
      'Este acceptat și USDC transferat prin bridge (USDC.e).';

  @override
  String get activityChangeOutput => 'Rest';

  @override
  String get activityNetworkFee => 'Comision de rețea';

  @override
  String get activityOtherOutputs => 'Altele';

  @override
  String get activityNeedsAttention => 'Necesită atenție';

  @override
  String get activityStatusCode => 'Cod de stare';

  @override
  String get activityNoLongerTracked => 'Nu mai este urmărit';

  @override
  String get activityLegacyOrderNote =>
      'Kute nu mai acceptă acest furnizor, deci comanda nu se mai actualizează. Detaliile arată ultima stare văzută de Kute.';

  @override
  String get activityTrackExchange => 'Urmărește acest schimb';

  @override
  String get activityViewOnBlockchain => 'Vezi pe blockchain';

  @override
  String get searchIdlePrompt => 'Caută tranzacții, Predicții și Investiții';

  @override
  String get searchInvestingMarket => 'Piață Investiții';

  @override
  String get searchCryptoMarkets => 'Piețe crypto';

  @override
  String get activitySender => 'Expeditor';

  @override
  String get depositAddFailed =>
      'Acest bitcoin nu a putut fi adăugat în portofel. Încearcă din nou.';

  @override
  String get receiveRequestFailed =>
      'Cererea de plată nu a putut fi creată. Încearcă din nou.';

  @override
  String get receiveDepositAddressFailed =>
      'Adresa de depunere nu a putut fi creată. Încearcă din nou.';

  @override
  String get receiveOtherCoinsSpendingOnly =>
      'Alte monede pot ajunge doar în portofelul de cheltuieli. Treci la el și încearcă din nou.';

  @override
  String get receiveCoinNetworkUnavailable =>
      'Această monedă și rețea nu sunt încă disponibile pentru depuneri. Alege alta.';

  @override
  String get activityStables => 'Stablecoinuri';

  @override
  String get activityBitcoinWallet => 'Portofel Bitcoin';

  @override
  String get activityNoBalancesYet => 'Încă nu ai solduri';

  @override
  String activityUtxoCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de monede',
      few: '$count monede',
      one: '1 monedă',
    );
    return '$_temp0';
  }

  @override
  String get activityLiveLine => 'linie live';

  @override
  String get activityToday => 'Azi';

  @override
  String get activityYesterday => 'Ieri';

  @override
  String activityRowBought(String name) {
    return 'Cumpărat · $name';
  }

  @override
  String activityRowSold(String name) {
    return 'Vândut · $name';
  }

  @override
  String activityRowWon(String name) {
    return 'Câștigat · $name';
  }

  @override
  String activityRowLost(String name) {
    return 'Pierdut · $name';
  }

  @override
  String activityRowPrediction(String name) {
    return 'Predicție · $name';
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
    return 'Redus · $coin';
  }

  @override
  String activityRowLiquidated(String coin) {
    return 'Lichidat · $coin';
  }

  @override
  String activityRowTo(String name) {
    return 'către $name';
  }

  @override
  String activityRowFrom(String name) {
    return 'din $name';
  }

  @override
  String get activityRowDeposit => 'Depunere';

  @override
  String get activityRowWithdraw => 'Retragere';

  @override
  String get activityNoTransactionsYet => 'Încă nu ai tranzacții';

  @override
  String get activityDollar => 'Dolar';

  @override
  String get activityBlock => 'Bloc';

  @override
  String get activityTxHash => 'Hash Tx';

  @override
  String get activityOnChain => 'On-chain';

  @override
  String get activityAwaitingDeposit => 'Se așteaptă depunerea';

  @override
  String get activityDepositReceived => 'Depunere primită';

  @override
  String get activityApproved => 'Aprobat';

  @override
  String get activityProcessingEllipsis => 'Se procesează…';

  @override
  String get usdAccountTab => 'Dolari';

  @override
  String activityFromAmount(String amount) {
    return 'din $amount';
  }

  @override
  String get activityUnclaimed => 'Nerevendicat';

  @override
  String activitySwapLegs(String from, String to) {
    return '$from → $to';
  }

  @override
  String get activityYourWallet => 'Portofelul tău';

  @override
  String get activityReference => 'Referință';

  @override
  String get activityDepositNetwork => 'Rețea de depunere';

  @override
  String get activityReceiveNetwork => 'Rețea de primire';

  @override
  String get activityWithdrawalAddress => 'Adresă de retragere';

  @override
  String get activityExchangeId => 'ID schimb';

  @override
  String get activityInvoicePaidByCashApp => 'Factură plătită prin Cash App';

  @override
  String get activityDeliveredTo => 'Livrat către';

  @override
  String get activityRefundAddress => 'Adresă de rambursare';

  @override
  String get predictionsCryptoMarkets => 'Piețe crypto';

  @override
  String get activitySettling => 'Se decontează';

  @override
  String get activitySettled => 'Decontat';

  @override
  String activityAmountProfit(String amount) {
    return 'Profit $amount';
  }

  @override
  String activityAmountLoss(String amount) {
    return 'Pierdere $amount';
  }

  @override
  String get activitySharesLowercase => 'unități';

  @override
  String get activityTrade => 'Tranzacție';

  @override
  String get activityOutcome => 'Rezultat';

  @override
  String get activityBacked => 'Susținut';

  @override
  String get activityProfit => 'Profit';

  @override
  String get activityLoss => 'Pierdere';

  @override
  String get activityValueThen => 'Valoarea atunci';

  @override
  String get activityChangeSince => 'Schimbare de atunci';

  @override
  String get activityNerdData => 'Date tehnice';

  @override
  String activityInputIndex(String index) {
    return 'Intrare #$index';
  }

  @override
  String activityOutputIndex(String index) {
    return 'Ieșire #$index';
  }

  @override
  String get activityOnChainDeposit => 'Depunere on-chain';

  @override
  String get predictOrderBookUnavailable =>
      'Registrul de ordine nu e disponibil';

  @override
  String predictTradeYes(String price) {
    return 'Da $price';
  }

  @override
  String predictTradeNo(String price) {
    return 'Nu $price';
  }

  @override
  String get predictInfoTab => 'Info';

  @override
  String get predictNewsTab => 'Știri';

  @override
  String get predictEndDate => 'Data de încheiere';

  @override
  String get predictTbd => 'De stabilit';

  @override
  String get predictPayoutPerShare => '\$1.00 / unitate';

  @override
  String get predictJustNow => 'chiar acum';

  @override
  String predictMinutesAgoShort(String minutes) {
    return 'acum $minutes min';
  }

  @override
  String predictHoursAgoShort(String hours) {
    return 'acum $hours h';
  }

  @override
  String predictDaysAgoShort(String days) {
    return 'acum $days z';
  }

  @override
  String get predictNoCommentsYet => 'Încă nu sunt comentarii';

  @override
  String get predictAnonymousUser => 'Anonim';

  @override
  String get betPlacedJustNow => 'plasat chiar acum';

  @override
  String betPlacedMinutesAgo(int minutes) {
    return 'plasat acum $minutes min';
  }

  @override
  String betPlacedHoursAgo(int hours) {
    return 'plasat acum $hours h';
  }

  @override
  String betPlacedDaysAgo(int days) {
    return 'plasat acum $days z';
  }

  @override
  String get polyChartBought => 'Cumpărat';

  @override
  String polyChartChangePast(String change, String span) {
    return '$change în ultimele $span';
  }

  @override
  String get betTbd => 'De stabilit';

  @override
  String get betClosed => 'Închis';

  @override
  String get betNow => 'Acum';

  @override
  String get homeNavPredictionsWalletNotReadyYet =>
      'Portofelul de Predicții nu e încă gata. Încearcă din nou în câteva momente.';

  @override
  String get homeNavPredictionsBalance => 'Sold Predicții';

  @override
  String get homeNavMasterFingerprint => 'Amprentă principală';

  @override
  String get homeNavPasteYourHardwareWalletFingerprint =>
      'Lipește amprenta de 8 caractere a portofelului hardware. O găsești în setările sau meniul de identitate al dispozitivului.';

  @override
  String get homeNavDerivationPath => 'Cale de derivare';

  @override
  String get homeNavEnter8HexCharacters => 'Introdu 8 caractere hex';

  @override
  String get homeNavMustBeExactly8HexCharacters =>
      'Trebuie să aibă exact 8 caractere hex (0-9, a-f)';

  @override
  String get homeNavBankAccount => 'Cont bancar';

  @override
  String get homeNavPredictionsUnavailableHere =>
      'Predicțiile nu sunt disponibile aici';

  @override
  String get hwScanningForDevices => 'Se caută dispozitive...';

  @override
  String get hwNoDevicesFound => 'Nu s-a găsit niciun dispozitiv';

  @override
  String hwDevicesFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de dispozitive găsite',
      few: '$count dispozitive găsite',
      one: '1 dispozitiv găsit',
    );
    return '$_temp0';
  }

  @override
  String hwLookingForDevices(String brand) {
    return 'Se caută dispozitive $brand...';
  }

  @override
  String hwNoBrandDevicesFound(String brand) {
    return 'Nu s-a găsit niciun dispozitiv $brand';
  }

  @override
  String get hwMakeSureJadeOn =>
      'Asigură-te că Jade este pornit și are Bluetooth activat.';

  @override
  String get hwMakeSureLedgerUnlocked =>
      'Asigură-te că Ledger este deblocat și are Bluetooth activat.';

  @override
  String get hwJadeDevice => 'Dispozitiv Jade';

  @override
  String get hwLedgerDevice => 'Dispozitiv Ledger';

  @override
  String get hwUsb => 'USB';

  @override
  String get qrModeAnimated => 'Animat';

  @override
  String get qrModeStatic => 'Static';

  @override
  String get qrSingleCode => 'Un singur cod QR';

  @override
  String qrDensityBytes(int bytes) {
    return 'Densitate: $bytes octeți';
  }

  @override
  String qrFrameCount(int count) {
    return '$count coduri QR';
  }

  @override
  String get milestones => 'Repere';

  @override
  String get milestoneFirstSatTitle => 'Primul tău sat';

  @override
  String get milestoneFirstSatSubtitle => 'Ai primit primul bitcoin.';

  @override
  String get milestoneHundredKSatsTitle => '100k sats';

  @override
  String get milestoneHundredKSatsSubtitle =>
      'Soldul tău a depășit 100.000 sats.';

  @override
  String get milestoneOneMSatsTitle => '1M sats';

  @override
  String get milestoneOneMSatsSubtitle =>
      'Soldul tău a depășit 1.000.000 sats.';

  @override
  String get milestoneFirstLightningTitle => 'Prima plată Lightning';

  @override
  String get milestoneFirstLightningSubtitle =>
      'Ai plătit prin Lightning pentru prima dată.';

  @override
  String get milestoneFirstSavingsDepositTitle => 'Prima depunere la economii';

  @override
  String get milestoneFirstSavingsDepositSubtitle =>
      'Ai făcut prima depunere la economii.';

  @override
  String get milestoneFirstPredictionTitle => 'Prima predicție';

  @override
  String get milestoneFirstPredictionSubtitle => 'Ai făcut prima predicție.';

  @override
  String get milestoneFirstWinTitle => 'Prima predicție câștigătoare';

  @override
  String get milestoneFirstWinSubtitle => 'Prima ta predicție a adus o plată.';

  @override
  String get accountYourCode => 'Codul tău';

  @override
  String get revealYourRecoveryPhrase => 'Arată fraza de recuperare';

  @override
  String get recoveryPhraseTitle => 'Frază de recuperare';

  @override
  String get writeTheseDown => 'Notează-le';

  @override
  String wordsInOrderWarning(int count) {
    return '$count cuvinte în ordine. Oricine le are controlează portofelul.';
  }

  @override
  String get iHaveWrittenDownMyRecoveryPhrase =>
      'Mi-am notat fraza de recuperare.';

  @override
  String get selectWallet => 'Alege portofelul';

  @override
  String get couldNotLoadRecoveryPhrase =>
      'Fraza de recuperare nu a putut fi încărcată.';

  @override
  String get settingsSupportAndFeedback => 'Suport și feedback';

  @override
  String get settingsRateTheApp => 'Evaluează aplicația';

  @override
  String get settingsLeaveAReview => 'Lasă o recenzie';

  @override
  String get getHelpFromKuteTeam => 'Primește ajutor de la echipa Kute';

  @override
  String get settingsUnlockWithFaceIdOrTouchId =>
      'Deblochează cu Face ID sau Touch ID';

  @override
  String get settingsShareUsageAnalytics => 'Trimite date de utilizare';

  @override
  String get settingsShareUsageAnalyticsSubtitle =>
      'Ajută la îmbunătățirea Kute cu date despre cum folosești aplicația';

  @override
  String get settingsPickLightOrDarkBelow =>
      'Alege mai jos luminos sau întunecat';

  @override
  String get settingsReferralProgram => 'Program de recomandare';

  @override
  String get hubReferrals => 'Recomandări';

  @override
  String get hubReferralsSubtitle => 'Invită prieteni';

  @override
  String get hubSupportSubtitle => 'Primește ajutor';

  @override
  String get hubSettingsSubtitle => 'Securitate și altele';

  @override
  String get settingsEarnAShareOfFees =>
      'Câștigă o parte din ce câștigă Kute de la prietenii tăi';

  @override
  String get settingsExportTransactions => 'Exportă tranzacțiile';

  @override
  String get settingsGeneratingReport => 'Se generează raportul';

  @override
  String get settingsDone => 'Gata';

  @override
  String get autoLock => 'Blocare automată';

  @override
  String get autoLockImmediately => 'Imediat';

  @override
  String get autoLockAfterOneMinute => 'După 1 minut';

  @override
  String get autoLockAfterFiveMinutes => 'După 5 minute';

  @override
  String get changePinEnterCurrent => 'Introdu PIN-ul actual';

  @override
  String get changePinCreateNew => 'Creează un PIN de 6 cifre';

  @override
  String get changePinConfirmNew => 'Confirmă PIN-ul de 6 cifre';

  @override
  String get settingsCustomElectrumNode => 'Server Bitcoin personalizat';

  @override
  String get maximumClaimFee => 'Comision maxim de revendicare';

  @override
  String get maximumClaimFeeExplanation =>
      'Setează cât poate costa cel mult această revendicare, în sats. Este o limită de comision, nu o viteză de confirmare. Dacă comisionul necesar e mai mare, revendicarea se oprește.';

  @override
  String get depositActionWalletChanged =>
      'Portofelul s-a schimbat. Redeschide depunerea pentru a continua.';

  @override
  String get depositActionBusy =>
      'Această depunere are deja o acțiune în curs.';

  @override
  String get depositActionWalletUnavailable =>
      'Portofelul nu este gata. Deblochează aplicația, așteaptă puțin și încearcă din nou.';

  @override
  String get depositActionInvalidDeposit =>
      'Această depunere nu a putut fi citită. Actualizează și încearcă din nou.';

  @override
  String get depositActionImmature =>
      'Această depunere încă așteaptă confirmări.';

  @override
  String get depositActionRefundInProgress =>
      'Această depunere are deja o rambursare în curs.';

  @override
  String get depositActionInvalidFee =>
      'Comisionul maxim de revendicare trebuie să fie peste zero și mai mic decât depunerea.';

  @override
  String get depositAlreadyReceived =>
      'Această depunere a fost deja primită. Se actualizează soldul.';

  @override
  String get depositNoLongerPending =>
      'Această depunere nu mai este în așteptare. Se actualizează starea.';

  @override
  String claimFeeLastQuote(String sats) {
    return 'Sugerat pe baza ultimei oferte de $sats sats, plus o marjă.';
  }

  @override
  String claimFeeQuoteExceedsDeposit(String sats) {
    return 'Ultima ofertă de revendicare a fost $sats sats, ceea ce ar consuma toată depunerea. Poți aștepta comisioane mai mici sau o poți rambursa.';
  }

  @override
  String get depositClaimStatusUnknown =>
      'Revendicarea ta poate să fi fost trimisă. Se verifică starea depunerii.';

  @override
  String get confirmationBitcoinSent => 'Bitcoin trimis';

  @override
  String confirmationSentToRecipient(String recipient) {
    return 'Către $recipient';
  }

  @override
  String get confirmationWalletBackedUp => 'Backup portofel făcut';

  @override
  String get confirmationPinUpdated => 'PIN actualizat';

  @override
  String get confirmationWalletRecovered => 'Portofel recuperat';

  @override
  String confirmationSentToWallet(String walletName) {
    return 'Trimis în $walletName';
  }

  @override
  String confirmationMovedToWallet(String walletName) {
    return 'Mutat în $walletName';
  }

  @override
  String confirmationSwappedToWallet(String walletName) {
    return 'Schimbat în $walletName';
  }

  @override
  String get confirmationOrderFilled => 'Ordin executat';

  @override
  String get confirmationWinningsClaimed => 'Câștiguri revendicate';

  @override
  String get guardQuoteRejected =>
      'Nu am putut verifica acest transfer, așa că nu s-a trimis nimic. Încearcă din nou.';

  @override
  String get guardAmountTooSmall =>
      'Acest transfer ar pierde prea mult în comisioane, așa că nu s-a trimis nimic. Încearcă o sumă mai mare.';

  @override
  String get guardQuoteExpired =>
      'Acest preț a expirat. Verifică suma actualizată și confirmă din nou.';

  @override
  String get guardDepositTermsRejected =>
      'Depunerile în Investiții nu sunt disponibile acum. Nu s-a trimis nimic.';

  @override
  String get guardWithdrawDestinationRejected =>
      'Această adresă de retragere nu a putut fi verificată, așa că nu s-a retras nimic.';

  @override
  String get investingAccountNotReady =>
      'Contul de Investiții nu este încă gata. Deschide o dată Investiții, apoi încearcă din nou.';

  @override
  String get invalidRecipientNothingSent =>
      'Adresa destinatarului este invalidă. Nu s-a trimis nimic.';

  @override
  String get walletSessionUnavailable =>
      'Nu am putut verifica portofelul acum, așa că nu s-a trimis nimic. Încearcă din nou în câteva momente.';

  @override
  String get ledgerErrorLocked =>
      'Ledger-ul este blocat. Deblochează-l și încearcă din nou.';

  @override
  String ledgerErrorOpenApp(String app) {
    return 'Deschide aplicația $app pe Ledger și încearcă din nou.';
  }

  @override
  String ledgerErrorInstallApp(String app) {
    return 'Instalează aplicația $app pe Ledger cu Ledger Live.';
  }

  @override
  String ledgerErrorUpdateApp(String app) {
    return 'Actualizează aplicația $app pe Ledger cu Ledger Live.';
  }

  @override
  String get ledgerErrorRejected =>
      'Ai respins cererea pe Ledger. Nu s-a trimis nimic.';

  @override
  String get ledgerErrorDataRejected =>
      'Ledger-ul a respins aceste date. Verifică tipul de adresă al portofelului sau setările aplicației pe Ledger.';

  @override
  String get ledgerErrorPayloadTooLarge =>
      'Această cerere este prea mare pentru Ledger.';

  @override
  String get ledgerErrorDisconnected =>
      'Ledger-ul s-a deconectat înainte de aprobare. Nu s-a trimis nimic.';

  @override
  String get ledgerErrorWrongDevice =>
      'Acest Ledger nu corespunde acestui cont.';

  @override
  String get ledgerErrorWrongSigner =>
      'Semnătura de pe Ledger nu corespunde acestui cont. Nu s-a trimis nimic.';

  @override
  String get ledgerErrorTimeout =>
      'Ledger-ul nu a răspuns la timp. Încearcă din nou.';

  @override
  String get ledgerErrorBusy =>
      'Ledger-ul încă procesează altă cerere. Finalizeaz-o mai întâi.';

  @override
  String get ledgerErrorPermission =>
      'Permite accesul Bluetooth pentru Kute în Setări ca să conectezi Ledger-ul.';

  @override
  String get ledgerErrorUnknown =>
      'Ceva nu a mers cu Ledger-ul. Încearcă din nou.';

  @override
  String ledgerErrorUnknownCode(String code) {
    return 'Ceva nu a mers cu Ledger-ul (cod $code). Încearcă din nou.';
  }

  @override
  String get ledgerTransportLabel => 'Conectează prin';

  @override
  String get ledgerMakeSureUnlockedUsb =>
      'Asigură-te că Ledger-ul este deblocat și conectat cu un cablu USB.';

  @override
  String get ledgerVenueIconsLabel =>
      'Funcționează cu Hyperliquid și Polymarket';

  @override
  String get ledgerConnectTitle => 'Conectează Ledger';

  @override
  String get ledgerTabBitcoin => 'Bitcoin';

  @override
  String get ledgerTabInvesting => 'Investiții';

  @override
  String get ledgerTabInvestingSemantics => 'Investiții, Hyperliquid';

  @override
  String get ledgerTabPredictions => 'Predicții';

  @override
  String get ledgerTabPredictionsSemantics => 'Predicții, Polymarket';

  @override
  String get ledgerEnableInvestingTitle =>
      'Folosește acest Ledger pentru Investiții';

  @override
  String get ledgerPartialLoad => 'Unele solduri nu s-au putut încărca';

  @override
  String get ledgerRetry => 'Reîncearcă';

  @override
  String get ledgerBalanceUnavailable => 'Indisponibil';

  @override
  String get ledgerInvestCta => 'Conectează Ledger ca să investești';

  @override
  String get ledgerSetupTurnOnCta => 'Activează Investiții';

  @override
  String get ledgerSetupTurnedOnTitle => 'Investiții activate';

  @override
  String get ledgerSetupBodyPlain =>
      'Ledger-ul poate deține și conturile de Investiții și Predicții. Confirmă o dată pe dispozitiv. După aceea, fiecare investiție și predicție are nevoie de aprobarea ta acolo.';

  @override
  String get ledgerSetupStepCheck => 'Verifică acest Ledger';

  @override
  String get ledgerSetupStepConfirm => 'Confirmă pe Ledger';

  @override
  String get ledgerEnableInvestingBodyPlain =>
      'Confirmă o dată pe Ledger ca să vezi aici Investiții și Predicții. Fiecare acțiune necesită în continuare aprobarea ta pe dispozitiv.';

  @override
  String get ledgerTurnOnInvestingFirst =>
      'Activează mai întâi Investiții pentru acest Ledger.';

  @override
  String get ledgerTransferSubtitlePlain =>
      'Mută bani între numerar și soldul de investiții.';

  @override
  String get ledgerTransferToInvesting => 'În soldul de investiții';

  @override
  String get ledgerTransferToCash => 'În numerar';

  @override
  String get ledgerHlCash => 'Numerar';

  @override
  String get ledgerHlInvestingBalance => 'Sold de investiții';

  @override
  String get ledgerActivityMergedShares => 'Unități combinate';

  @override
  String get ledgerActivitySplitShares => 'Unități împărțite';

  @override
  String get ledgerFeeFree => 'Gratuit';

  @override
  String get ledgerFeeRelayerNote =>
      'Relayerul Kute plătește comisionul rețelei Polygon. Nu se ia nimic din această sumă.';

  @override
  String get ledgerHowThisWorks => 'Cum funcționează';

  @override
  String get ledgerFundIntroLine =>
      'Aprobi de două ori pe Ledger. Fondurile sunt gata după confirmarea rețelei, de obicei în mai puțin de o oră.';

  @override
  String get ledgerPmFundIntroLine =>
      'Aprobi acum de două ori pe Ledger și încă o dată când ajunge bitcoinul.';

  @override
  String get ledgerWithdrawIntroLine =>
      'Confirmi adresa de primire și retragerea pe Ledger. Bitcoinul ajunge după confirmarea rețelei.';

  @override
  String get ledgerWithdrawExplainSteps =>
      'Confirmă pe Ledger adresa Bitcoin de primire și retragerea. Mutarea banilor din soldul de investiții poate necesita încă o confirmare.';

  @override
  String get ledgerFundArrivalPlain =>
      'Bitcoinul ajunge pe Ledger după confirmarea rețelei.';

  @override
  String get ledgerFundExplainCashSeparate =>
      'Banii ajung ca numerar în contul de Investiții. Mutarea lor în soldul de investiții este un pas separat.';

  @override
  String get ledgerArrivesAfterNetwork => 'Ajunge după confirmarea rețelei.';

  @override
  String get ledgerSubmitPendingPlain => 'Trimis. Încă îl confirmăm.';

  @override
  String get ledgerFundReviewProvider => 'Furnizor';

  @override
  String get ledgerPmFundGasTitlePlain =>
      'Comisioanele de rețea sunt acoperite';

  @override
  String get ledgerPmFundGasBodyPlain =>
      'Kute plătește comisionul de rețea pentru acest pas. Comisionul de conversie apare în ofertă înainte să aprobi.';

  @override
  String get ledgerPmFundSheetGasPlain =>
      'Kute plătește comisionul de rețea pentru acest pas.';

  @override
  String get ledgerPmWithdrawArrivalBodyPlain =>
      'Bitcoinul ajunge după confirmarea rețelei. Poate dura până la o oră.';

  @override
  String get ledgerWithdrawSentPlain =>
      'Trimis. Ajunge după confirmarea rețelei.';

  @override
  String ledgerFailureCodeDetail(String code) {
    return 'Cod Ledger $code';
  }

  @override
  String get ledgerAdvancedTitle => 'Avansat';

  @override
  String get ledgerActivityEmpty => 'Încă nu există activitate';

  @override
  String get ledgerSetupStepSave => 'Salvează contul';

  @override
  String get ledgerSetupCompareAddress =>
      'Compară această adresă cu cea de pe ecranul Ledger. Aprobă pe dispozitiv doar dacă se potrivesc.';

  @override
  String get ledgerSetupWhyBothApps =>
      'Verificările Bitcoin de dinainte și de după confirmă că același Ledger și aceeași frază de acces dețin ambele conturi.';

  @override
  String get ledgerFundBalanceLabel => 'Sold';

  @override
  String get ledgerPositionsTitle => 'Poziții';

  @override
  String get ledgerInvestingEmpty => 'Încă nu ai investiții';

  @override
  String get ledgerSideBuy => 'Cumpără';

  @override
  String get ledgerSideSell => 'Vinde';

  @override
  String ledgerOrderSummary(String side, String size, String price) {
    return '$side $size la $price';
  }

  @override
  String get ledgerClaimCta => 'Conectează Ledger ca să revendici';

  @override
  String get ledgerSellCta => 'Conectează Ledger ca să vinzi';

  @override
  String get ledgerPmLegacyReadOnly =>
      'Acest cont de Predicții nu este încă acceptat în Kute. Îl poți vedea aici, dar nu poți face acțiuni.';

  @override
  String get ledgerPmClaimable => 'Gata de revendicat';

  @override
  String get polyAwaitingResult => 'Încheiat · Rezultat în câteva minute';

  @override
  String get polyAwaitingWon => 'Ai câștigat';

  @override
  String get polyAwaitingLost => 'Încheiat · Pierdut';

  @override
  String get polyAwaitingResultSoon => 'Încheiat · Se așteaptă rezultatul';

  @override
  String get polyAwaitingWonSoon => 'Ai câștigat';

  @override
  String polyAwaitingResultInMinutes(int minutes) {
    return 'Încheiat · Rezultat în aproximativ $minutes min';
  }

  @override
  String polyAwaitingResultInHours(int hours) {
    return 'Încheiat · Rezultat în aproximativ $hours h';
  }

  @override
  String get polyAwaitingResultUnderMinute =>
      'Încheiat · Rezultat în mai puțin de un minut';

  @override
  String polyAwaitingWonInMinutes(int minutes) {
    return 'Ai câștigat · Gata de revendicat în aproximativ $minutes min';
  }

  @override
  String polyAwaitingWonInHours(int hours) {
    return 'Ai câștigat · Gata de revendicat în aproximativ $hours h';
  }

  @override
  String get polyAwaitingWonUnderMinute =>
      'Ai câștigat · Gata de revendicat în mai puțin de un minut';

  @override
  String get ledgerSetupTitle => 'Investește cu Ledger';

  @override
  String get ledgerSetupTryAgainCta => 'Încearcă din nou';

  @override
  String get ledgerSetupBitcoinOnlyCta => 'Doar Bitcoin';

  @override
  String get ledgerSetupStepConnecting => 'Se conectează la Ledger';

  @override
  String get ledgerSetupStepOpenBitcoinApp =>
      'Deschide aplicația Bitcoin pe Ledger';

  @override
  String get ledgerSetupStepCheckingAccount => 'Se verifică contul';

  @override
  String get ledgerSetupStepOpenEthereumApp =>
      'Deschide aplicația Ethereum pe Ledger';

  @override
  String get ledgerSetupStepApproveAddress =>
      'Verifică adresa pe Ledger și aprobă';

  @override
  String get ledgerSetupStepSaving => 'Se salvează';

  @override
  String get ledgerAppAuthReason =>
      'Confirmă că ești tu ca să aprobi cu Ledger';

  @override
  String get ledgerApprovalConnectTitle => 'Conectează Ledger-ul';

  @override
  String get ledgerApprovalConnectBody =>
      'Alege cum se conectează Ledger-ul la acest telefon.';

  @override
  String get ledgerApprovalBluetooth => 'Bluetooth';

  @override
  String get ledgerApprovalUsb => 'Cablu USB';

  @override
  String get ledgerApprovalScanningTitle => 'Se caută Ledger-ul';

  @override
  String get ledgerApprovalScanningBody =>
      'Pornește Ledger-ul, deblochează-l și ține-l aproape de telefon.';

  @override
  String get ledgerApprovalNoDevices => 'Încă nu s-a găsit niciun Ledger';

  @override
  String get ledgerApprovalScanAgain => 'Caută din nou';

  @override
  String get ledgerApprovalConnectingTitle => 'Se conectează';

  @override
  String get ledgerApprovalConnectingBody =>
      'Ține Ledger-ul deblocat și aproape.';

  @override
  String get ledgerUnlockStep => 'Deblochează Ledger-ul';

  @override
  String get ledgerUnlockStepBody =>
      'Introdu PIN-ul pe Ledger, apoi atinge Încearcă din nou.';

  @override
  String get ledgerOpenAppStep => 'Deschide aplicația Ethereum pe Ledger';

  @override
  String get ledgerOpenAppStepBody =>
      'Confirmă pe Ledger dacă îți cere să deschizi aplicația.';

  @override
  String get ledgerOpenAppRetryBody =>
      'Deschide aplicația Ethereum pe Ledger, apoi atinge Încearcă din nou.';

  @override
  String get ledgerInstallAppStep =>
      'Instalează aplicația Ethereum pe Ledger cu Ledger Live';

  @override
  String get ledgerUpdateAppStep =>
      'Actualizează aplicația Ethereum pe Ledger cu Ledger Live';

  @override
  String get ledgerAppStoreRetryBody => 'Când e gata, atinge Încearcă din nou.';

  @override
  String get ledgerCheckingAccountStep => 'Se verifică contul';

  @override
  String get ledgerCheckingAccountBody =>
      'Ne asigurăm că acest Ledger corespunde acestui cont.';

  @override
  String get ledgerReviewTitle => 'Verifică';

  @override
  String get ledgerReviewBody =>
      'Verifică detaliile. Nu se întâmplă nimic până nu aprobi pe Ledger.';

  @override
  String get ledgerReadableNote =>
      'Ledger-ul afișează aceste detalii. Verifică dacă se potrivesc înainte să aprobi.';

  @override
  String get ledgerOpaqueNote =>
      'Ledger-ul afișează un cod, nu detaliile. Verifică detaliile aici înainte să aprobi.';

  @override
  String get ledgerApproveStep => 'Aprobă pe Ledger';

  @override
  String get ledgerApproveStepBody =>
      'Verifică cererea pe Ledger și aprob-o acolo.';

  @override
  String get ledgerSubmittingStep => 'Se trimite';

  @override
  String get ledgerSubmittingBody =>
      'Ledger-ul a aprobat. Se trimite cererea acum.';

  @override
  String get ledgerPendingStatus => 'Trimis. Se așteaptă confirmarea.';

  @override
  String get ledgerPendingBody =>
      'Poți închide. Verificăm în continuare și nu trimitem niciodată de două ori.';

  @override
  String get ledgerCheckStatus => 'Verifică starea';

  @override
  String get ledgerApprovalFailedTitle => 'Nefinalizat';

  @override
  String get ledgerApproveAgain => 'Aprobă din nou';

  @override
  String get ledgerApprovalClose => 'Închide';

  @override
  String get ledgerRejectedAfterSignature =>
      'Ai respins o cerere pe Ledger. Verifică activitatea înainte să încerci din nou.';

  @override
  String get ledgerDisconnectedAfterSignature =>
      'Ledger-ul s-a deconectat după aprobare. Verifică activitatea înainte să încerci din nou.';

  @override
  String get ledgerErrorCheckActivity =>
      'Ceva nu a mers după ce Ledger-ul a aprobat. Verifică activitatea înainte să încerci din nou.';

  @override
  String get ledgerErrorAppAuthDeclined =>
      'Confirmă că ești tu ca să continui.';

  @override
  String get ledgerErrorActionBlocked =>
      'Această acțiune nu este încă disponibilă pentru conturile Ledger.';

  @override
  String get ledgerErrorGeoBlocked =>
      'Investițiile sunt restricționate în regiunea în care pare să fie conexiunea ta la internet. Dacă nu ești acolo, verifică setările VPN.';

  @override
  String get ledgerErrorTradingDisabled =>
      'Investiții este temporar indisponibil. Încearcă mai târziu.';

  @override
  String get ledgerErrorAccountUnsupported =>
      'Acest cont de Predicții nu este încă acceptat în Kute.';

  @override
  String get ledgerErrorDetailsChanged =>
      'Detaliile s-au schimbat. Verifică din nou înainte de aprobare.';

  @override
  String get ledgerErrorNonceRejected =>
      'Cererea a expirat înainte să fie acceptată. Aprobă din nou ca să reîncerci.';

  @override
  String get ledgerErrorVenueRejected =>
      'Cererea nu a fost acceptată. Nimic nu s-a schimbat în cont.';

  @override
  String get ledgerPriceUnavailable => 'Preț indisponibil';

  @override
  String ledgerAvailableAmount(String amount) {
    return 'Disponibil: $amount';
  }

  @override
  String get ledgerSummaryAction => 'Acțiune';

  @override
  String get ledgerSummaryAmount => 'Sumă';

  @override
  String get ledgerSummaryMarket => 'Piață';

  @override
  String get ledgerSummaryOutcome => 'Rezultat';

  @override
  String get ledgerSummaryShares => 'Unități';

  @override
  String get ledgerSummaryMinProceeds => 'Primești cel puțin';

  @override
  String get ledgerSummaryDestination => 'Destinație';

  @override
  String get ledgerSummaryFrom => 'De la';

  @override
  String get ledgerSummaryTo => 'Către';

  @override
  String get ledgerSummarySide => 'Direcție';

  @override
  String get ledgerSummarySize => 'Mărime';

  @override
  String get ledgerSummaryLeverage => 'Levier';

  @override
  String get ledgerSummaryPriceType => 'Preț';

  @override
  String get ledgerSummaryLimitPrice => 'Cel mai slab preț';

  @override
  String get ledgerSummaryFeeRate => 'Rată comision';

  @override
  String get ledgerSummaryBuilder => 'Beneficiarul comisionului';

  @override
  String get ledgerSellSlippageNote =>
      'Vinde acum la cel mai bun preț disponibil, cu cel mult 5% sub prețul bid curent.';

  @override
  String get ledgerSellTooSmall =>
      'Această sumă este prea mică pentru a fi vândută.';

  @override
  String get ledgerSold => 'Vândut';

  @override
  String get ledgerClaimTitle => 'Revendică câștigurile';

  @override
  String get ledgerClaimSubtitle => 'Fiecare revendicare se aprobă pe Ledger.';

  @override
  String get ledgerClaimOneAtATime =>
      'Revendicările se aprobă câte o piață pe rând.';

  @override
  String get ledgerClaimNotReady =>
      'Acest rezultat nu este încă final. Încearcă mai târziu.';

  @override
  String get ledgerClaimRowSubmitted => 'Trimis';

  @override
  String get ledgerClaimRowPending => 'În așteptare';

  @override
  String get ledgerClaimSubmitted =>
      'Revendicare trimisă. Fondurile ajung după confirmarea rețelei.';

  @override
  String get ledgerWithdrawTitle => 'Retrage în Bitcoin';

  @override
  String get ledgerWithdrawSubtitle =>
      'Trimite numerarul din Predicții în contul Bitcoin de pe Ledger.';

  @override
  String get ledgerWithdrawDestination => 'Contul Bitcoin de pe Ledger';

  @override
  String get ledgerWithdrawCta => 'Conectează Ledger ca să retragi';

  @override
  String get ledgerWithdrawUnwrapFirst =>
      'Mai întâi fă aceste fonduri retragibile. Este o aprobare separată pe Ledger.';

  @override
  String get ledgerWithdrawUnwrapCta => 'Fă fondurile retragibile';

  @override
  String get ledgerWithdrawNotEnough =>
      'Nu este suficient numerar în acest cont pentru această sumă.';

  @override
  String get ledgerUnwrapSummary => 'Fă fondurile retragibile';

  @override
  String get ledgerUnwrapDone => 'Fondurile sunt gata de retras';

  @override
  String get ledgerTransferTitle => 'Mută fonduri';

  @override
  String get ledgerMoveCta => 'Conectează Ledger ca să muți';

  @override
  String get ledgerTransferDone => 'Fonduri mutate';

  @override
  String get ledgerOpaqueActionsUnavailable =>
      'Investițiile cu Ledger nu sunt încă disponibile. Ledger-ul ar afișa un cod în loc de detalii, așa că le ținem dezactivate deocamdată.';

  @override
  String get depositToTrade => 'Depune ca să investești';

  @override
  String get depositToPredict => 'Depune ca să faci predicții';

  @override
  String slipDepositIncoming(String amount) {
    return 'Depunere în curs · $amount';
  }

  @override
  String get slipDepositIncomingNote =>
      'Banii tăi sunt pe drum. Butonul se deblochează când ajung.';

  @override
  String get slipOtherOrderPlacingNote =>
      'Celălalt ordin al tău încă se plasează. Îl poți plasa pe acesta când se termină.';

  @override
  String get betOtherPredictionPlacingNote =>
      'Cealaltă predicție a ta încă se plasează. O poți plasa pe aceasta când se termină.';

  @override
  String get slipDepositAddMore => 'Adaugă mai mult';

  @override
  String get slipDepositFailedNote =>
      'Depunerea ta nu a reușit. Poți depune din nou.';

  @override
  String get ledgerOrderStepsNote =>
      'Ledger-ul poate cere până la trei aprobări: o aprobare unică pentru comision, levierul și ordinul.';

  @override
  String get ledgerOrderMarketPrice => 'Piață';

  @override
  String get ledgerOrderTooSmall =>
      'Această sumă este sub mărimea minimă a ordinului.';

  @override
  String get ledgerOrderFilled => 'Executat';

  @override
  String get ledgerOrderPlaced => 'Ordin plasat';

  @override
  String get ledgerOrderCancelled => 'Ordin anulat';

  @override
  String get ledgerCancelOrderSummary => 'Anulează ordinul';

  @override
  String get ledgerCancelOrderCta => 'Conectează Ledger ca să anulezi';

  @override
  String get ledgerVerifyAddressTitle => 'Verifică adresa pe Ledger';

  @override
  String ledgerVerifyAddressSubtitle(String name) {
    return 'Bitcoinul tău merge la această adresă pe $name. Aprobă pe Ledger doar dacă afișează aceeași adresă.';
  }

  @override
  String get ledgerVerifyAddressLabel => 'Adresă de livrare';

  @override
  String get ledgerVerifyAddressButton => 'Verifică pe Ledger';

  @override
  String get ledgerVerifyAddressWaiting =>
      'Verifică Ledger-ul. Aprobă doar dacă adresa se potrivește.';

  @override
  String get ledgerVerifyAddressMismatch =>
      'Adresa de pe Ledger nu se potrivește. Nu s-a cumpărat nimic.';

  @override
  String get ledgerVerifyAddressUnavailable =>
      'Acest cont Ledger nu își poate afișa adresa. Nu s-a cumpărat nimic.';

  @override
  String get ledgerCashAppAddressNotVerified =>
      'Confirmă adresa pe Ledger ca să cumperi cu Cash App.';

  @override
  String get routeUnavailableNothingSent =>
      'Acest transfer nu este disponibil acum. Nu s-a trimis nimic.';

  @override
  String routeAmountTooSmall(String minimum) {
    return 'Minimul pentru acest transfer este $minimum.';
  }

  @override
  String routeAmountTooLarge(String maximum) {
    return 'Maximul pentru acest transfer este $maximum.';
  }

  @override
  String get routeAmountTooSmallGeneric =>
      'Această sumă este sub minimul pentru acest transfer.';

  @override
  String get routeAmountTooLargeGeneric =>
      'Această sumă este peste maximul pentru acest transfer.';

  @override
  String get routeAmountLiquidity =>
      'Această sumă depășește ce poate prelua ruta acum. Încearcă o sumă mai mică.';

  @override
  String get settlementExpiredNothingSent =>
      'Acest preț a expirat înainte să se trimită ceva. Nu a ieșit nimic din cont.';

  @override
  String get settlementLedgerExpiredDuringApproval =>
      'Prețul a expirat în timp ce aprobai pe Ledger. Nu s-a trimis nimic. Verifică noul preț și aprobă din nou.';

  @override
  String get settlementRegistering => 'Trimis. Se înregistrează transferul.';

  @override
  String get settlementFundingUnknownBody =>
      'Nu am putut confirma dacă transferul a plecat. Verificăm și nu îl vom trimite din nou.';

  @override
  String get withdrawalStillSettlingBody =>
      'Retragerea a fost trimisă și încă se decontează. O urmărim și nu o vom trimite din nou.';

  @override
  String get withdrawalEarlierStillSettlingBody =>
      'O retragere anterioară încă se decontează, așa că nu s-a trimis nimic nou. Încearcă din nou după ce se termină.';

  @override
  String get settlementBlockedPending =>
      'Un transfer anterior pe această rută încă se verifică. Încearcă din nou după ce se rezolvă.';

  @override
  String get settlementQuoteChangedConfirmAgain =>
      'Prețul s-a schimbat înainte să se trimită ceva. Nu a ieșit nimic din cont. Confirmă din nou pentru a continua.';

  @override
  String get ledgerFundInvestingTitle => 'Adaugă Bitcoin în Investiții';

  @override
  String get ledgerFundInvestingSubtitle => 'De pe Ledger';

  @override
  String ledgerFundExplainConfirmations(int count) {
    return 'Ledger-ul îți va cere să confirmi de $count ori: întâi adresa de rambursare, apoi tranzacția Bitcoin.';
  }

  @override
  String get ledgerFundExplainUnavailable =>
      'Fondurile nu pot fi folosite până când rețeaua Bitcoin nu confirmă tranzacția. Poate dura o oră sau mai mult.';

  @override
  String get ledgerFundAmountLabel => 'Suma de trimis';

  @override
  String get ledgerFundConnectCta => 'Conectează Ledger ca să investești';

  @override
  String get ledgerFundApproveCta => 'Aprobă pe Ledger';

  @override
  String get ledgerFundStepConnect =>
      'Conectează Ledger-ul și deschide aplicația Bitcoin';

  @override
  String get ledgerFundStepConfirmRefund =>
      'Verifică adresa de rambursare pe Ledger și aprob-o';

  @override
  String get ledgerFundStepQuote => 'Se obține un preț';

  @override
  String get ledgerFundStepPrepare => 'Se pregătește tranzacția';

  @override
  String get ledgerFundStepSign =>
      'Verifică suma și adresa pe Ledger și aprobă';

  @override
  String get ledgerFundStepBroadcast => 'Se trimite în rețeaua Bitcoin';

  @override
  String get ledgerFundReviewRefund => 'Adresă de rambursare';

  @override
  String get ledgerFundReviewExpires => 'Preț valabil pentru';

  @override
  String ledgerFundReviewSecondsLeft(int seconds) {
    return '$seconds s';
  }

  @override
  String get ledgerFundReviewDeviceNote =>
      'Verifică dacă adresa și suma de pe Ledger corespund cu acest ecran înainte să aprobi.';

  @override
  String get ledgerFundSentMessage => 'Bitcoin trimis';

  @override
  String get ledgerFundSentDetail => 'Se așteaptă confirmările.';

  @override
  String get ledgerFundInvalidAmount => 'Introdu o sumă validă.';

  @override
  String get ledgerFundGenericError =>
      'Ceva nu a mers. Nu s-a trimis nimic. Încearcă din nou.';

  @override
  String get ledgerFundQuoteFailed =>
      'Nu am putut obține un preț. Nu s-a trimis nimic. Încearcă din nou.';

  @override
  String get ledgerFundBuildFailed =>
      'Nu am putut pregăti această tranzacție. Nu s-a trimis nimic.';

  @override
  String get ledgerFundSignedTxMismatch =>
      'Tranzacția semnată nu corespunde cu ce ai verificat. Nu s-a trimis nimic.';

  @override
  String get ledgerFundAddressMismatch =>
      'Adresa de pe Ledger nu corespunde acestui cont. Nu s-a trimis nimic.';

  @override
  String get ledgerFundFingerprintMissing =>
      'Importă din nou acest Ledger înainte să muți fonduri cu el.';

  @override
  String get ledgerFundRouteUnavailable =>
      'Acest transfer nu este disponibil acum. Nu s-a trimis nimic.';

  @override
  String get ledgerFundOutcomeUnknown =>
      'Nu am putut confirma dacă s-a trimis. Verifică contul Ledger înainte să încerci din nou.';

  @override
  String get ledgerWithdrawInvestingTitle => 'Retrage în Bitcoin pe Ledger';

  @override
  String get ledgerWithdrawNotAvailableYet =>
      'Retragerile pe Ledger nu sunt încă disponibile.';

  @override
  String get ledgerWithdrawAmountLabel => 'Suma de retras';

  @override
  String get ledgerWithdrawBalanceUnavailable =>
      'Soldul nu a putut fi încărcat.';

  @override
  String get ledgerWithdrawExceedsAvailable => 'Depășește suma disponibilă.';

  @override
  String get ledgerWithdrawConnectCta => 'Conectează Ledger ca să retragi';

  @override
  String get ledgerWithdrawStepConfirmRecipient =>
      'Verifică adresa de primire pe Ledger și aprob-o';

  @override
  String get ledgerWithdrawStepSend => 'Aprobă transferul pe Ledger';

  @override
  String get ledgerWithdrawReviewSend => 'Retragi';

  @override
  String get ledgerWithdrawReviewReceive => 'Primești aproximativ';

  @override
  String get ledgerWithdrawReviewTo => 'Pe Ledger';

  @override
  String get ledgerWithdrawSentMessage => 'Retragere trimisă';

  @override
  String get ledgerPmFundExplainerTitle => 'Adaugă bitcoin în Predicții';

  @override
  String get ledgerPmFundExplainerSubtitle =>
      'Înainte să începi, iată cum funcționează cu Ledger-ul.';

  @override
  String ledgerPmFundApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de aprobări pe Ledger',
      few: '$count aprobări pe Ledger',
      one: '1 aprobare pe Ledger',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmFundApprovalsBody =>
      'Mai întâi aprobi tranzacția bitcoin. După ce ajunge, aprobi încă o dată ca să faci fondurile disponibile.';

  @override
  String get ledgerPmFundConfirmationsTitle =>
      'Bitcoinul are nevoie de confirmări';

  @override
  String get ledgerPmFundConfirmationsBody =>
      'Bitcoinul ajunge după confirmarea rețelei. De obicei durează între 10 și 60 de minute.';

  @override
  String get ledgerPmFundUnavailableTitle =>
      'Fondurile nu pot fi folosite imediat';

  @override
  String get ledgerPmFundUnavailableBody =>
      'Până nu le faci disponibile pe Ledger, fondurile nu pot fi folosite pentru predicții.';

  @override
  String get ledgerPmDeployConfirmLabel => 'Creează contul meu de Predicții';

  @override
  String get ledgerPmDeployConfirmBody =>
      'Acest Ledger nu are încă un cont de Predicții. Kute creează unul legat de Ledger-ul tău. Nu e nevoie de aprobare sau comision.';

  @override
  String get ledgerPmDeployConfirmHint =>
      'Bifează căsuța de mai sus pentru a continua.';

  @override
  String get ledgerPmExplainerContinue => 'Continuă';

  @override
  String get ledgerPmWithdrawExplainerTitle => 'Retrage pe Ledger';

  @override
  String get ledgerPmWithdrawExplainerSubtitle =>
      'Numerarul disponibil este convertit în bitcoin și trimis la o adresă Ledger pe care o confirmi pe dispozitiv.';

  @override
  String get ledgerPmWithdrawUnavailable =>
      'Retragerile pe Ledger nu sunt încă disponibile.';

  @override
  String get ledgerPmWithdrawPositionsTitle =>
      'Predicțiile deschise rămân pe loc';

  @override
  String get ledgerPmWithdrawPositionsBody =>
      'Doar numerarul disponibil poate fi retras. Vinde sau revendică mai întâi o predicție ca s-o incluzi.';

  @override
  String ledgerPmWithdrawPositionsOpenBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ai $count de predicții deschise. Nu pot fi retrase. Vinde-le sau revendică-le mai întâi.',
      few:
          'Ai $count predicții deschise. Nu pot fi retrase. Vinde-le sau revendică-le mai întâi.',
      one:
          'Ai 1 predicție deschisă. Nu poate fi retrasă. Vinde-o sau revendic-o mai întâi.',
    );
    return '$_temp0';
  }

  @override
  String ledgerPmWithdrawApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de aprobări pe Ledger',
      few: '$count aprobări pe Ledger',
      one: '1 aprobare pe Ledger',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmWithdrawApprovalsBody =>
      'Dacă o parte din numerar e folosită pentru predicții, aprobi mai întâi eliberarea ei. Apoi aprobi transferul.';

  @override
  String get ledgerPmWithdrawOpaqueTitle => 'Ledger-ul afișează un cod';

  @override
  String get ledgerPmWithdrawArrivalTitle => 'Ajunge după confirmări';

  @override
  String get ledgerPmFundSentHeadline => 'Bitcoin trimis';

  @override
  String get ledgerPmFundSentDetail => 'Se așteaptă confirmările.';

  @override
  String get ledgerPmFundsAvailableHeadline => 'Conversie trimisă';

  @override
  String get ledgerPmFundsAvailableDetail =>
      'Fondurile sunt disponibile după confirmarea rețelei.';

  @override
  String get ledgerPmWithdrawSentHeadline => 'Retragere trimisă';

  @override
  String get ledgerPmWithdrawSentDetail =>
      'Ajunge după confirmarea Orchestra și a rețelei.';

  @override
  String get ledgerPmFundSheetConfirmations =>
      'Ledger-ul îți cere acum două aprobări: adresa de rambursare, apoi tranzacția bitcoin. După ce ajunge bitcoinul, aprobi încă o dată ca să faci fondurile disponibile.';

  @override
  String get ledgerPmFundSheetUnavailable =>
      'Fondurile nu pot fi folosite pentru predicții până nu se confirmă bitcoinul și nu le faci disponibile.';

  @override
  String get ledgerPmFundSheetDeploy =>
      'Contul de Predicții este creat mai întâi. Nu e nevoie de aprobare sau comision.';

  @override
  String get ledgerPmFundConnectCta => 'Conectează Ledger pentru a continua';

  @override
  String get ledgerPmFundStepPlan => 'Se verifică contul de Predicții';

  @override
  String get ledgerPmFundStepQuote =>
      'Verifică adresa de rambursare pe Ledger și aprob-o. Apoi obținem un preț.';

  @override
  String get ledgerPmFundReviewAccount => 'Cont de Predicții';

  @override
  String get ledgerPmFundReviewNextStep =>
      'După ce ajunge bitcoinul, fă fondurile disponibile în Predicții cu încă o aprobare pe Ledger.';

  @override
  String get ledgerPmFundErrorAccountUnsupported =>
      'Acest cont de Predicții nu poate primi fonduri de pe Ledger. Nu s-a trimis nimic.';

  @override
  String get ledgerPmFundErrorDeployNotConfirmed =>
      'Confirmă mai întâi crearea contului de Predicții. Nu s-a trimis nimic.';

  @override
  String get ledgerPmFundErrorAccountPending =>
      'Contul de Predicții încă se creează. Încearcă din nou peste un minut. Nu s-a trimis nimic.';

  @override
  String get ledgerPmFundErrorAddressNotOwned =>
      'O adresă nu corespunde acestui Ledger. Nu s-a trimis nimic.';

  @override
  String get ledgerPmFundErrorBalanceUnknown =>
      'Nu am putut citi contul de Predicții. Nu s-a trimis nimic. Încearcă din nou.';

  @override
  String get ledgerPmMakeAvailableCta => 'Fă fondurile disponibile';

  @override
  String get ledgerPmMakeAvailableTitle => 'Fă fondurile disponibile';

  @override
  String get ledgerPmMakeAvailableSubtitle =>
      'Folosește pentru predicții fondurile sosite';

  @override
  String get ledgerPmMakeAvailableTabNote =>
      'Au sosit fonduri care încă nu pot fi folosite pentru predicții.';

  @override
  String get ledgerPmMakeAvailableBody =>
      'Bitcoinul a ajuns în contul de Predicții. Încă un pas îl convertește în numerarul folosit pentru predicții.';

  @override
  String get ledgerPmMakeAvailableApproval =>
      'Ledger-ul îți cere o singură aprobare. Afișează un cod, nu detaliile, așa că verifică mai întâi suma aici.';

  @override
  String get ledgerPmMakeAvailableAmountLabel => 'Suma de făcut disponibilă';

  @override
  String get ledgerPmMakeAvailableNothing =>
      'Nu există fonduri sosite care să aștepte să fie făcute disponibile.';

  @override
  String get ledgerPmMakeAvailablePending =>
      'Încă verificăm această conversie. Nu trebuie s-o aprobi din nou.';

  @override
  String get settlementOpenLedgerAccount => 'Deschide contul Ledger';

  @override
  String get routePausedBody =>
      'Această acțiune este suspendată deocamdată. Soldurile și transferurile în așteptare nu sunt afectate.';

  @override
  String get stepUpBiometricUnavailable =>
      'Face ID nu este disponibil acum. Introdu PIN-ul Kute pentru a continua.';

  @override
  String get stepUpBiometricUnavailableAndroid =>
      'Amprenta nu este disponibilă acum. Introdu PIN-ul Kute pentru a continua.';

  @override
  String get stepUpBiometricChanged =>
      'Face ID s-a schimbat pe acest telefon. Introdu PIN-ul Kute pentru a continua.';

  @override
  String get stepUpDetailsChanged =>
      'Suma, prețul sau destinația s-au schimbat după ce ai confirmat. Verifică detaliile și confirmă din nou.';

  @override
  String get stepUpReviewAgain => 'Verifică din nou';

  @override
  String stepUpReasonSend(String amount) {
    return 'Confirmă trimiterea a $amount';
  }

  @override
  String stepUpReasonBet(String amount) {
    return 'Confirmă o predicție de $amount';
  }

  @override
  String get stepUpReasonSell => 'Confirmă vânzarea poziției';

  @override
  String stepUpReasonOrder(String market) {
    return 'Confirmă ordinul $market';
  }

  @override
  String stepUpReasonDeposit(String amount) {
    return 'Confirmă depunerea de $amount';
  }

  @override
  String stepUpReasonWithdraw(String amount) {
    return 'Confirmă retragerea de $amount';
  }

  @override
  String get stepUpReasonRevealSeed => 'Arată fraza de recuperare';

  @override
  String stepUpReasonSwitchWallet(String name) {
    return 'Treci la $name';
  }

  @override
  String get stepUpReasonRemoveWallet => 'Elimină acest portofel';

  @override
  String get stepUpReasonBiometrics => 'Schimbă deblocarea biometrică';

  @override
  String get removeWalletNotBackedUpTitle => 'Acest portofel nu are backup';

  @override
  String get removeWalletNotBackedUpBody =>
      'Dacă îl elimini fără cele 12 cuvinte, nu îl mai poți recupera.';

  @override
  String get removeWalletBackUpFirst => 'Fă backup întâi';

  @override
  String get removeWalletAnyway => 'Elimină oricum';

  @override
  String get pendingIntentExpired =>
      'Ordinul din coadă a expirat. Confirmă-l din nou ca să-l plasezi.';

  @override
  String stepUpReasonBuilderOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Confirmă cele $count de ordine de portofoliu',
      few: 'Confirmă cele $count ordine de portofoliu',
      one: 'Confirmă ordinul de portofoliu',
    );
    return '$_temp0';
  }

  @override
  String get builderLegApprovalExpired =>
      'Aprobarea a expirat. Plasează din nou acest ordin.';

  @override
  String get stepUpApprovalExpired =>
      'Aprobarea a expirat. Confirmă din nou pentru a continua.';

  @override
  String get feeUiEstimatedFee => 'Comision estimat';

  @override
  String get feeUiYouReceiveAtLeast => 'Primești cel puțin';

  @override
  String get feeUiShownBeforeYouConfirm => 'Afișat înainte să confirmi';

  @override
  String get feeUiIncludedInTheAmountYouReceive => 'Inclus în suma primită';

  @override
  String get feeUiEstimateExactFeesShownBeforeYouConfirm =>
      'Estimare. Comisioanele exacte sunt afișate înainte să confirmi.';

  @override
  String get feeUiTakenFromTheAmountYouSend => 'Se scade din suma trimisă.';

  @override
  String feeUiKuteFeeWithRate(String rate) {
    return 'Comision Kute ($rate)';
  }

  @override
  String feeUiFriendDiscountIncluded(String discount) {
    return 'Include reducerea de prieten de $discount.';
  }

  @override
  String get feeUiUnavailable => 'Indisponibil';

  @override
  String get feeUiEnterAnAmount => 'Introdu o sumă';

  @override
  String get feeUiCalculating => 'Se calculează…';

  @override
  String get feeUiUnavailableRetry => 'Indisponibil · Reîncearcă';

  @override
  String get feeUiTotalUnavailable => 'Total indisponibil';

  @override
  String get feeUiExchangeFeeEstimate => 'Estimare comision de schimb';

  @override
  String get feeUiKuteFee => 'Comision Kute';

  @override
  String get feeUiPolymarketFee => 'Comision Polymarket';

  @override
  String get feeUiEstimatedProceedsAfterFees =>
      'Încasări estimate după comisioane';

  @override
  String get feeUiConversionFeeEstimate => 'Estimare comision de conversie';

  @override
  String get feeUiBridgeWithdrawalFee => 'Comision de retragere bridge';

  @override
  String get feeUiNetworkFee => 'Comision de rețea';

  @override
  String get feeUiBitcoinNetworkFee => 'Comision rețea Bitcoin';

  @override
  String get feeUiShownOnLedgerBeforeSigning =>
      'Afișat pe Ledger înainte de semnare';

  @override
  String get feeUiCoveredByRelayer => 'Acoperit de relayer';

  @override
  String get feeUiPaidFee => 'Comision plătit';

  @override
  String get feeUiFeeRebate => 'Rabat comision';

  @override
  String get feeUiPaidTradingFee => 'Comision de tranzacționare plătit';

  @override
  String get feeUiNotReportedInActivity => 'Neraportat în activitate';

  @override
  String get feeUiProviderQuote => 'Oferta furnizorului';

  @override
  String get feeUiEntryHistoryUnavailable => 'Istoricul intrării indisponibil';

  @override
  String get feeUiEntryCapitalUnavailable =>
      'Capitalul de intrare indisponibil';

  @override
  String get feeUiAvailableAfterSelling => 'Disponibil după vânzare';

  @override
  String get feeUiVsHoldingBitcoin => 'față de deținerea de Bitcoin';

  @override
  String get feeUiPositionVsHoldingBitcoin =>
      'Poziția față de deținerea de Bitcoin';

  @override
  String get feeUiEstimatedDailyBitcoinPricesBeforeFees =>
      'Estimare · prețuri zilnice Bitcoin · înainte de comisioane';

  @override
  String get feeUiCurrentPositionDailyEntryBitcoinPricesBeforeFees =>
      'Poziția curentă · prețuri zilnice Bitcoin la intrare · înainte de comisioane';

  @override
  String get feeUiAheadOfHoldingBitcoin => 'Peste deținerea de Bitcoin.';

  @override
  String get feeUiBehindHoldingBitcoin => 'Sub deținerea de Bitcoin.';

  @override
  String get feeUiIncludedInTheConversionNetworkFeesAndExchangeRateSpreadMayAlsoApply =>
      'Inclus în conversie. Se pot aplica și comisioane de rețea și diferența de curs.';

  @override
  String get feeUiIfFilledAsATakerMakerFeesMayBeLower =>
      'Dacă se execută ca taker. Comisioanele de maker pot fi mai mici.';

  @override
  String get feeUiFinalFeeDependsOnTheFillPrice =>
      'Comisionul final depinde de prețul de execuție.';

  @override
  String get feeUiOnFilledTradeValueFinalFeesMayVaryRebatesAreNotDeducted =>
      'Calculat la valoarea executată. Comisioanele finale pot varia. Rabaturile nu sunt scăzute.';

  @override
  String get feeUiVenueFeeVariesByMarketKuteFeeShownBelow =>
      'Comisionul platformei variază în funcție de piață. Comisionul Kute este afișat mai jos.';

  @override
  String get feeUiIncludesAnyKuteBuilderFee =>
      'Include orice comision de builder Kute.';

  @override
  String get feeUiTransferFee => 'Comision de transfer';

  @override
  String get feeUiNotQuotedByVenue => 'Necotat de platformă';

  @override
  String get coinLabelHint => 'Dă-i un nume';

  @override
  String get coinBlockHeight => 'Înălțime bloc';

  @override
  String get coinsEmptyHint =>
      'Monedele apar aici după ce portofelul se sincronizează.';

  @override
  String get coinLabelsLocal =>
      'Etichetele rămân pe acest dispozitiv. Fraza de recuperare nu le restaurează.';

  @override
  String get coinLabelInheritedHint =>
      'Lasă gol ca să folosești eticheta tranzacției.';

  @override
  String get coinLabelSaveFailed =>
      'Eticheta nu a putut fi salvată. Încearcă din nou.';

  @override
  String get coinAddTransactionLabel => 'Etichetează tranzacția';

  @override
  String get coinTransactionLabel => 'Eticheta tranzacției';

  @override
  String get coinDetails => 'Detalii monedă';

  @override
  String get coinAddLabel => 'Etichetează moneda';

  @override
  String get coinLabel => 'Eticheta monedei';

  @override
  String get coinOutput => 'Ieșire';

  @override
  String get coinSelection => 'Selecție monede';

  @override
  String get coinSelectionAutomatic => 'Automat';

  @override
  String get coinSelectionHelp =>
      'Alege monedele de cheltuit. Lasă-le pe toate neselectate pentru selecție automată.';

  @override
  String get coinSelectionInsufficient =>
      'Monedele selectate trebuie să acopere plata și comisionul de rețea.';

  @override
  String get feeUiAddFundsToContinue => 'Adaugă fonduri pentru a continua';

  @override
  String get feeUiPriceUnavailable => 'Preț indisponibil';

  @override
  String get feeUiEstimateUnavailable => 'Estimare indisponibilă';

  @override
  String get feeUiVariesByMarket => 'Variază în funcție de piață';

  @override
  String get feeUiAvailableAfterAccountSetup =>
      'Disponibil după configurarea contului';

  @override
  String get feeUiChooseALargerAmount => 'Alege o sumă mai mare';

  @override
  String get feeUiShownInCashApp => 'Afișat în Cash App';

  @override
  String get feeUiInsufficientBalance => 'Sold insuficient';

  @override
  String get feeUiUpdatingBalance => 'Se actualizează soldul';

  @override
  String get feeUiBalanceUnavailable => 'Sold indisponibil';

  @override
  String get walletImportedConfirmation => 'Portofel importat';

  @override
  String get errorCopyGeneric => 'Ceva nu a mers. Încearcă din nou.';

  @override
  String get errorCopyOffline =>
      'Se pare că ești offline. Verifică conexiunea și încearcă din nou.';

  @override
  String get errorCopyTimeout => 'A durat prea mult. Încearcă din nou.';

  @override
  String get errorCopyLocked =>
      'Deblochează mai întâi Kute, apoi încearcă din nou.';

  @override
  String get errorCopyBusy =>
      'Portofelul încă se sincronizează. Încearcă din nou în câteva momente.';

  @override
  String get errorCopyInsufficientFunds =>
      'Fonduri insuficiente pentru această sumă și comisionul de rețea.';

  @override
  String get errorCopyInvalidInput =>
      'Verifică ce ai introdus și încearcă din nou.';

  @override
  String get sendAmountUnitTitle => 'Suma în';

  @override
  String get sendAmountUnitSubtitle =>
      'Alege unitatea în care vrei să introduci suma.';

  @override
  String get sendUnitSats => 'Bitcoin, în sats';

  @override
  String get sendUnitBtc => 'Bitcoin';

  @override
  String get currencyNameUsd => 'Dolar american';

  @override
  String get currencyNameEur => 'Euro';

  @override
  String get currencyNameBrl => 'Real brazilian';

  @override
  String get currencyNameGbp => 'Liră sterlină';

  @override
  String get currencyNameChf => 'Franc elvețian';

  @override
  String get chartToolTrendLine => 'Linie de trend';

  @override
  String get chartToolLevel => 'Nivel orizontal';

  @override
  String get chartToolRay => 'Rază';

  @override
  String get chartToolRectangle => 'Dreptunghi';

  @override
  String get chartToolFibonacci => 'Retragere Fibonacci';

  @override
  String get chartToolText => 'Notă text';

  @override
  String get chartToolHorizontalRay => 'Rază orizontală';

  @override
  String get chartToolVerticalLine => 'Linie verticală';

  @override
  String get chartToolExtendedLine => 'Linie extinsă';

  @override
  String get chartToolParallelChannel => 'Canal paralel';

  @override
  String get chartToolLongPosition => 'Poziție long';

  @override
  String get chartToolShortPosition => 'Poziție short';

  @override
  String get chartToolPriceRange => 'Interval de preț';

  @override
  String get chartToolDateRange => 'Interval de date';

  @override
  String get chartToolDateAndPriceRange => 'Interval de date și preț';

  @override
  String get chartToolsButton => 'Unelte';

  @override
  String get chartStyleTitle => 'Stil grafic';

  @override
  String get hlAdvancedChart => 'Grafic avansat';

  @override
  String get optionAdvancedChartSub => 'Desene și indicatori';

  @override
  String get optionAboutMarketSub => 'Statistici și registru de ordine';

  @override
  String get optionAddMarginSub => 'Mai departe de lichidare';

  @override
  String get optionPositionDetailsSub => 'Mărime, intrare și finanțare';

  @override
  String optionEndsOn(String date) {
    return 'Se încheie pe $date';
  }

  @override
  String optionEndedOn(String date) {
    return 'Încheiat pe $date';
  }

  @override
  String get optionHowItResolves => 'Cum se rezolvă';

  @override
  String get optionViewMarketSub => 'Grafic și șanse';

  @override
  String get optionPredictionDetailsSub => 'Unități și preț plătit';

  @override
  String get optionProtectSellSub => 'Vinde la prețul tău';

  @override
  String get chartStyleCandles => 'Lumânări';

  @override
  String get chartStyleHollow => 'Lumânări goale';

  @override
  String get chartStyleBars => 'Bare';

  @override
  String get chartStyleHeikinAshi => 'Heikin Ashi';

  @override
  String get chartStyleLine => 'Linie';

  @override
  String get chartStyleArea => 'Arie';

  @override
  String get chartStyleBaseline => 'Linie de bază';

  @override
  String get chartToolGroupLines => 'Linii';

  @override
  String get chartToolGroupShapes => 'Forme';

  @override
  String get chartToolGroupPositions => 'Poziții';

  @override
  String get chartToolGroupMeasure => 'Măsurare';

  @override
  String get chartToolGroupNotes => 'Note';

  @override
  String chartHintTapToPlace(String tool) {
    return 'Atinge graficul ca să plasezi: $tool';
  }

  @override
  String chartHintDragToPlace(String tool) {
    return 'Trage pe grafic ca să desenezi: $tool';
  }

  @override
  String get chartHintAdjust =>
      'Trage de un mâner ca să ajustezi, trage linia ca s-o muți.';

  @override
  String get chartHintPickTool =>
      'Alege o unealtă sau atinge un desen ca să-l editezi.';

  @override
  String get chartMoveOrderTitle => 'Mută ordinul';

  @override
  String get chartMoveOrderCta => 'Mută ordinul';

  @override
  String chartOrderMoved(String price) {
    return 'Ordin mutat la $price';
  }

  @override
  String get chartOrderMoveFailed =>
      'Ordinul nu a putut fi mutat. A rămas unde era.';

  @override
  String get chartUndo => 'Anulează';

  @override
  String get chartRedo => 'Refă';

  @override
  String get chartDelete => 'Șterge desenul';

  @override
  String get chartMagnet => 'Aliniază la prețurile lumânărilor';

  @override
  String get chartNoteHint => 'Adaugă o notă pe acest grafic';

  @override
  String get chartEditNote => 'Editează nota';

  @override
  String get chartNeutralColor => 'Culoare neutră';

  @override
  String get chartUpColor => 'Verde';

  @override
  String get chartDownColor => 'Roșu';

  @override
  String get chartHighlightColor => 'Chihlimbar';

  @override
  String get chartVolume => 'Volum';

  @override
  String get chartLogScale => 'Scară logaritmică';

  @override
  String get chartVwapWindow => 'VWAP pe lumânările afișate';

  @override
  String get chartIndicators => 'Indicatori';

  @override
  String get chartInterval => 'Interval';

  @override
  String get chartIntervalMinute => '1 minut';

  @override
  String get chartIntervalMinuteHint => 'Mișcări în timp real';

  @override
  String get chartIntervalFiveMinutes => '5 minute';

  @override
  String get chartIntervalFiveMinutesHint => 'Fluctuațiile de azi';

  @override
  String get chartIntervalFifteenMinutes => '15 minute';

  @override
  String get chartIntervalFifteenMinutesHint => 'Ultima zi';

  @override
  String get chartIntervalHour => '1 oră';

  @override
  String get chartIntervalHourHint => 'Ultimele zile';

  @override
  String get chartIntervalFourHours => '4 ore';

  @override
  String get chartIntervalFourHoursHint => 'Ultimele săptămâni';

  @override
  String get chartIntervalDay => '1 zi';

  @override
  String get chartIntervalDayHint => 'Ultimele luni';

  @override
  String get chartIntervalWeek => '1 săptămână';

  @override
  String get chartIntervalWeekHint => 'Pe termen lung';

  @override
  String get chartSelectTool => 'Selectează și editează desenele';

  @override
  String get chartStopDrawing => 'Oprește desenarea';

  @override
  String get chartRemoveAllTitle => 'Elimină toate desenele';

  @override
  String get chartRemoveAllBody =>
      'Toate desenele de pe acest grafic sunt eliminate. Anulează le readuce cât timp graficul rămâne deschis.';

  @override
  String get chartRemoveAllCta => 'Elimină tot';

  @override
  String get portfolioPerformanceUnavailable => 'Performanță indisponibilă';

  @override
  String get portfolioStatRealized => 'Profituri realizate';

  @override
  String get portfolioStatAmountPredicted => 'Suma predicțiilor';

  @override
  String get portfolioStatCount => 'Predicții';

  @override
  String portfolioPredictionEntry(String shares, String price) {
    return '$shares unități la $price';
  }

  @override
  String get ledgerBetReviewTitle => 'Verifică predicția';

  @override
  String get ledgerBetMaxSpend => 'Cheltuială maximă';

  @override
  String get ledgerBetMinShares => 'Unități minime înainte de comisioane';

  @override
  String get ledgerBetWorstPrice => 'Preț maxim';

  @override
  String get ledgerBetVerifyCash =>
      'Conectează Ledger ca să verifici soldul de Predicții și ordinele deschise.';

  @override
  String get ledgerBetCashUnavailable =>
      'Soldul de Predicții și ordinele deschise nu au putut fi verificate. Încearcă din nou.';

  @override
  String get ledgerBetInsufficientCash =>
      'Această predicție depășește numerarul disponibil. Depune sau fă mai întâi disponibile fondurile sosite.';

  @override
  String get ledgerBetPending =>
      'O predicție anterioară încă se confirmă. Verifică-i starea înainte să plasezi alta.';

  @override
  String get ledgerBetSubmitted => 'Predicție trimisă';

  @override
  String get ledgerBetDetailsChanged =>
      'Detaliile pieței sau ale contului s-au schimbat. Verifică din nou predicția.';

  @override
  String get ledgerBetUnavailable =>
      'Acest cont Ledger nu poate plasa încă predicții.';

  @override
  String get ledgerBetCheckStatus => 'Verifică starea predicției';

  @override
  String get chartPriceDelayed => 'Preț întârziat';

  @override
  String get chartMaxLeverage => 'Levier maxim';

  @override
  String get chartInstrument => 'Instrument';

  @override
  String get chartYourInvestment => 'Investiția ta';

  @override
  String get chartBoughtAt => 'Cumpărat la';

  @override
  String get chartSoldAt => 'Vândut la';

  @override
  String get chartManage => 'Gestionează';

  @override
  String get chartPositionSize => 'Mărimea poziției';

  @override
  String get chartLeverage => 'Levier';

  @override
  String get chartLiquidationPrice => 'Preț de lichidare';

  @override
  String get chartYouHold => 'Deții';

  @override
  String polyPosIfReaches(String side) {
    return 'Dacă $side ajunge la';
  }

  @override
  String get polyPosWorthNow => 'Valoare acum';

  @override
  String get polyPosWorthThen => 'Valoare atunci';

  @override
  String get polyPosNow => 'Acum';

  @override
  String polyPosIfWins(String side) {
    return 'Dacă $side câștigă';
  }

  @override
  String polyPosSetSellAt(String percent) {
    return 'Setează o vânzare la $percent%';
  }

  @override
  String polyPosSinceBoughtAt(String price) {
    return 'de la cumpărarea la $price';
  }

  @override
  String get polyPosDragHint => 'Trage acul ca să vezi cât ar valora';

  @override
  String polyPosChangeSince(String percent, String price) {
    return '$percent de la $price';
  }

  @override
  String polyPosYourAvg(String price) {
    return 'Media ta $price';
  }

  @override
  String get chartNoData => 'Nu există date pentru grafic';

  @override
  String get ledgerBetPrepared =>
      'Cheltuirea a fost activată. Verifică predicția pentru a continua.';

  @override
  String get moveAddPredictions => 'Adaugă în Predicții';

  @override
  String get moveAddInvesting => 'Adaugă în Investiții';

  @override
  String get moveWithdrawPredictions => 'Retrage din Predicții';

  @override
  String get moveWithdrawInvesting => 'Retrage din Investiții';

  @override
  String get moveBuyBitcoin => 'Cumpără bitcoin';

  @override
  String get dollarDeposit => 'Depunere în Dolari';

  @override
  String get dollarWithdrawal => 'Retragere în dolari';

  @override
  String get moveSellBitcoin => 'Vinde bitcoin';

  @override
  String get moveTransfer => 'Mută bani';

  @override
  String get moveVerb => 'Mută';

  @override
  String get moveToBitcoin => 'Mută în Bitcoin';

  @override
  String get moveAdd => 'Adaugă';

  @override
  String get moveWithdraw => 'Retrage';

  @override
  String get moveBuy => 'Cumpără';

  @override
  String get moveSell => 'Vinde';

  @override
  String get moveFailure =>
      'Mutarea nu a putut fi finalizată. Verifică-i starea înainte să încerci din nou.';

  @override
  String get moveInvestingBalance => 'Soldul tău de Investiții';

  @override
  String moveAmountArrived(String amount) {
    return '$amount a ajuns în contul de cheltuieli';
  }

  @override
  String moveAmountSentWallet(String amount, String name) {
    return '$amount trimis către $name. Se așteaptă confirmarea.';
  }

  @override
  String recoveryCandidateBalance(String amount, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de tranzacții',
      few: '$count tranzacții',
      one: '1 tranzacție',
    );
    return '$amount · $_temp0';
  }

  @override
  String get ledgerBetEnableSpending => 'Permite cheltuieli pentru predicții';

  @override
  String get ledgerSummaryContracts => 'Contracte permise';

  @override
  String get ledgerPmEnableShareTrading =>
      'Permite vânzarea și încasarea câștigurilor';

  @override
  String get feeBitcoinNetwork => 'Rețeaua Bitcoin';

  @override
  String get feeLightningNetwork => 'Plată Lightning';

  @override
  String get feePredictions => 'Tranzacționare predicții';

  @override
  String get feeConversion => 'Conversie valutară';

  @override
  String get feeApp => 'Comision aplicație';

  @override
  String get feeNoHistory => 'Niciun comision în această perioadă';

  @override
  String get feeTotalPaid => 'Comisioane totale';

  @override
  String feeShareOfTotal(String share) {
    return '$share% din total';
  }

  @override
  String feeTransactionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de tranzacții',
      few: '$count tranzacții',
      one: '1 tranzacție',
    );
    return '$_temp0';
  }

  @override
  String chartLastMinutes(int count) {
    return 'Ultimele $count minute';
  }

  @override
  String get investingMinimumOrderUnknown =>
      'Sub dimensiunea minimă a ordinului.';

  @override
  String investingMinimumOrder(String amount) {
    return 'Minimul este $amount.';
  }

  @override
  String investingMinimumScaleOrder(String amount) {
    return 'Fiecare ordin trebuie să fie de cel puțin $amount.';
  }

  @override
  String investingFundingFromBalance(String amount) {
    return '$amount va fi luat din soldul de Investiții.';
  }

  @override
  String get investingThinMarket =>
      'Această piață are lichiditate redusă acum. Poți obține un preț mai slab decât cel afișat.';

  @override
  String get investingFeeApprovalFailed =>
      'Aprobarea comisionului nu a fost finalizată. Încearcă din nou.';

  @override
  String get investingFeeSettingsUnavailable =>
      'Setările de comision pentru Investiții nu au putut fi verificate. Încearcă din nou.';

  @override
  String get investingViewOrders => 'Vezi ordinele';

  @override
  String get investingViewPositions => 'Vezi pozițiile';

  @override
  String get investingBought => 'Cumpărat';

  @override
  String get investingSold => 'Vândut';

  @override
  String get investingBalanceUpdating =>
      'Soldul se va actualiza în câteva momente.';

  @override
  String get investingNoFillConfirmed => 'Nicio execuție confirmată';

  @override
  String get investingPartiallyClosed => 'Închisă parțial';

  @override
  String get investingPositionClosed => 'Poziție închisă';

  @override
  String get investingAmountClosed => 'Sumă închisă';

  @override
  String get investingExitPrice => 'Preț de ieșire';

  @override
  String get investingProfitBeforeCosts =>
      'Profit / pierdere (înainte de comisioane și finanțare)';

  @override
  String get investingStillOpen => 'Încă deschisă';

  @override
  String get investingOrderAccepted => 'Ordin plasat';

  @override
  String get investingCloseOrderAccepted => 'Ordin de închidere plasat';

  @override
  String get investingOrderPendingFill =>
      'Ordinul a fost acceptat. Se poate executa treptat. Îl poți verifica sau anula în Investiții.';

  @override
  String get investingCurrentPrice => 'Preț curent';

  @override
  String get investingInsufficientBalance =>
      'Sold insuficient pentru această tranzacție.';

  @override
  String get investingTradeRejected =>
      'Platforma a respins această cerere. Verifică ordinele înainte să încerci din nou.';

  @override
  String get investingSubmissionUnknown =>
      'Platforma nu a confirmat rezultatul. Verifică ordinele și soldul înainte să încerci din nou.';

  @override
  String get betConfirmingWithVenue => 'Se confirmă cu Polymarket…';

  @override
  String get investingConfirmingWithExchange => 'Se confirmă cu platforma…';

  @override
  String get investingOrderNotPlaced =>
      'Acest ordin nu a trecut. Nu s-a plasat nimic.';

  @override
  String get investingApprovalExpired =>
      'Aprobarea a expirat. Verifică tranzacția și aprob-o din nou.';

  @override
  String investingLeverageCapped(int max) {
    return 'Kute limitează levierul la ${max}x în regiunea ta.';
  }

  @override
  String get investingMarginMode => 'Mod marjă';

  @override
  String get investingCrossMargin => 'Sold comun';

  @override
  String get investingIsolatedMargin => 'Sold separat';

  @override
  String get investingReturnOnInvestment => 'Randamentul investiției';

  @override
  String get investingCollateral => 'Garanție';

  @override
  String get investingFundingPaid => 'Finanțare plătită';

  @override
  String get investingFundingReceived => 'Finanțare primită';

  @override
  String get investingDepositsUnavailable =>
      'Depunerile în Investiții sunt temporar indisponibile';

  @override
  String get investingWithdrawalsUnavailable =>
      'Retragerile din Investiții sunt temporar indisponibile';

  @override
  String get betReceiptCost => 'Cost';

  @override
  String get betReceiptPayout => 'Plata dacă câștigi';

  @override
  String get betReceiptUpdating => 'Sumele finale se actualizează.';

  @override
  String get betViewPrediction => 'Vezi predicția';

  @override
  String get betSaleProceeds => 'Încasări înainte de comisioane';

  @override
  String get betSaleReturn => 'Profit / pierdere estimat înainte de comisioane';

  @override
  String get betAddFundsToPredict => 'Adaugă fonduri ca să faci predicții';

  @override
  String get betMarketNotReady =>
      'Această piață nu este încă deschisă. Încearcă din nou în câteva momente.';

  @override
  String get betSaleNoBuyers =>
      'Nimeni nu cumpără acest rezultat acum. Poți aștepta sau păstra unitățile.';

  @override
  String get betSaleTooThin =>
      'Nu sunt suficienți cumpărători la acest preț. Încearcă o sumă mai mică sau așteaptă.';

  @override
  String get betSaleBalanceChanged =>
      'Unitățile disponibile s-au schimbat. Actualizează poziția și verifică din nou.';

  @override
  String get betMarketEndedReview =>
      'Această piață s-a încheiat. Actualizează poziția ca să vezi acțiunile disponibile.';

  @override
  String get betApprovalRefresh =>
      'Aprobarea nu a putut fi verificată. Verifică din nou acțiunea.';

  @override
  String get betActionNotCompleted =>
      'Această acțiune nu s-a finalizat. Verifică soldul și activitatea înainte să încerci din nou.';

  @override
  String get investingPerps => 'Perps';

  @override
  String get investingCrypto => 'Crypto';

  @override
  String get investingSpot => 'Spot';

  @override
  String get investingStocks => 'Acțiuni';

  @override
  String get investingCommodities => 'Mărfuri';

  @override
  String get investingIndices => 'Indici';

  @override
  String get investingPrelaunch => 'Pre-lansare';

  @override
  String get investingHip3 => 'HIP-3';

  @override
  String get investingKindOwn => 'Spot';

  @override
  String get investingLowLiquidity => 'Lichiditate redusă';

  @override
  String get investingStats => 'Statistici';

  @override
  String investingAboutMarket(String name) {
    return 'Despre $name';
  }

  @override
  String get investingKindLeveraged => 'Perp';

  @override
  String investingSlipHoldingCost(String amount) {
    return 'Deținerea costă aproximativ $amount pe zi la rata curentă.';
  }

  @override
  String investingSlipHoldingPaid(String amount) {
    return 'La rata curentă, această poziție primește aproximativ $amount pe zi, iar asta se poate transforma într-un cost.';
  }

  @override
  String get investingCancelled => 'Ordin anulat';

  @override
  String get investingAllCancelled => 'Ordine anulate';

  @override
  String get investingRecurringStopped => 'Ordin oprit';

  @override
  String get investingCancelUnconfirmed =>
      'Anularea nu este confirmată. Verifică ordinele deschise înainte să încerci din nou.';

  @override
  String get investingOrderType => 'Tip ordin';

  @override
  String get investingReference => 'Referința ordinului';

  @override
  String get investingCloseRemainderNote =>
      'Soldul se va actualiza în câteva momente. Verifică ordinele deschise pentru eventuale ordine de închidere rămase.';

  @override
  String get betSalePending => 'Starea vânzării în așteptare';

  @override
  String get betSalePendingDetail =>
      'Nicio execuție nu e confirmată încă. Verifică pozițiile și ordinele deschise înainte să încerci din nou.';

  @override
  String get betClaimUpdating =>
      'Revendicare confirmată. Suma creditată se actualizează.';

  @override
  String get betClaimAdded => 'Adăugat în soldul de Predicții.';

  @override
  String get investingCancellationIncomplete =>
      'Unele ordine nu au putut fi identificate. Nu s-a anulat nimic. Actualizează ordinele și încearcă din nou.';

  @override
  String get investingOrderCount => 'Ordine';

  @override
  String get investingCancellationDetails =>
      'Sumele deja executate rămân în cont.';

  @override
  String get betPreviousOrderChecked =>
      'Ordinul anterior a fost verificat. Verifică ordinele și soldul înainte să continui.';

  @override
  String get walletPortfolioAction => 'Portofoliu';

  @override
  String get seeFullPortfolioAndActivity =>
      'Vezi tot portofoliul și activitatea';

  @override
  String get walletActionsWalletChanged =>
      'Portofelul s-a schimbat. Redeschide meniul de acțiuni pentru a continua.';

  @override
  String get ledgerBuilderReviewEach =>
      'Verifică fiecare predicție pe Ledger. Configurarea sau o trimitere incertă pune portofoliul pe pauză.';

  @override
  String get ledgerBuilderCashUnknown =>
      'Conectează Ledger-ul ca să verifici fondurile disponibile.';

  @override
  String get builderRunPaused =>
      'Portofoliu pus pe pauză. Verifică starea de mai sus înainte să continui.';

  @override
  String get builderRunReviewRemaining => 'Verifică predicțiile rămase';

  @override
  String get builderRunSummary => 'Trimiteri portofoliu';

  @override
  String get builderOrderStatusPending =>
      'Starea ordinului în așteptare. Verifică-i starea înainte să continui.';

  @override
  String get investingTwapPending =>
      'Ordinul temporizat anterior poate fi deja în desfășurare. Ordinele temporizate noi sunt blocate până se cunoaște starea lui. Verifică contul Hyperliquid înainte să continui.';

  @override
  String get investingTwapPreviouslyAccepted =>
      'Ordinul temporizat anterior a fost acceptat. Nu s-a trimis niciun ordin nou. Verifică contul înainte să plasezi altul.';

  @override
  String get investingTwapPreviouslyRejected =>
      'Ordinul temporizat anterior nu a fost acceptat. Nu s-a trimis niciun ordin nou. Verifică ordinul înainte să încerci din nou.';

  @override
  String get investingTwapPreviouslyExpired =>
      'Intervalul ordinului temporizat anterior s-a încheiat, iar rezultatul nu a fost confirmat. Nu s-a trimis niciun ordin nou. Verifică execuțiile în contul Hyperliquid înainte să plasezi altul.';

  @override
  String get investingTotal => 'Total Investiții';

  @override
  String get predictionsTotal => 'Total Predicții';

  @override
  String investingInOpenOrders(String amount) {
    return '$amount în ordine deschise';
  }

  @override
  String get portfolioTabOpen => 'Deschise';

  @override
  String get portfolioTabOrders => 'Ordine';

  @override
  String get portfolioTabStatistics => 'Statistici';

  @override
  String get portfolioBalanceDollars => 'Dolari';

  @override
  String get portfolioRebalance => 'Reechilibrează';

  @override
  String get portfolioRebalanceMoving => 'Se mută în USDB…';

  @override
  String get portfolioRebalanceMovingMinutes =>
      'Se mută în USDB… durează câteva minute';

  @override
  String get portfolioRebalanceHeldOrders => 'Reținut de ordine deschise';

  @override
  String get portfolioRebalanceHeldMargin =>
      'Păstrat ca marjă pentru pozițiile deschise';

  @override
  String get portfolioRebalanceBelowMinimum => 'Sub minimul pentru mutare';

  @override
  String get portfolioRebalanceNotNow =>
      'Nu se poate muta acum. Atinge Reechilibrează pentru a încerca din nou.';

  @override
  String get sendMoreThanAvailable => 'Depășește suma disponibilă.';

  @override
  String get receiveRequestAmount => 'Cere o sumă';

  @override
  String get sendRecentRecipients => 'Recente';

  @override
  String get sendClipboardAddressFound =>
      'Am găsit o adresă în clipboard. O folosești?';

  @override
  String get useIt => 'Folosește';

  @override
  String get sendFailedTitle => 'Plata nu a fost trimisă';

  @override
  String get scannerCameraAccessOff =>
      'Accesul la cameră este dezactivat. Deschide Setări ca să-l permiți.';

  @override
  String get openSettings => 'Deschide Setări';

  @override
  String get sendChooseAccountFirst =>
      'Alege un cont disponibil înainte de trimitere.';

  @override
  String get sendWaitForFee =>
      'Așteaptă comisionul de rețea, apoi verifică plata.';

  @override
  String get sendFeeEstimateFailed =>
      'Comisionul de rețea nu a putut fi estimat.';

  @override
  String get lightningInvoiceMemo => 'Plată către un utilizator Kute';

  @override
  String get sendEstimatedNetworkFee => 'Comision de rețea estimat';

  @override
  String get searchInvestmentsHint => 'Caută investiții';

  @override
  String get searchPredictionsHint => 'Caută predicții';

  @override
  String get assetDollars => 'Dolari';

  @override
  String get moveSourceDollarsSubtitle => 'Plătește din soldul în Dolari';

  @override
  String hwSignKeepDeviceNearby(String device) {
    return 'Ține $device aproape și deblocat.';
  }

  @override
  String get hwSignUnlockJadeTitle => 'Deblochează Jade';

  @override
  String get hwSignUnlockJadeBody => 'Introdu PIN-ul pe dispozitiv.';

  @override
  String get hwSignReadyTitle => 'Gata de trimis';

  @override
  String get hwSignReadyBody =>
      'Dispozitivul a semnat. Nimic nu iese din portofel până nu trimiți.';

  @override
  String get hwSignSendingTitle => 'Se trimite plata';

  @override
  String get hwSignSendingBody =>
      'Durează câteva secunde. Ține aplicația deschisă.';

  @override
  String get usdSendTitle => 'Trimite dolari';

  @override
  String get usdSendPickCoin =>
      'Alege ce primește destinatarul. Dolarii tăi sunt convertiți la ieșire.';

  @override
  String get usdSendAddressHint => 'Lipește adresa destinatarului';

  @override
  String usdSendAddressWrongNetwork(String network) {
    return 'Aceasta nu este o adresă $network.';
  }

  @override
  String get usdSendRoutesUnavailable =>
      'Destinațiile încă se încarcă. Încearcă din nou în câteva momente.';

  @override
  String get usdSendDestinationsUnavailable =>
      'Nicio destinație disponibilă acum. Verifică conexiunea și încearcă din nou.';

  @override
  String usdSendMinimum(String amount) {
    return 'Suma minimă pe care o poți trimite este $amount.';
  }

  @override
  String get usdSendNotEnough => 'Nu ai atâția dolari.';

  @override
  String get usdSendFailed =>
      'Nu s-a putut trimite. Dolarii tăi nu s-au mișcat.';

  @override
  String get receiveOneOffTag => 'o singură plată';

  @override
  String receiveOneOffExpiresIn(String time) {
    return 'Expiră în $time';
  }

  @override
  String get receiveOneOffLateDepositRepriced =>
      'Depozitele întârziate pot primi alt preț.';

  @override
  String get quotedReceiveWrongCoinWarning =>
      'Monedă sau rețea greșită? Banii se pot pierde.';

  @override
  String get receiveOneOffNewAddress => 'Obține o adresă nouă';

  @override
  String get usdFlowStepCoin => 'Alege o monedă';

  @override
  String get usdSendAmountSubtitle => 'Câți dolari trimiți?';

  @override
  String get usdReceiveTitle => 'Primește dolari';

  @override
  String get usdReceivePickCoin =>
      'Alege ce ți se trimite. Ajunge în soldul în dolari.';

  @override
  String get usdReceiveRoutesUnavailable =>
      'Monedele încă se încarcă. Încearcă din nou în câteva momente.';

  @override
  String get usdReceiveCoinsUnavailable =>
      'Nicio monedă disponibilă acum. Verifică conexiunea și încearcă din nou.';

  @override
  String get usdReceiveShareStep => 'Distribuie';

  @override
  String usdReceiveShareSubtitle(String asset, String network) {
    return 'Trimite doar $asset pe $network la această adresă.';
  }

  @override
  String get usdReceiveCreating => 'Se configurează adresa.';

  @override
  String get receiveAlsoAccepts => 'Acceptă și';

  @override
  String receiveAlsoAcceptsMore(int count) {
    return '+$count';
  }

  @override
  String get receiveCoinsLoading =>
      'Monedele încă se încarcă. Încearcă din nou în câteva momente.';

  @override
  String get receiveAlsoAcceptsSubtitle =>
      'Alege ce ți se trimite. Ajunge ca bitcoin.';

  @override
  String get receivePickNetwork => 'Ce rețea?';

  @override
  String get betAdvancedSale => 'Vânzare avansată';

  @override
  String get betSaleStatusChecked => 'Starea vânzării verificată';

  @override
  String get betSaleStatusCheckedDetail =>
      'Verifică pozițiile și ordinele deschise ca să vezi rezultatul vânzării.';

  @override
  String get betSoldConfirming => 'Vândut · se confirmă';

  @override
  String get betSaleNotMatched =>
      'Nu au mai rămas cumpărători la prețul tău, așa că nu s-a vândut nimic. Unitățile tale sunt în siguranță.';

  @override
  String get betSaleFailedOnChain =>
      'Vânzarea a fost potrivită, dar nu a trecut în rețea. Unitățile sunt în continuare ale tale.';

  @override
  String betLimitSellPartial(
      String sold, String total, String price, String remaining) {
    return 'Vândute $sold din $total unități la $price. $remaining unități sunt încă de vânzare la prețul tău.';
  }

  @override
  String get betSaleSettlingNote =>
      'Se decontează în rețea. Soldul tău se actualizează imediat.';

  @override
  String get betPlacingPrediction => 'Se plasează predicția…';

  @override
  String get betMatchedConfirming => 'Potrivită · se confirmă';

  @override
  String get betSettingUpWallet => 'Se configurează portofelul de predicții…';

  @override
  String get betSetupSlow =>
      'Contul tău de Predicții încă se configurează. Poate dura un minut. Încearcă din nou în curând.';

  @override
  String get betSetupFailed =>
      'Configurarea contului tău de Predicții nu s-a putut finaliza. Banii tăi sunt în siguranță. Încearcă din nou.';

  @override
  String get betVenueBalanceRefused =>
      'Sold sau aprobare insuficiente pentru această piață. Banii tăi sunt în siguranță. Încearcă o sumă mai mică.';

  @override
  String get betVenueSettling =>
      'Polymarket încă decontează o tranzacție anterioară din soldul tău. Banii tăi sunt în siguranță. Încearcă din nou peste câteva momente.';

  @override
  String get betDepositStillConverting =>
      'Depozitul tău încă este pregătit pentru utilizare. Încearcă din nou în câteva momente.';

  @override
  String get betPreviousStillPlacing =>
      'Ultima ta predicție încă este plasată. Verifică-i starea în câteva momente.';

  @override
  String get betApprovingSpend => 'Se aprobă…';

  @override
  String betBuyPartialMarket(String bought, String total, String price) {
    return 'Cumpărate $bought din $total unități la $price. Nu mai erau vânzători la prețul tău, așa că restul nu a fost cumpărat.';
  }

  @override
  String betSellPartialMarket(String sold, String total, String price) {
    return 'Vândute $sold din $total unități la $price. Nu mai erau cumpărători la prețul tău, așa că restul nu a fost vândut.';
  }

  @override
  String betBuyPartialLimit(String bought, String total, String price) {
    return 'Cumpărate $bought din $total unități la $price. Restul așteaptă la prețul tău în Ordine deschise.';
  }

  @override
  String get betBuyNotMatched =>
      'Nu au mai rămas vânzători la prețul tău, așa că nu s-a cumpărat nimic. Banii tăi nu au fost cheltuiți.';

  @override
  String get betBuyFailedOnChain =>
      'Predicția a fost potrivită, dar nu a trecut în rețea. Banii tăi nu au fost cheltuiți.';

  @override
  String get sendAlsoSendsTo => 'Trimite și către';

  @override
  String get ledgerSellOrderType => 'Tip ordin';

  @override
  String get ledgerSellAdvancedFixedNote =>
      'Acești termeni sunt ficși. Ledger-ul verifică și semnează exact acest ordin.';

  @override
  String get betSharesToSell => 'Unități de vândut';

  @override
  String get betPricePerShare => 'Preț per unitate';

  @override
  String get betOrderDuration => 'Durată';

  @override
  String get betUntilCanceled => 'Până la anulare';

  @override
  String get advancedFillsNow => 'Se execută acum';

  @override
  String get advancedRests => 'Așteaptă în registru';

  @override
  String get betLimitOrderFilled => 'Ordinul limită a fost executat';

  @override
  String betLimitBoughtShares(String shares, String outcome, String price) {
    return 'Ai cumpărat $shares acțiuni $outcome la $price';
  }

  @override
  String betLimitPriceSteps(String step) {
    return 'Alege un preț în pași de $step.';
  }

  @override
  String betLimitPriceRange(String low, String high) {
    return 'Alege un preț între $low și $high.';
  }

  @override
  String betLimitMinimumShares(String count) {
    return 'Cel mai mic ordin aici este de $count acțiuni.';
  }

  @override
  String betSharesInOpenOrders(String count) {
    return '$count acțiuni în ordine deschise';
  }

  @override
  String betSellFreeShares(String count) {
    return 'Doar $count acțiuni sunt libere de vândut. Restul sunt în ordinele tale deschise.';
  }

  @override
  String get ordersCancelAllTitle => 'Anulezi toate ordinele?';

  @override
  String ordersCancelAllBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se elimină $count ordine deschise:',
      one: 'Se elimină 1 ordin deschis:',
    );
    return '$_temp0';
  }

  @override
  String get ordersKeep => 'Păstrează ordinele';

  @override
  String get betOrderTypeRow => 'Tip de ordin';

  @override
  String get betReservedRow => 'Rezervat';

  @override
  String get betProceedsToPredictions => 'În Predicții';

  @override
  String get betYourPosition => 'Poziția ta';

  @override
  String get betAdvancedSaleSellingAll => 'Vinzi toată poziția';

  @override
  String get moveWithdrawDestinationHint =>
      'Alege ce ajunge în contul de cheltuieli.';

  @override
  String get moveDestDollarsSubtitle => 'În soldul tău în Dolari';

  @override
  String get moveConversionOngoing => 'Conversie în curs';

  @override
  String get quotedReceiveExpired =>
      'Această adresă a expirat. Nu trimite altă plată. Verifică Activitate dacă ai plătit deja.';

  @override
  String quotedReceiveExpectedOutput(String amount) {
    return 'Estimat să primești $amount';
  }

  @override
  String get quotedReceiveWalletChanged =>
      'Contul tău s-a schimbat. Închide și începe din nou.';

  @override
  String get onetimeRefundAddressTitle => 'Adresă de returnare';

  @override
  String get optionalLabel => 'Opțional';

  @override
  String get quotedReceiveReturnsTo => 'Se returnează la';

  @override
  String activityReturnedTo(String address, String network) {
    return 'Returnat la $address pe $network';
  }

  @override
  String stepUpReasonWithdrawWithSourceFee(
      String amount, String fee, String total) {
    return 'Confirmă retragerea a $amount, cu un comision de rețea de până la $fee. Debitare maximă: $total.';
  }

  @override
  String get errorCopyActivationFeeUnavailable =>
      'Comisionul de activare a rețelei nu a putut fi verificat. Încearcă din nou.';

  @override
  String get errorCopyActivationFeeChanged =>
      'Comisionul de activare a rețelei s-a schimbat. Verifică din nou această retragere.';

  @override
  String get errorCopyActivationFeeBalanceRequired =>
      'Lasă 1 USDC disponibil pentru comisionul de activare a rețelei, apoi încearcă din nou.';

  @override
  String get salProgressPreparing => 'Se pregătește răspunsul…';

  @override
  String get salProgressReading => 'Se citește întrebarea…';

  @override
  String get salProgressConnecting => 'Se leagă detaliile…';

  @override
  String get salProgressWriting => 'Se formulează răspunsul…';

  @override
  String get salProgressChecking => 'Se verifică detaliile…';

  @override
  String get receiveOwnRefundAddress =>
      'Pentru rambursări, folosește adresa propriului portofel care nu necesită memo sau tag.';

  @override
  String get standingDepositsRefund => 'Cere rambursare';

  @override
  String get standingDepositsRefundRequested =>
      'Rambursare cerută. Încă nu a fost trimisă.';

  @override
  String get standingDepositsRefundNote =>
      'Returnează această depunere la o adresă pe care o controlezi în rețeaua sursă. Se pot aplica comisioane de rețea.';

  @override
  String get standingDepositsOperatorRefund =>
      'Această depunere are nevoie de ajutorul furnizorului ca să fie returnată.';

  @override
  String get standingDepositsUnknownRefund =>
      'Starea rambursării se verifică. Nu trimite altă cerere.';

  @override
  String get activityNeedsReturn => 'Necesită returnare';

  @override
  String get activityReturnRequested => 'Returnare cerută';

  @override
  String get betOrderAcceptedPendingFill =>
      'Ordin acceptat. Verifică pozițiile și ordinele deschise pentru execuție.';

  @override
  String get betAccountUnavailable =>
      'Contul de Predicții nu a putut fi verificat. Actualizează Predicții și încearcă din nou.';

  @override
  String get betConnectionUnavailable =>
      'Polymarket nu a putut fi accesat. Verifică conexiunea și încearcă din nou.';

  @override
  String get betConnectionSlowNotSent =>
      'Conexiunea ta este lentă și acest ordin nu a fost trimis.';

  @override
  String get betFeesUnavailable =>
      'Comisioanele de tranzacționare nu au putut fi verificate. Actualizează estimarea și încearcă din nou.';

  @override
  String get betMarketUnavailable =>
      'Această piață nu poate accepta acum acest ordin. Actualizează piața și încearcă din nou.';

  @override
  String get betOrderFormatRejected =>
      'Polymarket a respins formatul ordinului. Nu s-a plasat niciun ordin.';

  @override
  String get betBuyLiquidityUnavailable =>
      'Nu sunt suficiente unități disponibile la acest preț. Încearcă o sumă mai mică sau așteaptă.';

  @override
  String get betSideMismatchStopped =>
      'Ordinul nu corespundea părții alese, așa că nu s-a plasat nimic. Verifică alegerea și încearcă din nou.';

  @override
  String betBuyFillsUpTo(String amount) {
    return 'La acest preț se pot executa acum până la $amount. Nu s-a cumpărat nimic. Încearcă această sumă sau mai puțin.';
  }

  @override
  String betBuyPriceMoved(String price, String limit) {
    return 'Prețul a urcat la $price, peste limita ta de $limit, așa că nu s-a cumpărat nimic. Încearcă din nou la noul preț.';
  }

  @override
  String betSlipMaxAt(String price) {
    return 'Până la $price pe acțiune';
  }

  @override
  String betRetryAtPrice(String price) {
    return 'Reîncearcă la $price';
  }

  @override
  String betSellPriceMoved(String price, String limit) {
    return 'Prețul a coborât la $price, sub limita ta de $limit, așa că nu s-a vândut nimic. Încearcă din nou la noul preț.';
  }

  @override
  String get walletsInvestingAndPredictions => 'Investiții și Predicții';

  @override
  String get walletsEvmKey => 'Cheie Investiții și Predicții';

  @override
  String get walletsInvestingAccount => 'Cont de Investiții';

  @override
  String get walletsInvestingAccountNote =>
      'Fondurile de Investiții pe Hyperliquid se află la această adresă. Este adresa cheii de Investiții și Predicții. Poate fi distribuită în siguranță. Nu oferă acces la fonduri.';

  @override
  String get walletsPredictionsWallet => 'Portofel Predicții';

  @override
  String get walletsPredictionsWalletNote =>
      'Fondurile de Predicții se află în acest portofel inteligent pe Polymarket, controlat de cheia de Investiții și Predicții. Poate fi distribuit în siguranță. Nu oferă acces la fonduri.';

  @override
  String get walletsEvmNotSetUp => 'Încă neconfigurat';

  @override
  String get walletsEvmFormatStandard => 'Format standard';

  @override
  String get walletsEvmFormatLegacy => 'Format mai vechi';

  @override
  String get walletsPrivateKey => 'Cheie privată';

  @override
  String get walletsPrivateKeyWarning =>
      'Oricine are această cheie controlează fondurile tale de Investiții și Predicții. Nu o împărtăși niciodată.';

  @override
  String get walletsShowPrivateKey => 'Arată cheia';

  @override
  String get walletsPrivateKeyCopied =>
      'Cheie copiată. Clipboardul se golește în 60 de secunde.';

  @override
  String get walletsPrivateKeyUnavailable =>
      'Cheia nu a putut fi citită. Încearcă din nou.';

  @override
  String get settingsNotifications => 'Notificări';

  @override
  String get settingsNotificationsOn => 'Activate';

  @override
  String get settingsNotificationsOffTapToTurnOn =>
      'Dezactivate · Atinge pentru a le activa';

  @override
  String get settingsNotificationsOffOpenSystemSettings =>
      'Dezactivate · Activează-le din Setările dispozitivului';

  @override
  String get settingsNotificationsSystemSettingsHint =>
      'Activează notificările pentru Kute din aplicația Setări a dispozitivului.';

  @override
  String get buyUnavailableTitle => 'Cumpărare indisponibilă';

  @override
  String get buyUnavailableBody =>
      'Momentan nu există furnizori de cumpărare disponibili.';

  @override
  String get capabilityComingSoon => 'În curând.';

  @override
  String get capabilityRegionRestricted =>
      'Această funcție este restricționată în regiunea în care pare să fie conexiunea ta la internet. Dacă nu ești acolo, verifică setările VPN.';

  @override
  String get capabilityUpdateRequired =>
      'Actualizează Kute la cea mai nouă versiune ca să folosești această funcție.';

  @override
  String get capabilityDeviceRestricted =>
      'Această funcție nu este disponibilă pe acest dispozitiv.';

  @override
  String get capabilityAccountRestricted =>
      'Această funcție nu este încă disponibilă pentru contul tău.';

  @override
  String get capabilityCountryUnknown =>
      'Kute nu a putut verifica regiunea ta. Încearcă din nou.';

  @override
  String get capabilityPolicyUnavailable =>
      'Kute nu a putut verifica disponibilitatea. Încearcă din nou.';

  @override
  String get capabilityOfflineGrace =>
      'Kute nu poate fi contactat momentan. Acesta este încă disponibil conform ultimei tale verificări.';

  @override
  String get capabilityUnavailable =>
      'Această funcție nu este disponibilă momentan în Kute.';

  @override
  String leverageCapExceeded(int maxLeverage) {
    return 'Levierul peste ${maxLeverage}x nu este disponibil în regiunea ta.';
  }

  @override
  String providerRegionRestricted(String provider) {
    return '$provider este restricționat în regiunea în care pare să fie conexiunea ta la internet. Dacă nu ești acolo, verifică setările VPN.';
  }

  @override
  String providerAvailabilityUnknown(String provider) {
    return 'Disponibilitatea nu a putut fi verificată cu $provider. Încearcă din nou.';
  }

  @override
  String get tradingNotAvailableInRegion =>
      'Tranzacționarea nu este disponibilă în regiunea ta.';

  @override
  String get gateNotAvailableFromConnection =>
      'Indisponibil de pe această conexiune';

  @override
  String get gatePredictionsUnavailable => 'Predicții indisponibile';

  @override
  String get gateInvestingUnavailable => 'Investiții indisponibile';

  @override
  String get capabilityRegionTitle => 'Indisponibil în regiunea ta';

  @override
  String get capabilityNotAvailableNow => 'Indisponibil momentan';

  @override
  String capabilityRegionTitleNamed(String regions) {
    return 'Indisponibil în $regions';
  }

  @override
  String get capabilityRegionCheckVpn =>
      'Dacă nu ești acolo, verifică setările VPN.';

  @override
  String get checkConnection => 'Verifică conexiunea';

  @override
  String get gateUnavailableTitle => 'Indisponibil';

  @override
  String get ledgerInvestingUnavailable =>
      'Investițiile cu Ledger sunt momentan indisponibile.';

  @override
  String get ledgerPredictionsUnavailable =>
      'Predicțiile cu Ledger sunt momentan indisponibile.';

  @override
  String get salActionUnavailable => 'Această acțiune nu este disponibilă.';

  @override
  String get salPredictionMarketUnavailable =>
      'Această piață de predicții nu este disponibilă.';

  @override
  String get salMarketUnavailable => 'Această piață nu este disponibilă.';

  @override
  String get salOpenFromOrder =>
      'Deschide Întreabă-l pe Sal din ordin ca să folosești acea comandă.';

  @override
  String get salCouldNotOpenMarket =>
      'Piața nu a putut fi deschisă. Încearcă din nou.';

  @override
  String get sendUnsupportedAddressFormat =>
      'Format de adresă neacceptat sau invalid';

  @override
  String get errorCopyDepositTermsChanged =>
      'Condițiile de depunere s-au schimbat. Încearcă din nou.';

  @override
  String get errorCopyReusableDepositTermsChanged =>
      'Condițiile depunerii reutilizabile s-au schimbat. Folosește o adresă de depunere de unică folosință.';

  @override
  String get errorCopyFeesUnavailable =>
      'Comisioanele nu au putut fi încărcate. Încearcă din nou.';

  @override
  String get errorCopyWalletNameLength =>
      'Introdu un nume de portofel de cel mult 60 de caractere.';

  @override
  String get errorCopyUnsupportedAddressType =>
      'Alege un tip de adresă Bitcoin acceptat.';

  @override
  String get errorCopyInvalidTwelveWords =>
      'Introdu o frază de recuperare validă de 12 cuvinte.';

  @override
  String get feeUiEstimatedFees => 'Comisioane estimate';

  @override
  String get feeUiNetworkActivation => 'Activare rețea';

  @override
  String get feeUiNetworkActivationUpTo => 'Activare rețea (până la)';

  @override
  String get feeUiFeeSettingsUnavailable =>
      'Setările de comision indisponibile';

  @override
  String get fillExecutionPrice => 'Preț de execuție';

  @override
  String get fillDirection => 'Direcție';

  @override
  String get fillId => 'ID execuție';

  @override
  String get ledgerTotalWithdrawal => 'Retragere totală';

  @override
  String get hlFillLiquidated => 'Poziție lichidată';

  @override
  String get hlFillBoughtAsset => 'Activ cumpărat';

  @override
  String get hlFillSoldAsset => 'Activ vândut';

  @override
  String get hlFillOpened => 'Poziție deschisă';

  @override
  String get hlFillClosed => 'Poziție închisă';

  @override
  String get hlFillReversed => 'Poziție inversată';

  @override
  String get hlFillAdded => 'Adăugat la poziție';

  @override
  String get hlFillReduced => 'Poziție redusă';

  @override
  String get hlFillTradeFilled => 'Tranzacție executată';

  @override
  String notificationsNewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de notificări noi',
      few: '$count notificări noi',
      one: '1 notificare nouă',
    );
    return '$_temp0';
  }

  @override
  String get notificationsSheetTitle => 'Notificările tale';

  @override
  String get notificationsLoadFailedRetry =>
      'Notificările nu au putut fi încărcate. Reîncearcă';

  @override
  String get notificationsEmpty =>
      'Predicțiile decontate și tranzacțiile închise apar aici.';

  @override
  String get hlActivityRefreshFailedRetry =>
      'Tranzacțiile nu au putut fi actualizate. Reîncearcă';

  @override
  String poweredByProvider(String provider) {
    return 'Oferit de $provider';
  }

  @override
  String comingSoonWorkingOn(String title) {
    return 'Lucrăm intens ca să aducem $title în Kute. Rămâi pe aproape!';
  }

  @override
  String pendingDepositArriving(String amount) {
    return '≈ $amount pe drum · depunere în procesare';
  }

  @override
  String pendingWithdrawalLeaving(String amount) {
    return '≈ $amount în curs de ieșire · retragere în procesare';
  }

  @override
  String get btcPredictPriceToBeat => 'Preț de depășit';

  @override
  String get liveBadge => 'Live';

  @override
  String get addWalletCreateNew => 'Creează portofel nou';

  @override
  String get addWalletCreateNewSubtitle =>
      'Configurare instantă pentru cheltuieli zilnice.';

  @override
  String get addWalletRecover => 'Recuperează portofelul';

  @override
  String get addWalletRecoverSubtitle =>
      'Restaurează cu 12/24 de cuvinte seed.';

  @override
  String get addWalletSeedSignerSubtitle => 'Semnatar DIY izolat de rețea';

  @override
  String get addWalletKruxSubtitle => 'Semnatar open-source izolat de rețea';

  @override
  String get addWalletOther => 'Alt portofel';

  @override
  String get addWalletOtherSubtitle => 'Cod QR, fișier sau lipire';

  @override
  String get addWalletTrackSubtitle =>
      'Monitorizează orice adresă Bitcoin (doar vizualizare).';

  @override
  String addWalletImportDevice(String device) {
    return 'Importă $device';
  }

  @override
  String get addWalletImportWallet => 'Importă portofel';

  @override
  String get btcSetupSubtitle =>
      'Creează un portofel nou sau restaurează unul pe care îl ai deja.';

  @override
  String get btcSetupCreateSubtitle =>
      'Un portofel separat cu o frază de recuperare nouă de 12 cuvinte.';

  @override
  String get btcSetupRecoverTitle => 'Recuperează cu 12 cuvinte';

  @override
  String get btcSetupRecoverSubtitle =>
      'Restaurează portofelul Bitcoin cu fraza de recuperare.';

  @override
  String get btcSetupUnlockFirst =>
      'Deblochează Kute înainte să adaugi un portofel.';

  @override
  String get btcSetupCreateFailed =>
      'Portofelul Bitcoin nu a putut fi creat. Verifică numele și încearcă din nou.';

  @override
  String get btcSetupCreateTitle => 'Creează portofel Bitcoin';

  @override
  String get btcSetupCreateBody =>
      'Trimite și primește Bitcoin cu o frază de recuperare separată de 12 cuvinte.';

  @override
  String get btcSetupBackupTitle => 'Fă backup celor 12 cuvinte';

  @override
  String get btcSetupBackupBody =>
      'Notează-le într-un loc sigur. Ai nevoie de ele ca să recuperezi acest portofel.';

  @override
  String get btcSetupCreateOrRecover => 'Creează sau recuperează cu 12 cuvinte';

  @override
  String get kuteTagline01 =>
      'Sistemul vechi nu a fost construit pentru tine. Așa că am construit unul nou.';

  @override
  String get kuteTagline02 => 'Ei au complicat banii. Noi i-am simplificat.';

  @override
  String get kuteTagline03 =>
      'Nu ai nevoie de permisiune ca să-ți construiești averea.';

  @override
  String get kuteTagline04 => 'Banii tăi. Viitorul tău. Regulile tale.';

  @override
  String get kuteTagline05 => 'Deține puțin azi. Deține-ți viitorul mâine.';

  @override
  String get kuteTagline06 => 'Nu-ți mai închiria viitorul. Începe să-l deții.';

  @override
  String get kuteTagline07 => 'Viitorul aparține celor care îl construiesc.';

  @override
  String get kuteTagline08 => 'Nu ai rămas în urmă. Abia ai început.';

  @override
  String get kuteTagline09 => 'Lucrurile mari încep mic.';

  @override
  String get kuteTagline10 => 'Cel mai greu e să începi. Tu ai făcut-o deja.';

  @override
  String get kuteTagline11 =>
      'Zilele mai bune nu vin singure. Tu le construiești.';

  @override
  String get kuteTagline12 =>
      'Cel mai bun moment să începi a fost ieri. Al doilea cel mai bun e acum.';

  @override
  String get splashTagline => 'Schimbarea începe cu tine';

  @override
  String get shareCodeTitle => 'Invită prieteni, câștigați împreună';

  @override
  String get shareCodeStartUsing => 'Începe să folosești Kute';

  @override
  String get shareCodeSettingUp => 'Se configurează codul…';

  @override
  String get shareCodeTimedOut =>
      'Codul tău se creează. Îl găsești oricând în Setări → Program de recomandare.';

  @override
  String get referrerCaptureInvalid =>
      'Nu am putut verifica codul de invitație. Introdu-l manual dacă ai unul.';

  @override
  String get referrerCodeNotFound =>
      'Nu am găsit acest cod. Verifică-l din nou cu prietenul tău.';

  @override
  String get referrerCodeNetwork =>
      'Codul nu a putut fi verificat. Verifică conexiunea și încearcă din nou.';

  @override
  String referrerPartnerInvite(String tier) {
    return 'Invitație partener $tier';
  }

  @override
  String get referrerGotCode => 'Ai codul unui prieten?';

  @override
  String get referrerCodeAdded => 'Cod adăugat';

  @override
  String get referrerAddLater =>
      'Îl poți adăuga și mai târziu din Setări → Program de recomandare (în 7 zile).';

  @override
  String get referrerSkip => 'Omite, nu am cod';

  @override
  String get recoverBtcFailed =>
      'Portofelul Bitcoin nu a putut fi recuperat. Verifică cele 12 cuvinte și încearcă din nou.';

  @override
  String get recoverOriginalAddressType => 'Tipul de adresă original';

  @override
  String get recoverOriginalAddressTypeSubtitle =>
      'Alege tipul folosit de portofelul pe care îl restaurezi.';

  @override
  String recoverAddressesStartWith(String prefix) {
    return 'Adresele încep cu $prefix';
  }

  @override
  String recoverPasskeyCreated(String date) {
    return 'Creat $date';
  }

  @override
  String get recoverFoundOnDevice =>
      'Găsit pe acest dispozitiv. Verifică dacă soldul pare corect înainte să restaurezi.';

  @override
  String get recoverOlderVersionSection =>
      'Dintr-o versiune mai veche de pe acest telefon';

  @override
  String get recoverOlderVersionWallet => 'Portofel dintr-o versiune mai veche';

  @override
  String get recoverOlderVersionNeedsPin =>
      'Se deschide cu PIN-ul folosit de acea versiune';

  @override
  String get recoverOlderVersionIcloud => 'Salvat în iCloud Keychain';

  @override
  String get recoverOlderVersionEnterPin =>
      'Introdu PIN-ul folosit de acea versiune';

  @override
  String get recoverOlderVersionFailed =>
      'Această copie nu a putut fi restaurată.';

  @override
  String get restoreRescueOfferBody =>
      'Pe acest telefon există încă copii ale portofelelor tale dintr-o versiune mai veche a Kute. Le folosești în loc să începi de la zero?';

  @override
  String get restoreRescueOfferConfirm => 'Folosește copiile salvate';

  @override
  String recoverConfirmWallet(String wallet) {
    return 'Confirmă pentru a deschide $wallet.';
  }

  @override
  String get btcSetupCreateTitleShort => 'Creează portofel nou';

  @override
  String get btcSetupWalletNameHint => 'Numele portofelului';

  @override
  String get salControlUnavailable =>
      'Această comandă nu este disponibilă pe acest ecran.';

  @override
  String get salChatWith => 'Vorbește cu Sal';

  @override
  String get salUnavailable => 'Sal nu este disponibil acum.';

  @override
  String get salDisclaimer =>
      'Informații factuale generate de AI. Nu sunt sfaturi de investiții.';

  @override
  String get salAskQuestionHint => 'Pune o întrebare';

  @override
  String get salStopResponse => 'Oprește răspunsul';

  @override
  String get salSendQuestion => 'Trimite întrebarea';

  @override
  String get salPrivateDetailsRemoved => 'Detalii private eliminate';

  @override
  String get salPrivateInputBlocked =>
      'Elimină detaliile private, cum ar fi adrese de portofel, fraze de recuperare, adrese de email sau sume din conturile personale, apoi pune o întrebare generală.';

  @override
  String get salAlreadyAccepted =>
      'Această întrebare a fost deja acceptată. Nu a consumat încă o întrebare din limita zilnică.';

  @override
  String get salResponseStopped => 'Răspuns oprit.';

  @override
  String get salResponseStoppedEarly =>
      'Răspunsul a fost oprit înainte de final.';

  @override
  String get salResetNextDaily => 'la următoarea resetare zilnică';

  @override
  String salResetAt(String time, String day, String month) {
    return 'la $time pe $day/$month';
  }

  @override
  String salDailyLimit(String reset) {
    return 'Ai folosit întrebările de azi. Limita se resetează $reset. Poți căuta în continuare piețe.';
  }

  @override
  String salRetryInMinutes(int minutes) {
    return 'în aproximativ $minutes minute';
  }

  @override
  String get salRetryInAMinute => 'în aproximativ un minut';

  @override
  String get salRetryInAMoment => 'în câteva momente';

  @override
  String salRateLimited(String when) {
    return 'Ai atins deocamdată limita de întrebări. Întreabă din nou $when.';
  }

  @override
  String get salCouldNotCompose =>
      'Scuze, nu am reușit să formulez asta acum. Poți reformula?';

  @override
  String get salStubReceiveLightning =>
      'În Kute, atinge Primește și selectează portofelul de cheltuieli. Poți distribui adresa Lightning sau codul QR. Ca să ceri o anumită sumă, deschide „Mai multe opțiuni”, alege „Cere o anumită sumă”, introdu suma și atinge „Creează cerere”. Trimite cererea sau codul QR expeditorului. Un cont Bitcoin obișnuit, hardware sau doar de vizualizare primește on-chain. Selectează portofelul de cheltuieli ca să primești prin Lightning.';

  @override
  String get salStubReceiveBitcoin =>
      'În Kute, atinge Primește și selectează contul care trebuie să primească Bitcoin. Trimite expeditorului adresa Bitcoin sau codul QR. Portofelul de cheltuieli acceptă și Lightning. Un cont Bitcoin obișnuit primește direct on-chain.';

  @override
  String get salStubSendBuy =>
      'În Kute, atinge Primește ca să primești Bitcoin din alt portofel. Ca să cumperi, atinge Cumpărare pe ecranul Acasă și urmează pașii de cumpărare prin Cash App. Ca să trimiți, atinge Trimite, selectează contul sursă, introdu suma, apoi scanează sau lipește destinatarul în „Trimite către”. Verifică destinația și comisionul, apoi confirmă plata. Conturile Bitcoin obișnuite trimit on-chain. Portofelul de cheltuieli acceptă și Lightning. Deschiderea unei poziții în Investiții pe bitcoin nu pune Bitcoin într-un portofel.';

  @override
  String get salStubWallets =>
      'Kute are un portofel de cheltuieli pentru Bitcoin și Lightning. În Adaugă cont, „Portofel Bitcoin” creează un cont on-chain separat cu o frază de recuperare nouă de 12 cuvinte sau recuperează o frază existentă. Backupul lui apare separat în Seeds. Conturile doar de vizualizare monitorizează Bitcoin fără să stocheze chei de semnare. Păstrează toate cuvintele de recuperare private și introdu-le doar în ecranul de recuperare a portofelului, niciodată în Sal.';

  @override
  String get salStubLimitOrder =>
      'Un ordin limită stabilește prețul maxim pe care îl plătești la cumpărare sau prețul minim pe care îl accepți la vânzare. Se poate executa parțial sau poate rămâne neexecutat dacă piața nu ajunge la acel preț.';

  @override
  String get salStubLeverage =>
      'Levierul creează o expunere mai mare decât marja care susține o poziție. Amplifică atât câștigurile, cât și pierderile. Lichidarea poate avea loc când marja nu mai îndeplinește cerința de menținere a pieței.';

  @override
  String get salStubFunding =>
      'Contractele perpetue nu au scadență. Plățile de finanțare dintre pozițiile long și short ajută la menținerea prețului contractului aproape de prețul de referință. Rata și cine plătește se pot schimba.';

  @override
  String get salStubRecoveryPhrase =>
      'O frază de recuperare poate restabili accesul la un portofel. Oricine o are poate controla portofelul. Păstreaz-o privată și nu o lipi niciodată în Sal sau într-un chat de suport.';

  @override
  String get salStubApy =>
      'APY descrie un randament anualizat care include capitalizarea. O rată afișată se poate schimba și nu garantează randamente viitoare.';

  @override
  String get salStubPredictionMarket =>
      'O piață de predicții tranzacționează contracte legate de un eveniment declarat. Regulile de rezoluție publicate ale pieței stabilesc rezultatul. Prețurile reflectă activitatea de tranzacționare și nu garantează rezultatul.';

  @override
  String get salStubStocksPerps =>
      'O acțiune reprezintă o parte din proprietatea unei companii. Un contract perpetuu este un instrument derivat fără scadență și poate implica riscuri de finanțare și lichidare. Un contract perpetuu legat de o acțiune nu îți dă proprietatea asupra acțiunilor companiei.';

  @override
  String get salStubOffline =>
      'Sal nu poate obține acum informații publice actuale. Încearcă din nou în curând. Poți pune în continuare o întrebare generală despre tipuri de ordine, levier sau piețe de predicții.';

  @override
  String get salStubLiveUnavailable => 'Informațiile live nu sunt disponibile.';

  @override
  String searchNoResultsFor(String query) {
    return 'Niciun rezultat pentru „$query”';
  }

  @override
  String get searchTypeToSearchMarkets => 'Scrie ca să cauți piețe';

  @override
  String get searchMarketsHint => 'Caută piețe';

  @override
  String get searchYourWallet => 'Caută în portofel';

  @override
  String get searchNoMatchingActivity => 'Nicio activitate potrivită';

  @override
  String searchYourPosition(String outcome) {
    return 'Poziția ta · $outcome';
  }

  @override
  String searchMoreWaysToTrade(int count, String ticker) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Încă $count de moduri de a tranzacționa $ticker',
      few: 'Încă $count moduri de a tranzacționa $ticker',
      one: 'Încă 1 mod de a tranzacționa $ticker',
    );
    return '$_temp0';
  }

  @override
  String get searchSearchingMarkets => 'Se caută piețe…';

  @override
  String get searchFilterAll => 'Toate';

  @override
  String get searchSearching => 'Se caută…';

  @override
  String get salViewMarket => 'Vezi piața';

  @override
  String get salPredictionsMarket => 'Piață de Predicții';

  @override
  String get salMarket => 'Piață';

  @override
  String get salStockLinkedInvestingMarket =>
      'Piață Investiții legată de acțiuni';

  @override
  String get salCryptoInvestingMarket => 'Piață Investiții crypto';

  @override
  String get salSpotMarket => 'Piață spot';

  @override
  String get salStockLinkedSpotMarket => 'Piață spot legată de acțiuni';

  @override
  String get salInvestingMarket => 'Piață Investiții';

  @override
  String salSemanticsLabel(String label) {
    return 'Sal. $label';
  }

  @override
  String get salSectionPublicActivity => 'Activitate publică';

  @override
  String get salMarkPrice => 'Preț de marcaj';

  @override
  String get salResolutionRules => 'Reguli de rezoluție';

  @override
  String get salStockLinkedDisclaimer =>
      'Produs legat de acțiuni, nu proprietate asupra acțiunilor suport.';

  @override
  String salAsOf(String date) {
    return 'La data de $date';
  }

  @override
  String get salShowLess => 'Arată mai puțin';

  @override
  String salShowMore(int count) {
    return 'Arată încă $count';
  }

  @override
  String salTransactionDate(String date) {
    return 'Tranzacție: $date';
  }

  @override
  String salDisclosedDate(String date) {
    return 'Raportat: $date';
  }

  @override
  String get salCouldNotOpenSource => 'Această sursă nu a putut fi deschisă.';

  @override
  String get tnPredictionWon => 'Predicție câștigată';

  @override
  String get tnPredictionLost => 'Predicție pierdută';

  @override
  String get tnPredictionSettled => 'Predicție decontată';

  @override
  String get tnPredictionBought => 'Predicție cumpărată';

  @override
  String get tnPredictionSold => 'Predicție vândută';

  @override
  String get tnTradeClosedProfit => 'Tranzacție închisă pe profit';

  @override
  String get tnTradeClosed => 'Tranzacție închisă';

  @override
  String get tnClosingFill => 'Execuție de închidere';

  @override
  String get tnSettlementPayout => 'Plată la decontare';

  @override
  String get tnPositionCostBasis => 'Costul de bază al poziției';

  @override
  String get tnReturnLessCost => 'Randament minus costul de bază';

  @override
  String get tnProfitDetails => 'Detalii profit';

  @override
  String get tnFeesMayAffect =>
      'Comisioane suplimentare pot afecta profitul net';

  @override
  String get tnResult => 'Rezultat';

  @override
  String get tnCheckClaimStatus =>
      'Deschide Poziții ca să verifici starea revendicării';

  @override
  String get tnNetProfit => 'Profit net';

  @override
  String get tnTradingPnl => 'Profituri din tranzacționare';

  @override
  String get tnAllTradingFees => 'Toate comisioanele de tranzacționare';

  @override
  String get tnFunding => 'Finanțare primită / plătită';

  @override
  String get tnIncludes => 'Include';

  @override
  String get tnIncludesAllCloses =>
      'Deschiderea, închiderile parțiale și închiderea finală';

  @override
  String get tnClosedPnlExchange => 'Profituri închise (platformă)';

  @override
  String get tnFillFee => 'Comision execuție';

  @override
  String get tnFilledSize => 'Mărime executată';

  @override
  String get tnFillPrice => 'Preț de execuție';

  @override
  String get tnAccounting => 'Contabilitate';

  @override
  String get tnSeeTradeHistory =>
      'Vezi istoricul tranzacțiilor pentru toate comisioanele și finanțarea';

  @override
  String get tnClaimCredited => 'Revendicare creditată';

  @override
  String get tnAverageFillPrice => 'Preț mediu de execuție';

  @override
  String get tnTransaction => 'Tranzacție';

  @override
  String get tnFullPosition => 'Poziție completă';

  @override
  String get tnPrediction => 'Predicție';

  @override
  String txValueAtTx(String value, String change) {
    return 'Valoare la tranzacție: $value  ($change%)';
  }

  @override
  String get txTypeToken => 'Token';

  @override
  String get txTypeOnChainWithdrawal => 'Retragere on-chain';

  @override
  String get txTypeOnChain => 'On-chain';

  @override
  String get txTypeUnknown => 'Necunoscut';

  @override
  String get openInvestPlacementFailed => 'Plasare eșuată';

  @override
  String get openInvestUpdatingPosition => 'Se actualizează poziția…';

  @override
  String get openInvestOpenPredictions => 'Predicții deschise';

  @override
  String get openInvestPositionsUnavailable => 'Poziții indisponibile';

  @override
  String get openInvestNoOpenPredictions => 'Nicio predicție deschisă';

  @override
  String get openInvestNoOpenInvestments => 'Nicio investiție deschisă';

  @override
  String openInvestHeld(String amount) {
    return '$amount deținut';
  }

  @override
  String get walletNotFound => 'Portofelul nu a fost găsit';

  @override
  String get settingsSupportInfo => 'Informații de suport';

  @override
  String get settingsAppVersion => 'Versiunea aplicației';

  @override
  String get settingsAffiliateId => 'Număr de utilizator';

  @override
  String get settingsAffiliateIdNotRegistered => 'Încă neînregistrat';

  @override
  String get feeVendorLightningRouting => 'Rutare Lightning';

  @override
  String liveSince(String time) {
    return 'din $time';
  }

  @override
  String get jadeBluetoothPermission =>
      'Permisiunea Bluetooth a fost refuzată. Activeaz-o din Setări.';

  @override
  String get jadeBluetoothOff =>
      'Bluetooth nu este disponibil. Pornește Bluetooth și încearcă din nou.';

  @override
  String get jadeScanFailed => 'Căutarea Bluetooth a eșuat. Încearcă din nou.';

  @override
  String get jadeDisconnected =>
      'Jade s-a deconectat. Reconectează-l și încearcă din nou.';

  @override
  String get jadePinAuthFailed =>
      'Autentificarea cu PIN a eșuat. Încearcă din nou.';

  @override
  String get jadeNotConnected => 'Jade nu este conectat sau autentificat';

  @override
  String get jadeCancelledOnDevice =>
      'Operațiunea a fost anulată pe dispozitivul Jade.';

  @override
  String get jadeBadParams =>
      'Parametri invalizi trimiși către Jade. Încearcă din nou.';

  @override
  String get jadeCommunicationError =>
      'Eroare de comunicare cu Jade. Reconectează-l.';

  @override
  String get jadeLocked => 'Jade nu este deblocat. Introdu PIN-ul.';

  @override
  String get jadeWrongPin =>
      'PIN greșit. Atenție: 3 încercări eșuate resetează dispozitivul.';

  @override
  String get jadeNotAJade =>
      'Dispozitivul nu este un Blockstream Jade. Verifică dispozitivul.';

  @override
  String get jadeNotFound =>
      'Nu s-a găsit niciun Jade. Verifică:\n1. Jade este pornit\n2. Bluetooth este activat pe Jade și pe telefon\n\nSfat: poți folosi și Modul QR ca să scanezi xpub-ul.';

  @override
  String get jadePinServerUnreachable =>
      'Serverul PIN nu poate fi accesat. Verifică internetul sau folosește Modul QR.';

  @override
  String get jadePinServerEmpty =>
      'Serverul PIN a returnat un răspuns gol. Verifică conexiunea la internet sau încearcă Modul QR.';

  @override
  String get jadePinServerBlockstream =>
      'Serverul PIN Blockstream nu poate fi accesat. Verifică conexiunea la internet sau folosește Modul QR.';

  @override
  String get betConfirmedAppearing => 'Confirmat. Apare în predicțiile tale…';

  @override
  String get hlDepositArrivedPricesMoved =>
      'Depunerea a ajuns. Prețurile s-au mișcat de când ai confirmat. Deschide din nou ordinul ca să-l plasezi.';

  @override
  String get hlFundsTimeout =>
      'Fondurile nu au ajuns la timp. Încearcă din nou.';

  @override
  String get betAutofireFundsTimeout =>
      'Fondurile tale sunt în siguranță în soldul Polymarket, dar predicția nu a putut fi plasată automat. Deschide Predicții și atinge ca s-o plasezi din nou. Ar trebui să fie instant.';

  @override
  String get betAutofireBookUnavailable =>
      'Polymarket nu a putut fi accesat pentru plasarea predicției. Fondurile tale sunt în siguranță în soldul Polymarket. Încearcă din nou.';

  @override
  String get moveInvestingDepositsUnavailable =>
      'Depunerile în Investiții sunt temporar indisponibile.';

  @override
  String get movePredictionsWalletNotReady =>
      'Portofelul de Predicții nu este încă gata.';

  @override
  String get predictionsUnreachableNothingSent =>
      'Predicțiile nu pot fi accesate acum. Nu s-a trimis nimic. Verifică conexiunea și încearcă din nou.';

  @override
  String get moveDepositRouteUnavailable =>
      'Această rută de depunere este temporar indisponibilă. Încearcă mai târziu.';

  @override
  String get moveWalletNotReady =>
      'Portofelul nu e încă gata. Încearcă din nou în câteva momente.';

  @override
  String get moveSelectCurrency => 'Alege moneda';

  @override
  String get moveLedgerMakeFundsAvailable =>
      'Deschide Predicții și alege Fă fondurile disponibile ca să confirmi pe Ledger.';

  @override
  String get moveEstimatedConversionCost => 'Cost estimat de conversie';

  @override
  String get moveNotQuoted => 'Necotat';

  @override
  String get moveCashAppMayCharge =>
      'Cash App poate percepe comisioane suplimentare.';

  @override
  String get moveAvailableCaption => 'disponibil';

  @override
  String moveFeeAbout(String amount) {
    return 'Comision de aproximativ $amount';
  }

  @override
  String moveActionWithAmount(String action, String amount) {
    return '$action $amount';
  }

  @override
  String moveAmountFrom(String amount, String source) {
    return '$amount din $source';
  }

  @override
  String moveAmountTo(String amount, String destination) {
    return '$amount în $destination';
  }

  @override
  String get moveBankComingSoon => 'Transferurile bancare vin în curând.';

  @override
  String get moveShownBeforeSigning => 'Afișat înainte de semnare';

  @override
  String get movePurchaseFee => 'Comision de cumpărare';

  @override
  String get moveAddFunds => 'Adaugă fonduri';

  @override
  String get moveHintAWallet => 'un portofel';

  @override
  String moveHintTwo(String first, String second) {
    return '$first sau $second';
  }

  @override
  String moveHintFrom(String list) {
    return 'Alege de unde vin banii: $list.';
  }

  @override
  String get moveBuyFrom => 'Cumpără din';

  @override
  String get moveMoveFrom => 'Mută din';

  @override
  String get moveMoveTo => 'Mută în';

  @override
  String get moveSelectedBadge => 'SELECTAT';

  @override
  String durationShortMinutes(int count) {
    return '$count min';
  }

  @override
  String get predictLiveRound => 'Rundă live';

  @override
  String predictUpOrDown(String asset, int minutes) {
    return '$asset Sus sau Jos $minutes min';
  }

  @override
  String predictTargetPrice(String price) {
    return 'Țintă $price';
  }

  @override
  String get predictPastRounds => 'Runde anterioare';

  @override
  String get predictNoOpenMarketsCategory =>
      'Nicio piață deschisă în această categorie acum';

  @override
  String predictSharesCount(String count) {
    return '$count unități';
  }

  @override
  String predictStartsIn(String time) {
    return 'Începe în $time';
  }

  @override
  String predictLiveEndsIn(String time) {
    return 'Live · Se încheie în $time';
  }

  @override
  String predictEndsIn(String time) {
    return 'Se încheie în $time';
  }

  @override
  String get predictYesChance => 'Șanse Da';

  @override
  String predictOutcomeLeading(String outcome) {
    return '$outcome conduce';
  }

  @override
  String get betSlipBalanceUpdating => 'Se actualizează soldul…';

  @override
  String betSlipAvailableAmount(String amount) {
    return 'Disponibil $amount';
  }

  @override
  String get betSlipAdvancedTitle => 'Predicție avansată';

  @override
  String betSlipLimitAt(String price) {
    return 'Limită · $price';
  }

  @override
  String get betSlipLimitExplainer =>
      'Așteaptă la prețul tău până se execută sau până îl anulezi. Este posibil să nu se execute niciodată.';

  @override
  String betSlipMarketExplainer(String slippage) {
    return 'Se execută imediat la prețul curent al pieței, plătind cu până la $slippage% mai mult dacă prețul se mișcă înainte de execuție.';
  }

  @override
  String get slipExpertSettings => 'Setări expert';

  @override
  String get betSlipEstimatedShares => 'Unități estimate';

  @override
  String get betSlipFromPredictions => 'Din Predicții';

  @override
  String marketCardStartsIn(String time) {
    return 'Începe în $time';
  }

  @override
  String marketCardStartsOn(String date) {
    return 'Începe $date';
  }

  @override
  String get marketCardSoon => 'curând';

  @override
  String get pmOrdersConnectLedger =>
      'Conectează tranzacționarea Predicții pentru acest Ledger ca să încarci ordinele.';

  @override
  String get pmOrdersCancelAllFailed =>
      'Nu s-au putut anula toate ordinele. Încearcă din nou.';

  @override
  String get ordersCancelAll => 'Anulează tot';

  @override
  String get betHistoryTitle => 'Istoric predicții';

  @override
  String get betHistoryEmpty => 'Încă nu ai predicții';

  @override
  String get betHistoryEmptyBody =>
      'Predicțiile plasate, câștigate și pierdute vor apărea aici.';

  @override
  String groupNoMatchesIn(String title) {
    return 'Niciun rezultat în $title';
  }

  @override
  String groupSearchIn(String title) {
    return 'Caută în $title';
  }

  @override
  String get clearRulesTitle => 'Regulile pieței';

  @override
  String get clearRulesUnavailable =>
      'Regulile complete de rezoluție nu au putut fi încărcate acum. Poți închide totuși această poziție.';

  @override
  String get marketResolved => 'Piață rezolvată';

  @override
  String get slipDependsOnPosition => 'Depinde de poziția deschisă';

  @override
  String get slipEnterLimitPrice => 'Introdu un preț limită.';

  @override
  String get slipEnterStartEndPrices =>
      'Introdu prețul de început și de sfârșit.';

  @override
  String get slipScaleMinOrders => 'Scale necesită cel puțin 2 ordine.';

  @override
  String get slipTwapDurationRange =>
      'Durata trebuie să fie între 5 minute și 7 zile.';

  @override
  String get slipEnterTriggerPrice => 'Introdu un preț de declanșare.';

  @override
  String get slipTpAboveEntry =>
      'Take-profit trebuie să fie peste prețul de intrare.';

  @override
  String get slipTpBelowEntry =>
      'Take-profit trebuie să fie sub prețul de intrare.';

  @override
  String get slipSlBelowEntry =>
      'Stop-loss trebuie să fie sub prețul de intrare.';

  @override
  String get slipSlAboveEntry =>
      'Stop-loss trebuie să fie peste prețul de intrare.';

  @override
  String get slipTrailingBelow100 => 'Introdu o distanță de urmărire sub 100%.';

  @override
  String get slipEnterTrailingDistance => 'Introdu o distanță de urmărire.';

  @override
  String get slipEnterActivationPrice => 'Introdu un preț de activare.';

  @override
  String slipYouHold(String size, String coin, String value) {
    return 'Deții $size $coin ($value).';
  }

  @override
  String slipYouHoldNone(String coin) {
    return 'Nu deții $coin de vândut.';
  }

  @override
  String get slipWaitingForPrice => 'Se așteaptă un preț…';

  @override
  String slipAdvancedTitle(String side, String coin) {
    return '$side $coin · Avansat';
  }

  @override
  String get slipMarketOrder => 'Ordin la piață';

  @override
  String get slipLimitOrder => 'Ordin limită';

  @override
  String get slipReduceOnly => 'Doar reducere';

  @override
  String get slipTakeProfitStopLoss => 'Take profit / stop loss';

  @override
  String get slipPostOnly => 'Post only';

  @override
  String slipMaxSlippageSummary(String percent) {
    return 'Alunecare max. $percent%';
  }

  @override
  String get slipScaleOrder => 'Ordin scale';

  @override
  String get slipStopLimit => 'Stop limită';

  @override
  String get slipStopMarket => 'Stop la piață';

  @override
  String get slipTakeLimit => 'Take limită';

  @override
  String get slipTakeMarket => 'Take la piață';

  @override
  String get slipTwapOrder => 'Ordin TWAP';

  @override
  String get slipScale => 'Scale';

  @override
  String get slipProtectPosition => 'Protejează această poziție';

  @override
  String get slipAttachTrailing => 'Adaugă trailing stop';

  @override
  String get slipTrailingExplainLong =>
      'Urmărește maximul și vinde poziția când prețul scade cu distanța ta. Se plasează imediat ce ordinul se execută.';

  @override
  String get slipTrailingExplainShort =>
      'Urmărește minimul și răscumpără poziția când prețul crește cu distanța ta. Se plasează imediat ce ordinul se execută.';

  @override
  String get slipPercent => 'Procent';

  @override
  String get slipDistancePercent => 'Distanță (%)';

  @override
  String get slipDistance => 'Distanță';

  @override
  String get slipActivationPrice => 'Preț de activare';

  @override
  String get slipStartFollowingAtPrice => 'Începe urmărirea de la un preț';

  @override
  String slipTrailingNotPlaced(String reason) {
    return 'Ordinul s-a executat, dar trailing stop-ul nu a fost plasat: $reason';
  }

  @override
  String get slipCross => 'Cross';

  @override
  String get slipIsolated => 'Izolat';

  @override
  String slipMaxLeverage(String leverage) {
    return 'Max ${leverage}x';
  }

  @override
  String get slipIsolatedOnly =>
      'Doar marjă izolată. Această piață nu acceptă marjă cross.';

  @override
  String slipHeld(String amount) {
    return 'Deținut: $amount';
  }

  @override
  String get slipTotalMargin => 'Marjă totală';

  @override
  String get slipStartPrice => 'Preț de început';

  @override
  String get slipEndPrice => 'Preț de sfârșit';

  @override
  String get slipNumberOfOrders => 'Număr de ordine';

  @override
  String get slipTwapMinutes => 'Durată (minute, min. 5)';

  @override
  String get slipRandomizeTiming => 'Randomizează momentul sub-ordinelor';

  @override
  String get slipTriggerPrice => 'Preț de declanșare';

  @override
  String get slipPostOnlyOption => 'Post-only (maker, ALO)';

  @override
  String get slipReduceOnlyOption =>
      'Doar reducere (nu deschide niciodată o poziție nouă)';

  @override
  String get slipTimeInForce => 'Valabilitate';

  @override
  String get slipAttachTpSl => 'Adaugă take-profit / stop-loss';

  @override
  String get slipTakeProfitPrice => 'Preț take-profit';

  @override
  String get slipStopLossPrice => 'Preț stop-loss';

  @override
  String get slipVerbBuys => 'cumpără';

  @override
  String get slipVerbSells => 'vinde';

  @override
  String get slipVerbGoesLong => 'deschide long pe';

  @override
  String get slipVerbGoesShort => 'deschide short pe';

  @override
  String get slipMarginCross => 'cross';

  @override
  String get slipMarginIsolated => 'izolată';

  @override
  String slipLeverageSuffix(String leverage, String mode) {
    return ' cu levier ${leverage}x și marjă $mode';
  }

  @override
  String get slipReduceSentence =>
      ' Poate doar să reducă poziția, niciodată să deschidă una.';

  @override
  String get slipTpSlSentence =>
      ' Are atașate un take-profit și un stop-loss care închid poziția când sunt atinse.';

  @override
  String slipAction(String verb, String coin, String leverage) {
    return '$verb $coin$leverage';
  }

  @override
  String slipSliceAction(String verb, String coin, String leverage) {
    return '$verb o parte din $coin$leverage';
  }

  @override
  String slipExplainMarket(String slippage, String action, String extra) {
    return 'Se execută acum la cel mai bun preț disponibil, la cel mult $slippage% față de prețul curent. Ordinul $action.$extra';
  }

  @override
  String get slipTifIoc => ' Orice parte neexecutată imediat se anulează.';

  @override
  String get slipTifAlo =>
      ' Stă doar în registrul de ordine (post-only), deci plătește comisionul de maker.';

  @override
  String get slipTifGtc =>
      ' Stă în registrul de ordine până se execută sau se anulează.';

  @override
  String slipExplainLimit(String price, String action, String extra) {
    return 'Așteaptă la $price și se execută doar la acest preț sau mai bun. Ordinul $action.$extra';
  }

  @override
  String slipExplainScale(
      int count, String start, String end, String action, String extra) {
    return 'Plasează $count ordine limită distribuite între $start și $end. Fiecare $action.$extra';
  }

  @override
  String slipExplainTwap(int minutes, String action, String extra) {
    return 'Împarte ordinul în ordine mici la piață pe parcursul a $minutes minute, ca să urmărească prețul mediu. Ordinul $action.$extra';
  }

  @override
  String slipExplainStopMarket(
      String coin, String trigger, String action, String extra) {
    return 'Așteaptă până când $coin se tranzacționează la $trigger, apoi trimite un ordin la piață care $action.$extra';
  }

  @override
  String slipExplainStopLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return 'Așteaptă până când $coin se tranzacționează la $trigger, apoi plasează un ordin limită la $limit care $action.$extra';
  }

  @override
  String slipExplainTakeMarket(
      String coin, String trigger, String action, String extra) {
    return 'Ia profitul: când $coin ajunge la $trigger, un ordin la piață $action.$extra';
  }

  @override
  String slipExplainTakeLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return 'Ia profitul: când $coin ajunge la $trigger, un ordin limită la $limit $action.$extra';
  }

  @override
  String get slipPositionValue => 'Valoarea poziției';

  @override
  String get slipEstLiquidation => 'Lichidare est.';

  @override
  String get slipNotional => 'Valoare nominală';

  @override
  String get slipEstEntry => 'Intrare est.';

  @override
  String get slipRange => 'Interval';

  @override
  String slipLegsCount(int count) {
    return '$count ordine';
  }

  @override
  String get slipOver => 'Pe parcursul';

  @override
  String slipMinutesValue(int minutes) {
    return '$minutes min';
  }

  @override
  String get slipTrigger => 'Declanșare';

  @override
  String get slipLiqNoteCross =>
      'Estimat pe baza capitalului din cont, a levierului și a marjei de menținere Hyperliquid (jumătate din marja inițială la levierul maxim). Alte poziții, comisioanele și finanțarea îl modifică. Platforma stabilește valoarea finală după execuție.';

  @override
  String get slipLiqNoteIsolated =>
      'Estimat pe baza marjei, a levierului și a marjei de menținere Hyperliquid (jumătate din marja inițială la levierul maxim). Comisioanele, finanțarea și nivelurile pentru poziții mari îl modifică. Platforma stabilește valoarea finală după execuție.';

  @override
  String slipWideSpread(String percent) {
    return 'Spread mare: $percent%. Ordinele la piață aici se pot executa vizibil departe de prețul mediu.';
  }

  @override
  String slipCtaLimit(String side, String coin) {
    return 'Plasează $side $coin limită';
  }

  @override
  String slipCtaScale(int count, String side) {
    return 'Plasează $count ordine $side eșalonate';
  }

  @override
  String slipCtaTwap(int minutes) {
    return 'Pornește TWAP · $minutes min';
  }

  @override
  String get slipCtaStop => 'Plasează ordin stop';

  @override
  String get slipCtaTakeProfit => 'Plasează take-profit';

  @override
  String get closeMarketUnavailable =>
      'Piață indisponibilă. Încearcă mai târziu.';

  @override
  String get closeOrderDetailsUnavailable =>
      'Detaliile ordinului nu sunt disponibile pentru această piață.';

  @override
  String closeTitle(String coin) {
    return 'Închide $coin';
  }

  @override
  String closeNowPercent(int percent) {
    return 'Închide $percent% acum';
  }

  @override
  String get closeMarketCta => 'Închide la piață';

  @override
  String get closeLimitCta => 'Închide cu limită';

  @override
  String get closeStopMarketCta => 'Închide cu stop la piață';

  @override
  String get closeStopLimitCta => 'Închide cu stop limită';

  @override
  String get closeTakeMarketCta => 'Închide cu take la piață';

  @override
  String get closeTakeLimitCta => 'Închide cu take limită';

  @override
  String get closeTwapCta => 'Închide cu TWAP';

  @override
  String get closeTwapMinutes => 'Durată (minute, 5–10080)';

  @override
  String get trailingClose => 'Închide';

  @override
  String get trailingFollowsLowBuys =>
      'Urmărește minimul, apoi cumpără când prețul crește cu distanța de urmărire.';

  @override
  String get trailingFollowsHighSells =>
      'Urmărește maximul, apoi vinde când prețul scade cu distanța de urmărire.';

  @override
  String get trailingDistance => 'Distanță de urmărire';

  @override
  String get trailingDistanceUsd => 'Distanță (USD)';

  @override
  String get trailingActivationPriceUsd => 'Preț de activare (USD)';

  @override
  String get trailingPlace => 'Plasează trailing stop';

  @override
  String get hlOrdersEmpty =>
      'Niciun ordin în așteptare.\nOrdinele care nu se execută imediat apar aici.';

  @override
  String get hlOrdersStop => 'Stop';

  @override
  String get hlOrdersReduceOnly => 'Doar reducere';

  @override
  String get hlOrdersTrailingStopMarket => 'Trailing stop la piață';

  @override
  String get hlNoHistoryYet => 'Încă nu există istoric';

  @override
  String get hlClosePosition => 'Închide poziția';

  @override
  String get hlLongsPayShorts => 'Long plătește short';

  @override
  String get hlShortsPayLongs => 'Short plătește long';

  @override
  String get hlChartEntry => 'Intrare';

  @override
  String get hlChartLiq => 'Lich.';

  @override
  String hlChartYourEntry(String price) {
    return 'Intrarea ta $price';
  }

  @override
  String hlChartLiquidationCaption(String price) {
    return 'Lichidare $price';
  }

  @override
  String get hlPositionYouPutIn => 'Ai investit';

  @override
  String hlPositionLeverage(String leverage) {
    return 'Levier ${leverage}x';
  }

  @override
  String get hlPositionNoLeverage => 'Fără levier';

  @override
  String hlPositionWorthNow(String amount) {
    return 'Valorează acum $amount';
  }

  @override
  String hlPositionProfit(String amount, String percent) {
    return 'Profit $amount ($percent)';
  }

  @override
  String hlPositionLoss(String amount, String percent) {
    return 'Pierdere $amount ($percent)';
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
  String get hlBuyLimit => 'Limită cumpărare';

  @override
  String get hlSellLimit => 'Limită vânzare';

  @override
  String get hlOrderBookUnavailable => 'Registrul de ordine nu e disponibil';

  @override
  String get hlOrderBook => 'Registru de ordine';

  @override
  String get hlEmptyBook => 'Registru gol';

  @override
  String get hlSpread => 'Spread';

  @override
  String get hlRecentTrades => 'Tranzacții recente';

  @override
  String get hlWaitingNextTrade => 'Se așteaptă următoarea tranzacție';

  @override
  String get hlMark => 'Marcaj';

  @override
  String get hlOpenInterest => 'Interes deschis';

  @override
  String get hlFunding => 'Finanțare';

  @override
  String hlChartBoughtSize(String size) {
    return 'Cumpărat $size';
  }

  @override
  String hlChartSoldSize(String size) {
    return 'Vândut $size';
  }

  @override
  String get hlChartYouTraded => 'Ai tranzacționat aici';

  @override
  String get hlChartYouBought => 'Ai cumpărat aici';

  @override
  String get hlChartYouSold => 'Ai vândut aici';

  @override
  String hlChartOpenedLong(String size) {
    return 'Long deschis $size';
  }

  @override
  String hlChartOpenedShort(String size) {
    return 'Short deschis $size';
  }

  @override
  String hlChartAddedLong(String size) {
    return 'Adăugat la long $size';
  }

  @override
  String hlChartAddedShort(String size) {
    return 'Adăugat la short $size';
  }

  @override
  String hlChartReducedLong(String size) {
    return 'Long redus $size';
  }

  @override
  String hlChartReducedShort(String size) {
    return 'Short redus $size';
  }

  @override
  String hlChartClosedLong(String size) {
    return 'Long închis $size';
  }

  @override
  String hlChartClosedShort(String size) {
    return 'Short închis $size';
  }

  @override
  String hlChartFlippedLong(String size) {
    return 'Întors pe long $size';
  }

  @override
  String hlChartFlippedShort(String size) {
    return 'Întors pe short $size';
  }

  @override
  String hlChartLiquidatedSize(String size) {
    return 'Lichidat $size';
  }

  @override
  String get hlChartYouWentLong => 'Ai intrat long aici';

  @override
  String get hlChartYouWentShort => 'Ai intrat short aici';

  @override
  String get hlChartYouClosedHere => 'Ai închis aici';

  @override
  String get hlWithdrawalsUnavailable =>
      'Retragerile sunt temporar indisponibile. Încearcă mai târziu.';

  @override
  String get hlNoMarketsNow => 'Nicio piață de afișat acum';

  @override
  String hlChartFillTitle(String action, String coin, String price) {
    return '$action$coin la $price';
  }

  @override
  String get ledgerSummaryOrder => 'Ordin';

  @override
  String get ledgerSummaryReduceOnly => 'Doar reducere';

  @override
  String get ledgerSummaryTrailingDistance => 'Distanță de urmărire';

  @override
  String get ledgerSummaryActivation => 'Activare';

  @override
  String get ledgerSummaryImmediately => 'Imediat';

  @override
  String get ledgerSummaryActivationFeeMax =>
      'Comision de activare a rețelei (maxim)';

  @override
  String get ledgerActionMakeFundsAvailable =>
      'Fă fondurile disponibile pentru retragere';

  @override
  String get ledgerActionWithdrawToBitcoin =>
      'Retrage în portofelul Bitcoin de pe Ledger';

  @override
  String ledgerTrailingStopSubtitle(String side, String size) {
    return '$side · Trailing stop · $size';
  }

  @override
  String get ledgerFiveMinuteMarkets => 'Piețe de 5 minute';

  @override
  String get builderSetAmount => 'Setează suma';

  @override
  String get builderOrderNotPlaced => 'Ordinul nu a putut fi plasat.';

  @override
  String get builderBetNotPlaced => 'Predicția nu a putut fi plasată.';

  @override
  String get builderMarketGone => 'Această piață nu mai este disponibilă.';

  @override
  String get builderStepBuild => 'Construiește portofoliul';

  @override
  String get builderStepAmounts => 'Setează sumele';

  @override
  String get builderStepReview => 'Verifică și plasează';

  @override
  String get builderClearSearch => 'Șterge căutarea';

  @override
  String get builderSearchCoinsStocks => 'Caută monede și acțiuni';

  @override
  String get builderNoMarketsNow => 'Nicio piață acum.';

  @override
  String get builderNoMarketsFound => 'Nu s-a găsit nicio piață.';

  @override
  String get builderMarketsLoadFailed =>
      'Piețele nu au putut fi încărcate. Încearcă mai târziu.';

  @override
  String get builderSelectMarkets => 'Selectează piețe';

  @override
  String builderContinueSelected(int count) {
    return 'Continuă · $count selectate';
  }

  @override
  String get builderChooseMarkets =>
      'Alege piețe ca să-ți construiești portofoliul.';

  @override
  String get builderReviewPortfolio => 'Verifică portofoliul';

  @override
  String builderEditAmountSemantics(String amount) {
    return 'Editează suma, $amount';
  }

  @override
  String builderBuySpot(String coin) {
    return 'Cumpără $coin · Spot';
  }

  @override
  String get builderRemoveMarket => 'Elimină piața';

  @override
  String builderFailedCount(int count) {
    return '$count eșuate. Vezi detaliile de mai sus.';
  }

  @override
  String get builderAllPlaced => 'Totul a fost plasat.';

  @override
  String builderAddToContinue(String amount) {
    return 'Adaugă $amount pentru a continua.';
  }

  @override
  String builderPlacingProgress(int done, int total) {
    return 'Se plasează $done din $total';
  }

  @override
  String builderDoneOfTotal(int done, int total) {
    return '$done din $total';
  }

  @override
  String builderDepositTo(String pool) {
    return 'Depune în $pool';
  }

  @override
  String builderPlacePredictions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Plasează $count de predicții',
      few: 'Plasează $count predicții',
      one: 'Plasează 1 predicție',
    );
    return '$_temp0';
  }

  @override
  String builderPlaceOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Plasează $count de ordine',
      few: 'Plasează $count ordine',
      one: 'Plasează 1 ordin',
    );
    return '$_temp0';
  }

  @override
  String builderAvailableIn(String amount, String pool) {
    return '$amount disponibil în $pool';
  }

  @override
  String get importEnterXpub => 'Introdu un xPub';

  @override
  String get importInvalidXpub => 'Format invalid de cheie publică extinsă';

  @override
  String importAlreadyImported(String name) {
    return 'Acest portofel este deja importat ca \"$name\"';
  }

  @override
  String get importEnterAddress => 'Introdu o adresă Bitcoin';

  @override
  String get importInvalidAddress => 'Format invalid de adresă Bitcoin';

  @override
  String get pdfNotTaxShort =>
      'Nu este un document fiscal. Doar orientativ, pentru uz personal.';

  @override
  String pdfPage(String number) {
    return 'Pagina $number';
  }

  @override
  String pdfPageOf(String number, String count) {
    return 'Pagina $number din $count';
  }

  @override
  String get pdfTotalReceived => 'Total primit';

  @override
  String get pdfTotalSent => 'Total trimis';

  @override
  String get pdfNetFlow => 'Flux net';

  @override
  String get pdfOpeningBalance => 'Sold inițial';

  @override
  String pdfBefore(String date) {
    return 'Înainte de $date';
  }

  @override
  String get pdfStartOfHistory => 'Începutul istoricului';

  @override
  String get pdfClosingBalance => 'Sold final';

  @override
  String get pdfOpeningPlusNet => 'Sold inițial plus flux net';

  @override
  String get pdfFeesPaid => 'Comisioane plătite';

  @override
  String pdfPlusVenueFees(String amount) {
    return 'Plus $amount comisioane de platformă';
  }

  @override
  String get pdfInvestingRealizedPnl => 'PnL realizat Investiții';

  @override
  String get pdfPredictionsNet => 'Net Predicții';

  @override
  String get pdfSellsClaimsMinusBets =>
      'Vânzări și revendicări minus predicții';

  @override
  String get pdfPredictionsClaimed => 'Predicții revendicate';

  @override
  String pdfPlacedInBets(String amount) {
    return '$amount plasat în predicții';
  }

  @override
  String get pdfLargestTransaction => 'Cea mai mare tranzacție';

  @override
  String get pdfSummary => 'Rezumat';

  @override
  String get pdfSummaryDesc =>
      'Totaluri pe perioadă, solduri, comisioane și rezultate realizate';

  @override
  String get pdfYearlyBreakdown => 'Defalcare anuală';

  @override
  String get pdfYearlyDesc => 'Totaluri anuale și trimestriale pe categorii';

  @override
  String get pdfPortfolioOverview => 'Prezentare portofoliu';

  @override
  String get pdfPortfolioDesc =>
      'Alocarea pe portofele și distribuția tipurilor de tranzacții';

  @override
  String get pdfActivityAnalysis => 'Analiza activității';

  @override
  String get pdfActivityDesc => 'Tipare de volum și indicatori cheie';

  @override
  String get pdfActivityLedger => 'Registrul activității';

  @override
  String get pdfLedgerDesc =>
      'Tabele pe platforme cu fiecare înregistrare din perioadă';

  @override
  String get pdfActivityReport => 'Raport de activitate';

  @override
  String pdfPeriodRange(String from, String to) {
    return '$from – $to';
  }

  @override
  String get pdfGenerated => 'Generat';

  @override
  String get pdfWallets => 'Portofele';

  @override
  String get pdfTransactions => 'Tranzacții';

  @override
  String get pdfDays => 'Zile';

  @override
  String get pdfBtcPrice => 'Preț BTC';

  @override
  String get pdfExecutiveSummary => 'Rezumat executiv';

  @override
  String get pdfContents => 'Cuprins';

  @override
  String pdfCoversOne(String venue) {
    return 'Include $venue.';
  }

  @override
  String pdfCoversMany(String list, String last) {
    return 'Include $list și $last.';
  }

  @override
  String get pdfYear => 'An';

  @override
  String get pdfReceived => 'Primit';

  @override
  String get pdfReceivedUsd => 'Primit (USD)';

  @override
  String get pdfSent => 'Trimis';

  @override
  String get pdfSentUsd => 'Trimis (USD)';

  @override
  String get pdfTxs => 'Tx';

  @override
  String get pdfCategory => 'Categorie';

  @override
  String get pdfValueUsd => 'Valoare (USD)';

  @override
  String get pdfShare => 'Pondere';

  @override
  String get pdfAnnualSummary => 'Rezumat anual';

  @override
  String pdfQuarterlyBreakdown(String year) {
    return 'Defalcare trimestrială ($year)';
  }

  @override
  String get pdfCategoryBreakdown => 'Defalcare pe categorii';

  @override
  String get pdfNotTaxTitle => 'Nu este un document fiscal';

  @override
  String get pdfTaxAdvice =>
      'Consultă un specialist fiscal calificat pentru îndrumare privind obligațiile de raportare din jurisdicția ta. Valorile tranzacțiilor afișate pot să nu reflecte valoarea fiat exactă de la momentul fiecărei tranzacții.';

  @override
  String get pdfNoActivity => 'Nicio activitate';

  @override
  String get pdfNet => 'Net';

  @override
  String get pdfWallet => 'Portofel';

  @override
  String pdfAsOf(String date) {
    return 'La data de $date';
  }

  @override
  String get pdfWalletAllocation => 'Alocare pe portofele';

  @override
  String get pdfTransactionTypes => 'Tipuri de tranzacții';

  @override
  String get pdfWalletBreakdown => 'Defalcare pe portofele';

  @override
  String get pdfType => 'Tip';

  @override
  String get pdfBalance => 'Sold';

  @override
  String get pdfAllocation => 'Alocare';

  @override
  String get pdfWalletTracked => 'Urmărit';

  @override
  String get pdfWalletHardware => 'Hardware';

  @override
  String get pdfWalletWatchOnly => 'Doar vizualizare';

  @override
  String get pdfWalletStandard => 'Standard';

  @override
  String get pdfKeyMetrics => 'Indicatori cheie';

  @override
  String get pdfMostActiveWallet => 'Cel mai activ portofel';

  @override
  String get pdfMostActiveMonth => 'Cea mai activă lună';

  @override
  String get pdfLargestReceive => 'Cea mai mare primire';

  @override
  String get pdfLargestSend => 'Cea mai mare trimitere';

  @override
  String get pdfMedianTx => 'Mărime mediană tx';

  @override
  String get pdfActiveMonths => 'Luni active';

  @override
  String get pdfActivityByDay => 'Activitate pe zile';

  @override
  String pdfLedgerIntro(String from, String to) {
    return '$from – $to. Comenzile de schimb și bancare arată ambele active. Transferurile lor de decontare apar separat.';
  }

  @override
  String get pdfLedgerContinued => 'Registrul activității (continuare)';

  @override
  String get pdfDate => 'Data';

  @override
  String get pdfMarket => 'Piață';

  @override
  String get pdfDetails => 'Detalii';

  @override
  String get pdfAmountUsd => 'Sumă (USD)';

  @override
  String get pdfAmount => 'Sumă';

  @override
  String get pdfRealizedPnl => 'PnL realizat';

  @override
  String get pdfFiatUsd => 'Fiat (USD)';

  @override
  String get pdfFee => 'Comision';

  @override
  String get pdfStatus => 'Stare';

  @override
  String get pdfNoBalanceData => 'Nu există date despre sold';

  @override
  String get pdfWeekdaysShort => 'Lun,Mar,Mie,Joi,Vin,Sâm,Dum';

  @override
  String get pdfVenueInvesting => 'Investiții (Hyperliquid)';

  @override
  String get pdfVenuePredictions => 'Predicții (Polymarket)';

  @override
  String get pdfOther => 'Altele';

  @override
  String pdfRowSent(String rail) {
    return '$rail trimis';
  }

  @override
  String pdfRowReceived(String rail) {
    return '$rail primit';
  }

  @override
  String pdfRowPurchase(String provider) {
    return 'Cumpărare $provider';
  }

  @override
  String pdfRowSwap(String provider) {
    return 'Schimb $provider';
  }

  @override
  String get pdfRowUnclaimedDeposit => 'Depunere nerevendicată';

  @override
  String get pdfRowBankPurchase => 'Cumpărare bancară';

  @override
  String get pdfRowBankWithdrawal => 'Retragere bancară';

  @override
  String get pdfRowBitcoinDeposit => 'Depunere Bitcoin';

  @override
  String get pdfRowPredictionsReceived => 'Primit în Predicții';

  @override
  String get pdfRowPredictionsDeposit => 'Depunere Predicții';

  @override
  String get pdfRowPredictionsWithdrawal => 'Retragere Predicții';

  @override
  String get pdfRowPredictionsBuy => 'Cumpărare Predicții';

  @override
  String get pdfRowPredictionsSell => 'Vânzare Predicții';

  @override
  String get pdfRowPredictionsClaim => 'Revendicare Predicții';

  @override
  String get pdfCatExchange => 'Schimb';

  @override
  String get pdfStatusConfirmed => 'Confirmat';

  @override
  String get pdfStatusPending => 'În așteptare';

  @override
  String get pdfStatusUnclaimed => 'Nerevendicat';

  @override
  String get pdfStatusCompleted => 'Finalizat';

  @override
  String get pdfStatusFilled => 'Executat';

  @override
  String get pdfStatusFailed => 'Eșuat';

  @override
  String pdfFillsFees(int count, String fees) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de execuții',
      few: '$count execuții',
      one: '1 execuție',
    );
    return '$_temp0, comisioane $fees';
  }

  @override
  String pdfEntriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de înregistrări',
      few: '$count înregistrări',
      one: '1 înregistrare',
    );
    return '$_temp0';
  }

  @override
  String pdfBtcPriceSuffix(String price) {
    return '. Preț BTC $price';
  }

  @override
  String pdfTxCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de tx',
      few: '$count tx',
      one: '1 tx',
    );
    return '$_temp0';
  }

  @override
  String pdfEntriesNet(String entries, String net) {
    return '$entries, net $net';
  }

  @override
  String get pdfDisclaimer =>
      'Acest raport este doar orientativ, pentru uz personal. Nu este un document fiscal și poate fi incomplet sau inexact.';

  @override
  String pdfShareSubject(String disclaimer) {
    return 'Raport de activitate kute. $disclaimer';
  }

  @override
  String get hlChartRangeMax => 'Max';

  @override
  String get hlBookPrice => 'Preț';

  @override
  String get hlBookSize => 'Mărime';

  @override
  String get hl24hHigh => 'Maxim 24h';

  @override
  String get hl24hLow => 'Minim 24h';

  @override
  String get hl24hVolume => 'Volum 24h';

  @override
  String hlFundingIn(int minutes) {
    return 'în $minutes min';
  }

  @override
  String hlFundingRateLine(String payer, String hourly, String annual) {
    return '$payer $hourly/oră (≈ $annual anualizat)';
  }

  @override
  String get chartIndFundingNote => 'Plăți între long și short';

  @override
  String chartFundingNow(String hourly, String annual, String countdown) {
    return '$hourly/oră (≈ $annual anualizat) · $countdown';
  }

  @override
  String chartFundingCumulative(String value) {
    return 'Cumulat $value';
  }

  @override
  String get chartFundingEmpty => 'Nicio finanțare pentru aceste date';

  @override
  String get chartFundingError => 'Finanțarea nu s-a putut încărca';

  @override
  String get hlWideSpreadAck =>
      'Înțeleg că această piață are acum un spread foarte mare.';

  @override
  String hlTwapOver(String size, int minutes) {
    return 'TWAP · $size în $minutes min';
  }

  @override
  String get ledgerNoPositionsYet => 'Încă nu ai poziții';

  @override
  String get pdfFooterTagline => 'kute. Portofel Bitcoin în custodie proprie.';

  @override
  String get psbtShareText => 'Semnează această tranzacție';

  @override
  String get usdSendAddressUnsupported =>
      'Dolarii nu pot fi trimiși la această adresă.';

  @override
  String get usdSendConvertedFromDollars => 'Convertit din dolarii tăi';

  @override
  String get polyPillTrending => 'În tendințe';

  @override
  String get polyPillBreaking => 'De ultimă oră';

  @override
  String get polyPillNew => 'Noi';

  @override
  String get polyPillLive => 'Live';

  @override
  String get polyPillPolitics => 'Politică';

  @override
  String get polyPillSports => 'Sport';

  @override
  String get polyPillCrypto => 'Crypto';

  @override
  String get polyPillEconomy => 'Economie';

  @override
  String get polyPillWorld => 'Lume';

  @override
  String get polyPillMore => 'Mai mult';

  @override
  String get polySubAll => 'Toate';

  @override
  String get polySub5m => '5 min';

  @override
  String get polySub15m => '15 min';

  @override
  String get polySub1h => '1 oră';

  @override
  String get polySub4h => '4 ore';

  @override
  String get polySubDaily => 'Zilnic';

  @override
  String get polySubWeekly => 'Săptămânal';

  @override
  String get polySubMonthly => 'Lunar';

  @override
  String get polySubYearly => 'Anual';

  @override
  String get polySubPreMarket => 'Pre-piață';

  @override
  String get polySubFutures => 'Futures';

  @override
  String get polySubFinance => 'Finanțe';

  @override
  String get polyPillEsports => 'Esports';

  @override
  String get polyPillGeopolitics => 'Geopolitică';

  @override
  String get polyPillTech => 'Tehnologie';

  @override
  String get polyPillCulture => 'Cultură';

  @override
  String get polyPillWeather => 'Vreme';

  @override
  String get polyPillMentions => 'Mențiuni';

  @override
  String get polyPillElections => 'Alegeri';

  @override
  String get polyPillArt => 'Artă';

  @override
  String get polySubTargets => 'Ținte';

  @override
  String get polySubInstitutions => 'Instituții';

  @override
  String get polySubIndustry => 'Industrie';

  @override
  String get polySubProtocolMetrics => 'Metrici protocol';

  @override
  String get polySubStocks => 'Acțiuni';

  @override
  String get polySubEarnings => 'Rezultate financiare';

  @override
  String get polySubIndices => 'Indici';

  @override
  String get polySubCommodities => 'Mărfuri';

  @override
  String get polySubForex => 'Forex';

  @override
  String get polySubPrivates => 'Companii private';

  @override
  String get polySubAcquisitions => 'Achiziții';

  @override
  String get polySubIpos => 'IPO-uri';

  @override
  String get polySubFedRates => 'Dobânzi Fed';

  @override
  String get polySubPredictionMarkets => 'Piețe de predicții';

  @override
  String get polySubTreasuries => 'Obligațiuni de stat';

  @override
  String get polySubKpis => 'KPI-uri';

  @override
  String get polySubTemperature => 'Temperatură';

  @override
  String get polySubPrecipitation => 'Precipitații';

  @override
  String get polySubDrought => 'Secetă';

  @override
  String get polySubGlobal => 'Global';

  @override
  String get polySubTornadoes => 'Tornade';

  @override
  String get polySubHurricanes => 'Uragane';

  @override
  String get polySubEarthquakes => 'Cutremure';

  @override
  String get polySubVolcanoes => 'Vulcani';

  @override
  String get polySubPandemics => 'Pandemii';

  @override
  String get polySportSoccer => 'Fotbal';

  @override
  String get polySportTennis => 'Tenis';

  @override
  String get polySportCricket => 'Cricket';

  @override
  String get polySportBasketball => 'Baschet';

  @override
  String get polySportBaseball => 'Baseball';

  @override
  String get polySportFootball => 'Fotbal american';

  @override
  String get polySportHockey => 'Hochei';

  @override
  String get polySportRugby => 'Rugby';

  @override
  String get polySportTableTennis => 'Tenis de masă';

  @override
  String get polySportDarts => 'Darts';

  @override
  String get polySportVolleyball => 'Volei';

  @override
  String get polySportHandball => 'Handbal';

  @override
  String get polySportGolf => 'Golf';

  @override
  String get polySportCombat => 'Sporturi de luptă';

  @override
  String get polySportMotorsports => 'Motorsport';

  @override
  String get polySportCycling => 'Ciclism';

  @override
  String get polySportChess => 'Șah';

  @override
  String get polyDayTomorrow => 'Mâine';

  @override
  String get polyMoreTitle => 'Toate categoriile';

  @override
  String get polyStatsTitle => 'Statistici';

  @override
  String get polyStatEnds => 'Se încheie';

  @override
  String get polyStatEnded => 'Încheiat';

  @override
  String get polyRulesAndResolution => 'Reguli și rezoluție';

  @override
  String polyCardMoveToday(String move) {
    return '$move azi';
  }

  @override
  String polyCardMoreOutcomes(int count) {
    return '+$count în plus';
  }

  @override
  String polyCardMarkets(int count) {
    return '$count piețe';
  }

  @override
  String polyCardVolume(String amount) {
    return '$amount vol.';
  }

  @override
  String get polyCountSoFar => 'Numărătoare până acum';

  @override
  String get polyCountNow => 'Acum';

  @override
  String get polyMapRepublican => 'Republican';

  @override
  String get polyMapDemocratic => 'Democrat';

  @override
  String get polyMapIndependent => 'Independent';

  @override
  String get polyMapNotRepublican => 'Nu republican';

  @override
  String get polyMapNotDemocratic => 'Nu democrat';

  @override
  String polyMapRepublicansFavoured(int count, int total) {
    return 'Republicanii conduc în $count din $total state';
  }

  @override
  String polyMapDemocratsFavoured(int count, int total) {
    return 'Democrații conduc în $count din $total state';
  }

  @override
  String polyMapYesLeads(int count, int total) {
    return 'Da conduce în $count din $total state';
  }

  @override
  String get polyMapNoMarket => 'Nicio piață deschisă';

  @override
  String get polyMapChanceOfYes => 'Șansa pentru Da';

  @override
  String get polyMapTapToBuild => 'Atinge statele pentru a-ți construi harta';

  @override
  String get polyMapMostLikely => 'Cea mai probabilă hartă';

  @override
  String get polyMapYourMap => 'Harta ta';

  @override
  String get polyMapNoSuchMap => 'Nu există piață pentru această hartă';

  @override
  String get polyMapBackToMostLikely => 'Înapoi la cea mai probabilă hartă';

  @override
  String polyMapStatePick(String state, String side) {
    return '$state: $side pe harta ta';
  }

  @override
  String get polyPillWatchlist => 'Favorite';

  @override
  String get polyWatchlistAdd => 'Adaugă la favorite';

  @override
  String get polyWatchlistRemove => 'Elimină din favorite';

  @override
  String get hlWatchlistCreate => 'Creează favorite';

  @override
  String get hlWatchlistCreateHint =>
      'Alege piețele pe care le urmărești. Investiții se va deschide cu ele.';

  @override
  String get livestreamInMiniPlayer => 'Rulează în mini player';

  @override
  String polyLivePossession(String team) {
    return '$team are mingea';
  }

  @override
  String get polyMomentumTitle => 'Moment';

  @override
  String polyPressureLabel(String team) {
    return 'Presiune: $team';
  }

  @override
  String polyPressureCaption(String points, String minutes) {
    return 'Dedus doar din prețurile pieței: șansa de câștig a crescut cu $points puncte în $minutes min, fără schimbare de scor.';
  }

  @override
  String polyPressureCaptionTotals(String points, String minutes) {
    return 'Dedus doar din prețurile pieței: șansa de câștig a crescut cu $points puncte în $minutes min, fără schimbare de scor, iar prețul pentru Peste crește și el.';
  }

  @override
  String polyMapsEarlier(String score) {
    return 'Hărți anterioare $score';
  }

  @override
  String get polyGameMoneyline => 'Câștigător';

  @override
  String get polyGameSpread => 'Handicap';

  @override
  String get polyGameTotal => 'Total';

  @override
  String get polyMoreMarkets => 'Mai multe piețe';

  @override
  String get polyGroupHalves => 'Reprize';

  @override
  String get polyGroupQuarters => 'Sferturi';

  @override
  String get polySubStreams => 'Transmisiuni';

  @override
  String polyGameInPlayDelay(String seconds) {
    return 'Cât timp meciul e live, ordinele așteaptă $seconds s înainte să ajungă în registru.';
  }

  @override
  String get polyMarkerGoal => 'Gol';

  @override
  String get polyMarkerTouchdown => 'TD';

  @override
  String get polyMarkerFieldGoal => 'FG';

  @override
  String get polyMarkerScore => 'Scor';

  @override
  String get polyMarkerCorrection => 'Scor corectat';

  @override
  String get polyMarkerFinal => 'Final';

  @override
  String polyMarkerFinalOn(String date) {
    return 'Final · $date';
  }

  @override
  String polyKickoffToday(String time) {
    return 'Azi $time';
  }

  @override
  String polyKickoffTomorrow(String time) {
    return 'Mâine $time';
  }

  @override
  String polyPosEndsTodayAt(String time) {
    return 'Se încheie azi la $time';
  }

  @override
  String polyPosEndsTomorrowAt(String time) {
    return 'Se încheie mâine la $time';
  }

  @override
  String polyKickoffStartsInMinutes(int minutes) {
    return 'Începe în $minutes min';
  }

  @override
  String get polyMarkerHalfTime => 'Pauză';

  @override
  String get polyMarkerSecondHalf => 'Repriza 2';

  @override
  String get polyMarkerFullTime => 'Final de meci';

  @override
  String polyMarkerSet(String number) {
    return 'Setul $number';
  }

  @override
  String polyMarkerMap(String number) {
    return 'Harta $number';
  }

  @override
  String polyMarkerMapWon(String number) {
    return 'Harta $number câștigată';
  }

  @override
  String polyMarkerMapWonBy(String number, String team) {
    return 'Harta $number pentru $team';
  }

  @override
  String polyMarkerApprox(String label) {
    return '$label (oră aproximativă)';
  }

  @override
  String get livestreamMiniPlayer => 'Mini player';

  @override
  String livestreamOnHost(String host) {
    return 'Live pe $host';
  }

  @override
  String livestreamNowPlaying(String title) {
    return 'Acum rulează: $title';
  }

  @override
  String get hlPillTrending => 'În tendințe';

  @override
  String get hlKindAll => 'Toate';

  @override
  String get comboCombineTitle => 'Combină într-o singură predicție';

  @override
  String get comboCombineSubtitle =>
      'O singură sumă. Fiecare selecție trebuie să câștige, pentru o plată mai mare.';

  @override
  String get comboStake => 'Sumă';

  @override
  String get comboGettingPrice => 'Se obține un preț';

  @override
  String get comboPaysIfAllWin => 'Plătește dacă toate selecțiile câștigă';

  @override
  String get comboMultiplier => 'Multiplicator';

  @override
  String comboPriceValidFor(int seconds) {
    return 'Preț valabil $seconds s';
  }

  @override
  String get comboRefreshingPrice => 'Se actualizează prețul';

  @override
  String get comboGetNewPrice => 'Obține un preț nou';

  @override
  String get comboNoPrice =>
      'Nu există preț pentru acest combo acum. Încearcă altă sumă sau alte selecții.';

  @override
  String get comboPriceFailed =>
      'Nu s-a putut obține un preț. Încearcă din nou.';

  @override
  String get comboTooManyPrices =>
      'Prea multe cereri de preț. Așteaptă un minut și încearcă din nou.';

  @override
  String get comboPlace => 'Plasează combo';

  @override
  String get comboPlaced => 'Combo plasat';

  @override
  String comboPlacedBody(String amount) {
    return 'Plătește $amount dacă toate selecțiile câștigă.';
  }

  @override
  String get comboSettling =>
      'Combo-ul tău se decontează. Verificăm în continuare.';

  @override
  String get comboDeclined =>
      'Prețul a fost retras înainte să se execute combo-ul. Nu s-a cheltuit nimic.';

  @override
  String get comboPriceChanged =>
      'Prețul s-a schimbat. Verifică noul preț și confirmă din nou.';

  @override
  String get comboStillSettling =>
      'Un combo anterior încă se decontează. Încearcă din nou în câteva momente.';

  @override
  String comboLegsLabel(int count) {
    return 'Combo · $count selecții';
  }

  @override
  String stepUpReasonCombo(int count) {
    return 'Confirmă combo-ul de $count selecții';
  }

  @override
  String get stepUpReasonComboClose => 'Confirmă închiderea combo-ului';

  @override
  String get combosTitle => 'Combo-uri';

  @override
  String get comboPotentialPayout => 'Plată potențială';

  @override
  String get comboEstimatedValue => 'Valoare est.';

  @override
  String get comboEstimateNote =>
      'Estimare pe baza prețurilor selecțiilor. Prețul exact apare când închizi.';

  @override
  String comboLegsSettled(int settled, int total) {
    return '$settled din $total selecții decontate';
  }

  @override
  String get comboLegWon => 'Câștigat';

  @override
  String get comboLegLost => 'Pierdut';

  @override
  String get comboLegOpen => 'Deschis';

  @override
  String get comboLegVoid => 'Anulat';

  @override
  String get comboLegs => 'Selecții';

  @override
  String get comboChartEstimate => 'Valoarea estimată în timp';

  @override
  String get comboChartUnavailable =>
      'Încă nu există grafic pentru acest combo';

  @override
  String get comboClose => 'Închide combo-ul';

  @override
  String comboCloseFor(String amount) {
    return 'Primești $amount';
  }

  @override
  String get comboCloseExact => 'Suma exactă după comisioane';

  @override
  String comboClosed(String amount) {
    return 'Combo închis pentru $amount';
  }

  @override
  String get comboNoBuyers =>
      'Nimeni nu cumpără acest combo acum. Încearcă mai târziu.';

  @override
  String comboClaim(String amount) {
    return 'Revendică $amount';
  }

  @override
  String get comboLost => 'Acest combo a pierdut';

  @override
  String get hlOrdersEndedTitle => 'Încheiate de Hyperliquid';

  @override
  String get hlOrderEndedMargin =>
      'Anulat: nu a fost suficientă marjă ca să rămână deschis.';

  @override
  String get hlOrderEndedReduceOnly =>
      'Anulat: putea doar să reducă o poziție care nu mai există.';

  @override
  String get hlOrderEndedSibling =>
      'Anulat: ordinul pereche de take-profit sau stop-loss s-a executat.';

  @override
  String get hlOrderEndedOiCap =>
      'Anulat: această piață a atins limita de interes deschis.';

  @override
  String get hlOrderEndedDelisted => 'Anulat: această piață a fost delistată.';

  @override
  String get hlOrderEndedLiquidated => 'Anulat: poziția a fost lichidată.';

  @override
  String get hlOrderEndedSelfTrade =>
      'Anulat: s-ar fi tranzacționat cu un alt ordin al tău.';

  @override
  String get hlOrderEndedScheduled => 'Anulat printr-o anulare programată.';

  @override
  String get hlOrderEndedTriggered =>
      'Declanșat: prețul a fost atins și ordinul a fost trimis.';

  @override
  String get hlOrderEndedRejected => 'Respins de Hyperliquid.';

  @override
  String get hlOrderEndedOther => 'Încheiat de Hyperliquid.';

  @override
  String hlBannerFilled(String coin) {
    return 'Ordin $coin executat';
  }

  @override
  String hlBannerTakeProfit(String coin) {
    return 'Take-profit $coin declanșat';
  }

  @override
  String hlBannerStopLoss(String coin) {
    return 'Stop-loss $coin declanșat';
  }

  @override
  String hlBannerTriggered(String coin) {
    return 'Ordin condiționat $coin trimis';
  }

  @override
  String hlBannerLiquidated(String coin) {
    return 'Poziția ta $coin a fost lichidată';
  }

  @override
  String hlBannerLiquidationRisk(String coin, String distance, String price) {
    return '$coin este la $distance de prețul de lichidare ($price). Adaugă marjă sau redu poziția.';
  }

  @override
  String hlBannerFunding(String coin, String amount) {
    return 'Finanțarea $coin este mare: poziția ta plătește aproximativ $amount pe zi.';
  }

  @override
  String hlBannerOrderCancelled(String coin, String reason) {
    return 'Ordin $coin: $reason';
  }

  @override
  String hlNextFundingPay(String time, String amount) {
    return 'Următoarea finanțare în $time: plătești aproximativ $amount';
  }

  @override
  String hlNextFundingReceive(String time, String amount) {
    return 'Următoarea finanțare în $time: primești aproximativ $amount';
  }

  @override
  String hlMinutesShort(int count) {
    return '$count min';
  }

  @override
  String hlBannerTakeProfitNear(String coin, String distance, String price) {
    return '$coin este la $distance de prețul de take-profit ($price).';
  }

  @override
  String hlBannerStopLossNear(String coin, String distance, String price) {
    return '$coin este la $distance de prețul de stop-loss ($price).';
  }

  @override
  String get hlLayerPressure => 'Presiune cumpărare/vânzare';

  @override
  String get hlLayerPressureNote =>
      'Ponderea cumpărărilor și vânzărilor în ultimele 5 minute';

  @override
  String get hlLayerBigTrades => 'Tranzacții mari';

  @override
  String get hlLayerBigTradesNote =>
      'Tranzacții neobișnuit de mari de când ai deschis graficul';

  @override
  String get hlLayerOi => 'Semnal interes deschis';

  @override
  String get hlLayerOiNote =>
      'Afișat după 10 minute pe grafic, când se mișcă brusc';

  @override
  String get hlLayerCrowd => 'Niveluri din Predicții';

  @override
  String get hlLayerCrowdNote => 'Șansele de a atinge un preț, din Predicții';

  @override
  String get hlLayerMacro => 'Date Fed și inflație';

  @override
  String get hlLayerMacroNote =>
      'Următoarea decizie Fed și raportul de inflație din SUA';

  @override
  String hlChartCrowdLevel(String percent, String date) {
    return '$percent până la $date';
  }

  @override
  String get hlChartFedDecision => 'Decizie Fed';

  @override
  String get hlChartUsInflation => 'Inflație SUA';

  @override
  String hlChartOiRising(String percent, int minutes) {
    return 'Interes deschis în creștere: $percent în $minutes min';
  }

  @override
  String hlChartOiFalling(String percent, int minutes) {
    return 'Interes deschis în scădere: $percent în $minutes min';
  }

  @override
  String get hlMarginAdd => 'Adaugă marjă';

  @override
  String get hlMarginRemove => 'Retrage marjă';

  @override
  String get hlMarginAddExplain =>
      'Mai multă marjă îndepărtează prețul de lichidare. Provine din numerarul disponibil.';

  @override
  String get hlMarginRemoveExplain =>
      'Mai puțină marjă apropie prețul de lichidare. Revine în numerarul disponibil.';

  @override
  String hlMarginCanAdd(String amount) {
    return 'Disponibil: $amount';
  }

  @override
  String hlMarginCanRemove(String amount) {
    return 'Poți retrage: $amount';
  }

  @override
  String get hlMarginLeverageAfter => 'Levierul după';

  @override
  String get hlMarginTooMuch => 'Depășește cât poți muta.';

  @override
  String get hlMarginAdded => 'Marjă adăugată';

  @override
  String get hlMarginRemoved => 'Marjă retrasă';

  @override
  String hlMarginStepUp(String coin) {
    return 'Modifică marja pe $coin';
  }

  @override
  String get hlPositionMoney => 'Banii tăi în poziție';

  @override
  String get hlIfYouCloseNow => 'Dacă închizi acum';

  @override
  String get hlMargin => 'Marjă';

  @override
  String get hlPositionSizeExplain =>
      'Mărimea poziției este suma controlată de levier, nu banii tăi. La închidere primești înapoi marja plus profitul sau pierderea.';

  @override
  String get hlLiquidation => 'Lichidare';

  @override
  String hlLiqAway(String percent) {
    return 'la $percent';
  }

  @override
  String get hlNoLiquidationPrice => 'Fără preț de lichidare';

  @override
  String get hlMarginModeAdd => 'Adaugă';

  @override
  String get hlMarginModeRemove => 'Retrage';

  @override
  String hlMarginAddTitle(String coin) {
    return 'Adaugă marjă la $coin';
  }

  @override
  String hlMarginRemoveTitle(String coin) {
    return 'Retrage marjă din $coin';
  }

  @override
  String hlMarginAddSummary(String amount) {
    return 'Adaugă $amount din soldul tău de Investiții la această poziție.';
  }

  @override
  String hlMarginRemoveSummary(String amount) {
    return 'Scoate $amount din această poziție înapoi în soldul tău de Investiții.';
  }

  @override
  String hlMarginLiqMoves(String from, String to) {
    return 'Prețul de lichidare trece de la $from la $to.';
  }

  @override
  String hlMarginCashMoves(String from, String to) {
    return 'Soldul tău de Investiții trece de la $from la $to.';
  }

  @override
  String hlSlipChangesPosition(String coin) {
    return 'Asta schimbă și levierul și modul de marjă al poziției tale deschise pe $coin.';
  }

  @override
  String hlSlipOiCapWarning(String coin) {
    return '$coin este la limita de interes deschis. Ordinele care măresc o poziție pot fi respinse. Reducerea sau închiderea funcționează în continuare.';
  }

  @override
  String get hlRejectTick =>
      'Prețul nu respectă pașii de preț ai acestei piețe. Încearcă un preț mai rotund.';

  @override
  String get hlRejectMinNotional =>
      'Ordinele trebuie să valoreze cel puțin \$10.';

  @override
  String get hlRejectReduceOnly =>
      'Acest ordin poate doar să reducă poziția, iar el ar fi mărit-o. Poziția poate fi deja închisă.';

  @override
  String get hlRejectPostOnly =>
      'Un ordin post-only nu se poate executa imediat. Îndepărtează prețul de cel al pieței.';

  @override
  String get hlRejectNoLiquidity =>
      'Nu a existat nicio contrapartidă la acel preț. Încearcă din nou sau permite o alunecare mai mare.';

  @override
  String get hlRejectTpsl =>
      'Prețul de take-profit sau stop-loss este de partea greșită a prețului curent.';

  @override
  String get hlRejectOiCap =>
      'Această piață este la limita de interes deschis, deci mărirea pozițiilor este suspendată. Poți în continuare să reduci sau să închizi.';

  @override
  String get hlRejectOracle => 'Acest preț este prea departe de prețul pieței.';

  @override
  String amountMinimumInline(String amount) {
    return 'Minim $amount';
  }

  @override
  String get salSource => 'Sursă';

  @override
  String get portfolioStatVolume => 'Volum tranzacționat';

  @override
  String get portfolioStatTrades => 'Tranzacții';

  @override
  String get investingDeposit => 'Depunere în Investiții';

  @override
  String get predictionsDeposit => 'Depunere în Predicții';

  @override
  String get walletActionsTitle => 'Centru financiar';

  @override
  String portfolioCategoryShare(String percent) {
    return '$percent din total';
  }

  @override
  String get shareHeaderLabel => 'Trimite unui prieten';

  @override
  String get bragPositionAction => 'Laudă-te cu poziția asta';

  @override
  String get bragPositionActionSub => 'Un card cu rezultatul tău';

  @override
  String get bragPortfolioAction => 'Laudă-te cu portofoliul';

  @override
  String get bragBarLabel => 'Distribuie și laudă-te';

  @override
  String get bragPortfolioBarLabel => 'Distribuie portofoliul';

  @override
  String get bragPnlBarLabel => 'Distribuie profiturile';

  @override
  String get bragMyPnl => 'Profiturile mele';

  @override
  String bragShareText(String title, String link) {
    return '$title în Kute $link';
  }

  @override
  String get bragMyPortfolio => 'Portofoliul meu';

  @override
  String bragHoldingsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count în plus',
      one: '+$count în plus',
    );
    return '$_temp0';
  }

  @override
  String get bragCodeLabel => 'Cod';

  @override
  String get bragSinceYouBought => 'De la cumpărare';

  @override
  String get bragAboutIt => 'Laudă-te';

  @override
  String get positionShareCardSub => 'Trimite piața sau laudă-te cu rezultatul';

  @override
  String get recoverYourAccountTitle => 'Recuperează-ți contul';

  @override
  String get barNeedAmount => 'Introdu o sumă';

  @override
  String get barNeedLowerAmount => 'Micșorează suma';

  @override
  String get barNeedRaiseAmount => 'Mărește suma';

  @override
  String get barNeedRecipient => 'Adaugă destinatarul';

  @override
  String get barNeedNetwork => 'Alege o rețea';

  @override
  String get barNeedCoin => 'Alege o monedă';

  @override
  String get barNeedAddress => 'Lipește o adresă';

  @override
  String get barNeedValidAddress => 'Verifică adresa';

  @override
  String get barNeedTick => 'Bifează caseta ca să continui';

  @override
  String get barNeedPin => 'Introdu PIN-ul de 6 cifre';

  @override
  String get barNeedPinAgain => 'Introdu PIN-ul din nou';

  @override
  String get barNeedPinCreate => 'Creează';

  @override
  String get barNeedName => 'Introdu un nume';

  @override
  String get barNeedCode => 'Introdu un cod';

  @override
  String get barNeedPhrase => 'Introdu cele 12 cuvinte';

  @override
  String get passkeyChoiceHaveWallet => 'Am deja un portofel';

  @override
  String get startLogIn => 'Conectare';

  @override
  String get logInChoiceDescription => 'Alege cum îți deschizi portofelul.';

  @override
  String get logInWithWords => 'Folosește cele 12 cuvinte';

  @override
  String get barNeedPublicKey => 'Lipește o cheie publică';

  @override
  String get barNeedNote => 'Scrie o notă';

  @override
  String get barNeedFee => 'Alege un comision';

  @override
  String get barNeedPrice => 'Se obține un preț…';

  @override
  String get barNeedOption => 'Alege o opțiune';

  @override
  String get barNeedWallet => 'Alege un portofel';

  @override
  String get barNeedCheckAmount => 'Verifică suma';

  @override
  String get barNeedWait => 'Un moment…';

  @override
  String get searchPredictionsOrManageAi =>
      'Caută predicții sau gestionează cu AI';

  @override
  String get searchInvestmentsOrManageAi =>
      'Caută investiții sau gestionează cu AI';

  @override
  String get searchOrManageAi => 'Caută sau gestionează cu AI';

  @override
  String get connectOwnAiTitle => 'Conectează-ți propriul AI';

  @override
  String get connectOwnAiSubtitle =>
      'Lasă Claude, ChatGPT sau Grok să-ți gestioneze portofelul';

  @override
  String get financialHubAndSettings => 'Centru financiar și setări';

  @override
  String get portfolioStatsActive => 'Active';

  @override
  String get portfolioStatsHistoric => 'Istoric';

  @override
  String get portfolioStatAtStake => 'Sumă în joc';

  @override
  String get portfolioProfitLoss => 'Profituri';

  @override
  String slipCtaAddTo(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Mărește poziția long · $amount',
        'other': 'Mărește poziția short · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaReduce(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Redu poziția long · $amount',
        'other': 'Redu poziția short · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaClose(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Închide poziția long',
        'other': 'Închide poziția short',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaFlip(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Întoarce în long · $amount',
        'other': 'Întoarce în short · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionAdds(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Deții o poziție long de $size $coin — aceasta o mărește',
        'other': 'Deții o poziție short de $size $coin — aceasta o mărește',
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
            'Deții o poziție long de $size $coin — aceasta o reduce la $remaining $coin',
        'other':
            'Deții o poziție short de $size $coin — aceasta o reduce la $remaining $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionCloses(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Deții o poziție long de $size $coin — aceasta o închide',
        'other': 'Deții o poziție short de $size $coin — aceasta o închide',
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
            'Deții o poziție long de $size $coin — aceasta o închide și deschide o poziție short de $remainder $coin',
        'other':
            'Deții o poziție short de $size $coin — aceasta o închide și deschide o poziție long de $remainder $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptAddedTo(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Poziția long mărită',
        'other': 'Poziția short mărită',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptReduced(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Poziția long redusă · $size $coin',
        'other': 'Poziția short redusă · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptClosed(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Poziția long închisă',
        'other': 'Poziția short închisă',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptFlipped(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Întoarsă în long · $size $coin',
        'other': 'Întoarsă în short · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String get investmentsTotal => 'Total investiții';

  @override
  String oneBalanceMovingTo(String amount, String venue) {
    return '$amount în curs de transfer către $venue';
  }

  @override
  String oneBalanceComingBack(String amount, String venue) {
    return '$amount revin de pe $venue';
  }

  @override
  String oneBalanceWaitingToWithdraw(String amount) {
    return '$amount indisponibil până la finalizarea echilibrării';
  }

  @override
  String oneBalanceIncoming(String amount) {
    return 'Se primesc $amount';
  }

  @override
  String slipAddToInvestments(String amount) {
    return 'Adaugă $amount în Dolari';
  }

  @override
  String slipCtaSideCoin(String side, String coin) {
    return '$side $coin';
  }

  @override
  String slipCtaSideMinimum(String side, String coin) {
    return '$side minimul pe $coin';
  }

  @override
  String slipCtaSideAmount(String side, String amount) {
    return '$side $amount';
  }

  @override
  String betPlaceOnSide(String side) {
    return 'Plasează minimul pe $side';
  }

  @override
  String betAmountOnSide(String amount, String side) {
    return '$amount pe $side';
  }

  @override
  String slipAddThenOrder(String amount, String order) {
    return 'Adaugă $amount · $order';
  }

  @override
  String slipShortOfMinimum(String amount) {
    return 'Lipsesc $amount până la minim';
  }

  @override
  String slipAddsToYourPosition(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Mărește poziția ta Long',
        'other': 'Mărește poziția ta Short',
      },
    );
    return '$_temp0';
  }

  @override
  String betSlipPaysIfYouWin(String side, String amount) {
    return '$side · plătește $amount dacă câștigi';
  }

  @override
  String get slipMoveFee => 'Comision de mutare';

  @override
  String get slipMoveFromDollars => 'Mutare din Dolari';

  @override
  String get slipMoveFromBitcoin => 'Mutare din Bitcoin';

  @override
  String get slipMoveFromInvesting => 'Mutare din Investiții';

  @override
  String get slipMoveFromPredictions => 'Mutare din Predicții';

  @override
  String get addMoneyToInvestments => 'Adaugă bani în Dolari';

  @override
  String get depositFromSpendingWallet => 'Portofelul tău de cheltuieli';

  @override
  String depositFromSpendingWalletWithBalance(String amount) {
    return 'Portofelul tău de cheltuieli · $amount';
  }

  @override
  String get depositFromAnotherWalletSubtitle =>
      'Obține o adresă la care să trimiți dolari';

  @override
  String get portfolioStatOpenPnl => 'Profituri deschise';

  @override
  String multiMoveSendTitle(String amount) {
    return 'Trimite $amount';
  }

  @override
  String multiMoveTitle(String amount, String destination) {
    return 'Mută $amount în $destination';
  }

  @override
  String multiMoveDeliveredRemaining(String delivered, String remaining) {
    return '$delivered livrați · $remaining rămași';
  }

  @override
  String get activityPartlyDone => 'Finalizat parțial';

  @override
  String multiMoveStillIn(String amount, String place) {
    return '$amount este încă în $place';
  }

  @override
  String multiMovePurchaseWaiting(String amount, String balance) {
    return 'Cei $amount sunt în $balance. Atinge pentru a-i muta în Bitcoin';
  }

  @override
  String multiMoveSendWaiting(String amount, String balance) {
    return 'Cei $amount sunt în $balance. Trimiterea nu a avut loc';
  }

  @override
  String get usdReceiveDepositNow => 'Depune acum';

  @override
  String get usdReceiveFromYourWallet => 'Din portofelul tău';

  @override
  String get usdReceiveFromAnotherWallet => 'Din alt portofel sau exchange';

  @override
  String get receiveAnotherCrypto => 'Altă criptomonedă';

  @override
  String anotherCryptoCoinsAndMore(String coins) {
    return '$coins și altele';
  }

  @override
  String anotherCryptoCoinsPair(String first, String second) {
    return '$first și $second';
  }

  @override
  String get usdWithdrawToYourWallet => 'În portofelul tău';

  @override
  String get usdWithdrawToAnotherWallet => 'În alt portofel sau exchange';

  @override
  String get usdWithdrawNow => 'Retrage acum';

  @override
  String slipStepAddingToInvestments(String amount) {
    return 'Se adaugă $amount în Dolari';
  }

  @override
  String get slipStepPreparingPrediction => 'Îți pregătim predicția';

  @override
  String get slipStepPreparingOrder => 'Îți pregătim ordinul';

  @override
  String slipStepPlacingBet(String amount, String side) {
    return 'Se plasează $amount pe $side';
  }

  @override
  String slipStepOpeningOrder(String amount, String side, String market) {
    return 'Se deschide $amount $side $market';
  }

  @override
  String get slipStepTakingLonger =>
      'Durează mai mult decât era de așteptat. Mai așteaptă puțin, aproape gata.';

  @override
  String slipFundingReadyToPlace(String amount) {
    return 'Cei $amount ai tăi sunt în Dolari. Atinge pentru a plasa.';
  }

  @override
  String get slipFundingBitcoinBack =>
      'Adăugarea în Dolari nu a reușit. Bitcoinul tău se întoarce.';

  @override
  String get slipFundingPriceMoved => 'Prețul s-a mișcat prea repede.';

  @override
  String get slipFundingRoundClosed =>
      'Această rundă s-a închis înainte să ajungă banii tăi.';

  @override
  String slipFundingRoundPriceMoved(String price) {
    return 'Prețul s-a schimbat la $price cât timp banii tăi erau în drum.';
  }

  @override
  String slipFundingRoundEnded(String amount) {
    return 'Această rundă s-a încheiat cât timp banii tăi erau în drum. Cei $amount ai tăi sunt în Predicții.';
  }

  @override
  String slipFundingInPredictions(String amount) {
    return 'Cei $amount ai tăi sunt în Predicții. Atinge pentru a încerca din nou.';
  }

  @override
  String slipFundingInInvesting(String amount) {
    return 'Cei $amount ai tăi sunt în Investiții. Atinge pentru a încerca din nou.';
  }

  @override
  String hlMarginStepAdding(String amount, String coin) {
    return 'Se adaugă marjă de $amount la $coin';
  }

  @override
  String hlMarginFundingReady(String amount) {
    return 'Cei $amount ai tăi sunt în Dolari. Atinge pentru a adăuga marjă.';
  }

  @override
  String get positionProtectIt => 'Protejeaz-o';

  @override
  String hlRiskLiquidationLong(String market, String price, String amount) {
    return 'Dacă $market scade la $price, această poziție se închide și pierzi $amount.';
  }

  @override
  String hlRiskLiquidationShort(String market, String price, String amount) {
    return 'Dacă $market crește la $price, această poziție se închide și pierzi $amount.';
  }

  @override
  String polyRiskOutcome(String outcome, String cost, String payout) {
    return 'Dacă $outcome pierde, pierzi $cost; dacă câștigă, primești $payout.';
  }

  @override
  String moneyStepMovingFrom(String amount, String source) {
    return 'Se mută $amount din $source';
  }

  @override
  String moneyStepMovedFrom(String amount, String source) {
    return 'Mutat $amount din $source';
  }

  @override
  String moneyStepMovingFromTo(
      String amount, String source, String destination) {
    return 'Se mută $amount din $source → $destination';
  }

  @override
  String moneyStepMovedFromTo(
      String amount, String source, String destination) {
    return 'Mutat $amount din $source → $destination';
  }

  @override
  String moneyStepMoveFailed(String amount, String source) {
    return '$amount din $source nu s-au mutat';
  }

  @override
  String moneyStepFellBack(String source, String via) {
    return 'Ruta $source e ocupată, trecem prin $via';
  }

  @override
  String moneyStepViaDollars(String source, String via) {
    return 'Din $source trecem prin $via';
  }

  @override
  String moneyStepRouteUnavailable(String source, String via) {
    return 'Ruta $source nu e disponibilă, trecem prin $via';
  }

  @override
  String moneyStepTooSmallDirect(String source, String via) {
    return 'Suma e prea mică pentru drumul direct din $source, trecem prin $via';
  }

  @override
  String multiMoveOrderWaiting(String amount, String balance) {
    return 'Cei $amount sunt în $balance. Ordinul nu a avut loc';
  }

  @override
  String get moneyStepConverting => 'Se convertește în pUSD';

  @override
  String get moneyStepConverted => 'Convertit în pUSD';

  @override
  String moneyStepGathering(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Așteptăm să ajungă tot',
      two: 'Așteptăm să ajungă ambele',
    );
    return '$_temp0';
  }

  @override
  String moneyStepGathered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'A ajuns tot',
      two: 'Au ajuns ambele',
    );
    return '$_temp0';
  }

  @override
  String moneyStepMovingTwo(
      String amount1, String source1, String amount2, String source2) {
    return 'Mutăm $amount1 din $source1 și $amount2 din $source2';
  }

  @override
  String moneyStepMovingMany(String amount, int count) {
    return 'Mutăm $amount din $count solduri';
  }

  @override
  String get moneyStepApproving => 'Se aprobă cheltuirea';

  @override
  String get moneyStepApproved => 'Cheltuire aprobată';

  @override
  String get moneyStepConfirming => 'Se confirmă soldul';

  @override
  String get moneyStepConfirmed => 'Sold confirmat';

  @override
  String get moneyStepCrediting => 'Se creditează soldul de tranzacționare';

  @override
  String get moneyStepCredited => 'Sold de tranzacționare creditat';

  @override
  String moneyStepBuying(String amount) {
    return 'Se mută $amount în Bitcoin';
  }

  @override
  String moneyStepBought(String amount) {
    return 'Mutat $amount în Bitcoin';
  }

  @override
  String get moneyStepArriving => 'Ajunge în Bitcoin';

  @override
  String get moneyStepArrived => 'A ajuns în Bitcoin';

  @override
  String moneyStepSending(String amount) {
    return 'Se trimit $amount';
  }

  @override
  String moneyStepSent(String amount) {
    return 'Trimis $amount';
  }

  @override
  String moneyStepCompact(String source, String destination, String amount) {
    return '$source → $destination · $amount';
  }

  @override
  String moneyJourneyAt(String place) {
    return 'La $place';
  }

  @override
  String moneyJourneyArrived(int count, int total) {
    return '$count din $total au ajuns';
  }

  @override
  String get moneyJourneyPlaced => 'Plasat!';

  @override
  String cctpRefundReturnedTo(String network, String address) {
    return 'Rambursat la adresa ta $network $address.';
  }

  @override
  String get cctpRefundMoveWithWallet =>
      'Ca să îi muți, folosește un portofel precum MetaMask cu aceeași frază de recuperare.';

  @override
  String get cctpRefundContactSupport => 'Ca să îi muți, contactează suportul.';

  @override
  String get portfolioSectionPnlCharts => 'Profituri';

  @override
  String get portfolioSectionBalances => 'Poziții';

  @override
  String balanceChangePastWeek(String change) {
    return '$change în ultima săptămână';
  }

  @override
  String balanceChangePastMonth(String change) {
    return '$change în ultima lună';
  }

  @override
  String balanceChangePast3Months(String change) {
    return '$change în ultimele 3 luni';
  }

  @override
  String balanceChangePastYear(String change) {
    return '$change în ultimul an';
  }

  @override
  String balanceChangeAllTime(String change) {
    return '$change în total';
  }

  @override
  String balanceChangeSince(String change, String date) {
    return '$change din $date';
  }

  @override
  String balanceChangeBetween(String change, String start, String end) {
    return '$change, $start – $end';
  }

  @override
  String get balanceNoChangePastWeek => 'Nicio modificare în ultima săptămână';

  @override
  String get balanceNoChangePastMonth => 'Nicio modificare în ultima lună';

  @override
  String get balanceNoChangePast3Months =>
      'Nicio modificare în ultimele 3 luni';

  @override
  String get balanceNoChangePastYear => 'Nicio modificare în ultimul an';

  @override
  String balanceNoChangeSince(String date) {
    return 'Nicio modificare din $date';
  }

  @override
  String balanceNoChangeBetween(String start, String end) {
    return 'Nicio modificare, $start – $end';
  }

  @override
  String get balanceChartEmptyBitcoin =>
      'Evoluția soldului tău va apărea aici după ce vei avea bitcoin';

  @override
  String get balanceChartEmptyDollars =>
      'Evoluția soldului tău va apărea aici după ce vei avea dolari';

  @override
  String get chartPeriodPastDay => 'Ultima zi';

  @override
  String get chartPeriodPastWeek => 'Ultima săptămână';

  @override
  String get chartPeriodPastMonth => 'Ultima lună';

  @override
  String get chartPeriodPast3Months => 'Ultimele 3 luni';

  @override
  String get chartPeriodPastYear => 'Ultimul an';

  @override
  String get chartPeriodAllTime => 'Tot istoricul';

  @override
  String get chartNoChange => 'Nicio schimbare';

  @override
  String get pnlChartNoHistory =>
      'Profiturile tale apar după prima ta poziție.';

  @override
  String get balanceChartNoHistory =>
      'Istoricul soldului începe cu prima ta tranzacție.';

  @override
  String get pnlChartEmpty =>
      'Profiturile tale vor apărea aici după ce tranzacționezi sau faci predicții';

  @override
  String portfolioPositionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de poziții',
      few: '$count poziții',
      one: '1 poziție',
    );
    return '$_temp0';
  }

  @override
  String get portfolioBuyingPower => 'Disponibil pentru investiții';

  @override
  String get portfolioNoOpenPositions => 'Nicio poziție deschisă';

  @override
  String portfolioRowShares(String shares, String price) {
    return '$shares unități · medie $price';
  }

  @override
  String portfolioRowEntry(String price) {
    return 'intrare $price';
  }

  @override
  String get activityOnItsWay => 'Pe drum';

  @override
  String get investingTradfi => 'Tradițional';

  @override
  String get purchaseShort => 'Cumpără';

  @override
  String get categoryGroupDiscover => 'Descoperă';

  @override
  String get categoryGroupMarkets => 'Piețe';

  @override
  String get categoryGroupTopics => 'Subiecte';

  @override
  String get categoryGroupTrendingNow => 'În trend acum';

  @override
  String categoryStatMarkets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de piețe',
      few: '$count piețe',
      one: '1 piață',
    );
    return '$_temp0';
  }

  @override
  String get categoryStatMostActive => 'Cele mai active';

  @override
  String get categoryStatToday => 'azi';

  @override
  String categoryStatVolToday(String amount) {
    return '$amount vol. azi';
  }

  @override
  String categoryAllOf(String group) {
    return 'Tot din $group';
  }

  @override
  String get searchHomeMovingNow => 'În mișcare acum';

  @override
  String get searchHomeTrendingPredictions => 'Predicții în tendințe';

  @override
  String get barPickMarketGroup => 'Alege un grup de piețe';

  @override
  String get barPickMarketGroupSub => 'sau cere-i lui Sal să găsească unul';

  @override
  String get barShareWithFriends => 'Trimite unui prieten';

  @override
  String get barShareMarketSub => 'Trimite piața sau o predicție';

  @override
  String get barSharePositionSub => 'Trimite piața sau poziția ta';

  @override
  String get shareTheMarket => 'Trimite piața';

  @override
  String get shareTheMarketSub => 'Primesc un link ca să o vadă';

  @override
  String get shareThisPosition => 'Trimite această poziție';

  @override
  String get shareThisPositionSub => 'Piața și cum îți merge';

  @override
  String get sendThisPrediction => 'Trimite această predicție';

  @override
  String get sendThisInvestment => 'Trimite această investiție';

  @override
  String get sendThisPickSub => 'Primesc alegerea ta, gata de plasat';

  @override
  String sharePickOn(String outcome, String title) {
    return '$outcome la $title';
  }

  @override
  String get portfolioInvestedLabel => 'Investit';

  @override
  String get portfolioAvailableLabel => 'Disponibil';

  @override
  String get balanceNoHistoryTitle => 'Încă nu există istoric al soldului';

  @override
  String get balanceNoHistorySub => 'Începe cu prima ta tranzacție.';

  @override
  String balanceGoalLevel(int level) {
    return 'Nivelul $level';
  }

  @override
  String get balanceLevelName0 => 'Kute Pui de somn';

  @override
  String get balanceLevelName1 => 'Kute Monedă';

  @override
  String get balanceLevelName2 => 'Kute Teanc';

  @override
  String get balanceLevelName3 => 'Kute Podium';

  @override
  String get balanceLevelName4 => 'Kute Servietă';

  @override
  String get balanceLevelName5 => 'Kute Seif';

  @override
  String get balanceLevelName6 => 'Kute Turn';

  @override
  String get balanceLevelName7 => 'Kute Lingouri';

  @override
  String get balanceLevelName8 => 'Kute Morman';

  @override
  String get balanceLevelName9 => 'Kute Coroană';

  @override
  String get balanceLevelName10 => 'Kute Legendă';

  @override
  String get balanceLevelName11 => 'Dincolo de graficele Kute';

  @override
  String balanceGoalProgress(int percent, String goal) {
    return '$percent% până la $goal';
  }

  @override
  String get balanceGoalsHeading => 'Obiective';

  @override
  String get balanceGoalsTab => 'Obiective';

  @override
  String get balanceLadderTitle => 'Niveluri';

  @override
  String balanceLadderFrom(String amount) {
    return 'De la $amount';
  }

  @override
  String balanceLadderUnder(String amount) {
    return 'Sub $amount';
  }

  @override
  String get balanceGoalNext => 'Următorul obiectiv';

  @override
  String balanceGoalToGo(String amount) {
    return 'Mai sunt $amount';
  }

  @override
  String balanceGoalChartLabel(String goal) {
    return 'Următorul: $goal';
  }

  @override
  String balanceGoalMove(String amount) {
    return 'Mută $amount în Dolari';
  }

  @override
  String get balanceGoalMovePlain => 'Mută în Dolari';

  @override
  String balanceMilestonePassed(String amount) {
    return 'Ai depășit $amount';
  }

  @override
  String get balanceMilestonePassedLine =>
      'Bitcoin și dolari împreună. Sal se preface că nu e mare lucru.';

  @override
  String get pnlNoHistoryTitle => 'Încă nu ai profituri';

  @override
  String get pnlByVenue => 'Pe platforme';

  @override
  String get portfolioPnlAllVenues => 'Toate';

  @override
  String portfolioOpenPnlNotCharted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de poziții nu apar în grafic (fără istoric)',
      few: '$count poziții nu apar în grafic (fără istoric)',
      one: '1 poziție nu apare în grafic (fără istoric)',
    );
    return '$_temp0';
  }

  @override
  String portfolioHeroUp(String amount) {
    return 'Creștere $amount';
  }

  @override
  String portfolioHeroDown(String amount) {
    return 'Scădere $amount';
  }

  @override
  String portfolioPnlYoureUp(String amount) {
    return 'Ești pe plus cu $amount';
  }

  @override
  String portfolioPnlYoureDown(String amount) {
    return 'Ești pe minus cu $amount';
  }

  @override
  String get portfolioPnlFromClosed => 'Din poziții închise';

  @override
  String get portfolioPnlOnOpen => 'Pe poziții deschise';

  @override
  String get portfolioPnlByProduct => 'După produs';

  @override
  String get portfolioClosedPositions => 'Poziții închise';

  @override
  String get portfolioBrowseInvesting => 'Explorează investițiile';

  @override
  String get dollarsStartInvesting => 'Începe să investești';

  @override
  String get activityFilterTrades => 'Tranzacții';

  @override
  String get activityFilterPayouts => 'Plăți';

  @override
  String get activityFilterTransfers => 'Transferuri';

  @override
  String activityRowClosedLong(String coin) {
    return 'Închis · $coin Long';
  }

  @override
  String activityRowClosedShort(String coin) {
    return 'Închis · $coin Short';
  }

  @override
  String get pnlStatRealisedAllTime => 'Realizat total';

  @override
  String get pnlStatUnrealisedAllTime => 'Nerealizat total';

  @override
  String portfolioInvestedInVenue(String venue) {
    return 'Investit în $venue';
  }

  @override
  String get pnlStatWinRate => 'Rată de câștig';

  @override
  String get portfolioAllTime => 'Tot istoricul';

  @override
  String get barWhatIsThis => 'Ce este asta?';

  @override
  String get barReceiveExplainSub =>
      'Sal îți explică cum funcționează primirea';

  @override
  String get barReceiveQuestion =>
      'Explică-mi acest ecran de primire: codul QR, adresa Lightning, Unificat vs Doar Bitcoin vs Doar Lightning și ce înseamnă „Acceptă și”';

  @override
  String get barScannerLabel => 'Ce pot scana?';

  @override
  String get barScannerQuestion =>
      'Ce pot scana cu scannerul Kute: adrese, facturi, coduri QR, și ce se întâmplă după o scanare?';

  @override
  String get barBackupLabel => 'De ce backup?';

  @override
  String get barBackupQuestion =>
      'De ce ar trebui să fac backup portofelului, ce este fraza de recuperare și cum o păstrez în siguranță?';

  @override
  String get barReceiptLabel => 'Ce s-a întâmplat aici?';

  @override
  String get barReceiptQuestion =>
      'Explică-mi această chitanță de tranzacție: ce s-a mutat, comisioanele, starea și ce înseamnă fiecare rând';

  @override
  String get barAskSalSub => 'Întreabă-l pe Sal despre acest ecran';

  @override
  String get barMoveMoney => 'Mută bani';

  @override
  String get barMoveMoneySub => 'întreabă-l pe Sal unde să ajungă';

  @override
  String get barAskWhatNext => 'Întreabă-l pe Sal ce urmează';

  @override
  String get barAskAboutKute => 'Întreabă-l pe Sal despre Kute';

  @override
  String get searchHomeRecent => 'Recente';

  @override
  String get searchHomeClear => 'Șterge';

  @override
  String get searchScopeTitle => 'Caută în';

  @override
  String get searchShowMore => 'Arată mai multe';

  @override
  String get shareSendToAnyone => 'Trimite oricui';

  @override
  String get shareSendToAnyoneSubtitle =>
      'Un link pe care îl revendică cu Kute';

  @override
  String get shareWhoIsItFor => 'Pentru cine este?';

  @override
  String get shareFirstNameHint => 'Prenume (opțional)';

  @override
  String get shareCreateLink => 'Creează link';

  @override
  String get shareCreatingLink => 'Se creează linkul';

  @override
  String get shareCreateFailed =>
      'Linkul nu a putut fi creat. Încearcă din nou.';

  @override
  String shareAmountInBitcoin(String amount) {
    return '$amount în Bitcoin';
  }

  @override
  String shareMessageNamed(String name, String amount, String url) {
    return '$name, ți-am trimis $amount cu Kute. Revendică aici: $url';
  }

  @override
  String shareMessageUnnamed(String amount, String url) {
    return 'Ți-am trimis $amount cu Kute. Revendică aici: $url';
  }

  @override
  String shareMessagePredictionNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, ți-am trimis o predicție pe Kute: $outcome la $title, $amount. Revendic-o: $url';
  }

  @override
  String shareMessagePredictionUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Ți-am trimis o predicție pe Kute: $outcome la $title, $amount. Revendic-o: $url';
  }

  @override
  String shareMessageInvestmentNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, ți-am trimis o investiție pe Kute: $outcome la $title, $amount. Revendic-o: $url';
  }

  @override
  String shareMessageInvestmentUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Ți-am trimis o investiție pe Kute: $outcome la $title, $amount. Revendic-o: $url';
  }

  @override
  String shareLinkSentWaiting(String name) {
    return 'Link trimis · se așteaptă ca $name să revendice';
  }

  @override
  String get shareLinkSentWaitingUnnamed =>
      'Link trimis · se așteaptă revendicarea';

  @override
  String get shareLinkClaimedReady => 'Revendicat · gata de trimis';

  @override
  String get shareLinkPaid => 'Trimis';

  @override
  String get shareLinkCancelled => 'Anulat';

  @override
  String get shareLinkExpired => 'Expirat';

  @override
  String get shareLinkCancel => 'Anulează linkul';

  @override
  String get shareLinkCancelFailed =>
      'Linkul nu a putut fi anulat. Încearcă din nou.';

  @override
  String get shareLinkShareAgain => 'Distribuie din nou';

  @override
  String get sharePendingLinksTitle => 'Linkuri trimise de tine';

  @override
  String shareClaimedPromptTitle(String name, String amount) {
    return '$name a revendicat suma de $amount';
  }

  @override
  String shareClaimedPromptTitleUnnamed(String amount) {
    return 'Suma de $amount a fost revendicată';
  }

  @override
  String get shareClaimedPromptBody =>
      'Trimite acum ca să finalizezi. Banii pleacă din portofel doar când confirmi.';

  @override
  String get shareSendNow => 'Trimite acum';

  @override
  String get shareLater => 'Mai târziu';

  @override
  String get storageWarningBackupTitle => 'Notează-ți cele 12 cuvinte';

  @override
  String get storageWarningBackupBody =>
      'Acest portofel se află în acest browser. Browserul poate șterge datele unui site dacă nu îl deschizi timp de 7 zile. Cele 12 cuvinte sunt singura cale de a-l recupera.';

  @override
  String get storageWarningHomeScreenTitle =>
      'Adaugă Kute pe ecranul principal';

  @override
  String get storageWarningHomeScreenBody =>
      'Pe ecranul principal, Kute își păstrează datele chiar dacă nu îl deschizi o vreme. Deschide meniul Partajare și alege Adaugă pe ecranul principal. Acolo Kute pornește gol: atinge Conectare și introdu cele 12 cuvinte.';

  @override
  String get storageWarningDockTitle => 'Adaugă Kute în Dock';

  @override
  String get storageWarningDockBody =>
      'În Safari, alege Fișier, apoi Adaugă în Dock. Kute se deschide apoi din Dock ca aplicație separată, despărțită de Safari. Pornește gol: alege Conectare și introdu cele 12 cuvinte.';

  @override
  String get shareSendFailed =>
      'Nu s-a putut trimite. Kute te va întreba din nou la următoarea deschidere.';

  @override
  String claimTitle(String sender, String amount) {
    return '$sender ți-a trimis $amount';
  }

  @override
  String get claimSomeone => 'Cineva';

  @override
  String claimMarketLine(String market) {
    return 'pentru o predicție pe $market';
  }

  @override
  String get claimButton => 'Revendică';

  @override
  String get claimClaiming => 'Se revendică';

  @override
  String get claimOnItsWay => 'Pe drum';

  @override
  String claimArrivesWhenOpens(String sender) {
    return 'Ajunge când $sender deschide Kute.';
  }

  @override
  String claimSentPrediction(String sender) {
    return '$sender ți-a trimis o predicție';
  }

  @override
  String claimSentInvestment(String sender) {
    return '$sender ți-a trimis o investiție';
  }

  @override
  String claimPickAmount(String outcome, String amount) {
    return '$outcome · $amount';
  }

  @override
  String claimWaitingForSender(String sender) {
    return 'Se așteaptă ca $sender să trimită';
  }

  @override
  String claimArrivedInDollars(String amount) {
    return '$amount a ajuns în Dolarii tăi';
  }

  @override
  String get claimPlacePrediction => 'Plasează predicția';

  @override
  String get claimPlaceInvestment => 'Plasează investiția';

  @override
  String get claimOpenMarket => 'Deschide piața';

  @override
  String get claimAlreadyClaimed => 'Acest link a fost deja revendicat.';

  @override
  String get claimExpired => 'Acest link a expirat.';

  @override
  String get claimUnavailable => 'Acest link nu este disponibil.';

  @override
  String get claimFailed => 'Nu s-a putut revendica. Încearcă din nou.';

  @override
  String get claimNeedsWallet =>
      'Portofelul tău încă se pregătește. Încearcă din nou în câteva momente.';

  @override
  String get shareMarketShareLink => 'Trimite linkul';

  @override
  String shareMarketLookAt(String title, String link) {
    return 'Uite asta pe Kute: $title $link';
  }

  @override
  String shareMarketChance(String chance) {
    return '$chance% șanse';
  }

  @override
  String get sendRecipientSearchHint => 'Nume, telefon sau orice adresă cripto';

  @override
  String get sendRecipientSearchHintNoPhone => 'Nume sau orice adresă cripto';

  @override
  String get sendMoveToYourDollars => 'Mută în Dolarii tăi';

  @override
  String get sendMoveToYourBitcoin => 'Mută în Bitcoin-ul tău';

  @override
  String sendWhatTitle(String name) {
    return 'Trimite către $name';
  }

  @override
  String get sendWhatSubtitle => 'Ce trimiți?';

  @override
  String get sendWhatGift => 'O predicție sau o investiție';

  @override
  String get sendDollarsTitle => 'Trimite dolari';

  @override
  String sendCoinTitle(String coin) {
    return 'Trimite $coin';
  }

  @override
  String get sendContacts => 'Contacte';

  @override
  String get sendToAFriend => 'Trimite unui prieten';

  @override
  String get sendToAFriendSub => 'Revendică cu Kute, fără portofel';

  @override
  String get sendDollarsToAFriend => 'Trimite dolari unui prieten';

  @override
  String get sendSomeoneElse => 'Altcineva';

  @override
  String get sendAllowContactsInSettings => 'Permite contactele în Setări';

  @override
  String get sendAllowContactsInSettingsSub =>
      'Kute poate afișa doar contactele pe care le permiți';

  @override
  String get sendNoContactsMatch => 'Niciun contact potrivit';

  @override
  String get sendContactsSearchHint => 'Caută contacte';

  @override
  String get sendContactsSeeYours => 'Vezi contactele tale';

  @override
  String get sendContactsSeeYoursSub =>
      'Trimite prietenilor din agenda telefonului';

  @override
  String sendLinkToPhone(String phone) {
    return 'Trimite un link la $phone';
  }

  @override
  String get sendBadgeKute => 'Pe Kute';

  @override
  String get sendBadgeLightning => 'Adresă Lightning';

  @override
  String get usdReceiveFromYourBitcoin => 'Din Bitcoin-ul tău';

  @override
  String get receiveFromYourDollars => 'Din Dolarii tăi';

  @override
  String usdDollarsBalanceLine(String amount) {
    return '$amount în Dolari';
  }

  @override
  String get receiveBitcoinAndLightning => 'Bitcoin și Lightning';

  @override
  String get sendRailBitcoinOnchain => 'Bitcoin · on-chain';

  @override
  String get sendRailLightning => 'Lightning';

  @override
  String get sendRailSpark => 'Spark';

  @override
  String usdSendNotNetworkAddress(String network) {
    return 'Nu este o adresă $network';
  }

  @override
  String usdSendResolvedRail(String network, String asset) {
    return '$network · $asset';
  }

  @override
  String get sendPickMarket => 'Trimite o predicție sau o investiție';

  @override
  String get sendPickMarketSub => 'Caută o piață, apoi alege partea';

  @override
  String get sendPickMarketSearchHint => 'Caută în predicții și investiții';

  @override
  String get sendPickMarketNoResults => 'Nicio potrivire';

  @override
  String get sendPickSideSub => 'Alege partea pe care o primesc';

  @override
  String get shareSendAgainWhatsApp => 'Trimite din nou prin WhatsApp';

  @override
  String get shareSendAgainSms => 'Trimite din nou prin SMS';

  @override
  String get sendToLabel => 'Trimite către';

  @override
  String get predictionsChance => 'șanse';

  @override
  String get actionSoon => 'Curând';

  @override
  String get sendDollarsCaption => '\$ · stocks · ₿';

  @override
  String get buyDollarsAction => 'Cumpără dolari';

  @override
  String get passkeyPrfUnsupportedTitle =>
      'Acest manager de parole nu poate păstra portofelul Kute';

  @override
  String get passkeyPrfUnsupportedBody =>
      'Nu acceptă cheia de care are nevoie Kute, așa că nu s-a creat nimic.';

  @override
  String get passkeyPrfUseApplePasswords => 'Folosește aplicația Parole';

  @override
  String get passkeyPrfUseGooglePasswordManager =>
      'Folosește Managerul de parole Google';

  @override
  String get passkeyPrfPickApplePasswords => 'Alege Parole când ți se cere';

  @override
  String get passkeyPrfPickGooglePasswordManager =>
      'Alege Managerul de parole Google când ți se cere';

  @override
  String get passkeyPrfUsePhraseInstead => 'Folosește o frază de recuperare';

  @override
  String get passkeyPrfTryAgain => 'Încearcă din nou';

  @override
  String get passkeyPrfSignInTitle =>
      'Acest manager de parole nu a returnat cheia Kute';

  @override
  String get passkeyPrfSignInBody =>
      'Nu s-a schimbat nimic. Încearcă din nou și alege managerul de parole care păstrează cheia de acces Kute.';

  @override
  String get passkeyPrfRestoreBody =>
      'Nu acceptă cheia de care are nevoie Kute ca să-ți deschidă portofelul. Restaurează în schimb cu fraza de recuperare.';

  @override
  String get passkeyPrfRestoreWithPhrase =>
      'Restaurează cu fraza de recuperare';

  @override
  String get passkeyChoiceWorksWithApple => 'Funcționează cu aplicația Parole';

  @override
  String get passkeyChoiceWorksWithGoogle =>
      'Funcționează cu Managerul de parole Google';

  @override
  String get sendRecipientSendingTo => 'Trimiți către';

  @override
  String get sendRecipientChange => 'Schimbă';

  @override
  String get sendOtherContacts => 'Alte contacte';

  @override
  String get chartSheetTitle => 'Grafic';

  @override
  String get chartIndEmaNote => 'Tendință pe termen scurt, se întoarce repede';

  @override
  String get chartIndBb => 'Benzi Bollinger';

  @override
  String get chartIndBbNote => 'Cât oscilează de obicei prețul';

  @override
  String get chartIndRsiNote => 'Dacă cumpărările sau vânzările sunt exagerate';

  @override
  String get chartIndMacdNote => 'Impulsul se întoarce în sus sau în jos';

  @override
  String get chartIndVwapNote => 'Prețul mediu plătit, ponderat cu volumul';

  @override
  String get chartIndVolumeNote => 'Cât s-a tranzacționat în fiecare perioadă';

  @override
  String get chartReset => 'Resetează';

  @override
  String chartPaneLimit(String name) {
    return '$name este oprit: sub grafic încap două';
  }

  @override
  String get chartToolCursor => 'Cursor';

  @override
  String get chartToolHorizontalLine => 'Linie orizontală';

  @override
  String get chartToolPriceLine => 'Linie de preț';

  @override
  String get chartPriceLines => 'Linii de preț';

  @override
  String get chartPriceLineNew => 'Linie nouă';

  @override
  String get chartPriceLineNewNote =>
      'Verificată doar cât timp Kute e deschisă';

  @override
  String get chartPriceLineAbove => 'Peste preț';

  @override
  String get chartPriceLineBelow => 'Sub preț';

  @override
  String chartPriceLineReachedOn(String when) {
    return 'Atinsă pe $when';
  }

  @override
  String chartPriceLineReachedToast(String coin, String price) {
    return '$coin a atins $price';
  }

  @override
  String chartPriceLineLimit(int count) {
    return 'Ai $count linii de preț. Elimină una pentru a adăuga alta.';
  }

  @override
  String get chartPriceLineAtPrice =>
      'Acesta este prețul actual. Alege un nivel deasupra sau dedesubt.';

  @override
  String get chartPriceLineTooFar =>
      'Este prea departe de preț. Alege un nivel mai apropiat.';

  @override
  String get chartPriceLineRemoveTitle => 'Elimini această linie de preț?';

  @override
  String chartPriceLineRemoveBody(String coin, String price) {
    return '$coin la $price';
  }

  @override
  String get chartPriceLineRemoveCta => 'Elimină';

  @override
  String get chartMoreTools => 'Mai mult';

  @override
  String get chartColor => 'Culoare';

  @override
  String get chartBlueColor => 'Albastru';

  @override
  String get chartLineSolid => 'Linie continuă';

  @override
  String get chartLineDashed => 'Linie întreruptă';

  @override
  String get chartExtendLine => 'Prelungește la dreapta';

  @override
  String get chartLock => 'Blochează';

  @override
  String get chartUnlock => 'Deblochează';

  @override
  String get chartDuplicate => 'Duplică';

  @override
  String chartHintTapFirstPoint(String tool) {
    return 'Atinge primul punct: $tool';
  }

  @override
  String get chartHintTapSecondPoint => 'Acum atinge al doilea punct.';

  @override
  String chartHintToolKept(String tool) {
    return '$tool rămâne activ. Atinge-l ca să te oprești.';
  }

  @override
  String get chartHintLocked => 'Blocat. Deblochează ca să-l muți.';

  @override
  String get chartHintPickToolKeep =>
      'Alege un instrument. Atinge de două ori ca să rămână activ.';

  @override
  String hlAboutTradedOn(String venue, String kind) {
    return 'Tranzacționat pe $venue · $kind';
  }

  @override
  String hlAboutMarketLabel(String name, String ticker) {
    return '$name ($ticker)';
  }

  @override
  String hlAboutFallbackBuilder(String market, String kind, String venue) {
    return '$market · $kind tranzacționat pe $venue prin Hyperliquid.';
  }

  @override
  String hlAboutFallbackMain(String market, String kind) {
    return '$market · $kind tranzacționat pe Hyperliquid.';
  }

  @override
  String get hlAboutKindCryptoPerp => 'un contract perpetuu pe un token cripto';

  @override
  String get hlAboutKindStockPerp => 'un contract perpetuu legat de o acțiune';

  @override
  String get hlAboutKindCommodityPerp =>
      'un contract perpetuu legat de o marfă';

  @override
  String get hlAboutKindIndexPerp => 'un contract perpetuu legat de un indice';

  @override
  String get hlAboutKindFxPerp => 'un contract perpetuu pe o pereche valutară';

  @override
  String get hlAboutKindPreIpoPerp =>
      'un contract perpetuu pe o companie privată înainte de IPO';

  @override
  String get hlAboutKindRatesPerp => 'un contract perpetuu pe rata dobânzii';

  @override
  String get hlAboutKindPerp => 'un contract perpetuu';

  @override
  String get hlAboutKindSpot => 'un token spot';

  @override
  String get hlAboutKindStockSpot => 'un token spot care urmărește o acțiune';

  @override
  String get hlAboutKindCommoditySpot => 'un token spot care urmărește o marfă';

  @override
  String get hlAboutKindIndexSpot => 'un token spot care urmărește un indice';

  @override
  String get receiptAskWhatHappened => 'Ce s-a întâmplat aici?';

  @override
  String receiptCardOnSide(String side) {
    return 'Sunt cu $side';
  }

  @override
  String get receiptCardEntryChance => 'Șansa la intrare';

  @override
  String get receiptCardCashedOut => 'Încasat';

  @override
  String receiptCardSoldFor(String amount) {
    return 'Vândut cu $amount';
  }

  @override
  String get receiptCardNotThisTime => 'Nu de data asta';

  @override
  String get receiptCardPaidOut => 'Plătit';

  @override
  String get receiptCardMoved => 'Mutat';

  @override
  String get receiptEdgeNoBank =>
      'Nicio bancă nu a fost rănită în această plată.';

  @override
  String get receiptEdgeSentNext => 'Trimis. Următorul.';

  @override
  String get receiptEdgeLanded => 'A ajuns. Niciun formular completat.';

  @override
  String get receiptEdgeIncoming => 'E pe drum. Răbdarea e o funcție.';

  @override
  String get receiptEdgeMoved => 'Aceiași bani. Loc mai bun.';

  @override
  String get receiptEdgeStacked => 'Am mai strâns puțin.';

  @override
  String get receiptEdgeTookSome => 'Am luat ceva de pe masă.';

  @override
  String get receiptEdgeLockedIn => 'Hotărât. Acum așteptăm.';

  @override
  String get receiptEdgeOnRecord => 'Predicția mea. Oficial.';

  @override
  String get receiptEdgeTookWin => 'Am luat câștigul și am plecat.';

  @override
  String get receiptEdgeCutIt => 'Am tăiat-o. Mergem mai departe.';

  @override
  String get receiptEdgeInAndOut => 'Intrat și ieșit.';

  @override
  String get receiptEdgeWrongToday => 'Azi pe lângă. Mâine din nou.';

  @override
  String get receiptEdgeLesson => 'Lecție plătită integral.';

  @override
  String get receiptEdgeCollected => 'Am prezis. Am încasat.';

  @override
  String get receiptEdgeOpened => 'Înăuntru. Acum e rândul pieței.';

  @override
  String get receiptResult => 'Rezultat';

  @override
  String get categoryFilterPrompt => 'Filtru';

  @override
  String activityPaidFrom(String source) {
    return 'Plătit din $source';
  }

  @override
  String activityPaidFromBoth(String first, String second) {
    return 'Plătit din $first și $second';
  }

  @override
  String predictNextWindow(String time) {
    return 'Următoarea · $time';
  }

  @override
  String predictRoundWindow(String asset, String start, String end) {
    return '$asset Sus sau Jos · $start–$end';
  }

  @override
  String predictUpOrDownCompact(String asset, int minutes) {
    return '$asset sus sau jos · ${minutes}m';
  }

  @override
  String get sendFrequent => 'Frecvenți';

  @override
  String get sendAllContacts => 'Toate contactele';

  @override
  String get shareCardReadyTitle => 'Cardul tău e gata';

  @override
  String shareCardToday(String change) {
    return '$change azi';
  }

  @override
  String shareCardForNamed(String name) {
    return 'Pentru $name';
  }

  @override
  String get shareCardForYou => 'Pentru tine';

  @override
  String shareCardPickForNamed(String name) {
    return '$name, un pont pentru tine';
  }

  @override
  String get shareCardPickForYou => 'Un pont pentru tine';

  @override
  String get shareCardInvestmentForYou => 'O investiție pentru tine';

  @override
  String shareCardInvestmentForNamed(String name) {
    return '$name, o investiție pentru tine';
  }

  @override
  String shareCardPositionInvest(String side, String asset) {
    return '$side $asset';
  }

  @override
  String shareCardOutcomeToWin(String outcome) {
    return '$outcome câștigă';
  }

  @override
  String shareCardInBitcoin(String amount) {
    return 'în bitcoin · $amount';
  }

  @override
  String get shareCardClaimOnKute => 'Revendică pe Kute';

  @override
  String get shareEdgeStockEarly =>
      'Unii dintre noi cumpără înainte de titluri.';

  @override
  String shareEdgeStockWelcome(String change) {
    return 'Crește cu $change. Cu plăcere.';
  }

  @override
  String shareEdgeStockToldYou(String name) {
    return '$name. Ți-am zis.';
  }

  @override
  String get shareEdgeStockDiscount => 'Reducere, nu dezastru.';

  @override
  String get shareEdgeStockPanic => 'Cumpăr cât tu intri în panică.';

  @override
  String shareEdgePredictionEarly(String chance) {
    return '$chance spune că sunt în avans, nu în eroare.';
  }

  @override
  String shareEdgePredictionCrowd(String chance) {
    return '$chance din mulțime greșește.';
  }

  @override
  String get shareEdgePredictionDare => 'Alege cealaltă parte. Te provoc.';

  @override
  String get shareEdgePredictionPolitics =>
      'Sondajele sunt păreri. Asta e bani.';

  @override
  String shareEdgePredictionSports(String outcome) {
    return '$outcome sau nimic.';
  }

  @override
  String get shareEdgeMoneyWisely => 'Cheltuie-i cu cap. Sau nu.';

  @override
  String get shareEdgeMoneyFlex => 'Consideră asta un flex.';

  @override
  String get shareEdgeMoneyBitcoin => 'Bitcoin gratis. Rar vezi așa ceva.';

  @override
  String get shareEdgeBragPattern => 'Nu noroc. Recunoaștere de tipare.';

  @override
  String shareEdgeBragScrolling(String amount) {
    return '$amount cât tu dădeai scroll.';
  }

  @override
  String get shareEdgeBragStillTrading =>
      'Pe minus serios, dar tot tranzacționez.';

  @override
  String shareEdgeBragCharacter(String amount) {
    return 'Formare de caracter, câte $amount.';
  }

  @override
  String get shareEdgePatience => 'Răbdarea e tot o poziție.';

  @override
  String shareCardChanceOf(String outcome) {
    return 'Șanse pentru $outcome';
  }

  @override
  String shareCardAmountOn(String amount, String outcome) {
    return '$amount pe $outcome';
  }

  @override
  String get bragMyPosition => 'Poziția mea';

  @override
  String get shareCardOutcomeYes => 'Da';

  @override
  String get shareCardOutcomeNo => 'Nu';

  @override
  String shareCardHeadlineUp(String name, String price, String change) {
    return '$name: $price, în creștere cu $change azi';
  }

  @override
  String shareCardHeadlineDown(String name, String price, String change) {
    return '$name: $price, în scădere cu $change azi';
  }

  @override
  String shareCardHeadlineIs(String name, String price) {
    return '$name: $price';
  }

  @override
  String shareCardHeadlinePreIpo(String name, String price) {
    return '$name: preț implicit de $price';
  }

  @override
  String shareCardHeadlineBarrel(String name, String price) {
    return '$name: $price pe baril';
  }

  @override
  String shareCardHeadlineOunce(String name, String price) {
    return '$name: $price pe uncie';
  }

  @override
  String shareCardHeadlineAt(String name, String price) {
    return '$name: $price';
  }

  @override
  String shareCardHeadlinePoliticsNamed(String outcome, String chance) {
    return 'Piețele: șansă de $chance pentru $outcome';
  }

  @override
  String shareCardHeadlinePoliticsBinary(String chance) {
    return 'Piețele îi dau o șansă de $chance';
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
    return '$outcome: $chance să câștige';
  }

  @override
  String shareCardHeadlineCryptoBinary(String chance) {
    return 'Șansă de $chance să se întâmple';
  }

  @override
  String shareCardHeadlineCryptoNamed(String chance, String outcome) {
    return 'Șansă de $chance pentru $outcome';
  }

  @override
  String shareCardHeadlineEconomyBinary(String chance) {
    return 'Probabilitate de $chance să se întâmple';
  }

  @override
  String shareCardHeadlineEconomyNamed(String chance, String outcome) {
    return 'Probabilitate de $chance: $outcome';
  }

  @override
  String shareCardHeadlineSayYes(String chance) {
    return '$chance spun da';
  }

  @override
  String shareCardHeadlineSayNo(String chance) {
    return '$chance spun nu';
  }

  @override
  String shareCardHeadlineFallback(String outcome, String chance) {
    return '$outcome: șansă de $chance';
  }

  @override
  String claimCardFromFriendNamed(String name) {
    return '$name, un prieten ți-a trimis';
  }

  @override
  String get claimCardFromFriend => 'Un prieten ți-a trimis';

  @override
  String claimCardPickNamed(String name) {
    return '$name, un prieten ți-a trimis un pont';
  }

  @override
  String get claimCardPick => 'Un prieten ți-a trimis un pont';

  @override
  String get claimCardTapClaim => 'Sunt ai tăi. Atinge Revendică.';

  @override
  String get bragWonCaps => 'Am zis eu';

  @override
  String bragWonFrom(String entry) {
    return 'Câștigat de la $entry';
  }

  @override
  String bragWonPaidPayout(String paid, String payout) {
    return 'Plătit $paid · Încasat $payout';
  }

  @override
  String get bragWonAction => 'Laudă-te cu câștigul ăsta';

  @override
  String get bragEdgeWonReceipts => 'S-a decis. Dovezile atașate.';

  @override
  String bragEdgeWonAgedWell(String entry) {
    return 'Intrat la $entry. A îmbătrânit frumos.';
  }

  @override
  String bragEdgeWonRight(String amount) {
    return '$amount pentru că am avut dreptate.';
  }

  @override
  String get challengeToggle => 'Provoacă-i';

  @override
  String get challengeToggleSub => 'Provoacă-i să aleagă cealaltă parte';

  @override
  String get challengeCaps => 'Te provoc';

  @override
  String challengeCapsNamed(String name) {
    return '$name, te provoc';
  }

  @override
  String get challengeCapsRecipient => 'Un prieten te provoacă';

  @override
  String challengeCapsRecipientNamed(String name) {
    return '$name, o provocare';
  }

  @override
  String get challengeMySide => 'Partea mea';

  @override
  String get challengeFriendSide => 'Prietenul';

  @override
  String get challengeYourSide => 'Partea ta?';

  @override
  String challengeStake(String amount) {
    return '$amount de jucat, din partea mea';
  }

  @override
  String challengeEdgeWrong(String side) {
    return 'Sunt pe $side. Crezi că greșesc? Alege cealaltă parte.';
  }

  @override
  String challengeEdgeFight(String side) {
    return 'Zic $side. Te bagi?';
  }

  @override
  String challengeEdgeProve(String side) {
    return '$side. Demonstrează că greșesc.';
  }

  @override
  String challengeEdgeMove(String side) {
    return 'Am ales $side. E rândul tău.';
  }

  @override
  String get shareEdgeMoneyNoStrings => 'Fără condiții. Am verificat.';

  @override
  String get shareEdgeMoneyMakeItText => 'Bani, dar sub formă de mesaj.';

  @override
  String get shareEdgeMoneyLowBar => 'Mai rapid ca banca. Ștacheta e jos.';

  @override
  String get shareEdgeMoneyNoForms => 'Fără formulare. Fără vorbe goale.';

  @override
  String get shareEdgeMoneyActNatural => 'Surpriză. Poartă-te normal.';

  @override
  String get shareEdgeMoneyInAdvance => 'Cu plăcere, de pe acum.';

  @override
  String shareEdgeMoneyNoQuestions(String amount) {
    return '$amount, fără întrebări.';
  }

  @override
  String get shareEdgeMoneyNotALoan => 'Un cadou. Nu un împrumut. Probabil.';

  @override
  String get shareEdgeMoneyAllAtOnce => 'Nu-i cheltui pe toți odată.';

  @override
  String get shareEdgeMoneyGetUsed => 'Nu te obișnui cu asta.';

  @override
  String get shareEdgeMoneyLittleEgo => 'Cu drag. Și cu un pic de ego.';

  @override
  String get shareEdgeMoneyNoBank => 'Nicio bancă n-a fost consultată.';

  @override
  String get shareEdgeMoneyHandlePatience =>
      'Bitcoin. A se manevra cu răbdare.';

  @override
  String get shareEdgeMoneyStackResponsibly => 'Strânge cu responsabilitate.';

  @override
  String get shareEdgeMoneyNoLecture => 'Bitcoin. Fără predică.';

  @override
  String get shareEdgeMoneyTinySats => 'Sats mici. Responsabilitate mare.';

  @override
  String get shareEdgeMoneySameDollars => 'Dolari digitali. Aceiași dolari.';

  @override
  String get shareEdgeMoneyNoEnvelope => 'Bani cash, fără plic.';

  @override
  String get shareEdgeMoneyNoExchange => 'Dolari. Fără cursul de la aeroport.';

  @override
  String get shareEdgePickScreenshot => 'Predicția mea. Fă-i screenshot.';

  @override
  String get shareEdgePickSaidFirst => 'Dosar: am zis-o eu primul.';

  @override
  String shareEdgePickFinalAnswer(String side) {
    return '$side. Răspuns final.';
  }

  @override
  String get shareEdgePickStrongOpinion => 'Nu e sfat. Doar o părere fermă.';

  @override
  String get shareEdgePickDidReading => 'M-am documentat. În mare.';

  @override
  String get shareEdgePickToldYouSo => 'Păstrez asta pentru „ți-am zis”.';

  @override
  String get shareEdgePickConviction => 'Convingerea îmi stă bine.';

  @override
  String get shareEdgePickNotFree => 'Părerile sunt gratis. Asta nu.';

  @override
  String shareEdgePickAmountSays(String amount, String side) {
    return '$amount votează $side.';
  }

  @override
  String get shareEdgePickLowDrama => 'Dramă puțină. Convingere multă.';

  @override
  String get shareEdgePickInsufferable => 'Dacă iese, o să fiu insuportabil.';

  @override
  String get shareEdgePickRevolutionary => 'Merg pe favorit. Revoluționar.';

  @override
  String shareEdgePickSmartCrowd(String chance) {
    return '$chance sunt de acord. Lume isteață.';
  }

  @override
  String get shareEdgePickSafePick => 'Alegere sigură. Tot alegere.';

  @override
  String get shareEdgePickWithOdds => 'Am mers cu șansele. Șocant.';

  @override
  String get shareEdgePickOnPurpose => 'Outsider. Intenționat.';

  @override
  String shareEdgePickOnlySee(String chance) {
    return 'Doar $chance o văd. Mie-mi convine.';
  }

  @override
  String get shareEdgePickLongShot => 'Șansă mică. Explicație scurtă.';

  @override
  String get shareEdgePickContrarian => 'Contra curentului, nu confuz.';

  @override
  String get shareEdgeTopicDebates => 'Dezbaterile fac zgomot. Șansele, nu.';

  @override
  String get shareEdgeTopicCoach => 'Azi toată lumea e selecționer.';

  @override
  String get shareEdgeTopicVolatility => 'Volatilitate inclusă. Gratuit.';

  @override
  String get shareEdgeTopicMinutes => 'Am citit minutele ședinței. Toate.';

  @override
  String get shareEdgeMarketPickOrWatch => 'Alege o parte. Sau doar privește.';

  @override
  String get shareEdgeMarketHasOdds => 'Părerile-s gratis. Asta are șanse.';

  @override
  String get shareEdgeMarketUntilResolves =>
      'Toți sunt experți până se decide.';

  @override
  String get shareEdgeMarketGroupChat => 'Grupul, fă cunoștință cu șansele.';

  @override
  String get shareEdgeMarketHotTakes => 'Păreri tari? Șansele sunt atașate.';

  @override
  String get shareEdgeMarketJustMarket => 'Nu e sfat. Doar piața.';

  @override
  String get shareEdgeMarketOddsMove => 'Șansele se mișcă. Întrebarea, nu.';

  @override
  String get shareEdgeMarketYourCall => 'Tu decizi. Fără presiune.';

  @override
  String get shareEdgeMarketDiscuss => 'Discutați. Calm.';

  @override
  String get shareEdgeMarketWhereLand => 'Tu de ce parte ești?';

  @override
  String shareEdgeMarketSayDiscuss(String chance, String side) {
    return '$chance zic $side. Discutați.';
  }

  @override
  String get shareEdgeMarketHarder => 'Da sau nu. Mai greu decât pare.';

  @override
  String get shareEdgeMarketTwoAnswers => 'O întrebare. Două răspunsuri.';

  @override
  String shareEdgeMarketNotGuarantee(String chance) {
    return '$chance nu e o garanție.';
  }

  @override
  String get shareEdgeMarketFeelings => 'Întrebare simplă. Trăiri complicate.';

  @override
  String get shareEdgeMarketLikely => 'Probabil nu înseamnă sigur.';

  @override
  String shareEdgeMarketLeads(String leader) {
    return '$leader conduce. Nimic nu e decis.';
  }

  @override
  String shareEdgeMarketCoronation(String chance) {
    return '$chance nu e o încoronare.';
  }

  @override
  String shareEdgeMarketHistoryWait(String leader) {
    return 'Graficul: $leader. Istoria: mai stai.';
  }

  @override
  String get shareEdgeMarketAskTomorrow => 'Favorit azi. Mai întreabă mâine.';

  @override
  String get shareEdgeMarketCrowdedField =>
      'Mulți candidați. Un singur răspuns.';

  @override
  String shareEdgeMarketStayTuned(String leader, String chance) {
    return '$leader la $chance. Rămâi pe aproape.';
  }

  @override
  String get shareEdgeMarketLeadingNotWinning =>
      'A conduce nu înseamnă a câștiga.';

  @override
  String get shareEdgeMarketNotSureThing => 'Favorit, nu câștigător sigur.';

  @override
  String get shareEdgeMarketUpsets => 'Surprizele există. Și favoriții.';

  @override
  String get shareEdgeMarketGameDecides => 'Decide meciul. Nu comentariile.';

  @override
  String get shareEdgeMarketOddsDontPlay => 'Șansele nu joacă meciul.';

  @override
  String get shareEdgeMarketScoreboard => 'Vorbe acum. Tabela mai târziu.';

  @override
  String challengeEdgeComeAtMe(String side) {
    return '$side. Vino, dacă îndrăznești.';
  }

  @override
  String challengeEdgeOnNotice(String side) {
    return 'Sunt pe $side. Ești avertizat.';
  }

  @override
  String challengeEdgeTalkCheap(String side) {
    return '$side. Vorba e ieftină. Alege.';
  }

  @override
  String challengeEdgeScared(String side) {
    return '$side. Ți-e frică? Te înțeleg.';
  }

  @override
  String challengeEdgeKnowBetter(String side) {
    return '$side. Doar dacă știi tu mai bine.';
  }

  @override
  String challengeEdgeTurnWrong(String side) {
    return 'Sunt pe $side. Rândul tău să greșești.';
  }

  @override
  String challengeEdgeNotSorry(String side) {
    return '$side, și nu-mi pare rău.';
  }

  @override
  String challengeEdgeAllYours(String side) {
    return 'Am luat $side. Cealaltă e a ta.';
  }

  @override
  String challengeEdgeConvince(String side) {
    return '$side. Convinge-mă de contrariu.';
  }

  @override
  String challengeEdgeSeeYou(String side) {
    return '$side. Ne vedem la deznodământ.';
  }

  @override
  String challengeEdgeReceipts(String side) {
    return 'Sunt pe $side. Vino cu dovezi.';
  }

  @override
  String get shareEdgeStockJustChart => 'Nu e sfat. Doar un grafic.';

  @override
  String get shareEdgeStockFeelings => 'Graficelor nu le pasă de sentimente.';

  @override
  String shareEdgeStockHeardOfIt(String name) {
    return '$name. Poate-ți sună cunoscut.';
  }

  @override
  String get shareEdgeStockActNormal => 'Zi verde. Poartă-te normal.';

  @override
  String shareEdgeStockJustChange(String change) {
    return 'Calm. E doar $change.';
  }

  @override
  String get shareEdgeStockIKnew => 'Nu zic că știam. Dar știam.';

  @override
  String get shareEdgeStockTomorrow => 'Sus azi. Mâine nu e treaba mea.';

  @override
  String shareEdgeStockGreenLooks(String name) {
    return '$name pe verde. Îi stă bine.';
  }

  @override
  String get shareEdgeStockEgoSteady => 'Graficul sus. Ego-ul stabil.';

  @override
  String get shareEdgeStockDontClap => 'Nu aplauda. Doar privește.';

  @override
  String get shareEdgeStockDoubleDigits => 'Două cifre. Accept.';

  @override
  String shareEdgeStockCheckShorts(String change) {
    return 'Plus $change. Sărmanii de pe short.';
  }

  @override
  String get shareEdgeStockCalmAsEver => 'Zi roșie. Calm ca de obicei.';

  @override
  String shareEdgeStockZoomOut(String change) {
    return 'Minus $change. Dă zoom out.';
  }

  @override
  String get shareEdgeStockPanicOptional =>
      'Scăderile vin. Panica e opțională.';

  @override
  String shareEdgeStockCharacterArc(String change) {
    return 'Minus $change. Evoluție de personaj.';
  }

  @override
  String get shareEdgeStockPlotTwist => 'O scădere. Nu un plot twist.';

  @override
  String get shareEdgeStockStillHere => 'Jos azi. Tot aici.';

  @override
  String get shareEdgeStockAsIntended => 'Volatilitatea: merge cum trebuie.';

  @override
  String get shareEdgeStockBadDay => 'Orice grafic are o zi proastă.';

  @override
  String shareEdgeStockDeepBreaths(String change) {
    return 'Minus $change. Respiră adânc.';
  }

  @override
  String get shareEdgeStockRiveting => 'Nu s-a întâmplat nimic. Captivant.';

  @override
  String get shareEdgeStockBoringUnderrated =>
      'Zi plată. Plictisul e subestimat.';

  @override
  String get shareEdgeStockSideways => 'Lateral e tot o direcție.';

  @override
  String get shareEdgeStockSuspicious => 'Nicio dramă azi. Suspect.';

  @override
  String get shareEdgeStockNap => 'Graficul a tras un pui de somn.';

  @override
  String get shareEdgeStockPaintDry => 'Văd cum se usucă vopseaua. Pro.';

  @override
  String get shareEdgeStockUnchanged => 'Neschimbat. Netulburat.';

  @override
  String get shareEdgeStockShortUnbothered => 'Pe short și relaxat.';

  @override
  String get shareEdgeStockNotEverythingUp => 'Nu totul urcă.';

  @override
  String get shareEdgeStockGravity => 'Și gravitația e o strategie.';

  @override
  String get shareEdgeStockShortHype => 'Short pe hype. Politicos.';

  @override
  String get shareEdgeStockShortContrarian => 'Contra curentului, cu grafic.';

  @override
  String get shareEdgeStockFlipSide => 'Cineva trebuie să ia cealaltă parte.';

  @override
  String shareEdgeStockAsPlanned(String change) {
    return 'Minus $change. Conform planului.';
  }

  @override
  String get shareEdgeStockICanWait => 'Sus azi. Pot să aștept.';

  @override
  String get shareEdgeBragQuietlyGreen => 'Discret, pe plus.';

  @override
  String get shareEdgeBragGreenSuits => 'Verdele îmi stă bine.';

  @override
  String get shareEdgeBragCopyMe => 'Aș explica, dar m-ai copia.';

  @override
  String get shareEdgeBragHumbleWorking => 'Modest? Lucrez la asta.';

  @override
  String get shareEdgeBragNotVibes => 'Rezultate, nu vibe-uri.';

  @override
  String get shareEdgeBragMildlyPleased => 'Nu-s surprins. Ușor mulțumit.';

  @override
  String get shareEdgeBragNotAPromise => 'Rezultate trecute. Nu o promisiune.';

  @override
  String get shareEdgeBragBeforeItChanges => 'Screenshot până nu se schimbă.';

  @override
  String get shareEdgeBragMainCharacter => 'Energie de personaj principal.';

  @override
  String shareEdgeBragUnbearable(String amount) {
    return '$amount. De-acum sunt insuportabil.';
  }

  @override
  String get shareEdgeBragBeingCalm => 'Așa arăt eu când sunt calm.';

  @override
  String get shareEdgeBragAllegedly => 'Sumă mare. Ego mic. Chipurile.';

  @override
  String get shareEdgeBragStillAWin => 'Câștig mic. Tot câștig.';

  @override
  String shareEdgeBragRome(String amount) {
    return '$amount. Încet, încet se face oțetul.';
  }

  @override
  String get shareEdgeBragModest => 'Modest. Ca mine.';

  @override
  String get shareEdgeBragHumbled => 'Temporar, mai modest.';

  @override
  String get shareEdgeBragRedPhase => 'Roșul e doar o fază.';

  @override
  String shareEdgeBragLessons(String amount) {
    return 'Minus $amount. Lecții incluse.';
  }

  @override
  String get shareEdgeBragNotOut => 'Jos, dar nu KO.';

  @override
  String get shareEdgeBragGrowth => 'Îmi postez pierderile. Evoluez.';

  @override
  String get shareEdgeBragHumbleEra => 'Asta e era mea modestă.';

  @override
  String get shareEdgeBragOnTheChin => 'Am încasat-o. Cu grație.';

  @override
  String get shareEdgeBragNotMyBest => 'Nu cea mai bună. Nici ultima.';

  @override
  String get shareEdgeBragDignified => 'Roșu, dar cu demnitate.';

  @override
  String get shareEdgeBragTuition => 'Pierderile sunt taxă de școlarizare.';

  @override
  String get shareEdgeBragNetCalm => 'Zero net. Calm net.';

  @override
  String get shareEdgeBragBalanced => 'Pe zero. Perfect echilibrat.';

  @override
  String get shareEdgeBragDidntPanic => 'Nici plus, nici minus, nici panică.';

  @override
  String get shareEdgeBragUndefeated => 'Zero la zero. Neînvins.';

  @override
  String get shareEdgeBragWithStyle => 'Lateral, cu stil.';

  @override
  String get shareEdgeBragSharedAnyway => 'Nimic de văzut. Am postat oricum.';

  @override
  String get shareEdgeBragSteadyHands => 'Linie dreaptă. Mână sigură.';

  @override
  String get shareEdgeBragBlinked => 'Piața a clipit. Eu, nu.';

  @override
  String get shareEdgeBragEvenTemper => 'Echilibrat. Ca temperamentul meu.';

  @override
  String get shareEdgeBragNoDrama => 'Zero dramă. Zero schimbare.';

  @override
  String get bragEdgeWonToldPolitely => 'Ți-am zis. Politicos.';

  @override
  String get bragEdgeWonNormal => 'Am avut dreptate. O să fiu normal.';

  @override
  String get bragEdgeWonMyFavour => 'S-a decis în favoarea mea.';

  @override
  String get bragEdgeWonPaysSometimes => 'Să ai dreptate plătește. Uneori.';

  @override
  String get bragEdgeWonAgreed => 'Piața a fost de acord. Până la urmă.';

  @override
  String get bragEdgeWonMySide => 'Partea mea a câștigat.';

  @override
  String get bragEdgeWonThenPayout => 'Răbdare, apoi plată.';

  @override
  String get bragEdgeWonNoNotes => 'Nimic de adăugat.';

  @override
  String get bragEdgeWonFutureSelf => 'Screenshot pentru viitorul meu eu.';

  @override
  String get bragEdgeWonEarlyThenRight => 'Devreme. Apoi cu dreptate.';

  @override
  String get bragEdgeWonCollecting => 'Încasez discret.';

  @override
  String get bragEdgeWonNotSurprised => 'Aș face pe surprinsul. Nu sunt.';

  @override
  String get receiptEdgeSentNoHold => 'Trimis. Fără muzică de așteptare.';

  @override
  String get receiptEdgeSentBeforeBank => 'Gata înainte să deschidă banca.';

  @override
  String get receiptEdgeSentDrama => 'Banii s-au mișcat. Drama, nu.';

  @override
  String get receiptEdgeSentBusinessDays => 'Secunde, nu zile lucrătoare.';

  @override
  String get receiptEdgeSentThankLater => 'Trimis. Mulțumește-mi mai târziu.';

  @override
  String get receiptEdgeSentEfficient => 'Generos și eficient.';

  @override
  String get receiptEdgeSentOneTap => 'O atingere. Fără formulare.';

  @override
  String get receiptEdgeSentPaidUp => 'Plătit. Mergem mai departe.';

  @override
  String get receiptEdgeSentAdult => 'Achitat. Ca un adult.';

  @override
  String receiptEdgeSentGone(String amount) {
    return '$amount. Câteva secunde și gata.';
  }

  @override
  String get receiptEdgeSentSaga => 'Să trimiți bani nu e o telenovelă.';

  @override
  String get receiptEdgeReceivedCasual => 'Am încasat. Lejer.';

  @override
  String get receiptEdgeReceivedNoted => 'Primit. Notat. Apreciat.';

  @override
  String receiptEdgeReceivedRicher(String amount) {
    return 'Plus $amount. Zero emoții.';
  }

  @override
  String get receiptEdgeReceivedThankYou => 'A ajuns înaintea lui „mersi”.';

  @override
  String get receiptEdgeReceivedMoodUp => 'Bani intrați. Moral sus.';

  @override
  String get receiptEdgeReceivedGrace => 'Primit cu grație.';

  @override
  String get receiptEdgeReceivedAskTwice =>
      'Nici n-a trebuit să cer de două ori.';

  @override
  String get receiptEdgeReceivedUnscheduled => 'Zi de salariu, neprogramată.';

  @override
  String get receiptEdgeReceivedNoMiddle => 'A ajuns. Fără bancă la mijloc.';

  @override
  String get receiptEdgeReceivedCompliments =>
      'Accept complimente și transferuri.';

  @override
  String get receiptEdgeIncomingAlmost =>
      'Aproape aici. Nu sta cu ochii pe el.';

  @override
  String get receiptEdgeIncomingLoading => 'Se încarcă. Calm.';

  @override
  String get receiptEdgeIncomingRefreshing => 'E pe drum. Refresh-ul nu ajută.';

  @override
  String get receiptEdgeIncomingNotChecking => 'E pe drum. Nu verific.';

  @override
  String get receiptEdgeIncomingPending => 'În așteptare. Ca orice lucru bun.';

  @override
  String get receiptEdgeIncomingPatienceMode =>
      'Pe drum. Modul răbdare: pornit.';

  @override
  String get receiptEdgeIncomingSnacks => 'Pe drum. Fără gustări incluse.';

  @override
  String get receiptEdgeIncomingMinute => 'Lucrurile bune durează un minut.';

  @override
  String get receiptEdgeIncomingMotion => 'Bani în mișcare.';

  @override
  String get receiptEdgeIncomingWatched => 'Un transfer urmărit nu mai ajunge.';

  @override
  String get receiptEdgeMovedFurniture => 'Rearanjez mobila.';

  @override
  String get receiptEdgeMovedDidntLose => 'I-am mutat. Nu i-am pierdut.';

  @override
  String get receiptEdgeMovedPockets => 'Buzunarul stâng, buzunarul drept.';

  @override
  String get receiptEdgeMovedRelocated => 'Bani, relocați.';

  @override
  String get receiptEdgeMovedNewRoom => 'Același proprietar. Cameră nouă.';

  @override
  String get receiptEdgeMovedHousekeeping => 'Curățenie, dar la bani.';

  @override
  String get receiptEdgeMovedShuffle => 'O rocadă strategică.';

  @override
  String get receiptEdgeMovedGrownUp => 'Mut bani ca un om mare.';

  @override
  String get receiptEdgeMovedOrganised => 'Organizat. Pentru scurt timp.';

  @override
  String get receiptEdgeMovedTidying => 'Doar fac ordine.';

  @override
  String get receiptEdgeMovedAllocating => 'Alocare. Foarte calm.';

  @override
  String get receiptEdgeBoughtOverthink => 'Nu m-am gândit prea mult.';

  @override
  String get receiptEdgeBoughtPile => 'Adăugat la grămadă.';

  @override
  String get receiptEdgeBoughtAccumulation => 'Acumulare discretă.';

  @override
  String get receiptEdgeBoughtToldNoOne => 'N-am spus nimănui. Până acum.';

  @override
  String get receiptEdgeBoughtNotTiming => 'Cumpăr, nu ghicesc momentul.';

  @override
  String receiptEdgeBoughtConviction(String amount) {
    return '$amount de convingere.';
  }

  @override
  String get receiptEdgeBoughtPatience => 'Pas unu: cumpăr. Pas doi: răbdare.';

  @override
  String get receiptEdgeBoughtNoise => 'Cumpăr. Ignor zgomotul.';

  @override
  String get receiptEdgeBoughtBackToDay =>
      'Cumpărat. Înapoi la treburile mele.';

  @override
  String get receiptEdgeBoughtShoes => 'Unii își cumpără pantofi.';

  @override
  String get receiptEdgeSoldKeptCool => 'Am vândut puțin. Cu sânge rece.';

  @override
  String get receiptEdgeSoldNoRegrets => 'Convertit. Fără regrete. Deocamdată.';

  @override
  String get receiptEdgeSoldDidntCheck => 'Vândut. Nu mă mai uit la preț.';

  @override
  String get receiptEdgeSoldLiquidity => 'Lichiditate, obținută.';

  @override
  String get receiptEdgeSoldLeftDrama => 'Am luat banii. Am lăsat drama.';

  @override
  String get receiptEdgeSoldSleeping => 'Vândut. Dorm bine.';

  @override
  String get receiptEdgeSoldCashPosition => 'Și cash-ul e o poziție.';

  @override
  String get receiptEdgeSoldDeliberately => 'Trecut pe cash. Intenționat.';

  @override
  String get receiptEdgeSoldPressed => 'Butonul de vânzare: apăsat. Calm.';

  @override
  String get receiptEdgeSoldLittleCash => 'Puțin cash n-a stricat niciodată.';

  @override
  String get receiptEdgePredictedCommitted => 'Decizie luată. În mare.';

  @override
  String get receiptEdgePredictedHardPart => 'Așteptarea e partea grea.';

  @override
  String get receiptEdgePredictedSkin => 'O părere, acum cu miză.';

  @override
  String get receiptEdgePredictedNails => 'Plasat. Unghiile, intacte.';

  @override
  String get receiptEdgePredictedTookSide => 'Am ales o parte. Cu sânge rece.';

  @override
  String get receiptEdgePredictedJustMySide => 'Nu e sfat. Doar partea mea.';

  @override
  String get receiptEdgePredictedResolution => 'Ne vedem la deznodământ.';

  @override
  String receiptEdgePredictedThatsThePost(String amount, String side) {
    return '$amount pe $side. Atât am de spus.';
  }

  @override
  String get receiptEdgeUpInUpOut => 'Intrat. Sus. Ieșit.';

  @override
  String get receiptEdgeUpEgo => 'Profit luat. Ego lăsat în urmă.';

  @override
  String get receiptEdgeUpWhileGreen => 'Am ieșit cât era verde.';

  @override
  String get receiptEdgeUpWhenToLeave => 'Să știi când să pleci e o artă.';

  @override
  String receiptEdgeUpDoneHere(String amount) {
    return '$amount. Am terminat aici.';
  }

  @override
  String get receiptEdgeUpBooked => 'Încasat.';

  @override
  String get receiptEdgeUpNoEncore => 'Ieșire pe verde. Fără bis.';

  @override
  String get receiptEdgeUpGreed => 'Lăcomia nu e strategie.';

  @override
  String get receiptEdgeUpDiscipline => 'Am plecat pe plus. Disciplină rară.';

  @override
  String get receiptEdgeUpWinIsWin => 'Un câștig e un câștig.';

  @override
  String get receiptEdgeDownDignity => 'Pierdere tăiată. Demnitate păstrată.';

  @override
  String get receiptEdgeDownExits => 'Și ieșirile sunt o artă.';

  @override
  String get receiptEdgeDownQuick => 'Am greșit, dar repede.';

  @override
  String get receiptEdgeDownLessonKept => 'Ieșit devreme. Lecția, păstrată.';

  @override
  String get receiptEdgeDownStubborn => 'Mai bine afară decât încăpățânat.';

  @override
  String get receiptEdgeDownTookL => 'Am luat L-ul. Am păstrat chitanța.';

  @override
  String get receiptEdgeDownNotMyDay => 'Închis. Nu a fost ziua mea.';

  @override
  String get receiptEdgeDownZeroTears => 'Ieșire pe roșu. Zero lacrimi.';

  @override
  String get receiptEdgeDownHalfSkill => 'Să recunoști e jumătate din artă.';

  @override
  String receiptEdgeDownTuition(String amount) {
    return '$amount. Școlarizare plătită.';
  }

  @override
  String get receiptEdgeFlatRoundTrip => 'Dus-întors. Fără suveniruri.';

  @override
  String get receiptEdgeFlatWiser => 'Înapoi la start. Mai înțelept.';

  @override
  String get receiptEdgeFlatZeroStress => 'Sumă zero. Stres zero.';

  @override
  String get receiptEdgeFlatNoHarm => 'Nicio pagubă. Niciun fault.';

  @override
  String get receiptEdgeFlatShrugged => 'Piața a ridicat din umeri. Și eu.';

  @override
  String get receiptEdgeFlatStory => 'Rezultat net: o poveste.';

  @override
  String get receiptEdgeLostNextQuestion => 'Următoarea întrebare.';

  @override
  String get receiptEdgeLostRudely => 'Piața n-a fost de acord. Brutal.';

  @override
  String get receiptEdgeLostHumour => 'Am pierdut una. Umorul a rămas.';

  @override
  String get receiptEdgeLostCompany => 'Greșit, dar în companie bună.';

  @override
  String get receiptEdgeLostOnMe => 'Asta-i vina mea.';

  @override
  String get receiptEdgeLostConfidence => 'Portofel mai ușor. Același tupeu.';

  @override
  String get receiptEdgeLostWrongly => 'Am prezis-o. Greșit.';

  @override
  String get receiptEdgeLostGraceful => 'Să pierzi elegant e un flex.';

  @override
  String get receiptEdgeLostOddsWereOdds => 'Șansele au fost șanse.';

  @override
  String get receiptEdgeLostAlreadyMoved => 'Merg mai departe. Am și plecat.';

  @override
  String get receiptEdgeLostUpLesson => 'Minus o predicție. Plus o lecție.';

  @override
  String get receiptEdgePaidResolved => 'Decis. Încasat.';

  @override
  String get receiptEdgePaidNormal => 'Plata a ajuns. Mă port normal.';

  @override
  String receiptEdgePaidInFull(String amount) {
    return '$amount, plată integrală.';
  }

  @override
  String get receiptEdgePaidCourtesy => 'Salariu, pentru că am avut dreptate.';

  @override
  String get receiptEdgeOpenedPulse => 'Poziție deschisă. Puls normal.';

  @override
  String get receiptEdgeOpenedCalmly => 'Intrat calm. Voi ieși calm.';

  @override
  String receiptEdgeOpenedInAt(String price) {
    return 'Intrat la $price. Notat.';
  }

  @override
  String get receiptEdgeOpenedNotRefreshing =>
      'Intrat. Nu dau refresh încontinuu.';

  @override
  String get receiptEdgeOpenedSized => 'Convingere, dozată responsabil.';

  @override
  String get receiptEdgeOpenedJustMine => 'Nu e sfat. Doar tranzacția mea.';

  @override
  String get receiptEdgeOpenedUnderstanding => 'Eu și graficul ne înțelegem.';

  @override
  String get receiptEdgeOpenedMyProblem => 'Intrarea mea. Problema mea.';

  @override
  String get receiptEdgeOpenedEither => 'Gata de orice direcție.';

  @override
  String shareMessageChallengeNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, alegerea mea: $outcome la $title. Alege cealaltă parte sau vino cu mine. $amount din partea mea: $url';
  }

  @override
  String shareMessageChallengeUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Alegerea mea: $outcome la $title. Alege cealaltă parte sau vino cu mine. $amount din partea mea: $url';
  }

  @override
  String get claimChallengeOtherSide => 'Alege cealaltă parte';

  @override
  String get claimChallengeSameSide => 'Aceeași parte ca prietenul tău';

  @override
  String claimChallengeFriendOn(String outcome) {
    return 'Prietenul tău e pe $outcome';
  }

  @override
  String get activityLatest => 'Recente';

  @override
  String get activityEarlier => 'Anterioare';

  @override
  String polyRowLeads(String leader, String chance) {
    return '$leader conduce · $chance';
  }

  @override
  String get predictAboveTarget => 'peste țintă';

  @override
  String get predictBelowTarget => 'sub țintă';

  @override
  String get sendAPrediction => 'Trimite o predicție';

  @override
  String get sendAnInvestment => 'Trimite o investiție';

  @override
  String get sendAPredictionSub => 'Primesc predicția pe care o alegi';

  @override
  String get sendAnInvestmentSub => 'Primesc investiția pe care o alegi';

  @override
  String get sendPickOutcomeSub => 'Alege rezultatul pe care îl primesc';

  @override
  String get sendPickAmountSub => 'Cât primesc?';

  @override
  String get sendToAFriendLabel => 'Unui prieten';

  @override
  String get sendPickRowSub => 'Sau o investiție. Caută o piață, alege partea';

  @override
  String get chartSheetChartType => 'Tip de grafic';

  @override
  String get chartGroupTrend => 'Tendință';

  @override
  String get chartGroupMomentum => 'Impuls';

  @override
  String get chartGroupVolatility => 'Volatilitate';

  @override
  String get chartGroupDisplay => 'Afișare';

  @override
  String get chartLogScaleNote => 'Același % mișcare, aceeași înălțime';

  @override
  String get chartYourTrades => 'Tranzacțiile tale';

  @override
  String get chartYourTradesNote => 'Cumpărările și vânzările tale aici';

  @override
  String get chartIndSmaNote => 'Tendință pe termen lung, se întoarce încet';

  @override
  String get chartIndStNote =>
      'Un stop mobil care se întoarce odată cu tendința';

  @override
  String get chartIndSrsiNote =>
      'Oscilații rapide de supracumpărare și supravânzare';

  @override
  String get chartIndAtrNote => 'Cât se mișcă de obicei o perioadă';

  @override
  String get chartIndIchimokuNote => 'Trend și niveluri într-un nor';

  @override
  String get chartIndPivotNote => 'Nivelurile de azi, din intervalul de ieri';

  @override
  String get chartIndAdxNote => 'Cât de puternic e trendul';

  @override
  String get chartIndObvNote => 'Dacă volumul susține mișcarea';

  @override
  String get chartIndVp => 'Profil de volum';

  @override
  String get chartIndVpNote =>
      'Prețurile la care s-a tranzacționat cel mai mult';

  @override
  String chartPriceLimit(String name) {
    return '$name este oprit: pe preț încap patru';
  }

  @override
  String chartIndSettingsTitle(String name) {
    return 'Setări $name';
  }

  @override
  String get chartParamLength => 'Lungime';

  @override
  String get chartParamFast => 'Rapidă';

  @override
  String get chartParamSlow => 'Lentă';

  @override
  String get chartParamSignal => 'Semnal';

  @override
  String get chartParamMultiplier => 'Multiplicator';

  @override
  String get chartParamRsiLength => 'Lungime RSI';

  @override
  String get chartParamStochLength => 'Lungime stocastic';

  @override
  String get chartParamSmoothK => 'Netezire %K';

  @override
  String get chartParamSmoothD => 'Netezire %D';

  @override
  String get chartParamRows => 'Rânduri';

  @override
  String get chartParamSmoothing => 'Netezire';

  @override
  String get chartParamConversion => 'Linia de conversie';

  @override
  String get chartParamBase => 'Linia de bază';

  @override
  String get chartParamSpanB => 'Span B';

  @override
  String get chartParamDisplacement => 'Deplasare';

  @override
  String get polyPeriodMatch => 'Meci';

  @override
  String get polyPeriodFullGame => 'Meci complet';

  @override
  String polyPeriodGame(int number) {
    return 'Jocul $number';
  }

  @override
  String polyPeriodMap(int number) {
    return 'Harta $number';
  }

  @override
  String polyPeriodSet(int number) {
    return 'Setul $number';
  }

  @override
  String get polyPeriodFirstHalf => 'Repriza 1';

  @override
  String get polyPeriodSecondHalf => 'Repriza 2';

  @override
  String polyPeriodQuarter(int number) {
    return 'Q$number';
  }

  @override
  String polyPeriodPeriod(int number) {
    return 'Perioada $number';
  }

  @override
  String get polyPeriodFirstFive => 'Primele 5 inninguri';

  @override
  String get polyPeriodFirstInning => 'Primul inning';

  @override
  String get polyLineSetHandicap => 'Handicap seturi';

  @override
  String get polyLineTotalGames => 'Total jocuri';

  @override
  String get polyLineTotalSets => 'Total seturi';

  @override
  String get polyLineTotalKills => 'Total eliminări';

  @override
  String get polyLineTotalRounds => 'Total runde';

  @override
  String get polyLineDuration => 'Durată';

  @override
  String get polyLineTeamTotals => 'Totaluri pe echipă';

  @override
  String get polyLinePlayers => 'Jucători';

  @override
  String polyLinesNotTrading(int count) {
    return 'Încă nu se tranzacționează · $count';
  }

  @override
  String polyLinesSettled(int count) {
    return 'Decise · $count';
  }

  @override
  String get polySideOver => 'Peste';

  @override
  String get polySideUnder => 'Sub';

  @override
  String get sendPickCardSub => 'Alege o piață, partea și suma';

  @override
  String get sendPredictionCta => 'Trimite predicția';

  @override
  String get sendInvestmentCta => 'Trimite investiția';

  @override
  String get sendPickYourFriend => 'Prietenul tău';

  @override
  String sendPickGets(String who, String amount, String market, String side) {
    return '$who primește $amount pe $market — $side';
  }

  @override
  String sendPickSideAtChance(String side, String chance) {
    return '$side la $chance';
  }

  @override
  String get sendPickHowItWorks => 'O revendică și o plasează cu o atingere';

  @override
  String get shareCardPredictionForYou => 'O predicție pentru tine';

  @override
  String shareCardPredictionForNamed(String name) {
    return '$name, o predicție pentru tine';
  }

  @override
  String get slipShareEnterAmount => 'Introdu o sumă de trimis';

  @override
  String slipShareMinimum(String amount) {
    return 'Introdu cel puțin $amount ca să trimiți';
  }

  @override
  String slipShareYesOnly(String outcome) {
    return 'Se poate trimite doar Da pe $outcome. Treci pe Da ca să trimiți.';
  }

  @override
  String get sendPickMarketHow =>
      'Găsește o piață, alege partea și suma, apoi atinge Sal ca să trimiți';

  @override
  String slipSendCta(String amount, String side) {
    return 'Trimite $amount · $side';
  }

  @override
  String slipSendYesOnly(String outcome) {
    return 'Se poate trimite doar Da pe $outcome';
  }

  @override
  String get sendPickChipFriend => 'Trimiți unui prieten';

  @override
  String get sendPickSearchHint => 'Caută predicții și investiții';

  @override
  String get sendPickSheetTitle => 'Alege un cadou';

  @override
  String sendPickSheetTitleNamed(String name) {
    return 'Alege un cadou pentru $name';
  }

  @override
  String sendPickChipForNamed(String name) {
    return 'Pentru $name';
  }

  @override
  String sendPickTradeSide(String side) {
    return 'Trimite $side';
  }

  @override
  String get sendPickBarPickOutcome => 'Alege un rezultat';

  @override
  String sendPickBarBuyingFor(String name) {
    return 'Îl cumperi pentru $name';
  }

  @override
  String get sendPickBarBuyingForFriend => 'Îl cumperi pentru un prieten';

  @override
  String get inviteCardCaps => 'Ești invitat';

  @override
  String inviteCardDiscount(String discount) {
    return '$discount reducere';
  }

  @override
  String get inviteCardFees => 'la comisioanele Kute';

  @override
  String get inviteCardJoin => 'Vino cu mine pe Kute';

  @override
  String get inviteCardUseCode => 'Folosește codul meu la înscriere';

  @override
  String get shareEdgeInviteWelcome => 'Te-am adus aici. Cu plăcere.';

  @override
  String get shareEdgeInviteGroupChat =>
      'Grupul tău de chat avea nevoie de asta.';

  @override
  String get shareEdgeInviteSurprised =>
      'Ai fost recomandat. Prefă-te surprins.';

  @override
  String get shareEdgeInviteTwice => 'Nu mă pune să întreb de două ori.';

  @override
  String get shareEdgeInviteChainLetter => 'Nu e un lanț. E puțin mai bine.';

  @override
  String get shareEdgeInviteCut =>
      'Eu primesc o parte. Tu o reducere. Toată lumea e bine.';

  @override
  String get shareEdgeInviteFees =>
      'Comisioane mai mici. Același număr de păreri.';

  @override
  String get shareEdgeInviteDog => 'Reducerea e reală. Câinele e impasibil.';

  @override
  String get balanceGoalShareMyLevel => 'Distribuie nivelul meu';

  @override
  String get goalCardCaps => 'Nivelul meu';

  @override
  String get shareEdgeGoalNotFlex => 'Nu mă laud. E doar un nivel.';

  @override
  String get shareEdgeGoalUnimpressed =>
      'Sal a verificat. Tot nu e impresionat.';

  @override
  String get shareEdgeGoalNoRush => 'Câte un nivel. Fără grabă.';

  @override
  String get shareEdgeGoalNobodyAsked =>
      'N-a întrebat nimeni. Distribui oricum.';

  @override
  String get shareEdgeGoalSaysNothing =>
      'Sal zice că nu e nimic. Zice asta des.';

  @override
  String get shareEdgeGoalOnPurpose => 'Urcare lentă. Intenționat.';

  @override
  String get shareEdgeGoalNoTrophy => 'Fără trofeu. Doar un câine și un nivel.';

  @override
  String get shareEdgeGoalYourTurn => 'E rândul tău. Sal așteaptă.';

  @override
  String get receiveArrivesAsBitcoin => 'Ajunge ca bitcoin';

  @override
  String get sendEmailNoLightning => 'E-mail, fără adresă Lightning';

  @override
  String get barNeedLightningAddress => 'Fără adresă Lightning';

  @override
  String get orderNoticePlacingPrediction => 'Se plasează predicția ta';

  @override
  String get orderNoticePlacingOrder => 'Se plasează ordinul tău';

  @override
  String get orderNoticeWaitingMoney => 'Așteptăm să ajungă banii tăi';

  @override
  String get orderNoticeConverting => 'Se convertesc dolarii tăi';

  @override
  String get orderNoticeSettingUp => 'Se configurează contul tău';

  @override
  String get orderNoticeSending => 'Se trimite ordinul tău';

  @override
  String get orderNoticeConfirming => 'Se confirmă cu platforma';

  @override
  String get orderNoticePredictionPlaced => 'Predicție plasată';

  @override
  String get orderNoticeOrderPlaced => 'Ordin plasat';

  @override
  String get orderNoticePredictionNotPlaced => 'Predicția nu a fost plasată';

  @override
  String get orderNoticeOrderNotPlaced => 'Ordinul nu a fost plasat';

  @override
  String get orderNoticeNotConfirmed => 'Încă neconfirmat';

  @override
  String get orderNoticeOpenToSee =>
      'Deschide Kute pentru a vedea ce s-a întâmplat.';

  @override
  String get orderNoticeProgressChannel => 'Ordine în curs';

  @override
  String get orderNoticeProgressChannelDescription =>
      'Evoluția unei predicții sau a unui ordin cât timp Kute este în fundal.';

  @override
  String get orderNoticeResultChannel => 'Rezultatele ordinelor';

  @override
  String get orderNoticeResultChannelDescription =>
      'Dacă o predicție sau un ordin plasat cât timp Kute era în fundal a reușit.';

  @override
  String get predictionsInstant => 'Instant';

  @override
  String get categoryInstantLengths => '5 min · 15 min · 1 oră · 4 ore';

  @override
  String get categoryFiveMinuteMarkets => 'Piețe de 5 minute';

  @override
  String predictRoundNow(String time) {
    return 'Acum · $time';
  }

  @override
  String get predictRoundNoPricesYet => 'Încă fără prețuri';

  @override
  String predictQuickWin(String amount, String payout) {
    return '$amount · câștig $payout';
  }

  @override
  String predictUpOrDownLength(String asset, String length) {
    return '$asset Sus sau Jos · $length';
  }

  @override
  String get standingPlacingPrediction => 'Îți plasăm predicția';

  @override
  String get standingPlacingOrder => 'Îți plasăm ordinul';

  @override
  String get standingPlacingInvestment => 'Îți plasăm investiția';

  @override
  String get standingPredictionPlaced => 'Predicție plasată';

  @override
  String get standingOrderPlaced => 'Ordin plasat';

  @override
  String get standingPredictionFailed =>
      'Predicția ta nu a fost plasată. Banii sunt în Predicții, disponibili.';

  @override
  String get standingOrderFailed =>
      'Ordinul tău nu a fost plasat. Banii sunt în Investiții, disponibili.';

  @override
  String get standingPredictionCancelled =>
      'Anulat. Banii rămân în Predicții, disponibili.';

  @override
  String get standingOrderCancelled =>
      'Anulat. Banii rămân în Investiții, disponibili.';

  @override
  String standingPriceMoved(String price) {
    return 'Prețul a ajuns la $price. Atinge pentru a plasa la noul preț.';
  }

  @override
  String get standingStagePlacing => 'Se plasează';

  @override
  String get standingStageApproval => 'Necesită aprobarea ta';

  @override
  String get activityDollarsYield => 'Randament din Dolari';

  @override
  String chartHintPointOf(int current, int total) {
    return 'Punctul $current din $total: atinge graficul.';
  }

  @override
  String get chartHintFinishShape =>
      'Atinge din nou ultimul punct pentru a termina.';

  @override
  String get chartToolGroupChannels => 'Canale';

  @override
  String get chartToolGroupFibonacci => 'Fibonacci';

  @override
  String get chartToolGroupPositionsMeasure => 'Poziții și măsurare';

  @override
  String chartToolGroupShowAll(String group) {
    return 'Toate instrumentele: $group';
  }

  @override
  String get chartLineWidth => 'Grosimea liniei';

  @override
  String get chartFillOpacity => 'Umplere';

  @override
  String get chartDrawingLabels => 'Etichete';

  @override
  String get chartTextSize => 'Dimensiunea textului';

  @override
  String get chartFibLevels => 'Niveluri';

  @override
  String chartPositionTarget(String price, String change) {
    return 'Țintă $price  $change';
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
      other: '$count de lumânări',
      few: '$count lumânări',
      one: '1 lumânare',
    );
    return '$_temp0 · $duration';
  }

  @override
  String get hlAdvTpNotPlaced => 'Take-profitul nu a fost plasat.';

  @override
  String get hlAdvSlNotPlaced => 'Stop-lossul nu a fost plasat.';

  @override
  String get hlAdvTpSlNotPlaced =>
      'Take-profitul și stop-lossul nu au fost plasate.';

  @override
  String hlAdvScaleLegsPlaced(int placed, int total) {
    return 'Doar $placed din $total ordine au fost plasate.';
  }

  @override
  String get hlAdvPartlyFilled => 'Ordin executat parțial';

  @override
  String get hlAdvStillOpen => 'Încă deschis';

  @override
  String get hlAdvRestStillOpen => 'Restul ordinului este încă deschis.';

  @override
  String hlAdvTwapMinimum(String amount) {
    return 'Un ordin TWAP are nevoie de cel puțin $amount.';
  }

  @override
  String hlAdvTwapRunning(int minutes) {
    return 'Ordinul tău TWAP rulează $minutes min.';
  }

  @override
  String hlAdvScaleCountRange(int min, int max) {
    return 'Ordinul eșalonat ia între $min și $max ordine.';
  }

  @override
  String get hlAdvScaleSamePrice =>
      'Prețul de început și cel de sfârșit trebuie să difere.';

  @override
  String get hlAdvScaleBelowPrice =>
      'Ambele prețuri trebuie să fie sub prețul curent.';

  @override
  String get hlAdvScaleAbovePrice =>
      'Ambele prețuri trebuie să fie peste prețul curent.';

  @override
  String get hlAdvSlPastLiquidation =>
      'Acest stop-loss este dincolo de prețul estimat de lichidare, așa că poziția ar putea fi lichidată mai întâi.';

  @override
  String get hlAdvTrailingNotApproved =>
      'Ordinul a fost executat, dar trailing stopul nu a fost plasat pentru că nu a fost aprobat.';

  @override
  String get getAppBannerTitle => 'Descarcă aplicația Kute';

  @override
  String get getAppBannerSubtitle => 'Disponibilă pentru iPhone și Android';

  @override
  String get chartPriceScale => 'Scară de preț';

  @override
  String get shareOpenInBrowserSafari =>
      'Această pagină este deschisă în altă aplicație. Pentru Face ID și ca să îți păstrezi portofelul, deschide-o în Safari.';

  @override
  String get shareOpenInBrowserChrome =>
      'Această pagină este deschisă în altă aplicație. Pentru a folosi o cheie de acces și a-ți păstra portofelul, deschide-o în Chrome.';

  @override
  String get shareOpenInAppBody => 'Ai aplicația Kute? Deschide-l acolo.';

  @override
  String get shareOpenInApp => 'Deschide în aplicație';

  @override
  String get hlLeftLedgerStopsOpen =>
      'Închiderea cu un Ledger nu anulează ordinele stop și take profit ale poziției: fiecare anulare are nevoie de Ledger-ul dvs. Anulați-le în Ordine ca să nu închidă o poziție nouă.';

  @override
  String get maxChoiceDollars => 'Dolari';

  @override
  String get maxChoiceWallet => 'Dolari și Bitcoin';

  @override
  String get maxChoiceWalletNote =>
      'Bitcoin-ul tău este schimbat în dolari pentru acest ordin.';

  @override
  String get passkeyFoundTitleOne => 'Ți-am găsit portofelul';

  @override
  String get passkeyFoundTitleMany => 'Ți-am găsit portofelele';

  @override
  String passkeyFoundBodyOne(String method) {
    return 'Este salvat cu $method. Restaurează-l sau creează un portofel nou.';
  }

  @override
  String passkeyFoundBodyMany(String method) {
    return 'Sunt salvate cu $method. Restaurează unul sau creează un portofel nou.';
  }

  @override
  String get passkeyFoundRestore => 'Restaurează';

  @override
  String get passkeyFoundCreateNew => 'Creează un portofel nou';

  @override
  String get passkeyFoundFindOlder => 'Caută portofele mai vechi';

  @override
  String get passkeyFoundFindNewer => 'Caută portofele mai noi';

  @override
  String get passkeyReadyTitle => 'Creează-ți portofelul';

  @override
  String passkeyReadyBody(String method) {
    return '$method este gata. Creezi portofelul cu el?';
  }

  @override
  String get orderWaiting => 'În așteptare';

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
    return 'Cumpără $outcome · la $price sau mai puțin';
  }

  @override
  String waitingPolySellLine(String outcome, String price) {
    return 'Vinde $outcome · la $price sau mai mult';
  }

  @override
  String waitingNowFillsAt(String now, String price) {
    return 'Acum $now · se execută la $price';
  }

  @override
  String waitingFillsAt(String price) {
    return 'Se execută la $price';
  }

  @override
  String waitingBuyAt(String price) {
    return 'cumpără la $price';
  }

  @override
  String waitingSellAt(String price) {
    return 'vinde la $price';
  }

  @override
  String waitingNowAbove(String now, String percent) {
    return 'Acum $now · $percent peste prețul tău';
  }

  @override
  String waitingNowBelow(String now, String percent) {
    return 'Acum $now · $percent sub prețul tău';
  }

  @override
  String waitingNowAtPrice(String now) {
    return 'Acum $now · la prețul tău';
  }

  @override
  String waitingTwapElapsed(String percent) {
    return '$percent% scurs';
  }

  @override
  String get orderScreenYourPrice => 'Prețul tău';

  @override
  String get orderScreenNow => 'Acum';

  @override
  String orderScreenAbove(String percent) {
    return '$percent peste';
  }

  @override
  String orderScreenBelow(String percent) {
    return '$percent sub';
  }

  @override
  String get orderScreenFilledSoFar => 'Executat până acum';

  @override
  String get orderScreenChangePrice => 'Schimbă prețul';

  @override
  String get orderScreenChangePriceSub => 'Trage linia prețului tău pe grafic';

  @override
  String get orderScreenCancel => 'Anulează ordinul';

  @override
  String get orderScreenEnded => 'Nu mai este în așteptare';

  @override
  String get webMovedTitle => 'Kute Money s-a mutat';

  @override
  String webMovedBodyPasskey(String address, String method) {
    return 'Kute Money este acum la $address. Conectează-te acolo cu $method.';
  }

  @override
  String webMovedBodyPhrase(String address) {
    return 'Kute Money este acum la $address. Notează-ți cele 12 cuvinte, apoi conectează-te acolo cu ele.';
  }

  @override
  String webMovedOpen(String address) {
    return 'Deschide $address';
  }

  @override
  String get passkeyChoiceFooterWeb =>
      'Browserul sau managerul de parole salvează datele de autentificare ca cheie de acces. Păstrează acea cheie de acces și vei putea intra oricând din nou.';

  @override
  String get restoreUsePasskeyWeb => 'Folosește cheia de acces';

  @override
  String get restorePasskeyFailedWeb =>
      'Kute nu a putut restaura acest portofel cu cheia de acces. Încearcă din nou.';
}
