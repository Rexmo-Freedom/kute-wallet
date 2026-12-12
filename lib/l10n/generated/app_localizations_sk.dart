// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovak (`sk`).
class AppLocalizationsSk extends AppLocalizations {
  AppLocalizationsSk([String locale = 'sk']) : super(locale);

  @override
  String slipFundingInInvestingNormalTicket(String amount) {
    return 'Tvojich $amount je v Investovaní. Formulár je opäť pre bežný príkaz 1x.';
  }

  @override
  String slipFundingInDollarsNormalTicket(String amount) {
    return 'Tvojich $amount je v Dolároch. Formulár je opäť pre bežný príkaz 1x.';
  }

  @override
  String get slipAdvancedOrderOnItsWay =>
      'Váš príkaz z Pokročilého režimu je stále na ceste. Nový príkaz zadáte, keď sa skončí.';

  @override
  String get hlNoOrderMoneyInInvesting =>
      'Žiadny príkaz nebol zadaný. Peniaze sú na vašom investičnom zostatku.';

  @override
  String get hlExpoMoveNotReduceOnly =>
      'Tento príkaz nie je iba na zníženie, preto ho nemožno presunúť, kým vaša pozícia tu používa pákový efekt alebo spoločný zostatok. Zrušte ho a zadajte príkaz iba na zníženie.';

  @override
  String get slipLiqDependsOnShared =>
      'Závisí od ďalších pozícií, ktoré zdieľajú tento zostatok';

  @override
  String get slipLiqNoteTiers =>
      'Veľké pozície sa likvidujú skôr (maržové stupne platformy).';

  @override
  String get hlExpoReductionNoBracket =>
      'Príkaz, ktorý túto pozíciu znižuje, sa odosiela iba na zníženie, preto nemôže mať take profit ani stop loss. Odstráňte ich, aby ste ho mohli zadať.';

  @override
  String get hlLeverageNotAvailable =>
      'Pákový efekt teraz nie je k dispozícii.';

  @override
  String get hlExpoAboveOffer =>
      'Táto pozícia používa väčší pákový efekt, než aký sa tu ponúka, preto ju môžete len znížiť alebo uzavrieť.';

  @override
  String get hlExpoCloseFirst =>
      'Táto pozícia používa pákový efekt alebo spoločný zostatok. Pred otvorením opačnej strany ju uzavrite.';

  @override
  String get hlLeverageSettingGone =>
      'Pozícia alebo príkazy, pre ktoré bol tento príkaz vypočítaný, už neexistujú. Skontrolujte príkaz znova.';

  @override
  String hlSimpleTicketPosition(String setting) {
    return 'Vaša pozícia na tomto trhu používa $setting. Navýšiť ju môžete v Pokročilom režime.';
  }

  @override
  String hlSimpleTicketOrders(String setting) {
    return 'Vaše otvorené príkazy na tomto trhu používajú $setting. Nové príkazy tu zadáte v Pokročilom režime.';
  }

  @override
  String get slipLiqNotEstimated => 'Neodhadnuté';

  @override
  String get hlExpoCrossPosition =>
      'Táto pozícia používa spoločný zostatok, preto ju tu môžete len znížiť alebo uzavrieť.';

  @override
  String hlLeverageAboveMarketMax(int max) {
    return 'Tento trh umožňuje pákový efekt až $max×.';
  }

  @override
  String get hlCrossMarginUnavailable =>
      'Spoločný zostatok nie je pre tento príkaz k dispozícii.';

  @override
  String hlLeverageSetByPosition(String setting) {
    return 'Vaša pozícia na tomto trhu používa $setting. Príkaz tu musí použiť to isté.';
  }

  @override
  String hlLeverageSetByOrders(String setting) {
    return 'Vaše otvorené príkazy na tomto trhu používajú $setting. Príkaz tu musí použiť to isté.';
  }

  @override
  String get hlLeverageSettingUnreadable =>
      'Nepodarilo sa overiť pákový efekt tohto trhu. Skúste to o chvíľu znova.';

  @override
  String get hlLeverageSettingChecking => 'Overuje sa pákový efekt tohto trhu.';

  @override
  String hlLeverageLossLine(String leverage, String pct) {
    return 'Pri $leverage× pohyb asi o $pct % proti vám znamená stratu celej sumy.';
  }

  @override
  String get hlLeverageSharedLine =>
      'So spoločným zostatkom môže strata na tejto pozícii vziať aj zvyšok vašich peňazí v Investovaní, nielen túto sumu.';

  @override
  String get hlLeverageLockedPosition =>
      'Nastavené vašou otvorenou pozíciou na tomto trhu.';

  @override
  String get hlLeverageLockedOrders =>
      'Nastavené vašimi otvorenými príkazmi na tomto trhu.';

  @override
  String get hlExpoLeveragedPosition =>
      'Táto pozícia používa pákový efekt, preto ju tu môžete len znížiť alebo uzavrieť.';

  @override
  String get webBiometricOfferBody =>
      'Nabudúce otvorte Kute bez zadávania PIN kódu. Váš PIN kód funguje ďalej.';

  @override
  String get webBiometricOfferFailed =>
      'V tomto prehliadači sa to nepodarilo zapnúť. Váš PIN kód Kute stále otvára.';

  @override
  String webBiometricOfferWalletTitle(String method) {
    return 'Otvárajte Kute pomocou $method';
  }

  @override
  String webBiometricOfferWalletBody(String method) {
    return 'Namiesto PIN kódu použite rovnaké $method ako pre peňaženku. Nový passkey sa nevytvorí.';
  }

  @override
  String get webBiometricBrowserPasskeyTitle =>
      'Uložiť passkey pre tento prehliadač?';

  @override
  String get webBiometricBrowserPasskeyBody =>
      'Zapnutím sa v správcovi hesiel uloží passkey pre tento prehliadač. Otvára Kute len tu a váš PIN kód funguje ďalej.';

  @override
  String get hlExpoNothingToReduce =>
      'Nie je tu žiadna pozícia, ktorú by tento príkaz mohol znížiť.';

  @override
  String get hlRejectNoAccount =>
      'Zatiaľ tu nie sú žiadne peniaze na obchodovanie. Pred zadaním tohto príkazu pridajte peniaze.';

  @override
  String get hlExpoPositionUnknown =>
      'Nepodarilo sa overiť vašu pozíciu na tomto trhu. Skúste to o chvíľu znova.';

  @override
  String get hlProtectStopBelowPrice =>
      'Nastavte stop loss pod aktuálnu cenu, inak pozíciu hneď uzavrie.';

  @override
  String get hlProtectStopAbovePrice =>
      'Nastavte stop loss nad aktuálnu cenu, inak pozíciu hneď uzavrie.';

  @override
  String get hlProtectTakeAbovePrice =>
      'Nastavte take profit nad aktuálnu cenu, inak pozíciu hneď uzavrie.';

  @override
  String get hlProtectTakeBelowPrice =>
      'Nastavte take profit pod aktuálnu cenu, inak pozíciu hneď uzavrie.';

  @override
  String get hlProtectLimitAtOrBelowTrigger =>
      'Nastavte limitnú cenu na spúšťaciu cenu alebo pod ňu.';

  @override
  String get hlProtectLimitAtOrAboveTrigger =>
      'Nastavte limitnú cenu na spúšťaciu cenu alebo nad ňu.';

  @override
  String get hlProtectStopPastLiquidation =>
      'Tento stop je za likvidačnou cenou: pozícia by bola zlikvidovaná skôr, než sa spustí.';

  @override
  String get hlProtectLimitFillsNow =>
      'Táto cena je za trhovou cenou: vykoná sa hneď, s vyšším poplatkom takera.';

  @override
  String hlProtectCloseCancelsOrders(int count) {
    return 'Uzavretie celej pozície zruší aj jej príkazy stop a take profit ($count).';
  }

  @override
  String get hlProtectOrdersCancelledRow => 'Zrušené ochranné príkazy';

  @override
  String get hlProtectOrdersNotCancelledRow =>
      'Stále otvorené ochranné príkazy';

  @override
  String get hlProtectCancelAfterCloseFailed =>
      'Jej príkazy stop a take profit sa nepodarilo zrušiť. Zrušte ich v Príkazoch, aby neuzavreli novú pozíciu.';

  @override
  String get hlProtectReplaceCancelFailed =>
      'Nový stop loss je zadaný, ale starý sa nepodarilo zrušiť. Zrušte ho v Príkazoch.';

  @override
  String hlProtectExistingStop(String price) {
    return 'Táto pozícia už má stop loss na $price. Pri nahradení sa starý zruší až po zadaní nového.';
  }

  @override
  String hlProtectExistingStops(int count) {
    return 'Táto pozícia už má stop lossy: $count. Pri nahradení sa staré zrušia až po zadaní nového.';
  }

  @override
  String get hlProtectReplaceStop => 'Nahradiť';

  @override
  String get hlProtectAddStop => 'Pridať ďalší';

  @override
  String get hlProtectCancelAllTitle => 'Zrušiť všetky príkazy?';

  @override
  String hlProtectCancelAllCount(int count) {
    return 'Tým zrušíte všetky otvorené príkazy ($count).';
  }

  @override
  String hlProtectCancelAllWithStops(int count, int stops) {
    return 'Tým zrušíte všetky otvorené príkazy ($count), z toho chrániacich pozíciu: $stops.';
  }

  @override
  String get hlProtectCancelAllPredictionsToo =>
      'Zrušia sa aj vaše príkazy v Predictions.';

  @override
  String hlProtectSizeLeft(String left, String total) {
    return 'Zostáva $left z $total';
  }

  @override
  String hlProtectPercentFilled(String percent) {
    return 'Vykonané $percent %';
  }

  @override
  String get hlProtectTrailPending =>
      'Váš posledný trailing stop na tomto trhu ešte nie je potvrdený. Skontrolujte otvorené príkazy. Druhý príkaz sa neodoslal.';

  @override
  String hlProtectStopAt(String price) {
    return 'Stop na $price';
  }

  @override
  String get hlProtectCancelOrderTitle => 'Zrušiť tento príkaz?';

  @override
  String get totalBalance => 'Celkový zostatok';

  @override
  String get or => 'alebo';

  @override
  String get recoverAccount => 'Obnoviť účet';

  @override
  String get recoverPickWalletOne => 'Obnoviť túto peňaženku?';

  @override
  String get recoverPickWalletMany => 'Vyber peňaženku na obnovenie';

  @override
  String get setPin => 'Nastaviť PIN';

  @override
  String get unlock => 'Odomknúť';

  @override
  String get exchange => 'Zmeniť';

  @override
  String get pay => 'Zaplatiť';

  @override
  String get home => 'Domov';

  @override
  String get analytics => 'Analýzy';

  @override
  String get currency => 'Mena';

  @override
  String get language => 'Jazyk';

  @override
  String get bitcoinUnit => 'Jednotka Bitcoinu';

  @override
  String get deleteWallet => 'Vymazať peňaženku';

  @override
  String get receiving => 'Prijíma sa';

  @override
  String get sending => 'Odosiela sa';

  @override
  String get portuguese => 'Portugalčina';

  @override
  String get english => 'Angličtina';

  @override
  String get assets => 'Aktíva';

  @override
  String get comingSoon => 'Už čoskoro';

  @override
  String get swap => 'Vymeniť';

  @override
  String get receive => 'Prijať';

  @override
  String get fastest => 'Najrýchlejšie';

  @override
  String get paste => 'Vložiť';

  @override
  String get flash => 'Blesk';

  @override
  String get sent => 'Odoslané';

  @override
  String get received => 'Prijaté';

  @override
  String get fee => 'Poplatok';

  @override
  String get allTransactions => 'Všetky transakcie';

  @override
  String get confirm => 'Potvrdiť';

  @override
  String get cancel => 'Zrušiť';

  @override
  String get yes => 'Áno';

  @override
  String get outgoing => 'Odchádzajúce';

  @override
  String get incoming => 'Prichádzajúce';

  @override
  String get multiple => 'Viaceré';

  @override
  String get amount => 'Suma';

  @override
  String get type => 'Typ';

  @override
  String get invoice => 'Faktúra';

  @override
  String get pleaseAuthenticateToOpenTheApp => 'Na otvorenie aplikácie sa over';

  @override
  String get invalidAddress => 'Neplatná adresa';

  @override
  String get transactionSent => 'Transakcia odoslaná';

  @override
  String get transactionReceived => 'Transakcia prijatá';

  @override
  String get unconfirmed => 'Nepotvrdená';

  @override
  String get confirmed => 'Potvrdená';

  @override
  String get unknown => 'Neznáme';

  @override
  String get burn => 'Spálenie';

  @override
  String get settings => 'Nastavenia';

  @override
  String get swaps => 'Výmeny';

  @override
  String get orderId => 'ID objednávky';

  @override
  String get receivedAt => 'Prijaté';

  @override
  String get sendTransaction => 'Odoslať transakciu';

  @override
  String get status => 'Stav';

  @override
  String get confirmations => 'Potvrdenia';

  @override
  String get needed => 'Potrebné';

  @override
  String get processing => 'Spracúva sa';

  @override
  String get done => 'Hotovo';

  @override
  String get error => 'Chyba';

  @override
  String get details => 'Podrobnosti';

  @override
  String get days => 'Dni';

  @override
  String get weeks => 'Týždne';

  @override
  String get amountIsTooSmall => 'Suma je príliš nízka';

  @override
  String get deleted => 'Vymazané';

  @override
  String get delete => 'Vymazať';

  @override
  String get claimed => 'Vyzdvihnuté';

  @override
  String get claim => 'Vyzdvihnúť';

  @override
  String get currentBalance => 'Aktuálny zostatok';

  @override
  String get addressCopiedToClipboard => 'Adresa skopírovaná do schránky';

  @override
  String get refund => 'Vrátiť';

  @override
  String get custom => 'Vlastné';

  @override
  String get spending => 'Výdavky';

  @override
  String get income => 'Príjmy';

  @override
  String get words => 'slov';

  @override
  String get word => 'Slovo';

  @override
  String get backupWallet => 'Zálohovať peňaženku';

  @override
  String get verify => 'Overiť';

  @override
  String get incorrectSelectionsPleaseTryAgain =>
      'Nesprávny výber. Skús to znova.';

  @override
  String get balance => 'Zostatok';

  @override
  String get today => ' dnes';

  @override
  String get skip => 'Preskočiť';

  @override
  String get send => 'Odoslať';

  @override
  String get change => 'zmena';

  @override
  String get services => 'Služby';

  @override
  String get wallets => 'Peňaženky';

  @override
  String get security => 'Zabezpečenie';

  @override
  String get logout => 'Odhlásiť sa';

  @override
  String get networkFee => 'Sieťový poplatok';

  @override
  String get failed => 'Zlyhalo';

  @override
  String get retry => 'Skúsiť znova';

  @override
  String get createWallet => 'Vytvoriť peňaženku';

  @override
  String get dashboards => 'Prehľady';

  @override
  String get charts => 'Grafy';

  @override
  String get history => 'história';

  @override
  String get transactionDetails => 'Detaily transakcie';

  @override
  String get date => 'Dátum';

  @override
  String get pending => 'Čaká sa';

  @override
  String get origin => 'Pôvod';

  @override
  String get name => 'Meno';

  @override
  String get completed => 'Dokončené';

  @override
  String get instant => 'Okamžite';

  @override
  String get openSupportChat => 'Otvoriť chat s podporou';

  @override
  String get paymentId => 'ID platby';

  @override
  String get welcome => 'Vitaj,';

  @override
  String get dailyLimit => 'Denný limit';

  @override
  String get recover => 'Obnoviť';

  @override
  String get affiliate => 'Partner';

  @override
  String get share => 'Zdieľať';

  @override
  String get copy => 'Kopírovať';

  @override
  String get silver => 'Strieborný';

  @override
  String get gold => 'Zlatý';

  @override
  String get registered => 'Registrované:';

  @override
  String get submit => 'Odoslať';

  @override
  String get affiliateCode => 'Partnerský kód';

  @override
  String get close => 'Zavrieť';

  @override
  String get insufficientFunds => 'Nedostatok prostriedkov';

  @override
  String get waiting => 'Čaká sa';

  @override
  String get amounts => 'Sumy';

  @override
  String get fees => 'Poplatky';

  @override
  String get awaitingPayment => 'Čaká sa na platbu';

  @override
  String get about => 'O aplikácii ';

  @override
  String get paymentReceived => 'Platba prijatá';

  @override
  String get totalFees => 'Poplatky spolu';

  @override
  String get confirmPin => 'Potvrdiť PIN';

  @override
  String get pinsDoNotMatch => 'PIN kódy sa nezhodujú';

  @override
  String get attemptsRemaining => 'zostávajúce pokusy';

  @override
  String get support => 'Podpora';

  @override
  String get price => 'Cena: ';

  @override
  String get register => 'Registrovať';

  @override
  String get bitcoin => 'Bitcoin';

  @override
  String get username => 'Používateľské meno';

  @override
  String get payments => 'platby';

  @override
  String get migrate => 'Migrovať';

  @override
  String get invalidInput => 'Neplatný vstup';

  @override
  String get warning => 'Upozornenie';

  @override
  String get information => 'Informácie';

  @override
  String get fromAsset => 'Z aktíva';

  @override
  String get toAsset => 'Na aktívum';

  @override
  String get providerFee => 'Poplatok poskytovateľa';

  @override
  String get networkFee2 => 'Sieťový poplatok';

  @override
  String get minAmount => 'Min. suma';

  @override
  String get price2 => 'Cena';

  @override
  String get feeRate => 'Sadzba poplatku';

  @override
  String get loading => 'Načítava sa...';

  @override
  String get buy => 'Kúpiť';

  @override
  String get sell => 'Predať';

  @override
  String get deposit => 'Vložiť';

  @override
  String get serviceFee => 'Servisný poplatok';

  @override
  String get store => 'Obchod';

  @override
  String get paymentStatus => 'Stav platby';

  @override
  String get paid => 'Zaplatené';

  @override
  String get asset => 'Aktívum';

  @override
  String get recipient => 'Príjemca';

  @override
  String get confirmation => 'Potvrdenie';

  @override
  String get transactionId => 'ID transakcie';

  @override
  String get copied => 'Skopírované';

  @override
  String get blocks => 'blokov';

  @override
  String get purchase => 'Kúpiť';

  @override
  String get purchaseBitcoin => 'Kúpiť Bitcoin';

  @override
  String get next => 'Ďalej';

  @override
  String get accounts => 'Účty';

  @override
  String get searchAction => 'Hľadať';

  @override
  String get all => 'VŠETKO';

  @override
  String get confirmTransaction => 'Potvrdiť transakciu';

  @override
  String get syncing => 'Synchronizuje sa';

  @override
  String get online => 'Online';

  @override
  String get offline => 'Offline';

  @override
  String get transactions => 'Transakcie';

  @override
  String get optional => '(Voliteľné)';

  @override
  String get recipientAddress => 'Adresa príjemcu';

  @override
  String get variation => 'Zmena';

  @override
  String get chatWithSupport => 'Chat s podporou';

  @override
  String get id => 'ID';

  @override
  String get from => 'Od';

  @override
  String get to => 'Komu';

  @override
  String get paymentMethod => 'Spôsob platby';

  @override
  String get provider => 'Poskytovateľ';

  @override
  String get sync => 'Synchronizovať';

  @override
  String get min => 'Min.';

  @override
  String get max => 'Max.';

  @override
  String get amountUseMaximum => 'Použiť maximum';

  @override
  String get serviceFee2 => 'Servisný poplatok';

  @override
  String get backupCompleted => 'Záloha dokončená';

  @override
  String get waitingForDeposit => 'Čaká sa na vklad';

  @override
  String get refundInProgress => 'Vrátenie prebieha';

  @override
  String get shift => 'Shift';

  @override
  String get expiresAt => 'Platí do';

  @override
  String get coin => 'Minca';

  @override
  String get network => 'Sieť';

  @override
  String get address => 'Adresa';

  @override
  String get memo => 'Poznámka';

  @override
  String get networkFeeUsd => 'Sieťový poplatok (USD)';

  @override
  String get save => 'Uložiť';

  @override
  String get copiedToClipboard => 'Skopírované do schránky';

  @override
  String get expired => 'Vypršalo';

  @override
  String get receiveAddress => 'Adresa na prijatie';

  @override
  String get mandatory => '(Povinné)';

  @override
  String get refreshing => 'Obnovuje sa';

  @override
  String get release => 'Pusti';

  @override
  String get insufficientBalance => 'Nedostatočný zostatok';

  @override
  String get welcomeBack => 'Vitaj späť';

  @override
  String get forgotPin2 => 'Zabudnutý PIN?';

  @override
  String get biometricUnlock => 'Biometrické odomknutie';

  @override
  String get createAPin => 'Vytvor PIN';

  @override
  String get confirmYourPin => 'Potvrď svoj PIN';

  @override
  String get depositAddress => 'Adresa na vklad';

  @override
  String get rate => 'Kurz';

  @override
  String get marketData => 'Trhové údaje';

  @override
  String get swapInitiated => 'Výmena spustená';

  @override
  String get reverse => 'Obrátiť';

  @override
  String get refunded => 'Vrátené';

  @override
  String get comment => 'Komentár';

  @override
  String get pleaseEnterAValidAmount => 'Zadaj platnú sumu';

  @override
  String get usernameUpdatedSuccessfully =>
      'Používateľské meno bolo aktualizované!';

  @override
  String get editUsername => 'Upraviť používateľské meno';

  @override
  String get editLightningAddress => 'Upraviť Lightning adresu';

  @override
  String get pleaseEnterAUsername => 'Zadaj používateľské meno.';

  @override
  String get saveChanges => 'Uložiť zmeny';

  @override
  String get usernameAlreadyExists => 'Používateľské meno už existuje';

  @override
  String get anErrorOccurredPleaseTryAgain =>
      'Vyskytla sa chyba. Skús to znova.';

  @override
  String get paymentPending => 'Platba čaká';

  @override
  String get expires => 'Platnosť do';

  @override
  String get description => 'Popis';

  @override
  String get onChainTxid => 'On-chain TXID';

  @override
  String get paymentHash => 'Hash platby';

  @override
  String get sendTx => 'Odosielacia TX';

  @override
  String get verifyBackup => 'Overiť zálohu';

  @override
  String get slow => 'Pomalé';

  @override
  String get fast => 'Rýchle';

  @override
  String get edit => 'Upraviť';

  @override
  String get transactionIdCopied => 'ID transakcie skopírované';

  @override
  String get quoting => 'Zisťuje sa cena';

  @override
  String get valuation => 'Ocenenie';

  @override
  String get allocation => 'Alokácia';

  @override
  String get checking => 'Kontroluje sa...';

  @override
  String get comingSoon2 => 'Už čoskoro';

  @override
  String get sendTo => 'Odoslať na';

  @override
  String get quoteExpired => 'Ponuka vypršala';

  @override
  String get account => 'Účet';

  @override
  String get actionRequired => 'Vyžaduje sa akcia';

  @override
  String get activeWallet => 'Aktívna peňaženka';

  @override
  String get activity => 'Aktivita';

  @override
  String get addressCopied => 'Adresa skopírovaná';

  @override
  String get addressMismatchTheAddressOnYourJadeDoesNotMatch =>
      'Adresy sa nezhodujú! Adresa na tvojom Jade nesedí.';

  @override
  String get addressMismatchTheAddressOnYourLedgerDoesNotMatch =>
      'Adresy sa nezhodujú! Adresa na tvojom Ledgeri nesedí.';

  @override
  String get addressVerifiedOnJade => 'Adresa overená na Jade';

  @override
  String get addressVerifiedOnLedger => 'Adresa overená na Ledgeri';

  @override
  String get afterYourDeviceSignsTheTransactionScanTheSignedQrCodeItDisplays =>
      'Keď zariadenie podpíše transakciu, naskenuj podpísaný QR kód, ktorý zobrazí.';

  @override
  String get appPin => 'PIN aplikácie';

  @override
  String get appearance => 'Vzhľad';

  @override
  String get available => 'Dostupné';

  @override
  String get avg => 'Priem.';

  @override
  String get btc => 'BTC';

  @override
  String get back => 'Späť';

  @override
  String get bitcoinAddress => 'Bitcoin adresa';

  @override
  String get bitcoinNetwork => 'Sieť Bitcoin';

  @override
  String get bitcoinLightningSpark => 'Bitcoin, Lightning a Spark';

  @override
  String get blockHeight => 'Výška bloku';

  @override
  String get buys => 'Nákupy';

  @override
  String get changeUnlockCode => 'Zmeniť kód na odomknutie';

  @override
  String get chooseWhichWalletsToIncludeInTheReport =>
      'Vyber peňaženky, ktoré budú v prehľade.';

  @override
  String get claimDeposit => 'Vyzdvihnúť vklad';

  @override
  String get clear => 'Vymazať';

  @override
  String get confirmClaim => 'Potvrdiť vyzdvihnutie';

  @override
  String get connectSign => 'Pripojiť a podpísať';

  @override
  String get continueLabel => 'Pokračovať';

  @override
  String get createdAt => 'Vytvorené';

  @override
  String get creatingWallet => 'Vytvára sa peňaženka...';

  @override
  String get currentWallet => 'Aktuálna peňaženka';

  @override
  String get darkMode => 'Tmavý režim';

  @override
  String get deselectAll => 'Zrušiť výber';

  @override
  String get destinationNetwork => 'Cieľová sieť';

  @override
  String get displayCurrency => 'Zobrazovaná mena';

  @override
  String get electrumNode => 'Bitcoin server';

  @override
  String get encrypted => 'Šifrované';

  @override
  String get ensureTheNodeIsActiveIncorrectNodesMayShowIncorrectBalances =>
      'Uisti sa, že uzol je aktívny. Nesprávne uzly môžu zobraziť nesprávne zostatky.';

  @override
  String get enterAmount => 'Zadaj sumu.';

  @override
  String enterAAssetCodeAddress(String assetCode) {
    return 'Zadaj adresu $assetCode';
  }

  @override
  String get enterYourPinOnTheJadeDevice => 'Zadaj PIN na zariadení Jade...';

  @override
  String get errorLoadingUtxos => 'Mince sa nepodarilo načítať';

  @override
  String get errorLoadingData => 'Chyba pri načítaní údajov';

  @override
  String get errorLoadingPriceData => 'Chyba pri načítaní cien';

  @override
  String get export => 'Exportovať';

  @override
  String get exportPeriod => 'Obdobie';

  @override
  String get exportPeriodAllTime => 'Celé obdobie';

  @override
  String get exportPeriodThisYear => 'Tento rok';

  @override
  String get exportPeriodLastYear => 'Minulý rok';

  @override
  String get exportPeriodLast90Days => 'Posledných 90 dní';

  @override
  String get exportOrientationOnly =>
      'Tento prehľad slúži len na osobnú orientáciu. Nie je to daňový doklad a môže byť neúplný alebo nepresný.';

  @override
  String get exportActivitySubtitle =>
      'PDF prehľad alebo CSV tabuľka aktivity v peňaženke, Investovaní a Predpovediach';

  @override
  String get exportTransactionsSheetTitle => 'Exportovať transakcie';

  @override
  String get exported => 'Exportované';

  @override
  String get failedToGetAddress => 'Adresu sa nepodarilo získať';

  @override
  String get failedToLoadUtxos => 'Mince sa nepodarilo načítať';

  @override
  String get fasterIsMoreExpensiveSlowerIsCheaperButTakesLonger =>
      'Rýchlejšie je drahšie, pomalšie je lacnejšie, ale trvá dlhšie.';

  @override
  String get feeRate2 => 'Sadzba poplatku';

  @override
  String get hlMarketInvestCta => 'Investovať';

  @override
  String get financials => 'Financie';

  @override
  String get createAccount => 'Vytvoriť účet';

  @override
  String get startTaglineLead => 'Zmena začína ';

  @override
  String get startTaglineAccent => 'tebou.';

  @override
  String get goBack => 'Späť';

  @override
  String get gotIt => 'Rozumiem';

  @override
  String get howItWorks2 => 'Ako to funguje';

  @override
  String get importSignedFile => 'Importovať podpísaný súbor';

  @override
  String get importTheSignedFileBackFromYourSdCard =>
      'Importuj podpísaný súbor späť z SD karty.';

  @override
  String get incorrectPin => 'Nesprávny PIN';

  @override
  String get inputsOutputs => 'Vstupy / Výstupy';

  @override
  String get insufficientBalanceForFees => 'Nedostatočný zostatok na poplatky';

  @override
  String get invalidAddressOrAmount => 'Neplatná adresa alebo suma';

  @override
  String get liquidity => 'LIKVIDITA';

  @override
  String get lastUpdated => 'Posledná aktualizácia';

  @override
  String get lastAttemptWalletWillBeErased =>
      'Posledný pokus. Peňaženka bude vymazaná.';

  @override
  String get lightMode => 'Svetlý režim';

  @override
  String get lightningBitcoin => 'Lightning Bitcoin';

  @override
  String get loadTheFileOnYourSigningDeviceAndApproveTheTransaction =>
      'Nahraj súbor do podpisového zariadenia a schváľ transakciu.';

  @override
  String get mustBe6Digits => 'Musí mať 6 číslic';

  @override
  String get netFlow => 'Čistý tok';

  @override
  String get networkSpeed => 'Rýchlosť siete';

  @override
  String get feeEstimateUnavailable =>
      'Odhad poplatku nie je dostupný. Skús to znova alebo nastav vlastný poplatok.';

  @override
  String get feeRatesStale =>
      'Aktuálne sadzby poplatkov teraz nie sú dostupné. Toto sú nedávne odhady.';

  @override
  String feeSpeedTimeRate(String time, String rate) {
    return '$time  ·  $rate sat/vB';
  }

  @override
  String get advanced => 'Rozšírené';

  @override
  String customFeeActive(String rate) {
    return 'Vlastný poplatok: $rate sat/vB';
  }

  @override
  String coinSelectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vybraných $count mincí',
      few: 'Vybrané $count mince',
      one: 'Vybraná 1 minca',
    );
    return '$_temp0';
  }

  @override
  String get coinSelectionToSend => 'Na odoslanie';

  @override
  String get coinSelectionEstimatedFee => 'Odhadovaný poplatok';

  @override
  String get coinSelectionEnough => 'Stačí na platbu aj sieťový poplatok.';

  @override
  String get coinSelectionNotEnough => 'Zatiaľ to nestačí. Vyber viac mincí.';

  @override
  String get coinSelectionAutomaticHint =>
      'Automatický výber vyberie mince za teba.';

  @override
  String get coinSelectionDrainHint => 'Každá vybraná minca sa odošle celá.';

  @override
  String get noUtxosAvailable => 'Žiadne dostupné mince';

  @override
  String get noActiveWalletFound => 'Nenašla sa žiadna aktívna peňaženka.';

  @override
  String get noPriceDataForThisRange => 'Pre toto obdobie nie sú údaje o cene';

  @override
  String get noResults => 'Žiadne výsledky';

  @override
  String get noTransactionSelected => 'Nie je vybraná žiadna transakcia';

  @override
  String get noTransactionsToExport => 'Žiadne transakcie na export';

  @override
  String get noWalletSelected => 'Nie je vybraná žiadna peňaženka';

  @override
  String get nodeId => 'ID uzla';

  @override
  String get notAvailable => 'Nedostupné';

  @override
  String get onlyLowercaseLettersNumbersAndAreAllowed2 =>
      'Povolené sú len malé písmená, číslice a \"._-\".';

  @override
  String get out => 'Von';

  @override
  String get overview => 'Prehľad';

  @override
  String get pasteSignedTransactionHere => 'Sem vlož podpísanú transakciu...';

  @override
  String get pasteTheSignedTransactionBelowAndSubmit =>
      'Nižšie vlož podpísanú transakciu a odošli.';

  @override
  String get pleaseEnterAWalletName => 'Zadaj názov peňaženky';

  @override
  String get pleaseEnterAnAddress => 'Zadaj adresu.';

  @override
  String get pleaseSetUpYourPinFirst => 'Najprv si nastav PIN';

  @override
  String get popular => 'Populárne';

  @override
  String get preferences => 'Predvoľby';

  @override
  String get preimage => 'Predobraz';

  @override
  String get private => 'Súkromné';

  @override
  String get receiveBitcoin => 'Prijať Bitcoin';

  @override
  String get refunding => 'Vracia sa';

  @override
  String get refundingDeposit => 'Vklad sa vracia';

  @override
  String get rename => 'Premenovať';

  @override
  String get renameWallet => 'Premenovať peňaženku';

  @override
  String get requirements => 'Požiadavky:';

  @override
  String get scan => 'Skenovať';

  @override
  String get scanSignedQr => 'Skenovať podpísaný QR';

  @override
  String get seeAll => 'Zobraziť všetko';

  @override
  String get selectAll => 'Vybrať všetko';

  @override
  String get selectADateRange => 'Vyber obdobie.';

  @override
  String get selectTheCorrectWordForEachPosition2 =>
      'Vyber správne slovo pre každú pozíciu';

  @override
  String get sells => 'Predaje';

  @override
  String get signedTransactionDoesNotMatchOriginalBroadcastAborted =>
      'Podpísaná transakcia sa nezhoduje s pôvodnou. Odoslanie bolo z bezpečnostných dôvodov zrušené.';

  @override
  String get showThisQrCodeToYourSigningDeviceAndLetItScanAllFrames =>
      'Ukáž tento QR kód podpisovému zariadeniu a nechaj ho naskenovať všetky snímky.';

  @override
  String get signTheTransactionWithYourExternalToolOrDevice =>
      'Podpíš transakciu externým nástrojom alebo zariadením.';

  @override
  String get sparkTransfer => 'Spark prevod';

  @override
  String get split => 'Rozdeliť';

  @override
  String get tapBelowToConnectYouLlBePromptedToOpenTheBitcoinAppIfNeeded =>
      'Ťukni nižšie a pripoj sa. Ak bude treba, vyzveme ťa otvoriť aplikáciu Bitcoin.';

  @override
  String get technicalDetails => 'Technické detaily';

  @override
  String get timestamp => 'Čas';

  @override
  String get total => 'Spolu';

  @override
  String get totalFee => 'Celkový poplatok';

  @override
  String hlYieldAvailableLine(String amount) {
    return 'Dostupné: $amount';
  }

  @override
  String get trackAddress => 'Sledovať adresu';

  @override
  String get trading => 'Investovanie';

  @override
  String get turnOnYourJadeAndEnableBluetooth =>
      'Zapni Jade a zapni Bluetooth.';

  @override
  String get txId => 'ID Tx';

  @override
  String get unclaimedDeposit => 'Nevyzdvihnutý vklad';

  @override
  String get verifyYourBackup => 'Over si zálohu';

  @override
  String get verifyOnJade => 'Overiť na Jade';

  @override
  String get verifyOnLedger => 'Overiť na Ledgeri';

  @override
  String get verifying => 'Overuje sa...';

  @override
  String get viewInMempool => 'Zobraziť v Mempool';

  @override
  String get viewOnSparkScan => 'Zobraziť na Spark Scan';

  @override
  String get volume => 'Objem';

  @override
  String get vout => 'Vout';

  @override
  String get walletCreated => 'Peňaženka vytvorená';

  @override
  String get walletName => 'Názov peňaženky';

  @override
  String get watchOnly => 'Len sledovanie';

  @override
  String get withdraw => 'Vybrať';

  @override
  String get youReceive => 'Dostaneš';

  @override
  String get youSend => 'Pošleš';

  @override
  String get k10Min => '~10 min';

  @override
  String get k30Min => '~30 min';

  @override
  String get k60Min => '~60 min';

  @override
  String get predictions => 'Predpovede';

  @override
  String get enterPinToContinue => 'Pokračuj zadaním PIN';

  @override
  String get verifyYourIdentity => 'Over svoju totožnosť';

  @override
  String get restoreSecretsTitle => 'Obnov si peňaženky v tomto telefóne';

  @override
  String get restoreSecretsBody =>
      'Kľúč peňaženky zostáva pre tvoju bezpečnosť v starom telefóne, preto sa s dátami nepreniesol. Obnov každú peňaženku a pokračuj tu.';

  @override
  String get restoreNeedsRecovery => 'Treba obnoviť';

  @override
  String get restoreWalletRestored => 'Obnovená';

  @override
  String get restoreEnterPhrase => 'Zadať frázu na obnovenie';

  @override
  String restorePhraseMatch(String walletName) {
    return 'Tieto slová patria k peňaženke $walletName.';
  }

  @override
  String get restorePhraseMismatch =>
      'Tieto slová patria inej peňaženke. Skontroluj ich a skús to znova.';

  @override
  String restorePhraseUnverified(String walletName, String amount) {
    return '$walletName nemá uloženú kontrolu. Tieto slová majú v sieti Bitcoin $amount. Použiť ich pre túto peňaženku?';
  }

  @override
  String get restoreBalanceUnknown => 'neznámu sumu';

  @override
  String get restoreAddAsNewWallet => 'Pridať ako novú peňaženku';

  @override
  String get restoreUseLegacyCopy => 'Použiť uloženú kópiu na obnovenie';

  @override
  String restoreUsePasskey(String account) {
    return 'Použiť $account';
  }

  @override
  String restorePasskeyFailed(String account) {
    return 'Kute nedokázala obnoviť túto peňaženku cez $account. Skús to znova.';
  }

  @override
  String get restoreUsePhraseInstead => 'Radšej použiť 12 slov';

  @override
  String get restoreStartFresh => 'Začať odznova';

  @override
  String restoreStartFreshConfirm(String word) {
    return 'Napíš $word a z tohto telefónu sa odstránia všetky peňaženky.';
  }

  @override
  String get restoreStartFreshWord => 'VYMAZAŤ';

  @override
  String get restoreWalletsAction => 'Obnoviť peňaženky';

  @override
  String get seedUnavailableBanner =>
      'Túto peňaženku treba v tomto telefóne obnoviť.';

  @override
  String get seedUnavailableAction => 'Obnoviť';

  @override
  String get storageUnavailableTitle =>
      'Kute sa teraz nedostane k zabezpečenému úložisku telefónu.';

  @override
  String get storageUnavailableBody =>
      'Tvoje peňaženky sú v bezpečí. Skús to o chvíľu znova.';

  @override
  String get storageUnavailableRetry => 'Skúsiť znova';

  @override
  String get pinSheetLocked =>
      'Príliš veľa nesprávnych PIN. Kute je zatiaľ zamknutá.';

  @override
  String get changePinBlocked =>
      'Kute nemôže zmeniť PIN, kým sa nedá prečítať niektorá peňaženka. Skús to neskôr.';

  @override
  String get backupDoneDeviceBound =>
      'Pomocou 12 slov obnovíš túto peňaženku v novom telefóne. Zálohy a prenosy telefónu kľúč peňaženky neprenášajú.';

  @override
  String get walletsShowQr => 'Zobraziť QR kód';

  @override
  String get seedHiddenWhileRecording =>
      'Fráza na obnovenie je skrytá, kým sa nahráva obrazovka.';

  @override
  String get seedScreenshotWarning =>
      'Máš snímku obrazovky s frázou na obnovenie. Vymaž ju z fotiek, aby bola peňaženka v bezpečí.';

  @override
  String lockedForTime(String time) {
    return 'Zamknuté na $time';
  }

  @override
  String get customFee => 'Vlastný poplatok';

  @override
  String get setLabel => 'Nastaviť';

  @override
  String get standard => 'Štandardný';

  @override
  String get sendRouteDetails => 'Detaily trasy';

  @override
  String get sendRouteDetailsSubtitle => 'Kto presúva peniaze a kam idú';

  @override
  String sendAssetOnNetwork(String asset, String network) {
    return '$asset v sieti $network';
  }

  @override
  String get sendWhichNetworkIsThisAddressOn =>
      'V ktorej sieti je táto adresa?';

  @override
  String get sendTapToChoose => 'Ťukni a vyber';

  @override
  String get sendThisWalletCanOnlySendBitcoin =>
      'Táto peňaženka môže odosielať len Bitcoin.';

  @override
  String get sendWhereTo => 'Kam?';

  @override
  String sendNetworkFeeFor(String speed) {
    return 'Sieťový poplatok: $speed';
  }

  @override
  String get scanOnlyFromSpendingWallet =>
      'Tento kód sa dá zaplatiť len z peňaženky na platby.';

  @override
  String get scanAddressOnAnotherNetwork =>
      'Táto adresa je v inej sieti. Ďalej vyber v ktorej.';

  @override
  String get hwUnsignedTransactionCopied =>
      'Nepodpísaná transakcia skopírovaná';

  @override
  String get hwApproveOnLedger => 'Schváľ na Ledgeri';

  @override
  String get hwApproveOnJade => 'Schváľ na Jade';

  @override
  String get hwOtherWaysToSign => 'Ďalšie spôsoby podpisu';

  @override
  String get hwExportUnsignedTransactionStep =>
      'Ulož súbor nepodpísanej transakcie na SD kartu alebo do úložiska zariadenia.';

  @override
  String get hwSaveUnsignedTransaction => 'Uložiť nepodpísanú transakciu';

  @override
  String get hwCopyUnsignedTransactionStep =>
      'Skopíruj nepodpísanú transakciu a vlož ju do podpisového nástroja.';

  @override
  String get hwCopyUnsignedTransaction => 'Kopírovať nepodpísanú transakciu';

  @override
  String get hwNerdFormat => 'Formát';

  @override
  String get hwNerdSize => 'Veľkosť';

  @override
  String hwNerdBytes(String count) {
    return '$count bajtov';
  }

  @override
  String get hwNerdFingerprint => 'Odtlačok peňaženky';

  @override
  String get hwNerdUnsignedTransaction => 'Nepodpísaná transakcia';

  @override
  String get qrHavingTroubleScanning => 'Nedarí sa naskenovať?';

  @override
  String get qrCouldNotBuild =>
      'QR kód pre túto transakciu sa nepodarilo vytvoriť.';

  @override
  String qrTooLargeSwitchAnimated(String count) {
    return 'Táto transakcia je na jeden QR kód príliš veľká. Prepni na Animovaný a podpisové zariadenie samo naskenuje všetkých $count snímok.';
  }

  @override
  String get qrTooLargeUseAnimated =>
      'Táto transakcia je na jeden QR kód príliš veľká. Použi radšej Animovaný.';

  @override
  String get sendApproveOnYourDeviceNext => 'Potom to schváliš na zariadení';

  @override
  String get sendPreparingTransaction => 'Pripravuje sa transakcia…';

  @override
  String get sendDetectedLightningPayment => 'Lightning platba';

  @override
  String get sendDetectedLightningAddress => 'Lightning adresa';

  @override
  String get sendVerifiedByBranta => 'Overené službou Branta';

  @override
  String get sendBrantaTampered =>
      'Branta hlási, že táto adresa bola podvrhnutá. Pred odoslaním si ju over u príjemcu.';

  @override
  String get sendDetectedBitcoinAddress => 'Bitcoin adresa';

  @override
  String get sendDetectedSpendingWalletAddress => 'Adresa peňaženky na platby';

  @override
  String get sendDetectedEthereumStyleAddress => 'Adresa typu Ethereum';

  @override
  String get sendDetectedSolanaAddress => 'Solana adresa';

  @override
  String walletImportedWithOthers(String wallet) {
    return '$wallet sa teraz zobrazuje s ostatnými peňaženkami.';
  }

  @override
  String get sendCouldNotSend => 'Odoslanie zlyhalo. Z peňaženky nič neodišlo.';

  @override
  String get sendCouldNotComplete =>
      'Toto odoslanie sa nepodarilo dokončiť. Pred ďalším pokusom skontroluj aktivitu.';

  @override
  String get sendCouldNotEstimateFee =>
      'Poplatok sa nepodarilo odhadnúť. Skús to znova.';

  @override
  String get sendCouldNotPrepare =>
      'Túto platbu sa nepodarilo pripraviť. Skontroluj sumu a adresu a skús to znova.';

  @override
  String get scanCouldNotRead => 'Kód sa nepodarilo prečítať. Skús to znova.';

  @override
  String get scanSecretRefused =>
      'Tento kód vyzerá ako fráza na obnovenie alebo súkromný kľúč, nie ako adresa. Uchovajte ho v súkromí.';

  @override
  String get walletImportCouldNotImport =>
      'Túto peňaženku sa nepodarilo importovať. Skús to znova.';

  @override
  String get receiveWithdrawalCouldNotClaim =>
      'Tento výber sa nepodarilo vyzdvihnúť. Skús to znova.';

  @override
  String get hwCouldNotReadSignedFile =>
      'Súbor sa nepodarilo prečítať. Vyber súbor podpísanej transakcie a skús to znova.';

  @override
  String get hwCouldNotSignWithJade =>
      'Podpis cez Jade zlyhal. Skontroluj zariadenie a skús to znova.';

  @override
  String get jadeErrorWrongDevice =>
      'Toto nie je Jade spárovaný s touto peňaženkou. Nič sa nepodpísalo. Pripoj spárovaný Jade alebo tento spáruj znova aktualizáciou hlavného odtlačku peňaženky.';

  @override
  String get medium => 'Stredné';

  @override
  String get claimFeeWarning => 'Poplatok je viac ako polovica hodnoty vkladu';

  @override
  String get claimFeeExceedsDeposit => 'Poplatok prevyšuje hodnotu vkladu';

  @override
  String get btcUsd => 'BTC/USD';

  @override
  String get longLabel => 'Long';

  @override
  String get shortLabel => 'Short';

  @override
  String get upLabel => 'Hore';

  @override
  String get downLabel => 'Dole';

  @override
  String get backUpBannerTitle => 'Zálohuj si peňaženku';

  @override
  String get backUpBannerSubtitle => 'Pre prípad straty telefónu';

  @override
  String get backUpBannerAction => 'Zálohovať';

  @override
  String get cancelOrder => 'Zrušiť príkaz';

  @override
  String get requestRefund => 'Požiadať o vrátenie';

  @override
  String get unspent => 'NEMÍŇANÉ';

  @override
  String get scanQrCode => 'Skenovať QR kód';

  @override
  String get importFile => 'Importovať súbor';

  @override
  String get confirmImport => 'Potvrdiť import';

  @override
  String get openBitcoinApp => 'Otvor aplikáciu Bitcoin';

  @override
  String get addWallet => 'Pridať účet';

  @override
  String get recoveryPhrase => 'Fráza na obnovenie';

  @override
  String get qrError => 'Chyba QR';

  @override
  String get satVb => 'sat/vB';

  @override
  String get method => 'Spôsob';

  @override
  String get payout => 'Výplata';

  @override
  String get maxSlippage => 'Max. sklz';

  @override
  String get tapToRetry => 'Ťukni a skús znova';

  @override
  String get resolved => 'Vyhodnotené';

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
    return 'Chyba: $err';
  }

  @override
  String get ledgerBitcoinAppNotOpenMessage =>
      'Tvoj Ledger je pripojený, ale aplikácia Bitcoin ešte nie je otvorená.\\n\\nOtvor aplikáciu Bitcoin na Ledgeri a ťukni na Skúsiť znova.';

  @override
  String get selectWalletType => 'Vyber typ peňaženky';

  @override
  String get chooseDeviceForXpub =>
      'Vyber zariadenie, ktoré vytvorilo tento xpub';

  @override
  String connectViaBluetooth(String device) {
    return 'Pripojiť zariadenie $device cez Bluetooth';
  }

  @override
  String get scanBitcoinAddressQr => 'Naskenuj QR kód Bitcoin adresy';

  @override
  String get findBitcoinAddressToTrack =>
      'Nájdi Bitcoin adresu, ktorú chceš sledovať.';

  @override
  String get tapToScanQrCode => 'Ťukni nižšie a naskenuj QR kód.';

  @override
  String get pasteBitcoinAddressFromClipboard =>
      'Vložiť Bitcoin adresu zo schránky';

  @override
  String get searchPredictions => 'Hľadať predpovede...';

  @override
  String get labelOptional => 'Štítok (voliteľné)';

  @override
  String get bluetooth => 'Bluetooth';

  @override
  String get connectJade => 'Pripojiť Jade';

  @override
  String get connectLedger => 'Pripojiť Ledger';

  @override
  String get target => 'Cieľ';

  @override
  String get attention => 'Pozor';

  @override
  String get sdCard => 'SD karta';

  @override
  String get utxoDust => 'Prach';

  @override
  String get coinMapAgeTitle => 'Vek';

  @override
  String get coinMapAgeDay => 'Menej ako deň';

  @override
  String get coinMapAgeMonth => 'Menej ako mesiac';

  @override
  String get coinMapAgeYear => 'Menej ako rok';

  @override
  String get coinMapAgeOlder => 'Viac ako rok';

  @override
  String coinMapDustLegend(String sats) {
    return 'Prach pod $sats sats';
  }

  @override
  String get coinMapDustCoins => 'Prachové mince';

  @override
  String get coinMapSmallCoins => 'Menšie mince';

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
    return '$count r.';
  }

  @override
  String get pinsDoNotMatchRetry => 'Nezhoduje sa. Zadaj ho znova.';

  @override
  String get referrerFriendInvitedYou => 'Máš pozvánku od kamaráta';

  @override
  String accountInviteMoreForRate(int count, String rate) {
    return 'Pozvi ešte $count kamarátov a zarábaj $rate %';
  }

  @override
  String get restoreReconnectDeviceRow => 'Znova pripoj zariadenie';

  @override
  String get restoreAddAddressAgainRow => 'Znova pridaj adresu';

  @override
  String get restoreImportWalletAgainRow => 'Znova importuj peňaženku';

  @override
  String removeWalletTitle(String name) {
    return 'Odstrániť $name z tohto telefónu?';
  }

  @override
  String get removeWalletHardwareBody =>
      'Tvoj bitcoin zostáva v zariadení. Kedykoľvek ho môžeš znova pridať.';

  @override
  String get removeWalletViewOnlyBody =>
      'Kute prestane zobrazovať túto peňaženku. Nič sa neminie ani nepresunie.';

  @override
  String get removeWalletTrackedBody =>
      'Kute prestane sledovať túto adresu. Nič sa neminie ani nepresunie.';

  @override
  String get removeWalletHotBody =>
      'Späť ju získaš len pomocou jej frázy na obnovenie. Uisti sa, že ju máš zapísanú.';

  @override
  String get removeWalletPasskeyBody =>
      'Neskôr ju môžeš znova pridať pomocou účtu, s ktorým bola vytvorená.';

  @override
  String get removeWalletAction => 'Odstrániť';

  @override
  String get forgotPinTitle => 'Zabudnutý PIN?';

  @override
  String get forgotPinBody =>
      'Znova ju pridaj prístupovým kľúčom alebo 12 slovami.';

  @override
  String get forgotPinAction => 'Odstrániť a začať odznova';

  @override
  String get walletTypeHardware => 'Hardvérová peňaženka';

  @override
  String get walletTypeViewOnly => 'Len na zobrazenie';

  @override
  String get walletTypeTracked => 'Sledovaná adresa';

  @override
  String get walletTypeBitcoin => 'Bitcoin peňaženka';

  @override
  String get walletTypeKute => 'Kute peňaženka';

  @override
  String get walletPublicKey => 'Verejný kľúč peňaženky';

  @override
  String get walletPublicKeyShowFull => 'Zobraziť celý kľúč';

  @override
  String get sparkRecoveryNote =>
      'Spark je rýchla vrstva nad Bitcoinom, kde Kute drží váš zostatok. Ovládate ho len vy. Bežná bitcoinová peňaženka tento zostatok z týchto slov nezobrazí. Obnovte ich v peňaženke s podporou Spark, napríklad Kute, Wallet of Satoshi alebo Glow od Breez.';

  @override
  String get walletsNeverShareWordsPlain =>
      'Tieto slová nikdy nikomu nedávaj. Kto ich má, môže zobrať všetko z tejto peňaženky.';

  @override
  String get viewOnlyWalletTitle => 'Peňaženka len na zobrazenie';

  @override
  String get seedWordsViewOnlyNote =>
      'Táto peňaženka je len na zobrazenie. Jej kľúče nie sú v tomto telefóne, preto nie je čo zobraziť ako frázu na obnovenie.';

  @override
  String get exportCollectingActivity => 'Zbiera sa tvoja aktivita';

  @override
  String get exportBuildingReport => 'Vytvára sa prehľad';

  @override
  String get exportFormatPdf => 'PDF';

  @override
  String get exportFormatCsv => 'CSV';

  @override
  String get settingsAdvancedSubtitle =>
      'Info pre podporu a technické možnosti';

  @override
  String get settingsServerDefault => 'Predvolený';

  @override
  String get settingsServerCustom => 'Vlastný';

  @override
  String get settingsServerCustomSubtitle => 'Tvoj vlastný server';

  @override
  String get settingsMoreServers => 'Ďalšie servery';

  @override
  String get settingsServerAddress => 'Adresa servera';

  @override
  String get settingsServerAddressExample =>
      'Napríklad electrum.example.com:50002';

  @override
  String get settingsServerFormatError =>
      'Zadaj adresu servera, napríklad electrum.example.com:50002, alebo https adresu.';

  @override
  String get importScanQrDescription =>
      'Naskenuj QR kód zobrazený na zariadení';

  @override
  String get importFileDescription =>
      'Nahraj súbor, ktorý zariadenie exportovalo';

  @override
  String get importPasteDescription => 'Sem vlož kľúč';

  @override
  String get importPasteHint => 'Vlož verejný kľúč zo zariadenia';

  @override
  String get importKeyLooksGood => 'Vyzerá to dobre';

  @override
  String get importCustomPath => 'Vlastná';

  @override
  String get importWhereIsQr => 'Kde nájdem QR kód?';

  @override
  String get scannerKeepInFrame => 'Drž kód v rámčeku';

  @override
  String get trackAddressPasteHint => 'Vlož Bitcoin adresu';

  @override
  String get trackAddressWatchOnlyNote =>
      'Túto adresu môžeš sledovať, ale nemôžeš z nej odosielať.';

  @override
  String get trackAddressHeroTitle => 'Sledovať Bitcoin adresu';

  @override
  String get trackAddressHeroSubtitle =>
      'Zobraz jej zostatok a aktivitu v Kute.';

  @override
  String get settingsBackupAndRecovery => 'Záloha a obnovenie';

  @override
  String get settingsBackupAndRecoverySubtitle => 'Zobraziť frázu na obnovenie';

  @override
  String get recoveryPhraseCopied =>
      'Fráza na obnovenie skopírovaná. Schránka sa vymaže o 60 sekúnd.';

  @override
  String recoveryPhraseLoadFailed(String walletName) {
    return 'Frázu na obnovenie pre $walletName sa nepodarilo zobraziť. Skús to znova.';
  }

  @override
  String get recoveryPhraseLoadFailedGeneric =>
      'Frázu na obnovenie sa nepodarilo načítať. Skús to znova.';

  @override
  String get enterPinToViewRecoveryPhrase =>
      'Zadaj PIN a zobraz frázu na obnovenie';

  @override
  String get recoveryPhraseInvalid =>
      'Tieto slová netvoria platnú frázu na obnovenie. Skontroluj každé slovo a skús to znova.';

  @override
  String get recoverWithRecoveryPhrase =>
      'Zadaj frázu na obnovenie a získaj peňaženku späť.';

  @override
  String get recoveryPhraseSectionLabel => 'Fráza na obnovenie';

  @override
  String get recoverChoicePasskeyLookupFailed =>
      'Tvoju peňaženku sa nepodarilo nájsť. Skús to znova alebo sa prihlás svojimi 12 slovami.';

  @override
  String get recoverChoicePasskeyRestoreFailed =>
      'Túto peňaženku sa nepodarilo otvoriť. Skús to znova alebo sa prihlás svojimi 12 slovami.';

  @override
  String get recoverChoiceNoPasskeyWallet =>
      'Nenašla sa žiadna peňaženka. Prihlás sa radšej svojimi 12 slovami.';

  @override
  String passkeyChoiceTitle(String method) {
    return 'Odomykať cez $method';
  }

  @override
  String get passkeyChoiceTitleNoBiometrics => 'Nastav si peňaženku';

  @override
  String passkeyChoiceSubtitle(String method) {
    return 'Kute chráni tvoju peňaženku cez $method. Nič si nemusíš zapisovať.';
  }

  @override
  String passkeyChoiceToggle(String method) {
    return 'Použiť $method';
  }

  @override
  String passkeyChoiceFooter(String account) {
    return 'Tvoje prihlásenie sa uloží na $account. Ak si ten účet ponecháš, dostaneš sa späť aj v novom telefóne.';
  }

  @override
  String get passkeyChoiceAppleAccount => 'účet Apple';

  @override
  String get passkeyChoiceGoogleAccount => 'účet Google';

  @override
  String get passkeyChoiceCancelled =>
      'Nastavenie zrušené. Nič sa nevytvorilo.';

  @override
  String get passkeyBackupSyncing => 'Synchronizácia zálohy…';

  @override
  String get passkeyFinishBackupTitle => 'Dokonči uloženie tejto peňaženky';

  @override
  String get passkeyFinishBackupSubtitle => 'Uloží sa názov, nikdy tvoje kľúče';

  @override
  String get passkeyFinishBackupBody =>
      'Potvrď pomocou passkey, aby sa uložil názov tejto peňaženky a nový telefón ju našiel. Tvoje kľúče sa nikdy nezdieľajú.';

  @override
  String get passkeyFinishBackupFailed =>
      'Názov tejto peňaženky sa nepodarilo uložiť. Skontroluj pripojenie a skús to znova.';

  @override
  String get passkeyCreateNewTitle => 'Nenašiel sa žiadny passkey';

  @override
  String passkeyCreateNewBody(String method) {
    return 'Nič sa nevytvorilo. Chcete namiesto toho vytvoriť nový passkey pre túto peňaženku pomocou $method?';
  }

  @override
  String get passkeyCreateNewAction => 'Vytvoriť nový passkey';

  @override
  String passkeyChoiceFallbackWords(String method) {
    return 'Nepodarilo sa nastaviť: $method. Peňaženka bola namiesto toho vytvorená so slovami na obnovenie.';
  }

  @override
  String get biometricFaceId => 'Face ID';

  @override
  String get biometricTouchId => 'Touch ID';

  @override
  String get biometricFingerprint => 'odtlačok prsta';

  @override
  String get biometricFaceUnlock => 'odomknutie tvárou';

  @override
  String get confirmationAddressTracked => 'Adresa pridaná';

  @override
  String get errorCopyCreateWallet =>
      'Peňaženku sa nepodarilo vytvoriť. Skús to znova.';

  @override
  String get errorCopySetPin => 'PIN sa nepodarilo uložiť. Skús to znova.';

  @override
  String get errorCopyUnlock => 'Kute sa nepodarilo odomknúť. Skús to znova.';

  @override
  String get errorCopyRecoverWallet =>
      'Túto peňaženku sa nepodarilo obnoviť. Skontroluj slová a skús to znova.';

  @override
  String get errorCopyImportWallet =>
      'Túto peňaženku sa nepodarilo pridať. Skús to znova.';

  @override
  String get errorCopyTrackAddress =>
      'Túto adresu sa nepodarilo pridať. Skús to znova.';

  @override
  String get errorCopyReadFile =>
      'Súbor sa nepodarilo prečítať. Skús to znova.';

  @override
  String get errorCopyExport =>
      'Prehľad sa nepodarilo vytvoriť. Skús to znova.';

  @override
  String get errorCopyChangePin =>
      'PIN sa nepodarilo aktualizovať. Skús to znova.';

  @override
  String get restoreWriteFailedPlain =>
      'Kute nedokázala uložiť túto peňaženku v tomto telefóne. Nič sa nevymazalo. Skús to znova.';

  @override
  String get swapRouteTemporarilyUnavailable =>
      'Táto trasa je dočasne nedostupná. Skús to neskôr.';

  @override
  String get pleaseSetUpPINFirst => 'Najprv si nastav PIN';

  @override
  String connectingToDevice(String device) {
    return 'Pripája sa k zariadeniu $device...';
  }

  @override
  String get failedToRetrieveWalletData =>
      'Údaje peňaženky sa nepodarilo získať.';

  @override
  String get enterPINOnJadeDevice => 'Zadaj PIN na zariadení Jade...';

  @override
  String get orderCancelled => 'Príkaz zrušený';

  @override
  String get cannotSellTokenUnavailable =>
      'Nedá sa predať: ID tokenu nie je dostupné';

  @override
  String soldShares(String shares, String outcome) {
    return 'Predané podiely $outcome: $shares';
  }

  @override
  String get loadingAccount => 'Načítava sa tvoj účet...';

  @override
  String get outcomeNotAvailable =>
      'S týmto výsledkom sa zatiaľ nedá obchodovať.';

  @override
  String orderPlaced(String shares, String outcome) {
    return 'Príkaz zadaný: $outcome, podiely: $shares';
  }

  @override
  String get tradingUnavailableRegion =>
      'Obchodovanie je obmedzené v regióne, v ktorom sa zdá byť tvoje internetové pripojenie. Ak tam nie si, skontroluj nastavenia VPN.';

  @override
  String get ohlcOpen => 'Otvorenie: ';

  @override
  String get ohlcHigh => 'Max.: ';

  @override
  String get ohlcLow => 'Min.: ';

  @override
  String get ohlcClose => 'Zatvorenie: ';

  @override
  String get ok => 'OK';

  @override
  String get betaSurveyTitle => 'Povedz nám niečo o sebe';

  @override
  String get betaSurveySubtitle =>
      'Pomôže nám to prispôsobiť Kute ľuďom ako ty. Úplne dobrovoľné.';

  @override
  String get betaSurveyGender => 'POHLAVIE';

  @override
  String get betaSurveyMale => 'Muž';

  @override
  String get betaSurveyFemale => 'Žena';

  @override
  String get betaSurveyAge => 'VEKOVÁ SKUPINA';

  @override
  String get betaSurveyContinue => 'Pokračovať';

  @override
  String get betaSurveySkip => 'Preskočiť tento krok';

  @override
  String cashAppMinPerOrder(String amount) {
    return 'Minimum je $amount na objednávku.';
  }

  @override
  String cashAppMaxPerOrder(String amount) {
    return 'Maximum je $amount na objednávku.';
  }

  @override
  String get cashAppWaitingPayment => 'Čaká sa na tvoju platbu';

  @override
  String get cashAppScanInvoice =>
      'Alebo naskenuj faktúru akoukoľvek Lightning peňaženkou.';

  @override
  String get cashAppCopyInvoice => 'Kopírovať faktúru';

  @override
  String get cashAppInvoiceCopied => 'Faktúra skopírovaná';

  @override
  String get cashAppWaitingForApp => 'Čaká sa na Cash App';

  @override
  String get cashAppOpenAgain => 'Znova otvoriť Cash App';

  @override
  String get cashAppRefundNote => 'Ak už platba odišla, suma bude vrátená.';

  @override
  String get cashAppPaymentWindowEnded => 'Čas na platbu vypršal';

  @override
  String get cashAppPaymentWindowEndedChecking =>
      'Čas na platbu vypršal. Overuje sa konečný stav.';

  @override
  String get cashAppCheckStatus => 'Skontrolovať stav';

  @override
  String get cashAppCreateNewPurchase => 'Vytvoriť nový nákup';

  @override
  String get cashAppPreviousPurchaseTracked =>
      'Predošlý nákup zostáva v Aktivite. Každá už odoslaná platba sa bude naďalej sledovať.';

  @override
  String get cashAppCancelPurchase => 'Zrušiť nákup';

  @override
  String get cashAppCancelPurchaseTitle => 'Zrušiť tento nákup?';

  @override
  String get cashAppCancelPurchaseBody =>
      'Faktúra sa odstráni z Aktivity a už sa z nej nič neočakáva. Zruš ju, len ak platba v Cash App ešte neodišla. Už odoslaná platba aj tak dorazí.';

  @override
  String get cashAppKeepPurchase => 'Ponechať';

  @override
  String get cashAppPurchaseCancelled => 'Nákup zrušený';

  @override
  String get cashAppInvoice => 'Faktúra Cash App';

  @override
  String get cashAppBitcoinPurchased => 'Bitcoin kúpený';

  @override
  String get cashAppDollarsPurchased => 'Doláre kúpené';

  @override
  String coldWalletAddressUnavailable(String name) {
    return 'Nepodarilo sa získať adresu na prijatie pre $name. Skús to znova.';
  }

  @override
  String get openCashApp => 'Otvoriť Cash App';

  @override
  String get purchaseProcessing => 'Spracúva sa tvoj nákup...';

  @override
  String get purchaseFailed => 'Nákup zlyhal';

  @override
  String get tryAgain => 'Skúsiť znova';

  @override
  String get shareLink => 'Zdieľať';

  @override
  String get deletePayLink => 'Vymazať';

  @override
  String get receiveInto => 'Prijať do';

  @override
  String get receiveScanOrShareSubtitle =>
      'Naskenuj alebo zdieľaj tento kód a prijmi platbu.';

  @override
  String get receiveSyncingWalletCaption =>
      'Peňaženka sa synchronizuje. Adresa sa o chvíľu zobrazí.';

  @override
  String get receiveBeneficiary => 'Príjemca';

  @override
  String get receiveFailedToGetRate => 'Kurz sa nepodarilo získať';

  @override
  String get receiveNetworkErrorTapToRetry =>
      'Chyba siete. Ťukni a skús znova.';

  @override
  String get receiveUsdcWalletNotReady =>
      'Tvoj účet Predpovedí sa ešte nastavuje. Skús to o chvíľu znova.';

  @override
  String get receiveConnectionFailed => 'Pripojenie zlyhalo.';

  @override
  String get receiveAuthenticationFailed => 'Overenie zlyhalo.';

  @override
  String get receiveFailedToVerifyAddressOnJade =>
      'Adresu sa nepodarilo overiť na Jade.';

  @override
  String get receivePickANewHandle =>
      'Vyber si nové meno, cez ktoré ti ľudia budú platiť.';

  @override
  String get receiveQrFormatUnified => 'Zjednotený';

  @override
  String get receiveQrFormatBitcoinOnly => 'Len Bitcoin';

  @override
  String get receiveQrFormatLightningOnly => 'Len Lightning';

  @override
  String get receiveQrCodeLabel => 'QR kód';

  @override
  String get receiveCopyAndPaste => 'Kopírovať a vložiť';

  @override
  String get receiveSigningCancelledOrFailed =>
      'Podpisovanie bolo zrušené alebo zlyhalo.';

  @override
  String get receiveVerifyDetailsMatchDevice =>
      'Over, že sa tieto údaje zhodujú s tým, čo ukazuje zariadenie.';

  @override
  String receiveSendingBitcoinTo(String amount, String unit, String address) {
    return 'Odosiela sa $amount $unit Bitcoinu na $address';
  }

  @override
  String get receiveUsingQrPinUnlockJade =>
      'Používaš QR PIN? Najprv tu odomkni Jade';

  @override
  String get receiveConnecting => 'Pripája sa...';

  @override
  String get receiveVerifyOnJadeScreenBeforeConfirming =>
      'Pred potvrdením over adresu a sumu na obrazovke Jade.';

  @override
  String get receiveVerifyOnLedgerScreenBeforeConfirming =>
      'Pred potvrdením over adresu a sumu na obrazovke Ledgera.';

  @override
  String get receiveWithdrawalNoBalance =>
      'Táto žiadosť o výber nemá dostupný zostatok.';

  @override
  String get receiveLightningWithdrawal => 'Lightning výber';

  @override
  String get receiveWithdrawalLinkAlreadyUsed =>
      'Tento odkaz na výber už bol použitý.';

  @override
  String get receiveWithdrawalLinkExpired =>
      'Platnosť tohto odkazu na výber vypršala.';

  @override
  String get receiveWithdrawalServiceUnreachable =>
      'Služba výberu nie je dostupná. Skontroluj pripojenie a skús to znova.';

  @override
  String get receiveNoQrCodeFoundInImage =>
      'Na obrázku sa nenašiel žiadny QR kód.';

  @override
  String get receiveCameraUnavailable => 'Fotoaparát nie je dostupný';

  @override
  String get receiveProcessing => 'Spracúva sa...';

  @override
  String get receiveGallery => 'Galéria';

  @override
  String get walletsSpendingAccountSection => 'Účet na platby';

  @override
  String get walletsHardwareWalletsSection => 'Hardvérové peňaženky';

  @override
  String get walletsWatchAnAddressSection => 'Sledovať adresu';

  @override
  String get walletsBank => 'Banka';

  @override
  String get walletsBankConnectionsComingSoon =>
      'Prepojenie s bankou. Už čoskoro.';

  @override
  String get walletsExchange => 'Burza';

  @override
  String get walletsExchangeImportComingSoon => 'Import z burzy. Už čoskoro.';

  @override
  String get walletsWalletConnect => 'WalletConnect';

  @override
  String get walletsWalletConnectComingSoon => 'WalletConnect. Už čoskoro.';

  @override
  String get walletsNostrWalletConnect => 'Nostr Wallet Connect';

  @override
  String get walletsNostrWalletConnectComingSoon =>
      'Nostr Wallet Connect. Už čoskoro.';

  @override
  String get walletsSoon => 'Čoskoro';

  @override
  String walletsCouldntConnectToDevice(String device) {
    return 'Nepodarilo sa pripojiť k zariadeniu $device.';
  }

  @override
  String get walletsConnectionFailed => 'Pripojenie zlyhalo';

  @override
  String get walletsAuthenticationFailed => 'Overenie zlyhalo';

  @override
  String get walletsJadeUnlockExportXpub =>
      'Odomkni Jade a choď do Options > Wallet > Export Xpub.';

  @override
  String get walletsUsingQrPinUnlockJade =>
      'Používaš QR PIN? Najprv tu odomkni Jade';

  @override
  String get walletsJadeQrAppearScan =>
      'Na obrazovke Jade sa zobrazí QR kód. Ťukni nižšie a naskenuj ho.';

  @override
  String walletsNavigateExportXpubQr(String device) {
    return 'Na zariadení $device choď do Export Xpub a zobraz QR kód.';
  }

  @override
  String get walletsTapToScanQrFromDevice =>
      'Ťukni nižšie a naskenuj QR kód zo zariadenia.';

  @override
  String get walletsTurnOnJadeBluetoothEnabled =>
      'Zapni Jade a skontroluj, či je zapnutý Bluetooth.';

  @override
  String get walletsTapConnectEnterPinJade =>
      'Ťukni nižšie a pripoj sa. Keď ťa Jade vyzve, zadaj PIN.';

  @override
  String get walletsCloseLedgerLiveCompletely =>
      'Úplne zavri Ledger Live v počítači aj v telefóne.';

  @override
  String get walletsTurnOnUnlockLedger => 'Zapni a odomkni Ledger.';

  @override
  String get walletsAdvanced => 'Rozšírené';

  @override
  String get walletsAddressType => 'Typ adresy';

  @override
  String get walletsAddressTypeHelper =>
      'Väčšina moderných peňaženiek používa Native SegWit. Zmeň to, len ak to vyžaduje tvoje zariadenie.';

  @override
  String get walletsDerivationPath => 'Derivačná cesta';

  @override
  String get walletsUsingCustomPathWarning =>
      'Používa sa vlastná cesta. Uisti sa, že sa zhoduje s hardvérovou peňaženkou.';

  @override
  String get walletsConnect => 'Pripojiť';

  @override
  String get walletsImportXpubExplainer =>
      'Pripoj zariadenie a importuj jeho verejný kľúč. Kute zobrazí zostatky a prijme prostriedky, pričom kľúče zostanú v zariadení.';

  @override
  String get walletsInvalidKeyHint =>
      'Zatiaľ to nevyzerá ako platný verejný kľúč';

  @override
  String get walletsInvalidAddressHint =>
      'Zatiaľ to nevyzerá ako platná Bitcoin adresa';

  @override
  String get walletsOtherWaysToImport => 'Ďalšie spôsoby importu';

  @override
  String get walletsFixTurnOnJadeUnlockPin =>
      'Zapni Jade a odomkni ho PIN kódom.';

  @override
  String get walletsFixBluetoothOnBothDevices =>
      'Skontroluj, či je Bluetooth zapnutý na oboch zariadeniach.';

  @override
  String get walletsFixKeepJadeClose => 'Drž Jade blízko telefónu.';

  @override
  String get walletsFixCloseLedgerLive =>
      'Zavri Ledger Live v počítači aj v telefóne.';

  @override
  String get walletsFixUnlockLedgerOpenBitcoinApp =>
      'Odomkni Ledger a otvor aplikáciu Bitcoin.';

  @override
  String get walletsTryAgain => 'Skúsiť znova';

  @override
  String get walletsSupportedModels => 'Podporované modely';

  @override
  String walletsExportWalletToFile(String device) {
    return 'Na zariadení $device exportuj peňaženku do súboru (SD karta alebo úložisko).';
  }

  @override
  String get walletsTapToImportFile => 'Ťukni nižšie a importuj súbor.';

  @override
  String get walletsTrackedAddress => 'Sledovaná adresa';

  @override
  String get walletsNoRecoveryPhraseStored =>
      'Pre túto peňaženku nie je uložená fráza na obnovenie.';

  @override
  String get walletsNoAddressStored =>
      'Pre túto peňaženku nie je uložená adresa.';

  @override
  String get walletsSafeToShareViewOnly =>
      'Dá sa bezpečne zdieľať. Kto to má, uvidí zostatok a históriu tejto peňaženky, ale nemôže míňať.';

  @override
  String get walletsNoXpubStored => 'Pre túto peňaženku nie je uložený xpub.';

  @override
  String get walletsXpubSafeToShare =>
      'Dá sa bezpečne zdieľať s aplikáciami na sledovanie. Nedáva prístup k míňaniu.';

  @override
  String get accountName => 'Názov účtu';

  @override
  String get walletsCheckingYourDevice => 'Kontroluje sa zariadenie…';

  @override
  String get walletsNotAvailableOnDevice =>
      'Na tomto zariadení nie je dostupné.';

  @override
  String get walletsNoRecoveryPhraseToManage =>
      'Žiadna fráza na obnovenie na správu.';

  @override
  String get walletsWriteDown12WordsInstead =>
      'Namiesto toho si zapíšeš 12-slovnú frázu na obnovenie.';

  @override
  String get walletsShown12WordsWarning =>
      'Zobrazí sa ti 12-slovná fráza na obnovenie. Ktokoľvek, kto ju má, má prístup k tvojej peňaženke. Zapíš si ju na bezpečné miesto.';

  @override
  String walletsShareCodeEarnDescription(String rate) {
    return 'Zdieľaj svoj kód a získaj až $rate z toho, čo Kute zarobí na pozvaných kamarátoch.';
  }

  @override
  String get walletsShareCodeEarnDescriptionNoRate =>
      'Zdieľaj svoj kód a získaj podiel z toho, čo Kute zarobí na pozvaných kamarátoch.';

  @override
  String walletsShareTextWithLink(String link, String discount) {
    return 'Používam Kute. Pridaj sa cez môj odkaz a získaj zľavu $discount na poplatky Kute: $link';
  }

  @override
  String walletsShareTextWithLinkNoDiscount(String link) {
    return 'Používam Kute. Pridaj sa cez môj odkaz: $link';
  }

  @override
  String walletsShareTextWithCodeNoDiscount(String code) {
    return 'Používam Kute. Pridaj sa s mojím kódom $code.';
  }

  @override
  String walletsShareTextWithCode(String code, String discount) {
    return 'Používam Kute. Pridaj sa s mojím kódom $code a získaj zľavu $discount na poplatky Kute.';
  }

  @override
  String walletsConfirmFriendInvite(String discount) {
    return 'Potvrď pozvánku od kamaráta a získaj zľavu $discount na poplatky Kute.';
  }

  @override
  String get walletsConfirmFriendInviteNoDiscount =>
      'Potvrď pozvánku od kamaráta.';

  @override
  String walletsEnterFriendCodeDescription(String discount) {
    return 'Ak ťa pozval kamarát, zadaj jeho kód a získaj zľavu $discount na poplatky Kute.';
  }

  @override
  String get walletsEnterFriendCodeDescriptionNoDiscount =>
      'Ak ťa pozval kamarát, zadaj jeho kód.';

  @override
  String get accountInviteFriendsEarnShare =>
      'Pozvi kamarátov a získaj podiel z toho, čo na nich Kute zarobí.';

  @override
  String get accountCouldntLoadEarnData =>
      'Údaje o odmenách sa nepodarilo načítať';

  @override
  String get accountTryAgain => 'Skúsiť znova';

  @override
  String get accountCopyLink => 'Kopírovať odkaz';

  @override
  String get accountLinkCopied => 'Odkaz skopírovaný';

  @override
  String get accountCodeCopied => 'Kód skopírovaný';

  @override
  String accountShareTextWithLink(String link, String discount) {
    return 'Používam Kute. Pridaj sa cez môj odkaz a získaj zľavu $discount na poplatky Kute: $link';
  }

  @override
  String accountShareTextWithCode(String code, String discount) {
    return 'Používam Kute. Pridaj sa s mojím kódom $code a získaj zľavu $discount na poplatky Kute.';
  }

  @override
  String get accountPendingPayout => 'Čakajúca výplata';

  @override
  String get accountPaidToDate => 'Doteraz vyplatené';

  @override
  String get accountEarnings => 'Zárobky';

  @override
  String get accountNotEnoughDataYet => 'Zatiaľ nie je dosť údajov';

  @override
  String accountDaysAbbrev(int days) {
    return '$days d';
  }

  @override
  String accountRuleEarningsStep(String rate, int count) {
    return '$rate pri $count kamarátoch';
  }

  @override
  String accountRuleFriendDiscount(String discount) {
    return 'Kamaráti majú zľavu $discount na poplatky Kute, kým sú s tebou.';
  }

  @override
  String referralHeroTitle(String rate) {
    return 'Zarábaj $rate z poplatkov svojich kamarátov';
  }

  @override
  String referralHeroLine(String discount) {
    return 'Oni majú zľavu $discount na poplatky Kute';
  }

  @override
  String get referralShareInvite => 'Zdieľať pozvánku';

  @override
  String get referralFriendsJoined => 'Pripojení kamaráti';

  @override
  String get referralYourRate => 'Tvoja sadzba';

  @override
  String get referralTopRate => 'Máš najvyššiu sadzbu';

  @override
  String referralTierFriends(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kamarátov',
      few: '$count kamaráti',
      one: '1 kamarát',
    );
    return '$_temp0';
  }

  @override
  String get referralStepShare => 'Zdieľaj svoj odkaz';

  @override
  String get referralStepShareLine => 'Pošli kamarátom svoj odkaz alebo kód.';

  @override
  String get referralStepJoin => 'Pripoja sa a obchodujú';

  @override
  String referralStepEarn(String rate) {
    return 'Zarábaš $rate z ich poplatkov';
  }

  @override
  String get accountPayments => 'Výplaty';

  @override
  String get accountYourFriends => 'Tvoji kamaráti';

  @override
  String accountUserNumber(int number) {
    return 'Používateľ č. $number';
  }

  @override
  String get accountGotAFriendsCode => 'Máš kód od kamaráta?';

  @override
  String accountEnterFriendCode(String discount) {
    return 'Zadaj ho, aby kamarát dostal odmenu a ty zľavu $discount na poplatky Kute.';
  }

  @override
  String get accountEnterFriendCodeNoDiscount =>
      'Zadaj ho, aby kamarát dostal odmenu.';

  @override
  String get accountCodeHint => 'KÓD';

  @override
  String get accountApplyCode => 'Použiť kód';

  @override
  String accountCodeApplied(String discount) {
    return 'Kód použitý. Teraz máš zľavu $discount na poplatky Kute.';
  }

  @override
  String get accountCodeAppliedNoDiscount => 'Kód použitý.';

  @override
  String get accountCodeDoesntExist => 'Tento kód neexistuje.';

  @override
  String get accountFriendCodeAlreadySet => 'Kód od kamaráta už máš nastavený.';

  @override
  String get accountCodeEntryClosed => 'Kód sa dá zadať len do 7 dní.';

  @override
  String get accountCantUseOwnCode => 'Nemôžeš použiť vlastný kód.';

  @override
  String get accountSomethingWentWrong => 'Niečo sa pokazilo. Skús to znova.';

  @override
  String get accountFollowSystemTheme => 'Podľa systému';

  @override
  String get accountThemeMatchesDevice => 'Motív sa riadi zariadením';

  @override
  String get accountPreparingExport => 'Pripravuje sa export...';

  @override
  String accountLoadingWallet(String walletName) {
    return 'Načítava sa $walletName...';
  }

  @override
  String accountWalletNumber(int number) {
    return 'Peňaženka $number';
  }

  @override
  String get accountSats => 'Sats';

  @override
  String accountCouldntReachNode(String input) {
    return '$input nie je dostupný. Skontroluj hostiteľa a port alebo vyber predvolený server.';
  }

  @override
  String get accountWallet => 'Peňaženka';

  @override
  String get accountHardwareWallets => 'Hardvérové peňaženky';

  @override
  String get accountWatchOnly => 'Len sledovanie';

  @override
  String get accountOpenPositions => 'Otvorené pozície';

  @override
  String get accountSpendableBalance => 'Disponibilný zostatok';

  @override
  String get betCouldNotLoadTopic =>
      'Túto tému sa nepodarilo načítať. Potiahni a skús znova.';

  @override
  String get betNoOpenMarketsInTopic =>
      'V tejto téme teraz nie sú otvorené trhy.';

  @override
  String betMinimumBetIs(String amount) {
    return 'Minimum je $amount.';
  }

  @override
  String get betOrderTypeSpot => 'Spot';

  @override
  String get betOrderTypeLimit => 'Limit';

  @override
  String get betLimitPrice => 'Limitná cena';

  @override
  String betMarketPrice(String price) {
    return 'Trh $price';
  }

  @override
  String get betLimitRestsOnBook =>
      'Môže sa vyplniť hneď za tvoju cenu alebo lepšiu. Nevyplnené podiely zostanú v Otvorených príkazoch, kým sa nevyplnia alebo nezrušia.';

  @override
  String betPlaceLimitCta(String price, String amount) {
    return 'Limit $amount za $price';
  }

  @override
  String betPredictSide(String side, String amount) {
    return 'Vložiť $amount na $side';
  }

  @override
  String betPredictAmount(String amount) {
    return 'Vložiť $amount';
  }

  @override
  String get betPredictionPlaced => 'Predpoveď zadaná';

  @override
  String get betCouldNotPlacePrediction => 'Predpoveď sa nepodarilo zadať';

  @override
  String get betFundsSafeRetryOrClose =>
      'Tvoje prostriedky sú v bezpečí. Skús to znova alebo zavri. Nič neuviazlo.';

  @override
  String get betPlacingOrder => 'Zadáva sa príkaz';

  @override
  String get betSendingBitcoin => 'Odosiela sa bitcoin';

  @override
  String get betContactingPolymarket => 'Spája sa s Polymarket';

  @override
  String get betSwitchToSpendingWallet => 'Prepni na peňaženku na platby';

  @override
  String get betAddSpendingWallet => 'Pridať peňaženku na platby';

  @override
  String get betSigningOnlyCantPlaceOrders =>
      'Predpovede sa zadávajú z peňaženky na platby. Tvoj aktuálny účet slúži len na podpisovanie a nemôže zadávať príkazy.';

  @override
  String get betNeedSpendingWallet =>
      'Na predpovede potrebuješ peňaženku na platby. Hardvérové, sledovacie a sledované účty nemôžu podpisovať príkazy.';

  @override
  String get betSwitchWallet => 'Zmeniť peňaženku';

  @override
  String get betCreateSpendingWallet => 'Vytvoriť peňaženku na platby';

  @override
  String betYesPrice(String price) {
    return 'Áno $price';
  }

  @override
  String betNoPrice(String price) {
    return 'Nie $price';
  }

  @override
  String get betPlacingOrderEllipsis => 'Zadáva sa príkaz...';

  @override
  String get betCurrentValue => 'Aktuálna hodnota';

  @override
  String betPercentChance(String percent) {
    return 'Šanca $percent %';
  }

  @override
  String get betShares => 'Podiely';

  @override
  String get betInvested => 'Investované';

  @override
  String betEndsDate(String date) {
    return 'Končí $date';
  }

  @override
  String get betNoHistoryYet => 'Zatiaľ bez histórie';

  @override
  String get betClosingConditions => 'Podmienky uzavretia';

  @override
  String get betMarketCategory => 'Trh';

  @override
  String get betLiveUpper => 'NAŽIVO';

  @override
  String get betVersus => 'vs';

  @override
  String get betEndsIn => 'Končí o';

  @override
  String get betYesChance => 'Šanca na Áno';

  @override
  String get betAwaitingLiquidity => 'Ešte neotvorené';

  @override
  String get betNoPricesYet => 'Zatiaľ bez cien';

  @override
  String get betTapMarketToPredict => 'Ťukni na trh a predpovedaj';

  @override
  String get betMarketsSuffix => 'trhov';

  @override
  String get betNo => 'Nie';

  @override
  String get betDraw => 'Remíza';

  @override
  String get bet24hVolume => 'Objem 24 h';

  @override
  String get betTotalVolume => 'Celkový objem';

  @override
  String get betLiquidity => 'Likvidita';

  @override
  String get betMarketInfo => 'Info o trhu';

  @override
  String get betLivestream => 'Živý prenos';

  @override
  String get betAbout => 'O trhu';

  @override
  String get betResolution => 'Vyhodnotenie';

  @override
  String get betMarketCreated => 'Trh vytvorený';

  @override
  String get betTradingIsOpen => 'Obchodovanie je otvorené';

  @override
  String get betTradingActive => 'Obchodovanie aktívne';

  @override
  String get betBuyAndSellShares => 'Kupuj a predávaj podiely';

  @override
  String get betMarketCloses => 'Trh sa zatvára';

  @override
  String get betDateTbd => 'Dátum neurčený';

  @override
  String get betWinnersPaid => 'Víťazi dostanú \$1.00 za podiel';

  @override
  String get betGroupMoneyline => 'Víťaz';

  @override
  String get betGroupSpread => 'Handicap';

  @override
  String get betGroupTotals => 'Nad/Pod';

  @override
  String get betGroupProps => 'Ostatné predpovede';

  @override
  String get betGroupOther => 'Ostatné';

  @override
  String betLimitSellPlaced(String price) {
    return 'Limitný predaj zadaný za $price. Nevyplnené podiely sleduj v Otvorených príkazoch.';
  }

  @override
  String get betPositionSold => 'Pozícia predaná';

  @override
  String get betCouldNotSell => 'Predaj zlyhal';

  @override
  String get betSharesSafeRetryOrClose =>
      'Tvoje podiely sú v bezpečí. Skús to znova alebo zavri. Nič neuviazlo.';

  @override
  String get betSellAt => 'Predať za';

  @override
  String betSharesCount(String count) {
    return 'Podiely: $count';
  }

  @override
  String betAvgNowPrice(String avg, String now) {
    return 'Priem. $avg  ·  Teraz $now';
  }

  @override
  String get betSellingEllipsis => 'Predáva sa...';

  @override
  String betPlaceLimitAtPrice(String price) {
    return 'Predať za $price · limit';
  }

  @override
  String get betPlaceLimit => 'Nastaviť limitnú cenu';

  @override
  String get sellNow => 'Predať teraz';

  @override
  String get betPositionCleared => 'Pozícia odstránená';

  @override
  String get predictDustSellError =>
      'Tento výsledok už nikto nekupuje. Obchoduje sa prakticky za \$0, takže tieto podiely sa nedajú predať. Keď sa trh vyhodnotí, pozíciu môžeš odstrániť.';

  @override
  String get betAlreadyClaimedRefreshing => 'Už vyzdvihnuté. Obnovuje sa…';

  @override
  String get betClaimNothingHeld =>
      'Už predané alebo vyzdvihnuté. Pri tejto predikcii už nie je čo vyzdvihnúť.';

  @override
  String betClaimResultRecording(String amount) {
    return 'Polymarket tento výsledok ešte zapisuje. Tvojich $amount bude na vyzdvihnutie o pár minút.';
  }

  @override
  String get betNoPayout => 'Bez výplaty';

  @override
  String betClaimAmount(String amount) {
    return 'Vyzdvihnúť $amount';
  }

  @override
  String get betClearPosition => 'Odstrániť pozíciu';

  @override
  String get betOpenOrders => 'Otvorené príkazy';

  @override
  String get betLoadingEllipsis => 'Načítava sa…';

  @override
  String get betNoRestingOrders =>
      'Žiadne čakajúce príkazy.\nTvoje limitné príkazy sa zobrazia tu.';

  @override
  String get betCouldNotCancel => 'Zrušenie zlyhalo. Skús to znova.';

  @override
  String get betBuyUpper => 'KÚPIŤ';

  @override
  String get betSellUpper => 'PREDAŤ';

  @override
  String get betOrder => 'Príkaz';

  @override
  String get betLimitPending => 'Limit · čaká';

  @override
  String betExecutesAt(String price) {
    return 'Vykoná sa za $price';
  }

  @override
  String betBuysWhenPriceDrops(String price) {
    return 'Kúpi, keď cena klesne na $price';
  }

  @override
  String betBuysWhenPriceReaches(String price) {
    return 'Kúpi, keď cena dosiahne $price';
  }

  @override
  String betSellsWhenPriceRises(String price) {
    return 'Predá, keď cena stúpne na $price';
  }

  @override
  String betSellsWhenPriceReaches(String price) {
    return 'Predá, keď cena dosiahne $price';
  }

  @override
  String betBuySharesCost(String count, String cost) {
    return 'Kúpiť $count ks · $cost';
  }

  @override
  String betSellSharesCost(String count, String cost) {
    return 'Predať $count ks · $cost';
  }

  @override
  String betPercentFilled(String percent) {
    return 'Vyplnené na $percent %, čiastočne spárované';
  }

  @override
  String get betRestingBuyNote =>
      'Čaká v knihe príkazov. V pozíciách sa zobrazí, až keď sa vyplní.';

  @override
  String get betRestingSellNote =>
      'Čaká v knihe príkazov. Tvoje podiely zostanú blokované, kým sa nevyplní.';

  @override
  String get betRoutingToBitcoinWallet =>
      'Posiela sa do tvojej Bitcoin peňaženky…';

  @override
  String betEndsCountdown(String time) {
    return 'KONČÍ $time';
  }

  @override
  String get depositToPickerTitle => 'Vložiť do';

  @override
  String get depositPickHowYouWantToPay => 'Vyber, ako chceš zaplatiť.';

  @override
  String get homeNavConversionStarted => 'Konverzia spustená';

  @override
  String get sendBitcoinLightningOrSparkAddressHint =>
      'Bitcoin, Lightning alebo Spark adresa';

  @override
  String get sendAutoSwapFromBitcoin => 'Z tvojho Bitcoinu';

  @override
  String get sendAddressNotIdentified => 'Adresa nerozpoznaná';

  @override
  String get sendChooseANetworkFromTheSheetToContinue =>
      'Pokračuj výberom siete v zozname';

  @override
  String get sendOtherCrypto => 'Iné krypto';

  @override
  String sendFeeTimeTotal(String time, String total) {
    return '$time  ·  ₿$total';
  }

  @override
  String get sendWhereShouldTheMoneyLand => 'Kam majú peniaze prísť?';

  @override
  String get sendWalletChangedMidPrepare =>
      'Peňaženka sa počas prípravy zmenila. Ťukni na Skúsiť znova a pripravíme to pre aktuálnu peňaženku.';

  @override
  String get sendAmountBelowNetworkMinimumOnChain =>
      'Táto suma je pod minimom siete pre on-chain transakciu. Skús vyššiu sumu alebo nižší poplatok.';

  @override
  String get sendNotEnoughBalanceCoverFee =>
      'Zostatok nestačí na sumu aj sieťový poplatok. Zníž sumu alebo ťukni na 100 % a pošli všetko.';

  @override
  String get sendFeeChangedTryAgain =>
      'Sieťový poplatok sa od kontroly zmenil. Z peňaženky nič neodišlo. Skús to znova a uvidíš novú sumu.';

  @override
  String get sendTheDestinationAddressIsInvalid =>
      'Cieľová adresa je neplatná.';

  @override
  String get sendWalletCantSignLightningDestinationPicker =>
      'Táto peňaženka posiela on-chain Bitcoin. Na platbu cez Lightning prepni na peňaženku na platby.';

  @override
  String get sendFromPickerTitle => 'Odoslať z';

  @override
  String get sendHowMuchBitcoin => 'Koľko Bitcoinu?';

  @override
  String get sendHowMuch => 'Koľko?';

  @override
  String get sendWhereShouldItLand => 'Kam to má prísť?';

  @override
  String get sendReview => 'Kontrola';

  @override
  String get sendConfirmTheDetails => 'Potvrď údaje.';

  @override
  String get sendSign => 'Podpísať';

  @override
  String get sendSignTheTransactionOnYourDevice =>
      'Podpíš transakciu na zariadení.';

  @override
  String get sendCalculatingEllipsis => 'Počíta sa…';

  @override
  String sendLiveQuoteProvider(String provider) {
    return 'Aktuálna cena · $provider';
  }

  @override
  String sendLiveQuoteProviderWithFee(String provider, String fee) {
    return 'Aktuálna cena · $provider · poplatok $fee';
  }

  @override
  String sendAvailableBalanceSubtitle(String balance) {
    return 'Dostupné · $balance';
  }

  @override
  String get sendEstimatedTime => 'Odhadovaný čas';

  @override
  String get sendNetworkSpeed => 'Rýchlosť siete';

  @override
  String sendNeedHaveBalance(String needed, String available) {
    return 'Treba ₿$needed · máš ₿$available';
  }

  @override
  String get sendAmountTooSmallForOnChainSend =>
      'Suma je na on-chain odoslanie príliš nízka. Zvýš sumu.';

  @override
  String get sendAmountBelowNetworkMinimum =>
      'Suma je pod minimom siete. Zvýš sumu.';

  @override
  String get sendDestinationAddressIsInvalid => 'Cieľová adresa je neplatná.';

  @override
  String sendFeeSatsWithFiat(String sats, String fiat) {
    return '$sats sats · $fiat';
  }

  @override
  String get sendRoutingFee => 'Poplatok za smerovanie';

  @override
  String get sendPaymentRequestOnlySupportsLightning =>
      'Táto žiadosť o platbu podporuje len Lightning. Na zaplatenie prepni na peňaženku s podporou Lightning.';

  @override
  String get sendPasteBitcoinAddress => 'Vlož Bitcoin adresu';

  @override
  String get sendPasteAddressOrLightning => 'Vlož adresu alebo @lightning';

  @override
  String get sendWalletCantSignLightningOtherNetwork =>
      'Táto peňaženka posiela on-chain Bitcoin. Na platbu cez Lightning prepni na peňaženku na platby.';

  @override
  String get sendSendingEllipsis => 'Odosiela sa…';

  @override
  String get sendFundsLeaveYourWalletImmediately =>
      'Prostriedky odídu z peňaženky okamžite';

  @override
  String get sendBuildingUnsignedTransaction =>
      'Vytvára sa nepodpísaná transakcia…';

  @override
  String get sendCouldntPrepareTheTransaction =>
      'Transakciu sa nepodarilo pripraviť';

  @override
  String get sendUnknownError => 'Neznáma chyba';

  @override
  String get sendSendFailed => 'Odoslanie zlyhalo';

  @override
  String get sendReadyToSend => 'Pripravené na odoslanie';

  @override
  String get sendSteps => 'Kroky';

  @override
  String get sendProgress => 'Priebeh';

  @override
  String get sendDontCloseTheAppWhileThisFinishes =>
      'Kým sa to nedokončí, nezatváraj aplikáciu.';

  @override
  String get activityTracked => 'Sledované';

  @override
  String get activitySignerDevices => 'Podpisové zariadenia';

  @override
  String get activityNoAccountsMatchAction =>
      'Tejto akcii nezodpovedá žiadny účet.';

  @override
  String get activityUtxos => 'Mince';

  @override
  String get activityBitcoinWaiting => 'Bitcoin čaká';

  @override
  String get activityTapToAddToWallet => 'Ťukni a pridaj do peňaženky';

  @override
  String get activityDepositWaiting => 'Vklad čaká';

  @override
  String get activityTapToAddToBalance => 'Ťukni a pridaj ho do zostatku';

  @override
  String get activityAddingToBalance => 'Pridáva sa do zostatku…';

  @override
  String depositStatusConfirming(String current) {
    return 'Potvrdzuje sa · $current z 3';
  }

  @override
  String get depositStatusWaitingFee => 'Čaká na nižší poplatok';

  @override
  String get depositStatusFailed => 'Zatiaľ sa nepodarilo pridať';

  @override
  String get depositAutoAfterConfirmations =>
      'Pridá sa automaticky, často v priebehu pár minút a najneskôr po 3 potvrdeniach. Od prvého potvrdenia ho možno budeš môcť vyzdvihnúť skôr, za poplatok.';

  @override
  String get activityClaimNowAvailable => 'Dá sa vyzdvihnúť hneď';

  @override
  String get depositReasonFeeHigh =>
      'Poplatok za pridanie je teraz nezvyčajne vysoký. Pridá sa automaticky, keď klesne, alebo si ho môžeš vyzdvihnúť hneď.';

  @override
  String get depositReasonFailed =>
      'Zatiaľ sa nepodarilo pridať. Skús to znova.';

  @override
  String depositClaimNowFee(String fee) {
    return 'Vyzdvihnúť hneď · poplatok $fee';
  }

  @override
  String get depositFeeToClaimNow => 'Poplatok za okamžité vyzdvihnutie';

  @override
  String get depositWaitForLowerFee => 'Počkať na nižší poplatok';

  @override
  String depositHomeWaiting(String amount) {
    return '$amount čaká na pridanie do zostatku';
  }

  @override
  String stepUpReasonClaimDeposit(String fee) {
    return 'Potvrď poplatok do $fee';
  }

  @override
  String get depositClaimFailedTitle => 'Bitcoin sa nepodarilo pridať';

  @override
  String get activityAddToWallet => 'Pridať do peňaženky';

  @override
  String get activityArriving => 'Prichádza';

  @override
  String activityConfirmationsOfThree(String current) {
    return '$current z 3 potvrdení';
  }

  @override
  String activityReadyAfterConfirmations(String current) {
    return '$current z 3 potvrdení. Tvoj bitcoin bude pripravený najneskôr pri treťom, často skôr.';
  }

  @override
  String get activityFeeLimit => 'Limit poplatku';

  @override
  String activityUpToAmount(String amount) {
    return 'Až $amount';
  }

  @override
  String get activityFeeQuotedWhenAdded => 'Určí sa pri pridaní';

  @override
  String get activityBitcoinAdded => 'Bitcoin pridaný do peňaženky';

  @override
  String get activityBitcoinAddedPending =>
      'Môže trvať pár minút, kým sa zobrazí v zostatku.';

  @override
  String depositAddFeeAboveLimit(String amount) {
    return 'Pridanie tohto bitcoinu vyžaduje sieťový poplatok $amount, čo je nad tvojím limitom. Zvýš limit v časti Rozšírené a skús to znova.';
  }

  @override
  String get receiveMoreOptions => 'Ďalšie možnosti';

  @override
  String get investingTrailingStop => 'Trailing stop';

  @override
  String get receiveCreateRequest => 'Vytvoriť žiadosť';

  @override
  String get receiveSendUsdcOnPolygonAutoConvert =>
      'Pošli USDC v sieti Polygon. Po prijatí sa zmení na bitcoin.';

  @override
  String get receiveSendUsdcOnPolygon => 'Pošli USDC v sieti Polygon.';

  @override
  String get receiveBridgedUsdcAccepted =>
      'Prijímame aj premostené USDC (USDC.e).';

  @override
  String get activityChangeOutput => 'Výdavok';

  @override
  String get activityNetworkFee => 'Sieťový poplatok';

  @override
  String get activityOtherOutputs => 'Ostatné';

  @override
  String get activityNeedsAttention => 'Vyžaduje pozornosť';

  @override
  String get activityStatusCode => 'Kód stavu';

  @override
  String get activityNoLongerTracked => 'Už sa nesleduje';

  @override
  String get activityLegacyOrderNote =>
      'Kute tohto poskytovateľa už nepodporuje, takže táto objednávka sa neaktualizuje. Detaily ukazujú posledný stav, ktorý Kute videla.';

  @override
  String get activityTrackExchange => 'Sledovať túto výmenu';

  @override
  String get activityViewOnBlockchain => 'Zobraziť na blockchaine';

  @override
  String get searchIdlePrompt => 'Hľadaj transakcie, Predpovede a Investovanie';

  @override
  String get searchInvestingMarket => 'Trh Investovania';

  @override
  String get searchCryptoMarkets => 'Krypto trhy';

  @override
  String get activitySender => 'Odosielateľ';

  @override
  String get depositAddFailed =>
      'Tento bitcoin sa nepodarilo pridať do peňaženky. Skús to znova.';

  @override
  String get receiveRequestFailed =>
      'Žiadosť o platbu sa nepodarilo vytvoriť. Skús to znova.';

  @override
  String get receiveDepositAddressFailed =>
      'Adresu na vklad sa nepodarilo vytvoriť. Skús to znova.';

  @override
  String get receiveOtherCoinsSpendingOnly =>
      'Iné mince môžu prísť len do peňaženky na platby. Prepni na ňu a skús to znova.';

  @override
  String get receiveCoinNetworkUnavailable =>
      'Táto minca a sieť zatiaľ nie sú dostupné na vklady. Vyber inú.';

  @override
  String get activityStables => 'Stablecoiny';

  @override
  String get activityBitcoinWallet => 'Bitcoin peňaženka';

  @override
  String get activityNoBalancesYet => 'Zatiaľ žiadne zostatky';

  @override
  String activityUtxoCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mincí',
      few: '$count mince',
      one: '1 minca',
    );
    return '$_temp0';
  }

  @override
  String get activityLiveLine => 'živá čiara';

  @override
  String get activityToday => 'Dnes';

  @override
  String get activityYesterday => 'Včera';

  @override
  String activityRowBought(String name) {
    return 'Kúpené · $name';
  }

  @override
  String activityRowSold(String name) {
    return 'Predané · $name';
  }

  @override
  String activityRowWon(String name) {
    return 'Výhra · $name';
  }

  @override
  String activityRowLost(String name) {
    return 'Prehra · $name';
  }

  @override
  String activityRowPrediction(String name) {
    return 'Predpoveď · $name';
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
    return 'Znížené · $coin';
  }

  @override
  String activityRowLiquidated(String coin) {
    return 'Zlikvidované · $coin';
  }

  @override
  String activityRowTo(String name) {
    return 'do: $name';
  }

  @override
  String activityRowFrom(String name) {
    return 'z: $name';
  }

  @override
  String get activityRowDeposit => 'Vklad';

  @override
  String get activityRowWithdraw => 'Výber';

  @override
  String get activityNoTransactionsYet => 'Zatiaľ žiadne transakcie';

  @override
  String get activityDollar => 'Dolár';

  @override
  String get activityBlock => 'Blok';

  @override
  String get activityTxHash => 'Hash transakcie';

  @override
  String get activityOnChain => 'On-chain';

  @override
  String get activityAwaitingDeposit => 'Čaká sa na vklad';

  @override
  String get activityDepositReceived => 'Vklad prijatý';

  @override
  String get activityApproved => 'Schválené';

  @override
  String get activityProcessingEllipsis => 'Spracúva sa…';

  @override
  String get usdAccountTab => 'Doláre';

  @override
  String activityFromAmount(String amount) {
    return 'z $amount';
  }

  @override
  String get activityUnclaimed => 'Nevyzdvihnuté';

  @override
  String activitySwapLegs(String from, String to) {
    return '$from → $to';
  }

  @override
  String get activityYourWallet => 'Tvoja peňaženka';

  @override
  String get activityReference => 'Referencia';

  @override
  String get activityDepositNetwork => 'Sieť vkladu';

  @override
  String get activityReceiveNetwork => 'Sieť prijatia';

  @override
  String get activityWithdrawalAddress => 'Adresa výberu';

  @override
  String get activityExchangeId => 'ID výmeny';

  @override
  String get activityInvoicePaidByCashApp => 'Faktúra zaplatená cez Cash App';

  @override
  String get activityDeliveredTo => 'Doručené do';

  @override
  String get activityRefundAddress => 'Adresa na vrátenie';

  @override
  String get predictionsCryptoMarkets => 'Krypto trhy';

  @override
  String get activitySettling => 'Vyrovnáva sa';

  @override
  String get activitySettled => 'Vyrovnané';

  @override
  String activityAmountProfit(String amount) {
    return 'Zisk $amount';
  }

  @override
  String activityAmountLoss(String amount) {
    return 'Strata $amount';
  }

  @override
  String get activitySharesLowercase => 'podiely';

  @override
  String get activityTrade => 'Obchod';

  @override
  String get activityOutcome => 'Výsledok';

  @override
  String get activityBacked => 'Predpovedané';

  @override
  String get activityProfit => 'Zisk';

  @override
  String get activityLoss => 'Strata';

  @override
  String get activityValueThen => 'Hodnota vtedy';

  @override
  String get activityChangeSince => 'Zmena odvtedy';

  @override
  String get activityNerdData => 'Technické údaje';

  @override
  String activityInputIndex(String index) {
    return 'Vstup č. $index';
  }

  @override
  String activityOutputIndex(String index) {
    return 'Výstup č. $index';
  }

  @override
  String get activityOnChainDeposit => 'On-chain vklad';

  @override
  String get predictOrderBookUnavailable => 'Kniha príkazov nie je dostupná';

  @override
  String predictTradeYes(String price) {
    return 'Obchodovať Áno $price';
  }

  @override
  String predictTradeNo(String price) {
    return 'Obchodovať Nie $price';
  }

  @override
  String get predictInfoTab => 'Info';

  @override
  String get predictNewsTab => 'Správy';

  @override
  String get predictEndDate => 'Dátum konca';

  @override
  String get predictTbd => 'Neurčené';

  @override
  String get predictPayoutPerShare => '\$1.00 / podiel';

  @override
  String get predictJustNow => 'práve teraz';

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
  String get predictNoCommentsYet => 'Zatiaľ žiadne komentáre';

  @override
  String get predictAnonymousUser => 'Anonym';

  @override
  String get betPlacedJustNow => 'zadané práve teraz';

  @override
  String betPlacedMinutesAgo(int minutes) {
    return 'zadané pred $minutes min';
  }

  @override
  String betPlacedHoursAgo(int hours) {
    return 'zadané pred $hours h';
  }

  @override
  String betPlacedDaysAgo(int days) {
    return 'zadané pred $days d';
  }

  @override
  String get polyChartBought => 'Kúpené';

  @override
  String polyChartChangePast(String change, String span) {
    return '$change za $span';
  }

  @override
  String get betTbd => 'Neurčené';

  @override
  String get betClosed => 'Uzavreté';

  @override
  String get betNow => 'Teraz';

  @override
  String get homeNavPredictionsWalletNotReadyYet =>
      'Peňaženka Predpovedí ešte nie je pripravená. Skús to o chvíľu znova.';

  @override
  String get homeNavPredictionsBalance => 'Zostatok Predpovedí';

  @override
  String get homeNavMasterFingerprint => 'Hlavný odtlačok';

  @override
  String get homeNavPasteYourHardwareWalletFingerprint =>
      'Vlož 8-znakový odtlačok hardvérovej peňaženky. Nájdeš ho v nastaveniach zariadenia alebo v menu identity.';

  @override
  String get homeNavDerivationPath => 'Derivačná cesta';

  @override
  String get homeNavEnter8HexCharacters => 'Zadaj 8 hexadecimálnych znakov';

  @override
  String get homeNavMustBeExactly8HexCharacters =>
      'Musí to byť presne 8 hexadecimálnych znakov (0-9, a-f)';

  @override
  String get homeNavBankAccount => 'Bankový účet';

  @override
  String get homeNavPredictionsUnavailableHere =>
      'Predpovede tu nie sú dostupné';

  @override
  String get hwScanningForDevices => 'Hľadajú sa zariadenia...';

  @override
  String get hwNoDevicesFound => 'Nenašli sa žiadne zariadenia';

  @override
  String hwDevicesFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nájdených $count zariadení',
      few: 'Nájdené $count zariadenia',
      one: 'Nájdené 1 zariadenie',
    );
    return '$_temp0';
  }

  @override
  String hwLookingForDevices(String brand) {
    return 'Hľadajú sa zariadenia $brand...';
  }

  @override
  String hwNoBrandDevicesFound(String brand) {
    return 'Nenašli sa žiadne zariadenia $brand';
  }

  @override
  String get hwMakeSureJadeOn =>
      'Skontroluj, či je Jade zapnutý a má zapnutý Bluetooth.';

  @override
  String get hwMakeSureLedgerUnlocked =>
      'Skontroluj, či je Ledger odomknutý a má zapnutý Bluetooth.';

  @override
  String get hwJadeDevice => 'Zariadenie Jade';

  @override
  String get hwLedgerDevice => 'Zariadenie Ledger';

  @override
  String get hwUsb => 'USB';

  @override
  String get qrModeAnimated => 'Animovaný';

  @override
  String get qrModeStatic => 'Statický';

  @override
  String get qrSingleCode => 'Jeden QR kód';

  @override
  String qrDensityBytes(int bytes) {
    return 'Hustota: $bytes bajtov';
  }

  @override
  String qrFrameCount(int count) {
    return 'QR kódy: $count';
  }

  @override
  String get milestones => 'Míľniky';

  @override
  String get milestoneFirstSatTitle => 'Tvoj prvý sat';

  @override
  String get milestoneFirstSatSubtitle => 'Prišiel ti prvý bitcoin.';

  @override
  String get milestoneHundredKSatsTitle => '100k sats';

  @override
  String get milestoneHundredKSatsSubtitle =>
      'Tvoj zostatok prekročil 100 000 sats.';

  @override
  String get milestoneOneMSatsTitle => '1M sats';

  @override
  String get milestoneOneMSatsSubtitle =>
      'Tvoj zostatok prekročil 1 000 000 sats.';

  @override
  String get milestoneFirstLightningTitle => 'Prvá Lightning platba';

  @override
  String get milestoneFirstLightningSubtitle =>
      'Prvá platba cez Lightning je za tebou.';

  @override
  String get milestoneFirstSavingsDepositTitle => 'Prvý vklad do sporenia';

  @override
  String get milestoneFirstSavingsDepositSubtitle =>
      'Prvý vklad do sporenia je za tebou.';

  @override
  String get milestoneFirstPredictionTitle => 'Prvá predpoveď';

  @override
  String get milestoneFirstPredictionSubtitle => 'Prvá predpoveď je za tebou.';

  @override
  String get milestoneFirstWinTitle => 'Prvá vyhraná predpoveď';

  @override
  String get milestoneFirstWinSubtitle =>
      'Tvoja prvá predpoveď vyplatila výhru.';

  @override
  String get accountYourCode => 'Tvoj kód';

  @override
  String get revealYourRecoveryPhrase => 'Zobraziť frázu na obnovenie';

  @override
  String get recoveryPhraseTitle => 'Fráza na obnovenie';

  @override
  String get writeTheseDown => 'Zapíš si ich';

  @override
  String wordsInOrderWarning(int count) {
    return '$count slov v poradí. Kto ich má, ovláda tvoju peňaženku.';
  }

  @override
  String get iHaveWrittenDownMyRecoveryPhrase =>
      'Frázu na obnovenie mám zapísanú.';

  @override
  String get selectWallet => 'Vybrať peňaženku';

  @override
  String get couldNotLoadRecoveryPhrase =>
      'Frázu na obnovenie sa nepodarilo načítať.';

  @override
  String get settingsSupportAndFeedback => 'Podpora a spätná väzba';

  @override
  String get settingsRateTheApp => 'Ohodnotiť aplikáciu';

  @override
  String get settingsLeaveAReview => 'Napísať recenziu';

  @override
  String get getHelpFromKuteTeam => 'Získaj pomoc od tímu Kute';

  @override
  String get settingsUnlockWithFaceIdOrTouchId =>
      'Odomykať cez Face ID alebo Touch ID';

  @override
  String get settingsShareUsageAnalytics => 'Zdieľať analytiku používania';

  @override
  String get settingsShareUsageAnalyticsSubtitle =>
      'Pomôž zlepšiť Kute údajmi o tom, ako aplikáciu používaš';

  @override
  String get settingsPickLightOrDarkBelow => 'Nižšie vyber svetlý alebo tmavý';

  @override
  String get settingsReferralProgram => 'Odporúčací program';

  @override
  String get hubReferrals => 'Odporúčania';

  @override
  String get hubReferralsSubtitle => 'Pozvi kamarátov';

  @override
  String get hubSupportSubtitle => 'Získaj pomoc';

  @override
  String get hubSettingsSubtitle => 'Zabezpečenie a ďalšie';

  @override
  String get settingsEarnAShareOfFees =>
      'Získaj podiel z toho, čo Kute zarobí na tvojich kamarátoch';

  @override
  String get settingsExportTransactions => 'Exportovať transakcie';

  @override
  String get settingsGeneratingReport => 'Vytvára sa prehľad';

  @override
  String get settingsDone => 'Hotovo';

  @override
  String get autoLock => 'Automatické zamknutie';

  @override
  String get autoLockImmediately => 'Okamžite';

  @override
  String get autoLockAfterOneMinute => 'Po 1 minúte';

  @override
  String get autoLockAfterFiveMinutes => 'Po 5 minútach';

  @override
  String get changePinEnterCurrent => 'Zadaj aktuálny PIN';

  @override
  String get changePinCreateNew => 'Vytvor 6-miestny PIN';

  @override
  String get changePinConfirmNew => 'Potvrď 6-miestny PIN';

  @override
  String get settingsCustomElectrumNode => 'Vlastný Bitcoin server';

  @override
  String get maximumClaimFee => 'Maximálny poplatok za vyzdvihnutie';

  @override
  String get maximumClaimFeeExplanation =>
      'Nastav, koľko najviac v sats môže toto vyzdvihnutie stáť. Je to limit poplatku, nie rýchlosť potvrdenia. Ak bude potrebný poplatok vyšší, vyzdvihnutie sa zastaví.';

  @override
  String get depositActionWalletChanged =>
      'Peňaženka sa zmenila. Znova otvor vklad a pokračuj.';

  @override
  String get depositActionBusy => 'Pri tomto vklade už prebieha akcia.';

  @override
  String get depositActionWalletUnavailable =>
      'Peňaženka nie je pripravená. Odomkni aplikáciu, chvíľu počkaj a skús to znova.';

  @override
  String get depositActionInvalidDeposit =>
      'Tento vklad sa nepodarilo prečítať. Obnov a skús to znova.';

  @override
  String get depositActionImmature => 'Tento vklad ešte čaká na potvrdenia.';

  @override
  String get depositActionRefundInProgress =>
      'Pri tomto vklade už prebieha vrátenie.';

  @override
  String get depositActionInvalidFee =>
      'Maximálny poplatok za vyzdvihnutie musí byť vyšší ako nula a nižší ako vklad.';

  @override
  String get depositAlreadyReceived =>
      'Tento vklad už bol prijatý. Aktualizuje sa zostatok.';

  @override
  String get depositNoLongerPending =>
      'Tento vklad už nečaká. Obnovuje sa jeho stav.';

  @override
  String claimFeeLastQuote(String sats) {
    return 'Navrhnuté podľa poslednej ponuky $sats sats s malou rezervou.';
  }

  @override
  String claimFeeQuoteExceedsDeposit(String sats) {
    return 'Posledná ponuka na vyzdvihnutie bola $sats sats, čo by minulo celý vklad. Môžeš počkať na nižšie poplatky alebo ho vrátiť.';
  }

  @override
  String get depositClaimStatusUnknown =>
      'Vyzdvihnutie možno bolo odoslané. Overuje sa stav vkladu.';

  @override
  String get confirmationBitcoinSent => 'Bitcoin odoslaný';

  @override
  String confirmationSentToRecipient(String recipient) {
    return 'Pre $recipient';
  }

  @override
  String get confirmationWalletBackedUp => 'Peňaženka zálohovaná';

  @override
  String get confirmationPinUpdated => 'PIN aktualizovaný';

  @override
  String get confirmationWalletRecovered => 'Peňaženka obnovená';

  @override
  String confirmationSentToWallet(String walletName) {
    return 'Odoslané do peňaženky $walletName';
  }

  @override
  String confirmationMovedToWallet(String walletName) {
    return 'Presunuté do $walletName';
  }

  @override
  String confirmationSwappedToWallet(String walletName) {
    return 'Vymenené za $walletName';
  }

  @override
  String get confirmationOrderFilled => 'Príkaz vyplnený';

  @override
  String get confirmationWinningsClaimed => 'Výhra vyzdvihnutá';

  @override
  String get guardQuoteRejected =>
      'Tento prevod sa nepodarilo overiť, takže sa nič neodoslalo. Skús to znova.';

  @override
  String get guardAmountTooSmall =>
      'Pri tomto prevode by sa na poplatkoch stratilo príliš veľa, takže sa nič neodoslalo. Skús vyššiu sumu.';

  @override
  String get guardQuoteExpired =>
      'Táto cena vypršala. Skontroluj aktualizovanú sumu a potvrď znova.';

  @override
  String get guardDepositTermsRejected =>
      'Vklady do Investovania teraz nie sú dostupné. Nič sa neodoslalo.';

  @override
  String get guardWithdrawDestinationRejected =>
      'Túto adresu výberu sa nepodarilo overiť, takže sa nič nevybralo.';

  @override
  String get investingAccountNotReady =>
      'Tvoj účet Investovania ešte nie je pripravený. Raz otvor Investovanie a skús to znova.';

  @override
  String get invalidRecipientNothingSent =>
      'Neplatná adresa príjemcu. Nič sa neodoslalo.';

  @override
  String get walletSessionUnavailable =>
      'Tvoju peňaženku sa teraz nepodarilo overiť, takže sa nič neodoslalo. Skús to o chvíľu znova.';

  @override
  String get ledgerErrorLocked =>
      'Tvoj Ledger je zamknutý. Odomkni ho a skús to znova.';

  @override
  String ledgerErrorOpenApp(String app) {
    return 'Otvor na Ledgeri aplikáciu $app a skús to znova.';
  }

  @override
  String ledgerErrorInstallApp(String app) {
    return 'Nainštaluj na Ledger aplikáciu $app cez Ledger Live.';
  }

  @override
  String ledgerErrorUpdateApp(String app) {
    return 'Aktualizuj na Ledgeri aplikáciu $app cez Ledger Live.';
  }

  @override
  String get ledgerErrorRejected =>
      'Požiadavka bola na Ledgeri odmietnutá. Nič sa neodoslalo.';

  @override
  String get ledgerErrorDataRejected =>
      'Tvoj Ledger tieto údaje odmietol. Skontroluj typ adresy peňaženky alebo nastavenia aplikácie na Ledgeri.';

  @override
  String get ledgerErrorPayloadTooLarge =>
      'Táto požiadavka je pre tvoj Ledger príliš veľká.';

  @override
  String get ledgerErrorDisconnected =>
      'Ledger sa odpojil pred schválením. Nič sa neodoslalo.';

  @override
  String get ledgerErrorWrongDevice => 'Tento Ledger nezodpovedá tomuto účtu.';

  @override
  String get ledgerErrorWrongSigner =>
      'Podpis z Ledgera nezodpovedá tomuto účtu. Nič sa neodoslalo.';

  @override
  String get ledgerErrorTimeout => 'Ledger neodpovedal včas. Skús to znova.';

  @override
  String get ledgerErrorBusy =>
      'Ledger ešte spracúva inú požiadavku. Najprv ju dokonči.';

  @override
  String get ledgerErrorPermission =>
      'Na pripojenie Ledgera povoľ pre Kute prístup k Bluetooth v Nastaveniach.';

  @override
  String get ledgerErrorUnknown =>
      'S Ledgerom sa niečo pokazilo. Skús to znova.';

  @override
  String ledgerErrorUnknownCode(String code) {
    return 'S Ledgerom sa niečo pokazilo (kód $code). Skús to znova.';
  }

  @override
  String get ledgerTransportLabel => 'Pripojiť cez';

  @override
  String get ledgerMakeSureUnlockedUsb =>
      'Skontroluj, či je Ledger odomknutý a pripojený USB káblom.';

  @override
  String get ledgerVenueIconsLabel => 'Funguje s Hyperliquid a Polymarket';

  @override
  String get ledgerConnectTitle => 'Pripojiť Ledger';

  @override
  String get ledgerTabBitcoin => 'Bitcoin';

  @override
  String get ledgerTabInvesting => 'Investovanie';

  @override
  String get ledgerTabInvestingSemantics => 'Investovanie, Hyperliquid';

  @override
  String get ledgerTabPredictions => 'Predpovede';

  @override
  String get ledgerTabPredictionsSemantics => 'Predpovede, Polymarket';

  @override
  String get ledgerEnableInvestingTitle =>
      'Používať tento Ledger na investovanie';

  @override
  String get ledgerPartialLoad => 'Niektoré zostatky sa nenačítali';

  @override
  String get ledgerRetry => 'Skúsiť znova';

  @override
  String get ledgerBalanceUnavailable => 'Nedostupné';

  @override
  String get ledgerInvestCta => 'Pripoj Ledger a investuj';

  @override
  String get ledgerSetupTurnOnCta => 'Zapnúť investovanie';

  @override
  String get ledgerSetupTurnedOnTitle => 'Investovanie zapnuté';

  @override
  String get ledgerSetupBodyPlain =>
      'Tvoj Ledger môže držať aj účty Investovania a Predpovedí. Raz to potvrď na zariadení. Potom každá investícia a predpoveď potrebuje tvoje schválenie na ňom.';

  @override
  String get ledgerSetupStepCheck => 'Skontrolovať tento Ledger';

  @override
  String get ledgerSetupStepConfirm => 'Potvrdiť na Ledgeri';

  @override
  String get ledgerEnableInvestingBodyPlain =>
      'Raz potvrď na Ledgeri a uvidíš tu Investovanie a Predpovede. Každá akcia aj tak potrebuje tvoje schválenie na zariadení.';

  @override
  String get ledgerTurnOnInvestingFirst =>
      'Najprv pre tento Ledger zapni investovanie.';

  @override
  String get ledgerTransferSubtitlePlain =>
      'Presúvaj peniaze medzi hotovosťou a investičným zostatkom.';

  @override
  String get ledgerTransferToInvesting => 'Na investičný zostatok';

  @override
  String get ledgerTransferToCash => 'Do hotovosti';

  @override
  String get ledgerHlCash => 'Hotovosť';

  @override
  String get ledgerHlInvestingBalance => 'Investičný zostatok';

  @override
  String get ledgerActivityMergedShares => 'Zlúčené podiely';

  @override
  String get ledgerActivitySplitShares => 'Rozdelené podiely';

  @override
  String get ledgerFeeFree => 'Zadarmo';

  @override
  String get ledgerFeeRelayerNote =>
      'Sieťový poplatok Polygon platí relayer Kute. Z tejto sumy sa nič nestrháva.';

  @override
  String get ledgerHowThisWorks => 'Ako to funguje';

  @override
  String get ledgerFundIntroLine =>
      'Na Ledgeri schváliš dvakrát. Prostriedky budú pripravené po potvrdení siete, zvyčajne do hodiny.';

  @override
  String get ledgerPmFundIntroLine =>
      'Na Ledgeri teraz schváliš dvakrát a ešte raz, keď bitcoin dorazí.';

  @override
  String get ledgerWithdrawIntroLine =>
      'Na Ledgeri potvrdíš adresu na prijatie a výber. Bitcoin dorazí po potvrdení siete.';

  @override
  String get ledgerWithdrawExplainSteps =>
      'Na Ledgeri potvrď svoju Bitcoin adresu na prijatie a výber. Presun peňazí z investičného zostatku môže vyžadovať ešte jedno potvrdenie.';

  @override
  String get ledgerFundArrivalPlain =>
      'Bitcoin dorazí na Ledger po potvrdení siete.';

  @override
  String get ledgerFundExplainCashSeparate =>
      'Peniaze prídu ako hotovosť na tvoj účet Investovania. Presun na investičný zostatok je samostatný krok.';

  @override
  String get ledgerArrivesAfterNetwork => 'Dorazí po potvrdení siete.';

  @override
  String get ledgerSubmitPendingPlain => 'Odoslané. Ešte to overujeme.';

  @override
  String get ledgerFundReviewProvider => 'Poskytovateľ';

  @override
  String get ledgerPmFundGasTitlePlain => 'Sieťové poplatky sú pokryté';

  @override
  String get ledgerPmFundGasBodyPlain =>
      'Sieťový poplatok za tento krok platí Kute. Poplatok za konverziu uvidíš v ponuke pred schválením.';

  @override
  String get ledgerPmFundSheetGasPlain =>
      'Sieťový poplatok za tento krok platí Kute.';

  @override
  String get ledgerPmWithdrawArrivalBodyPlain =>
      'Bitcoin dorazí po potvrdení siete. Môže to trvať až hodinu.';

  @override
  String get ledgerWithdrawSentPlain => 'Odoslané. Dorazí po potvrdení siete.';

  @override
  String ledgerFailureCodeDetail(String code) {
    return 'Kód Ledgera $code';
  }

  @override
  String get ledgerAdvancedTitle => 'Rozšírené';

  @override
  String get ledgerActivityEmpty => 'Zatiaľ žiadna aktivita';

  @override
  String get ledgerSetupStepSave => 'Uložiť účet';

  @override
  String get ledgerSetupCompareAddress =>
      'Porovnaj túto adresu s adresou na obrazovke Ledgera. Na zariadení schváľ, len ak sa zhodujú.';

  @override
  String get ledgerSetupWhyBothApps =>
      'Kontroly Bitcoinu pred a po potvrdzujú, že oba účty drží ten istý Ledger s tou istou passphrase.';

  @override
  String get ledgerFundBalanceLabel => 'Zostatok';

  @override
  String get ledgerPositionsTitle => 'Pozície';

  @override
  String get ledgerInvestingEmpty => 'Zatiaľ žiadne investície';

  @override
  String get ledgerSideBuy => 'Kúpa';

  @override
  String get ledgerSideSell => 'Predaj';

  @override
  String ledgerOrderSummary(String side, String size, String price) {
    return '$side $size za $price';
  }

  @override
  String get ledgerClaimCta => 'Pripoj Ledger a vyzdvihni';

  @override
  String get ledgerSellCta => 'Pripoj Ledger a predaj';

  @override
  String get ledgerPmLegacyReadOnly =>
      'Tento účet Predpovedí Kute zatiaľ nepodporuje. Vidíš ho tu, ale nemôžeš s ním nič robiť.';

  @override
  String get ledgerPmClaimable => 'Pripravené na vyzdvihnutie';

  @override
  String get polyAwaitingResult => 'Skončené · Výsledok o pár minút';

  @override
  String get polyAwaitingWon => 'Výhra';

  @override
  String get polyAwaitingLost => 'Skončené · Prehra';

  @override
  String get polyAwaitingResultSoon => 'Skončené · Čaká sa na výsledok';

  @override
  String get polyAwaitingWonSoon => 'Výhra';

  @override
  String polyAwaitingResultInMinutes(int minutes) {
    return 'Skončené · Výsledok asi o $minutes min';
  }

  @override
  String polyAwaitingResultInHours(int hours) {
    return 'Skončené · Výsledok asi o $hours h';
  }

  @override
  String get polyAwaitingResultUnderMinute =>
      'Skončené · Výsledok o menej ako minútu';

  @override
  String polyAwaitingWonInMinutes(int minutes) {
    return 'Výhra · Na vyzdvihnutie asi o $minutes min';
  }

  @override
  String polyAwaitingWonInHours(int hours) {
    return 'Výhra · Na vyzdvihnutie asi o $hours h';
  }

  @override
  String get polyAwaitingWonUnderMinute =>
      'Výhra · Na vyzdvihnutie o menej ako minútu';

  @override
  String get ledgerSetupTitle => 'Investuj s Ledgerom';

  @override
  String get ledgerSetupTryAgainCta => 'Skúsiť znova';

  @override
  String get ledgerSetupBitcoinOnlyCta => 'Ponechať len Bitcoin';

  @override
  String get ledgerSetupStepConnecting => 'Pripája sa k Ledgeru';

  @override
  String get ledgerSetupStepOpenBitcoinApp =>
      'Otvor na Ledgeri aplikáciu Bitcoin';

  @override
  String get ledgerSetupStepCheckingAccount => 'Kontroluje sa účet';

  @override
  String get ledgerSetupStepOpenEthereumApp =>
      'Otvor na Ledgeri aplikáciu Ethereum';

  @override
  String get ledgerSetupStepApproveAddress =>
      'Skontroluj adresu na Ledgeri a schváľ';

  @override
  String get ledgerSetupStepSaving => 'Ukladá sa';

  @override
  String get ledgerAppAuthReason => 'Potvrď, že si to ty, a schváľ Ledgerom';

  @override
  String get ledgerApprovalConnectTitle => 'Pripoj Ledger';

  @override
  String get ledgerApprovalConnectBody =>
      'Vyber, ako sa Ledger pripojí k tomuto telefónu.';

  @override
  String get ledgerApprovalBluetooth => 'Bluetooth';

  @override
  String get ledgerApprovalUsb => 'USB kábel';

  @override
  String get ledgerApprovalScanningTitle => 'Hľadá sa tvoj Ledger';

  @override
  String get ledgerApprovalScanningBody =>
      'Zapni Ledger, odomkni ho a drž ho blízko telefónu.';

  @override
  String get ledgerApprovalNoDevices => 'Zatiaľ sa nenašiel žiadny Ledger';

  @override
  String get ledgerApprovalScanAgain => 'Hľadať znova';

  @override
  String get ledgerApprovalConnectingTitle => 'Pripája sa';

  @override
  String get ledgerApprovalConnectingBody =>
      'Nechaj Ledger odomknutý a nablízku.';

  @override
  String get ledgerUnlockStep => 'Odomkni Ledger';

  @override
  String get ledgerUnlockStepBody =>
      'Zadaj PIN na Ledgeri a potom ťukni na Skúsiť znova.';

  @override
  String get ledgerOpenAppStep => 'Otvor na Ledgeri aplikáciu Ethereum';

  @override
  String get ledgerOpenAppStepBody =>
      'Ak sa Ledger opýta na otvorenie aplikácie, potvrď to.';

  @override
  String get ledgerOpenAppRetryBody =>
      'Otvor na Ledgeri aplikáciu Ethereum a potom ťukni na Skúsiť znova.';

  @override
  String get ledgerInstallAppStep =>
      'Nainštaluj na Ledger aplikáciu Ethereum cez Ledger Live';

  @override
  String get ledgerUpdateAppStep =>
      'Aktualizuj na Ledgeri aplikáciu Ethereum cez Ledger Live';

  @override
  String get ledgerAppStoreRetryBody =>
      'Keď to bude hotové, ťukni na Skúsiť znova.';

  @override
  String get ledgerCheckingAccountStep => 'Kontroluje sa účet';

  @override
  String get ledgerCheckingAccountBody =>
      'Overuje sa, či tento Ledger zodpovedá tomuto účtu.';

  @override
  String get ledgerReviewTitle => 'Kontrola';

  @override
  String get ledgerReviewBody =>
      'Skontroluj údaje. Kým neschváliš na Ledgeri, nič sa nestane.';

  @override
  String get ledgerReadableNote =>
      'Tvoj Ledger ukazuje tieto údaje. Pred schválením skontroluj, či sa zhodujú.';

  @override
  String get ledgerOpaqueNote =>
      'Tvoj Ledger ukazuje kód, nie údaje. Pred schválením skontroluj údaje tu.';

  @override
  String get ledgerApproveStep => 'Schváľ na Ledgeri';

  @override
  String get ledgerApproveStepBody =>
      'Skontroluj požiadavku na Ledgeri a schváľ ju tam.';

  @override
  String get ledgerSubmittingStep => 'Odosiela sa';

  @override
  String get ledgerSubmittingBody =>
      'Ledger schválil. Požiadavka sa teraz odosiela.';

  @override
  String get ledgerPendingStatus => 'Odoslané. Čaká sa na potvrdenie.';

  @override
  String get ledgerPendingBody =>
      'Toto môžeš zavrieť. Stále to kontrolujeme a nikdy to neodošleme dvakrát.';

  @override
  String get ledgerCheckStatus => 'Skontrolovať stav';

  @override
  String get ledgerApprovalFailedTitle => 'Nedokončené';

  @override
  String get ledgerApproveAgain => 'Schváliť znova';

  @override
  String get ledgerApprovalClose => 'Zavrieť';

  @override
  String get ledgerRejectedAfterSignature =>
      'Požiadavka bola na Ledgeri odmietnutá. Pred ďalším pokusom skontroluj aktivitu.';

  @override
  String get ledgerDisconnectedAfterSignature =>
      'Ledger sa po schválení odpojil. Pred ďalším pokusom skontroluj aktivitu.';

  @override
  String get ledgerErrorCheckActivity =>
      'Po schválení na Ledgeri sa niečo pokazilo. Pred ďalším pokusom skontroluj aktivitu.';

  @override
  String get ledgerErrorAppAuthDeclined => 'Potvrď, že si to ty, a pokračuj.';

  @override
  String get ledgerErrorActionBlocked =>
      'Táto akcia zatiaľ nie je dostupná pre účty Ledger.';

  @override
  String get ledgerErrorGeoBlocked =>
      'Investovanie je obmedzené v regióne, v ktorom sa zdá byť tvoje internetové pripojenie. Ak tam nie si, skontroluj nastavenia VPN.';

  @override
  String get ledgerErrorTradingDisabled =>
      'Investovanie je dočasne nedostupné. Skús to neskôr.';

  @override
  String get ledgerErrorAccountUnsupported =>
      'Tento účet Predpovedí Kute zatiaľ nepodporuje.';

  @override
  String get ledgerErrorDetailsChanged =>
      'Údaje sa zmenili. Pred schválením ich znova skontroluj.';

  @override
  String get ledgerErrorNonceRejected =>
      'Požiadavka vypršala skôr, ako bola prijatá. Schváľ znova a skús to ešte raz.';

  @override
  String get ledgerErrorVenueRejected =>
      'Požiadavka nebola prijatá. Na tvojom účte sa nič nezmenilo.';

  @override
  String get ledgerPriceUnavailable => 'Cena nie je dostupná';

  @override
  String ledgerAvailableAmount(String amount) {
    return 'Dostupné: $amount';
  }

  @override
  String get ledgerSummaryAction => 'Akcia';

  @override
  String get ledgerSummaryAmount => 'Suma';

  @override
  String get ledgerSummaryMarket => 'Trh';

  @override
  String get ledgerSummaryOutcome => 'Výsledok';

  @override
  String get ledgerSummaryShares => 'Podiely';

  @override
  String get ledgerSummaryMinProceeds => 'Dostaneš najmenej';

  @override
  String get ledgerSummaryDestination => 'Cieľ';

  @override
  String get ledgerSummaryFrom => 'Z';

  @override
  String get ledgerSummaryTo => 'Na';

  @override
  String get ledgerSummarySide => 'Strana';

  @override
  String get ledgerSummarySize => 'Veľkosť';

  @override
  String get ledgerSummaryLeverage => 'Páka';

  @override
  String get ledgerSummaryPriceType => 'Cena';

  @override
  String get ledgerSummaryLimitPrice => 'Najhoršia cena';

  @override
  String get ledgerSummaryFeeRate => 'Sadzba poplatku';

  @override
  String get ledgerSummaryBuilder => 'Príjemca poplatku';

  @override
  String get ledgerSellSlippageNote =>
      'Predá sa hneď za najlepšiu dostupnú cenu, najviac 5 % pod aktuálnym bidom.';

  @override
  String get ledgerSellTooSmall => 'Táto suma je na predaj príliš nízka.';

  @override
  String get ledgerSold => 'Predané';

  @override
  String get ledgerClaimTitle => 'Vyzdvihnúť výhru';

  @override
  String get ledgerClaimSubtitle =>
      'Každé vyzdvihnutie sa schvaľuje na Ledgeri.';

  @override
  String get ledgerClaimOneAtATime =>
      'Vyzdvihnutia sa schvaľujú po jednom trhu.';

  @override
  String get ledgerClaimNotReady =>
      'Tento výsledok ešte nie je konečný. Skús to neskôr.';

  @override
  String get ledgerClaimRowSubmitted => 'Odoslané';

  @override
  String get ledgerClaimRowPending => 'Čaká';

  @override
  String get ledgerClaimSubmitted =>
      'Vyzdvihnutie odoslané. Prostriedky dorazia po potvrdení siete.';

  @override
  String get ledgerWithdrawTitle => 'Vybrať do Bitcoinu';

  @override
  String get ledgerWithdrawSubtitle =>
      'Pošle hotovosť z Predpovedí na tvoj Bitcoin účet na Ledgeri.';

  @override
  String get ledgerWithdrawDestination => 'Tvoj Bitcoin účet na Ledgeri';

  @override
  String get ledgerWithdrawCta => 'Pripoj Ledger a vyber';

  @override
  String get ledgerWithdrawUnwrapFirst =>
      'Najprv tieto prostriedky sprístupni na výber. Je to samostatné schválenie na Ledgeri.';

  @override
  String get ledgerWithdrawUnwrapCta => 'Sprístupniť na výber';

  @override
  String get ledgerWithdrawNotEnough =>
      'Na tomto účte nie je dosť hotovosti na túto sumu.';

  @override
  String get ledgerUnwrapSummary => 'Sprístupniť na výber';

  @override
  String get ledgerUnwrapDone => 'Prostriedky sú pripravené na výber';

  @override
  String get ledgerTransferTitle => 'Presunúť prostriedky';

  @override
  String get ledgerMoveCta => 'Pripoj Ledger a presuň';

  @override
  String get ledgerTransferDone => 'Prostriedky presunuté';

  @override
  String get ledgerOpaqueActionsUnavailable =>
      'Investovanie s Ledgerom zatiaľ nie je dostupné. Ledger by namiesto údajov ukázal kód, preto to zatiaľ necháme vypnuté.';

  @override
  String get depositToTrade => 'Vlož a investuj';

  @override
  String get depositToPredict => 'Vlož a predpovedaj';

  @override
  String slipDepositIncoming(String amount) {
    return 'Vklad je na ceste · $amount';
  }

  @override
  String get slipDepositIncomingNote =>
      'Tvoje peniaze sú na ceste. Tlačidlo sa odomkne, keď dorazia.';

  @override
  String get slipOtherOrderPlacingNote =>
      'Tvoj druhý príkaz sa ešte zadáva. Tento môžeš zadať, keď bude hotový.';

  @override
  String get betOtherPredictionPlacingNote =>
      'Tvoja druhá predpoveď sa ešte zadáva. Túto môžeš zadať, keď bude hotová.';

  @override
  String get slipDepositAddMore => 'Pridať viac';

  @override
  String get slipDepositFailedNote =>
      'Tvoj vklad neprešiel. Môžeš vložiť znova.';

  @override
  String get ledgerOrderStepsNote =>
      'Ledger môže chcieť až tri schválenia: jednorazové schválenie poplatku, páku a príkaz.';

  @override
  String get ledgerOrderMarketPrice => 'Trh';

  @override
  String get ledgerOrderTooSmall =>
      'Táto suma je pod minimálnou veľkosťou príkazu.';

  @override
  String get ledgerOrderFilled => 'Vyplnený';

  @override
  String get ledgerOrderPlaced => 'Príkaz zadaný';

  @override
  String get ledgerOrderCancelled => 'Príkaz zrušený';

  @override
  String get ledgerCancelOrderSummary => 'Zrušiť príkaz';

  @override
  String get ledgerCancelOrderCta => 'Pripoj Ledger a zruš';

  @override
  String get ledgerVerifyAddressTitle => 'Skontroluj adresu na Ledgeri';

  @override
  String ledgerVerifyAddressSubtitle(String name) {
    return 'Tvoj bitcoin pôjde na túto adresu v účte $name. Na Ledgeri schváľ, len ak ukazuje tú istú adresu.';
  }

  @override
  String get ledgerVerifyAddressLabel => 'Adresa doručenia';

  @override
  String get ledgerVerifyAddressButton => 'Overiť na Ledgeri';

  @override
  String get ledgerVerifyAddressWaiting =>
      'Pozri sa na Ledger. Schváľ, len ak sa adresa zhoduje.';

  @override
  String get ledgerVerifyAddressMismatch =>
      'Adresa na Ledgeri sa nezhoduje. Nič sa nekúpilo.';

  @override
  String get ledgerVerifyAddressUnavailable =>
      'Tento účet Ledger nevie zobraziť svoju adresu. Nič sa nekúpilo.';

  @override
  String get ledgerCashAppAddressNotVerified =>
      'Na nákup cez Cash App potvrď adresu na Ledgeri.';

  @override
  String get routeUnavailableNothingSent =>
      'Tento prevod teraz nie je dostupný. Nič sa neodoslalo.';

  @override
  String routeAmountTooSmall(String minimum) {
    return 'Minimum pre tento prevod je $minimum.';
  }

  @override
  String routeAmountTooLarge(String maximum) {
    return 'Maximum pre tento prevod je $maximum.';
  }

  @override
  String get routeAmountTooSmallGeneric =>
      'Táto suma je pod minimom pre tento prevod.';

  @override
  String get routeAmountTooLargeGeneric =>
      'Táto suma je nad maximom pre tento prevod.';

  @override
  String get routeAmountLiquidity =>
      'Táto suma je teraz viac, ako trasa zvládne. Skús nižšiu sumu.';

  @override
  String get settlementExpiredNothingSent =>
      'Táto cena vypršala skôr, ako sa niečo odoslalo. Z tvojho účtu nič neodišlo.';

  @override
  String get settlementLedgerExpiredDuringApproval =>
      'Cena vypršala počas schvaľovania na Ledgeri. Nič sa neodoslalo. Skontroluj novú cenu a schváľ znova.';

  @override
  String get settlementRegistering => 'Odoslané. Prevod sa registruje.';

  @override
  String get settlementFundingUnknownBody =>
      'Nepodarilo sa potvrdiť, či tvoj prevod odišiel. Overujeme to a znova ho neodošleme.';

  @override
  String get withdrawalStillSettlingBody =>
      'Tvoj výber bol odoslaný a ešte sa vyrovnáva. Sledujeme ho a znova ho neodošleme.';

  @override
  String get withdrawalEarlierStillSettlingBody =>
      'Predošlý výber sa ešte vyrovnáva, takže sa nič nové neodoslalo. Skús to znova, keď bude hotový.';

  @override
  String get settlementBlockedPending =>
      'Predošlý prevod na tejto trase sa ešte overuje. Skús to znova, keď bude vyriešený.';

  @override
  String get settlementQuoteChangedConfirmAgain =>
      'Cena sa zmenila skôr, ako sa niečo odoslalo. Z tvojho účtu nič neodišlo. Pokračuj opätovným potvrdením.';

  @override
  String get ledgerFundInvestingTitle => 'Pridať Bitcoin do Investovania';

  @override
  String get ledgerFundInvestingSubtitle => 'Z tvojho Ledgera';

  @override
  String ledgerFundExplainConfirmations(int count) {
    return 'Ledger ťa požiada o potvrdenie $count-krát: najprv adresu na vrátenie, potom Bitcoin transakciu.';
  }

  @override
  String get ledgerFundExplainUnavailable =>
      'Prostriedky sa nedajú použiť, kým sieť Bitcoin nepotvrdí transakciu. Môže to trvať hodinu aj viac.';

  @override
  String get ledgerFundAmountLabel => 'Suma na odoslanie';

  @override
  String get ledgerFundConnectCta => 'Pripoj Ledger a investuj';

  @override
  String get ledgerFundApproveCta => 'Schváliť na Ledgeri';

  @override
  String get ledgerFundStepConnect => 'Pripoj Ledger a otvor aplikáciu Bitcoin';

  @override
  String get ledgerFundStepConfirmRefund =>
      'Skontroluj adresu na vrátenie na Ledgeri a schváľ ju';

  @override
  String get ledgerFundStepQuote => 'Zisťuje sa cena';

  @override
  String get ledgerFundStepPrepare => 'Pripravuje sa transakcia';

  @override
  String get ledgerFundStepSign =>
      'Skontroluj sumu a adresu na Ledgeri a schváľ';

  @override
  String get ledgerFundStepBroadcast => 'Odosiela sa do siete Bitcoin';

  @override
  String get ledgerFundReviewRefund => 'Adresa na vrátenie';

  @override
  String get ledgerFundReviewExpires => 'Cena platí ešte';

  @override
  String ledgerFundReviewSecondsLeft(int seconds) {
    return '$seconds s';
  }

  @override
  String get ledgerFundReviewDeviceNote =>
      'Pred schválením skontroluj, či sa adresa a suma na Ledgeri zhodujú s touto obrazovkou.';

  @override
  String get ledgerFundSentMessage => 'Bitcoin odoslaný';

  @override
  String get ledgerFundSentDetail => 'Čaká sa na potvrdenia.';

  @override
  String get ledgerFundInvalidAmount => 'Zadaj platnú sumu.';

  @override
  String get ledgerFundGenericError =>
      'Niečo sa pokazilo. Nič sa neodoslalo. Skús to znova.';

  @override
  String get ledgerFundQuoteFailed =>
      'Cenu sa nepodarilo získať. Nič sa neodoslalo. Skús to znova.';

  @override
  String get ledgerFundBuildFailed =>
      'Túto transakciu sa nepodarilo pripraviť. Nič sa neodoslalo.';

  @override
  String get ledgerFundSignedTxMismatch =>
      'Podpísaná transakcia sa nezhoduje so skontrolovanými údajmi. Nič sa neodoslalo.';

  @override
  String get ledgerFundAddressMismatch =>
      'Adresa na Ledgeri nezodpovedá tomuto účtu. Nič sa neodoslalo.';

  @override
  String get ledgerFundFingerprintMissing =>
      'Pred presunom prostriedkov tento Ledger znova importuj.';

  @override
  String get ledgerFundRouteUnavailable =>
      'Tento prevod teraz nie je dostupný. Nič sa neodoslalo.';

  @override
  String get ledgerFundOutcomeUnknown =>
      'Nepodarilo sa potvrdiť, či sa to odoslalo. Pred ďalším pokusom skontroluj účet Ledger.';

  @override
  String get ledgerWithdrawInvestingTitle => 'Vybrať do Bitcoinu na Ledgeri';

  @override
  String get ledgerWithdrawNotAvailableYet =>
      'Výbery na Ledger zatiaľ nie sú dostupné.';

  @override
  String get ledgerWithdrawAmountLabel => 'Suma na výber';

  @override
  String get ledgerWithdrawBalanceUnavailable =>
      'Zostatok sa nepodarilo načítať.';

  @override
  String get ledgerWithdrawExceedsAvailable =>
      'Je to viac, ako máš k dispozícii.';

  @override
  String get ledgerWithdrawConnectCta => 'Pripoj Ledger a vyber';

  @override
  String get ledgerWithdrawStepConfirmRecipient =>
      'Skontroluj adresu na prijatie na Ledgeri a schváľ ju';

  @override
  String get ledgerWithdrawStepSend => 'Schváľ prevod na Ledgeri';

  @override
  String get ledgerWithdrawReviewSend => 'Vyberáš';

  @override
  String get ledgerWithdrawReviewReceive => 'Dostaneš približne';

  @override
  String get ledgerWithdrawReviewTo => 'Na tvoj Ledger';

  @override
  String get ledgerWithdrawSentMessage => 'Výber odoslaný';

  @override
  String get ledgerPmFundExplainerTitle => 'Pridať bitcoin do Predpovedí';

  @override
  String get ledgerPmFundExplainerSubtitle =>
      'Skôr než začneš, takto to funguje s Ledgerom.';

  @override
  String ledgerPmFundApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count schválení na Ledgeri',
      few: '$count schválenia na Ledgeri',
      one: '1 schválenie na Ledgeri',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmFundApprovalsBody =>
      'Najprv schváliš bitcoinovú transakciu. Keď dorazí, schváliš ešte raz, aby boli prostriedky dostupné.';

  @override
  String get ledgerPmFundConfirmationsTitle => 'Bitcoin potrebuje potvrdenia';

  @override
  String get ledgerPmFundConfirmationsBody =>
      'Tvoj bitcoin dorazí, keď ho sieť potvrdí. Zvyčajne to trvá 10 až 60 minút.';

  @override
  String get ledgerPmFundUnavailableTitle =>
      'Prostriedky sa nedajú použiť hneď';

  @override
  String get ledgerPmFundUnavailableBody =>
      'Kým ich na Ledgeri nesprístupníš, prostriedky sa nedajú použiť na predpovede.';

  @override
  String get ledgerPmDeployConfirmLabel => 'Vytvoriť môj účet Predpovedí';

  @override
  String get ledgerPmDeployConfirmBody =>
      'Tento Ledger ešte nemá účet Predpovedí. Kute vytvorí účet prepojený s tvojím Ledgerom. Netreba žiadne schválenie ani poplatok.';

  @override
  String get ledgerPmDeployConfirmHint =>
      'Pokračuj zaškrtnutím políčka vyššie.';

  @override
  String get ledgerPmExplainerContinue => 'Pokračovať';

  @override
  String get ledgerPmWithdrawExplainerTitle => 'Vybrať na Ledger';

  @override
  String get ledgerPmWithdrawExplainerSubtitle =>
      'Tvoja dostupná hotovosť sa zmení na bitcoin a pošle na adresu Ledgera, ktorú potvrdíš na zariadení.';

  @override
  String get ledgerPmWithdrawUnavailable =>
      'Výbery na Ledger zatiaľ nie sú dostupné.';

  @override
  String get ledgerPmWithdrawPositionsTitle => 'Otvorené predpovede zostávajú';

  @override
  String get ledgerPmWithdrawPositionsBody =>
      'Vybrať sa dá len dostupná hotovosť. Ak chceš zahrnúť predpoveď, najprv ju predaj alebo vyzdvihni.';

  @override
  String ledgerPmWithdrawPositionsOpenBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Máš $count otvorených predpovedí. Nedajú sa vybrať. Najprv ich predaj alebo vyzdvihni.',
      few:
          'Máš $count otvorené predpovede. Nedajú sa vybrať. Najprv ich predaj alebo vyzdvihni.',
      one:
          'Máš 1 otvorenú predpoveď. Nedá sa vybrať. Najprv ju predaj alebo vyzdvihni.',
    );
    return '$_temp0';
  }

  @override
  String ledgerPmWithdrawApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count schválení na Ledgeri',
      few: '$count schválenia na Ledgeri',
      one: '1 schválenie na Ledgeri',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmWithdrawApprovalsBody =>
      'Ak sa časť hotovosti používa na predpovede, najprv schváliš jej uvoľnenie. Potom schváliš prevod.';

  @override
  String get ledgerPmWithdrawOpaqueTitle => 'Tvoj Ledger ukazuje kód';

  @override
  String get ledgerPmWithdrawArrivalTitle => 'Dorazí po potvrdeniach';

  @override
  String get ledgerPmFundSentHeadline => 'Bitcoin odoslaný';

  @override
  String get ledgerPmFundSentDetail => 'Čaká sa na potvrdenia.';

  @override
  String get ledgerPmFundsAvailableHeadline => 'Konverzia odoslaná';

  @override
  String get ledgerPmFundsAvailableDetail =>
      'Prostriedky budú dostupné po potvrdení siete.';

  @override
  String get ledgerPmWithdrawSentHeadline => 'Výber odoslaný';

  @override
  String get ledgerPmWithdrawSentDetail =>
      'Dorazí po potvrdení od Orchestra a siete.';

  @override
  String get ledgerPmFundSheetConfirmations =>
      'Ledger ťa teraz požiada o dve schválenia: adresu na vrátenie a potom bitcoinovú transakciu. Keď bitcoin dorazí, schváliš ešte raz, aby boli prostriedky dostupné.';

  @override
  String get ledgerPmFundSheetUnavailable =>
      'Prostriedky sa nedajú použiť na predpovede, kým sa bitcoin nepotvrdí a ty ich nesprístupníš.';

  @override
  String get ledgerPmFundSheetDeploy =>
      'Najprv sa vytvorí tvoj účet Predpovedí. Netreba žiadne schválenie ani poplatok.';

  @override
  String get ledgerPmFundConnectCta => 'Pripoj Ledger a pokračuj';

  @override
  String get ledgerPmFundStepPlan => 'Kontroluje sa tvoj účet Predpovedí';

  @override
  String get ledgerPmFundStepQuote =>
      'Skontroluj adresu na vrátenie na Ledgeri a schváľ ju. Potom zistíme cenu.';

  @override
  String get ledgerPmFundReviewAccount => 'Účet Predpovedí';

  @override
  String get ledgerPmFundReviewNextStep =>
      'Keď bitcoin dorazí, sprístupni prostriedky v Predpovediach ďalším schválením na Ledgeri.';

  @override
  String get ledgerPmFundErrorAccountUnsupported =>
      'Tento účet Predpovedí nemôže prijať prostriedky z Ledgera. Nič sa neodoslalo.';

  @override
  String get ledgerPmFundErrorDeployNotConfirmed =>
      'Najprv potvrď vytvorenie účtu Predpovedí. Nič sa neodoslalo.';

  @override
  String get ledgerPmFundErrorAccountPending =>
      'Tvoj účet Predpovedí sa ešte vytvára. Skús to o minútu znova. Nič sa neodoslalo.';

  @override
  String get ledgerPmFundErrorAddressNotOwned =>
      'Jedna z adries nezodpovedá tomuto Ledgeru. Nič sa neodoslalo.';

  @override
  String get ledgerPmFundErrorBalanceUnknown =>
      'Účet Predpovedí sa nepodarilo načítať. Nič sa neodoslalo. Skús to znova.';

  @override
  String get ledgerPmMakeAvailableCta => 'Sprístupniť prostriedky';

  @override
  String get ledgerPmMakeAvailableTitle => 'Sprístupniť prostriedky';

  @override
  String get ledgerPmMakeAvailableSubtitle =>
      'Použi prijaté prostriedky na predpovede';

  @override
  String get ledgerPmMakeAvailableTabNote =>
      'Niektoré prostriedky dorazili, ale na predpovede sa zatiaľ nedajú použiť.';

  @override
  String get ledgerPmMakeAvailableBody =>
      'Tvoj bitcoin dorazil na účet Predpovedí. Ešte jeden krok ho zmení na hotovosť, ktorú Predpovede používajú.';

  @override
  String get ledgerPmMakeAvailableApproval =>
      'Ledger ťa požiada o jedno schválenie. Ukazuje kód, nie údaje, preto najprv skontroluj sumu tu.';

  @override
  String get ledgerPmMakeAvailableAmountLabel => 'Suma na sprístupnenie';

  @override
  String get ledgerPmMakeAvailableNothing =>
      'Žiadne prijaté prostriedky nečakajú na sprístupnenie.';

  @override
  String get ledgerPmMakeAvailablePending =>
      'Túto konverziu ešte overujeme. Nemusíš ju schvaľovať znova.';

  @override
  String get settlementOpenLedgerAccount => 'Otvoriť účet Ledger';

  @override
  String get routePausedBody =>
      'Táto akcia je zatiaľ pozastavená. Tvoje zostatky a čakajúce prevody to neovplyvní.';

  @override
  String get stepUpBiometricUnavailable =>
      'Face ID teraz nie je dostupné. Pokračuj zadaním PIN pre Kute.';

  @override
  String get stepUpBiometricUnavailableAndroid =>
      'Odtlačok prsta teraz nie je dostupný. Pokračuj zadaním PIN pre Kute.';

  @override
  String get stepUpBiometricChanged =>
      'Face ID sa v tomto telefóne zmenilo. Pokračuj zadaním PIN pre Kute.';

  @override
  String get stepUpDetailsChanged =>
      'Suma, cena alebo cieľ sa po potvrdení zmenili. Skontroluj údaje a potvrď znova.';

  @override
  String get stepUpReviewAgain => 'Skontrolovať znova';

  @override
  String stepUpReasonSend(String amount) {
    return 'Potvrď odoslanie $amount';
  }

  @override
  String stepUpReasonBet(String amount) {
    return 'Potvrď predpoveď $amount';
  }

  @override
  String get stepUpReasonSell => 'Potvrď predaj pozície';

  @override
  String stepUpReasonOrder(String market) {
    return 'Potvrď príkaz na $market';
  }

  @override
  String stepUpReasonDeposit(String amount) {
    return 'Potvrď vklad $amount';
  }

  @override
  String stepUpReasonWithdraw(String amount) {
    return 'Potvrď výber $amount';
  }

  @override
  String get stepUpReasonRevealSeed => 'Zobraziť frázu na obnovenie';

  @override
  String stepUpReasonSwitchWallet(String name) {
    return 'Prepnúť na $name';
  }

  @override
  String get stepUpReasonRemoveWallet => 'Odstrániť túto peňaženku';

  @override
  String get stepUpReasonBiometrics => 'Zmeniť biometrické odomknutie';

  @override
  String get removeWalletNotBackedUpTitle => 'Táto peňaženka nie je zálohovaná';

  @override
  String get removeWalletNotBackedUpBody =>
      'Ak ju odstrániš bez svojich 12 slov, nezískaš ju späť.';

  @override
  String get removeWalletBackUpFirst => 'Najprv zálohovať';

  @override
  String get removeWalletAnyway => 'Aj tak odstrániť';

  @override
  String get pendingIntentExpired =>
      'Tvoj príkaz vo fronte vypršal. Potvrď ho znova a zadaj ho.';

  @override
  String stepUpReasonBuilderOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Potvrď $count príkazov portfólia',
      few: 'Potvrď $count príkazy portfólia',
      one: 'Potvrď príkaz portfólia',
    );
    return '$_temp0';
  }

  @override
  String get builderLegApprovalExpired =>
      'Tvoje schválenie vypršalo. Zadaj tento príkaz znova.';

  @override
  String get stepUpApprovalExpired =>
      'Tvoje schválenie vypršalo. Pokračuj opätovným potvrdením.';

  @override
  String get feeUiEstimatedFee => 'Odhadovaný poplatok';

  @override
  String get feeUiYouReceiveAtLeast => 'Dostaneš najmenej';

  @override
  String get feeUiShownBeforeYouConfirm => 'Zobrazí sa pred potvrdením';

  @override
  String get feeUiIncludedInTheAmountYouReceive =>
      'Zahrnuté v sume, ktorú dostaneš';

  @override
  String get feeUiEstimateExactFeesShownBeforeYouConfirm =>
      'Odhad. Presné poplatky uvidíš pred potvrdením.';

  @override
  String get feeUiTakenFromTheAmountYouSend =>
      'Strhne sa zo sumy, ktorú posielaš.';

  @override
  String feeUiKuteFeeWithRate(String rate) {
    return 'Poplatok Kute ($rate)';
  }

  @override
  String feeUiFriendDiscountIncluded(String discount) {
    return 'Vrátane tvojej kamarátskej zľavy $discount.';
  }

  @override
  String get feeUiUnavailable => 'Nedostupné';

  @override
  String get feeUiEnterAnAmount => 'Zadaj sumu';

  @override
  String get feeUiCalculating => 'Počíta sa…';

  @override
  String get feeUiUnavailableRetry => 'Nedostupné · Skúsiť znova';

  @override
  String get feeUiTotalUnavailable => 'Súčet nedostupný';

  @override
  String get feeUiExchangeFeeEstimate => 'Odhad poplatku burzy';

  @override
  String get feeUiKuteFee => 'Poplatok Kute';

  @override
  String get feeUiPolymarketFee => 'Poplatok Polymarket';

  @override
  String get feeUiEstimatedProceedsAfterFees =>
      'Odhadovaný výnos po poplatkoch';

  @override
  String get feeUiConversionFeeEstimate => 'Odhad poplatku za konverziu';

  @override
  String get feeUiBridgeWithdrawalFee => 'Poplatok za výber cez bridge';

  @override
  String get feeUiNetworkFee => 'Sieťový poplatok';

  @override
  String get feeUiBitcoinNetworkFee => 'Poplatok siete Bitcoin';

  @override
  String get feeUiShownOnLedgerBeforeSigning =>
      'Zobrazí sa na Ledgeri pred podpisom';

  @override
  String get feeUiCoveredByRelayer => 'Hradí relayer';

  @override
  String get feeUiPaidFee => 'Zaplatený poplatok';

  @override
  String get feeUiFeeRebate => 'Vrátenie poplatku';

  @override
  String get feeUiPaidTradingFee => 'Zaplatený obchodný poplatok';

  @override
  String get feeUiNotReportedInActivity => 'Neuvedené v aktivite';

  @override
  String get feeUiProviderQuote => 'Ponuka poskytovateľa';

  @override
  String get feeUiEntryHistoryUnavailable => 'História vstupu nie je dostupná';

  @override
  String get feeUiEntryCapitalUnavailable => 'Vstupný kapitál nie je dostupný';

  @override
  String get feeUiAvailableAfterSelling => 'Dostupné po predaji';

  @override
  String get feeUiVsHoldingBitcoin => 'oproti držaniu Bitcoinu';

  @override
  String get feeUiPositionVsHoldingBitcoin => 'Pozícia oproti držaniu Bitcoinu';

  @override
  String get feeUiEstimatedDailyBitcoinPricesBeforeFees =>
      'Odhad · denné ceny Bitcoinu · pred poplatkami';

  @override
  String get feeUiCurrentPositionDailyEntryBitcoinPricesBeforeFees =>
      'Aktuálna pozícia · denné vstupné ceny Bitcoinu · pred poplatkami';

  @override
  String get feeUiAheadOfHoldingBitcoin => 'Lepšie ako držanie Bitcoinu.';

  @override
  String get feeUiBehindHoldingBitcoin => 'Horšie ako držanie Bitcoinu.';

  @override
  String get feeUiIncludedInTheConversionNetworkFeesAndExchangeRateSpreadMayAlsoApply =>
      'Zahrnuté v konverzii. Môžu sa uplatniť aj sieťové poplatky a kurzové rozpätie.';

  @override
  String get feeUiIfFilledAsATakerMakerFeesMayBeLower =>
      'Pri vyplnení ako taker. Poplatky pre maker môžu byť nižšie.';

  @override
  String get feeUiFinalFeeDependsOnTheFillPrice =>
      'Konečný poplatok závisí od ceny vyplnenia.';

  @override
  String get feeUiOnFilledTradeValueFinalFeesMayVaryRebatesAreNotDeducted =>
      'Z hodnoty vyplneného obchodu. Konečné poplatky sa môžu líšiť. Vrátenia poplatkov sa neodpočítavajú.';

  @override
  String get feeUiVenueFeeVariesByMarketKuteFeeShownBelow =>
      'Poplatok platformy sa líši podľa trhu. Poplatok Kute je uvedený nižšie.';

  @override
  String get feeUiIncludesAnyKuteBuilderFee =>
      'Vrátane prípadného poplatku Kute.';

  @override
  String get feeUiTransferFee => 'Poplatok za prevod';

  @override
  String get feeUiNotQuotedByVenue => 'Platforma ho neuvádza';

  @override
  String get coinLabelHint => 'Pomenuj to';

  @override
  String get coinBlockHeight => 'Výška bloku';

  @override
  String get coinsEmptyHint =>
      'Mince sa tu zobrazia, keď sa peňaženka zosynchronizuje.';

  @override
  String get coinLabelsLocal =>
      'Štítky zostávajú v tomto zariadení. Fráza na obnovenie ich neobnoví.';

  @override
  String get coinLabelInheritedHint =>
      'Nechaj prázdne a použije sa štítok transakcie.';

  @override
  String get coinLabelSaveFailed =>
      'Štítok sa nepodarilo uložiť. Skús to znova.';

  @override
  String get coinAddTransactionLabel => 'Označiť transakciu';

  @override
  String get coinTransactionLabel => 'Štítok transakcie';

  @override
  String get coinDetails => 'Detaily mince';

  @override
  String get coinAddLabel => 'Označiť mincu';

  @override
  String get coinLabel => 'Štítok mince';

  @override
  String get coinOutput => 'Výstup';

  @override
  String get coinSelection => 'Výber mincí';

  @override
  String get coinSelectionAutomatic => 'Automaticky';

  @override
  String get coinSelectionHelp =>
      'Vyber mince na minutie. Ak nevyberieš žiadnu, výber bude automatický.';

  @override
  String get coinSelectionInsufficient =>
      'Vybrané mince musia pokryť platbu aj sieťový poplatok.';

  @override
  String get feeUiAddFundsToContinue => 'Pokračuj pridaním prostriedkov';

  @override
  String get feeUiPriceUnavailable => 'Cena nie je dostupná';

  @override
  String get feeUiEstimateUnavailable => 'Odhad nie je dostupný';

  @override
  String get feeUiVariesByMarket => 'Líši sa podľa trhu';

  @override
  String get feeUiAvailableAfterAccountSetup => 'Dostupné po nastavení účtu';

  @override
  String get feeUiChooseALargerAmount => 'Vyber vyššiu sumu';

  @override
  String get feeUiShownInCashApp => 'Zobrazí sa v Cash App';

  @override
  String get feeUiInsufficientBalance => 'Nedostatočný zostatok';

  @override
  String get feeUiUpdatingBalance => 'Aktualizuje sa zostatok';

  @override
  String get feeUiBalanceUnavailable => 'Zostatok nie je dostupný';

  @override
  String get walletImportedConfirmation => 'Peňaženka importovaná';

  @override
  String get errorCopyGeneric => 'Niečo sa pokazilo. Skús to znova.';

  @override
  String get errorCopyOffline =>
      'Zdá sa, že si offline. Skontroluj pripojenie a skús to znova.';

  @override
  String get errorCopyTimeout => 'Trvalo to príliš dlho. Skús to znova.';

  @override
  String get errorCopyLocked => 'Najprv odomkni Kute a potom to skús znova.';

  @override
  String get errorCopyBusy =>
      'Peňaženka sa ešte synchronizuje. Skús to o chvíľu znova.';

  @override
  String get errorCopyInsufficientFunds =>
      'Prostriedky nestačia na túto sumu a sieťový poplatok.';

  @override
  String get errorCopyInvalidInput =>
      'Skontroluj zadané údaje a skús to znova.';

  @override
  String get sendAmountUnitTitle => 'Suma v';

  @override
  String get sendAmountUnitSubtitle =>
      'Vyber jednotku, v ktorej chceš zadávať sumu.';

  @override
  String get sendUnitSats => 'Bitcoin v sats';

  @override
  String get sendUnitBtc => 'Bitcoin';

  @override
  String get currencyNameUsd => 'Americký dolár';

  @override
  String get currencyNameEur => 'Euro';

  @override
  String get currencyNameBrl => 'Brazílsky real';

  @override
  String get currencyNameGbp => 'Britská libra';

  @override
  String get currencyNameChf => 'Švajčiarsky frank';

  @override
  String get chartToolTrendLine => 'Trendová čiara';

  @override
  String get chartToolLevel => 'Horizontálna úroveň';

  @override
  String get chartToolRay => 'Polpriamka';

  @override
  String get chartToolRectangle => 'Obdĺžnik';

  @override
  String get chartToolFibonacci => 'Fibonacciho retracement';

  @override
  String get chartToolText => 'Textová poznámka';

  @override
  String get chartToolHorizontalRay => 'Horizontálna polpriamka';

  @override
  String get chartToolVerticalLine => 'Vertikálna čiara';

  @override
  String get chartToolExtendedLine => 'Predĺžená čiara';

  @override
  String get chartToolParallelChannel => 'Paralelný kanál';

  @override
  String get chartToolLongPosition => 'Long pozícia';

  @override
  String get chartToolShortPosition => 'Short pozícia';

  @override
  String get chartToolPriceRange => 'Cenové rozpätie';

  @override
  String get chartToolDateRange => 'Časové rozpätie';

  @override
  String get chartToolDateAndPriceRange => 'Časové a cenové rozpätie';

  @override
  String get chartToolsButton => 'Nástroje';

  @override
  String get chartStyleTitle => 'Štýl grafu';

  @override
  String get hlAdvancedChart => 'Pokročilý graf';

  @override
  String get optionAdvancedChartSub => 'Kreslenie a indikátory';

  @override
  String get optionAboutMarketSub => 'Štatistiky a kniha príkazov';

  @override
  String get optionAddMarginSub => 'Ďalej od likvidácie';

  @override
  String get optionPositionDetailsSub => 'Veľkosť, vstup a funding';

  @override
  String optionEndsOn(String date) {
    return 'Končí $date';
  }

  @override
  String optionEndedOn(String date) {
    return 'Skončilo $date';
  }

  @override
  String get optionHowItResolves => 'Ako sa vyhodnotí';

  @override
  String get optionViewMarketSub => 'Graf a šance';

  @override
  String get optionPredictionDetailsSub => 'Podiely a zaplatená cena';

  @override
  String get optionProtectSellSub => 'Predaj za svoju cenu';

  @override
  String get chartStyleCandles => 'Sviečky';

  @override
  String get chartStyleHollow => 'Duté sviečky';

  @override
  String get chartStyleBars => 'Stĺpce';

  @override
  String get chartStyleHeikinAshi => 'Heikin Ashi';

  @override
  String get chartStyleLine => 'Čiara';

  @override
  String get chartStyleArea => 'Plocha';

  @override
  String get chartStyleBaseline => 'Základná čiara';

  @override
  String get chartToolGroupLines => 'Čiary';

  @override
  String get chartToolGroupShapes => 'Tvary';

  @override
  String get chartToolGroupPositions => 'Pozície';

  @override
  String get chartToolGroupMeasure => 'Meranie';

  @override
  String get chartToolGroupNotes => 'Poznámky';

  @override
  String chartHintTapToPlace(String tool) {
    return 'Ťukni do grafu a umiestni: $tool';
  }

  @override
  String chartHintDragToPlace(String tool) {
    return 'Ťahaj v grafe a nakresli: $tool';
  }

  @override
  String get chartHintAdjust =>
      'Potiahni bod na úpravu, potiahni čiaru na presun.';

  @override
  String get chartHintPickTool =>
      'Vyber nástroj alebo ťukni na kresbu a uprav ju.';

  @override
  String get chartMoveOrderTitle => 'Presunúť príkaz';

  @override
  String get chartMoveOrderCta => 'Presunúť príkaz';

  @override
  String chartOrderMoved(String price) {
    return 'Príkaz presunutý na $price';
  }

  @override
  String get chartOrderMoveFailed =>
      'Príkaz sa nepodarilo presunúť. Zostáva tam, kde bol.';

  @override
  String get chartUndo => 'Späť';

  @override
  String get chartRedo => 'Znova';

  @override
  String get chartDelete => 'Vymazať kresbu';

  @override
  String get chartMagnet => 'Prichytávať k cenám sviečok';

  @override
  String get chartNoteHint => 'Pridaj poznámku ku grafu';

  @override
  String get chartEditNote => 'Upraviť poznámku';

  @override
  String get chartNeutralColor => 'Neutrálna farba';

  @override
  String get chartUpColor => 'Zelená';

  @override
  String get chartDownColor => 'Červená';

  @override
  String get chartHighlightColor => 'Jantárová';

  @override
  String get chartVolume => 'Objem';

  @override
  String get chartLogScale => 'Logaritmická mierka';

  @override
  String get chartVwapWindow => 'VWAP zo zobrazených sviečok';

  @override
  String get chartIndicators => 'Indikátory';

  @override
  String get chartInterval => 'Interval';

  @override
  String get chartIntervalMinute => '1 minúta';

  @override
  String get chartIntervalMinuteHint => 'Pohyby naživo';

  @override
  String get chartIntervalFiveMinutes => '5 minút';

  @override
  String get chartIntervalFiveMinutesHint => 'Dnešné výkyvy';

  @override
  String get chartIntervalFifteenMinutes => '15 minút';

  @override
  String get chartIntervalFifteenMinutesHint => 'Posledný deň';

  @override
  String get chartIntervalHour => '1 hodina';

  @override
  String get chartIntervalHourHint => 'Posledných pár dní';

  @override
  String get chartIntervalFourHours => '4 hodiny';

  @override
  String get chartIntervalFourHoursHint => 'Posledné týždne';

  @override
  String get chartIntervalDay => '1 deň';

  @override
  String get chartIntervalDayHint => 'Posledné mesiace';

  @override
  String get chartIntervalWeek => '1 týždeň';

  @override
  String get chartIntervalWeekHint => 'Dlhodobo';

  @override
  String get chartSelectTool => 'Vybrať a upraviť kresby';

  @override
  String get chartStopDrawing => 'Prestať kresliť';

  @override
  String get chartRemoveAllTitle => 'Odstrániť všetky kresby';

  @override
  String get chartRemoveAllBody =>
      'Odstránia sa všetky kresby v tomto grafe. Kým je graf otvorený, vrátiš ich cez Späť.';

  @override
  String get chartRemoveAllCta => 'Odstrániť všetko';

  @override
  String get portfolioPerformanceUnavailable => 'Výkonnosť nie je dostupná';

  @override
  String get portfolioStatRealized => 'Realizované zisky';

  @override
  String get portfolioStatAmountPredicted => 'Suma v predpovediach';

  @override
  String get portfolioStatCount => 'Predpovede';

  @override
  String portfolioPredictionEntry(String shares, String price) {
    return '$shares ks za $price';
  }

  @override
  String get ledgerBetReviewTitle => 'Skontrolovať predpoveď';

  @override
  String get ledgerBetMaxSpend => 'Maximálna suma';

  @override
  String get ledgerBetMinShares => 'Minimum podielov pred poplatkami';

  @override
  String get ledgerBetWorstPrice => 'Maximálna cena';

  @override
  String get ledgerBetVerifyCash =>
      'Pripoj Ledger a over zostatok Predpovedí a otvorené príkazy.';

  @override
  String get ledgerBetCashUnavailable =>
      'Zostatok Predpovedí a otvorené príkazy sa nepodarilo overiť. Skús to znova.';

  @override
  String get ledgerBetInsufficientCash =>
      'Táto predpoveď prevyšuje tvoju dostupnú hotovosť. Najprv vlož prostriedky alebo sprístupni tie, ktoré dorazili.';

  @override
  String get ledgerBetPending =>
      'Predošlá predpoveď sa ešte potvrdzuje. Pred zadaním ďalšej skontroluj jej stav.';

  @override
  String get ledgerBetSubmitted => 'Predpoveď odoslaná';

  @override
  String get ledgerBetDetailsChanged =>
      'Údaje trhu alebo účtu sa zmenili. Skontroluj predpoveď znova.';

  @override
  String get ledgerBetUnavailable =>
      'Tento účet Ledger zatiaľ nemôže zadávať predpovede.';

  @override
  String get ledgerBetCheckStatus => 'Skontrolovať stav predpovede';

  @override
  String get chartPriceDelayed => 'Cena je oneskorená';

  @override
  String get chartMaxLeverage => 'Maximálna páka';

  @override
  String get chartInstrument => 'Nástroj';

  @override
  String get chartYourInvestment => 'Tvoja investícia';

  @override
  String get chartBoughtAt => 'Kúpené za';

  @override
  String get chartSoldAt => 'Predané za';

  @override
  String get chartManage => 'Spravovať';

  @override
  String get chartPositionSize => 'Veľkosť pozície';

  @override
  String get chartLeverage => 'Páka';

  @override
  String get chartLiquidationPrice => 'Likvidačná cena';

  @override
  String get chartYouHold => 'Držíš';

  @override
  String polyPosIfReaches(String side) {
    return 'Ak $side dosiahne';
  }

  @override
  String get polyPosWorthNow => 'Hodnota teraz';

  @override
  String get polyPosWorthThen => 'Hodnota potom';

  @override
  String get polyPosNow => 'Teraz';

  @override
  String polyPosIfWins(String side) {
    return 'Ak $side vyhrá';
  }

  @override
  String polyPosSetSellAt(String percent) {
    return 'Nastaviť predaj na $percent %';
  }

  @override
  String polyPosSinceBoughtAt(String price) {
    return 'od nákupu za $price';
  }

  @override
  String get polyPosDragHint =>
      'Potiahni ručičku a uvidíš, akú by to malo hodnotu';

  @override
  String polyPosChangeSince(String percent, String price) {
    return '$percent od $price';
  }

  @override
  String polyPosYourAvg(String price) {
    return 'Tvoj priemer $price';
  }

  @override
  String get chartNoData => 'Žiadne údaje pre graf';

  @override
  String get ledgerBetPrepared =>
      'Míňanie povolené. Pokračuj kontrolou predpovede.';

  @override
  String get moveAddPredictions => 'Pridať do Predpovedí';

  @override
  String get moveAddInvesting => 'Pridať do Investovania';

  @override
  String get moveWithdrawPredictions => 'Vybrať z Predpovedí';

  @override
  String get moveWithdrawInvesting => 'Vybrať z Investovania';

  @override
  String get moveBuyBitcoin => 'Kúpiť bitcoin';

  @override
  String get dollarDeposit => 'Vklad do Dolárov';

  @override
  String get dollarWithdrawal => 'Výber dolárov';

  @override
  String get moveSellBitcoin => 'Predať bitcoin';

  @override
  String get moveTransfer => 'Presunúť peniaze';

  @override
  String get moveVerb => 'Presunúť';

  @override
  String get moveToBitcoin => 'Presunúť do Bitcoinu';

  @override
  String get moveAdd => 'Pridať';

  @override
  String get moveWithdraw => 'Vybrať';

  @override
  String get moveBuy => 'Kúpiť';

  @override
  String get moveSell => 'Predať';

  @override
  String get moveFailure =>
      'Presun sa nepodarilo dokončiť. Pred ďalším pokusom skontroluj jeho stav.';

  @override
  String get moveInvestingBalance => 'Tvoj zostatok Investovania';

  @override
  String moveAmountArrived(String amount) {
    return '$amount prišlo na tvoj účet na platby';
  }

  @override
  String moveAmountSentWallet(String amount, String name) {
    return '$amount odoslané do peňaženky $name. Čaká sa na potvrdenie.';
  }

  @override
  String recoveryCandidateBalance(String amount, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transakcií',
      few: '$count transakcie',
      one: '1 transakcia',
    );
    return '$amount · $_temp0';
  }

  @override
  String get ledgerBetEnableSpending => 'Povoliť míňanie na predpovede';

  @override
  String get ledgerSummaryContracts => 'Povolené kontrakty';

  @override
  String get ledgerPmEnableShareTrading => 'Povoliť predaj a vyberanie výhier';

  @override
  String get feeBitcoinNetwork => 'Sieť Bitcoin';

  @override
  String get feeLightningNetwork => 'Lightning platba';

  @override
  String get feePredictions => 'Obchodovanie s predpoveďami';

  @override
  String get feeConversion => 'Konverzia meny';

  @override
  String get feeApp => 'Poplatok aplikácie';

  @override
  String get feeNoHistory => 'V tomto období žiadne poplatky';

  @override
  String get feeTotalPaid => 'Poplatky spolu';

  @override
  String feeShareOfTotal(String share) {
    return '$share % z celku';
  }

  @override
  String feeTransactionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transakcií',
      few: '$count transakcie',
      one: '1 transakcia',
    );
    return '$_temp0';
  }

  @override
  String chartLastMinutes(int count) {
    return 'Posledných $count min';
  }

  @override
  String get investingMinimumOrderUnknown =>
      'Pod minimálnou veľkosťou objednávky.';

  @override
  String investingMinimumOrder(String amount) {
    return 'Minimum je $amount.';
  }

  @override
  String investingMinimumScaleOrder(String amount) {
    return 'Každý príkaz musí mať aspoň $amount.';
  }

  @override
  String investingFundingFromBalance(String amount) {
    return 'Z tvojho zostatku Investovania sa strhne $amount.';
  }

  @override
  String get investingThinMarket =>
      'Tento trh má teraz nízku likviditu. Môžeš dostať horšiu cenu, než je zobrazená.';

  @override
  String get investingFeeApprovalFailed =>
      'Schválenie poplatku sa nedokončilo. Skús to znova.';

  @override
  String get investingFeeSettingsUnavailable =>
      'Nastavenia poplatkov Investovania sa nepodarilo overiť. Skús to znova.';

  @override
  String get investingViewOrders => 'Zobraziť príkazy';

  @override
  String get investingViewPositions => 'Zobraziť pozície';

  @override
  String get investingBought => 'Kúpené';

  @override
  String get investingSold => 'Predané';

  @override
  String get investingBalanceUpdating => 'Zostatok sa o chvíľu aktualizuje.';

  @override
  String get investingNoFillConfirmed => 'Vyplnenie nie je potvrdené';

  @override
  String get investingPartiallyClosed => 'Čiastočne uzavretá';

  @override
  String get investingPositionClosed => 'Pozícia uzavretá';

  @override
  String get investingAmountClosed => 'Uzavretá suma';

  @override
  String get investingExitPrice => 'Výstupná cena';

  @override
  String get investingProfitBeforeCosts =>
      'Zisk / strata (pred poplatkami a fundingom)';

  @override
  String get investingStillOpen => 'Stále otvorená';

  @override
  String get investingOrderAccepted => 'Príkaz zadaný';

  @override
  String get investingCloseOrderAccepted => 'Príkaz na uzavretie zadaný';

  @override
  String get investingOrderPendingFill =>
      'Tvoj príkaz bol prijatý. Môže sa vypĺňať postupne. Skontrolovať alebo zrušiť ho môžeš v Investovaní.';

  @override
  String get investingCurrentPrice => 'Aktuálna cena';

  @override
  String get investingInsufficientBalance =>
      'Na tento obchod nemáš dosť prostriedkov.';

  @override
  String get investingTradeRejected =>
      'Burza túto požiadavku odmietla. Pred ďalším pokusom skontroluj svoje príkazy.';

  @override
  String get investingSubmissionUnknown =>
      'Burza výsledok nepotvrdila. Pred ďalším pokusom skontroluj príkazy a zostatok.';

  @override
  String get betConfirmingWithVenue => 'Overuje sa v Polymarkete…';

  @override
  String get investingConfirmingWithExchange => 'Overuje sa na burze…';

  @override
  String get investingOrderNotPlaced =>
      'Tento príkaz neprešiel. Nič nebolo zadané.';

  @override
  String get investingApprovalExpired =>
      'Schválenie vypršalo. Skontroluj obchod a schváľ ho znova.';

  @override
  String investingLeverageCapped(int max) {
    return 'Kute vo tvojom regióne obmedzuje páku na ${max}x.';
  }

  @override
  String get investingMarginMode => 'Režim marže';

  @override
  String get investingCrossMargin => 'Spoločný zostatok';

  @override
  String get investingIsolatedMargin => 'Oddelený zostatok';

  @override
  String get investingReturnOnInvestment => 'Návratnosť investície';

  @override
  String get investingCollateral => 'Kolaterál';

  @override
  String get investingFundingPaid => 'Zaplatený funding';

  @override
  String get investingFundingReceived => 'Prijatý funding';

  @override
  String get investingDepositsUnavailable =>
      'Vklady do Investovania sú dočasne nedostupné';

  @override
  String get investingWithdrawalsUnavailable =>
      'Výbery z Investovania sú dočasne nedostupné';

  @override
  String get betReceiptCost => 'Cena';

  @override
  String get betReceiptPayout => 'Výplata pri výhre';

  @override
  String get betReceiptUpdating => 'Konečné sumy sa aktualizujú.';

  @override
  String get betViewPrediction => 'Zobraziť predpoveď';

  @override
  String get betSaleProceeds => 'Výnos pred poplatkami';

  @override
  String get betSaleReturn => 'Odhadovaný zisk / strata pred poplatkami';

  @override
  String get betAddFundsToPredict => 'Pridaj prostriedky a predpovedaj';

  @override
  String get betMarketNotReady =>
      'Tento trh ešte nie je otvorený. Skús to o chvíľu znova.';

  @override
  String get betSaleNoBuyers =>
      'Tento výsledok teraz nikto nekupuje. Môžeš počkať alebo si podiely ponechať.';

  @override
  String get betSaleTooThin =>
      'Za túto cenu nie je dosť kupujúcich. Skús nižšiu sumu alebo počkaj.';

  @override
  String get betSaleBalanceChanged =>
      'Tvoje dostupné podiely sa zmenili. Obnov pozíciu a skontroluj znova.';

  @override
  String get betMarketEndedReview =>
      'Tento trh sa skončil. Obnov pozíciu a uvidíš dostupné akcie.';

  @override
  String get betApprovalRefresh =>
      'Tvoje schválenie sa nepodarilo overiť. Skontroluj akciu znova.';

  @override
  String get betActionNotCompleted =>
      'Táto akcia sa nedokončila. Pred ďalším pokusom skontroluj zostatok a aktivitu.';

  @override
  String get investingPerps => 'Perps';

  @override
  String get investingCrypto => 'Krypto';

  @override
  String get investingSpot => 'Spot';

  @override
  String get investingStocks => 'Akcie';

  @override
  String get investingCommodities => 'Komodity';

  @override
  String get investingIndices => 'Indexy';

  @override
  String get investingPrelaunch => 'Pred spustením';

  @override
  String get investingHip3 => 'HIP-3';

  @override
  String get investingKindOwn => 'Spot';

  @override
  String get investingLowLiquidity => 'Nízka likvidita';

  @override
  String get investingStats => 'Štatistiky';

  @override
  String investingAboutMarket(String name) {
    return 'O trhu $name';
  }

  @override
  String get investingKindLeveraged => 'Perp';

  @override
  String investingSlipHoldingCost(String amount) {
    return 'Držanie stojí pri aktuálnej sadzbe približne $amount denne.';
  }

  @override
  String investingSlipHoldingPaid(String amount) {
    return 'Pri aktuálnej sadzbe táto pozícia dostáva približne $amount denne a môže sa to zmeniť na náklad.';
  }

  @override
  String get investingCancelled => 'Príkaz zrušený';

  @override
  String get investingAllCancelled => 'Príkazy zrušené';

  @override
  String get investingRecurringStopped => 'Príkaz zastavený';

  @override
  String get investingCancelUnconfirmed =>
      'Zrušenie nie je potvrdené. Pred ďalším pokusom skontroluj otvorené príkazy.';

  @override
  String get investingOrderType => 'Typ príkazu';

  @override
  String get investingReference => 'Referencia príkazu';

  @override
  String get investingCloseRemainderNote =>
      'Zostatok sa o chvíľu aktualizuje. V otvorených príkazoch skontroluj, či nezostal príkaz na uzavretie.';

  @override
  String get betSalePending => 'Stav predaja čaká';

  @override
  String get betSalePendingDetail =>
      'Vyplnenie zatiaľ nie je potvrdené. Pred ďalším pokusom skontroluj pozície a otvorené príkazy.';

  @override
  String get betClaimUpdating =>
      'Vyzdvihnutie potvrdené. Pripísaná suma sa aktualizuje.';

  @override
  String get betClaimAdded => 'Pridané do tvojho zostatku Predpovedí.';

  @override
  String get investingCancellationIncomplete =>
      'Niektoré príkazy sa nepodarilo identifikovať. Nič sa nezrušilo. Obnov príkazy a skús to znova.';

  @override
  String get investingOrderCount => 'Príkazy';

  @override
  String get investingCancellationDetails =>
      'Už vyplnené sumy zostávajú na tvojom účte.';

  @override
  String get betPreviousOrderChecked =>
      'Predošlý príkaz overený. Pred pokračovaním skontroluj príkazy a zostatok.';

  @override
  String get walletPortfolioAction => 'Portfólio';

  @override
  String get seeFullPortfolioAndActivity =>
      'Zobraziť celé portfólio a aktivitu';

  @override
  String get walletActionsWalletChanged =>
      'Peňaženka sa zmenila. Znova otvor menu akcií a pokračuj.';

  @override
  String get ledgerBuilderReviewEach =>
      'Skontroluj každú predpoveď na Ledgeri. Nastavenie alebo neisté odoslanie portfólio pozastaví.';

  @override
  String get ledgerBuilderCashUnknown =>
      'Pripoj Ledger a over dostupné prostriedky.';

  @override
  String get builderRunPaused =>
      'Portfólio pozastavené. Pred pokračovaním skontroluj stav vyššie.';

  @override
  String get builderRunReviewRemaining => 'Skontrolovať zvyšné predpovede';

  @override
  String get builderRunSummary => 'Odoslania portfólia';

  @override
  String get builderOrderStatusPending =>
      'Stav príkazu čaká. Pred pokračovaním skontroluj jeho stav.';

  @override
  String get investingTwapPending =>
      'Tvoj predošlý časovaný príkaz už možno beží. Nové časované príkazy sú zablokované, kým nebude známy jeho stav. Pred pokračovaním skontroluj účet Hyperliquid.';

  @override
  String get investingTwapPreviouslyAccepted =>
      'Predošlý časovaný príkaz bol prijatý. Nový príkaz sa neodoslal. Pred zadaním ďalšieho skontroluj účet.';

  @override
  String get investingTwapPreviouslyRejected =>
      'Predošlý časovaný príkaz nebol prijatý. Nový príkaz sa neodoslal. Pred ďalším pokusom skontroluj príkaz.';

  @override
  String get investingTwapPreviouslyExpired =>
      'Okno predošlého časovaného príkazu skončilo a jeho výsledok sa nikdy nepotvrdil. Nový príkaz sa neodoslal. Pred zadaním ďalšieho skontroluj vyplnenia na účte Hyperliquid.';

  @override
  String get investingTotal => 'Investovanie spolu';

  @override
  String get predictionsTotal => 'Predpovede spolu';

  @override
  String investingInOpenOrders(String amount) {
    return '$amount v otvorených príkazoch';
  }

  @override
  String get portfolioTabOpen => 'Otvorené';

  @override
  String get portfolioTabOrders => 'Príkazy';

  @override
  String get portfolioTabStatistics => 'Štatistiky';

  @override
  String get portfolioBalanceDollars => 'Doláre';

  @override
  String get portfolioRebalance => 'Vyvážiť';

  @override
  String get portfolioRebalanceMoving => 'Presúva sa do USDB…';

  @override
  String get portfolioRebalanceMovingMinutes =>
      'Presúva sa do USDB… trvá to pár minút';

  @override
  String get portfolioRebalanceHeldOrders => 'Držané otvorenými príkazmi';

  @override
  String get portfolioRebalanceHeldMargin =>
      'Ponechané ako marža pre otvorené pozície';

  @override
  String get portfolioRebalanceBelowMinimum => 'Pod minimom na presun';

  @override
  String get portfolioRebalanceNotNow =>
      'Teraz sa nedá presunúť. Skúste to znova cez Vyvážiť.';

  @override
  String get sendMoreThanAvailable => 'Je to viac, ako máš k dispozícii.';

  @override
  String get receiveRequestAmount => 'Vyžiadať sumu';

  @override
  String get sendRecentRecipients => 'Nedávne';

  @override
  String get sendClipboardAddressFound => 'V schránke je adresa. Použiť ju?';

  @override
  String get useIt => 'Použiť';

  @override
  String get sendFailedTitle => 'Platba neodoslaná';

  @override
  String get scannerCameraAccessOff =>
      'Prístup k fotoaparátu je vypnutý. Povoľ ho v Nastaveniach.';

  @override
  String get openSettings => 'Otvoriť Nastavenia';

  @override
  String get sendChooseAccountFirst => 'Pred odoslaním vyber dostupný účet.';

  @override
  String get sendWaitForFee =>
      'Počkaj na sieťový poplatok a potom skontroluj platbu.';

  @override
  String get sendFeeEstimateFailed =>
      'Sieťový poplatok sa nepodarilo odhadnúť.';

  @override
  String get lightningInvoiceMemo => 'Platba používateľovi Kute';

  @override
  String get sendEstimatedNetworkFee => 'Odhadovaný sieťový poplatok';

  @override
  String get searchInvestmentsHint => 'Hľadať investície';

  @override
  String get searchPredictionsHint => 'Hľadať predpovede';

  @override
  String get assetDollars => 'Doláre';

  @override
  String get moveSourceDollarsSubtitle => 'Zaplať zo zostatku v Dolároch';

  @override
  String hwSignKeepDeviceNearby(String device) {
    return 'Nechaj $device nablízku a odomknutý.';
  }

  @override
  String get hwSignUnlockJadeTitle => 'Odomkni Jade';

  @override
  String get hwSignUnlockJadeBody => 'Zadaj PIN na zariadení.';

  @override
  String get hwSignReadyTitle => 'Pripravené na odoslanie';

  @override
  String get hwSignReadyBody =>
      'Zariadenie to podpísalo. Kým to neodošleš, z peňaženky nič neodíde.';

  @override
  String get hwSignSendingTitle => 'Odosiela sa tvoja platba';

  @override
  String get hwSignSendingBody =>
      'Potrvá to pár sekúnd. Nechaj aplikáciu otvorenú.';

  @override
  String get usdSendTitle => 'Poslať doláre';

  @override
  String get usdSendPickCoin =>
      'Vyber, čo príjemca dostane. Tvoje doláre sa pri odchode zmenia.';

  @override
  String get usdSendAddressHint => 'Vlož adresu príjemcu';

  @override
  String usdSendAddressWrongNetwork(String network) {
    return 'Toto nie je adresa siete $network.';
  }

  @override
  String get usdSendRoutesUnavailable =>
      'Ciele sa ešte načítavajú. Skús to o chvíľu znova.';

  @override
  String get usdSendDestinationsUnavailable =>
      'Teraz nie sú dostupné žiadne ciele. Skontroluj pripojenie a skús to znova.';

  @override
  String usdSendMinimum(String amount) {
    return 'Najmenej môžeš poslať $amount.';
  }

  @override
  String get usdSendNotEnough => 'Toľko dolárov nemáš.';

  @override
  String get usdSendFailed => 'Odoslanie zlyhalo. Tvoje doláre sa nepohli.';

  @override
  String get receiveOneOffTag => 'jedna platba';

  @override
  String receiveOneOffExpiresIn(String time) {
    return 'Platnosť vyprší o $time';
  }

  @override
  String get receiveOneOffLateDepositRepriced =>
      'Oneskorené vklady môžu dostať inú cenu.';

  @override
  String get quotedReceiveWrongCoinWarning =>
      'Nesprávna minca alebo sieť? Peniaze sa môžu stratiť.';

  @override
  String get receiveOneOffNewAddress => 'Získať novú adresu';

  @override
  String get usdFlowStepCoin => 'Vyber mincu';

  @override
  String get usdSendAmountSubtitle => 'Koľko dolárov posielaš?';

  @override
  String get usdReceiveTitle => 'Prijať doláre';

  @override
  String get usdReceivePickCoin =>
      'Vyber, čo ti posielajú. Pripíše sa do tvojich dolárov.';

  @override
  String get usdReceiveRoutesUnavailable =>
      'Mince sa ešte načítavajú. Skús to o chvíľu znova.';

  @override
  String get usdReceiveCoinsUnavailable =>
      'Teraz nie sú dostupné žiadne mince. Skontroluj pripojenie a skús to znova.';

  @override
  String get usdReceiveShareStep => 'Zdieľaj toto';

  @override
  String usdReceiveShareSubtitle(String asset, String network) {
    return 'Na túto adresu posielaj len $asset v sieti $network.';
  }

  @override
  String get usdReceiveCreating => 'Pripravuje sa tvoja adresa.';

  @override
  String get receiveAlsoAccepts => 'Prijíma aj';

  @override
  String receiveAlsoAcceptsMore(int count) {
    return '+$count';
  }

  @override
  String get receiveCoinsLoading =>
      'Mince sa ešte načítavajú. Skús to o chvíľu znova.';

  @override
  String get receiveAlsoAcceptsSubtitle =>
      'Vyber, čo ti posielajú. Dorazí ako bitcoin.';

  @override
  String get receivePickNetwork => 'Ktorá sieť?';

  @override
  String get betAdvancedSale => 'Rozšírený predaj';

  @override
  String get betSaleStatusChecked => 'Stav predaja overený';

  @override
  String get betSaleStatusCheckedDetail =>
      'Skontroluj pozície a otvorené príkazy a uvidíš, ako predaj dopadol.';

  @override
  String get betSoldConfirming => 'Predané · potvrdzuje sa';

  @override
  String get betSaleNotMatched =>
      'Za tvoju cenu nezostali žiadni kupujúci, takže sa nič nepredalo. Tvoje podiely sú v bezpečí.';

  @override
  String get betSaleFailedOnChain =>
      'Predaj sa spároval, ale v sieti neprešiel. Podiely sú stále tvoje.';

  @override
  String betLimitSellPartial(
      String sold, String total, String price, String remaining) {
    return 'Predaných $sold z $total podielov za $price. $remaining podielov je stále na predaj za tvoju cenu.';
  }

  @override
  String get betSaleSettlingNote =>
      'Vyrovnáva sa v sieti. Zostatok sa o chvíľu aktualizuje.';

  @override
  String get betPlacingPrediction => 'Zadáva sa predpoveď…';

  @override
  String get betMatchedConfirming => 'Spárované · potvrdzuje sa';

  @override
  String get betSettingUpWallet =>
      'Nastavuje sa tvoja peňaženka na predpovede…';

  @override
  String get betSetupSlow =>
      'Tvoj účet Predpovedí sa ešte nastavuje. Môže to trvať minútu. Skús to o chvíľu znova.';

  @override
  String get betSetupFailed =>
      'Nastavenie tvojho účtu Predpovedí sa nepodarilo dokončiť. Tvoje peniaze sú v bezpečí. Skús to znova.';

  @override
  String get betVenueBalanceRefused =>
      'Pre tento trh nie je dostatočný zostatok alebo povolenie. Tvoje peniaze sú v bezpečí. Skús menšiu sumu.';

  @override
  String get betVenueSettling =>
      'Polymarket ešte vyrovnáva skorší obchod na tvojom zostatku. Tvoje peniaze sú v bezpečí. Skús to o chvíľu znova.';

  @override
  String get betDepositStillConverting =>
      'Tvoj vklad sa ešte pripravuje na použitie. Skús to o chvíľu znova.';

  @override
  String get betPreviousStillPlacing =>
      'Tvoja posledná predpoveď sa ešte zadáva. O chvíľu skontroluj jej stav.';

  @override
  String get betApprovingSpend => 'Schvaľuje sa…';

  @override
  String betBuyPartialMarket(String bought, String total, String price) {
    return 'Kúpených $bought z $total podielov za $price. Za tvoju cenu už neboli ďalší predávajúci, takže zvyšok sa nekúpil.';
  }

  @override
  String betSellPartialMarket(String sold, String total, String price) {
    return 'Predaných $sold z $total podielov za $price. Za tvoju cenu už neboli ďalší kupujúci, takže zvyšok sa nepredal.';
  }

  @override
  String betBuyPartialLimit(String bought, String total, String price) {
    return 'Kúpených $bought z $total podielov za $price. Zvyšok čaká za tvoju cenu v Otvorených príkazoch.';
  }

  @override
  String get betBuyNotMatched =>
      'Za tvoju cenu nezostali žiadni predávajúci, takže sa nič nekúpilo. Tvoje peniaze sa neminuli.';

  @override
  String get betBuyFailedOnChain =>
      'Predpoveď sa spárovala, ale v sieti neprešla. Tvoje peniaze sa neminuli.';

  @override
  String get sendAlsoSendsTo => 'Posiela aj na';

  @override
  String get ledgerSellOrderType => 'Typ príkazu';

  @override
  String get ledgerSellAdvancedFixedNote =>
      'Tieto podmienky sú pevné. Ledger skontroluje a podpíše presne tento príkaz.';

  @override
  String get betSharesToSell => 'Podiely na predaj';

  @override
  String get betPricePerShare => 'Cena za podiel';

  @override
  String get betOrderDuration => 'Trvanie';

  @override
  String get betUntilCanceled => 'Do zrušenia';

  @override
  String get advancedFillsNow => 'Vyplní sa hneď';

  @override
  String get advancedRests => 'Čaká v knihe';

  @override
  String get betLimitOrderFilled => 'Limitný príkaz vyplnený';

  @override
  String betLimitBoughtShares(String shares, String outcome, String price) {
    return 'Kúpených $shares podielov $outcome za $price';
  }

  @override
  String betLimitPriceSteps(String step) {
    return 'Zvoľte cenu v krokoch po $step.';
  }

  @override
  String betLimitPriceRange(String low, String high) {
    return 'Zvoľte cenu od $low do $high.';
  }

  @override
  String betLimitMinimumShares(String count) {
    return 'Najmenší príkaz je tu $count podielov.';
  }

  @override
  String betSharesInOpenOrders(String count) {
    return '$count podielov v otvorených príkazoch';
  }

  @override
  String betSellFreeShares(String count) {
    return 'Na predaj je voľných len $count podielov. Zvyšok je vo vašich otvorených príkazoch.';
  }

  @override
  String get ordersCancelAllTitle => 'Zrušiť všetky príkazy?';

  @override
  String ordersCancelAllBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Týmto odstránite $count otvorených príkazov:',
      one: 'Týmto odstránite 1 otvorený príkaz:',
    );
    return '$_temp0';
  }

  @override
  String get ordersKeep => 'Ponechať príkazy';

  @override
  String get betOrderTypeRow => 'Typ príkazu';

  @override
  String get betReservedRow => 'Rezervované';

  @override
  String get betProceedsToPredictions => 'Do Predpovedí';

  @override
  String get betYourPosition => 'Tvoja pozícia';

  @override
  String get betAdvancedSaleSellingAll => 'Predáva sa celá pozícia';

  @override
  String get moveWithdrawDestinationHint =>
      'Vyber, čo príde na tvoj účet na platby.';

  @override
  String get moveDestDollarsSubtitle => 'Na tvoj zostatok v Dolároch';

  @override
  String get moveConversionOngoing => 'Konverzia prebieha';

  @override
  String get quotedReceiveExpired =>
      'Platnosť tejto adresy vypršala. Neposielaj ďalšiu platbu. Ak už platba odišla, skontroluj Aktivitu.';

  @override
  String quotedReceiveExpectedOutput(String amount) {
    return 'Očakávaný príjem: $amount';
  }

  @override
  String get quotedReceiveWalletChanged =>
      'Tvoj účet sa zmenil. Zavri toto a začni odznova.';

  @override
  String get onetimeRefundAddressTitle => 'Adresa na vrátenie';

  @override
  String get optionalLabel => 'Voliteľné';

  @override
  String get quotedReceiveReturnsTo => 'Vracia sa na';

  @override
  String activityReturnedTo(String address, String network) {
    return 'Vrátené na $address v sieti $network';
  }

  @override
  String stepUpReasonWithdrawWithSourceFee(
      String amount, String fee, String total) {
    return 'Potvrď výber $amount so sieťovým poplatkom najviac $fee. Maximálne stiahnutie: $total.';
  }

  @override
  String get errorCopyActivationFeeUnavailable =>
      'Aktivačný poplatok siete sa nepodarilo overiť. Skús to znova.';

  @override
  String get errorCopyActivationFeeChanged =>
      'Aktivačný poplatok siete sa zmenil. Skontroluj tento výber znova.';

  @override
  String get errorCopyActivationFeeBalanceRequired =>
      'Nechaj 1 USDC k dispozícii na aktivačný poplatok siete a skús to znova.';

  @override
  String get salProgressPreparing => 'Pripravuje sa odpoveď…';

  @override
  String get salProgressReading => 'Čítam tvoju otázku…';

  @override
  String get salProgressConnecting => 'Spájam súvislosti…';

  @override
  String get salProgressWriting => 'Dávam to do slov…';

  @override
  String get salProgressChecking => 'Kontrolujem detaily…';

  @override
  String get receiveOwnRefundAddress =>
      'Na vrátenie použi adresu vlastnej peňaženky, ktorá nevyžaduje memo ani tag.';

  @override
  String get standingDepositsRefund => 'Požiadať o vrátenie';

  @override
  String get standingDepositsRefundRequested =>
      'O vrátenie je požiadané. Zatiaľ nebolo odoslané.';

  @override
  String get standingDepositsRefundNote =>
      'Vráť tento vklad na adresu v zdrojovej sieti, ktorú ovládaš. Môžu sa účtovať sieťové poplatky.';

  @override
  String get standingDepositsOperatorRefund =>
      'Na vrátenie tohto vkladu je potrebná podpora poskytovateľa.';

  @override
  String get standingDepositsUnknownRefund =>
      'Stav vrátenia sa overuje. Neposielaj ďalšiu žiadosť.';

  @override
  String get activityNeedsReturn => 'Treba vrátiť';

  @override
  String get activityReturnRequested => 'Vrátenie vyžiadané';

  @override
  String get betOrderAcceptedPendingFill =>
      'Príkaz prijatý. Vyplnenie sleduj v pozíciách a otvorených príkazoch.';

  @override
  String get betAccountUnavailable =>
      'Účet Predpovedí sa nepodarilo overiť. Obnov Predpovede a skús to znova.';

  @override
  String get betConnectionUnavailable =>
      'Polymarket nie je dostupný. Skontroluj pripojenie a skús to znova.';

  @override
  String get betConnectionSlowNotSent =>
      'Tvoje pripojenie je pomalé a tento príkaz neprešiel.';

  @override
  String get betFeesUnavailable =>
      'Obchodné poplatky sa nepodarilo overiť. Obnov odhad a skús to znova.';

  @override
  String get betMarketUnavailable =>
      'Tento trh ešte nemôže prijať tento príkaz. Obnov trh a skús to znova.';

  @override
  String get betOrderFormatRejected =>
      'Polymarket odmietol formát príkazu. Žiadny príkaz nebol zadaný.';

  @override
  String get betBuyLiquidityUnavailable =>
      'Za túto cenu nie je dostupných dosť podielov. Skús nižšiu sumu alebo počkaj.';

  @override
  String get betSideMismatchStopped =>
      'Objednávka nezodpovedala zvolenej strane, takže nič nebolo zadané. Skontrolujte svoju voľbu a skúste to znova.';

  @override
  String betBuyFillsUpTo(String amount) {
    return 'Za túto cenu je teraz možné nakúpiť až $amount. Nič nebolo kúpené. Skúste túto sumu alebo menšiu.';
  }

  @override
  String betBuyPriceMoved(String price, String limit) {
    return 'Cena sa posunula na $price, nad váš limit $limit, takže nič nebolo kúpené. Skúste to znova za novú cenu.';
  }

  @override
  String betSlipMaxAt(String price) {
    return 'Až $price za podiel';
  }

  @override
  String betRetryAtPrice(String price) {
    return 'Skúsiť znova za $price';
  }

  @override
  String betSellPriceMoved(String price, String limit) {
    return 'Cena sa posunula na $price, pod váš limit $limit, takže nič nebolo predané. Skúste to znova za novú cenu.';
  }

  @override
  String get walletsInvestingAndPredictions => 'Investovanie a Predpovede';

  @override
  String get walletsEvmKey => 'Kľúč pre Investovanie a Predpovede';

  @override
  String get walletsInvestingAccount => 'Účet Investovania';

  @override
  String get walletsInvestingAccountNote =>
      'Tvoje prostriedky Investovania na Hyperliquid sú na tejto adrese. Je to adresa tvojho kľúča pre Investovanie a Predpovede. Dá sa bezpečne zdieľať. Nedáva prístup k tvojim prostriedkom.';

  @override
  String get walletsPredictionsWallet => 'Peňaženka Predpovedí';

  @override
  String get walletsPredictionsWalletNote =>
      'Tvoje prostriedky Predpovedí sú v tejto smart peňaženke na Polymarket, ktorú ovláda tvoj kľúč pre Investovanie a Predpovede. Dá sa bezpečne zdieľať. Nedáva prístup k tvojim prostriedkom.';

  @override
  String get walletsEvmNotSetUp => 'Zatiaľ nenastavené';

  @override
  String get walletsEvmFormatStandard => 'Štandardný formát';

  @override
  String get walletsEvmFormatLegacy => 'Starší formát';

  @override
  String get walletsPrivateKey => 'Súkromný kľúč';

  @override
  String get walletsPrivateKeyWarning =>
      'Kto má tento kľúč, ovláda tvoje prostriedky v Investovaní a Predpovediach. Nikdy ho nikomu nedávaj.';

  @override
  String get walletsShowPrivateKey => 'Zobraziť kľúč';

  @override
  String get walletsPrivateKeyCopied =>
      'Kľúč skopírovaný. Schránka sa vymaže o 60 sekúnd.';

  @override
  String get walletsPrivateKeyUnavailable =>
      'Tento kľúč sa nepodarilo prečítať. Skús to znova.';

  @override
  String get settingsNotifications => 'Upozornenia';

  @override
  String get settingsNotificationsOn => 'Zapnuté';

  @override
  String get settingsNotificationsOffTapToTurnOn => 'Vypnuté · Ťukni a zapni';

  @override
  String get settingsNotificationsOffOpenSystemSettings =>
      'Vypnuté · Zapni ich v Nastaveniach zariadenia';

  @override
  String get settingsNotificationsSystemSettingsHint =>
      'Zapni upozornenia pre Kute v aplikácii Nastavenia na zariadení.';

  @override
  String get buyUnavailableTitle => 'Nákup nie je dostupný';

  @override
  String get buyUnavailableBody =>
      'Momentálne nie sú dostupní žiadni poskytovatelia nákupu.';

  @override
  String get capabilityComingSoon => 'Už čoskoro.';

  @override
  String get capabilityRegionRestricted =>
      'Táto funkcia je obmedzená v regióne, v ktorom sa zdá byť tvoje internetové pripojenie. Ak tam nie si, skontroluj nastavenia VPN.';

  @override
  String get capabilityUpdateRequired =>
      'Na použitie tejto funkcie aktualizuj Kute na najnovšiu verziu.';

  @override
  String get capabilityDeviceRestricted =>
      'Táto funkcia nie je na tomto zariadení dostupná.';

  @override
  String get capabilityAccountRestricted =>
      'Táto funkcia zatiaľ nie je pre tvoj účet dostupná.';

  @override
  String get capabilityCountryUnknown =>
      'Tvoj región sa s Kute nepodarilo overiť. Skús to znova.';

  @override
  String get capabilityPolicyUnavailable =>
      'Dostupnosť sa s Kute nepodarilo overiť. Skús to znova.';

  @override
  String get capabilityOfflineGrace =>
      'Kute je momentálne nedostupný. Toto je stále k dispozícii podľa vašej poslednej kontroly.';

  @override
  String get capabilityUnavailable =>
      'Táto funkcia je v Kute momentálne nedostupná.';

  @override
  String leverageCapExceeded(int maxLeverage) {
    return 'Páka nad ${maxLeverage}x nie je vo tvojom regióne dostupná.';
  }

  @override
  String providerRegionRestricted(String provider) {
    return 'Služba $provider je obmedzená v regióne, v ktorom sa zdá byť tvoje internetové pripojenie. Ak tam nie si, skontroluj nastavenia VPN.';
  }

  @override
  String providerAvailabilityUnknown(String provider) {
    return 'Dostupnosť u poskytovateľa $provider sa nepodarilo overiť. Skús to znova.';
  }

  @override
  String get tradingNotAvailableInRegion =>
      'Obchodovanie nie je vo tvojom regióne dostupné.';

  @override
  String get gateNotAvailableFromConnection =>
      'Z tohto pripojenia nie je dostupné';

  @override
  String get gatePredictionsUnavailable => 'Predpovede nie sú dostupné';

  @override
  String get gateInvestingUnavailable => 'Investovanie nie je dostupné';

  @override
  String get capabilityRegionTitle => 'Vo tvojom regióne nie je dostupné';

  @override
  String get capabilityNotAvailableNow => 'Momentálne nedostupné';

  @override
  String capabilityRegionTitleNamed(String regions) {
    return 'Nie je dostupné v $regions';
  }

  @override
  String get capabilityRegionCheckVpn =>
      'Ak tam nie si, skontroluj nastavenia VPN.';

  @override
  String get checkConnection => 'Skontrolovať pripojenie';

  @override
  String get gateUnavailableTitle => 'Nedostupné';

  @override
  String get ledgerInvestingUnavailable =>
      'Investovanie s Ledgerom je momentálne nedostupné.';

  @override
  String get ledgerPredictionsUnavailable =>
      'Predpovede s Ledgerom sú momentálne nedostupné.';

  @override
  String get salActionUnavailable => 'Táto akcia nie je dostupná.';

  @override
  String get salPredictionMarketUnavailable =>
      'Tento trh predpovedí nie je dostupný.';

  @override
  String get salMarketUnavailable => 'Tento trh nie je dostupný.';

  @override
  String get salOpenFromOrder =>
      'Na použitie tohto ovládača otvor Sala z príkazu.';

  @override
  String get salCouldNotOpenMarket =>
      'Tento trh sa nepodarilo otvoriť. Skús to znova.';

  @override
  String get sendUnsupportedAddressFormat =>
      'Nepodporovaný alebo neplatný formát adresy';

  @override
  String get errorCopyDepositTermsChanged =>
      'Podmienky vkladu sa zmenili. Skús to znova.';

  @override
  String get errorCopyReusableDepositTermsChanged =>
      'Podmienky opakovaného vkladu sa zmenili. Použi jednorazovú adresu na vklad.';

  @override
  String get errorCopyFeesUnavailable =>
      'Poplatky sa nepodarilo načítať. Skús to znova.';

  @override
  String get errorCopyWalletNameLength =>
      'Zadaj názov peňaženky s najviac 60 znakmi.';

  @override
  String get errorCopyUnsupportedAddressType =>
      'Vyber podporovaný typ Bitcoin adresy.';

  @override
  String get errorCopyInvalidTwelveWords =>
      'Zadaj platnú 12-slovnú frázu na obnovenie.';

  @override
  String get feeUiEstimatedFees => 'Odhadované poplatky';

  @override
  String get feeUiNetworkActivation => 'Aktivácia v sieti';

  @override
  String get feeUiNetworkActivationUpTo => 'Aktivácia v sieti (najviac)';

  @override
  String get feeUiFeeSettingsUnavailable =>
      'Nastavenia poplatkov nie sú dostupné';

  @override
  String get fillExecutionPrice => 'Cena vykonania';

  @override
  String get fillDirection => 'Smer';

  @override
  String get fillId => 'ID vyplnenia';

  @override
  String get ledgerTotalWithdrawal => 'Výber spolu';

  @override
  String get hlFillLiquidated => 'Pozícia zlikvidovaná';

  @override
  String get hlFillBoughtAsset => 'Kúpené aktívum';

  @override
  String get hlFillSoldAsset => 'Predané aktívum';

  @override
  String get hlFillOpened => 'Otvorená pozícia';

  @override
  String get hlFillClosed => 'Uzavretá pozícia';

  @override
  String get hlFillReversed => 'Obrátená pozícia';

  @override
  String get hlFillAdded => 'Navýšená pozícia';

  @override
  String get hlFillReduced => 'Znížená pozícia';

  @override
  String get hlFillTradeFilled => 'Obchod vyplnený';

  @override
  String notificationsNewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nových upozornení',
      few: '$count nové upozornenia',
      one: '1 nové upozornenie',
    );
    return '$_temp0';
  }

  @override
  String get notificationsSheetTitle => 'Tvoje upozornenia';

  @override
  String get notificationsLoadFailedRetry =>
      'Upozornenia sa nepodarilo načítať. Skúsiť znova';

  @override
  String get notificationsEmpty =>
      'Tu sa zobrazia vyhodnotené predpovede a uzavreté obchody.';

  @override
  String get hlActivityRefreshFailedRetry =>
      'Obchody sa nepodarilo obnoviť. Skúsiť znova';

  @override
  String poweredByProvider(String provider) {
    return 'Poháňa $provider';
  }

  @override
  String comingSoonWorkingOn(String title) {
    return 'Usilovne pracujeme na tom, aby sme $title priniesli do Kute. Sleduj novinky!';
  }

  @override
  String pendingDepositArriving(String amount) {
    return '≈ $amount prichádza · vklad sa spracúva';
  }

  @override
  String pendingWithdrawalLeaving(String amount) {
    return '≈ $amount odchádza · výber sa spracúva';
  }

  @override
  String get btcPredictPriceToBeat => 'Cena na prekonanie';

  @override
  String get liveBadge => 'Naživo';

  @override
  String get addWalletCreateNew => 'Vytvoriť novú peňaženku';

  @override
  String get addWalletCreateNewSubtitle =>
      'Okamžité nastavenie na každodenné platby.';

  @override
  String get addWalletRecover => 'Obnoviť peňaženku';

  @override
  String get addWalletRecoverSubtitle => 'Obnov pomocou 12/24 slov.';

  @override
  String get addWalletSeedSignerSubtitle =>
      'Svojpomocne zostavený offline podpisovač';

  @override
  String get addWalletKruxSubtitle => 'Open-source offline podpisovač';

  @override
  String get addWalletOther => 'Iná peňaženka';

  @override
  String get addWalletOtherSubtitle => 'QR kód, súbor alebo vloženie';

  @override
  String get addWalletTrackSubtitle =>
      'Sleduj akúkoľvek Bitcoin adresu (len na zobrazenie).';

  @override
  String addWalletImportDevice(String device) {
    return 'Importovať $device';
  }

  @override
  String get addWalletImportWallet => 'Importovať peňaženku';

  @override
  String get btcSetupSubtitle =>
      'Vytvor novú peňaženku alebo obnov existujúcu.';

  @override
  String get btcSetupCreateSubtitle =>
      'Samostatná peňaženka s novou 12-slovnou frázou na obnovenie.';

  @override
  String get btcSetupRecoverTitle => 'Obnoviť pomocou 12 slov';

  @override
  String get btcSetupRecoverSubtitle =>
      'Obnov Bitcoin peňaženku pomocou jej frázy na obnovenie.';

  @override
  String get btcSetupUnlockFirst => 'Pred pridaním peňaženky odomkni Kute.';

  @override
  String get btcSetupCreateFailed =>
      'Bitcoin peňaženku sa nepodarilo vytvoriť. Skontroluj názov a skús to znova.';

  @override
  String get btcSetupCreateTitle => 'Vytvoriť Bitcoin peňaženku';

  @override
  String get btcSetupCreateBody =>
      'Posielaj a prijímaj Bitcoin so samostatnou 12-slovnou frázou na obnovenie.';

  @override
  String get btcSetupBackupTitle => 'Zálohuj si 12 slov';

  @override
  String get btcSetupBackupBody =>
      'Zapíš si ich na bezpečné miesto. Na obnovenie tejto peňaženky ich budeš potrebovať.';

  @override
  String get btcSetupCreateOrRecover =>
      'Vytvoriť alebo obnoviť pomocou 12 slov';

  @override
  String get kuteTagline01 =>
      'Starý systém nebol stavaný pre teba. Tak sme postavili nový.';

  @override
  String get kuteTagline02 =>
      'Iní peniaze skomplikovali. My sme ich zjednodušili.';

  @override
  String get kuteTagline03 => 'Na budovanie majetku nepotrebuješ povolenie.';

  @override
  String get kuteTagline04 => 'Tvoje peniaze. Tvoja budúcnosť. Tvoje pravidlá.';

  @override
  String get kuteTagline05 =>
      'Vlastni trochu dnes. Vlastni svoju budúcnosť zajtra.';

  @override
  String get kuteTagline06 =>
      'Prestaň si budúcnosť prenajímať. Začni ju vlastniť.';

  @override
  String get kuteTagline07 => 'Budúcnosť patrí tým, ktorí ju budujú.';

  @override
  String get kuteTagline08 => 'Nezaostávaš. Len začínaš.';

  @override
  String get kuteTagline09 => 'Veľké veci začínajú v malom.';

  @override
  String get kuteTagline10 => 'Najťažšie je začať. To už máš za sebou.';

  @override
  String get kuteTagline11 => 'Lepšie dni neprídu samé. Staviaš ich ty.';

  @override
  String get kuteTagline12 =>
      'Najlepší čas začať bol včera. Druhý najlepší je teraz.';

  @override
  String get splashTagline => 'Zmena začína tebou';

  @override
  String get shareCodeTitle => 'Pozvi kamarátov a zarábajte spolu';

  @override
  String get shareCodeStartUsing => 'Začať používať Kute';

  @override
  String get shareCodeSettingUp => 'Pripravuje sa tvoj kód…';

  @override
  String get shareCodeTimedOut =>
      'Tvoj kód sa vytvára. Kedykoľvek ho nájdeš v Nastavenia → Odporúčací program.';

  @override
  String get referrerCaptureInvalid =>
      'Tvoj kód pozvánky sa nepodarilo overiť. Ak nejaký máš, zadaj ho ručne.';

  @override
  String get referrerCodeNotFound =>
      'Tento kód sme nenašli. Over si ho u kamaráta.';

  @override
  String get referrerCodeNetwork =>
      'Kód sa nepodarilo overiť. Skontroluj pripojenie a skús to znova.';

  @override
  String referrerPartnerInvite(String tier) {
    return 'Partnerská pozvánka $tier';
  }

  @override
  String get referrerGotCode => 'Máš kód od kamaráta?';

  @override
  String get referrerCodeAdded => 'Kód pridaný';

  @override
  String get referrerAddLater =>
      'Môžeš ho pridať aj neskôr v Nastavenia → Odporúčací program (do 7 dní).';

  @override
  String get referrerSkip => 'Preskočiť, nemám kód';

  @override
  String get recoverBtcFailed =>
      'Bitcoin peňaženku sa nepodarilo obnoviť. Skontroluj 12 slov a skús to znova.';

  @override
  String get recoverOriginalAddressType => 'Pôvodný typ adresy';

  @override
  String get recoverOriginalAddressTypeSubtitle =>
      'Vyber typ, ktorý používa obnovovaná peňaženka.';

  @override
  String recoverAddressesStartWith(String prefix) {
    return 'Adresy začínajú na $prefix';
  }

  @override
  String recoverPasskeyCreated(String date) {
    return 'Vytvorené $date';
  }

  @override
  String get recoverFoundOnDevice =>
      'Nájdené v tomto zariadení. Pred obnovením skontroluj, či zostatok sedí.';

  @override
  String get recoverOlderVersionSection => 'Zo staršej verzie v tomto telefóne';

  @override
  String get recoverOlderVersionWallet => 'Peňaženka zo staršej verzie';

  @override
  String get recoverOlderVersionNeedsPin =>
      'Otvorí sa PIN-om, ktorý tá verzia používala';

  @override
  String get recoverOlderVersionIcloud => 'Uložené v iCloud Keychain';

  @override
  String get recoverOlderVersionEnterPin =>
      'Zadajte PIN, ktorý tá verzia používala';

  @override
  String get recoverOlderVersionFailed => 'Túto kópiu sa nepodarilo obnoviť.';

  @override
  String get restoreRescueOfferBody =>
      'Kópie vašich peňaženiek zo staršej verzie Kute sú stále v tomto telefóne. Použiť ich namiesto začínania odznova?';

  @override
  String get restoreRescueOfferConfirm => 'Použiť uložené kópie';

  @override
  String recoverConfirmWallet(String wallet) {
    return 'Potvrď otvorenie peňaženky $wallet.';
  }

  @override
  String get btcSetupCreateTitleShort => 'Vytvoriť novú peňaženku';

  @override
  String get btcSetupWalletNameHint => 'Názov peňaženky';

  @override
  String get salControlUnavailable =>
      'Tento ovládač nie je na tejto obrazovke dostupný.';

  @override
  String get salChatWith => 'Chatovať so Salom';

  @override
  String get salUnavailable => 'Sal teraz nie je dostupný.';

  @override
  String get salDisclaimer =>
      'Faktické informácie od AI. Nie je to investičné poradenstvo.';

  @override
  String get salAskQuestionHint => 'Polož otázku';

  @override
  String get salStopResponse => 'Zastaviť odpoveď';

  @override
  String get salSendQuestion => 'Odoslať otázku';

  @override
  String get salPrivateDetailsRemoved => 'Súkromné údaje odstránené';

  @override
  String get salPrivateInputBlocked =>
      'Odstráň súkromné údaje, ako sú adresy peňaženiek, frázy na obnovenie, e-mailové adresy alebo sumy na tvojom účte, a polož všeobecnú otázku.';

  @override
  String get salAlreadyAccepted =>
      'Táto otázka už bola prijatá. Nezapočítala sa ako ďalšia otázka z denného limitu.';

  @override
  String get salResponseStopped => 'Odpoveď zastavená.';

  @override
  String get salResponseStoppedEarly => 'Odpoveď sa zastavila pred dokončením.';

  @override
  String get salResetNextDaily => 'pri ďalšom dennom obnovení';

  @override
  String salResetAt(String time, String day, String month) {
    return 'o $time dňa $day.$month.';
  }

  @override
  String salDailyLimit(String reset) {
    return 'Dnešné otázky sú vyčerpané. Limit sa obnoví $reset. Trhy môžeš naďalej vyhľadávať.';
  }

  @override
  String salRetryInMinutes(int minutes) {
    return 'približne o $minutes min';
  }

  @override
  String get salRetryInAMinute => 'približne o minútu';

  @override
  String get salRetryInAMoment => 'o chvíľu';

  @override
  String salRateLimited(String when) {
    return 'Limit otázok je zatiaľ vyčerpaný. Opýtaj sa znova $when.';
  }

  @override
  String get salCouldNotCompose =>
      'Prepáč, teraz sa mi to nepodarilo zostaviť. Skúsiš otázku preformulovať?';

  @override
  String get salStubReceiveLightning =>
      'V Kute ťukni na Prijať a vyber peňaženku na platby. Môžeš zdieľať jej Lightning adresu alebo QR. Ak chceš konkrétnu sumu, otvor „Ďalšie možnosti“, vyber „Vyžiadať sumu“, zadaj sumu a ťukni na „Vytvoriť žiadosť“. Žiadosť alebo QR zdieľaj s odosielateľom. Bežný Bitcoin, hardvérový alebo sledovací účet prijíma on-chain. Na príjem cez Lightning vyber peňaženku na platby.';

  @override
  String get salStubReceiveBitcoin =>
      'V Kute ťukni na Prijať a vyber účet, na ktorý má Bitcoin prísť. Zdieľaj jeho Bitcoin adresu alebo QR s odosielateľom. Peňaženka na platby podporuje aj Lightning. Bežný Bitcoin účet prijíma priamo on-chain.';

  @override
  String get salStubSendBuy =>
      'V Kute ťukni na Prijať a získaj Bitcoin z inej peňaženky. Ak chceš kúpiť, ťukni na Domov na Kúpiť a postupuj podľa nákupu cez Cash App. Ak chceš poslať, ťukni na Odoslať, vyber zdrojový účet, zadaj sumu a potom naskenuj alebo vlož príjemcu v poli „Odoslať na“. Skontroluj cieľ a poplatok a potvrď platbu. Bežné Bitcoin účty posielajú on-chain. Peňaženka na platby podporuje aj Lightning. Otvorenie pozície na bitcoin v Investovaní nevloží Bitcoin do peňaženky.';

  @override
  String get salStubWallets =>
      'Kute má peňaženku na platby pre Bitcoin a Lightning. V Pridať účet „Bitcoin peňaženka“ vytvorí samostatný on-chain účet s novou 12-slovnou frázou na obnovenie alebo obnoví existujúcu frázu. Jej záloha sa zobrazí samostatne vo Frázach na obnovenie. Sledovacie účty sledujú Bitcoin bez uložených podpisových kľúčov. Všetky slová na obnovenie drž v súkromí a zadávaj ich len na obrazovke obnovenia peňaženky, nikdy nie Salovi.';

  @override
  String get salStubLimitOrder =>
      'Limitný príkaz určuje najvyššiu cenu, ktorú zaplatíš pri kúpe, alebo najnižšiu cenu, ktorú prijmeš pri predaji. Môže sa vyplniť čiastočne alebo zostať nevyplnený, ak trh túto cenu nedosiahne.';

  @override
  String get salStubLeverage =>
      'Páka vytvára expozíciu väčšiu ako marža, ktorá pozíciu kryje. Zväčšuje zisky aj straty. K likvidácii môže dôjsť, keď marža už nespĺňa udržiavaciu požiadavku trhu.';

  @override
  String get salStubFunding =>
      'Perpetuálne kontrakty nemajú splatnosť. Platby fundingu medzi long a short pozíciami pomáhajú držať cenu kontraktu blízko referenčnej ceny. Sadzba aj to, kto platí, sa môžu meniť.';

  @override
  String get salStubRecoveryPhrase =>
      'Fráza na obnovenie dokáže obnoviť prístup k peňaženke. Kto ju má, môže peňaženku ovládať. Drž ju v súkromí a nikdy ju nevkladaj do Sala ani do chatu s podporou.';

  @override
  String get salStubApy =>
      'APY vyjadruje ročný výnos vrátane zloženého úročenia. Zobrazená sadzba sa môže zmeniť a nezaručuje budúce výnosy.';

  @override
  String get salStubPredictionMarket =>
      'Na trhu predpovedí sa obchoduje s kontraktmi naviazanými na určenú udalosť. Výsledok určujú zverejnené pravidlá vyhodnotenia trhu. Ceny odrážajú obchodnú aktivitu a nie sú zárukou výsledku.';

  @override
  String get salStubStocksPerps =>
      'Akcia predstavuje vlastnícky podiel v spoločnosti. Perpetuálny kontrakt je derivát bez splatnosti a môže zahŕňať funding a riziko likvidácie. Perpetuál naviazaný na akciu nedáva vlastníctvo akcií spoločnosti.';

  @override
  String get salStubOffline =>
      'Sal teraz nedokáže získať aktuálne verejné informácie. Skús to o chvíľu znova. Stále sa môžeš opýtať všeobecnú otázku o typoch príkazov, páke alebo trhoch predpovedí.';

  @override
  String get salStubLiveUnavailable => 'Živé informácie nie sú dostupné.';

  @override
  String searchNoResultsFor(String query) {
    return 'Žiadne výsledky pre „$query“';
  }

  @override
  String get searchTypeToSearchMarkets => 'Píš a hľadaj trhy';

  @override
  String get searchMarketsHint => 'Hľadať trhy';

  @override
  String get searchYourWallet => 'Hľadať v peňaženke';

  @override
  String get searchNoMatchingActivity => 'Žiadna zodpovedajúca aktivita';

  @override
  String searchYourPosition(String outcome) {
    return 'Tvoja pozícia · $outcome';
  }

  @override
  String searchMoreWaysToTrade(int count, String ticker) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ešte $count spôsobov, ako obchodovať $ticker',
      few: 'Ešte $count spôsoby, ako obchodovať $ticker',
      one: 'Ešte 1 spôsob, ako obchodovať $ticker',
    );
    return '$_temp0';
  }

  @override
  String get searchSearchingMarkets => 'Hľadajú sa trhy…';

  @override
  String get searchFilterAll => 'Všetko';

  @override
  String get searchSearching => 'Vyhľadávanie…';

  @override
  String get salViewMarket => 'Zobraziť trh';

  @override
  String get salPredictionsMarket => 'Trh Predpovedí';

  @override
  String get salMarket => 'Trh';

  @override
  String get salStockLinkedInvestingMarket =>
      'Trh Investovania naviazaný na akcie';

  @override
  String get salCryptoInvestingMarket => 'Krypto trh Investovania';

  @override
  String get salSpotMarket => 'Spotový trh';

  @override
  String get salStockLinkedSpotMarket => 'Spotový trh naviazaný na akcie';

  @override
  String get salInvestingMarket => 'Trh Investovania';

  @override
  String salSemanticsLabel(String label) {
    return 'Sal. $label';
  }

  @override
  String get salSectionPublicActivity => 'Verejná aktivita';

  @override
  String get salMarkPrice => 'Mark cena';

  @override
  String get salResolutionRules => 'Pravidlá vyhodnotenia';

  @override
  String get salStockLinkedDisclaimer =>
      'Produkt naviazaný na akcie, nie vlastníctvo podkladových akcií.';

  @override
  String salAsOf(String date) {
    return 'K $date';
  }

  @override
  String get salShowLess => 'Zobraziť menej';

  @override
  String salShowMore(int count) {
    return 'Zobraziť ďalšie ($count)';
  }

  @override
  String salTransactionDate(String date) {
    return 'Transakcia: $date';
  }

  @override
  String salDisclosedDate(String date) {
    return 'Zverejnené: $date';
  }

  @override
  String get salCouldNotOpenSource => 'Tento zdroj sa nepodarilo otvoriť.';

  @override
  String get tnPredictionWon => 'Predpoveď vyhrala';

  @override
  String get tnPredictionLost => 'Predpoveď prehrala';

  @override
  String get tnPredictionSettled => 'Predpoveď vyrovnaná';

  @override
  String get tnPredictionBought => 'Predpoveď kúpená';

  @override
  String get tnPredictionSold => 'Predpoveď predaná';

  @override
  String get tnTradeClosedProfit => 'Obchod uzavretý so ziskom';

  @override
  String get tnTradeClosed => 'Obchod uzavretý';

  @override
  String get tnClosingFill => 'Uzatváracie vyplnenie';

  @override
  String get tnSettlementPayout => 'Výplata pri vyrovnaní';

  @override
  String get tnPositionCostBasis => 'Nákladová báza pozície';

  @override
  String get tnReturnLessCost => 'Výnos mínus nákladová báza';

  @override
  String get tnProfitDetails => 'Detaily zisku';

  @override
  String get tnFeesMayAffect => 'Ďalšie poplatky môžu ovplyvniť čistý zisk';

  @override
  String get tnResult => 'Výsledok';

  @override
  String get tnCheckClaimStatus => 'Stav vyzdvihnutia skontroluješ v Pozíciách';

  @override
  String get tnNetProfit => 'Čistý zisk';

  @override
  String get tnTradingPnl => 'Obchodné zisky';

  @override
  String get tnAllTradingFees => 'Všetky obchodné poplatky';

  @override
  String get tnFunding => 'Prijatý / zaplatený funding';

  @override
  String get tnIncludes => 'Zahŕňa';

  @override
  String get tnIncludesAllCloses =>
      'Otvorenie, čiastočné uzavretia a konečné uzavretie';

  @override
  String get tnClosedPnlExchange => 'Uzavreté zisky (burza)';

  @override
  String get tnFillFee => 'Poplatok za vyplnenie';

  @override
  String get tnFilledSize => 'Vyplnená veľkosť';

  @override
  String get tnFillPrice => 'Cena vyplnenia';

  @override
  String get tnAccounting => 'Účtovanie';

  @override
  String get tnSeeTradeHistory =>
      'Všetky poplatky a funding nájdeš v histórii obchodov';

  @override
  String get tnClaimCredited => 'Vyzdvihnutie pripísané';

  @override
  String get tnAverageFillPrice => 'Priemerná cena vyplnenia';

  @override
  String get tnTransaction => 'Transakcia';

  @override
  String get tnFullPosition => 'Celá pozícia';

  @override
  String get tnPrediction => 'Predpoveď';

  @override
  String txValueAtTx(String value, String change) {
    return 'Hodnota pri transakcii: $value  ($change %)';
  }

  @override
  String get txTypeToken => 'Token';

  @override
  String get txTypeOnChainWithdrawal => 'On-chain výber';

  @override
  String get txTypeOnChain => 'On-chain';

  @override
  String get txTypeUnknown => 'Neznáme';

  @override
  String get openInvestPlacementFailed => 'Zadanie zlyhalo';

  @override
  String get openInvestUpdatingPosition => 'Aktualizuje sa pozícia…';

  @override
  String get openInvestOpenPredictions => 'Otvorené predpovede';

  @override
  String get openInvestPositionsUnavailable => 'Pozície nie sú dostupné';

  @override
  String get openInvestNoOpenPredictions => 'Žiadne otvorené predpovede';

  @override
  String get openInvestNoOpenInvestments => 'Žiadne otvorené investície';

  @override
  String openInvestHeld(String amount) {
    return 'Držané: $amount';
  }

  @override
  String get walletNotFound => 'Peňaženka sa nenašla';

  @override
  String get settingsSupportInfo => 'Info pre podporu';

  @override
  String get settingsAppVersion => 'Verzia aplikácie';

  @override
  String get settingsAffiliateId => 'Číslo používateľa';

  @override
  String get settingsAffiliateIdNotRegistered => 'Zatiaľ neregistrované';

  @override
  String get feeVendorLightningRouting => 'Lightning smerovanie';

  @override
  String liveSince(String time) {
    return 'od $time';
  }

  @override
  String get jadeBluetoothPermission =>
      'Povolenie Bluetooth bolo zamietnuté. Povoľ ho v Nastaveniach.';

  @override
  String get jadeBluetoothOff =>
      'Bluetooth nie je dostupný. Zapni Bluetooth a skús to znova.';

  @override
  String get jadeScanFailed =>
      'Vyhľadávanie cez Bluetooth zlyhalo. Skús to znova.';

  @override
  String get jadeDisconnected =>
      'Jade sa odpojil. Znova ho pripoj a skús to znova.';

  @override
  String get jadePinAuthFailed => 'Overenie PIN zlyhalo. Skús to znova.';

  @override
  String get jadeNotConnected => 'Jade nie je pripojený ani overený';

  @override
  String get jadeCancelledOnDevice =>
      'Operácia bola zrušená na zariadení Jade.';

  @override
  String get jadeBadParams =>
      'Do Jade boli odoslané neplatné parametre. Skús to znova.';

  @override
  String get jadeCommunicationError =>
      'Chyba komunikácie s Jade. Pripoj ho znova.';

  @override
  String get jadeLocked => 'Jade nie je odomknutý. Zadaj PIN.';

  @override
  String get jadeWrongPin =>
      'Nesprávny PIN. Pozor: 3 neúspešné pokusy zariadenie resetujú.';

  @override
  String get jadeNotAJade =>
      'Zariadenie nie je Blockstream Jade. Skontroluj zariadenie.';

  @override
  String get jadeNotFound =>
      'Nenašiel sa žiadny Jade. Skontroluj:\n1. Jade je zapnutý\n2. Bluetooth je zapnutý na Jade aj v telefóne\n\nTip: xpub môžeš naskenovať aj v režime QR.';

  @override
  String get jadePinServerUnreachable =>
      'PIN server nie je dostupný. Skontroluj internet alebo použi režim QR.';

  @override
  String get jadePinServerEmpty =>
      'PIN server vrátil prázdnu odpoveď. Skontroluj internetové pripojenie alebo skús režim QR.';

  @override
  String get jadePinServerBlockstream =>
      'PIN server Blockstream nie je dostupný. Skontroluj internetové pripojenie alebo použi radšej režim QR.';

  @override
  String get betConfirmedAppearing =>
      'Potvrdené. Zobrazuje sa v tvojich predpovediach…';

  @override
  String get hlDepositArrivedPricesMoved =>
      'Tvoj vklad dorazil. Ceny sa od potvrdenia pohli. Otvor príkaz znova a zadaj ho.';

  @override
  String get hlFundsTimeout => 'Prostriedky nedorazili včas. Skús to znova.';

  @override
  String get betAutofireFundsTimeout =>
      'Tvoje prostriedky sú v bezpečí v zostatku Polymarket, ale predpoveď sa nepodarilo zadať automaticky. Otvor Predpovede a ťukni na opätovné zadanie. Malo by to byť okamžité.';

  @override
  String get betAutofireBookUnavailable =>
      'Na zadanie predpovede sa nepodarilo spojiť s Polymarket. Tvoje prostriedky sú v bezpečí v zostatku Polymarket. Skús to znova.';

  @override
  String get moveInvestingDepositsUnavailable =>
      'Vklady do Investovania sú dočasne nedostupné.';

  @override
  String get movePredictionsWalletNotReady =>
      'Peňaženka Predpovedí ešte nie je pripravená.';

  @override
  String get predictionsUnreachableNothingSent =>
      'Predpovede teraz nie sú dostupné. Nič sa neodoslalo. Skontrolujte pripojenie a skúste to znova.';

  @override
  String get moveDepositRouteUnavailable =>
      'Táto cesta vkladu je dočasne nedostupná. Skús to neskôr.';

  @override
  String get moveWalletNotReady =>
      'Peňaženka ešte nie je pripravená. Skús to o chvíľu znova.';

  @override
  String get moveSelectCurrency => 'Vybrať menu';

  @override
  String get moveLedgerMakeFundsAvailable =>
      'Otvor Predpovede, vyber Sprístupniť prostriedky a potvrď na Ledgeri.';

  @override
  String get moveEstimatedConversionCost => 'Odhadované náklady na konverziu';

  @override
  String get moveNotQuoted => 'Bez ponuky';

  @override
  String get moveCashAppMayCharge => 'Cash App môže účtovať ďalšie poplatky.';

  @override
  String get moveAvailableCaption => 'dostupné';

  @override
  String moveFeeAbout(String amount) {
    return 'Poplatok približne $amount';
  }

  @override
  String moveActionWithAmount(String action, String amount) {
    return '$action $amount';
  }

  @override
  String moveAmountFrom(String amount, String source) {
    return '$amount z: $source';
  }

  @override
  String moveAmountTo(String amount, String destination) {
    return '$amount do: $destination';
  }

  @override
  String get moveBankComingSoon => 'Bankové prevody už čoskoro.';

  @override
  String get moveShownBeforeSigning => 'Zobrazí sa pred podpisom';

  @override
  String get movePurchaseFee => 'Poplatok za nákup';

  @override
  String get moveAddFunds => 'Pridať prostriedky';

  @override
  String get moveHintAWallet => 'peňaženku';

  @override
  String moveHintTwo(String first, String second) {
    return '$first alebo $second';
  }

  @override
  String moveHintFrom(String list) {
    return 'Vyber, odkiaľ peniaze pôjdu: $list.';
  }

  @override
  String get moveBuyFrom => 'Kúpiť z';

  @override
  String get moveMoveFrom => 'Presunúť z';

  @override
  String get moveMoveTo => 'Presunúť do';

  @override
  String get moveSelectedBadge => 'VYBRANÉ';

  @override
  String durationShortMinutes(int count) {
    return '$count min';
  }

  @override
  String get predictLiveRound => 'Živé kolo';

  @override
  String predictUpOrDown(String asset, int minutes) {
    return '$asset Hore alebo Dole $minutes min';
  }

  @override
  String predictTargetPrice(String price) {
    return 'Cieľ $price';
  }

  @override
  String get predictPastRounds => 'Predchádzajúce kolá';

  @override
  String get predictNoOpenMarketsCategory =>
      'V tejto kategórii teraz nie sú otvorené trhy';

  @override
  String predictSharesCount(String count) {
    return 'Podiely: $count';
  }

  @override
  String predictStartsIn(String time) {
    return 'Začína o $time';
  }

  @override
  String predictLiveEndsIn(String time) {
    return 'Naživo · Končí o $time';
  }

  @override
  String predictEndsIn(String time) {
    return 'Končí o $time';
  }

  @override
  String get predictYesChance => 'Šanca na Áno';

  @override
  String predictOutcomeLeading(String outcome) {
    return '$outcome vedie';
  }

  @override
  String get betSlipBalanceUpdating => 'Aktualizuje sa zostatok…';

  @override
  String betSlipAvailableAmount(String amount) {
    return 'Dostupné $amount';
  }

  @override
  String get betSlipAdvancedTitle => 'Rozšírená predpoveď';

  @override
  String betSlipLimitAt(String price) {
    return 'Limit · $price';
  }

  @override
  String get betSlipLimitExplainer =>
      'Čaká na tvojej cene, kým sa nevyplní alebo ho nezrušíš. Nemusí sa vyplniť nikdy.';

  @override
  String betSlipMarketExplainer(String slippage) {
    return 'Vyplní sa hneď za aktuálnu trhovú cenu. Ak sa cena pred vykonaním pohne, zaplatíš najviac o $slippage % viac.';
  }

  @override
  String get slipExpertSettings => 'Expertné nastavenia';

  @override
  String get betSlipEstimatedShares => 'Odhadované podiely';

  @override
  String get betSlipFromPredictions => 'Z Predpovedí';

  @override
  String marketCardStartsIn(String time) {
    return 'Začína o $time';
  }

  @override
  String marketCardStartsOn(String date) {
    return 'Začína $date';
  }

  @override
  String get marketCardSoon => 'čoskoro';

  @override
  String get pmOrdersConnectLedger =>
      'Na načítanie príkazov pripoj pre tento Ledger obchodovanie v Predpovediach.';

  @override
  String get pmOrdersCancelAllFailed =>
      'Všetky príkazy sa nepodarilo zrušiť. Skús to znova.';

  @override
  String get ordersCancelAll => 'Zrušiť všetky';

  @override
  String get betHistoryTitle => 'História predpovedí';

  @override
  String get betHistoryEmpty => 'Zatiaľ žiadne predpovede';

  @override
  String get betHistoryEmptyBody =>
      'Tu sa zobrazia tvoje zadané, vyhrané a prehrané predpovede.';

  @override
  String groupNoMatchesIn(String title) {
    return 'Žiadne výsledky v $title';
  }

  @override
  String groupSearchIn(String title) {
    return 'Hľadať v $title';
  }

  @override
  String get clearRulesTitle => 'Pravidlá trhu';

  @override
  String get clearRulesUnavailable =>
      'Úplné pravidlá vyhodnotenia sa teraz nepodarilo načítať. Pozíciu môžeš aj tak odstrániť.';

  @override
  String get marketResolved => 'Trh vyhodnotený';

  @override
  String get slipDependsOnPosition => 'Závisí od tvojej otvorenej pozície';

  @override
  String get slipEnterLimitPrice => 'Zadaj limitnú cenu.';

  @override
  String get slipEnterStartEndPrices => 'Zadaj počiatočnú a koncovú cenu.';

  @override
  String get slipScaleMinOrders =>
      'Rozložený príkaz potrebuje aspoň 2 príkazy.';

  @override
  String get slipTwapDurationRange => 'Trvanie musí byť od 5 minút do 7 dní.';

  @override
  String get slipEnterTriggerPrice => 'Zadaj spúšťaciu cenu.';

  @override
  String get slipTpAboveEntry => 'Take-profit musí byť nad vstupom.';

  @override
  String get slipTpBelowEntry => 'Take-profit musí byť pod vstupom.';

  @override
  String get slipSlBelowEntry => 'Stop-loss musí byť pod vstupom.';

  @override
  String get slipSlAboveEntry => 'Stop-loss musí byť nad vstupom.';

  @override
  String get slipTrailingBelow100 => 'Zadaj trailing vzdialenosť pod 100 %.';

  @override
  String get slipEnterTrailingDistance => 'Zadaj trailing vzdialenosť.';

  @override
  String get slipEnterActivationPrice => 'Zadaj aktivačnú cenu.';

  @override
  String slipYouHold(String size, String coin, String value) {
    return 'Držíš $size $coin ($value).';
  }

  @override
  String slipYouHoldNone(String coin) {
    return 'Nedržíš žiadne $coin na predaj.';
  }

  @override
  String get slipWaitingForPrice => 'Čaká sa na cenu…';

  @override
  String slipAdvancedTitle(String side, String coin) {
    return '$side $coin · Rozšírené';
  }

  @override
  String get slipMarketOrder => 'Trhový príkaz';

  @override
  String get slipLimitOrder => 'Limitný príkaz';

  @override
  String get slipReduceOnly => 'Len znížiť';

  @override
  String get slipTakeProfitStopLoss => 'Take profit / stop loss';

  @override
  String get slipPostOnly => 'Len post';

  @override
  String slipMaxSlippageSummary(String percent) {
    return 'Max. sklz $percent %';
  }

  @override
  String get slipScaleOrder => 'Rozložený príkaz';

  @override
  String get slipStopLimit => 'Stop limit';

  @override
  String get slipStopMarket => 'Stop market';

  @override
  String get slipTakeLimit => 'Take limit';

  @override
  String get slipTakeMarket => 'Take market';

  @override
  String get slipTwapOrder => 'TWAP príkaz';

  @override
  String get slipScale => 'Rozložený';

  @override
  String get slipProtectPosition => 'Chrániť túto pozíciu';

  @override
  String get slipAttachTrailing => 'Pripojiť trailing stop';

  @override
  String get slipTrailingExplainLong =>
      'Sleduje maximum a predá pozíciu, keď cena klesne o tvoju vzdialenosť. Zadá sa hneď, ako sa príkaz vyplní.';

  @override
  String get slipTrailingExplainShort =>
      'Sleduje minimum a spätne kúpi pozíciu, keď cena stúpne o tvoju vzdialenosť. Zadá sa hneď, ako sa príkaz vyplní.';

  @override
  String get slipPercent => 'Percentá';

  @override
  String get slipDistancePercent => 'Vzdialenosť (%)';

  @override
  String get slipDistance => 'Vzdialenosť';

  @override
  String get slipActivationPrice => 'Aktivačná cena';

  @override
  String get slipStartFollowingAtPrice => 'Začať sledovať od ceny';

  @override
  String slipTrailingNotPlaced(String reason) {
    return 'Príkaz sa vyplnil, ale trailing stop sa nezadal: $reason';
  }

  @override
  String get slipCross => 'Krížová';

  @override
  String get slipIsolated => 'Izolovaná';

  @override
  String slipMaxLeverage(String leverage) {
    return 'Max. ${leverage}x';
  }

  @override
  String get slipIsolatedOnly =>
      'Len izolovaná marža. Tento trh nepodporuje krížovú maržu.';

  @override
  String slipHeld(String amount) {
    return 'Držané: $amount';
  }

  @override
  String get slipTotalMargin => 'Celková marža';

  @override
  String get slipStartPrice => 'Počiatočná cena';

  @override
  String get slipEndPrice => 'Koncová cena';

  @override
  String get slipNumberOfOrders => 'Počet príkazov';

  @override
  String get slipTwapMinutes => 'Trvanie (minúty, min. 5)';

  @override
  String get slipRandomizeTiming => 'Náhodné načasovanie čiastkových príkazov';

  @override
  String get slipTriggerPrice => 'Spúšťacia cena';

  @override
  String get slipPostOnlyOption => 'Len post (maker, ALO)';

  @override
  String get slipReduceOnlyOption => 'Len znížiť (nikdy neotvorí novú pozíciu)';

  @override
  String get slipTimeInForce => 'Platnosť príkazu';

  @override
  String get slipAttachTpSl => 'Pripojiť take-profit / stop-loss';

  @override
  String get slipTakeProfitPrice => 'Cena take-profit';

  @override
  String get slipStopLossPrice => 'Cena stop-loss';

  @override
  String get slipVerbBuys => 'kúpi';

  @override
  String get slipVerbSells => 'predá';

  @override
  String get slipVerbGoesLong => 'otvorí long na';

  @override
  String get slipVerbGoesShort => 'otvorí short na';

  @override
  String get slipMarginCross => 'krížová';

  @override
  String get slipMarginIsolated => 'izolovaná';

  @override
  String slipLeverageSuffix(String leverage, String mode) {
    return ' s pákou ${leverage}x, marža: $mode';
  }

  @override
  String get slipReduceSentence =>
      ' Pozíciu môže len znížiť, nikdy neotvorí novú.';

  @override
  String get slipTpSlSentence =>
      ' Je pripojený take-profit a stop-loss, ktoré pri dosiahnutí uzavrú pozíciu.';

  @override
  String slipAction(String verb, String coin, String leverage) {
    return '$verb $coin$leverage';
  }

  @override
  String slipSliceAction(String verb, String coin, String leverage) {
    return '$verb časť $coin$leverage';
  }

  @override
  String slipExplainMarket(String slippage, String action, String extra) {
    return 'Vykoná sa hneď za najlepšiu dostupnú cenu, najviac $slippage % od aktuálnej ceny. Príkaz $action.$extra';
  }

  @override
  String get slipTifIoc => ' Čokoľvek sa nevyplní hneď, sa zruší.';

  @override
  String get slipTifAlo =>
      ' Vždy len čaká v knihe príkazov (len post), takže platí poplatok pre maker.';

  @override
  String get slipTifGtc =>
      ' Čaká v knihe príkazov, kým sa nevyplní alebo nezruší.';

  @override
  String slipExplainLimit(String price, String action, String extra) {
    return 'Čaká na cene $price a vyplní sa len za túto alebo lepšiu cenu. Príkaz $action.$extra';
  }

  @override
  String slipExplainScale(
      int count, String start, String end, String action, String extra) {
    return 'Zadá limitné príkazy ($count) rozložené medzi $start a $end. Každý $action.$extra';
  }

  @override
  String slipExplainTwap(int minutes, String action, String extra) {
    return 'Rozdelí príkaz na malé trhové príkazy počas $minutes min, aby sledoval priemernú cenu. Príkaz $action.$extra';
  }

  @override
  String slipExplainStopMarket(
      String coin, String trigger, String action, String extra) {
    return 'Počká, kým sa $coin bude obchodovať za $trigger, a potom pošle trhový príkaz, ktorý $action.$extra';
  }

  @override
  String slipExplainStopLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return 'Počká, kým sa $coin bude obchodovať za $trigger, a potom zadá limitný príkaz za $limit, ktorý $action.$extra';
  }

  @override
  String slipExplainTakeMarket(
      String coin, String trigger, String action, String extra) {
    return 'Vyberie zisk: keď $coin dosiahne $trigger, trhový príkaz $action.$extra';
  }

  @override
  String slipExplainTakeLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return 'Vyberie zisk: keď $coin dosiahne $trigger, limitný príkaz za $limit $action.$extra';
  }

  @override
  String get slipPositionValue => 'Hodnota pozície';

  @override
  String get slipEstLiquidation => 'Odh. likvidácia';

  @override
  String get slipNotional => 'Nominálna hodnota';

  @override
  String get slipEstEntry => 'Odh. vstup';

  @override
  String get slipRange => 'Rozpätie';

  @override
  String slipLegsCount(int count) {
    return 'Príkazy: $count';
  }

  @override
  String get slipOver => 'Počas';

  @override
  String slipMinutesValue(int minutes) {
    return '$minutes min';
  }

  @override
  String get slipTrigger => 'Spúšťač';

  @override
  String get slipLiqNoteCross =>
      'Odhad z vlastného kapitálu účtu, tvojej páky a udržiavacej marže Hyperliquid (polovica počiatočnej marže pri maximálnej páke). Ovplyvňujú ho iné pozície, poplatky a funding. Konečnú hodnotu určí platforma po vykonaní.';

  @override
  String get slipLiqNoteIsolated =>
      'Odhad z tvojej marže, tvojej páky a udržiavacej marže Hyperliquid (polovica počiatočnej marže pri maximálnej páke). Ovplyvňujú ho poplatky, funding a pásma veľkých pozícií. Konečnú hodnotu určí platforma po vykonaní.';

  @override
  String slipWideSpread(String percent) {
    return 'Široký spread: $percent %. Trhové príkazy sa tu môžu vyplniť citeľne ďalej od strednej ceny.';
  }

  @override
  String slipCtaLimit(String side, String coin) {
    return 'Zadať limit $side $coin';
  }

  @override
  String slipCtaScale(int count, String side) {
    return 'Zadať rozložené príkazy $side ($count)';
  }

  @override
  String slipCtaTwap(int minutes) {
    return 'Spustiť TWAP · $minutes min';
  }

  @override
  String get slipCtaStop => 'Zadať stop príkaz';

  @override
  String get slipCtaTakeProfit => 'Zadať take-profit';

  @override
  String get closeMarketUnavailable => 'Trh nie je dostupný. Skús to neskôr.';

  @override
  String get closeOrderDetailsUnavailable =>
      'Detaily príkazu pre tento trh nie sú dostupné.';

  @override
  String closeTitle(String coin) {
    return 'Uzavrieť $coin';
  }

  @override
  String closeNowPercent(int percent) {
    return 'Uzavrieť $percent % teraz';
  }

  @override
  String get closeMarketCta => 'Uzavrieť trhovým príkazom';

  @override
  String get closeLimitCta => 'Uzavrieť limitným príkazom';

  @override
  String get closeStopMarketCta => 'Uzavrieť cez stop market';

  @override
  String get closeStopLimitCta => 'Uzavrieť cez stop limit';

  @override
  String get closeTakeMarketCta => 'Uzavrieť cez take market';

  @override
  String get closeTakeLimitCta => 'Uzavrieť cez take limit';

  @override
  String get closeTwapCta => 'Uzavrieť cez TWAP';

  @override
  String get closeTwapMinutes => 'Trvanie (minúty, 5–10080)';

  @override
  String get trailingClose => 'Uzavrieť';

  @override
  String get trailingFollowsLowBuys =>
      'Sleduje minimum a kúpi, keď cena stúpne o tvoju trailing vzdialenosť.';

  @override
  String get trailingFollowsHighSells =>
      'Sleduje maximum a predá, keď cena klesne o tvoju trailing vzdialenosť.';

  @override
  String get trailingDistance => 'Trailing vzdialenosť';

  @override
  String get trailingDistanceUsd => 'Vzdialenosť (USD)';

  @override
  String get trailingActivationPriceUsd => 'Aktivačná cena (USD)';

  @override
  String get trailingPlace => 'Zadať trailing stop';

  @override
  String get hlOrdersEmpty =>
      'Žiadne čakajúce príkazy.\nPríkazy, ktoré sa nevyplnia hneď, sa zobrazia tu.';

  @override
  String get hlOrdersStop => 'Stop';

  @override
  String get hlOrdersReduceOnly => 'Len znížiť';

  @override
  String get hlOrdersTrailingStopMarket => 'Trailing stop market';

  @override
  String get hlNoHistoryYet => 'Zatiaľ bez histórie';

  @override
  String get hlClosePosition => 'Uzavrieť pozíciu';

  @override
  String get hlLongsPayShorts => 'Longy platia shortom';

  @override
  String get hlShortsPayLongs => 'Shorty platia longom';

  @override
  String get hlChartEntry => 'Vstup';

  @override
  String get hlChartLiq => 'Likv.';

  @override
  String hlChartYourEntry(String price) {
    return 'Tvoj vstup $price';
  }

  @override
  String hlChartLiquidationCaption(String price) {
    return 'Likvidácia $price';
  }

  @override
  String get hlPositionYouPutIn => 'Tvoj vklad';

  @override
  String hlPositionLeverage(String leverage) {
    return 'Páka ${leverage}x';
  }

  @override
  String get hlPositionNoLeverage => 'Bez páky';

  @override
  String hlPositionWorthNow(String amount) {
    return 'Teraz má hodnotu $amount';
  }

  @override
  String hlPositionProfit(String amount, String percent) {
    return 'Zisk $amount ($percent)';
  }

  @override
  String hlPositionLoss(String amount, String percent) {
    return 'Strata $amount ($percent)';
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
  String get hlBuyLimit => 'Nákupný limit';

  @override
  String get hlSellLimit => 'Predajný limit';

  @override
  String get hlOrderBookUnavailable => 'Kniha príkazov nie je dostupná';

  @override
  String get hlOrderBook => 'Kniha príkazov';

  @override
  String get hlEmptyBook => 'Prázdna kniha';

  @override
  String get hlSpread => 'Spread';

  @override
  String get hlRecentTrades => 'Nedávne obchody';

  @override
  String get hlWaitingNextTrade => 'Čaká sa na ďalší obchod';

  @override
  String get hlMark => 'Mark';

  @override
  String get hlOpenInterest => 'Otvorené pozície';

  @override
  String get hlFunding => 'Funding';

  @override
  String hlChartBoughtSize(String size) {
    return 'Kúpené $size';
  }

  @override
  String hlChartSoldSize(String size) {
    return 'Predané $size';
  }

  @override
  String get hlChartYouTraded => 'Tvoj obchod tu';

  @override
  String get hlChartYouBought => 'Tvoj nákup tu';

  @override
  String get hlChartYouSold => 'Tvoj predaj tu';

  @override
  String hlChartOpenedLong(String size) {
    return 'Otvorený long $size';
  }

  @override
  String hlChartOpenedShort(String size) {
    return 'Otvorený short $size';
  }

  @override
  String hlChartAddedLong(String size) {
    return 'Pridané k long $size';
  }

  @override
  String hlChartAddedShort(String size) {
    return 'Pridané k short $size';
  }

  @override
  String hlChartReducedLong(String size) {
    return 'Znížený long $size';
  }

  @override
  String hlChartReducedShort(String size) {
    return 'Znížený short $size';
  }

  @override
  String hlChartClosedLong(String size) {
    return 'Uzavretý long $size';
  }

  @override
  String hlChartClosedShort(String size) {
    return 'Uzavretý short $size';
  }

  @override
  String hlChartFlippedLong(String size) {
    return 'Otočené na long $size';
  }

  @override
  String hlChartFlippedShort(String size) {
    return 'Otočené na short $size';
  }

  @override
  String hlChartLiquidatedSize(String size) {
    return 'Zlikvidované $size';
  }

  @override
  String get hlChartYouWentLong => 'Tu si otvoril long';

  @override
  String get hlChartYouWentShort => 'Tu si otvoril short';

  @override
  String get hlChartYouClosedHere => 'Tu si uzavrel';

  @override
  String get hlWithdrawalsUnavailable =>
      'Výbery sú dočasne nedostupné. Skús to neskôr.';

  @override
  String get hlNoMarketsNow => 'Teraz nie sú trhy na zobrazenie';

  @override
  String hlChartFillTitle(String action, String coin, String price) {
    return '$action$coin za $price';
  }

  @override
  String get ledgerSummaryOrder => 'Príkaz';

  @override
  String get ledgerSummaryReduceOnly => 'Len znížiť';

  @override
  String get ledgerSummaryTrailingDistance => 'Trailing vzdialenosť';

  @override
  String get ledgerSummaryActivation => 'Aktivácia';

  @override
  String get ledgerSummaryImmediately => 'Okamžite';

  @override
  String get ledgerSummaryActivationFeeMax =>
      'Aktivačný poplatok siete (maximum)';

  @override
  String get ledgerActionMakeFundsAvailable =>
      'Sprístupniť prostriedky na výber';

  @override
  String get ledgerActionWithdrawToBitcoin =>
      'Vybrať do Bitcoin peňaženky na Ledgeri';

  @override
  String ledgerTrailingStopSubtitle(String side, String size) {
    return '$side · Trailing stop · $size';
  }

  @override
  String get ledgerFiveMinuteMarkets => '5-minútové trhy';

  @override
  String get builderSetAmount => 'Nastaviť sumu';

  @override
  String get builderOrderNotPlaced => 'Príkaz sa nepodarilo zadať.';

  @override
  String get builderBetNotPlaced => 'Predpoveď sa nepodarilo zadať.';

  @override
  String get builderMarketGone => 'Tento trh už nie je dostupný.';

  @override
  String get builderStepBuild => 'Zostaviť portfólio';

  @override
  String get builderStepAmounts => 'Nastaviť sumy';

  @override
  String get builderStepReview => 'Skontrolovať a zadať';

  @override
  String get builderClearSearch => 'Vymazať hľadanie';

  @override
  String get builderSearchCoinsStocks => 'Hľadať mince a akcie';

  @override
  String get builderNoMarketsNow => 'Teraz žiadne trhy.';

  @override
  String get builderNoMarketsFound => 'Nenašli sa žiadne trhy.';

  @override
  String get builderMarketsLoadFailed =>
      'Trhy sa nepodarilo načítať. Skús to neskôr.';

  @override
  String get builderSelectMarkets => 'Vybrať trhy';

  @override
  String builderContinueSelected(int count) {
    return 'Pokračovať · vybrané: $count';
  }

  @override
  String get builderChooseMarkets => 'Vyber trhy a zostav si portfólio.';

  @override
  String get builderReviewPortfolio => 'Skontrolovať portfólio';

  @override
  String builderEditAmountSemantics(String amount) {
    return 'Upraviť sumu, $amount';
  }

  @override
  String builderBuySpot(String coin) {
    return 'Kúpiť $coin · Spot';
  }

  @override
  String get builderRemoveMarket => 'Odstrániť trh';

  @override
  String builderFailedCount(int count) {
    return 'Zlyhalo: $count. Pozri detaily vyššie.';
  }

  @override
  String get builderAllPlaced => 'Všetko bolo zadané.';

  @override
  String builderAddToContinue(String amount) {
    return 'Pokračuj pridaním $amount.';
  }

  @override
  String builderPlacingProgress(int done, int total) {
    return 'Zadáva sa $done z $total';
  }

  @override
  String builderDoneOfTotal(int done, int total) {
    return '$done z $total';
  }

  @override
  String builderDepositTo(String pool) {
    return 'Vložiť do: $pool';
  }

  @override
  String builderPlacePredictions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zadať $count predpovedí',
      few: 'Zadať $count predpovede',
      one: 'Zadať 1 predpoveď',
    );
    return '$_temp0';
  }

  @override
  String builderPlaceOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zadať $count príkazov',
      few: 'Zadať $count príkazy',
      one: 'Zadať 1 príkaz',
    );
    return '$_temp0';
  }

  @override
  String builderAvailableIn(String amount, String pool) {
    return '$pool: dostupné $amount';
  }

  @override
  String get importEnterXpub => 'Zadaj xPub';

  @override
  String get importInvalidXpub => 'Neplatný formát rozšíreného verejného kľúča';

  @override
  String importAlreadyImported(String name) {
    return 'Táto peňaženka je už importovaná ako \"$name\"';
  }

  @override
  String get importEnterAddress => 'Zadaj Bitcoin adresu';

  @override
  String get importInvalidAddress => 'Neplatný formát Bitcoin adresy';

  @override
  String get pdfNotTaxShort =>
      'Nie je to daňový doklad. Len na osobnú orientáciu.';

  @override
  String pdfPage(String number) {
    return 'Strana $number';
  }

  @override
  String pdfPageOf(String number, String count) {
    return 'Strana $number z $count';
  }

  @override
  String get pdfTotalReceived => 'Prijaté spolu';

  @override
  String get pdfTotalSent => 'Odoslané spolu';

  @override
  String get pdfNetFlow => 'Čistý tok';

  @override
  String get pdfOpeningBalance => 'Počiatočný zostatok';

  @override
  String pdfBefore(String date) {
    return 'Pred $date';
  }

  @override
  String get pdfStartOfHistory => 'Začiatok histórie';

  @override
  String get pdfClosingBalance => 'Konečný zostatok';

  @override
  String get pdfOpeningPlusNet => 'Počiatočný zostatok plus čistý tok';

  @override
  String get pdfFeesPaid => 'Zaplatené poplatky';

  @override
  String pdfPlusVenueFees(String amount) {
    return 'Plus poplatky platforiem $amount';
  }

  @override
  String get pdfInvestingRealizedPnl => 'Realizovaný Z/S v Investovaní';

  @override
  String get pdfPredictionsNet => 'Predpovede netto';

  @override
  String get pdfSellsClaimsMinusBets =>
      'Predaje a vyzdvihnutia mínus predpovede';

  @override
  String get pdfPredictionsClaimed => 'Vyzdvihnuté predpovede';

  @override
  String pdfPlacedInBets(String amount) {
    return '$amount vložené do predpovedí';
  }

  @override
  String get pdfLargestTransaction => 'Najväčšia transakcia';

  @override
  String get pdfSummary => 'Súhrn';

  @override
  String get pdfSummaryDesc =>
      'Súčty za obdobie, zostatky, poplatky a realizované výsledky';

  @override
  String get pdfYearlyBreakdown => 'Ročný prehľad';

  @override
  String get pdfYearlyDesc => 'Ročné a štvrťročné súčty podľa kategórie';

  @override
  String get pdfPortfolioOverview => 'Prehľad portfólia';

  @override
  String get pdfPortfolioDesc =>
      'Rozdelenie podľa peňaženiek a typov transakcií';

  @override
  String get pdfActivityAnalysis => 'Analýza aktivity';

  @override
  String get pdfActivityDesc => 'Vzorce objemu a kľúčové metriky';

  @override
  String get pdfActivityLedger => 'Denník aktivity';

  @override
  String get pdfLedgerDesc =>
      'Tabuľky všetkých záznamov za obdobie podľa platformy';

  @override
  String get pdfActivityReport => 'Prehľad aktivity';

  @override
  String pdfPeriodRange(String from, String to) {
    return '$from až $to';
  }

  @override
  String get pdfGenerated => 'Vytvorené';

  @override
  String get pdfWallets => 'Peňaženky';

  @override
  String get pdfTransactions => 'Transakcie';

  @override
  String get pdfDays => 'Dni';

  @override
  String get pdfBtcPrice => 'Cena BTC';

  @override
  String get pdfExecutiveSummary => 'Hlavný súhrn';

  @override
  String get pdfContents => 'Obsah';

  @override
  String pdfCoversOne(String venue) {
    return 'Zahŕňa $venue.';
  }

  @override
  String pdfCoversMany(String list, String last) {
    return 'Zahŕňa $list a $last.';
  }

  @override
  String get pdfYear => 'Rok';

  @override
  String get pdfReceived => 'Prijaté';

  @override
  String get pdfReceivedUsd => 'Prijaté (USD)';

  @override
  String get pdfSent => 'Odoslané';

  @override
  String get pdfSentUsd => 'Odoslané (USD)';

  @override
  String get pdfTxs => 'Tx';

  @override
  String get pdfCategory => 'Kategória';

  @override
  String get pdfValueUsd => 'Hodnota (USD)';

  @override
  String get pdfShare => 'Podiel';

  @override
  String get pdfAnnualSummary => 'Ročný súhrn';

  @override
  String pdfQuarterlyBreakdown(String year) {
    return 'Štvrťročný prehľad ($year)';
  }

  @override
  String get pdfCategoryBreakdown => 'Prehľad podľa kategórie';

  @override
  String get pdfNotTaxTitle => 'Nie je to daňový doklad';

  @override
  String get pdfTaxAdvice =>
      'O povinnostiach pri daňovom priznaní vo svojej jurisdikcii sa poraď s kvalifikovaným daňovým odborníkom. Zobrazené hodnoty transakcií nemusia zodpovedať presnej fiat hodnote v čase každej transakcie.';

  @override
  String get pdfNoActivity => 'Žiadna aktivita';

  @override
  String get pdfNet => 'Netto';

  @override
  String get pdfWallet => 'Peňaženka';

  @override
  String pdfAsOf(String date) {
    return 'K $date';
  }

  @override
  String get pdfWalletAllocation => 'Rozdelenie podľa peňaženiek';

  @override
  String get pdfTransactionTypes => 'Typy transakcií';

  @override
  String get pdfWalletBreakdown => 'Prehľad podľa peňaženiek';

  @override
  String get pdfType => 'Typ';

  @override
  String get pdfBalance => 'Zostatok';

  @override
  String get pdfAllocation => 'Rozdelenie';

  @override
  String get pdfWalletTracked => 'Sledovaná';

  @override
  String get pdfWalletHardware => 'Hardvérová';

  @override
  String get pdfWalletWatchOnly => 'Len sledovanie';

  @override
  String get pdfWalletStandard => 'Štandardná';

  @override
  String get pdfKeyMetrics => 'Kľúčové metriky';

  @override
  String get pdfMostActiveWallet => 'Najaktívnejšia peňaženka';

  @override
  String get pdfMostActiveMonth => 'Najaktívnejší mesiac';

  @override
  String get pdfLargestReceive => 'Najväčší príjem';

  @override
  String get pdfLargestSend => 'Najväčšie odoslanie';

  @override
  String get pdfMedianTx => 'Medián transakcie';

  @override
  String get pdfActiveMonths => 'Aktívne mesiace';

  @override
  String get pdfActivityByDay => 'Aktivita podľa dní';

  @override
  String pdfLedgerIntro(String from, String to) {
    return '$from až $to. Výmeny a bankové objednávky zobrazujú obe aktíva. Ich vyrovnávacie prevody sú uvedené samostatne.';
  }

  @override
  String get pdfLedgerContinued => 'Denník aktivity (pokračovanie)';

  @override
  String get pdfDate => 'Dátum';

  @override
  String get pdfMarket => 'Trh';

  @override
  String get pdfDetails => 'Detaily';

  @override
  String get pdfAmountUsd => 'Suma (USD)';

  @override
  String get pdfAmount => 'Suma';

  @override
  String get pdfRealizedPnl => 'Realizovaný Z/S';

  @override
  String get pdfFiatUsd => 'Fiat (USD)';

  @override
  String get pdfFee => 'Poplatok';

  @override
  String get pdfStatus => 'Stav';

  @override
  String get pdfNoBalanceData => 'Žiadne údaje o zostatku';

  @override
  String get pdfWeekdaysShort => 'Po,Ut,St,Št,Pi,So,Ne';

  @override
  String get pdfVenueInvesting => 'Investovanie (Hyperliquid)';

  @override
  String get pdfVenuePredictions => 'Predpovede (Polymarket)';

  @override
  String get pdfOther => 'Ostatné';

  @override
  String pdfRowSent(String rail) {
    return '$rail odoslané';
  }

  @override
  String pdfRowReceived(String rail) {
    return '$rail prijaté';
  }

  @override
  String pdfRowPurchase(String provider) {
    return 'Nákup $provider';
  }

  @override
  String pdfRowSwap(String provider) {
    return 'Výmena $provider';
  }

  @override
  String get pdfRowUnclaimedDeposit => 'Nevyzdvihnutý vklad';

  @override
  String get pdfRowBankPurchase => 'Nákup cez banku';

  @override
  String get pdfRowBankWithdrawal => 'Výber do banky';

  @override
  String get pdfRowBitcoinDeposit => 'Vklad Bitcoinu';

  @override
  String get pdfRowPredictionsReceived => 'Prijaté v Predpovediach';

  @override
  String get pdfRowPredictionsDeposit => 'Vklad do Predpovedí';

  @override
  String get pdfRowPredictionsWithdrawal => 'Výber z Predpovedí';

  @override
  String get pdfRowPredictionsBuy => 'Nákup v Predpovediach';

  @override
  String get pdfRowPredictionsSell => 'Predaj v Predpovediach';

  @override
  String get pdfRowPredictionsClaim => 'Vyzdvihnutie v Predpovediach';

  @override
  String get pdfCatExchange => 'Výmena';

  @override
  String get pdfStatusConfirmed => 'Potvrdená';

  @override
  String get pdfStatusPending => 'Čaká';

  @override
  String get pdfStatusUnclaimed => 'Nevyzdvihnutá';

  @override
  String get pdfStatusCompleted => 'Dokončená';

  @override
  String get pdfStatusFilled => 'Vyplnená';

  @override
  String get pdfStatusFailed => 'Zlyhala';

  @override
  String pdfFillsFees(int count, String fees) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vyplnení',
      few: '$count vyplnenia',
      one: '1 vyplnenie',
    );
    return '$_temp0, poplatky $fees';
  }

  @override
  String pdfEntriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count záznamov',
      few: '$count záznamy',
      one: '1 záznam',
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
      other: '$count transakcií',
      few: '$count transakcie',
      one: '1 transakcia',
    );
    return '$_temp0';
  }

  @override
  String pdfEntriesNet(String entries, String net) {
    return '$entries, netto $net';
  }

  @override
  String get pdfDisclaimer =>
      'Tento prehľad slúži len na osobnú orientáciu. Nie je to daňový doklad a môže byť neúplný alebo nepresný.';

  @override
  String pdfShareSubject(String disclaimer) {
    return 'Prehľad aktivity kute. $disclaimer';
  }

  @override
  String get hlChartRangeMax => 'Max.';

  @override
  String get hlBookPrice => 'Cena';

  @override
  String get hlBookSize => 'Veľkosť';

  @override
  String get hl24hHigh => '24h maximum';

  @override
  String get hl24hLow => '24h minimum';

  @override
  String get hl24hVolume => '24h objem';

  @override
  String hlFundingIn(int minutes) {
    return 'o $minutes min';
  }

  @override
  String hlFundingRateLine(String payer, String hourly, String annual) {
    return '$payer $hourly/h (≈ $annual ročne)';
  }

  @override
  String get chartIndFundingNote => 'Platby medzi long a short';

  @override
  String chartFundingNow(String hourly, String annual, String countdown) {
    return '$hourly/h (≈ $annual ročne) · $countdown';
  }

  @override
  String chartFundingCumulative(String value) {
    return 'Kumulatívne $value';
  }

  @override
  String get chartFundingEmpty => 'Pre tieto dátumy nie je funding';

  @override
  String get chartFundingError => 'Funding sa nepodarilo načítať';

  @override
  String get hlWideSpreadAck =>
      'Rozumiem, že tento trh má teraz veľmi široký spread.';

  @override
  String hlTwapOver(String size, int minutes) {
    return 'TWAP · $size počas $minutes min';
  }

  @override
  String get ledgerNoPositionsYet => 'Zatiaľ žiadne pozície';

  @override
  String get pdfFooterTagline => 'kute. Nekustodiálna Bitcoin peňaženka.';

  @override
  String get psbtShareText => 'Podpíš túto transakciu';

  @override
  String get usdSendAddressUnsupported =>
      'Na túto adresu sa doláre poslať nedajú.';

  @override
  String get usdSendConvertedFromDollars => 'Zmenené z tvojich dolárov';

  @override
  String get polyPillTrending => 'Trendy';

  @override
  String get polyPillBreaking => 'Najnovšie';

  @override
  String get polyPillNew => 'Nové';

  @override
  String get polyPillLive => 'Naživo';

  @override
  String get polyPillPolitics => 'Politika';

  @override
  String get polyPillSports => 'Šport';

  @override
  String get polyPillCrypto => 'Krypto';

  @override
  String get polyPillEconomy => 'Ekonomika';

  @override
  String get polyPillWorld => 'Svet';

  @override
  String get polyPillMore => 'Viac';

  @override
  String get polySubAll => 'Všetko';

  @override
  String get polySub5m => '5 min';

  @override
  String get polySub15m => '15 min';

  @override
  String get polySub1h => '1 hodina';

  @override
  String get polySub4h => '4 hodiny';

  @override
  String get polySubDaily => 'Denné';

  @override
  String get polySubWeekly => 'Týždenné';

  @override
  String get polySubMonthly => 'Mesačné';

  @override
  String get polySubYearly => 'Ročné';

  @override
  String get polySubPreMarket => 'Pred otvorením';

  @override
  String get polySubFutures => 'Futures';

  @override
  String get polySubFinance => 'Financie';

  @override
  String get polyPillEsports => 'Esport';

  @override
  String get polyPillGeopolitics => 'Geopolitika';

  @override
  String get polyPillTech => 'Technológie';

  @override
  String get polyPillCulture => 'Kultúra';

  @override
  String get polyPillWeather => 'Počasie';

  @override
  String get polyPillMentions => 'Zmienky';

  @override
  String get polyPillElections => 'Voľby';

  @override
  String get polyPillArt => 'Umenie';

  @override
  String get polySubTargets => 'Cieľové ceny';

  @override
  String get polySubInstitutions => 'Inštitúcie';

  @override
  String get polySubIndustry => 'Odvetvie';

  @override
  String get polySubProtocolMetrics => 'Metriky protokolov';

  @override
  String get polySubStocks => 'Akcie';

  @override
  String get polySubEarnings => 'Hospodárske výsledky';

  @override
  String get polySubIndices => 'Indexy';

  @override
  String get polySubCommodities => 'Komodity';

  @override
  String get polySubForex => 'Forex';

  @override
  String get polySubPrivates => 'Súkromné firmy';

  @override
  String get polySubAcquisitions => 'Akvizície';

  @override
  String get polySubIpos => 'IPO';

  @override
  String get polySubFedRates => 'Sadzby Fedu';

  @override
  String get polySubPredictionMarkets => 'Trhy predpovedí';

  @override
  String get polySubTreasuries => 'Štátne dlhopisy';

  @override
  String get polySubKpis => 'KPI';

  @override
  String get polySubTemperature => 'Teplota';

  @override
  String get polySubPrecipitation => 'Zrážky';

  @override
  String get polySubDrought => 'Sucho';

  @override
  String get polySubGlobal => 'Globálne';

  @override
  String get polySubTornadoes => 'Tornáda';

  @override
  String get polySubHurricanes => 'Hurikány';

  @override
  String get polySubEarthquakes => 'Zemetrasenia';

  @override
  String get polySubVolcanoes => 'Sopky';

  @override
  String get polySubPandemics => 'Pandémie';

  @override
  String get polySportSoccer => 'Futbal';

  @override
  String get polySportTennis => 'Tenis';

  @override
  String get polySportCricket => 'Kriket';

  @override
  String get polySportBasketball => 'Basketbal';

  @override
  String get polySportBaseball => 'Bejzbal';

  @override
  String get polySportFootball => 'Americký futbal';

  @override
  String get polySportHockey => 'Hokej';

  @override
  String get polySportRugby => 'Ragby';

  @override
  String get polySportTableTennis => 'Stolný tenis';

  @override
  String get polySportDarts => 'Šípky';

  @override
  String get polySportVolleyball => 'Volejbal';

  @override
  String get polySportHandball => 'Hádzaná';

  @override
  String get polySportGolf => 'Golf';

  @override
  String get polySportCombat => 'Bojové športy';

  @override
  String get polySportMotorsports => 'Motoršport';

  @override
  String get polySportCycling => 'Cyklistika';

  @override
  String get polySportChess => 'Šach';

  @override
  String get polyDayTomorrow => 'Zajtra';

  @override
  String get polyMoreTitle => 'Všetky kategórie';

  @override
  String get polyStatsTitle => 'Štatistiky';

  @override
  String get polyStatEnds => 'Končí';

  @override
  String get polyStatEnded => 'Skončilo';

  @override
  String get polyRulesAndResolution => 'Pravidlá a vyhodnotenie';

  @override
  String polyCardMoveToday(String move) {
    return '$move dnes';
  }

  @override
  String polyCardMoreOutcomes(int count) {
    return '+$count ďalšie';
  }

  @override
  String polyCardMarkets(int count) {
    return 'Trhy: $count';
  }

  @override
  String polyCardVolume(String amount) {
    return '$amount obj.';
  }

  @override
  String get polyCountSoFar => 'Doterajší počet';

  @override
  String get polyCountNow => 'Teraz';

  @override
  String get polyMapRepublican => 'Republikáni';

  @override
  String get polyMapDemocratic => 'Demokrati';

  @override
  String get polyMapIndependent => 'Nezávislí';

  @override
  String get polyMapNotRepublican => 'Nie republikáni';

  @override
  String get polyMapNotDemocratic => 'Nie demokrati';

  @override
  String polyMapRepublicansFavoured(int count, int total) {
    return 'Republikáni vedú v $count z $total štátov';
  }

  @override
  String polyMapDemocratsFavoured(int count, int total) {
    return 'Demokrati vedú v $count z $total štátov';
  }

  @override
  String polyMapYesLeads(int count, int total) {
    return '„Áno“ vedie v $count z $total štátov';
  }

  @override
  String get polyMapNoMarket => 'Žiadny otvorený trh';

  @override
  String get polyMapChanceOfYes => 'Šanca na „Áno“';

  @override
  String get polyMapTapToBuild => 'Ťukni na štáty a zostav si svoju mapu';

  @override
  String get polyMapMostLikely => 'Najpravdepodobnejšia mapa';

  @override
  String get polyMapYourMap => 'Tvoja mapa';

  @override
  String get polyMapNoSuchMap => 'Pre túto mapu nie je žiadny trh';

  @override
  String get polyMapBackToMostLikely => 'Späť na najpravdepodobnejšiu mapu';

  @override
  String polyMapStatePick(String state, String side) {
    return '$state: $side na tvojej mape';
  }

  @override
  String get polyPillWatchlist => 'Sledované';

  @override
  String get polyWatchlistAdd => 'Pridať do sledovaných';

  @override
  String get polyWatchlistRemove => 'Odstrániť zo sledovaných';

  @override
  String get hlWatchlistCreate => 'Vytvoriť zoznam sledovaných';

  @override
  String get hlWatchlistCreateHint =>
      'Vyberte trhy, ktoré sledujete. Investovanie sa bude otvárať na nich.';

  @override
  String get livestreamInMiniPlayer => 'Prehráva sa v mini prehrávači';

  @override
  String polyLivePossession(String team) {
    return '$team má loptu';
  }

  @override
  String get polyMomentumTitle => 'Momentum';

  @override
  String polyPressureLabel(String team) {
    return 'Tlak: $team';
  }

  @override
  String polyPressureCaption(String points, String minutes) {
    return 'Odčítané len z trhových cien: šanca na výhru stúpla o $points bodov za $minutes min bez zmeny skóre.';
  }

  @override
  String polyPressureCaptionTotals(String points, String minutes) {
    return 'Odčítané len z trhových cien: šanca na výhru stúpla o $points bodov za $minutes min bez zmeny skóre a cena Over tiež rastie.';
  }

  @override
  String polyMapsEarlier(String score) {
    return 'Predošlé mapy $score';
  }

  @override
  String get polyGameMoneyline => 'Víťaz';

  @override
  String get polyGameSpread => 'Handicap';

  @override
  String get polyGameTotal => 'Spolu';

  @override
  String get polyMoreMarkets => 'Ďalšie trhy';

  @override
  String get polyGroupHalves => 'Polčasy';

  @override
  String get polyGroupQuarters => 'Štvrtiny';

  @override
  String get polySubStreams => 'Prenosy';

  @override
  String polyGameInPlayDelay(String seconds) {
    return 'Počas živého zápasu čakajú príkazy $seconds s, kým sa dostanú do knihy príkazov.';
  }

  @override
  String get polyMarkerGoal => 'Gól';

  @override
  String get polyMarkerTouchdown => 'TD';

  @override
  String get polyMarkerFieldGoal => 'FG';

  @override
  String get polyMarkerScore => 'Skóre';

  @override
  String get polyMarkerCorrection => 'Skóre opravené';

  @override
  String get polyMarkerFinal => 'Koniec';

  @override
  String polyMarkerFinalOn(String date) {
    return 'Koniec · $date';
  }

  @override
  String polyKickoffToday(String time) {
    return 'Dnes $time';
  }

  @override
  String polyKickoffTomorrow(String time) {
    return 'Zajtra $time';
  }

  @override
  String polyPosEndsTodayAt(String time) {
    return 'Končí dnes o $time';
  }

  @override
  String polyPosEndsTomorrowAt(String time) {
    return 'Končí zajtra o $time';
  }

  @override
  String polyKickoffStartsInMinutes(int minutes) {
    return 'Začína o $minutes min';
  }

  @override
  String get polyMarkerHalfTime => 'Polčas';

  @override
  String get polyMarkerSecondHalf => '2. polčas';

  @override
  String get polyMarkerFullTime => 'Koniec zápasu';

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
    return 'Mapa $number vyhraná';
  }

  @override
  String polyMarkerMapWonBy(String number, String team) {
    return 'Mapa $number pre $team';
  }

  @override
  String polyMarkerApprox(String label) {
    return '$label (približný čas)';
  }

  @override
  String get livestreamMiniPlayer => 'Mini prehrávač';

  @override
  String livestreamOnHost(String host) {
    return 'Naživo na $host';
  }

  @override
  String livestreamNowPlaying(String title) {
    return 'Práve hrá: $title';
  }

  @override
  String get hlPillTrending => 'Trendy';

  @override
  String get hlKindAll => 'Všetko';

  @override
  String get comboCombineTitle => 'Spojiť do jednej predpovede';

  @override
  String get comboCombineSubtitle =>
      'Jedna suma. Vyhrať musí každá časť, za vyššiu výplatu.';

  @override
  String get comboStake => 'Suma';

  @override
  String get comboGettingPrice => 'Zisťuje sa cena';

  @override
  String get comboPaysIfAllWin => 'Vypláca, ak vyhrá každá časť';

  @override
  String get comboMultiplier => 'Násobiteľ';

  @override
  String comboPriceValidFor(int seconds) {
    return 'Cena platí $seconds s';
  }

  @override
  String get comboRefreshingPrice => 'Obnovuje sa cena';

  @override
  String get comboGetNewPrice => 'Získať novú cenu';

  @override
  String get comboNoPrice =>
      'Pre toto kombi teraz nie je cena. Skús inú sumu alebo iné časti.';

  @override
  String get comboPriceFailed => 'Cenu sa nepodarilo získať. Skús to znova.';

  @override
  String get comboTooManyPrices =>
      'Príliš veľa žiadostí o cenu. Počkaj minútu a skús to znova.';

  @override
  String get comboPlace => 'Zadať kombi';

  @override
  String get comboPlaced => 'Kombi zadané';

  @override
  String comboPlacedBody(String amount) {
    return 'Vyplatí $amount, ak vyhrá každá časť.';
  }

  @override
  String get comboSettling =>
      'Tvoje kombi sa vyrovnáva. Budeme to naďalej kontrolovať.';

  @override
  String get comboDeclined =>
      'Cena bola stiahnutá skôr, ako sa kombi vyplnilo. Nič sa neminulo.';

  @override
  String get comboPriceChanged =>
      'Cena sa zmenila. Skontroluj novú cenu a potvrď znova.';

  @override
  String get comboStillSettling =>
      'Predošlé kombi sa ešte vyrovnáva. Skús to o chvíľu znova.';

  @override
  String comboLegsLabel(int count) {
    return 'Kombi · časti: $count';
  }

  @override
  String stepUpReasonCombo(int count) {
    return 'Potvrď kombi · časti: $count';
  }

  @override
  String get stepUpReasonComboClose => 'Potvrď uzavretie kombi';

  @override
  String get combosTitle => 'Kombi';

  @override
  String get comboPotentialPayout => 'Možná výplata';

  @override
  String get comboEstimatedValue => 'Odh. hodnota';

  @override
  String get comboEstimateNote =>
      'Odhad z cien jednotlivých častí. Presnú cenu uvidíš pri uzavretí.';

  @override
  String comboLegsSettled(int settled, int total) {
    return 'Vyhodnotené časti: $settled z $total';
  }

  @override
  String get comboLegWon => 'Vyhral';

  @override
  String get comboLegLost => 'Prehral';

  @override
  String get comboLegOpen => 'Otvorený';

  @override
  String get comboLegVoid => 'Neplatný';

  @override
  String get comboLegs => 'Časti';

  @override
  String get comboChartEstimate => 'Odhadovaná hodnota v čase';

  @override
  String get comboChartUnavailable => 'Pre toto kombi zatiaľ nie je graf';

  @override
  String get comboClose => 'Uzavrieť kombi';

  @override
  String comboCloseFor(String amount) {
    return 'Dostaneš $amount';
  }

  @override
  String get comboCloseExact => 'Presná suma po poplatkoch';

  @override
  String comboClosed(String amount) {
    return 'Kombi uzavreté za $amount';
  }

  @override
  String get comboNoBuyers =>
      'Toto kombi teraz nikto nekupuje. Skús to neskôr.';

  @override
  String comboClaim(String amount) {
    return 'Vyzdvihnúť $amount';
  }

  @override
  String get comboLost => 'Toto kombi prehralo';

  @override
  String get hlOrdersEndedTitle => 'Ukončené platformou Hyperliquid';

  @override
  String get hlOrderEndedMargin =>
      'Zrušený: nebolo dosť marže na jeho udržanie.';

  @override
  String get hlOrderEndedReduceOnly =>
      'Zrušený: mohol len znížiť pozíciu, ktorá už neexistuje.';

  @override
  String get hlOrderEndedSibling =>
      'Zrušený: jeho párový take-profit alebo stop-loss sa vyplnil.';

  @override
  String get hlOrderEndedOiCap =>
      'Zrušený: tento trh dosiahol limit otvorených pozícií.';

  @override
  String get hlOrderEndedDelisted => 'Zrušený: tento trh bol stiahnutý.';

  @override
  String get hlOrderEndedLiquidated => 'Zrušený: pozícia bola zlikvidovaná.';

  @override
  String get hlOrderEndedSelfTrade =>
      'Zrušený: obchodoval by proti inému tvojmu príkazu.';

  @override
  String get hlOrderEndedScheduled => 'Zrušený plánovaným zrušením.';

  @override
  String get hlOrderEndedTriggered =>
      'Spustený: cena bola dosiahnutá a príkaz bol odoslaný.';

  @override
  String get hlOrderEndedRejected => 'Odmietnutý platformou Hyperliquid.';

  @override
  String get hlOrderEndedOther => 'Ukončený platformou Hyperliquid.';

  @override
  String hlBannerFilled(String coin) {
    return 'Príkaz $coin vyplnený';
  }

  @override
  String hlBannerTakeProfit(String coin) {
    return 'Take-profit $coin spustený';
  }

  @override
  String hlBannerStopLoss(String coin) {
    return 'Stop-loss $coin spustený';
  }

  @override
  String hlBannerTriggered(String coin) {
    return 'Podmienený príkaz $coin odoslaný';
  }

  @override
  String hlBannerLiquidated(String coin) {
    return 'Tvoja pozícia $coin bola zlikvidovaná';
  }

  @override
  String hlBannerLiquidationRisk(String coin, String distance, String price) {
    return '$coin je $distance od likvidačnej ceny ($price). Pridaj maržu alebo zníž pozíciu.';
  }

  @override
  String hlBannerFunding(String coin, String amount) {
    return 'Funding $coin je vysoký: tvoja pozícia platí približne $amount denne.';
  }

  @override
  String hlBannerOrderCancelled(String coin, String reason) {
    return 'Príkaz $coin: $reason';
  }

  @override
  String hlNextFundingPay(String time, String amount) {
    return 'Ďalší funding o $time: zaplatíš približne $amount';
  }

  @override
  String hlNextFundingReceive(String time, String amount) {
    return 'Ďalší funding o $time: dostaneš približne $amount';
  }

  @override
  String hlMinutesShort(int count) {
    return '$count min';
  }

  @override
  String hlBannerTakeProfitNear(String coin, String distance, String price) {
    return '$coin je $distance od tvojej ceny take-profit ($price).';
  }

  @override
  String hlBannerStopLossNear(String coin, String distance, String price) {
    return '$coin je $distance od tvojej ceny stop-loss ($price).';
  }

  @override
  String get hlLayerPressure => 'Tlak nákupov/predajov';

  @override
  String get hlLayerPressureNote =>
      'Podiel nákupov a predajov za posledných 5 minút';

  @override
  String get hlLayerBigTrades => 'Veľké obchody';

  @override
  String get hlLayerBigTradesNote =>
      'Nezvyčajne veľké obchody od otvorenia grafu';

  @override
  String get hlLayerOi => 'Signál otvorených pozícií';

  @override
  String get hlLayerOiNote =>
      'Zobrazí sa po 10 minútach na grafe, keď sa prudko pohne';

  @override
  String get hlLayerCrowd => 'Úrovne z Predpovedí';

  @override
  String get hlLayerCrowdNote => 'Šanca na dosiahnutie ceny podľa Predpovedí';

  @override
  String get hlLayerMacro => 'Termíny Fedu a inflácie';

  @override
  String get hlLayerMacroNote =>
      'Ďalšie rozhodnutie Fedu a správa o inflácii v USA';

  @override
  String hlChartCrowdLevel(String percent, String date) {
    return '$percent do $date';
  }

  @override
  String get hlChartFedDecision => 'Rozhodnutie Fedu';

  @override
  String get hlChartUsInflation => 'Inflácia USA';

  @override
  String hlChartOiRising(String percent, int minutes) {
    return 'Otvorené pozície rastú: $percent za $minutes min';
  }

  @override
  String hlChartOiFalling(String percent, int minutes) {
    return 'Otvorené pozície klesajú: $percent za $minutes min';
  }

  @override
  String get hlMarginAdd => 'Pridať maržu';

  @override
  String get hlMarginRemove => 'Odobrať maržu';

  @override
  String get hlMarginAddExplain =>
      'Viac marže posunie likvidačnú cenu ďalej. Berie sa z tvojej dostupnej hotovosti.';

  @override
  String get hlMarginRemoveExplain =>
      'Menej marže posunie likvidačnú cenu bližšie. Vráti sa do tvojej dostupnej hotovosti.';

  @override
  String hlMarginCanAdd(String amount) {
    return 'Dostupné: $amount';
  }

  @override
  String hlMarginCanRemove(String amount) {
    return 'Dá sa odobrať: $amount';
  }

  @override
  String get hlMarginLeverageAfter => 'Páka potom';

  @override
  String get hlMarginTooMuch => 'To je viac, ako môžeš presunúť.';

  @override
  String get hlMarginAdded => 'Marža pridaná';

  @override
  String get hlMarginRemoved => 'Marža odobraná';

  @override
  String hlMarginStepUp(String coin) {
    return 'Zmeniť maržu pre $coin';
  }

  @override
  String get hlPositionMoney => 'Tvoje peniaze v pozícii';

  @override
  String get hlIfYouCloseNow => 'Ak zatvoríš teraz';

  @override
  String get hlMargin => 'Marža';

  @override
  String get hlPositionSizeExplain =>
      'Veľkosť pozície je suma, ktorú ovládaš pákou, nie tvoje peniaze. Po zatvorení dostaneš späť maržu plus zisk alebo stratu.';

  @override
  String get hlLiquidation => 'Likvidácia';

  @override
  String hlLiqAway(String percent) {
    return 'vzdialenosť $percent';
  }

  @override
  String get hlNoLiquidationPrice => 'Bez likvidačnej ceny';

  @override
  String get hlMarginModeAdd => 'Pridať';

  @override
  String get hlMarginModeRemove => 'Odobrať';

  @override
  String hlMarginAddTitle(String coin) {
    return 'Pridať maržu k $coin';
  }

  @override
  String hlMarginRemoveTitle(String coin) {
    return 'Odobrať maržu z $coin';
  }

  @override
  String hlMarginAddSummary(String amount) {
    return 'Pridá $amount z tvojho zostatku Investovania do tejto pozície.';
  }

  @override
  String hlMarginRemoveSummary(String amount) {
    return 'Vezme $amount z tejto pozície späť do tvojho zostatku Investovania.';
  }

  @override
  String hlMarginLiqMoves(String from, String to) {
    return 'Likvidačná cena sa posunie z $from na $to.';
  }

  @override
  String hlMarginCashMoves(String from, String to) {
    return 'Tvoj zostatok Investovania sa zmení z $from na $to.';
  }

  @override
  String hlSlipChangesPosition(String coin) {
    return 'Zmení sa tým aj páka a režim marže tvojej otvorenej pozície $coin.';
  }

  @override
  String hlSlipOiCapWarning(String coin) {
    return '$coin je na limite otvorených pozícií. Príkazy, ktoré pozíciu zväčšujú, môžu byť odmietnuté. Zníženie alebo uzavretie stále funguje.';
  }

  @override
  String get hlRejectTick =>
      'Cena nezodpovedá cenovým krokom tohto trhu. Skús okrúhlejšiu cenu.';

  @override
  String get hlRejectMinNotional => 'Príkaz musí mať hodnotu aspoň \$10.';

  @override
  String get hlRejectReduceOnly =>
      'Tento príkaz môže pozíciu len znížiť, no zväčšil by ju. Pozícia už možno je uzavretá.';

  @override
  String get hlRejectPostOnly =>
      'Príkaz len post nemôže obchodovať okamžite. Posuň cenu ďalej od trhu.';

  @override
  String get hlRejectNoLiquidity =>
      'Za túto cenu nebolo s kým obchodovať. Skús to znova alebo povoľ väčší sklz.';

  @override
  String get hlRejectTpsl =>
      'Cena take-profit alebo stop-loss je na nesprávnej strane aktuálnej ceny.';

  @override
  String get hlRejectOiCap =>
      'Tento trh je na limite otvorených pozícií, preto je zväčšovanie pozícií pozastavené. Znížiť alebo uzavrieť stále môžeš.';

  @override
  String get hlRejectOracle => 'Táto cena je príliš ďaleko od trhovej ceny.';

  @override
  String amountMinimumInline(String amount) {
    return 'Minimum $amount';
  }

  @override
  String get salSource => 'Zdroj';

  @override
  String get portfolioStatVolume => 'Zobchodovaný objem';

  @override
  String get portfolioStatTrades => 'Obchody';

  @override
  String get investingDeposit => 'Vklad do Investovania';

  @override
  String get predictionsDeposit => 'Vklad do Predpovedí';

  @override
  String get walletActionsTitle => 'Finančné centrum';

  @override
  String portfolioCategoryShare(String percent) {
    return '$percent z celku';
  }

  @override
  String get shareHeaderLabel => 'Poslať kamarátovi';

  @override
  String get bragPositionAction => 'Pochváľ sa touto pozíciou';

  @override
  String get bragPositionActionSub => 'Karta s tvojím výsledkom';

  @override
  String get bragPortfolioAction => 'Pochváľ sa svojím portfóliom';

  @override
  String get bragBarLabel => 'Zdieľaj a chváľ sa';

  @override
  String get bragPortfolioBarLabel => 'Zdieľaj portfólio';

  @override
  String get bragPnlBarLabel => 'Zdieľaj zisky';

  @override
  String get bragMyPnl => 'Moje zisky';

  @override
  String bragShareText(String title, String link) {
    return '$title na Kute $link';
  }

  @override
  String get bragMyPortfolio => 'Moje portfólio';

  @override
  String bragHoldingsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count ďalších',
      few: '+$count ďalšie',
      one: '+$count ďalšia',
    );
    return '$_temp0';
  }

  @override
  String get bragCodeLabel => 'Kód';

  @override
  String get bragSinceYouBought => 'Od nákupu';

  @override
  String get bragAboutIt => 'Pochváľ sa tým';

  @override
  String get positionShareCardSub => 'Pošli trh alebo sa pochváľ výsledkom';

  @override
  String get recoverYourAccountTitle => 'Obnov si účet';

  @override
  String get barNeedAmount => 'Zadaj sumu';

  @override
  String get barNeedLowerAmount => 'Zníž sumu';

  @override
  String get barNeedRaiseAmount => 'Zvýš sumu';

  @override
  String get barNeedRecipient => 'Pridaj príjemcu';

  @override
  String get barNeedNetwork => 'Vyber sieť';

  @override
  String get barNeedCoin => 'Vyber mincu';

  @override
  String get barNeedAddress => 'Vlož adresu';

  @override
  String get barNeedValidAddress => 'Skontroluj adresu';

  @override
  String get barNeedTick => 'Zaškrtni políčko a pokračuj';

  @override
  String get barNeedPin => 'Zadaj 6-miestny PIN';

  @override
  String get barNeedPinAgain => 'Zadaj PIN znova';

  @override
  String get barNeedPinCreate => 'Vytvor';

  @override
  String get barNeedName => 'Zadaj meno';

  @override
  String get barNeedCode => 'Zadaj kód';

  @override
  String get barNeedPhrase => 'Zadaj svojich 12 slov';

  @override
  String get passkeyChoiceHaveWallet => 'Už mám peňaženku';

  @override
  String get startLogIn => 'Prihlásiť sa';

  @override
  String get logInChoiceDescription => 'Vyber, ako otvoríš svoju peňaženku.';

  @override
  String get logInWithWords => 'Použi svojich 12 slov';

  @override
  String get barNeedPublicKey => 'Vlož verejný kľúč';

  @override
  String get barNeedNote => 'Napíš poznámku';

  @override
  String get barNeedFee => 'Vyber poplatok';

  @override
  String get barNeedPrice => 'Získava sa cena…';

  @override
  String get barNeedOption => 'Vyber možnosť';

  @override
  String get barNeedWallet => 'Vyber peňaženku';

  @override
  String get barNeedCheckAmount => 'Skontroluj sumu';

  @override
  String get barNeedWait => 'Chvíľku…';

  @override
  String get searchPredictionsOrManageAi =>
      'Hľadaj predpovede alebo spravuj s AI';

  @override
  String get searchInvestmentsOrManageAi =>
      'Hľadaj investície alebo spravuj s AI';

  @override
  String get searchOrManageAi => 'Hľadaj alebo spravuj s AI';

  @override
  String get connectOwnAiTitle => 'Pripoj vlastnú AI';

  @override
  String get connectOwnAiSubtitle =>
      'Nechaj Claude, ChatGPT alebo Grok spravovať tvoju peňaženku';

  @override
  String get financialHubAndSettings => 'Finančné centrum a nastavenia';

  @override
  String get portfolioStatsActive => 'Aktívne';

  @override
  String get portfolioStatsHistoric => 'História';

  @override
  String get portfolioStatAtStake => 'Vložená suma';

  @override
  String get portfolioProfitLoss => 'Zisky';

  @override
  String slipCtaAddTo(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Navýšiť pozíciu long · $amount',
        'other': 'Navýšiť pozíciu short · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaReduce(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Znížiť pozíciu long · $amount',
        'other': 'Znížiť pozíciu short · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaClose(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Zavrieť pozíciu long',
        'other': 'Zavrieť pozíciu short',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaFlip(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Otočiť na long · $amount',
        'other': 'Otočiť na short · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionAdds(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long':
            'Držíte pozíciu long s veľkosťou $size $coin — týmto ju navýšite',
        'other':
            'Držíte pozíciu short s veľkosťou $size $coin — týmto ju navýšite',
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
            'Držíte pozíciu long s veľkosťou $size $coin — týmto ju znížite na $remaining $coin',
        'other':
            'Držíte pozíciu short s veľkosťou $size $coin — týmto ju znížite na $remaining $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionCloses(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long':
            'Držíte pozíciu long s veľkosťou $size $coin — týmto ju zavriete',
        'other':
            'Držíte pozíciu short s veľkosťou $size $coin — týmto ju zavriete',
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
            'Držíte pozíciu long s veľkosťou $size $coin — týmto ju zavriete a otvoríte pozíciu short s veľkosťou $remainder $coin',
        'other':
            'Držíte pozíciu short s veľkosťou $size $coin — týmto ju zavriete a otvoríte pozíciu long s veľkosťou $remainder $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptAddedTo(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Pozícia long navýšená',
        'other': 'Pozícia short navýšená',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptReduced(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Pozícia long znížená · $size $coin',
        'other': 'Pozícia short znížená · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptClosed(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Pozícia long zatvorená',
        'other': 'Pozícia short zatvorená',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptFlipped(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Otočené na long · $size $coin',
        'other': 'Otočené na short · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String get investmentsTotal => 'Investície spolu';

  @override
  String oneBalanceMovingTo(String amount, String venue) {
    return '$amount sa presúva do $venue';
  }

  @override
  String oneBalanceComingBack(String amount, String venue) {
    return '$amount sa vracia z platformy $venue';
  }

  @override
  String oneBalanceWaitingToWithdraw(String amount) {
    return '$amount nedostupné do dokončenia vyrovnania';
  }

  @override
  String oneBalanceIncoming(String amount) {
    return 'Prichádza $amount';
  }

  @override
  String slipAddToInvestments(String amount) {
    return 'Pridať $amount do Dolárov';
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
    return 'Vložiť minimum na $side';
  }

  @override
  String betAmountOnSide(String amount, String side) {
    return '$amount na $side';
  }

  @override
  String slipAddThenOrder(String amount, String order) {
    return 'Pridať $amount · $order';
  }

  @override
  String slipShortOfMinimum(String amount) {
    return 'Do minima chýba $amount';
  }

  @override
  String slipAddsToYourPosition(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Navyšuje tvoju pozíciu Long',
        'other': 'Navyšuje tvoju pozíciu Short',
      },
    );
    return '$_temp0';
  }

  @override
  String betSlipPaysIfYouWin(String side, String amount) {
    return '$side · vyplatí $amount pri výhre';
  }

  @override
  String get slipMoveFee => 'Poplatok za presun';

  @override
  String get slipMoveFromDollars => 'Presun z Dolárov';

  @override
  String get slipMoveFromBitcoin => 'Presun z Bitcoinu';

  @override
  String get slipMoveFromInvesting => 'Presun z Investovania';

  @override
  String get slipMoveFromPredictions => 'Presun z Predpovedí';

  @override
  String get addMoneyToInvestments => 'Pridať peniaze do Dolárov';

  @override
  String get depositFromSpendingWallet => 'Vaša peňaženka na míňanie';

  @override
  String depositFromSpendingWalletWithBalance(String amount) {
    return 'Vaša peňaženka na míňanie · $amount';
  }

  @override
  String get depositFromAnotherWalletSubtitle =>
      'Získajte adresu, na ktorú pošlete doláre';

  @override
  String get portfolioStatOpenPnl => 'Otvorené zisky';

  @override
  String multiMoveSendTitle(String amount) {
    return 'Odoslať $amount';
  }

  @override
  String multiMoveTitle(String amount, String destination) {
    return 'Presunúť $amount do $destination';
  }

  @override
  String multiMoveDeliveredRemaining(String delivered, String remaining) {
    return '$delivered doručené · $remaining zostáva';
  }

  @override
  String get activityPartlyDone => 'Čiastočne hotové';

  @override
  String multiMoveStillIn(String amount, String place) {
    return '$amount zostáva na účte $place';
  }

  @override
  String multiMovePurchaseWaiting(String amount, String balance) {
    return 'Vašich $amount je v $balance. Ťuknutím ich presuniete do Bitcoinu';
  }

  @override
  String multiMoveSendWaiting(String amount, String balance) {
    return 'Vašich $amount je v $balance. Odoslanie neprebehlo';
  }

  @override
  String get usdReceiveDepositNow => 'Vložiť teraz';

  @override
  String get usdReceiveFromYourWallet => 'Z tvojej peňaženky';

  @override
  String get usdReceiveFromAnotherWallet => 'Z inej peňaženky alebo burzy';

  @override
  String get receiveAnotherCrypto => 'Iné krypto';

  @override
  String anotherCryptoCoinsAndMore(String coins) {
    return '$coins a ďalšie';
  }

  @override
  String anotherCryptoCoinsPair(String first, String second) {
    return '$first a $second';
  }

  @override
  String get usdWithdrawToYourWallet => 'Do tvojej peňaženky';

  @override
  String get usdWithdrawToAnotherWallet => 'Do inej peňaženky alebo na burzu';

  @override
  String get usdWithdrawNow => 'Vybrať teraz';

  @override
  String slipStepAddingToInvestments(String amount) {
    return 'Pridávame $amount do Dolárov';
  }

  @override
  String get slipStepPreparingPrediction => 'Pripravujeme tvoju predikciu';

  @override
  String get slipStepPreparingOrder => 'Pripravujeme tvoj príkaz';

  @override
  String slipStepPlacingBet(String amount, String side) {
    return 'Stávka $amount na $side';
  }

  @override
  String slipStepOpeningOrder(String amount, String side, String market) {
    return 'Otvárame $amount $side $market';
  }

  @override
  String get slipStepTakingLonger =>
      'Trvá to dlhšie, ako sa čakalo. Chvíľu strpenia, už je to takmer hotové.';

  @override
  String slipFundingReadyToPlace(String amount) {
    return 'Tvojich $amount je v Dolároch. Ťuknutím zadáš.';
  }

  @override
  String get slipFundingBitcoinBack =>
      'Pridanie do Dolárov sa nepodarilo. Tvoj bitcoin sa vracia.';

  @override
  String get slipFundingPriceMoved => 'Cena sa pohla príliš rýchlo.';

  @override
  String get slipFundingRoundClosed =>
      'Toto kolo sa skončilo skôr, ako dorazili tvoje peniaze.';

  @override
  String slipFundingRoundPriceMoved(String price) {
    return 'Cena sa zmenila na $price, kým sa tvoje peniaze presúvali.';
  }

  @override
  String slipFundingRoundEnded(String amount) {
    return 'Toto kolo sa skončilo, kým sa tvoje peniaze presúvali. Tvojich $amount je v Predpovediach.';
  }

  @override
  String slipFundingInPredictions(String amount) {
    return 'Tvojich $amount je v Predpovediach. Ťuknutím to skúsiš znova.';
  }

  @override
  String slipFundingInInvesting(String amount) {
    return 'Tvojich $amount je v Investovaní. Ťuknutím to skúsiš znova.';
  }

  @override
  String hlMarginStepAdding(String amount, String coin) {
    return 'Pridávame maržu $amount do $coin';
  }

  @override
  String hlMarginFundingReady(String amount) {
    return 'Tvojich $amount je v Dolároch. Ťuknutím pridáš maržu.';
  }

  @override
  String get positionProtectIt => 'Ochrániť';

  @override
  String hlRiskLiquidationLong(String market, String price, String amount) {
    return 'Ak $market klesne na $price, táto pozícia sa uzavrie a prídeš o $amount.';
  }

  @override
  String hlRiskLiquidationShort(String market, String price, String amount) {
    return 'Ak $market stúpne na $price, táto pozícia sa uzavrie a prídeš o $amount.';
  }

  @override
  String polyRiskOutcome(String outcome, String cost, String payout) {
    return 'Ak $outcome prehrá, prídeš o $cost; ak vyhrá, dostaneš $payout.';
  }

  @override
  String moneyStepMovingFrom(String amount, String source) {
    return 'Presúvame $amount zo zostatku $source';
  }

  @override
  String moneyStepMovedFrom(String amount, String source) {
    return 'Presunuté $amount zo zostatku $source';
  }

  @override
  String moneyStepMovingFromTo(
      String amount, String source, String destination) {
    return 'Presúvame $amount: $source → $destination';
  }

  @override
  String moneyStepMovedFromTo(
      String amount, String source, String destination) {
    return 'Presunuté $amount: $source → $destination';
  }

  @override
  String moneyStepMoveFailed(String amount, String source) {
    return '$amount zo zostatku $source sa nepresunulo';
  }

  @override
  String moneyStepFellBack(String source, String via) {
    return 'Trasa $source je vyťažená, ideme cez zostatok $via';
  }

  @override
  String moneyStepViaDollars(String source, String via) {
    return 'Zo zostatku $source ideme cez zostatok $via';
  }

  @override
  String moneyStepRouteUnavailable(String source, String via) {
    return 'Trasa $source nie je dostupná, ideme cez zostatok $via';
  }

  @override
  String moneyStepTooSmallDirect(String source, String via) {
    return 'Suma je na priamu cestu zo zostatku $source príliš malá, ideme cez zostatok $via';
  }

  @override
  String multiMoveOrderWaiting(String amount, String balance) {
    return 'Vašich $amount je v $balance. Pokyn neprebehol';
  }

  @override
  String get moneyStepConverting => 'Prevod na pUSD';

  @override
  String get moneyStepConverted => 'Prevedené na pUSD';

  @override
  String moneyStepGathering(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Čakáme, kým dorazí všetko',
      two: 'Čakáme, kým dorazí oboje',
    );
    return '$_temp0';
  }

  @override
  String moneyStepGathered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Všetko dorazilo',
      two: 'Oboje dorazilo',
    );
    return '$_temp0';
  }

  @override
  String moneyStepMovingTwo(
      String amount1, String source1, String amount2, String source2) {
    return 'Presúvame $amount1 z $source1 a $amount2 z $source2';
  }

  @override
  String moneyStepMovingMany(String amount, int count) {
    return 'Presúvame $amount z $count zostatkov';
  }

  @override
  String get moneyStepApproving => 'Povoľujeme útratu';

  @override
  String get moneyStepApproved => 'Útrata povolená';

  @override
  String get moneyStepConfirming => 'Overujeme zostatok';

  @override
  String get moneyStepConfirmed => 'Zostatok overený';

  @override
  String get moneyStepCrediting => 'Pripisujeme na obchodný zostatok';

  @override
  String get moneyStepCredited => 'Pripísané na obchodný zostatok';

  @override
  String moneyStepBuying(String amount) {
    return 'Presúvame $amount do Bitcoinu';
  }

  @override
  String moneyStepBought(String amount) {
    return 'Presunuté $amount do Bitcoinu';
  }

  @override
  String get moneyStepArriving => 'Prichádza na zostatok Bitcoin';

  @override
  String get moneyStepArrived => 'Pripísané na zostatok Bitcoin';

  @override
  String moneyStepSending(String amount) {
    return 'Odosielame $amount';
  }

  @override
  String moneyStepSent(String amount) {
    return 'Odoslané $amount';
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
    return '$count z $total dorazilo';
  }

  @override
  String get moneyJourneyPlaced => 'Zadané!';

  @override
  String cctpRefundReturnedTo(String network, String address) {
    return 'Vrátené na tvoju adresu v sieti $network $address.';
  }

  @override
  String get cctpRefundMoveWithWallet =>
      'Ak ich chceš presunúť, použi peňaženku ako MetaMask s rovnakou frázou na obnovenie.';

  @override
  String get cctpRefundContactSupport =>
      'Ak ich chceš presunúť, kontaktuj podporu.';

  @override
  String get portfolioSectionPnlCharts => 'Zisky';

  @override
  String get portfolioSectionBalances => 'Pozície';

  @override
  String balanceChangePastWeek(String change) {
    return '$change za posledný týždeň';
  }

  @override
  String balanceChangePastMonth(String change) {
    return '$change za posledný mesiac';
  }

  @override
  String balanceChangePast3Months(String change) {
    return '$change za posledné 3 mesiace';
  }

  @override
  String balanceChangePastYear(String change) {
    return '$change za posledný rok';
  }

  @override
  String balanceChangeAllTime(String change) {
    return '$change celkovo';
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
  String get balanceNoChangePastWeek => 'Za posledný týždeň bez zmeny';

  @override
  String get balanceNoChangePastMonth => 'Za posledný mesiac bez zmeny';

  @override
  String get balanceNoChangePast3Months => 'Za posledné 3 mesiace bez zmeny';

  @override
  String get balanceNoChangePastYear => 'Za posledný rok bez zmeny';

  @override
  String balanceNoChangeSince(String date) {
    return 'Od $date bez zmeny';
  }

  @override
  String balanceNoChangeBetween(String start, String end) {
    return 'Bez zmeny, $start – $end';
  }

  @override
  String get balanceChartEmptyBitcoin =>
      'Keď budete mať bitcoin, uvidíte tu vývoj svojho zostatku';

  @override
  String get balanceChartEmptyDollars =>
      'Keď budete mať doláre, uvidíte tu vývoj svojho zostatku';

  @override
  String get chartPeriodPastDay => 'Posledný deň';

  @override
  String get chartPeriodPastWeek => 'Posledný týždeň';

  @override
  String get chartPeriodPastMonth => 'Posledný mesiac';

  @override
  String get chartPeriodPast3Months => 'Posledné 3 mesiace';

  @override
  String get chartPeriodPastYear => 'Posledný rok';

  @override
  String get chartPeriodAllTime => 'Celé obdobie';

  @override
  String get chartNoChange => 'Bez zmeny';

  @override
  String get pnlChartNoHistory => 'Tvoje zisky sa zobrazia po prvej pozícii.';

  @override
  String get balanceChartNoHistory =>
      'História zostatku začína tvojou prvou transakciou.';

  @override
  String get pnlChartEmpty =>
      'Keď začnete obchodovať alebo predikovať, uvidíte tu svoje zisky';

  @override
  String portfolioPositionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pozícií',
      few: '$count pozície',
      one: '1 pozícia',
    );
    return '$_temp0';
  }

  @override
  String get portfolioBuyingPower => 'K dispozícii na investovanie';

  @override
  String get portfolioNoOpenPositions => 'Žiadne otvorené pozície';

  @override
  String portfolioRowShares(String shares, String price) {
    return '$shares ks · priem. $price';
  }

  @override
  String portfolioRowEntry(String price) {
    return 'vstup $price';
  }

  @override
  String get activityOnItsWay => 'Na ceste';

  @override
  String get investingTradfi => 'Tradičné';

  @override
  String get purchaseShort => 'Kúpiť';

  @override
  String get categoryGroupDiscover => 'Objavuj';

  @override
  String get categoryGroupMarkets => 'Trhy';

  @override
  String get categoryGroupTopics => 'Témy';

  @override
  String get categoryGroupTrendingNow => 'Práve v trende';

  @override
  String categoryStatMarkets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trhov',
      many: '$count trhu',
      few: '$count trhy',
      one: '1 trh',
    );
    return '$_temp0';
  }

  @override
  String get categoryStatMostActive => 'Najaktívnejšie';

  @override
  String get categoryStatToday => 'dnes';

  @override
  String categoryStatVolToday(String amount) {
    return '$amount obj. dnes';
  }

  @override
  String categoryAllOf(String group) {
    return 'Všetko: $group';
  }

  @override
  String get searchHomeMovingNow => 'Práve v pohybe';

  @override
  String get searchHomeTrendingPredictions => 'Populárne predpovede';

  @override
  String get barPickMarketGroup => 'Vyber skupinu trhov';

  @override
  String get barPickMarketGroupSub => 'alebo nech Sal nejakú nájde';

  @override
  String get barShareWithFriends => 'Poslať kamarátovi';

  @override
  String get barShareMarketSub => 'Pošli trh alebo predpoveď';

  @override
  String get barSharePositionSub => 'Pošli trh alebo svoju pozíciu';

  @override
  String get shareTheMarket => 'Poslať trh';

  @override
  String get shareTheMarketSub => 'Dostanú odkaz, aby si ho pozreli';

  @override
  String get shareThisPosition => 'Poslať túto pozíciu';

  @override
  String get shareThisPositionSub => 'Trh a ako sa ti darí';

  @override
  String get sendThisPrediction => 'Poslať túto predpoveď';

  @override
  String get sendThisInvestment => 'Poslať túto investíciu';

  @override
  String get sendThisPickSub => 'Dostanú tvoju voľbu pripravenú na zadanie';

  @override
  String sharePickOn(String outcome, String title) {
    return '$title: $outcome';
  }

  @override
  String get portfolioInvestedLabel => 'Investované';

  @override
  String get portfolioAvailableLabel => 'Dostupné';

  @override
  String get balanceNoHistoryTitle => 'Zatiaľ žiadna história zostatku';

  @override
  String get balanceNoHistorySub => 'Začína tvojou prvou transakciou.';

  @override
  String balanceGoalLevel(int level) {
    return 'Úroveň $level';
  }

  @override
  String get balanceLevelName0 => 'Kute Šlofík';

  @override
  String get balanceLevelName1 => 'Kute Minca';

  @override
  String get balanceLevelName2 => 'Kute Kôpka';

  @override
  String get balanceLevelName3 => 'Kute Pódium';

  @override
  String get balanceLevelName4 => 'Kute Kufrík';

  @override
  String get balanceLevelName5 => 'Kute Trezor';

  @override
  String get balanceLevelName6 => 'Kute Veža';

  @override
  String get balanceLevelName7 => 'Kute Zliatky';

  @override
  String get balanceLevelName8 => 'Kute Kopa';

  @override
  String get balanceLevelName9 => 'Kute Koruna';

  @override
  String get balanceLevelName10 => 'Kute Legenda';

  @override
  String get balanceLevelName11 => 'Mimo grafov Kute';

  @override
  String balanceGoalProgress(int percent, String goal) {
    return '$percent % do $goal';
  }

  @override
  String get balanceGoalsHeading => 'Ciele';

  @override
  String get balanceGoalsTab => 'Ciele';

  @override
  String get balanceLadderTitle => 'Úrovne';

  @override
  String balanceLadderFrom(String amount) {
    return 'Od $amount';
  }

  @override
  String balanceLadderUnder(String amount) {
    return 'Pod $amount';
  }

  @override
  String get balanceGoalNext => 'Ďalší cieľ';

  @override
  String balanceGoalToGo(String amount) {
    return 'Zostáva $amount';
  }

  @override
  String balanceGoalChartLabel(String goal) {
    return 'Ďalší: $goal';
  }

  @override
  String balanceGoalMove(String amount) {
    return 'Presunúť $amount do Dolárov';
  }

  @override
  String get balanceGoalMovePlain => 'Presunúť do Dolárov';

  @override
  String balanceMilestonePassed(String amount) {
    return 'Máš za sebou $amount';
  }

  @override
  String get balanceMilestonePassedLine =>
      'Bitcoin a doláre spolu. Sal robí, že o nič nejde.';

  @override
  String get pnlNoHistoryTitle => 'Zatiaľ žiadne zisky';

  @override
  String get pnlByVenue => 'Podľa platformy';

  @override
  String get portfolioPnlAllVenues => 'Všetko';

  @override
  String portfolioOpenPnlNotCharted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pozícií nie je v grafe (história nedostupná)',
      few: '$count pozície nie sú v grafe (história nedostupná)',
      one: '1 pozícia nie je v grafe (história nedostupná)',
    );
    return '$_temp0';
  }

  @override
  String portfolioHeroUp(String amount) {
    return 'Hore o $amount';
  }

  @override
  String portfolioHeroDown(String amount) {
    return 'Dole o $amount';
  }

  @override
  String portfolioPnlYoureUp(String amount) {
    return 'Si v pluse $amount';
  }

  @override
  String portfolioPnlYoureDown(String amount) {
    return 'Si v mínuse $amount';
  }

  @override
  String get portfolioPnlFromClosed => 'Z uzavretých pozícií';

  @override
  String get portfolioPnlOnOpen => 'Na otvorených pozíciách';

  @override
  String get portfolioPnlByProduct => 'Podľa produktu';

  @override
  String get portfolioClosedPositions => 'Uzavreté pozície';

  @override
  String get portfolioBrowseInvesting => 'Prehliadať investovanie';

  @override
  String get dollarsStartInvesting => 'Začať investovať';

  @override
  String get activityFilterTrades => 'Obchody';

  @override
  String get activityFilterPayouts => 'Výplaty';

  @override
  String get activityFilterTransfers => 'Prevody';

  @override
  String activityRowClosedLong(String coin) {
    return 'Uzavreté · $coin Long';
  }

  @override
  String activityRowClosedShort(String coin) {
    return 'Uzavreté · $coin Short';
  }

  @override
  String get pnlStatRealisedAllTime => 'Realizované celkovo';

  @override
  String get pnlStatUnrealisedAllTime => 'Nerealizované celkovo';

  @override
  String portfolioInvestedInVenue(String venue) {
    return 'Investované ($venue)';
  }

  @override
  String get pnlStatWinRate => 'Úspešnosť';

  @override
  String get portfolioAllTime => 'Celé obdobie';

  @override
  String get barWhatIsThis => 'Čo je to?';

  @override
  String get barReceiveExplainSub => 'Sal vysvetlí, ako funguje prijímanie';

  @override
  String get barReceiveQuestion =>
      'Vysvetli mi túto obrazovku na prijatie: QR kód, Lightning adresu, Zjednotený vs Len Bitcoin vs Len Lightning a čo znamená „Prijíma aj“';

  @override
  String get barScannerLabel => 'Čo môžem naskenovať?';

  @override
  String get barScannerQuestion =>
      'Čo môžem naskenovať skenerom Kute: adresy, faktúry, QR kódy, a čo sa stane po naskenovaní?';

  @override
  String get barBackupLabel => 'Prečo zálohovať?';

  @override
  String get barBackupQuestion =>
      'Prečo zálohovať peňaženku, čo je fráza na obnovenie a ako ju bezpečne uchovať?';

  @override
  String get barReceiptLabel => 'Čo sa tu stalo?';

  @override
  String get barReceiptQuestion =>
      'Vysvetli mi toto potvrdenie transakcie: čo sa presunulo, poplatky, stav a čo znamená každý riadok';

  @override
  String get barAskSalSub => 'Opýtaj sa Sala na túto obrazovku';

  @override
  String get barMoveMoney => 'Presunúť peniaze';

  @override
  String get barMoveMoneySub => 'opýtaj sa Sala, kam ich poslať';

  @override
  String get barAskWhatNext => 'Opýtaj sa Sala, čo bude ďalej';

  @override
  String get barAskAboutKute => 'Opýtaj sa Sala na Kute';

  @override
  String get searchHomeRecent => 'Nedávne';

  @override
  String get searchHomeClear => 'Vymazať';

  @override
  String get searchScopeTitle => 'Hľadať v';

  @override
  String get searchShowMore => 'Zobraziť viac';

  @override
  String get shareSendToAnyone => 'Poslať komukoľvek';

  @override
  String get shareSendToAnyoneSubtitle => 'Odkaz na vyzdvihnutie cez Kute';

  @override
  String get shareWhoIsItFor => 'Pre koho to je?';

  @override
  String get shareFirstNameHint => 'Krstné meno (voliteľné)';

  @override
  String get shareCreateLink => 'Vytvoriť odkaz';

  @override
  String get shareCreatingLink => 'Vytvára sa odkaz';

  @override
  String get shareCreateFailed =>
      'Odkaz sa nepodarilo vytvoriť. Skús to znova.';

  @override
  String shareAmountInBitcoin(String amount) {
    return '$amount v Bitcoine';
  }

  @override
  String shareMessageNamed(String name, String amount, String url) {
    return '$name, posielam ti $amount cez Kute. Vyzdvihni si to tu: $url';
  }

  @override
  String shareMessageUnnamed(String amount, String url) {
    return 'Posielam ti $amount cez Kute. Vyzdvihni si to tu: $url';
  }

  @override
  String shareMessagePredictionNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, posielam ti predpoveď na Kute: $title: $outcome, $amount. Vyzdvihni si ju: $url';
  }

  @override
  String shareMessagePredictionUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Posielam ti predpoveď na Kute: $title: $outcome, $amount. Vyzdvihni si ju: $url';
  }

  @override
  String shareMessageInvestmentNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, posielam ti investíciu na Kute: $title: $outcome, $amount. Vyzdvihni si ju: $url';
  }

  @override
  String shareMessageInvestmentUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Posielam ti investíciu na Kute: $title: $outcome, $amount. Vyzdvihni si ju: $url';
  }

  @override
  String shareLinkSentWaiting(String name) {
    return 'Odkaz odoslaný · čaká sa, kým si ho $name vyzdvihne';
  }

  @override
  String get shareLinkSentWaitingUnnamed =>
      'Odkaz odoslaný · čaká na vyzdvihnutie';

  @override
  String get shareLinkClaimedReady => 'Vyzdvihnuté · pripravené na odoslanie';

  @override
  String get shareLinkPaid => 'Odoslané';

  @override
  String get shareLinkCancelled => 'Zrušené';

  @override
  String get shareLinkExpired => 'Vypršalo';

  @override
  String get shareLinkCancel => 'Zrušiť odkaz';

  @override
  String get shareLinkCancelFailed =>
      'Odkaz sa nepodarilo zrušiť. Skús to znova.';

  @override
  String get shareLinkShareAgain => 'Zdieľať znova';

  @override
  String get sharePendingLinksTitle => 'Odoslané odkazy';

  @override
  String shareClaimedPromptTitle(String name, String amount) {
    return '$name si vyzdvihuje tvoju sumu $amount';
  }

  @override
  String shareClaimedPromptTitleUnnamed(String amount) {
    return 'Tvoja suma $amount je vyzdvihnutá';
  }

  @override
  String get shareClaimedPromptBody =>
      'Pošli ju teraz a dokonči to. Peňaženku opustí, až keď to potvrdíš.';

  @override
  String get shareSendNow => 'Poslať teraz';

  @override
  String get shareLater => 'Neskôr';

  @override
  String get storageWarningBackupTitle => 'Zapíš si svojich 12 slov';

  @override
  String get storageWarningBackupBody =>
      'Táto peňaženka je v tomto prehliadači. Prehliadač môže vymazať údaje stránky, ak ju 7 dní neotvoríš. Tvojich 12 slov je jediný spôsob, ako ju získať späť.';

  @override
  String get storageWarningHomeScreenTitle => 'Pridaj Kute na plochu';

  @override
  String get storageWarningHomeScreenBody =>
      'Na ploche si Kute uchová svoje údaje, aj keď ho nejaký čas neotvoríš. Otvor ponuku Zdieľať a vyber Pridať na plochu. Kute tam začne prázdny: ťukni na Prihlásiť sa a zadaj svojich 12 slov.';

  @override
  String get storageWarningDockTitle => 'Pridaj Kute do Docku';

  @override
  String get storageWarningDockBody =>
      'V Safari vyber Súbor a potom Pridať do Docku. Kute sa potom otvára z Docku ako samostatná aplikácia, oddelene od Safari. Začne prázdny: vyber Prihlásiť sa a zadaj svojich 12 slov.';

  @override
  String get shareSendFailed =>
      'Odoslanie zlyhalo. Kute sa opýta znova pri ďalšom otvorení.';

  @override
  String claimTitle(String sender, String amount) {
    return '$sender ti posiela $amount';
  }

  @override
  String get claimSomeone => 'Niekto';

  @override
  String claimMarketLine(String market) {
    return 'na predpoveď: $market';
  }

  @override
  String get claimButton => 'Vyzdvihnúť';

  @override
  String get claimClaiming => 'Vyzdvihuje sa';

  @override
  String get claimOnItsWay => 'Na ceste';

  @override
  String claimArrivesWhenOpens(String sender) {
    return 'Príde, keď $sender otvorí Kute.';
  }

  @override
  String claimSentPrediction(String sender) {
    return '$sender ti posiela predpoveď';
  }

  @override
  String claimSentInvestment(String sender) {
    return '$sender ti posiela investíciu';
  }

  @override
  String claimPickAmount(String outcome, String amount) {
    return '$outcome · $amount';
  }

  @override
  String claimWaitingForSender(String sender) {
    return 'Čaká sa, kým to $sender pošle';
  }

  @override
  String claimArrivedInDollars(String amount) {
    return '$amount je v tvojich Dolároch';
  }

  @override
  String get claimPlacePrediction => 'Zadať predpoveď';

  @override
  String get claimPlaceInvestment => 'Zadať investíciu';

  @override
  String get claimOpenMarket => 'Otvoriť trh';

  @override
  String get claimAlreadyClaimed => 'Tento odkaz už bol vyzdvihnutý.';

  @override
  String get claimExpired => 'Platnosť tohto odkazu vypršala.';

  @override
  String get claimUnavailable => 'Tento odkaz nie je dostupný.';

  @override
  String get claimFailed => 'Vyzdvihnutie zlyhalo. Skús to znova.';

  @override
  String get claimNeedsWallet =>
      'Tvoja peňaženka sa ešte pripravuje. Skús to o chvíľu znova.';

  @override
  String get shareMarketShareLink => 'Poslať odkaz';

  @override
  String shareMarketLookAt(String title, String link) {
    return 'Pozri si toto na Kute: $title $link';
  }

  @override
  String shareMarketChance(String chance) {
    return 'Šanca $chance %';
  }

  @override
  String get sendRecipientSearchHint => 'Meno, telefón či krypto adresa';

  @override
  String get sendRecipientSearchHintNoPhone => 'Meno či krypto adresa';

  @override
  String get sendMoveToYourDollars => 'Presunúť na tvoje Doláre';

  @override
  String get sendMoveToYourBitcoin => 'Presunúť na tvoj Bitcoin';

  @override
  String sendWhatTitle(String name) {
    return 'Príjemca: $name';
  }

  @override
  String get sendWhatSubtitle => 'Čo posielaš?';

  @override
  String get sendWhatGift => 'Predpoveď alebo investícia';

  @override
  String get sendDollarsTitle => 'Poslať doláre';

  @override
  String sendCoinTitle(String coin) {
    return 'Poslať $coin';
  }

  @override
  String get sendContacts => 'Kontakty';

  @override
  String get sendToAFriend => 'Poslať kamarátovi';

  @override
  String get sendToAFriendSub => 'Vyzdvihnú si to cez Kute, bez peňaženky';

  @override
  String get sendDollarsToAFriend => 'Pošli doláre priateľovi';

  @override
  String get sendSomeoneElse => 'Niekto iný';

  @override
  String get sendAllowContactsInSettings => 'Povoľ kontakty v Nastaveniach';

  @override
  String get sendAllowContactsInSettingsSub =>
      'Kute môže zobraziť len kontakty, ktoré povolíš';

  @override
  String get sendNoContactsMatch => 'Žiadne zodpovedajúce kontakty';

  @override
  String get sendContactsSearchHint => 'Hľadať kontakty';

  @override
  String get sendContactsSeeYours => 'Zobraziť kontakty';

  @override
  String get sendContactsSeeYoursSub =>
      'Posielaj priateľom z telefónneho zoznamu';

  @override
  String sendLinkToPhone(String phone) {
    return 'Poslať odkaz na $phone';
  }

  @override
  String get sendBadgeKute => 'Na Kute';

  @override
  String get sendBadgeLightning => 'Lightning adresa';

  @override
  String get usdReceiveFromYourBitcoin => 'Z tvojho Bitcoinu';

  @override
  String get receiveFromYourDollars => 'Z tvojich Dolárov';

  @override
  String usdDollarsBalanceLine(String amount) {
    return '$amount v Dolároch';
  }

  @override
  String get receiveBitcoinAndLightning => 'Bitcoin a Lightning';

  @override
  String get sendRailBitcoinOnchain => 'Bitcoin · on-chain';

  @override
  String get sendRailLightning => 'Lightning';

  @override
  String get sendRailSpark => 'Spark';

  @override
  String usdSendNotNetworkAddress(String network) {
    return 'Nie je to adresa $network';
  }

  @override
  String usdSendResolvedRail(String network, String asset) {
    return '$network · $asset';
  }

  @override
  String get sendPickMarket => 'Poslať predpoveď alebo investíciu';

  @override
  String get sendPickMarketSub => 'Vyhľadaj trh a potom vyber stranu';

  @override
  String get sendPickMarketSearchHint => 'Hľadať v predpovediach a investovaní';

  @override
  String get sendPickMarketNoResults => 'Nič nezodpovedá';

  @override
  String get sendPickSideSub => 'Vyber stranu, ktorú dostanú';

  @override
  String get shareSendAgainWhatsApp => 'Poslať znova cez WhatsApp';

  @override
  String get shareSendAgainSms => 'Poslať znova cez SMS';

  @override
  String get sendToLabel => 'Príjemca';

  @override
  String get predictionsChance => 'šanca';

  @override
  String get actionSoon => 'Čoskoro';

  @override
  String get sendDollarsCaption => '\$ · stocks · ₿';

  @override
  String get buyDollarsAction => 'Kúpiť doláre';

  @override
  String get passkeyPrfUnsupportedTitle =>
      'Tento správca hesiel nedokáže uchovať tvoju peňaženku Kute';

  @override
  String get passkeyPrfUnsupportedBody =>
      'Nepodporuje kľúč, ktorý Kute potrebuje, takže sa nič nevytvorilo.';

  @override
  String get passkeyPrfUseApplePasswords => 'Použiť aplikáciu Heslá';

  @override
  String get passkeyPrfUseGooglePasswordManager =>
      'Použiť Správcu hesiel Google';

  @override
  String get passkeyPrfPickApplePasswords =>
      'Keď sa zobrazí výzva, vyber Heslá';

  @override
  String get passkeyPrfPickGooglePasswordManager =>
      'Keď sa zobrazí výzva, vyber Správcu hesiel Google';

  @override
  String get passkeyPrfUsePhraseInstead => 'Použiť radšej frázu na obnovenie';

  @override
  String get passkeyPrfTryAgain => 'Skúsiť znova';

  @override
  String get passkeyPrfSignInTitle =>
      'Tento správca hesiel nevrátil tvoj kľúč Kute';

  @override
  String get passkeyPrfSignInBody =>
      'Nič sa nezmenilo. Skús to znova a vyber správcu hesiel, v ktorom máš svoj prístupový kľúč Kute.';

  @override
  String get passkeyPrfRestoreBody =>
      'Nepodporuje kľúč, ktorý Kute potrebuje na otvorenie tvojej peňaženky. Obnov ju radšej frázou na obnovenie.';

  @override
  String get passkeyPrfRestoreWithPhrase => 'Obnoviť frázou na obnovenie';

  @override
  String get passkeyChoiceWorksWithApple => 'Funguje s aplikáciou Heslá';

  @override
  String get passkeyChoiceWorksWithGoogle =>
      'Funguje so Správcom hesiel Google';

  @override
  String get sendRecipientSendingTo => 'Príjemca';

  @override
  String get sendRecipientChange => 'Zmeniť';

  @override
  String get sendOtherContacts => 'Ostatné kontakty';

  @override
  String get chartSheetTitle => 'Graf';

  @override
  String get chartIndEmaNote => 'Krátkodobý trend, rýchlo sa otáča';

  @override
  String get chartIndBb => 'Bollingerove pásma';

  @override
  String get chartIndBbNote => 'Ako veľmi cena zvyčajne kolíše';

  @override
  String get chartIndRsiNote => 'Či je nákup alebo predaj prehnaný';

  @override
  String get chartIndMacdNote => 'Momentum sa otáča nahor alebo nadol';

  @override
  String get chartIndVwapNote => 'Priemerná zaplatená cena vážená objemom';

  @override
  String get chartIndVolumeNote => 'Koľko sa zobchodovalo v každom období';

  @override
  String get chartReset => 'Obnoviť';

  @override
  String chartPaneLimit(String name) {
    return '$name je vypnuté: pod graf sa zmestia dve';
  }

  @override
  String get chartToolCursor => 'Kurzor';

  @override
  String get chartToolHorizontalLine => 'Vodorovná čiara';

  @override
  String get chartToolPriceLine => 'Cenová línia';

  @override
  String get chartPriceLines => 'Cenové línie';

  @override
  String get chartPriceLineNew => 'Nová línia';

  @override
  String get chartPriceLineNewNote => 'Kontroluje sa len pri otvorenom Kute';

  @override
  String get chartPriceLineAbove => 'Nad cenou';

  @override
  String get chartPriceLineBelow => 'Pod cenou';

  @override
  String chartPriceLineReachedOn(String when) {
    return 'Dosiahnuté $when';
  }

  @override
  String chartPriceLineReachedToast(String coin, String price) {
    return '$coin dosiahol $price';
  }

  @override
  String chartPriceLineLimit(int count) {
    return 'Máte $count cenových línií. Odstráňte jednu a pridajte ďalšiu.';
  }

  @override
  String get chartPriceLineAtPrice =>
      'To je aktuálna cena. Vyberte úroveň nad ňou alebo pod ňou.';

  @override
  String get chartPriceLineTooFar =>
      'To je od ceny príliš ďaleko. Vyberte bližšiu úroveň.';

  @override
  String get chartPriceLineRemoveTitle => 'Odstrániť túto cenovú líniu?';

  @override
  String chartPriceLineRemoveBody(String coin, String price) {
    return '$coin na $price';
  }

  @override
  String get chartPriceLineRemoveCta => 'Odstrániť';

  @override
  String get chartMoreTools => 'Viac';

  @override
  String get chartColor => 'Farba';

  @override
  String get chartBlueColor => 'Modrá';

  @override
  String get chartLineSolid => 'Plná čiara';

  @override
  String get chartLineDashed => 'Prerušovaná čiara';

  @override
  String get chartExtendLine => 'Predĺžiť doprava';

  @override
  String get chartLock => 'Zamknúť';

  @override
  String get chartUnlock => 'Odomknúť';

  @override
  String get chartDuplicate => 'Duplikovať';

  @override
  String chartHintTapFirstPoint(String tool) {
    return 'Ťukni na prvý bod: $tool';
  }

  @override
  String get chartHintTapSecondPoint => 'Teraz ťukni na druhý bod.';

  @override
  String chartHintToolKept(String tool) {
    return '$tool zostáva zapnutý. Ťuknutím ho vypneš.';
  }

  @override
  String get chartHintLocked => 'Zamknuté. Odomkni, aby si ho mohol presunúť.';

  @override
  String get chartHintPickToolKeep =>
      'Vyber nástroj. Dvojitým ťuknutím ho necháš zapnutý.';

  @override
  String hlAboutTradedOn(String venue, String kind) {
    return 'Obchoduje sa na $venue · $kind';
  }

  @override
  String hlAboutMarketLabel(String name, String ticker) {
    return '$name ($ticker)';
  }

  @override
  String hlAboutFallbackBuilder(String market, String kind, String venue) {
    return '$market · $kind, obchodovaný na $venue cez Hyperliquid.';
  }

  @override
  String hlAboutFallbackMain(String market, String kind) {
    return '$market · $kind, obchodovaný na Hyperliquid.';
  }

  @override
  String get hlAboutKindCryptoPerp => 'perpetuálny kontrakt na kryptotoken';

  @override
  String get hlAboutKindStockPerp => 'perpetuálny kontrakt naviazaný na akciu';

  @override
  String get hlAboutKindCommodityPerp =>
      'perpetuálny kontrakt naviazaný na komoditu';

  @override
  String get hlAboutKindIndexPerp => 'perpetuálny kontrakt naviazaný na index';

  @override
  String get hlAboutKindFxPerp => 'perpetuálny kontrakt na menový pár';

  @override
  String get hlAboutKindPreIpoPerp =>
      'perpetuálny kontrakt na súkromnú spoločnosť pred IPO';

  @override
  String get hlAboutKindRatesPerp => 'perpetuálny kontrakt na úrokovú sadzbu';

  @override
  String get hlAboutKindPerp => 'perpetuálny kontrakt';

  @override
  String get hlAboutKindSpot => 'spotový token';

  @override
  String get hlAboutKindStockSpot => 'spotový token sledujúci akciu';

  @override
  String get hlAboutKindCommoditySpot => 'spotový token sledujúci komoditu';

  @override
  String get hlAboutKindIndexSpot => 'spotový token sledujúci index';

  @override
  String get receiptAskWhatHappened => 'Čo sa tu stalo?';

  @override
  String receiptCardOnSide(String side) {
    return 'Som za $side';
  }

  @override
  String get receiptCardEntryChance => 'Šanca pri mojom vstupe';

  @override
  String get receiptCardCashedOut => 'Speňažené';

  @override
  String receiptCardSoldFor(String amount) {
    return 'Predané za $amount';
  }

  @override
  String get receiptCardNotThisTime => 'Tentoraz nie';

  @override
  String get receiptCardPaidOut => 'Vyplatené';

  @override
  String get receiptCardMoved => 'Presunuté';

  @override
  String get receiptEdgeNoBank =>
      'Pri tejto platbe neutrpela ujmu žiadna banka.';

  @override
  String get receiptEdgeSentNext => 'Odoslané. Ďalšie.';

  @override
  String get receiptEdgeLanded => 'Dorazilo. Žiadne formuláre.';

  @override
  String get receiptEdgeIncoming => 'Je na ceste. Trpezlivosť je funkcia.';

  @override
  String get receiptEdgeMoved => 'Tie isté peniaze. Lepšie miesto.';

  @override
  String get receiptEdgeStacked => 'Zase o kúsok viac.';

  @override
  String get receiptEdgeTookSome => 'Niečo som zobral zo stola.';

  @override
  String get receiptEdgeLockedIn => 'Rozhodnuté. Teraz čakáme.';

  @override
  String get receiptEdgeOnRecord => 'Môj odhad. Oficiálne.';

  @override
  String get receiptEdgeTookWin => 'Zobral som zisk a odišiel.';

  @override
  String get receiptEdgeCutIt => 'Odrezané. Idem ďalej.';

  @override
  String get receiptEdgeInAndOut => 'Dnu a von.';

  @override
  String get receiptEdgeWrongToday => 'Dnes vedľa. Zajtra znova.';

  @override
  String get receiptEdgeLesson => 'Lekcia zaplatená v plnej výške.';

  @override
  String get receiptEdgeCollected => 'Trafil som. Vybral som.';

  @override
  String get receiptEdgeOpened => 'Som dnu. Teraz je na rade trh.';

  @override
  String get receiptResult => 'Výsledok';

  @override
  String get categoryFilterPrompt => 'Filter';

  @override
  String activityPaidFrom(String source) {
    return 'Zaplatené z účtu $source';
  }

  @override
  String activityPaidFromBoth(String first, String second) {
    return 'Zaplatené z účtov $first a $second';
  }

  @override
  String predictNextWindow(String time) {
    return 'Ďalšie · $time';
  }

  @override
  String predictRoundWindow(String asset, String start, String end) {
    return '$asset Hore alebo Dole · $start–$end';
  }

  @override
  String predictUpOrDownCompact(String asset, int minutes) {
    return '$asset hore alebo dole · $minutes min';
  }

  @override
  String get sendFrequent => 'Časté';

  @override
  String get sendAllContacts => 'Všetky kontakty';

  @override
  String get shareCardReadyTitle => 'Tvoja karta je pripravená';

  @override
  String shareCardToday(String change) {
    return '$change dnes';
  }

  @override
  String shareCardForNamed(String name) {
    return '$name, pre teba';
  }

  @override
  String get shareCardForYou => 'Pre teba';

  @override
  String shareCardPickForNamed(String name) {
    return '$name, tip pre teba';
  }

  @override
  String get shareCardPickForYou => 'Tip pre teba';

  @override
  String get shareCardInvestmentForYou => 'Investícia pre teba';

  @override
  String shareCardInvestmentForNamed(String name) {
    return '$name, investícia pre teba';
  }

  @override
  String shareCardPositionInvest(String side, String asset) {
    return '$side $asset';
  }

  @override
  String shareCardOutcomeToWin(String outcome) {
    return '$outcome vyhrá';
  }

  @override
  String shareCardInBitcoin(String amount) {
    return 'v bitcoine · $amount';
  }

  @override
  String get shareCardClaimOnKute => 'Vyzdvihni si to v Kute';

  @override
  String get shareEdgeStockEarly => 'Niektorí z nás nakupujú pred titulkami.';

  @override
  String shareEdgeStockWelcome(String change) {
    return 'Hore o $change. Niet začo.';
  }

  @override
  String shareEdgeStockToldYou(String name) {
    return '$name. Kto počúval, zarobil.';
  }

  @override
  String get shareEdgeStockDiscount => 'Zľava, nie katastrofa.';

  @override
  String get shareEdgeStockPanic => 'Nakupujem, kým ty panikáriš.';

  @override
  String shareEdgePredictionEarly(String chance) {
    return '$chance hovorí, že som popredu, nie vedľa.';
  }

  @override
  String shareEdgePredictionCrowd(String chance) {
    return '$chance davu sa mýli.';
  }

  @override
  String get shareEdgePredictionDare => 'Vezmi opačnú stranu. Trúfneš si?';

  @override
  String get shareEdgePredictionPolitics =>
      'Prieskumy sú názory. Toto sú peniaze.';

  @override
  String shareEdgePredictionSports(String outcome) {
    return '$outcome, alebo nič.';
  }

  @override
  String get shareEdgeMoneyWisely => 'Míňaj s rozumom. Alebo nie.';

  @override
  String get shareEdgeMoneyFlex => 'Ber to ako flex.';

  @override
  String get shareEdgeMoneyBitcoin => 'Bitcoin zadarmo. Vzácny pohľad.';

  @override
  String get shareEdgeBragPattern => 'Žiadne šťastie. Rozpoznávanie vzorcov.';

  @override
  String shareEdgeBragScrolling(String amount) {
    return '$amount, a ty stále scrolluješ.';
  }

  @override
  String get shareEdgeBragStillTrading => 'Hlboko v mínuse, stále obchodujem.';

  @override
  String shareEdgeBragCharacter(String amount) {
    return 'Budovanie charakteru, po $amount.';
  }

  @override
  String get shareEdgePatience => 'Trpezlivosť je tiež pozícia.';

  @override
  String shareCardChanceOf(String outcome) {
    return 'Šanca na $outcome';
  }

  @override
  String shareCardAmountOn(String amount, String outcome) {
    return '$amount na $outcome';
  }

  @override
  String get bragMyPosition => 'Moja pozícia';

  @override
  String get shareCardOutcomeYes => 'Áno';

  @override
  String get shareCardOutcomeNo => 'Nie';

  @override
  String shareCardHeadlineUp(String name, String price, String change) {
    return '$name: $price, dnes rast o $change';
  }

  @override
  String shareCardHeadlineDown(String name, String price, String change) {
    return '$name: $price, dnes pokles o $change';
  }

  @override
  String shareCardHeadlineIs(String name, String price) {
    return '$name: $price';
  }

  @override
  String shareCardHeadlinePreIpo(String name, String price) {
    return '$name: implikovaná cena $price';
  }

  @override
  String shareCardHeadlineBarrel(String name, String price) {
    return '$name: $price za barel';
  }

  @override
  String shareCardHeadlineOunce(String name, String price) {
    return '$name: $price za uncu';
  }

  @override
  String shareCardHeadlineAt(String name, String price) {
    return '$name: $price';
  }

  @override
  String shareCardHeadlinePoliticsNamed(String outcome, String chance) {
    return 'Podľa trhov má $outcome šancu $chance';
  }

  @override
  String shareCardHeadlinePoliticsBinary(String chance) {
    return 'Podľa trhov je šanca $chance';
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
    return '$outcome: šanca na výhru $chance';
  }

  @override
  String shareCardHeadlineCryptoBinary(String chance) {
    return 'Šanca $chance, že sa to stane';
  }

  @override
  String shareCardHeadlineCryptoNamed(String chance, String outcome) {
    return 'Šanca $chance na $outcome';
  }

  @override
  String shareCardHeadlineEconomyBinary(String chance) {
    return 'Pravdepodobnosť $chance, že to nastane';
  }

  @override
  String shareCardHeadlineEconomyNamed(String chance, String outcome) {
    return 'Pravdepodobnosť $chance: $outcome';
  }

  @override
  String shareCardHeadlineSayYes(String chance) {
    return '$chance hovorí áno';
  }

  @override
  String shareCardHeadlineSayNo(String chance) {
    return '$chance hovorí nie';
  }

  @override
  String shareCardHeadlineFallback(String outcome, String chance) {
    return '$outcome: šanca $chance';
  }

  @override
  String claimCardFromFriendNamed(String name) {
    return '$name, kamarát ti posiela';
  }

  @override
  String get claimCardFromFriend => 'Kamarát ti posiela';

  @override
  String claimCardPickNamed(String name) {
    return '$name, kamarát ti posiela tip';
  }

  @override
  String get claimCardPick => 'Kamarát ti posiela tip';

  @override
  String get claimCardTapClaim => 'Je to tvoje. Ťukni na Vyzdvihnúť.';

  @override
  String get bragWonCaps => 'Trefa';

  @override
  String bragWonFrom(String entry) {
    return 'Výhra z $entry';
  }

  @override
  String bragWonPaidPayout(String paid, String payout) {
    return 'Zaplatené $paid · Vyplatené $payout';
  }

  @override
  String get bragWonAction => 'Pochváľ sa touto výhrou';

  @override
  String get bragEdgeWonReceipts => 'Rozhodnuté. Dôkazy v prílohe.';

  @override
  String bragEdgeWonAgedWell(String entry) {
    return 'Vstup za $entry. Oplatilo sa.';
  }

  @override
  String bragEdgeWonRight(String amount) {
    return '$amount za správny odhad.';
  }

  @override
  String get challengeToggle => 'Vyzvi kamaráta';

  @override
  String get challengeToggleSub => 'Nech si zvolí opačnú stranu';

  @override
  String get challengeCaps => 'Vyzývam ťa';

  @override
  String challengeCapsNamed(String name) {
    return '$name, vyzývam ťa';
  }

  @override
  String get challengeCapsRecipient => 'Kamarát ťa vyzýva';

  @override
  String challengeCapsRecipientNamed(String name) {
    return '$name, výzva pre teba';
  }

  @override
  String get challengeMySide => 'Moja strana';

  @override
  String get challengeFriendSide => 'Kamarát';

  @override
  String get challengeYourSide => 'Tvoja strana?';

  @override
  String challengeStake(String amount) {
    return '$amount na hru, platím ja';
  }

  @override
  String challengeEdgeWrong(String side) {
    return 'Som za $side. Myslíš, že sa mýlim? Vezmi opačnú stranu.';
  }

  @override
  String challengeEdgeFight(String side) {
    return 'Hovorím $side. Pôjdeš do toho?';
  }

  @override
  String challengeEdgeProve(String side) {
    return '$side. Dokáž, že sa mýlim.';
  }

  @override
  String challengeEdgeMove(String side) {
    return 'Moja voľba: $side. Si na ťahu.';
  }

  @override
  String get shareEdgeMoneyNoStrings => 'Žiadny háčik. Overené.';

  @override
  String get shareEdgeMoneyMakeItText => 'Peniaze, ale ako správa.';

  @override
  String get shareEdgeMoneyLowBar => 'Rýchlejšie ako banka. Latka je nízko.';

  @override
  String get shareEdgeMoneyNoForms => 'Bez formulárov. Bez zbytočných rečí.';

  @override
  String get shareEdgeMoneyActNatural => 'Prekvapenie. Rob, akoby nič.';

  @override
  String get shareEdgeMoneyInAdvance => 'Niet začo. Vopred.';

  @override
  String shareEdgeMoneyNoQuestions(String amount) {
    return '$amount, bez otázok.';
  }

  @override
  String get shareEdgeMoneyNotALoan => 'Dar. Nie pôžička. Asi.';

  @override
  String get shareEdgeMoneyAllAtOnce => 'Nemíňaj to všetko naraz.';

  @override
  String get shareEdgeMoneyGetUsed => 'Nezvykaj si na to.';

  @override
  String get shareEdgeMoneyLittleEgo => 'Poslané s láskou. A trochou ega.';

  @override
  String get shareEdgeMoneyNoBank => 'Banky sa nikto nepýtal.';

  @override
  String get shareEdgeMoneyHandlePatience =>
      'Bitcoin. Zaobchádzaj s trpezlivosťou.';

  @override
  String get shareEdgeMoneyStackResponsibly => 'Hromaď zodpovedne.';

  @override
  String get shareEdgeMoneyNoLecture => 'Bitcoin. Prednáška v cene nie je.';

  @override
  String get shareEdgeMoneyTinySats => 'Pár satov. Veľká zodpovednosť.';

  @override
  String get shareEdgeMoneySameDollars => 'Digitálne doláre. Tie isté doláre.';

  @override
  String get shareEdgeMoneyNoEnvelope => 'Hotovosť, len bez obálky.';

  @override
  String get shareEdgeMoneyNoExchange => 'Doláre. Bez letiskového kurzu.';

  @override
  String get shareEdgePickScreenshot => 'Moja voľba. Sprav si screenshot.';

  @override
  String get shareEdgePickSaidFirst => 'Kategória: hovoril som to prvý.';

  @override
  String shareEdgePickFinalAnswer(String side) {
    return '$side. Konečná odpoveď.';
  }

  @override
  String get shareEdgePickStrongOpinion => 'Nie rada. Len silný názor.';

  @override
  String get shareEdgePickDidReading => 'Naštudované. Väčšinou.';

  @override
  String get shareEdgePickToldYouSo => 'Odkladám si to na „veď som vravel“.';

  @override
  String get shareEdgePickConviction => 'Presvedčenie mi pristane.';

  @override
  String get shareEdgePickNotFree => 'Názory sú zadarmo. Tento nie.';

  @override
  String shareEdgePickAmountSays(String amount, String side) {
    return '$amount hovorí: $side.';
  }

  @override
  String get shareEdgePickLowDrama => 'Málo drámy. Veľa presvedčenia.';

  @override
  String get shareEdgePickInsufferable => 'Ak to vyjde, nebude so mnou reč.';

  @override
  String get shareEdgePickRevolutionary => 'Som za favorita. Revolučné.';

  @override
  String shareEdgePickSmartCrowd(String chance) {
    return '$chance súhlasí. Múdry dav.';
  }

  @override
  String get shareEdgePickSafePick => 'Bezpečná voľba. Aj tak voľba.';

  @override
  String get shareEdgePickWithOdds => 'Idem so šancami. Šokujúce.';

  @override
  String get shareEdgePickOnPurpose => 'Outsider. Zámerne.';

  @override
  String shareEdgePickOnlySee(String chance) {
    return 'Vidí to len $chance. Mne to stačí.';
  }

  @override
  String get shareEdgePickLongShot => 'Šanca malá. Vysvetlenie ešte kratšie.';

  @override
  String get shareEdgePickContrarian => 'Proti prúdu, nie mimo.';

  @override
  String get shareEdgeTopicDebates => 'Debaty sú šum. Čísla nie.';

  @override
  String get shareEdgeTopicCoach => 'Dnes je každý tréner.';

  @override
  String get shareEdgeTopicVolatility => 'Volatilita v cene. Bez príplatku.';

  @override
  String get shareEdgeTopicMinutes => 'Zápisnice prečítané. Všetky.';

  @override
  String get shareEdgeMarketPickOrWatch => 'Vyber stranu. Alebo len sleduj.';

  @override
  String get shareEdgeMarketHasOdds => 'Názory sú zadarmo. Tento má čísla.';

  @override
  String get shareEdgeMarketUntilResolves => 'Každý je expert. Do výsledku.';

  @override
  String get shareEdgeMarketGroupChat =>
      'Skupinový chat, zoznám sa so šancami.';

  @override
  String get shareEdgeMarketHotTakes => 'Ostré názory vítané. Šance v prílohe.';

  @override
  String get shareEdgeMarketJustMarket => 'Nie rada. Len trh.';

  @override
  String get shareEdgeMarketOddsMove => 'Šance sa hýbu. Otázka nie.';

  @override
  String get shareEdgeMarketYourCall => 'Je to na tebe. Bez tlaku.';

  @override
  String get shareEdgeMarketDiscuss => 'Debatujte. Pokojne.';

  @override
  String get shareEdgeMarketWhereLand => 'Na ktorej strane si ty?';

  @override
  String shareEdgeMarketSayDiscuss(String chance, String side) {
    return '$chance hovorí: $side. Debatujte.';
  }

  @override
  String get shareEdgeMarketHarder => 'Áno alebo nie. Ťažšie, než to znie.';

  @override
  String get shareEdgeMarketTwoAnswers => 'Jedna otázka. Dve odpovede.';

  @override
  String shareEdgeMarketNotGuarantee(String chance) {
    return '$chance nie je záruka.';
  }

  @override
  String get shareEdgeMarketFeelings => 'Jednoduchá otázka. Zložité pocity.';

  @override
  String get shareEdgeMarketLikely => 'Pravdepodobné neznamená isté.';

  @override
  String shareEdgeMarketLeads(String leader) {
    return '$leader vedie. Nič nie je rozhodnuté.';
  }

  @override
  String shareEdgeMarketCoronation(String chance) {
    return '$chance ešte nie je korunovácia.';
  }

  @override
  String shareEdgeMarketHistoryWait(String leader) {
    return 'Graf: $leader. História: počkaj.';
  }

  @override
  String get shareEdgeMarketAskTomorrow => 'Dnes favorit. Spýtaj sa zajtra.';

  @override
  String get shareEdgeMarketCrowdedField => 'Veľa mien. Jedna odpoveď.';

  @override
  String shareEdgeMarketStayTuned(String leader, String chance) {
    return '$leader na $chance. Sleduj ďalej.';
  }

  @override
  String get shareEdgeMarketLeadingNotWinning => 'Viesť neznamená vyhrať.';

  @override
  String get shareEdgeMarketNotSureThing => 'Favorit, nie istota.';

  @override
  String get shareEdgeMarketUpsets => 'Prekvapenia sa dejú. Favoriti tiež.';

  @override
  String get shareEdgeMarketGameDecides => 'Rozhodne zápas. Nie komentáre.';

  @override
  String get shareEdgeMarketOddsDontPlay => 'Šance zápas nehrajú.';

  @override
  String get shareEdgeMarketScoreboard => 'Teraz sa kecá. Potom sa počíta.';

  @override
  String challengeEdgeComeAtMe(String side) {
    return '$side. Poď do mňa.';
  }

  @override
  String challengeEdgeOnNotice(String side) {
    return 'Som za $side. Toto je varovanie.';
  }

  @override
  String challengeEdgeTalkCheap(String side) {
    return '$side. Reči sú lacné. Vyber si.';
  }

  @override
  String challengeEdgeScared(String side) {
    return '$side. Bojíš sa? Chápem.';
  }

  @override
  String challengeEdgeKnowBetter(String side) {
    return '$side. Ak nevieš niečo lepšie.';
  }

  @override
  String challengeEdgeTurnWrong(String side) {
    return 'Som za $side. Mýliť sa môžeš ty.';
  }

  @override
  String challengeEdgeNotSorry(String side) {
    return '$side, a neľutujem.';
  }

  @override
  String challengeEdgeAllYours(String side) {
    return 'Beriem $side. Druhá strana je tvoja.';
  }

  @override
  String challengeEdgeConvince(String side) {
    return '$side. Presvedč ma o opaku.';
  }

  @override
  String challengeEdgeSeeYou(String side) {
    return '$side. Uvidíme sa pri výsledku.';
  }

  @override
  String challengeEdgeReceipts(String side) {
    return 'Som za $side. Prines dôkazy.';
  }

  @override
  String get shareEdgeStockJustChart => 'Nie rada. Len graf.';

  @override
  String get shareEdgeStockFeelings => 'Grafy nezaujímajú pocity.';

  @override
  String shareEdgeStockHeardOfIt(String name) {
    return '$name. Možno ti to niečo hovorí.';
  }

  @override
  String get shareEdgeStockActNormal => 'Zelený deň. Správaj sa normálne.';

  @override
  String shareEdgeStockJustChange(String change) {
    return 'Pokoj. Je to len $change.';
  }

  @override
  String get shareEdgeStockIKnew => 'Netvrdím, že som to vedel. Ale vedel.';

  @override
  String get shareEdgeStockTomorrow => 'Dnes hore. Zajtra nie je moja vec.';

  @override
  String shareEdgeStockGreenLooks(String name) {
    return '$name v zelenom. Sluší to.';
  }

  @override
  String get shareEdgeStockEgoSteady => 'Graf hore. Ego v pokoji.';

  @override
  String get shareEdgeStockDontClap => 'Netlieskaj. Len sa pozri.';

  @override
  String get shareEdgeStockDoubleDigits => 'Dvojciferný rast. To beriem.';

  @override
  String shareEdgeStockCheckShorts(String change) {
    return 'Hore o $change. Shortisti, žijete?';
  }

  @override
  String get shareEdgeStockCalmAsEver => 'Červený deň. Pokoj ako vždy.';

  @override
  String shareEdgeStockZoomOut(String change) {
    return 'Dole o $change. Oddiaľ graf.';
  }

  @override
  String get shareEdgeStockPanicOptional =>
      'Poklesy sa dejú. Panika je voliteľná.';

  @override
  String shareEdgeStockCharacterArc(String change) {
    return 'Dole o $change. Vývoj postavy.';
  }

  @override
  String get shareEdgeStockPlotTwist => 'Pokles, nie dejový zvrat.';

  @override
  String get shareEdgeStockStillHere => 'Dnes dole. Stále tu.';

  @override
  String get shareEdgeStockAsIntended => 'Volatilita: funguje, ako má.';

  @override
  String get shareEdgeStockBadDay => 'Aj graf má zlý deň.';

  @override
  String shareEdgeStockDeepBreaths(String change) {
    return 'Dole o $change. Zhlboka dýchaj.';
  }

  @override
  String get shareEdgeStockRiveting => 'Nič sa nestalo. Napínavé.';

  @override
  String get shareEdgeStockBoringUnderrated =>
      'Plochý deň. Nuda je podceňovaná.';

  @override
  String get shareEdgeStockSideways => 'Bokom je tiež smer.';

  @override
  String get shareEdgeStockSuspicious => 'Dnes žiadna dráma. Podozrivé.';

  @override
  String get shareEdgeStockNap => 'Graf si zdriemol.';

  @override
  String get shareEdgeStockPaintDry => 'Sledujem, ako rastie tráva. Profesne.';

  @override
  String get shareEdgeStockUnchanged => 'Bez zmeny. Bez stresu.';

  @override
  String get shareEdgeStockShortUnbothered => 'Short a v pohode.';

  @override
  String get shareEdgeStockNotEverythingUp => 'Nie všetko ide hore.';

  @override
  String get shareEdgeStockGravity => 'Gravitácia je tiež stratégia.';

  @override
  String get shareEdgeStockShortHype => 'Shortujem hype. Zdvorilo.';

  @override
  String get shareEdgeStockShortContrarian => 'Proti prúdu, s grafom.';

  @override
  String get shareEdgeStockFlipSide => 'Niekto musí byť na druhej strane.';

  @override
  String shareEdgeStockAsPlanned(String change) {
    return 'Dole o $change. Podľa plánu.';
  }

  @override
  String get shareEdgeStockICanWait => 'Dnes hore. Počkám.';

  @override
  String get shareEdgeBragQuietlyGreen => 'Potichu v zelenom.';

  @override
  String get shareEdgeBragGreenSuits => 'Zelená mi pristane.';

  @override
  String get shareEdgeBragCopyMe => 'Vysvetlím? Nie. Skopíruješ ma.';

  @override
  String get shareEdgeBragHumbleWorking => 'Skromnosť? Pracujem na nej.';

  @override
  String get shareEdgeBragNotVibes => 'Výsledky, nie pocity.';

  @override
  String get shareEdgeBragMildlyPleased => 'Prekvapenie žiadne. Radosť mierna.';

  @override
  String get shareEdgeBragNotAPromise => 'Minulé výsledky. Nie sľub.';

  @override
  String get shareEdgeBragBeforeItChanges => 'Screenshot, kým sa to zmení.';

  @override
  String get shareEdgeBragMainCharacter => 'Energia hlavnej postavy.';

  @override
  String shareEdgeBragUnbearable(String amount) {
    return '$amount. Teraz budem neznesiteľný.';
  }

  @override
  String get shareEdgeBragBeingCalm => 'Toto je moja pokojná verzia.';

  @override
  String get shareEdgeBragAllegedly => 'Veľké číslo. Malé ego. Vraj.';

  @override
  String get shareEdgeBragStillAWin => 'Malé víťazstvo. Stále víťazstvo.';

  @override
  String shareEdgeBragRome(String amount) {
    return '$amount. Ani Rím nepostavili za deň.';
  }

  @override
  String get shareEdgeBragModest => 'Skromné. Ako ja.';

  @override
  String get shareEdgeBragHumbled => 'Dočasná lekcia pokory.';

  @override
  String get shareEdgeBragRedPhase => 'Červená je len fáza.';

  @override
  String shareEdgeBragLessons(String amount) {
    return 'Mínus $amount. Lekcie v cene.';
  }

  @override
  String get shareEdgeBragNotOut => 'V mínuse, nie mimo hry.';

  @override
  String get shareEdgeBragGrowth => 'Zdieľam svoje straty. Osobný rast.';

  @override
  String get shareEdgeBragHumbleEra => 'Toto je moja skromná éra.';

  @override
  String get shareEdgeBragOnTheChin => 'Inkasované. S gráciou.';

  @override
  String get shareEdgeBragNotMyBest => 'Nie môj najlepší deň. Ani posledný.';

  @override
  String get shareEdgeBragDignified => 'Červená, ale dôstojne.';

  @override
  String get shareEdgeBragTuition => 'Straty sú školné.';

  @override
  String get shareEdgeBragNetCalm => 'Čistá nula. Čistý pokoj.';

  @override
  String get shareEdgeBragBalanced => 'Na nule. Dokonale vyvážené.';

  @override
  String get shareEdgeBragDidntPanic => 'Bez zisku. Bez straty. Bez paniky.';

  @override
  String get shareEdgeBragUndefeated => 'Nula nikdy neprehrá.';

  @override
  String get shareEdgeBragWithStyle => 'Bokom, ale štýlovo.';

  @override
  String get shareEdgeBragSharedAnyway =>
      'Nie je na čo pozerať. Zdieľam aj tak.';

  @override
  String get shareEdgeBragSteadyHands => 'Rovná čiara. Pokojné ruky.';

  @override
  String get shareEdgeBragBlinked => 'Trh žmurkol. Ja nie.';

  @override
  String get shareEdgeBragEvenTemper => 'Vyrovnané. Ako moja povaha.';

  @override
  String get shareEdgeBragNoDrama => 'Nula drámy. Nula zmeny.';

  @override
  String get bragEdgeWonToldPolitely => 'Hovoril som ti to. Slušne.';

  @override
  String get bragEdgeWonNormal => 'Mal som pravdu. Ostanem nad vecou.';

  @override
  String get bragEdgeWonMyFavour => 'Rozhodnuté v môj prospech.';

  @override
  String get bragEdgeWonPaysSometimes => 'Mať pravdu sa oplatí. Niekedy.';

  @override
  String get bragEdgeWonAgreed => 'Trh súhlasil. Nakoniec.';

  @override
  String get bragEdgeWonMySide => 'Moja voľba vyšla.';

  @override
  String get bragEdgeWonThenPayout => 'Najprv trpezlivosť, potom výplata.';

  @override
  String get bragEdgeWonNoNotes => 'Bez pripomienok.';

  @override
  String get bragEdgeWonFutureSelf => 'Screenshot pre moje budúce ja.';

  @override
  String get bragEdgeWonEarlyThenRight => 'Najprv priskoro. Potom správne.';

  @override
  String get bragEdgeWonCollecting => 'Potichu inkasujem.';

  @override
  String get bragEdgeWonNotSurprised => 'Hral by som prekvapeného. Nie som.';

  @override
  String get receiptEdgeSentNoHold => 'Odoslané. Bez čakacej melódie.';

  @override
  String get receiptEdgeSentBeforeBank => 'Hotovo skôr, než banka otvorila.';

  @override
  String get receiptEdgeSentDrama => 'Peniaze sa pohli. Dráma nie.';

  @override
  String get receiptEdgeSentBusinessDays => 'Sekundy, nie pracovné dni.';

  @override
  String get receiptEdgeSentThankLater => 'Odoslané. Poďakuješ neskôr.';

  @override
  String get receiptEdgeSentEfficient => 'Štedro a efektívne.';

  @override
  String get receiptEdgeSentOneTap => 'Jedno ťuknutie. Žiadne formuláre.';

  @override
  String get receiptEdgeSentPaidUp => 'Vyrovnané. Idem ďalej.';

  @override
  String get receiptEdgeSentAdult => 'Vybavené. Ako dospelý človek.';

  @override
  String receiptEdgeSentGone(String amount) {
    return '$amount, preč za pár sekúnd.';
  }

  @override
  String get receiptEdgeSentSaga => 'Posielanie peňazí nemá byť sága.';

  @override
  String get receiptEdgeReceivedCasual => 'Prišli peniaze. Tvárim sa nenútene.';

  @override
  String get receiptEdgeReceivedNoted => 'Prijaté. Zaznamenané. Ocenené.';

  @override
  String receiptEdgeReceivedRicher(String amount) {
    return 'O $amount bohatší. V pohode.';
  }

  @override
  String get receiptEdgeReceivedThankYou => 'Dorazilo skôr než ďakovná správa.';

  @override
  String get receiptEdgeReceivedMoodUp => 'Peniaze dnu. Nálada hore.';

  @override
  String get receiptEdgeReceivedGrace => 'Prijaté s gráciou.';

  @override
  String get receiptEdgeReceivedAskTwice => 'Netreba bolo pýtať sa dvakrát.';

  @override
  String get receiptEdgeReceivedUnscheduled => 'Výplata mimo plánu.';

  @override
  String get receiptEdgeReceivedNoMiddle =>
      'Dorazilo. Žiadna banka medzi nami.';

  @override
  String get receiptEdgeReceivedCompliments =>
      'Prijímam komplimenty aj platby.';

  @override
  String get receiptEdgeIncomingAlmost => 'Takmer tu. Nevis nad tým.';

  @override
  String get receiptEdgeIncomingLoading => 'Načítava sa. Zachovaj pokoj.';

  @override
  String get receiptEdgeIncomingRefreshing =>
      'Je na ceste. Obnovovanie nepomôže.';

  @override
  String get receiptEdgeIncomingNotChecking => 'Je na ceste. Nekontrolujem to.';

  @override
  String get receiptEdgeIncomingPending => 'Čaká sa. Ako na všetko dobré.';

  @override
  String get receiptEdgeIncomingPatienceMode =>
      'Na ceste. Režim trpezlivosti zapnutý.';

  @override
  String get receiptEdgeIncomingSnacks =>
      'Na ceste. Občerstvenie nie je v cene.';

  @override
  String get receiptEdgeIncomingMinute => 'Dobré veci chvíľu trvajú.';

  @override
  String get receiptEdgeIncomingMotion => 'Peniaze v pohybe.';

  @override
  String get receiptEdgeIncomingWatched => 'Sledovaný prevod nikdy nedorazí.';

  @override
  String get receiptEdgeMovedFurniture => 'Prestavujem nábytok.';

  @override
  String get receiptEdgeMovedDidntLose => 'Presunuté. Nie stratené.';

  @override
  String get receiptEdgeMovedPockets => 'Z ľavého vrecka do pravého.';

  @override
  String get receiptEdgeMovedRelocated => 'Peniaze, presťahované.';

  @override
  String get receiptEdgeMovedNewRoom => 'Ten istý majiteľ. Nová izba.';

  @override
  String get receiptEdgeMovedHousekeeping => 'Upratovanie, ale pre peniaze.';

  @override
  String get receiptEdgeMovedShuffle => 'Strategický presun.';

  @override
  String get receiptEdgeMovedGrownUp => 'Presúvam peniaze ako dospelý.';

  @override
  String get receiptEdgeMovedOrganised => 'Usporiadané. Aspoň na chvíľu.';

  @override
  String get receiptEdgeMovedTidying => 'Len upratujem.';

  @override
  String get receiptEdgeMovedAllocating => 'Alokujem. Veľmi pokojne.';

  @override
  String get receiptEdgeBoughtOverthink => 'Bez zbytočného premýšľania.';

  @override
  String get receiptEdgeBoughtPile => 'Pridané na kôpku.';

  @override
  String get receiptEdgeBoughtAccumulation => 'Tiché hromadenie.';

  @override
  String get receiptEdgeBoughtToldNoOne => 'Nikto o tom nevedel. Až doteraz.';

  @override
  String get receiptEdgeBoughtNotTiming => 'Kupujem. Trh nečasujem.';

  @override
  String receiptEdgeBoughtConviction(String amount) {
    return '$amount presvedčenia.';
  }

  @override
  String get receiptEdgeBoughtPatience => 'Krok jedna: kúpiť. Krok dva: čakať.';

  @override
  String get receiptEdgeBoughtNoise => 'Kupujem. Šum ignorujem.';

  @override
  String get receiptEdgeBoughtBackToDay => 'Kúpené. Späť k svojmu dňu.';

  @override
  String get receiptEdgeBoughtShoes => 'Niekto si kupuje topánky.';

  @override
  String get receiptEdgeSoldKeptCool => 'Časť predaná. Chladná hlava.';

  @override
  String get receiptEdgeSoldNoRegrets => 'Zamenené. Bez ľútosti. Zatiaľ.';

  @override
  String get receiptEdgeSoldDidntCheck => 'Predané. Cenu už nekontrolujem.';

  @override
  String get receiptEdgeSoldLiquidity => 'Likvidita získaná.';

  @override
  String get receiptEdgeSoldLeftDrama => 'Peniaze beriem. Drámu nechávam.';

  @override
  String get receiptEdgeSoldSleeping => 'Predané. Spím pokojne.';

  @override
  String get receiptEdgeSoldCashPosition => 'Hotovosť je tiež pozícia.';

  @override
  String get receiptEdgeSoldDeliberately => 'Presun do hotovosti. Zámerne.';

  @override
  String get receiptEdgeSoldPressed => 'Tlačidlo Predať: stlačené. Pokojne.';

  @override
  String get receiptEdgeSoldLittleCash => 'Trocha hotovosti nikdy nezaškodí.';

  @override
  String get receiptEdgePredictedCommitted => 'Som v tom. Viac-menej.';

  @override
  String get receiptEdgePredictedHardPart => 'Čakanie je to najťažšie.';

  @override
  String get receiptEdgePredictedSkin =>
      'Názor, teraz aj s vlastnými peniazmi.';

  @override
  String get receiptEdgePredictedNails => 'Hotovo. Nechty zatiaľ celé.';

  @override
  String get receiptEdgePredictedTookSide => 'Strana vybraná. Hlava chladná.';

  @override
  String get receiptEdgePredictedJustMySide => 'Nie rada. Len moja strana.';

  @override
  String get receiptEdgePredictedResolution => 'Uvidíme sa pri výsledku.';

  @override
  String receiptEdgePredictedThatsThePost(String amount, String side) {
    return '$amount za $side. To je celý post.';
  }

  @override
  String get receiptEdgeUpInUpOut => 'Dnu. Hore. Von.';

  @override
  String get receiptEdgeUpEgo => 'Zisk vybraný. Ego zostalo doma.';

  @override
  String get receiptEdgeUpWhileGreen => 'Von, kým to bolo zelené.';

  @override
  String get receiptEdgeUpWhenToLeave => 'Vedieť, kedy odísť, je umenie.';

  @override
  String receiptEdgeUpDoneHere(String amount) {
    return '$amount. Tu je hotovo.';
  }

  @override
  String get receiptEdgeUpBooked => 'Zaúčtované.';

  @override
  String get receiptEdgeUpNoEncore => 'Zelený odchod. Bez prídavku.';

  @override
  String get receiptEdgeUpGreed => 'Chamtivosť nie je stratégia.';

  @override
  String get receiptEdgeUpDiscipline => 'Odchod v pluse. Vzácna disciplína.';

  @override
  String get receiptEdgeUpWinIsWin => 'Zisk je zisk.';

  @override
  String get receiptEdgeDownDignity => 'Stratu som odrezal. Dôstojnosť nie.';

  @override
  String get receiptEdgeDownExits => 'Aj odchod je umenie.';

  @override
  String get receiptEdgeDownQuick => 'Vedľa, ale aspoň rýchlo.';

  @override
  String get receiptEdgeDownLessonKept => 'Von včas. Lekcia zostáva.';

  @override
  String get receiptEdgeDownStubborn => 'Radšej von ako tvrdohlavo.';

  @override
  String get receiptEdgeDownTookL => 'Prehra prijatá. Potvrdenie mám.';

  @override
  String get receiptEdgeDownNotMyDay => 'Zatvorené. Nebol môj deň.';

  @override
  String get receiptEdgeDownZeroTears => 'Červený odchod. Nula sĺz.';

  @override
  String get receiptEdgeDownHalfSkill => 'Priznať to je polovica umenia.';

  @override
  String receiptEdgeDownTuition(String amount) {
    return '$amount. Školné zaplatené.';
  }

  @override
  String get receiptEdgeFlatRoundTrip => 'Spiatočná cesta. Bez suvenírov.';

  @override
  String get receiptEdgeFlatWiser => 'Späť na štarte. Múdrejší.';

  @override
  String get receiptEdgeFlatZeroStress => 'Nulový súčet. Nulový stres.';

  @override
  String get receiptEdgeFlatNoHarm => 'Žiadna škoda. Žiadny faul.';

  @override
  String get receiptEdgeFlatShrugged => 'Trh pokrčil plecami. Ja tiež.';

  @override
  String get receiptEdgeFlatStory => 'Čistý výsledok: príbeh.';

  @override
  String get receiptEdgeLostNextQuestion => 'Ďalšia otázka.';

  @override
  String get receiptEdgeLostRudely => 'Trh nesúhlasil. Nezdvorilo.';

  @override
  String get receiptEdgeLostHumour => 'Jedna prehra. Humor zostal.';

  @override
  String get receiptEdgeLostCompany => 'Vedľa, ale v dobrej spoločnosti.';

  @override
  String get receiptEdgeLostOnMe => 'Toto ide na mňa.';

  @override
  String get receiptEdgeLostConfidence => 'Ľahšia peňaženka. Rovnaké ego.';

  @override
  String get receiptEdgeLostWrongly => 'Trafil som. Vedľa.';

  @override
  String get receiptEdgeLostGraceful => 'Prehrať s gráciou je flex.';

  @override
  String get receiptEdgeLostOddsWereOdds => 'Šance boli šance.';

  @override
  String get receiptEdgeLostAlreadyMoved => 'Idem ďalej. Vlastne už som ďalej.';

  @override
  String get receiptEdgeLostUpLesson => 'O odhad menej. O lekciu viac.';

  @override
  String get receiptEdgePaidResolved => 'Rozhodnuté. Prijaté.';

  @override
  String get receiptEdgePaidNormal => 'Výplata dorazila. Tvárim sa normálne.';

  @override
  String receiptEdgePaidInFull(String amount) {
    return '$amount, vyplatené v plnej výške.';
  }

  @override
  String get receiptEdgePaidCourtesy => 'Výplata za to, že som mal pravdu.';

  @override
  String get receiptEdgeOpenedPulse => 'Pozícia otvorená. Pulz v norme.';

  @override
  String get receiptEdgeOpenedCalmly => 'Pokojne dnu. Pokojne aj von.';

  @override
  String receiptEdgeOpenedInAt(String price) {
    return 'Vstup za $price. Zaznamenané.';
  }

  @override
  String get receiptEdgeOpenedNotRefreshing =>
      'Som dnu. Neobnovujem každú minútu.';

  @override
  String get receiptEdgeOpenedSized => 'Presvedčenie, zodpovedne dávkované.';

  @override
  String get receiptEdgeOpenedJustMine => 'Nie rada. Len môj obchod.';

  @override
  String get receiptEdgeOpenedUnderstanding => 'Graf a ja si rozumieme.';

  @override
  String get receiptEdgeOpenedMyProblem => 'Môj vstup. Môj problém.';

  @override
  String get receiptEdgeOpenedEither => 'Pripravený na oba smery.';

  @override
  String shareMessageChallengeNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, môj tip: $outcome na $title. Vezmi opačnú stranu, alebo sa pridaj. $amount platím ja: $url';
  }

  @override
  String shareMessageChallengeUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Môj tip: $outcome na $title. Vezmi opačnú stranu, alebo sa pridaj. $amount platím ja: $url';
  }

  @override
  String get claimChallengeOtherSide => 'Vziať opačnú stranu';

  @override
  String get claimChallengeSameSide => 'Rovnaká strana ako kamarát';

  @override
  String claimChallengeFriendOn(String outcome) {
    return 'Kamarát je za $outcome';
  }

  @override
  String get activityLatest => 'Najnovšie';

  @override
  String get activityEarlier => 'Skôr';

  @override
  String polyRowLeads(String leader, String chance) {
    return '$leader vedie · $chance';
  }

  @override
  String get predictAboveTarget => 'nad cieľom';

  @override
  String get predictBelowTarget => 'pod cieľom';

  @override
  String get sendAPrediction => 'Poslať predpoveď';

  @override
  String get sendAnInvestment => 'Poslať investíciu';

  @override
  String get sendAPredictionSub => 'Dostanú predpoveď, ktorú vyberieš';

  @override
  String get sendAnInvestmentSub => 'Dostanú investíciu, ktorú vyberieš';

  @override
  String get sendPickOutcomeSub => 'Vyber výsledok, ktorý dostanú';

  @override
  String get sendPickAmountSub => 'Koľko dostanú?';

  @override
  String get sendToAFriendLabel => 'Kamarátovi';

  @override
  String get sendPickRowSub => 'Alebo investíciu. Vyhľadaj trh, vyber stranu';

  @override
  String get chartSheetChartType => 'Typ grafu';

  @override
  String get chartGroupTrend => 'Trend';

  @override
  String get chartGroupMomentum => 'Momentum';

  @override
  String get chartGroupVolatility => 'Volatilita';

  @override
  String get chartGroupDisplay => 'Zobrazenie';

  @override
  String get chartLogScaleNote => 'Rovnaký % pohyb, rovnaká výška';

  @override
  String get chartYourTrades => 'Tvoje obchody';

  @override
  String get chartYourTradesNote => 'Tvoje nákupy a predaje tu';

  @override
  String get chartIndSmaNote => 'Dlhodobý trend, pomaly sa otáča';

  @override
  String get chartIndStNote => 'Posuvný stop, ktorý sa otočí s trendom';

  @override
  String get chartIndSrsiNote => 'Rýchle výkyvy prekúpenosti a prepredanosti';

  @override
  String get chartIndAtrNote => 'Ako ďaleko sa jedno obdobie zvyčajne pohne';

  @override
  String get chartIndIchimokuNote => 'Trend a úrovne v jednom oblaku';

  @override
  String get chartIndPivotNote => 'Dnešné úrovne zo včerajšieho rozpätia';

  @override
  String get chartIndAdxNote => 'Aký silný je trend';

  @override
  String get chartIndObvNote => 'Či pohyb podporuje objem';

  @override
  String get chartIndVp => 'Objemový profil';

  @override
  String get chartIndVpNote => 'Ceny, kde sa najviac obchodovalo';

  @override
  String chartPriceLimit(String name) {
    return '$name je vypnuté: na cenu sa zmestia štyri';
  }

  @override
  String chartIndSettingsTitle(String name) {
    return 'Nastavenia $name';
  }

  @override
  String get chartParamLength => 'Dĺžka';

  @override
  String get chartParamFast => 'Rýchla';

  @override
  String get chartParamSlow => 'Pomalá';

  @override
  String get chartParamSignal => 'Signál';

  @override
  String get chartParamMultiplier => 'Násobiteľ';

  @override
  String get chartParamRsiLength => 'Dĺžka RSI';

  @override
  String get chartParamStochLength => 'Dĺžka stochastiky';

  @override
  String get chartParamSmoothK => 'Vyhladenie %K';

  @override
  String get chartParamSmoothD => 'Vyhladenie %D';

  @override
  String get chartParamRows => 'Riadky';

  @override
  String get chartParamSmoothing => 'Vyhladenie';

  @override
  String get chartParamConversion => 'Konverzná línia';

  @override
  String get chartParamBase => 'Základná línia';

  @override
  String get chartParamSpanB => 'Rozpätie B';

  @override
  String get chartParamDisplacement => 'Posun';

  @override
  String get polyPeriodMatch => 'Zápas';

  @override
  String get polyPeriodFullGame => 'Celý zápas';

  @override
  String polyPeriodGame(int number) {
    return 'Hra $number';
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
  String get polyPeriodFirstHalf => '1. polčas';

  @override
  String get polyPeriodSecondHalf => '2. polčas';

  @override
  String polyPeriodQuarter(int number) {
    return 'Q$number';
  }

  @override
  String polyPeriodPeriod(int number) {
    return '$number. tretina';
  }

  @override
  String get polyPeriodFirstFive => 'Prvých 5 zmien';

  @override
  String get polyPeriodFirstInning => '1. zmena';

  @override
  String get polyLineSetHandicap => 'Handicap na sety';

  @override
  String get polyLineTotalGames => 'Spolu hier';

  @override
  String get polyLineTotalSets => 'Spolu setov';

  @override
  String get polyLineTotalKills => 'Spolu zabití';

  @override
  String get polyLineTotalRounds => 'Spolu kôl';

  @override
  String get polyLineDuration => 'Trvanie';

  @override
  String get polyLineTeamTotals => 'Súčty tímov';

  @override
  String get polyLinePlayers => 'Hráči';

  @override
  String polyLinesNotTrading(int count) {
    return 'Zatiaľ sa neobchoduje · $count';
  }

  @override
  String polyLinesSettled(int count) {
    return 'Rozhodnuté · $count';
  }

  @override
  String get polySideOver => 'Viac';

  @override
  String get polySideUnder => 'Menej';

  @override
  String get sendPickCardSub => 'Vyber trh, stranu a sumu';

  @override
  String get sendPredictionCta => 'Poslať predpoveď';

  @override
  String get sendInvestmentCta => 'Poslať investíciu';

  @override
  String get sendPickYourFriend => 'Tvoj kamarát';

  @override
  String sendPickGets(String who, String amount, String market, String side) {
    return '$who dostane $amount na $market — $side';
  }

  @override
  String sendPickSideAtChance(String side, String chance) {
    return '$side pri $chance';
  }

  @override
  String get sendPickHowItWorks => 'Vyzdvihne si ich a jedným ťuknutím zadá';

  @override
  String get shareCardPredictionForYou => 'Predpoveď pre teba';

  @override
  String shareCardPredictionForNamed(String name) {
    return '$name, predpoveď pre teba';
  }

  @override
  String get slipShareEnterAmount => 'Zadaj sumu na odoslanie';

  @override
  String slipShareMinimum(String amount) {
    return 'Na odoslanie zadaj aspoň $amount';
  }

  @override
  String slipShareYesOnly(String outcome) {
    return 'Poslať sa dá len „Áno“ na $outcome. Prepni na „Áno“ a pošli to.';
  }

  @override
  String get sendPickMarketHow =>
      'Nájdi trh, vyber stranu a sumu a potom ťukni na Sal a pošli to';

  @override
  String slipSendCta(String amount, String side) {
    return 'Poslať $amount · $side';
  }

  @override
  String slipSendYesOnly(String outcome) {
    return 'Poslať sa dá len „Áno“ na $outcome';
  }

  @override
  String get sendPickChipFriend => 'Posielaš kamarátovi';

  @override
  String get sendPickSearchHint => 'Hľadať predpovede a investície';

  @override
  String get sendPickSheetTitle => 'Vyber darček';

  @override
  String sendPickSheetTitleNamed(String name) {
    return 'Vyber darček pre príjemcu: $name';
  }

  @override
  String sendPickChipForNamed(String name) {
    return 'Príjemca: $name';
  }

  @override
  String sendPickTradeSide(String side) {
    return 'Poslať $side';
  }

  @override
  String get sendPickBarPickOutcome => 'Vyber výsledok';

  @override
  String sendPickBarBuyingFor(String name) {
    return 'Kúpiš to a dostane to $name';
  }

  @override
  String get sendPickBarBuyingForFriend => 'Kupuješ to pre kamaráta';

  @override
  String get inviteCardCaps => 'Máš pozvánku';

  @override
  String inviteCardDiscount(String discount) {
    return 'Zľava $discount';
  }

  @override
  String get inviteCardFees => 'na poplatky Kute';

  @override
  String get inviteCardJoin => 'Pridaj sa ku mne na Kute';

  @override
  String get inviteCardUseCode => 'Pri registrácii použi môj kód';

  @override
  String get shareEdgeInviteWelcome => 'Priviedol som ťa sem. Niet za čo.';

  @override
  String get shareEdgeInviteGroupChat => 'Tvoj skupinový chat toto potreboval.';

  @override
  String get shareEdgeInviteSurprised =>
      'Dostal si odporúčanie. Tvár sa prekvapene.';

  @override
  String get shareEdgeInviteTwice => 'Nenúť ma pýtať sa dvakrát.';

  @override
  String get shareEdgeInviteChainLetter =>
      'Nie je to reťazový e-mail. Je to o niečo lepšie.';

  @override
  String get shareEdgeInviteCut =>
      'Ja dostanem podiel. Ty zľavu. Všetci sú v pohode.';

  @override
  String get shareEdgeInviteFees => 'Nižšie poplatky. Rovnako názorov.';

  @override
  String get shareEdgeInviteDog => 'Zľava je skutočná. Psa to nechá chladným.';

  @override
  String get balanceGoalShareMyLevel => 'Zdieľať moju úroveň';

  @override
  String get goalCardCaps => 'Moja úroveň';

  @override
  String get shareEdgeGoalNotFlex => 'Žiadne chválenie. Len úroveň.';

  @override
  String get shareEdgeGoalUnimpressed => 'Sal to preveril. Stále bez dojmu.';

  @override
  String get shareEdgeGoalNoRush => 'Úroveň po úrovni. Žiadny zhon.';

  @override
  String get shareEdgeGoalNobodyAsked => 'Nikto sa nepýtal. Zdieľam aj tak.';

  @override
  String get shareEdgeGoalSaysNothing =>
      'Sal hovorí, že to nič nie je. Hovorí to často.';

  @override
  String get shareEdgeGoalOnPurpose => 'Pomalý výstup. Naschvál.';

  @override
  String get shareEdgeGoalNoTrophy => 'Žiadna trofej. Len pes a úroveň.';

  @override
  String get shareEdgeGoalYourTurn => 'Si na rade. Sal počká.';

  @override
  String get receiveArrivesAsBitcoin => 'Príde ako bitcoin';

  @override
  String get sendEmailNoLightning => 'E-mail, bez adresy Lightning';

  @override
  String get barNeedLightningAddress => 'Žiadna adresa Lightning';

  @override
  String get orderNoticePlacingPrediction => 'Zadáva sa tvoja predpoveď';

  @override
  String get orderNoticePlacingOrder => 'Zadáva sa tvoj príkaz';

  @override
  String get orderNoticeWaitingMoney => 'Čakáme, kým prídu tvoje peniaze';

  @override
  String get orderNoticeConverting => 'Meníme tvoje doláre';

  @override
  String get orderNoticeSettingUp => 'Nastavujeme tvoj účet';

  @override
  String get orderNoticeSending => 'Odosielame tvoj príkaz';

  @override
  String get orderNoticeConfirming => 'Overuje sa na platforme';

  @override
  String get orderNoticePredictionPlaced => 'Predpoveď zadaná';

  @override
  String get orderNoticeOrderPlaced => 'Príkaz zadaný';

  @override
  String get orderNoticePredictionNotPlaced => 'Predpoveď nebola zadaná';

  @override
  String get orderNoticeOrderNotPlaced => 'Príkaz nebol zadaný';

  @override
  String get orderNoticeNotConfirmed => 'Zatiaľ nepotvrdené';

  @override
  String get orderNoticeOpenToSee => 'Otvor Kute a pozri si, čo sa stalo.';

  @override
  String get orderNoticeProgressChannel => 'Zadávané príkazy';

  @override
  String get orderNoticeProgressChannelDescription =>
      'Priebeh predpovede alebo príkazu, keď je Kute na pozadí.';

  @override
  String get orderNoticeResultChannel => 'Výsledky príkazov';

  @override
  String get orderNoticeResultChannelDescription =>
      'Či predpoveď alebo príkaz zadané, keď bol Kute na pozadí, prešli.';

  @override
  String get predictionsInstant => 'Okamžité';

  @override
  String get categoryInstantLengths => '5 min · 15 min · 1 hodina · 4 hodiny';

  @override
  String get categoryFiveMinuteMarkets => '5-minútové trhy';

  @override
  String predictRoundNow(String time) {
    return 'Teraz · $time';
  }

  @override
  String get predictRoundNoPricesYet => 'Zatiaľ bez cien';

  @override
  String predictQuickWin(String amount, String payout) {
    return '$amount · výhra $payout';
  }

  @override
  String predictUpOrDownLength(String asset, String length) {
    return '$asset Hore alebo Dole · $length';
  }

  @override
  String get standingPlacingPrediction => 'Zadávame vašu predpoveď';

  @override
  String get standingPlacingOrder => 'Zadávame váš príkaz';

  @override
  String get standingPlacingInvestment => 'Zadávame vašu investíciu';

  @override
  String get standingPredictionPlaced => 'Predpoveď zadaná';

  @override
  String get standingOrderPlaced => 'Príkaz zadaný';

  @override
  String get standingPredictionFailed =>
      'Vaša predpoveď nebola zadaná. Peniaze sú v Predpovediach, k dispozícii.';

  @override
  String get standingOrderFailed =>
      'Váš príkaz nebol zadaný. Peniaze sú v Investovaní, k dispozícii.';

  @override
  String get standingPredictionCancelled =>
      'Zrušené. Peniaze zostávajú v Predpovediach, k dispozícii.';

  @override
  String get standingOrderCancelled =>
      'Zrušené. Peniaze zostávajú v Investovaní, k dispozícii.';

  @override
  String standingPriceMoved(String price) {
    return 'Cena sa zmenila na $price. Ťuknutím zadáte za novú cenu.';
  }

  @override
  String get standingStagePlacing => 'Zadávame';

  @override
  String get standingStageApproval => 'Čaká na vaše schválenie';

  @override
  String get activityDollarsYield => 'Výnos z Dolárov';

  @override
  String chartHintPointOf(int current, int total) {
    return 'Bod $current z $total: ťukni do grafu.';
  }

  @override
  String get chartHintFinishShape =>
      'Ťukni znova na posledný bod na dokončenie.';

  @override
  String get chartToolGroupChannels => 'Kanály';

  @override
  String get chartToolGroupFibonacci => 'Fibonacci';

  @override
  String get chartToolGroupPositionsMeasure => 'Pozície a meranie';

  @override
  String chartToolGroupShowAll(String group) {
    return 'Všetky nástroje: $group';
  }

  @override
  String get chartLineWidth => 'Hrúbka čiary';

  @override
  String get chartFillOpacity => 'Výplň';

  @override
  String get chartDrawingLabels => 'Popisy';

  @override
  String get chartTextSize => 'Veľkosť textu';

  @override
  String get chartFibLevels => 'Úrovne';

  @override
  String chartPositionTarget(String price, String change) {
    return 'Cieľ $price  $change';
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
      other: '$count sviečok',
      few: '$count sviečky',
      one: '1 sviečka',
    );
    return '$_temp0 · $duration';
  }

  @override
  String get hlAdvTpNotPlaced => 'Take-profit nebol zadaný.';

  @override
  String get hlAdvSlNotPlaced => 'Stop-loss nebol zadaný.';

  @override
  String get hlAdvTpSlNotPlaced => 'Take-profit a stop-loss neboli zadané.';

  @override
  String hlAdvScaleLegsPlaced(int placed, int total) {
    return 'Zadaných bolo len $placed z $total objednávok.';
  }

  @override
  String get hlAdvPartlyFilled => 'Objednávka čiastočne vyplnená';

  @override
  String get hlAdvStillOpen => 'Stále otvorené';

  @override
  String get hlAdvRestStillOpen => 'Zvyšok objednávky je stále otvorený.';

  @override
  String hlAdvTwapMinimum(String amount) {
    return 'Objednávka TWAP musí mať aspoň $amount.';
  }

  @override
  String hlAdvTwapRunning(int minutes) {
    return 'Vaša objednávka TWAP beží $minutes min.';
  }

  @override
  String hlAdvScaleCountRange(int min, int max) {
    return 'Škálovanie berie $min až $max objednávok.';
  }

  @override
  String get hlAdvScaleSamePrice => 'Počiatočná a koncová cena sa musia líšiť.';

  @override
  String get hlAdvScaleBelowPrice => 'Obe ceny musia byť pod aktuálnou cenou.';

  @override
  String get hlAdvScaleAbovePrice => 'Obe ceny musia byť nad aktuálnou cenou.';

  @override
  String get hlAdvSlPastLiquidation =>
      'Tento stop-loss je za odhadovanou likvidačnou cenou, takže pozícia môže byť zlikvidovaná skôr.';

  @override
  String get hlAdvTrailingNotApproved =>
      'Objednávka sa vyplnila, ale trailing stop nebol zadaný, pretože nebol schválený.';

  @override
  String get getAppBannerTitle => 'Stiahni si aplikáciu Kute';

  @override
  String get getAppBannerSubtitle => 'K dispozícii pre iPhone a Android';

  @override
  String get chartPriceScale => 'Cenová škála';

  @override
  String get shareOpenInBrowserSafari =>
      'Táto stránka je otvorená v inej aplikácii. Pre Face ID a zachovanie peňaženky ju otvorte v Safari.';

  @override
  String get shareOpenInBrowserChrome =>
      'Táto stránka je otvorená v inej aplikácii. Ak chcete použiť prístupový kľúč a zachovať peňaženku, otvorte ju v Chrome.';

  @override
  String get shareOpenInAppBody => 'Máte aplikáciu Kute? Otvorte to tam.';

  @override
  String get shareOpenInApp => 'Otvoriť v aplikácii';

  @override
  String get hlLeftLedgerStopsOpen =>
      'Zatvorenie s Ledgerom nezruší príkazy stop a take profit pozície: každé zrušenie vyžaduje váš Ledger. Zrušte ich v Príkazoch, aby neuzavreli novú pozíciu.';

  @override
  String get maxChoiceDollars => 'Doláre';

  @override
  String get maxChoiceWallet => 'Doláre a Bitcoin';

  @override
  String get maxChoiceWalletNote =>
      'Váš Bitcoin sa pre tento príkaz vymení na doláre.';

  @override
  String get passkeyFoundTitleOne => 'Našli sme tvoju peňaženku';

  @override
  String get passkeyFoundTitleMany => 'Našli sme tvoje peňaženky';

  @override
  String passkeyFoundBodyOne(String method) {
    return 'Je uložená pomocou $method. Obnov ju alebo vytvor novú peňaženku.';
  }

  @override
  String passkeyFoundBodyMany(String method) {
    return 'Sú uložené pomocou $method. Obnov jednu z nich alebo vytvor novú peňaženku.';
  }

  @override
  String get passkeyFoundRestore => 'Obnoviť';

  @override
  String get passkeyFoundCreateNew => 'Vytvoriť novú peňaženku';

  @override
  String get passkeyFoundFindOlder => 'Nájsť staršie peňaženky';

  @override
  String get passkeyFoundFindNewer => 'Nájsť novšie peňaženky';

  @override
  String get passkeyReadyTitle => 'Vytvor si peňaženku';

  @override
  String passkeyReadyBody(String method) {
    return '$method je pripravené. Vytvoriť s ním peňaženku?';
  }

  @override
  String get orderWaiting => 'Čaká';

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
    return 'Kúpiť $outcome · za $price alebo menej';
  }

  @override
  String waitingPolySellLine(String outcome, String price) {
    return 'Predať $outcome · za $price alebo viac';
  }

  @override
  String waitingNowFillsAt(String now, String price) {
    return 'Teraz $now · vyplní sa za $price';
  }

  @override
  String waitingFillsAt(String price) {
    return 'Vyplní sa za $price';
  }

  @override
  String waitingBuyAt(String price) {
    return 'kúpiť za $price';
  }

  @override
  String waitingSellAt(String price) {
    return 'predať za $price';
  }

  @override
  String waitingNowAbove(String now, String percent) {
    return 'Teraz $now · $percent nad vašou cenou';
  }

  @override
  String waitingNowBelow(String now, String percent) {
    return 'Teraz $now · $percent pod vašou cenou';
  }

  @override
  String waitingNowAtPrice(String now) {
    return 'Teraz $now · na vašej cene';
  }

  @override
  String waitingTwapElapsed(String percent) {
    return 'Uplynulo $percent %';
  }

  @override
  String get orderScreenYourPrice => 'Vaša cena';

  @override
  String get orderScreenNow => 'Teraz';

  @override
  String orderScreenAbove(String percent) {
    return '$percent nad';
  }

  @override
  String orderScreenBelow(String percent) {
    return '$percent pod';
  }

  @override
  String get orderScreenFilledSoFar => 'Zatiaľ vyplnené';

  @override
  String get orderScreenChangePrice => 'Zmeniť cenu';

  @override
  String get orderScreenChangePriceSub =>
      'Potiahnite čiaru svojej ceny v grafe';

  @override
  String get orderScreenCancel => 'Zrušiť príkaz';

  @override
  String get orderScreenEnded => 'Už nečaká';

  @override
  String get webMovedTitle => 'Kute Money sa presťahovalo';

  @override
  String webMovedBodyPasskey(String address, String method) {
    return 'Kute Money je teraz na $address. Prihlás sa tam takto: $method.';
  }

  @override
  String webMovedBodyPhrase(String address) {
    return 'Kute Money je teraz na $address. Zapíš si svojich 12 slov a potom sa nimi prihlás tam.';
  }

  @override
  String webMovedOpen(String address) {
    return 'Otvoriť $address';
  }

  @override
  String get passkeyChoiceFooterWeb =>
      'Tvoje prihlásenie uloží prehliadač alebo správca hesiel ako prístupový kľúč. Ak si ten prístupový kľúč ponecháš, vždy sa dostaneš späť.';

  @override
  String get restoreUsePasskeyWeb => 'Použiť prístupový kľúč';

  @override
  String get restorePasskeyFailedWeb =>
      'Kute nedokázala obnoviť túto peňaženku cez prístupový kľúč. Skús to znova.';
}
