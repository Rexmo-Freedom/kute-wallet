// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Czech (`cs`).
class AppLocalizationsCs extends AppLocalizations {
  AppLocalizationsCs([String locale = 'cs']) : super(locale);

  @override
  String slipFundingInInvestingNormalTicket(String amount) {
    return 'Tvých $amount je v Investování. Formulář je opět pro běžný příkaz 1x.';
  }

  @override
  String slipFundingInDollarsNormalTicket(String amount) {
    return 'Tvých $amount je v Dolarech. Formulář je opět pro běžný příkaz 1x.';
  }

  @override
  String get slipAdvancedOrderOnItsWay =>
      'Váš příkaz z Pokročilého režimu je stále na cestě. Nový příkaz zadáte, až skončí.';

  @override
  String get hlNoOrderMoneyInInvesting =>
      'Žádný příkaz nebyl zadán. Peníze jsou na vašem investičním zůstatku.';

  @override
  String get hlExpoMoveNotReduceOnly =>
      'Tento příkaz není pouze ke snížení, proto ho nelze přesunout, dokud vaše pozice zde používá páku nebo sdílený zůstatek. Zrušte ho a zadejte příkaz pouze ke snížení.';

  @override
  String get slipLiqDependsOnShared =>
      'Závisí na dalších pozicích, které sdílejí tento zůstatek';

  @override
  String get slipLiqNoteTiers =>
      'Velké pozice jsou likvidovány dříve (maržové stupně platformy).';

  @override
  String get hlExpoReductionNoBracket =>
      'Příkaz, který tuto pozici snižuje, se odesílá pouze ke snížení, a proto nemůže mít take profit ani stop loss. Odeberte je, abyste ho mohli zadat.';

  @override
  String get hlLeverageNotAvailable => 'Páka teď není k dispozici.';

  @override
  String get hlExpoAboveOffer =>
      'Tato pozice používá větší páku, než jaká je zde nabízena, proto ji můžete jen snížit nebo uzavřít.';

  @override
  String get hlExpoCloseFirst =>
      'Tato pozice používá páku nebo sdílený zůstatek. Před otevřením opačné strany ji uzavřete.';

  @override
  String get hlLeverageSettingGone =>
      'Pozice nebo příkazy, pro které byl tento příkaz spočítán, už neexistují. Zkontrolujte příkaz znovu.';

  @override
  String hlSimpleTicketPosition(String setting) {
    return 'Vaše pozice na tomto trhu používá $setting. Navýšit ji můžete v Pokročilém režimu.';
  }

  @override
  String hlSimpleTicketOrders(String setting) {
    return 'Vaše otevřené příkazy na tomto trhu používají $setting. Nové příkazy zde zadáte v Pokročilém režimu.';
  }

  @override
  String get slipLiqNotEstimated => 'Neodhadnuto';

  @override
  String get hlExpoCrossPosition =>
      'Tato pozice používá sdílený zůstatek, proto ji zde můžete jen snížit nebo uzavřít.';

  @override
  String hlLeverageAboveMarketMax(int max) {
    return 'Tento trh umožňuje páku až $max×.';
  }

  @override
  String get hlCrossMarginUnavailable =>
      'Sdílený zůstatek není pro tento příkaz k dispozici.';

  @override
  String hlLeverageSetByPosition(String setting) {
    return 'Vaše pozice na tomto trhu používá $setting. Příkaz zde musí použít totéž.';
  }

  @override
  String hlLeverageSetByOrders(String setting) {
    return 'Vaše otevřené příkazy na tomto trhu používají $setting. Příkaz zde musí použít totéž.';
  }

  @override
  String get hlLeverageSettingUnreadable =>
      'Nepodařilo se ověřit páku tohoto trhu. Zkuste to za chvíli znovu.';

  @override
  String get hlLeverageSettingChecking => 'Ověřuje se páka tohoto trhu.';

  @override
  String hlLeverageLossLine(String leverage, String pct) {
    return 'Při $leverage× pohyb asi o $pct % proti vám znamená ztrátu celé částky.';
  }

  @override
  String get hlLeverageSharedLine =>
      'Se sdíleným zůstatkem může ztráta na této pozici vzít i zbytek vašich peněz v Investování, nejen tuto částku.';

  @override
  String get hlLeverageLockedPosition =>
      'Nastaveno vaší otevřenou pozicí na tomto trhu.';

  @override
  String get hlLeverageLockedOrders =>
      'Nastaveno vašimi otevřenými příkazy na tomto trhu.';

  @override
  String get hlExpoLeveragedPosition =>
      'Tato pozice používá páku, proto ji zde můžete jen snížit nebo uzavřít.';

  @override
  String get webBiometricOfferBody =>
      'Příště otevřete Kute bez zadávání PINu. Váš PIN funguje dál.';

  @override
  String get webBiometricOfferFailed =>
      'V tomto prohlížeči se to nepodařilo zapnout. Váš PIN Kute stále otevírá.';

  @override
  String webBiometricOfferWalletTitle(String method) {
    return 'Otevírejte Kute pomocí $method';
  }

  @override
  String webBiometricOfferWalletBody(String method) {
    return 'Místo PINu použijte stejné $method jako pro peněženku. Žádný nový passkey se nevytvoří.';
  }

  @override
  String get webBiometricBrowserPasskeyTitle =>
      'Uložit passkey pro tento prohlížeč?';

  @override
  String get webBiometricBrowserPasskeyBody =>
      'Zapnutím se ve správci hesel uloží passkey pro tento prohlížeč. Otevírá Kute jen zde a váš PIN funguje dál.';

  @override
  String get hlExpoNothingToReduce =>
      'Není tu žádná pozice, kterou by tento pokyn mohl zmenšit.';

  @override
  String get hlRejectNoAccount =>
      'Zatím tu nejsou žádné peníze k obchodování. Před zadáním tohoto pokynu přidejte peníze.';

  @override
  String get hlExpoPositionUnknown =>
      'Nepodařilo se ověřit vaši pozici na tomto trhu. Zkuste to za chvíli znovu.';

  @override
  String get hlProtectStopBelowPrice =>
      'Nastavte stop loss pod aktuální cenu, jinak pozici hned uzavře.';

  @override
  String get hlProtectStopAbovePrice =>
      'Nastavte stop loss nad aktuální cenu, jinak pozici hned uzavře.';

  @override
  String get hlProtectTakeAbovePrice =>
      'Nastavte take profit nad aktuální cenu, jinak pozici hned uzavře.';

  @override
  String get hlProtectTakeBelowPrice =>
      'Nastavte take profit pod aktuální cenu, jinak pozici hned uzavře.';

  @override
  String get hlProtectLimitAtOrBelowTrigger =>
      'Nastavte limitní cenu na spouštěcí cenu nebo pod ni.';

  @override
  String get hlProtectLimitAtOrAboveTrigger =>
      'Nastavte limitní cenu na spouštěcí cenu nebo nad ni.';

  @override
  String get hlProtectStopPastLiquidation =>
      'Tento stop je za likvidační cenou: pozice by byla zlikvidována dřív, než se spustí.';

  @override
  String get hlProtectLimitFillsNow =>
      'Tato cena je za tržní cenou: provede se hned, s vyšším poplatkem takera.';

  @override
  String hlProtectCloseCancelsOrders(int count) {
    return 'Uzavření celé pozice zruší i její příkazy stop a take profit ($count).';
  }

  @override
  String get hlProtectOrdersCancelledRow => 'Zrušené ochranné příkazy';

  @override
  String get hlProtectOrdersNotCancelledRow =>
      'Stále otevřené ochranné příkazy';

  @override
  String get hlProtectCancelAfterCloseFailed =>
      'Její příkazy stop a take profit se nepodařilo zrušit. Zrušte je v Příkazech, aby neuzavřely novou pozici.';

  @override
  String get hlProtectReplaceCancelFailed =>
      'Nový stop loss je zadaný, ale starý se nepodařilo zrušit. Zrušte ho v Příkazech.';

  @override
  String hlProtectExistingStop(String price) {
    return 'Tato pozice už má stop loss na $price. Při nahrazení se starý zruší až po zadání nového.';
  }

  @override
  String hlProtectExistingStops(int count) {
    return 'Tato pozice už má stop lossy: $count. Při nahrazení se staré zruší až po zadání nového.';
  }

  @override
  String get hlProtectReplaceStop => 'Nahradit';

  @override
  String get hlProtectAddStop => 'Přidat další';

  @override
  String get hlProtectCancelAllTitle => 'Zrušit všechny příkazy?';

  @override
  String hlProtectCancelAllCount(int count) {
    return 'Tím zrušíte všechny otevřené příkazy ($count).';
  }

  @override
  String hlProtectCancelAllWithStops(int count, int stops) {
    return 'Tím zrušíte všechny otevřené příkazy ($count), z toho chránících pozici: $stops.';
  }

  @override
  String get hlProtectCancelAllPredictionsToo =>
      'Zruší se i vaše příkazy v Predictions.';

  @override
  String hlProtectSizeLeft(String left, String total) {
    return 'Zbývá $left z $total';
  }

  @override
  String hlProtectPercentFilled(String percent) {
    return 'Provedeno $percent %';
  }

  @override
  String get hlProtectTrailPending =>
      'Váš poslední trailing stop na tomto trhu ještě není potvrzen. Zkontrolujte otevřené příkazy. Druhý příkaz odeslán nebyl.';

  @override
  String hlProtectStopAt(String price) {
    return 'Stop na $price';
  }

  @override
  String get hlProtectCancelOrderTitle => 'Zrušit tento příkaz?';

  @override
  String get totalBalance => 'Celkový zůstatek';

  @override
  String get or => 'nebo';

  @override
  String get recoverAccount => 'Obnovit účet';

  @override
  String get recoverPickWalletOne => 'Obnovit tuto peněženku?';

  @override
  String get recoverPickWalletMany => 'Vyber peněženku k obnovení';

  @override
  String get setPin => 'Nastavit PIN';

  @override
  String get unlock => 'Odemknout';

  @override
  String get exchange => 'Směnárna';

  @override
  String get pay => 'Zaplatit';

  @override
  String get home => 'Domů';

  @override
  String get analytics => 'Analýza';

  @override
  String get currency => 'Měna';

  @override
  String get language => 'Jazyk';

  @override
  String get bitcoinUnit => 'Jednotka bitcoinu';

  @override
  String get deleteWallet => 'Smazat peněženku';

  @override
  String get receiving => 'Přijímání';

  @override
  String get sending => 'Odesílání';

  @override
  String get portuguese => 'Portugalština';

  @override
  String get english => 'Angličtina';

  @override
  String get assets => 'Aktiva';

  @override
  String get comingSoon => 'Již brzy';

  @override
  String get swap => 'Směnit';

  @override
  String get receive => 'Přijmout';

  @override
  String get fastest => 'Nejrychlejší';

  @override
  String get paste => 'Vložit';

  @override
  String get flash => 'Blesk';

  @override
  String get sent => 'Odesláno';

  @override
  String get received => 'Přijato';

  @override
  String get fee => 'Poplatek';

  @override
  String get allTransactions => 'Všechny transakce';

  @override
  String get confirm => 'Potvrdit';

  @override
  String get cancel => 'Zrušit';

  @override
  String get yes => 'Ano';

  @override
  String get outgoing => 'Odchozí';

  @override
  String get incoming => 'Příchozí';

  @override
  String get multiple => 'Více';

  @override
  String get amount => 'Částka';

  @override
  String get type => 'Typ';

  @override
  String get invoice => 'Faktura';

  @override
  String get pleaseAuthenticateToOpenTheApp => 'Pro otevření aplikace se ověř';

  @override
  String get invalidAddress => 'Neplatná adresa';

  @override
  String get transactionSent => 'Transakce odeslána';

  @override
  String get transactionReceived => 'Transakce přijata';

  @override
  String get unconfirmed => 'Nepotvrzeno';

  @override
  String get confirmed => 'Potvrzeno';

  @override
  String get unknown => 'Neznámé';

  @override
  String get burn => 'Spálit';

  @override
  String get settings => 'Nastavení';

  @override
  String get swaps => 'Směny';

  @override
  String get orderId => 'ID objednávky';

  @override
  String get receivedAt => 'Přijato';

  @override
  String get sendTransaction => 'Odeslat transakci';

  @override
  String get status => 'Stav';

  @override
  String get confirmations => 'Potvrzení';

  @override
  String get needed => 'Potřeba';

  @override
  String get processing => 'Zpracovává se';

  @override
  String get done => 'Hotovo';

  @override
  String get error => 'Chyba';

  @override
  String get details => 'Podrobnosti';

  @override
  String get days => 'Dny';

  @override
  String get weeks => 'Týdny';

  @override
  String get amountIsTooSmall => 'Částka je příliš malá';

  @override
  String get deleted => 'Smazáno';

  @override
  String get delete => 'Smazat';

  @override
  String get claimed => 'Vyzvednuto';

  @override
  String get claim => 'Vyzvednout';

  @override
  String get currentBalance => 'Aktuální zůstatek';

  @override
  String get addressCopiedToClipboard => 'Adresa zkopírována do schránky';

  @override
  String get refund => 'Vrácení';

  @override
  String get custom => 'Vlastní';

  @override
  String get spending => 'Výdaje';

  @override
  String get income => 'Příjmy';

  @override
  String get words => 'slov';

  @override
  String get word => 'Slovo';

  @override
  String get backupWallet => 'Zálohovat peněženku';

  @override
  String get verify => 'Ověřit';

  @override
  String get incorrectSelectionsPleaseTryAgain =>
      'Nesprávný výběr. Zkus to znovu.';

  @override
  String get balance => 'Zůstatek';

  @override
  String get today => ' dnes';

  @override
  String get skip => 'Přeskočit';

  @override
  String get send => 'Odeslat';

  @override
  String get change => 'změna';

  @override
  String get services => 'Služby';

  @override
  String get wallets => 'Peněženky';

  @override
  String get security => 'Zabezpečení';

  @override
  String get logout => 'Odhlásit se';

  @override
  String get networkFee => 'Síťový poplatek';

  @override
  String get failed => 'Selhalo';

  @override
  String get retry => 'Zkusit znovu';

  @override
  String get createWallet => 'Vytvořit peněženku';

  @override
  String get dashboards => 'Přehledy';

  @override
  String get charts => 'Grafy';

  @override
  String get history => 'historie';

  @override
  String get transactionDetails => 'Podrobnosti transakce';

  @override
  String get date => 'Datum';

  @override
  String get pending => 'Čeká';

  @override
  String get origin => 'Původ';

  @override
  String get name => 'Název';

  @override
  String get completed => 'Dokončeno';

  @override
  String get instant => 'Okamžitě';

  @override
  String get openSupportChat => 'Otevřít chat podpory';

  @override
  String get paymentId => 'ID platby';

  @override
  String get welcome => 'Vítej,';

  @override
  String get dailyLimit => 'Denní limit';

  @override
  String get recover => 'Obnovit';

  @override
  String get affiliate => 'Partner';

  @override
  String get share => 'Sdílet';

  @override
  String get copy => 'Kopírovat';

  @override
  String get silver => 'Silver';

  @override
  String get gold => 'Gold';

  @override
  String get registered => 'Registrováno:';

  @override
  String get submit => 'Odeslat';

  @override
  String get affiliateCode => 'Partnerský kód';

  @override
  String get close => 'Zavřít';

  @override
  String get insufficientFunds => 'Nedostatek prostředků';

  @override
  String get waiting => 'Čeká se';

  @override
  String get amounts => 'Částky';

  @override
  String get fees => 'Poplatky';

  @override
  String get awaitingPayment => 'Čeká na platbu';

  @override
  String get about => 'Asi ';

  @override
  String get paymentReceived => 'Platba přijata';

  @override
  String get totalFees => 'Poplatky celkem';

  @override
  String get confirmPin => 'Potvrdit PIN';

  @override
  String get pinsDoNotMatch => 'PINy se neshodují';

  @override
  String get attemptsRemaining => 'zbývajících pokusů';

  @override
  String get support => 'Podpora';

  @override
  String get price => 'Cena: ';

  @override
  String get register => 'Registrovat';

  @override
  String get bitcoin => 'Bitcoin';

  @override
  String get username => 'Uživatelské jméno';

  @override
  String get payments => 'platby';

  @override
  String get migrate => 'Migrovat';

  @override
  String get invalidInput => 'Neplatný vstup';

  @override
  String get warning => 'Upozornění';

  @override
  String get information => 'Informace';

  @override
  String get fromAsset => 'Z aktiva';

  @override
  String get toAsset => 'Na aktivum';

  @override
  String get providerFee => 'Poplatek poskytovatele';

  @override
  String get networkFee2 => 'Síťový poplatek';

  @override
  String get minAmount => 'Min. částka';

  @override
  String get price2 => 'Cena';

  @override
  String get feeRate => 'Sazba poplatku';

  @override
  String get loading => 'Načítání...';

  @override
  String get buy => 'Koupit';

  @override
  String get sell => 'Prodat';

  @override
  String get deposit => 'Vklad';

  @override
  String get serviceFee => 'Servisní poplatek';

  @override
  String get store => 'Obchod';

  @override
  String get paymentStatus => 'Stav platby';

  @override
  String get paid => 'Zaplaceno';

  @override
  String get asset => 'Aktivum';

  @override
  String get recipient => 'Příjemce';

  @override
  String get confirmation => 'Potvrzení';

  @override
  String get transactionId => 'ID transakce';

  @override
  String get copied => 'Zkopírováno';

  @override
  String get blocks => 'bloků';

  @override
  String get purchase => 'Nákup';

  @override
  String get purchaseBitcoin => 'Koupit Bitcoin';

  @override
  String get next => 'Další';

  @override
  String get accounts => 'Účty';

  @override
  String get searchAction => 'Hledat';

  @override
  String get all => 'VŠE';

  @override
  String get confirmTransaction => 'Potvrdit transakci';

  @override
  String get syncing => 'Synchronizace';

  @override
  String get online => 'Online';

  @override
  String get offline => 'Offline';

  @override
  String get transactions => 'Transakce';

  @override
  String get optional => '(Volitelné)';

  @override
  String get recipientAddress => 'Adresa příjemce';

  @override
  String get variation => 'Změna';

  @override
  String get chatWithSupport => 'Chat s podporou';

  @override
  String get id => 'ID';

  @override
  String get from => 'Od';

  @override
  String get to => 'Komu';

  @override
  String get paymentMethod => 'Platební metoda';

  @override
  String get provider => 'Poskytovatel';

  @override
  String get sync => 'Synchronizovat';

  @override
  String get min => 'Min';

  @override
  String get max => 'Max';

  @override
  String get amountUseMaximum => 'Použít maximum';

  @override
  String get serviceFee2 => 'Servisní poplatek';

  @override
  String get backupCompleted => 'Záloha dokončena';

  @override
  String get waitingForDeposit => 'Čeká se na vklad';

  @override
  String get refundInProgress => 'Probíhá vrácení';

  @override
  String get shift => 'Shift';

  @override
  String get expiresAt => 'Vyprší';

  @override
  String get coin => 'Mince';

  @override
  String get network => 'Síť';

  @override
  String get address => 'Adresa';

  @override
  String get memo => 'Poznámka';

  @override
  String get networkFeeUsd => 'Síťový poplatek USD';

  @override
  String get save => 'Uložit';

  @override
  String get copiedToClipboard => 'Zkopírováno do schránky';

  @override
  String get expired => 'Vypršelo';

  @override
  String get receiveAddress => 'Adresa pro příjem';

  @override
  String get mandatory => '(Povinné)';

  @override
  String get refreshing => 'Obnovování';

  @override
  String get release => 'Uvolnit';

  @override
  String get insufficientBalance => 'Nedostatečný zůstatek';

  @override
  String get welcomeBack => 'Vítej zpět';

  @override
  String get forgotPin2 => 'Zapomenutý PIN?';

  @override
  String get biometricUnlock => 'Biometrické odemknutí';

  @override
  String get createAPin => 'Vytvoř PIN';

  @override
  String get confirmYourPin => 'Potvrď svůj PIN';

  @override
  String get depositAddress => 'Adresa pro vklad';

  @override
  String get rate => 'Kurz';

  @override
  String get marketData => 'Tržní data';

  @override
  String get swapInitiated => 'Směna zahájena';

  @override
  String get reverse => 'Obrátit';

  @override
  String get refunded => 'Vráceno';

  @override
  String get comment => 'Komentář';

  @override
  String get pleaseEnterAValidAmount => 'Zadej platnou částku';

  @override
  String get usernameUpdatedSuccessfully => 'Uživatelské jméno aktualizováno!';

  @override
  String get editUsername => 'Upravit uživatelské jméno';

  @override
  String get editLightningAddress => 'Upravit Lightning adresu';

  @override
  String get pleaseEnterAUsername => 'Zadej uživatelské jméno.';

  @override
  String get saveChanges => 'Uložit změny';

  @override
  String get usernameAlreadyExists => 'Uživatelské jméno už existuje';

  @override
  String get anErrorOccurredPleaseTryAgain => 'Došlo k chybě. Zkus to znovu.';

  @override
  String get paymentPending => 'Platba čeká';

  @override
  String get expires => 'Vyprší';

  @override
  String get description => 'Popis';

  @override
  String get onChainTxid => 'On-chain TXID';

  @override
  String get paymentHash => 'Hash platby';

  @override
  String get sendTx => 'Odeslat TX';

  @override
  String get verifyBackup => 'Ověřit zálohu';

  @override
  String get slow => 'Pomalé';

  @override
  String get fast => 'Rychlé';

  @override
  String get edit => 'Upravit';

  @override
  String get transactionIdCopied => 'ID transakce zkopírováno';

  @override
  String get quoting => 'Získávání nabídky';

  @override
  String get valuation => 'Ocenění';

  @override
  String get allocation => 'Alokace';

  @override
  String get checking => 'Kontrola...';

  @override
  String get comingSoon2 => 'Již brzy';

  @override
  String get sendTo => 'Odeslat na';

  @override
  String get quoteExpired => 'Nabídka vypršela';

  @override
  String get account => 'Účet';

  @override
  String get actionRequired => 'Vyžadována akce';

  @override
  String get activeWallet => 'Aktivní peněženka';

  @override
  String get activity => 'Aktivita';

  @override
  String get addressCopied => 'Adresa zkopírována';

  @override
  String get addressMismatchTheAddressOnYourJadeDoesNotMatch =>
      'Adresy se neshodují! Adresa na tvém Jade nesouhlasí.';

  @override
  String get addressMismatchTheAddressOnYourLedgerDoesNotMatch =>
      'Adresy se neshodují! Adresa na tvém Ledgeru nesouhlasí.';

  @override
  String get addressVerifiedOnJade => 'Adresa ověřena na Jade';

  @override
  String get addressVerifiedOnLedger => 'Adresa ověřena na Ledgeru';

  @override
  String get afterYourDeviceSignsTheTransactionScanTheSignedQrCodeItDisplays =>
      'Až zařízení transakci podepíše, naskenuj podepsaný QR kód, který zobrazí.';

  @override
  String get appPin => 'PIN aplikace';

  @override
  String get appearance => 'Vzhled';

  @override
  String get available => 'Dostupné';

  @override
  String get avg => 'Prům.';

  @override
  String get btc => 'BTC';

  @override
  String get back => 'Zpět';

  @override
  String get bitcoinAddress => 'Bitcoin adresa';

  @override
  String get bitcoinNetwork => 'Síť Bitcoin';

  @override
  String get bitcoinLightningSpark => 'Bitcoin, Lightning a Spark';

  @override
  String get blockHeight => 'Výška bloku';

  @override
  String get buys => 'Nákupy';

  @override
  String get changeUnlockCode => 'Změnit odemykací kód';

  @override
  String get chooseWhichWalletsToIncludeInTheReport =>
      'Vyber peněženky, které zahrnout do přehledu.';

  @override
  String get claimDeposit => 'Vyzvednout vklad';

  @override
  String get clear => 'Vymazat';

  @override
  String get confirmClaim => 'Potvrdit vyzvednutí';

  @override
  String get connectSign => 'Připojit a podepsat';

  @override
  String get continueLabel => 'Pokračovat';

  @override
  String get createdAt => 'Vytvořeno';

  @override
  String get creatingWallet => 'Vytváření peněženky...';

  @override
  String get currentWallet => 'Aktuální peněženka';

  @override
  String get darkMode => 'Tmavý režim';

  @override
  String get deselectAll => 'Zrušit výběr';

  @override
  String get destinationNetwork => 'Cílová síť';

  @override
  String get displayCurrency => 'Zobrazovaná měna';

  @override
  String get electrumNode => 'Bitcoin server';

  @override
  String get encrypted => 'Šifrováno';

  @override
  String get ensureTheNodeIsActiveIncorrectNodesMayShowIncorrectBalances =>
      'Ujisti se, že je uzel aktivní. Nesprávné uzly mohou ukazovat nesprávné zůstatky.';

  @override
  String get enterAmount => 'Zadej částku.';

  @override
  String enterAAssetCodeAddress(String assetCode) {
    return 'Zadej adresu $assetCode';
  }

  @override
  String get enterYourPinOnTheJadeDevice => 'Zadej PIN na zařízení Jade...';

  @override
  String get errorLoadingUtxos => 'Mince se nepodařilo načíst';

  @override
  String get errorLoadingData => 'Chyba při načítání dat';

  @override
  String get errorLoadingPriceData => 'Chyba při načítání cen';

  @override
  String get export => 'Exportovat';

  @override
  String get exportPeriod => 'Období';

  @override
  String get exportPeriodAllTime => 'Celé období';

  @override
  String get exportPeriodThisYear => 'Tento rok';

  @override
  String get exportPeriodLastYear => 'Minulý rok';

  @override
  String get exportPeriodLast90Days => 'Posledních 90 dní';

  @override
  String get exportOrientationOnly =>
      'Tento přehled slouží jen pro tvou orientaci. Není to daňový doklad a může být neúplný nebo nepřesný.';

  @override
  String get exportActivitySubtitle =>
      'PDF přehled nebo CSV tabulka aktivity tvé peněženky, Investování a Predikcí';

  @override
  String get exportTransactionsSheetTitle => 'Exportovat transakce';

  @override
  String get exported => 'Exportováno';

  @override
  String get failedToGetAddress => 'Adresu se nepodařilo získat';

  @override
  String get failedToLoadUtxos => 'Mince se nepodařilo načíst';

  @override
  String get fasterIsMoreExpensiveSlowerIsCheaperButTakesLonger =>
      'Rychlejší je dražší. Pomalejší je levnější, ale trvá déle.';

  @override
  String get feeRate2 => 'Sazba poplatku';

  @override
  String get hlMarketInvestCta => 'Investovat';

  @override
  String get financials => 'Finance';

  @override
  String get createAccount => 'Vytvořit účet';

  @override
  String get startTaglineLead => 'Změna začíná ';

  @override
  String get startTaglineAccent => 'tebou.';

  @override
  String get goBack => 'Zpět';

  @override
  String get gotIt => 'Rozumím';

  @override
  String get howItWorks2 => 'Jak to funguje';

  @override
  String get importSignedFile => 'Importovat podepsaný soubor';

  @override
  String get importTheSignedFileBackFromYourSdCard =>
      'Importuj podepsaný soubor zpět ze SD karty.';

  @override
  String get incorrectPin => 'Nesprávný PIN';

  @override
  String get inputsOutputs => 'Vstupy / Výstupy';

  @override
  String get insufficientBalanceForFees => 'Nedostatečný zůstatek na poplatky';

  @override
  String get invalidAddressOrAmount => 'Neplatná adresa nebo částka';

  @override
  String get liquidity => 'LIKVIDITA';

  @override
  String get lastUpdated => 'Naposledy aktualizováno';

  @override
  String get lastAttemptWalletWillBeErased =>
      'Poslední pokus. Peněženka bude vymazána.';

  @override
  String get lightMode => 'Světlý režim';

  @override
  String get lightningBitcoin => 'Lightning Bitcoin';

  @override
  String get loadTheFileOnYourSigningDeviceAndApproveTheTransaction =>
      'Nahraj soubor do podpisového zařízení a schval transakci.';

  @override
  String get mustBe6Digits => 'Musí mít 6 číslic';

  @override
  String get netFlow => 'Čistý tok';

  @override
  String get networkSpeed => 'Rychlost sítě';

  @override
  String get feeEstimateUnavailable =>
      'Odhad poplatku není k dispozici. Zkus to znovu nebo nastav vlastní poplatek.';

  @override
  String get feeRatesStale =>
      'Aktuální sazby poplatků teď nejsou k dispozici. Toto jsou nedávné odhady.';

  @override
  String feeSpeedTimeRate(String time, String rate) {
    return '$time  ·  $rate sat/vB';
  }

  @override
  String get advanced => 'Pokročilé';

  @override
  String customFeeActive(String rate) {
    return 'Vlastní poplatek: $rate sat/vB';
  }

  @override
  String coinSelectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vybraných mincí',
      few: '$count vybrané mince',
      one: '1 vybraná mince',
    );
    return '$_temp0';
  }

  @override
  String get coinSelectionToSend => 'K odeslání';

  @override
  String get coinSelectionEstimatedFee => 'Odhadovaný poplatek';

  @override
  String get coinSelectionEnough => 'Stačí na platbu i síťový poplatek.';

  @override
  String get coinSelectionNotEnough => 'Zatím nestačí. Vyber další mince.';

  @override
  String get coinSelectionAutomaticHint =>
      'Automatický výběr vybere mince za tebe.';

  @override
  String get coinSelectionDrainHint =>
      'Každá vybraná mince bude odeslána celá.';

  @override
  String get noUtxosAvailable => 'Žádné dostupné mince';

  @override
  String get noActiveWalletFound => 'Nenalezena žádná aktivní peněženka.';

  @override
  String get noPriceDataForThisRange => 'Pro toto období nejsou cenová data';

  @override
  String get noResults => 'Žádné výsledky';

  @override
  String get noTransactionSelected => 'Není vybrána žádná transakce';

  @override
  String get noTransactionsToExport => 'Žádné transakce k exportu';

  @override
  String get noWalletSelected => 'Není vybrána žádná peněženka';

  @override
  String get nodeId => 'ID uzlu';

  @override
  String get notAvailable => 'Nedostupné';

  @override
  String get onlyLowercaseLettersNumbersAndAreAllowed2 =>
      'Povolena jsou jen malá písmena, číslice a \"._-\".';

  @override
  String get out => 'Ven';

  @override
  String get overview => 'Přehled';

  @override
  String get pasteSignedTransactionHere => 'Sem vlož podepsanou transakci...';

  @override
  String get pasteTheSignedTransactionBelowAndSubmit =>
      'Vlož níže podepsanou transakci a odešli ji.';

  @override
  String get pleaseEnterAWalletName => 'Zadej název peněženky';

  @override
  String get pleaseEnterAnAddress => 'Zadej adresu.';

  @override
  String get pleaseSetUpYourPinFirst => 'Nejdřív si nastav PIN';

  @override
  String get popular => 'Populární';

  @override
  String get preferences => 'Předvolby';

  @override
  String get preimage => 'Preimage';

  @override
  String get private => 'Soukromé';

  @override
  String get receiveBitcoin => 'Přijmout Bitcoin';

  @override
  String get refunding => 'Vrací se';

  @override
  String get refundingDeposit => 'Vklad se vrací';

  @override
  String get rename => 'Přejmenovat';

  @override
  String get renameWallet => 'Přejmenovat peněženku';

  @override
  String get requirements => 'Požadavky:';

  @override
  String get scan => 'Skenovat';

  @override
  String get scanSignedQr => 'Naskenovat podepsaný QR';

  @override
  String get seeAll => 'Zobrazit vše';

  @override
  String get selectAll => 'Vybrat vše';

  @override
  String get selectADateRange => 'Vyber časové období.';

  @override
  String get selectTheCorrectWordForEachPosition2 =>
      'Vyber správné slovo pro každou pozici';

  @override
  String get sells => 'Prodeje';

  @override
  String get signedTransactionDoesNotMatchOriginalBroadcastAborted =>
      'Podepsaná transakce neodpovídá původní. Odeslání bylo z bezpečnostních důvodů zrušeno.';

  @override
  String get showThisQrCodeToYourSigningDeviceAndLetItScanAllFrames =>
      'Ukaž tento QR kód podpisovému zařízení a nech ho naskenovat všechny snímky.';

  @override
  String get signTheTransactionWithYourExternalToolOrDevice =>
      'Podepiš transakci externím nástrojem nebo zařízením.';

  @override
  String get sparkTransfer => 'Převod Spark';

  @override
  String get split => 'Rozdělit';

  @override
  String get tapBelowToConnectYouLlBePromptedToOpenTheBitcoinAppIfNeeded =>
      'Klepni níže pro připojení. V případě potřeby tě vyzveme k otevření aplikace Bitcoin.';

  @override
  String get technicalDetails => 'Technické podrobnosti';

  @override
  String get timestamp => 'Časové razítko';

  @override
  String get total => 'Celkem';

  @override
  String get totalFee => 'Celkový poplatek';

  @override
  String hlYieldAvailableLine(String amount) {
    return '$amount k dispozici';
  }

  @override
  String get trackAddress => 'Sledovat adresu';

  @override
  String get trading => 'Investování';

  @override
  String get turnOnYourJadeAndEnableBluetooth =>
      'Zapni Jade a povol Bluetooth.';

  @override
  String get txId => 'Tx ID';

  @override
  String get unclaimedDeposit => 'Nevyzvednutý vklad';

  @override
  String get verifyYourBackup => 'Ověř svou zálohu';

  @override
  String get verifyOnJade => 'Ověřit na Jade';

  @override
  String get verifyOnLedger => 'Ověřit na Ledgeru';

  @override
  String get verifying => 'Ověřování...';

  @override
  String get viewInMempool => 'Zobrazit v Mempoolu';

  @override
  String get viewOnSparkScan => 'Zobrazit na Spark Scan';

  @override
  String get volume => 'Objem';

  @override
  String get vout => 'Vout';

  @override
  String get walletCreated => 'Peněženka vytvořena';

  @override
  String get walletName => 'Název peněženky';

  @override
  String get watchOnly => 'Jen sledování';

  @override
  String get withdraw => 'Vybrat';

  @override
  String get youReceive => 'Dostaneš';

  @override
  String get youSend => 'Posíláš';

  @override
  String get k10Min => '~10 min';

  @override
  String get k30Min => '~30 min';

  @override
  String get k60Min => '~60 min';

  @override
  String get predictions => 'Predikce';

  @override
  String get enterPinToContinue => 'Pro pokračování zadej PIN';

  @override
  String get verifyYourIdentity => 'Ověř svou totožnost';

  @override
  String get restoreSecretsTitle => 'Obnov své peněženky v tomto telefonu';

  @override
  String get restoreSecretsBody =>
      'Klíč tvé peněženky zůstává kvůli bezpečnosti ve starém telefonu, proto se nepřenesl s tvými daty. Obnov každou peněženku a pokračuj tady.';

  @override
  String get restoreNeedsRecovery => 'Vyžaduje obnovení';

  @override
  String get restoreWalletRestored => 'Obnoveno';

  @override
  String get restoreEnterPhrase => 'Zadej obnovovací frázi';

  @override
  String restorePhraseMatch(String walletName) {
    return 'Tato slova odpovídají peněžence $walletName.';
  }

  @override
  String get restorePhraseMismatch =>
      'Tato slova patří k jiné peněžence. Zkontroluj je a zkus to znovu.';

  @override
  String restorePhraseUnverified(String walletName, String amount) {
    return '$walletName nemá uloženou kontrolu. Tato slova drží $amount v síti Bitcoin. Použít je pro tuto peněženku?';
  }

  @override
  String get restoreBalanceUnknown => 'neznámou částku';

  @override
  String get restoreAddAsNewWallet => 'Přidat jako novou peněženku';

  @override
  String get restoreUseLegacyCopy => 'Použít uloženou kopii pro obnovení';

  @override
  String restoreUsePasskey(String account) {
    return 'Použít $account';
  }

  @override
  String restorePasskeyFailed(String account) {
    return 'Kute nemohl obnovit tuto peněženku pomocí $account. Zkus to znovu.';
  }

  @override
  String get restoreUsePhraseInstead => 'Použít raději 12 slov';

  @override
  String get restoreStartFresh => 'Začít znovu';

  @override
  String restoreStartFreshConfirm(String word) {
    return 'Napiš $word pro odstranění všech peněženek z tohoto telefonu.';
  }

  @override
  String get restoreStartFreshWord => 'SMAZAT';

  @override
  String get restoreWalletsAction => 'Obnovit peněženky';

  @override
  String get seedUnavailableBanner =>
      'Tuto peněženku je potřeba v tomto telefonu obnovit.';

  @override
  String get seedUnavailableAction => 'Obnovit';

  @override
  String get storageUnavailableTitle =>
      'Kute se teď nemůže dostat k zabezpečenému úložišti telefonu.';

  @override
  String get storageUnavailableBody =>
      'Tvé peněženky jsou v bezpečí. Zkus to za chvíli znovu.';

  @override
  String get storageUnavailableRetry => 'Zkusit znovu';

  @override
  String get pinSheetLocked =>
      'Příliš mnoho chybných PINů. Kute je zatím zamčený.';

  @override
  String get changePinBlocked =>
      'Kute nemůže změnit PIN, dokud nelze přečíst některou peněženku. Zkus to později.';

  @override
  String get backupDoneDeviceBound =>
      'Pomocí 12 slov obnovíš tuto peněženku v novém telefonu. Zálohy a přenosy telefonu klíč peněženky nepřenášejí.';

  @override
  String get walletsShowQr => 'Zobrazit QR kód';

  @override
  String get seedHiddenWhileRecording =>
      'Během nahrávání obrazovky je obnovovací fráze skrytá.';

  @override
  String get seedScreenshotWarning =>
      'Na snímku obrazovky je tvá obnovovací fráze. Smaž ho z fotek, ať je tvá peněženka v bezpečí.';

  @override
  String lockedForTime(String time) {
    return 'Zamčeno na $time';
  }

  @override
  String get customFee => 'Vlastní poplatek';

  @override
  String get setLabel => 'Nastavit';

  @override
  String get standard => 'Standardní';

  @override
  String get sendRouteDetails => 'Podrobnosti trasy';

  @override
  String get sendRouteDetailsSubtitle => 'Kdo peníze přesouvá a kam jdou';

  @override
  String sendAssetOnNetwork(String asset, String network) {
    return '$asset v síti $network';
  }

  @override
  String get sendWhichNetworkIsThisAddressOn => 'V jaké síti je tato adresa?';

  @override
  String get sendTapToChoose => 'Klepni pro výběr';

  @override
  String get sendThisWalletCanOnlySendBitcoin =>
      'Tato peněženka může odesílat jen Bitcoin.';

  @override
  String get sendWhereTo => 'Kam?';

  @override
  String sendNetworkFeeFor(String speed) {
    return 'Síťový poplatek: $speed';
  }

  @override
  String get scanOnlyFromSpendingWallet =>
      'Tento kód lze zaplatit jen z výdajové peněženky.';

  @override
  String get scanAddressOnAnotherNetwork =>
      'Tato adresa je v jiné síti. Vyber v dalším kroku kterou.';

  @override
  String get hwUnsignedTransactionCopied => 'Nepodepsaná transakce zkopírována';

  @override
  String get hwApproveOnLedger => 'Schval na svém Ledgeru';

  @override
  String get hwApproveOnJade => 'Schval na svém Jade';

  @override
  String get hwOtherWaysToSign => 'Další způsoby podpisu';

  @override
  String get hwExportUnsignedTransactionStep =>
      'Ulož soubor s nepodepsanou transakcí na SD kartu nebo do úložiště zařízení.';

  @override
  String get hwSaveUnsignedTransaction => 'Uložit nepodepsanou transakci';

  @override
  String get hwCopyUnsignedTransactionStep =>
      'Zkopíruj nepodepsanou transakci a vlož ji do podpisového nástroje.';

  @override
  String get hwCopyUnsignedTransaction => 'Kopírovat nepodepsanou transakci';

  @override
  String get hwNerdFormat => 'Formát';

  @override
  String get hwNerdSize => 'Velikost';

  @override
  String hwNerdBytes(String count) {
    return '$count bajtů';
  }

  @override
  String get hwNerdFingerprint => 'Otisk peněženky';

  @override
  String get hwNerdUnsignedTransaction => 'Nepodepsaná transakce';

  @override
  String get qrHavingTroubleScanning => 'Nedaří se naskenovat?';

  @override
  String get qrCouldNotBuild =>
      'QR kód pro tuto transakci se nepodařilo vytvořit.';

  @override
  String qrTooLargeSwitchAnimated(String count) {
    return 'Tato transakce je na jeden QR kód příliš velká. Přepni na Animovaný a podpisové zařízení samo naskenuje všech $count snímků.';
  }

  @override
  String get qrTooLargeUseAnimated =>
      'Tato transakce je na jeden QR kód příliš velká. Použij raději Animovaný.';

  @override
  String get sendApproveOnYourDeviceNext =>
      'Potom ji schválíš na svém zařízení';

  @override
  String get sendPreparingTransaction => 'Připravuje se transakce…';

  @override
  String get sendDetectedLightningPayment => 'Lightning platba';

  @override
  String get sendDetectedLightningAddress => 'Lightning adresa';

  @override
  String get sendVerifiedByBranta => 'Ověřeno službou Branta';

  @override
  String get sendBrantaTampered =>
      'Branta hlásí, že tato adresa byla podvržena. Než odešleš, ověř ji u příjemce.';

  @override
  String get sendDetectedBitcoinAddress => 'Bitcoin adresa';

  @override
  String get sendDetectedSpendingWalletAddress => 'Adresa výdajové peněženky';

  @override
  String get sendDetectedEthereumStyleAddress => 'Adresa typu Ethereum';

  @override
  String get sendDetectedSolanaAddress => 'Adresa Solana';

  @override
  String walletImportedWithOthers(String wallet) {
    return '$wallet se teď zobrazuje s ostatními peněženkami.';
  }

  @override
  String get sendCouldNotSend =>
      'Odeslání se nezdařilo. Z peněženky nic neodešlo.';

  @override
  String get sendCouldNotComplete =>
      'Toto odeslání se nepodařilo dokončit. Než to zkusíš znovu, zkontroluj aktivitu.';

  @override
  String get sendCouldNotEstimateFee =>
      'Poplatek se nepodařilo odhadnout. Zkus to znovu.';

  @override
  String get sendCouldNotPrepare =>
      'Tuto platbu se nepodařilo připravit. Zkontroluj částku a adresu a zkus to znovu.';

  @override
  String get scanCouldNotRead =>
      'Tento kód se nepodařilo přečíst. Zkus to znovu.';

  @override
  String get scanSecretRefused =>
      'Tento kód vypadá jako fráze pro obnovení nebo soukromý klíč, ne jako adresa. Uchovejte ho v soukromí.';

  @override
  String get walletImportCouldNotImport =>
      'Tuto peněženku se nepodařilo importovat. Zkus to znovu.';

  @override
  String get receiveWithdrawalCouldNotClaim =>
      'Tento výběr se nepodařilo vyzvednout. Zkus to znovu.';

  @override
  String get hwCouldNotReadSignedFile =>
      'Tento soubor se nepodařilo přečíst. Vyber soubor s podepsanou transakcí a zkus to znovu.';

  @override
  String get hwCouldNotSignWithJade =>
      'Podpis pomocí Jade se nezdařil. Zkontroluj zařízení a zkus to znovu.';

  @override
  String get jadeErrorWrongDevice =>
      'Tento Jade není ten, který je spárovaný s touto peněženkou. Nic nebylo podepsáno. Připoj spárovaný Jade, nebo tento spáruj znovu aktualizací hlavního otisku peněženky.';

  @override
  String get medium => 'Střední';

  @override
  String get claimFeeWarning => 'Poplatek je vyšší než polovina hodnoty vkladu';

  @override
  String get claimFeeExceedsDeposit => 'Poplatek převyšuje hodnotu vkladu';

  @override
  String get btcUsd => 'BTC/USD';

  @override
  String get longLabel => 'Long';

  @override
  String get shortLabel => 'Short';

  @override
  String get upLabel => 'Nahoru';

  @override
  String get downLabel => 'Dolů';

  @override
  String get backUpBannerTitle => 'Zálohuj svou peněženku';

  @override
  String get backUpBannerSubtitle => 'Pro případ ztráty telefonu';

  @override
  String get backUpBannerAction => 'Zálohovat';

  @override
  String get cancelOrder => 'Zrušit objednávku';

  @override
  String get requestRefund => 'Požádat o vrácení';

  @override
  String get unspent => 'NEUTRACENO';

  @override
  String get scanQrCode => 'Naskenovat QR kód';

  @override
  String get importFile => 'Importovat soubor';

  @override
  String get confirmImport => 'Potvrdit import';

  @override
  String get openBitcoinApp => 'Otevřít aplikaci Bitcoin';

  @override
  String get addWallet => 'Přidat účet';

  @override
  String get recoveryPhrase => 'Obnovovací fráze';

  @override
  String get qrError => 'Chyba QR';

  @override
  String get satVb => 'sat/vB';

  @override
  String get method => 'Metoda';

  @override
  String get payout => 'Výplata';

  @override
  String get maxSlippage => 'Max. skluz';

  @override
  String get tapToRetry => 'Klepni pro opakování';

  @override
  String get resolved => 'Vyhodnoceno';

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
      'Tvůj Ledger je připojený, ale aplikace Bitcoin ještě není otevřená.\\n\\nOtevři aplikaci Bitcoin na svém Ledgeru a klepni na Zkusit znovu.';

  @override
  String get selectWalletType => 'Vyber typ peněženky';

  @override
  String get chooseDeviceForXpub =>
      'Vyber zařízení, které vygenerovalo tento xpub';

  @override
  String connectViaBluetooth(String device) {
    return 'Připojit k $device přes Bluetooth';
  }

  @override
  String get scanBitcoinAddressQr => 'Naskenuj QR kód Bitcoin adresy';

  @override
  String get findBitcoinAddressToTrack =>
      'Najdi Bitcoin adresu, kterou chceš sledovat.';

  @override
  String get tapToScanQrCode => 'Klepni níže a naskenuj QR kód.';

  @override
  String get pasteBitcoinAddressFromClipboard =>
      'Vložit Bitcoin adresu ze schránky';

  @override
  String get searchPredictions => 'Hledat predikce...';

  @override
  String get labelOptional => 'Štítek (volitelné)';

  @override
  String get bluetooth => 'Bluetooth';

  @override
  String get connectJade => 'Připojit Jade';

  @override
  String get connectLedger => 'Připojit Ledger';

  @override
  String get target => 'Cíl';

  @override
  String get attention => 'Pozor';

  @override
  String get sdCard => 'SD karta';

  @override
  String get utxoDust => 'Prach';

  @override
  String get coinMapAgeTitle => 'Stáří';

  @override
  String get coinMapAgeDay => 'Méně než den';

  @override
  String get coinMapAgeMonth => 'Méně než měsíc';

  @override
  String get coinMapAgeYear => 'Méně než rok';

  @override
  String get coinMapAgeOlder => 'Více než rok';

  @override
  String coinMapDustLegend(String sats) {
    return 'Prach pod $sats sats';
  }

  @override
  String get coinMapDustCoins => 'Prachové mince';

  @override
  String get coinMapSmallCoins => 'Menší mince';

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
    return '$count měs.';
  }

  @override
  String coinMapAgeShortYears(int count) {
    return '$count r.';
  }

  @override
  String get pinsDoNotMatchRetry => 'Neshoduje se. Zadej ho znovu.';

  @override
  String get referrerFriendInvitedYou => 'Pozval tě kamarád';

  @override
  String accountInviteMoreForRate(int count, String rate) {
    return 'Pozvi ještě $count přátel a získávej $rate %';
  }

  @override
  String get restoreReconnectDeviceRow => 'Znovu připoj své zařízení';

  @override
  String get restoreAddAddressAgainRow => 'Znovu přidej adresu';

  @override
  String get restoreImportWalletAgainRow => 'Znovu importuj peněženku';

  @override
  String removeWalletTitle(String name) {
    return 'Odebrat $name z tohoto telefonu?';
  }

  @override
  String get removeWalletHardwareBody =>
      'Tvůj bitcoin zůstává na zařízení. Kdykoli ho můžeš přidat znovu.';

  @override
  String get removeWalletViewOnlyBody =>
      'Kute tuto peněženku přestane zobrazovat. Nic se neutratí ani nepřesune.';

  @override
  String get removeWalletTrackedBody =>
      'Kute tuto adresu přestane sledovat. Nic se neutratí ani nepřesune.';

  @override
  String get removeWalletHotBody =>
      'Získat ji zpět můžeš jen pomocí její obnovovací fráze. Ujisti se, že ji máš zapsanou.';

  @override
  String get removeWalletPasskeyBody =>
      'Později ji můžeš znovu přidat pomocí účtu, kterým byla vytvořena.';

  @override
  String get removeWalletAction => 'Odebrat';

  @override
  String get forgotPinTitle => 'Zapomenutý PIN?';

  @override
  String get forgotPinBody =>
      'Přidej ji znovu pomocí přístupového klíče nebo 12 slov.';

  @override
  String get forgotPinAction => 'Odebrat a začít znovu';

  @override
  String get walletTypeHardware => 'Hardwarová peněženka';

  @override
  String get walletTypeViewOnly => 'Jen pro čtení';

  @override
  String get walletTypeTracked => 'Sledovaná adresa';

  @override
  String get walletTypeBitcoin => 'Bitcoin peněženka';

  @override
  String get walletTypeKute => 'Kute peněženka';

  @override
  String get walletPublicKey => 'Veřejný klíč peněženky';

  @override
  String get walletPublicKeyShowFull => 'Zobrazit celý klíč';

  @override
  String get sparkRecoveryNote =>
      'Spark je rychlá vrstva nad Bitcoinem, kde Kute drží váš zůstatek. Ovládáte ho jen vy. Běžná bitcoinová peněženka tento zůstatek z těchto slov nezobrazí. Obnovte je v peněžence s podporou Spark, například Kute, Wallet of Satoshi nebo Glow od Breez.';

  @override
  String get walletsNeverShareWordsPlain =>
      'Tato slova nikdy nesdílej. Kdokoli je má, může si vzít vše z této peněženky.';

  @override
  String get viewOnlyWalletTitle => 'Peněženka jen pro čtení';

  @override
  String get seedWordsViewOnlyNote =>
      'Tato peněženka je jen pro čtení. Její klíče nejsou v tomto telefonu, takže neexistuje obnovovací fráze k zobrazení.';

  @override
  String get exportCollectingActivity => 'Shromažďuje se tvá aktivita';

  @override
  String get exportBuildingReport => 'Vytváří se tvůj přehled';

  @override
  String get exportFormatPdf => 'PDF';

  @override
  String get exportFormatCsv => 'CSV';

  @override
  String get settingsAdvancedSubtitle =>
      'Informace pro podporu a technické možnosti';

  @override
  String get settingsServerDefault => 'Výchozí';

  @override
  String get settingsServerCustom => 'Vlastní';

  @override
  String get settingsServerCustomSubtitle => 'Tvůj vlastní server';

  @override
  String get settingsMoreServers => 'Další servery';

  @override
  String get settingsServerAddress => 'Adresa serveru';

  @override
  String get settingsServerAddressExample =>
      'Například electrum.example.com:50002';

  @override
  String get settingsServerFormatError =>
      'Zadej adresu serveru ve tvaru electrum.example.com:50002 nebo https adresu.';

  @override
  String get importScanQrDescription => 'Naskenuj QR kód zobrazený na zařízení';

  @override
  String get importFileDescription =>
      'Nahraj soubor, který zařízení exportovalo';

  @override
  String get importPasteDescription => 'Sem vlož klíč';

  @override
  String get importPasteHint => 'Vlož veřejný klíč ze svého zařízení';

  @override
  String get importKeyLooksGood => 'Vypadá dobře';

  @override
  String get importCustomPath => 'Vlastní';

  @override
  String get importWhereIsQr => 'Kde najdu QR kód?';

  @override
  String get scannerKeepInFrame => 'Drž kód v rámečku';

  @override
  String get trackAddressPasteHint => 'Vlož Bitcoin adresu';

  @override
  String get trackAddressWatchOnlyNote =>
      'Tuto adresu můžeš sledovat, ale nemůžeš z ní odesílat.';

  @override
  String get trackAddressHeroTitle => 'Sleduj Bitcoin adresu';

  @override
  String get trackAddressHeroSubtitle =>
      'Zobraz její zůstatek a aktivitu v Kute.';

  @override
  String get settingsBackupAndRecovery => 'Záloha a obnovení';

  @override
  String get settingsBackupAndRecoverySubtitle => 'Zobrazit obnovovací frázi';

  @override
  String get recoveryPhraseCopied =>
      'Obnovovací fráze zkopírována. Schránka se vymaže za 60 sekund.';

  @override
  String recoveryPhraseLoadFailed(String walletName) {
    return 'Obnovovací frázi pro $walletName se nepodařilo zobrazit. Zkus to znovu.';
  }

  @override
  String get recoveryPhraseLoadFailedGeneric =>
      'Obnovovací frázi se nepodařilo načíst. Zkus to znovu.';

  @override
  String get enterPinToViewRecoveryPhrase =>
      'Pro zobrazení obnovovací fráze zadej PIN';

  @override
  String get recoveryPhraseInvalid =>
      'Tato slova netvoří platnou obnovovací frázi. Zkontroluj každé slovo a zkus to znovu.';

  @override
  String get recoverWithRecoveryPhrase =>
      'Zadej obnovovací frázi a získej peněženku zpět.';

  @override
  String get recoveryPhraseSectionLabel => 'Obnovovací fráze';

  @override
  String get recoverChoicePasskeyLookupFailed =>
      'Tvou peněženku se nepodařilo najít. Zkus to znovu, nebo se přihlas svými 12 slovy.';

  @override
  String get recoverChoicePasskeyRestoreFailed =>
      'Tuto peněženku se nepodařilo otevřít. Zkus to znovu, nebo se přihlas svými 12 slovy.';

  @override
  String get recoverChoiceNoPasskeyWallet =>
      'Žádná peněženka nebyla nalezena. Přihlas se raději svými 12 slovy.';

  @override
  String passkeyChoiceTitle(String method) {
    return 'Odemykej pomocí $method';
  }

  @override
  String get passkeyChoiceTitleNoBiometrics => 'Nastav si peněženku';

  @override
  String passkeyChoiceSubtitle(String method) {
    return 'Kute chrání tvou peněženku pomocí $method. Nic si nemusíš zapisovat.';
  }

  @override
  String passkeyChoiceToggle(String method) {
    return 'Použít $method';
  }

  @override
  String passkeyChoiceFooter(String account) {
    return 'Tvé přihlášení je uložené v účtu $account. Dokud ten účet máš, dostaneš se zpět i v novém telefonu.';
  }

  @override
  String get passkeyChoiceAppleAccount => 'Apple';

  @override
  String get passkeyChoiceGoogleAccount => 'Google';

  @override
  String get passkeyChoiceCancelled =>
      'Nastavení zrušeno. Nic nebylo vytvořeno.';

  @override
  String get passkeyBackupSyncing => 'Synchronizace zálohy…';

  @override
  String get passkeyFinishBackupTitle => 'Dokonči uložení této peněženky';

  @override
  String get passkeyFinishBackupSubtitle => 'Uloží se název, nikdy tvoje klíče';

  @override
  String get passkeyFinishBackupBody =>
      'Potvrď pomocí passkey, aby se uložil název této peněženky a nový telefon ji našel. Tvoje klíče se nikdy nesdílejí.';

  @override
  String get passkeyFinishBackupFailed =>
      'Název této peněženky se nepodařilo uložit. Zkontroluj připojení a zkus to znovu.';

  @override
  String get passkeyCreateNewTitle => 'Nebyl nalezen žádný passkey';

  @override
  String passkeyCreateNewBody(String method) {
    return 'Nic nebylo vytvořeno. Chcete místo toho vytvořit nový passkey pro tuto peněženku pomocí $method?';
  }

  @override
  String get passkeyCreateNewAction => 'Vytvořit nový passkey';

  @override
  String passkeyChoiceFallbackWords(String method) {
    return '$method se nepodařilo nastavit. Tvá peněženka byla místo toho vytvořena s obnovovacími slovy.';
  }

  @override
  String get biometricFaceId => 'Face ID';

  @override
  String get biometricTouchId => 'Touch ID';

  @override
  String get biometricFingerprint => 'otisku prstu';

  @override
  String get biometricFaceUnlock => 'odemknutí obličejem';

  @override
  String get confirmationAddressTracked => 'Adresa přidána';

  @override
  String get errorCopyCreateWallet =>
      'Peněženku se nepodařilo vytvořit. Zkus to znovu.';

  @override
  String get errorCopySetPin => 'PIN se nepodařilo uložit. Zkus to znovu.';

  @override
  String get errorCopyUnlock => 'Kute se nepodařilo odemknout. Zkus to znovu.';

  @override
  String get errorCopyRecoverWallet =>
      'Tuto peněženku se nepodařilo obnovit. Zkontroluj slova a zkus to znovu.';

  @override
  String get errorCopyImportWallet =>
      'Tuto peněženku se nepodařilo přidat. Zkus to znovu.';

  @override
  String get errorCopyTrackAddress =>
      'Tuto adresu se nepodařilo přidat. Zkus to znovu.';

  @override
  String get errorCopyReadFile =>
      'Tento soubor se nepodařilo přečíst. Zkus to znovu.';

  @override
  String get errorCopyExport =>
      'Přehled se nepodařilo vytvořit. Zkus to znovu.';

  @override
  String get errorCopyChangePin => 'PIN se nepodařilo změnit. Zkus to znovu.';

  @override
  String get restoreWriteFailedPlain =>
      'Kute nemohl tuto peněženku uložit do telefonu. Nic nebylo smazáno. Zkus to znovu.';

  @override
  String get swapRouteTemporarilyUnavailable =>
      'Tato trasa je dočasně nedostupná. Zkus to později.';

  @override
  String get pleaseSetUpPINFirst => 'Nejdřív si nastav PIN';

  @override
  String connectingToDevice(String device) {
    return 'Připojování k $device...';
  }

  @override
  String get failedToRetrieveWalletData =>
      'Data peněženky se nepodařilo načíst.';

  @override
  String get enterPINOnJadeDevice => 'Zadej PIN na zařízení Jade...';

  @override
  String get orderCancelled => 'Pokyn zrušen';

  @override
  String get cannotSellTokenUnavailable =>
      'Nelze prodat: ID tokenu není k dispozici';

  @override
  String soldShares(String shares, String outcome) {
    return 'Prodáno $shares podílů na $outcome';
  }

  @override
  String get loadingAccount => 'Načítání účtu...';

  @override
  String get outcomeNotAvailable => 'S tímto výsledkem zatím nelze obchodovat.';

  @override
  String orderPlaced(String shares, String outcome) {
    return 'Pokyn zadán: $shares podílů na $outcome';
  }

  @override
  String get tradingUnavailableRegion =>
      'Obchodování je omezeno v regionu, ve kterém se zdá být tvé internetové připojení. Pokud tam nejsi, zkontroluj nastavení VPN.';

  @override
  String get ohlcOpen => 'Otevření: ';

  @override
  String get ohlcHigh => 'Maximum: ';

  @override
  String get ohlcLow => 'Minimum: ';

  @override
  String get ohlcClose => 'Uzavření: ';

  @override
  String get ok => 'OK';

  @override
  String get betaSurveyTitle => 'Řekni nám něco o sobě';

  @override
  String get betaSurveySubtitle =>
      'Pomůže nám to přizpůsobit Kute lidem jako ty. Zcela dobrovolné.';

  @override
  String get betaSurveyGender => 'POHLAVÍ';

  @override
  String get betaSurveyMale => 'Muž';

  @override
  String get betaSurveyFemale => 'Žena';

  @override
  String get betaSurveyAge => 'VĚK';

  @override
  String get betaSurveyContinue => 'Pokračovat';

  @override
  String get betaSurveySkip => 'Přeskočit tento krok';

  @override
  String cashAppMinPerOrder(String amount) {
    return 'Minimum je $amount na objednávku.';
  }

  @override
  String cashAppMaxPerOrder(String amount) {
    return 'Maximum je $amount na objednávku.';
  }

  @override
  String get cashAppWaitingPayment => 'Čeká se na tvou platbu';

  @override
  String get cashAppScanInvoice =>
      'Nebo naskenuj fakturu libovolnou Lightning peněženkou.';

  @override
  String get cashAppCopyInvoice => 'Kopírovat fakturu';

  @override
  String get cashAppInvoiceCopied => 'Faktura zkopírována';

  @override
  String get cashAppWaitingForApp => 'Čeká se na Cash App';

  @override
  String get cashAppOpenAgain => 'Znovu otevřít Cash App';

  @override
  String get cashAppRefundNote => 'Pokud už je zaplaceno, částka bude vrácena.';

  @override
  String get cashAppPaymentWindowEnded => 'Čas na platbu vypršel';

  @override
  String get cashAppPaymentWindowEndedChecking =>
      'Čas na platbu vypršel. Kontroluje se konečný stav.';

  @override
  String get cashAppCheckStatus => 'Zkontrolovat stav';

  @override
  String get cashAppCreateNewPurchase => 'Vytvořit nový nákup';

  @override
  String get cashAppPreviousPurchaseTracked =>
      'Předchozí nákup zůstane v Aktivitě. Každá už odeslaná platba bude dál sledována.';

  @override
  String get cashAppCancelPurchase => 'Zrušit nákup';

  @override
  String get cashAppCancelPurchaseTitle => 'Zrušit tento nákup?';

  @override
  String get cashAppCancelPurchaseBody =>
      'Faktura se odstraní z Aktivity a už se od ní nic neočekává. Zruš ho jen tehdy, pokud platba v Cash App ještě neodešla. Už odeslaná platba přesto dorazí.';

  @override
  String get cashAppKeepPurchase => 'Ponechat';

  @override
  String get cashAppPurchaseCancelled => 'Nákup zrušen';

  @override
  String get cashAppInvoice => 'Faktura Cash App';

  @override
  String get cashAppBitcoinPurchased => 'Bitcoin zakoupen';

  @override
  String get cashAppDollarsPurchased => 'Dolary zakoupeny';

  @override
  String coldWalletAddressUnavailable(String name) {
    return 'Nepodařilo se získat adresu pro příjem pro $name. Zkus to znovu.';
  }

  @override
  String get openCashApp => 'Otevřít Cash App';

  @override
  String get purchaseProcessing => 'Zpracovává se tvůj nákup...';

  @override
  String get purchaseFailed => 'Nákup se nezdařil';

  @override
  String get tryAgain => 'Zkusit znovu';

  @override
  String get shareLink => 'Sdílet';

  @override
  String get deletePayLink => 'Smazat';

  @override
  String get receiveInto => 'Přijmout do';

  @override
  String get receiveScanOrShareSubtitle =>
      'Naskenuj nebo sdílej tento kód a nech si zaplatit.';

  @override
  String get receiveSyncingWalletCaption =>
      'Synchronizuje se peněženka. Adresa se za chvíli zobrazí.';

  @override
  String get receiveBeneficiary => 'Příjemce';

  @override
  String get receiveFailedToGetRate => 'Kurz se nepodařilo získat';

  @override
  String get receiveNetworkErrorTapToRetry =>
      'Chyba sítě. Klepni pro opakování.';

  @override
  String get receiveUsdcWalletNotReady =>
      'Tvůj účet Predikcí se ještě nastavuje. Zkus to za chvíli.';

  @override
  String get receiveConnectionFailed => 'Připojení selhalo.';

  @override
  String get receiveAuthenticationFailed => 'Ověření selhalo.';

  @override
  String get receiveFailedToVerifyAddressOnJade =>
      'Adresu se nepodařilo ověřit na Jade.';

  @override
  String get receivePickANewHandle =>
      'Vyber si novou přezdívku, kterou ti lidé budou platit.';

  @override
  String get receiveQrFormatUnified => 'Sjednocený';

  @override
  String get receiveQrFormatBitcoinOnly => 'Jen Bitcoin';

  @override
  String get receiveQrFormatLightningOnly => 'Jen Lightning';

  @override
  String get receiveQrCodeLabel => 'QR kód';

  @override
  String get receiveCopyAndPaste => 'Kopírovat a vložit';

  @override
  String get receiveSigningCancelledOrFailed =>
      'Podepisování bylo zrušeno nebo selhalo.';

  @override
  String get receiveVerifyDetailsMatchDevice =>
      'Ověř, že tyto údaje odpovídají tomu, co ukazuje tvé zařízení.';

  @override
  String receiveSendingBitcoinTo(String amount, String unit, String address) {
    return 'Odesílá se $amount $unit Bitcoinu na $address';
  }

  @override
  String get receiveUsingQrPinUnlockJade =>
      'Používáš QR PIN? Nejdřív tu odemkni Jade';

  @override
  String get receiveConnecting => 'Připojování...';

  @override
  String get receiveVerifyOnJadeScreenBeforeConfirming =>
      'Před potvrzením ověř adresu a částku na displeji Jade.';

  @override
  String get receiveVerifyOnLedgerScreenBeforeConfirming =>
      'Před potvrzením ověř adresu a částku na displeji Ledgeru.';

  @override
  String get receiveWithdrawalNoBalance =>
      'Tento požadavek na výběr nemá žádný dostupný zůstatek.';

  @override
  String get receiveLightningWithdrawal => 'Lightning výběr';

  @override
  String get receiveWithdrawalLinkAlreadyUsed =>
      'Tento odkaz pro výběr už byl použit.';

  @override
  String get receiveWithdrawalLinkExpired =>
      'Platnost tohoto odkazu pro výběr vypršela.';

  @override
  String get receiveWithdrawalServiceUnreachable =>
      'Službu pro výběr se nepodařilo kontaktovat. Zkontroluj připojení a zkus to znovu.';

  @override
  String get receiveNoQrCodeFoundInImage =>
      'Na obrázku nebyl nalezen žádný QR kód.';

  @override
  String get receiveCameraUnavailable => 'Fotoaparát není k dispozici';

  @override
  String get receiveProcessing => 'Zpracování...';

  @override
  String get receiveGallery => 'Galerie';

  @override
  String get walletsSpendingAccountSection => 'Výdajový účet';

  @override
  String get walletsHardwareWalletsSection => 'Hardwarové peněženky';

  @override
  String get walletsWatchAnAddressSection => 'Sledovat adresu';

  @override
  String get walletsBank => 'Banka';

  @override
  String get walletsBankConnectionsComingSoon =>
      'Propojení s bankou. Již brzy.';

  @override
  String get walletsExchange => 'Burza';

  @override
  String get walletsExchangeImportComingSoon => 'Import z burzy. Již brzy.';

  @override
  String get walletsWalletConnect => 'WalletConnect';

  @override
  String get walletsWalletConnectComingSoon => 'WalletConnect. Již brzy.';

  @override
  String get walletsNostrWalletConnect => 'Nostr Wallet Connect';

  @override
  String get walletsNostrWalletConnectComingSoon =>
      'Nostr Wallet Connect. Již brzy.';

  @override
  String get walletsSoon => 'Brzy';

  @override
  String walletsCouldntConnectToDevice(String device) {
    return 'Nepodařilo se připojit k $device.';
  }

  @override
  String get walletsConnectionFailed => 'Připojení selhalo';

  @override
  String get walletsAuthenticationFailed => 'Ověření selhalo';

  @override
  String get walletsJadeUnlockExportXpub =>
      'Odemkni Jade a přejdi na Options > Wallet > Export Xpub.';

  @override
  String get walletsUsingQrPinUnlockJade =>
      'Používáš QR PIN? Nejdřív tu odemkni Jade';

  @override
  String get walletsJadeQrAppearScan =>
      'Na displeji Jade se objeví QR kód. Klepni níže a naskenuj ho.';

  @override
  String walletsNavigateExportXpubQr(String device) {
    return 'Na zařízení $device přejdi na Export Xpub a zobraz QR kód.';
  }

  @override
  String get walletsTapToScanQrFromDevice =>
      'Klepni níže a naskenuj QR kód ze zařízení.';

  @override
  String get walletsTurnOnJadeBluetoothEnabled =>
      'Zapni Jade a ujisti se, že je zapnuté Bluetooth.';

  @override
  String get walletsTapConnectEnterPinJade =>
      'Klepni níže pro připojení. Až tě Jade vyzve, zadej PIN.';

  @override
  String get walletsCloseLedgerLiveCompletely =>
      'Úplně zavři Ledger Live v počítači i telefonu.';

  @override
  String get walletsTurnOnUnlockLedger => 'Zapni a odemkni svůj Ledger.';

  @override
  String get walletsAdvanced => 'Pokročilé';

  @override
  String get walletsAddressType => 'Typ adresy';

  @override
  String get walletsAddressTypeHelper =>
      'Většina moderních peněženek používá Native SegWit. Měň to jen tehdy, když ti to řekne tvé zařízení.';

  @override
  String get walletsDerivationPath => 'Derivační cesta';

  @override
  String get walletsUsingCustomPathWarning =>
      'Používáš vlastní cestu. Ujisti se, že odpovídá tvé hardwarové peněžence.';

  @override
  String get walletsConnect => 'Připojit';

  @override
  String get walletsImportXpubExplainer =>
      'Připoj zařízení a importuj jeho veřejný klíč. Kute pak ukazuje zůstatky a přijímá prostředky, zatímco klíče zůstávají v zařízení.';

  @override
  String get walletsInvalidKeyHint =>
      'Zatím to nevypadá jako platný veřejný klíč';

  @override
  String get walletsInvalidAddressHint =>
      'Zatím to nevypadá jako platná Bitcoin adresa';

  @override
  String get walletsOtherWaysToImport => 'Další způsoby importu';

  @override
  String get walletsFixTurnOnJadeUnlockPin => 'Zapni Jade a odemkni ho PINem.';

  @override
  String get walletsFixBluetoothOnBothDevices =>
      'Ujisti se, že je Bluetooth zapnuté na obou zařízeních.';

  @override
  String get walletsFixKeepJadeClose => 'Drž Jade blízko telefonu.';

  @override
  String get walletsFixCloseLedgerLive =>
      'Zavři Ledger Live v počítači i telefonu.';

  @override
  String get walletsFixUnlockLedgerOpenBitcoinApp =>
      'Odemkni Ledger a otevři aplikaci Bitcoin.';

  @override
  String get walletsTryAgain => 'Zkusit znovu';

  @override
  String get walletsSupportedModels => 'Podporované modely';

  @override
  String walletsExportWalletToFile(String device) {
    return 'Na zařízení $device exportuj peněženku do souboru (SD karta nebo úložiště).';
  }

  @override
  String get walletsTapToImportFile => 'Klepni níže a importuj soubor.';

  @override
  String get walletsTrackedAddress => 'Sledovaná adresa';

  @override
  String get walletsNoRecoveryPhraseStored =>
      'Pro tuto peněženku není uložena žádná obnovovací fráze.';

  @override
  String get walletsNoAddressStored =>
      'Pro tuto peněženku není uložena žádná adresa.';

  @override
  String get walletsSafeToShareViewOnly =>
      'Lze bezpečně sdílet. Kdokoli s tímto klíčem uvidí zůstatek a historii peněženky, ale nemůže utrácet.';

  @override
  String get walletsNoXpubStored =>
      'Pro tuto peněženku není uložen žádný xpub.';

  @override
  String get walletsXpubSafeToShare =>
      'Lze bezpečně sdílet s aplikacemi jen pro sledování. Neumožňuje utrácet.';

  @override
  String get accountName => 'Název účtu';

  @override
  String get walletsCheckingYourDevice => 'Kontroluje se tvé zařízení…';

  @override
  String get walletsNotAvailableOnDevice =>
      'Na tomto zařízení není k dispozici.';

  @override
  String get walletsNoRecoveryPhraseToManage =>
      'Žádná obnovovací fráze ke správě.';

  @override
  String get walletsWriteDown12WordsInstead =>
      'Místo toho si zapíšeš obnovovací frázi z 12 slov.';

  @override
  String get walletsShown12WordsWarning =>
      'Zobrazí se ti obnovovací fráze z 12 slov. Kdokoli ji má, získá přístup k tvé peněžence. Zapiš si ji na bezpečné místo.';

  @override
  String walletsShareCodeEarnDescription(String rate) {
    return 'Sdílej svůj kód a získej až $rate z toho, co Kute vydělá na pozvaných přátelích.';
  }

  @override
  String get walletsShareCodeEarnDescriptionNoRate =>
      'Sdílej svůj kód a získej podíl z toho, co Kute vydělá na pozvaných přátelích.';

  @override
  String walletsShareTextWithLink(String link, String discount) {
    return 'Používám Kute. Přidej se přes můj odkaz a získej slevu $discount na poplatky Kute: $link';
  }

  @override
  String walletsShareTextWithLinkNoDiscount(String link) {
    return 'Používám Kute. Přidej se přes můj odkaz: $link';
  }

  @override
  String walletsShareTextWithCodeNoDiscount(String code) {
    return 'Používám Kute. Přidej se s mým kódem $code.';
  }

  @override
  String walletsShareTextWithCode(String code, String discount) {
    return 'Používám Kute. Přidej se s mým kódem $code a získej slevu $discount na poplatky Kute.';
  }

  @override
  String walletsConfirmFriendInvite(String discount) {
    return 'Potvrď pozvánku od kamaráda a získej slevu $discount na poplatky Kute.';
  }

  @override
  String get walletsConfirmFriendInviteNoDiscount =>
      'Potvrď pozvánku od kamaráda.';

  @override
  String walletsEnterFriendCodeDescription(String discount) {
    return 'Pokud tě pozval kamarád, zadej jeho kód a získej slevu $discount na poplatky Kute.';
  }

  @override
  String get walletsEnterFriendCodeDescriptionNoDiscount =>
      'Pokud tě pozval kamarád, zadej jeho kód.';

  @override
  String get accountInviteFriendsEarnShare =>
      'Pozvi přátele a získej podíl z toho, co na nich Kute vydělá.';

  @override
  String get accountCouldntLoadEarnData =>
      'Údaje o výdělcích se nepodařilo načíst';

  @override
  String get accountTryAgain => 'Zkusit znovu';

  @override
  String get accountCopyLink => 'Kopírovat odkaz';

  @override
  String get accountLinkCopied => 'Odkaz zkopírován';

  @override
  String get accountCodeCopied => 'Kód zkopírován';

  @override
  String accountShareTextWithLink(String link, String discount) {
    return 'Používám Kute. Přidej se přes můj odkaz a získej slevu $discount na poplatky Kute: $link';
  }

  @override
  String accountShareTextWithCode(String code, String discount) {
    return 'Používám Kute. Přidej se s mým kódem $code a získej slevu $discount na poplatky Kute.';
  }

  @override
  String get accountPendingPayout => 'Čekající výplata';

  @override
  String get accountPaidToDate => 'Dosud vyplaceno';

  @override
  String get accountEarnings => 'Výdělky';

  @override
  String get accountNotEnoughDataYet => 'Zatím nedostatek dat';

  @override
  String accountDaysAbbrev(int days) {
    return '$days d';
  }

  @override
  String accountRuleEarningsStep(String rate, int count) {
    return '$rate při $count přátelích';
  }

  @override
  String accountRuleFriendDiscount(String discount) {
    return 'Přátelé mají slevu $discount na poplatky Kute, dokud jsou s tebou.';
  }

  @override
  String referralHeroTitle(String rate) {
    return 'Získej $rate z poplatků svých přátel';
  }

  @override
  String referralHeroLine(String discount) {
    return 'Oni mají slevu $discount na poplatky Kute';
  }

  @override
  String get referralShareInvite => 'Sdílet pozvánku';

  @override
  String get referralFriendsJoined => 'Připojení přátelé';

  @override
  String get referralYourRate => 'Tvoje sazba';

  @override
  String get referralTopRate => 'Máš nejvyšší sazbu';

  @override
  String referralTierFriends(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count přátel',
      few: '$count přátelé',
      one: '1 přítel',
    );
    return '$_temp0';
  }

  @override
  String get referralStepShare => 'Sdílej svůj odkaz';

  @override
  String get referralStepShareLine => 'Pošli přátelům svůj odkaz nebo kód.';

  @override
  String get referralStepJoin => 'Připojí se a obchodují';

  @override
  String referralStepEarn(String rate) {
    return 'Získáváš $rate z jejich poplatků';
  }

  @override
  String get accountPayments => 'Platby';

  @override
  String get accountYourFriends => 'Tvoji přátelé';

  @override
  String accountUserNumber(int number) {
    return 'Uživatel č. $number';
  }

  @override
  String get accountGotAFriendsCode => 'Máš kód od kamaráda?';

  @override
  String accountEnterFriendCode(String discount) {
    return 'Zadej ho, aby kamarád získal odměnu a ty slevu $discount na poplatky Kute.';
  }

  @override
  String get accountEnterFriendCodeNoDiscount =>
      'Zadej ho, aby kamarád získal odměnu.';

  @override
  String get accountCodeHint => 'KÓD';

  @override
  String get accountApplyCode => 'Použít kód';

  @override
  String accountCodeApplied(String discount) {
    return 'Kód použit. Teď máš slevu $discount na poplatky Kute.';
  }

  @override
  String get accountCodeAppliedNoDiscount => 'Kód použit.';

  @override
  String get accountCodeDoesntExist => 'Tento kód neexistuje.';

  @override
  String get accountFriendCodeAlreadySet => 'Kód od kamaráda už máš nastavený.';

  @override
  String get accountCodeEntryClosed => 'Kód lze zadat jen do 7 dní.';

  @override
  String get accountCantUseOwnCode => 'Nemůžeš použít vlastní kód.';

  @override
  String get accountSomethingWentWrong => 'Něco se pokazilo. Zkus to znovu.';

  @override
  String get accountFollowSystemTheme => 'Podle systému';

  @override
  String get accountThemeMatchesDevice => 'Motiv odpovídá zařízení';

  @override
  String get accountPreparingExport => 'Připravuje se export...';

  @override
  String accountLoadingWallet(String walletName) {
    return 'Načítání $walletName...';
  }

  @override
  String accountWalletNumber(int number) {
    return 'Peněženka $number';
  }

  @override
  String get accountSats => 'Sats';

  @override
  String accountCouldntReachNode(String input) {
    return '$input není dostupný. Zkontroluj hostitele a port, nebo vyber přednastavený server.';
  }

  @override
  String get accountWallet => 'Peněženka';

  @override
  String get accountHardwareWallets => 'Hardwarové peněženky';

  @override
  String get accountWatchOnly => 'Jen sledování';

  @override
  String get accountOpenPositions => 'Otevřené pozice';

  @override
  String get accountSpendableBalance => 'Disponibilní zůstatek';

  @override
  String get betCouldNotLoadTopic =>
      'Toto téma se nepodařilo načíst. Stáhni dolů pro opakování.';

  @override
  String get betNoOpenMarketsInTopic =>
      'V tomto tématu teď nejsou žádné otevřené trhy.';

  @override
  String betMinimumBetIs(String amount) {
    return 'Minimum je $amount.';
  }

  @override
  String get betOrderTypeSpot => 'Spot';

  @override
  String get betOrderTypeLimit => 'Limit';

  @override
  String get betLimitPrice => 'Limitní cena';

  @override
  String betMarketPrice(String price) {
    return 'Trh $price';
  }

  @override
  String get betLimitRestsOnBook =>
      'Může se vyplnit hned za tvou cenu nebo lepší. Nevyplněné podíly zůstanou v Otevřených pokynech, dokud se nevyplní nebo nezruší.';

  @override
  String betPlaceLimitCta(String price, String amount) {
    return 'Zadat limit $amount za $price';
  }

  @override
  String betPredictSide(String side, String amount) {
    return 'Predikovat $side za $amount';
  }

  @override
  String betPredictAmount(String amount) {
    return 'Predikovat za $amount';
  }

  @override
  String get betPredictionPlaced => 'Predikce zadána';

  @override
  String get betCouldNotPlacePrediction => 'Predikci se nepodařilo zadat';

  @override
  String get betFundsSafeRetryOrClose =>
      'Tvé prostředky jsou v bezpečí. Zkus to znovu nebo zavři. Nic nezůstalo viset.';

  @override
  String get betPlacingOrder => 'Zadává se pokyn';

  @override
  String get betSendingBitcoin => 'Odesílá se bitcoin';

  @override
  String get betContactingPolymarket => 'Spojení s Polymarket';

  @override
  String get betSwitchToSpendingWallet => 'Přepni na výdajovou peněženku';

  @override
  String get betAddSpendingWallet => 'Přidat výdajovou peněženku';

  @override
  String get betSigningOnlyCantPlaceOrders =>
      'Predikce se zadávají z výdajové peněženky. Tvůj aktuální účet slouží jen k podepisování a nemůže zadávat pokyny.';

  @override
  String get betNeedSpendingWallet =>
      'K zadávání predikcí potřebuješ výdajovou peněženku. Hardwarové, sledovací a sledované účty nemohou podepisovat pokyny.';

  @override
  String get betSwitchWallet => 'Přepnout peněženku';

  @override
  String get betCreateSpendingWallet => 'Vytvořit výdajovou peněženku';

  @override
  String betYesPrice(String price) {
    return 'Ano $price';
  }

  @override
  String betNoPrice(String price) {
    return 'Ne $price';
  }

  @override
  String get betPlacingOrderEllipsis => 'Zadává se pokyn...';

  @override
  String get betCurrentValue => 'Aktuální hodnota';

  @override
  String betPercentChance(String percent) {
    return 'Šance $percent %';
  }

  @override
  String get betShares => 'Podíly';

  @override
  String get betInvested => 'Vloženo';

  @override
  String betEndsDate(String date) {
    return 'Končí $date';
  }

  @override
  String get betNoHistoryYet => 'Zatím žádná historie';

  @override
  String get betClosingConditions => 'Podmínky uzavření';

  @override
  String get betMarketCategory => 'Trh';

  @override
  String get betLiveUpper => 'ŽIVĚ';

  @override
  String get betVersus => 'vs';

  @override
  String get betEndsIn => 'Končí za';

  @override
  String get betYesChance => 'Šance na Ano';

  @override
  String get betAwaitingLiquidity => 'Zatím neotevřeno';

  @override
  String get betNoPricesYet => 'Zatím žádné ceny';

  @override
  String get betTapMarketToPredict => 'Klepni na trh a predikuj';

  @override
  String get betMarketsSuffix => 'trhů';

  @override
  String get betNo => 'Ne';

  @override
  String get betDraw => 'Remíza';

  @override
  String get bet24hVolume => 'Objem 24 h';

  @override
  String get betTotalVolume => 'Celkový objem';

  @override
  String get betLiquidity => 'Likvidita';

  @override
  String get betMarketInfo => 'Informace o trhu';

  @override
  String get betLivestream => 'Živý přenos';

  @override
  String get betAbout => 'O trhu';

  @override
  String get betResolution => 'Vyhodnocení';

  @override
  String get betMarketCreated => 'Trh vytvořen';

  @override
  String get betTradingIsOpen => 'Obchodování je otevřené';

  @override
  String get betTradingActive => 'Obchodování aktivní';

  @override
  String get betBuyAndSellShares => 'Nakupuj a prodávej podíly';

  @override
  String get betMarketCloses => 'Trh se uzavírá';

  @override
  String get betDateTbd => 'Datum bude upřesněno';

  @override
  String get betWinnersPaid => 'Výherci dostanou \$1.00 za podíl';

  @override
  String get betGroupMoneyline => 'Vítěz';

  @override
  String get betGroupSpread => 'Handicap';

  @override
  String get betGroupTotals => 'Více/Méně';

  @override
  String get betGroupProps => 'Další predikce';

  @override
  String get betGroupOther => 'Ostatní';

  @override
  String betLimitSellPlaced(String price) {
    return 'Limitní prodej zadán za $price. Nevyplněné podíly sleduj v Otevřených pokynech.';
  }

  @override
  String get betPositionSold => 'Pozice prodána';

  @override
  String get betCouldNotSell => 'Prodej se nezdařil';

  @override
  String get betSharesSafeRetryOrClose =>
      'Tvé podíly jsou v bezpečí. Zkus to znovu nebo zavři. Nic nezůstalo viset.';

  @override
  String get betSellAt => 'Prodat za';

  @override
  String betSharesCount(String count) {
    return '$count podílů';
  }

  @override
  String betAvgNowPrice(String avg, String now) {
    return 'Prům. $avg  ·  Teď $now';
  }

  @override
  String get betSellingEllipsis => 'Prodává se...';

  @override
  String betPlaceLimitAtPrice(String price) {
    return 'Prodat za $price · limit';
  }

  @override
  String get betPlaceLimit => 'Nastavit limitní cenu';

  @override
  String get sellNow => 'Prodat teď';

  @override
  String get betPositionCleared => 'Pozice vymazána';

  @override
  String get predictDustSellError =>
      'Tento výsledek už nikdo nekupuje. Obchoduje se prakticky za \$0, takže tyto podíly nelze prodat. Po vyhodnocení trhu můžeš pozici vymazat.';

  @override
  String get betAlreadyClaimedRefreshing => 'Už vyzvednuto. Obnovuje se…';

  @override
  String get betClaimNothingHeld =>
      'Už prodáno nebo vyzvednuto. U této predikce už není co vyzvednout.';

  @override
  String betClaimResultRecording(String amount) {
    return 'Polymarket tento výsledek ještě zapisuje. Tvých $amount bude k vyzvednutí za pár minut.';
  }

  @override
  String get betNoPayout => 'Bez výplaty';

  @override
  String betClaimAmount(String amount) {
    return 'Vyzvednout $amount';
  }

  @override
  String get betClearPosition => 'Vymazat pozici';

  @override
  String get betOpenOrders => 'Otevřené pokyny';

  @override
  String get betLoadingEllipsis => 'Načítání…';

  @override
  String get betNoRestingOrders =>
      'Žádné čekající pokyny.\nZde se zobrazí tvé limitní pokyny.';

  @override
  String get betCouldNotCancel => 'Zrušení se nezdařilo. Zkus to znovu.';

  @override
  String get betBuyUpper => 'KOUPIT';

  @override
  String get betSellUpper => 'PRODAT';

  @override
  String get betOrder => 'Pokyn';

  @override
  String get betLimitPending => 'Limit · čeká';

  @override
  String betExecutesAt(String price) {
    return 'Provede se za $price';
  }

  @override
  String betBuysWhenPriceDrops(String price) {
    return 'Koupí, když cena klesne na $price';
  }

  @override
  String betBuysWhenPriceReaches(String price) {
    return 'Koupí, když cena dosáhne $price';
  }

  @override
  String betSellsWhenPriceRises(String price) {
    return 'Prodá, když cena stoupne na $price';
  }

  @override
  String betSellsWhenPriceReaches(String price) {
    return 'Prodá, když cena dosáhne $price';
  }

  @override
  String betBuySharesCost(String count, String cost) {
    return 'Koupit $count podílů · $cost';
  }

  @override
  String betSellSharesCost(String count, String cost) {
    return 'Prodat $count podílů · $cost';
  }

  @override
  String betPercentFilled(String percent) {
    return 'Vyplněno $percent %, částečně spárováno';
  }

  @override
  String get betRestingBuyNote =>
      'Čeká v knize pokynů. V pozicích se zobrazí až po vyplnění.';

  @override
  String get betRestingSellNote =>
      'Čeká v knize pokynů. Tvé podíly zůstanou blokované, dokud se nevyplní.';

  @override
  String get betRoutingToBitcoinWallet =>
      'Směruje se do tvé Bitcoin peněženky…';

  @override
  String betEndsCountdown(String time) {
    return 'KONČÍ $time';
  }

  @override
  String get depositToPickerTitle => 'Vložit do';

  @override
  String get depositPickHowYouWantToPay => 'Vyber, jak chceš platit.';

  @override
  String get homeNavConversionStarted => 'Převod zahájen';

  @override
  String get sendBitcoinLightningOrSparkAddressHint =>
      'Bitcoin, Lightning nebo Spark adresa';

  @override
  String get sendAutoSwapFromBitcoin => 'Z tvého Bitcoinu';

  @override
  String get sendAddressNotIdentified => 'Adresa nerozpoznána';

  @override
  String get sendChooseANetworkFromTheSheetToContinue =>
      'Pro pokračování vyber síť v nabídce';

  @override
  String get sendOtherCrypto => 'Jiné krypto';

  @override
  String sendFeeTimeTotal(String time, String total) {
    return '$time  ·  ₿$total';
  }

  @override
  String get sendWhereShouldTheMoneyLand => 'Kam mají peníze dorazit?';

  @override
  String get sendWalletChangedMidPrepare =>
      'Během přípravy se změnila peněženka. Klepni na Zkusit znovu a připrav platbu pro aktuální peněženku.';

  @override
  String get sendAmountBelowNetworkMinimumOnChain =>
      'Tato částka je pod minimem sítě pro on-chain transakci. Zkus vyšší částku nebo nižší poplatek.';

  @override
  String get sendNotEnoughBalanceCoverFee =>
      'Zůstatek nestačí na částku i síťový poplatek. Sniž částku, nebo klepni na 100 % a pošli vše.';

  @override
  String get sendFeeChangedTryAgain =>
      'Síťový poplatek se od kontroly změnil. Z peněženky nic neodešlo. Zkus to znovu a uvidíš novou částku.';

  @override
  String get sendTheDestinationAddressIsInvalid => 'Cílová adresa je neplatná.';

  @override
  String get sendWalletCantSignLightningDestinationPicker =>
      'Tato peněženka posílá on-chain Bitcoin. Pro platbu přes Lightning přepni na výdajovou peněženku.';

  @override
  String get sendFromPickerTitle => 'Odeslat z';

  @override
  String get sendHowMuchBitcoin => 'Kolik Bitcoinu?';

  @override
  String get sendHowMuch => 'Kolik?';

  @override
  String get sendWhereShouldItLand => 'Kam to má dorazit?';

  @override
  String get sendReview => 'Kontrola';

  @override
  String get sendConfirmTheDetails => 'Potvrď údaje.';

  @override
  String get sendSign => 'Podepsat';

  @override
  String get sendSignTheTransactionOnYourDevice =>
      'Podepiš transakci na svém zařízení.';

  @override
  String get sendCalculatingEllipsis => 'Počítá se…';

  @override
  String sendLiveQuoteProvider(String provider) {
    return 'Aktuální nabídka · $provider';
  }

  @override
  String sendLiveQuoteProviderWithFee(String provider, String fee) {
    return 'Aktuální nabídka · $provider · poplatek $fee';
  }

  @override
  String sendAvailableBalanceSubtitle(String balance) {
    return 'K dispozici · $balance';
  }

  @override
  String get sendEstimatedTime => 'Odhadovaný čas';

  @override
  String get sendNetworkSpeed => 'Rychlost sítě';

  @override
  String sendNeedHaveBalance(String needed, String available) {
    return 'Potřeba ₿$needed · máš ₿$available';
  }

  @override
  String get sendAmountTooSmallForOnChainSend =>
      'Částka je na on-chain odeslání příliš malá. Zvyš ji.';

  @override
  String get sendAmountBelowNetworkMinimum =>
      'Částka je pod minimem sítě. Zvyš ji.';

  @override
  String get sendDestinationAddressIsInvalid => 'Cílová adresa je neplatná.';

  @override
  String sendFeeSatsWithFiat(String sats, String fiat) {
    return '$sats sats · $fiat';
  }

  @override
  String get sendRoutingFee => 'Poplatek za směrování';

  @override
  String get sendPaymentRequestOnlySupportsLightning =>
      'Tato žádost o platbu podporuje jen Lightning. Pro zaplacení přepni na peněženku s Lightning.';

  @override
  String get sendPasteBitcoinAddress => 'Vlož Bitcoin adresu';

  @override
  String get sendPasteAddressOrLightning => 'Vlož adresu nebo @lightning';

  @override
  String get sendWalletCantSignLightningOtherNetwork =>
      'Tato peněženka posílá on-chain Bitcoin. Pro platbu přes Lightning přepni na výdajovou peněženku.';

  @override
  String get sendSendingEllipsis => 'Odesílá se…';

  @override
  String get sendFundsLeaveYourWalletImmediately =>
      'Prostředky opustí peněženku okamžitě';

  @override
  String get sendBuildingUnsignedTransaction =>
      'Vytváří se nepodepsaná transakce…';

  @override
  String get sendCouldntPrepareTheTransaction =>
      'Transakci se nepodařilo připravit';

  @override
  String get sendUnknownError => 'Neznámá chyba';

  @override
  String get sendSendFailed => 'Odeslání se nezdařilo';

  @override
  String get sendReadyToSend => 'Připraveno k odeslání';

  @override
  String get sendSteps => 'Kroky';

  @override
  String get sendProgress => 'Průběh';

  @override
  String get sendDontCloseTheAppWhileThisFinishes =>
      'Dokud se to nedokončí, nezavírej aplikaci.';

  @override
  String get activityTracked => 'Sledované';

  @override
  String get activitySignerDevices => 'Podpisová zařízení';

  @override
  String get activityNoAccountsMatchAction =>
      'Této akci neodpovídá žádný účet.';

  @override
  String get activityUtxos => 'Mince';

  @override
  String get activityBitcoinWaiting => 'Bitcoin čeká';

  @override
  String get activityTapToAddToWallet => 'Klepni pro přidání do peněženky';

  @override
  String get activityDepositWaiting => 'Vklad čeká';

  @override
  String get activityTapToAddToBalance => 'Klepni a přidej ho do zůstatku';

  @override
  String get activityAddingToBalance => 'Přidává se do zůstatku…';

  @override
  String depositStatusConfirming(String current) {
    return 'Potvrzuje se · $current ze 3';
  }

  @override
  String get depositStatusWaitingFee => 'Čeká na nižší poplatek';

  @override
  String get depositStatusFailed => 'Zatím se nepodařilo přidat';

  @override
  String get depositAutoAfterConfirmations =>
      'Přidá se automaticky, často během pár minut a nejpozději po 3 potvrzeních. Od prvního potvrzení ho možná půjde vyzvednout dřív, za poplatek.';

  @override
  String get activityClaimNowAvailable => 'Lze vyzvednout hned';

  @override
  String get depositReasonFeeHigh =>
      'Poplatek za přidání je teď neobvykle vysoký. Přidá se automaticky, jakmile klesne, nebo si ho můžeš vyzvednout hned.';

  @override
  String get depositReasonFailed =>
      'Zatím se nepodařilo přidat. Zkus to znovu.';

  @override
  String depositClaimNowFee(String fee) {
    return 'Vyzvednout hned · poplatek $fee';
  }

  @override
  String get depositFeeToClaimNow => 'Poplatek za vyzvednutí hned';

  @override
  String get depositWaitForLowerFee => 'Počkat na nižší poplatek';

  @override
  String depositHomeWaiting(String amount) {
    return '$amount čeká na přidání do zůstatku';
  }

  @override
  String stepUpReasonClaimDeposit(String fee) {
    return 'Potvrď poplatek až $fee';
  }

  @override
  String get depositClaimFailedTitle => 'Bitcoin se nepodařilo přidat';

  @override
  String get activityAddToWallet => 'Přidat do peněženky';

  @override
  String get activityArriving => 'Přichází';

  @override
  String activityConfirmationsOfThree(String current) {
    return '$current ze 3 potvrzení';
  }

  @override
  String activityReadyAfterConfirmations(String current) {
    return '$current ze 3 potvrzení. Tvůj bitcoin bude k použití po třetím, často dřív.';
  }

  @override
  String get activityFeeLimit => 'Limit poplatku';

  @override
  String activityUpToAmount(String amount) {
    return 'Až $amount';
  }

  @override
  String get activityFeeQuotedWhenAdded => 'Určí se při přidání';

  @override
  String get activityBitcoinAdded => 'Bitcoin přidán do peněženky';

  @override
  String get activityBitcoinAddedPending =>
      'Zobrazení v zůstatku může trvat několik minut.';

  @override
  String depositAddFeeAboveLimit(String amount) {
    return 'Přidání tohoto bitcoinu vyžaduje síťový poplatek $amount, což je nad tvým limitem. Zvyš limit v části Pokročilé a zkus to znovu.';
  }

  @override
  String get receiveMoreOptions => 'Další možnosti';

  @override
  String get investingTrailingStop => 'Trailing stop';

  @override
  String get receiveCreateRequest => 'Vytvořit žádost';

  @override
  String get receiveSendUsdcOnPolygonAutoConvert =>
      'Pošli USDC na Polygonu. Po příchodu se převede na bitcoin.';

  @override
  String get receiveSendUsdcOnPolygon => 'Pošli USDC na Polygonu.';

  @override
  String get receiveBridgedUsdcAccepted =>
      'Přijímáme i přemostěné USDC (USDC.e).';

  @override
  String get activityChangeOutput => 'Vrácení zbytku';

  @override
  String get activityNetworkFee => 'Síťový poplatek';

  @override
  String get activityOtherOutputs => 'Ostatní';

  @override
  String get activityNeedsAttention => 'Vyžaduje pozornost';

  @override
  String get activityStatusCode => 'Stavový kód';

  @override
  String get activityNoLongerTracked => 'Už se nesleduje';

  @override
  String get activityLegacyOrderNote =>
      'Kute už tohoto poskytovatele nepodporuje, takže se tato objednávka neaktualizuje. Podrobnosti ukazují poslední stav, který Kute viděl.';

  @override
  String get activityTrackExchange => 'Sledovat tuto směnu';

  @override
  String get activityViewOnBlockchain => 'Zobrazit na blockchainu';

  @override
  String get searchIdlePrompt => 'Hledej transakce, Predikce a Investování';

  @override
  String get searchInvestingMarket => 'Trh Investování';

  @override
  String get searchCryptoMarkets => 'Krypto trhy';

  @override
  String get activitySender => 'Odesílatel';

  @override
  String get depositAddFailed =>
      'Tento bitcoin se nepodařilo přidat do peněženky. Zkus to znovu.';

  @override
  String get receiveRequestFailed =>
      'Žádost o platbu se nepodařilo vytvořit. Zkus to znovu.';

  @override
  String get receiveDepositAddressFailed =>
      'Adresu pro vklad se nepodařilo vytvořit. Zkus to znovu.';

  @override
  String get receiveOtherCoinsSpendingOnly =>
      'Jiné mince mohou dorazit jen do výdajové peněženky. Přepni na ni a zkus to znovu.';

  @override
  String get receiveCoinNetworkUnavailable =>
      'Tato mince a síť zatím nejsou pro vklady dostupné. Vyber jinou.';

  @override
  String get activityStables => 'Stablecoiny';

  @override
  String get activityBitcoinWallet => 'Bitcoin peněženka';

  @override
  String get activityNoBalancesYet => 'Zatím žádné zůstatky';

  @override
  String activityUtxoCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mincí',
      few: '$count mince',
      one: '1 mince',
    );
    return '$_temp0';
  }

  @override
  String get activityLiveLine => 'živá linka';

  @override
  String get activityToday => 'Dnes';

  @override
  String get activityYesterday => 'Včera';

  @override
  String activityRowBought(String name) {
    return 'Koupeno · $name';
  }

  @override
  String activityRowSold(String name) {
    return 'Prodáno · $name';
  }

  @override
  String activityRowWon(String name) {
    return 'Výhra · $name';
  }

  @override
  String activityRowLost(String name) {
    return 'Prohra · $name';
  }

  @override
  String activityRowPrediction(String name) {
    return 'Predikce · $name';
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
    return 'Sníženo · $coin';
  }

  @override
  String activityRowLiquidated(String coin) {
    return 'Zlikvidováno · $coin';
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
  String get activityRowWithdraw => 'Výběr';

  @override
  String get activityNoTransactionsYet => 'Zatím žádné transakce';

  @override
  String get activityDollar => 'Dolar';

  @override
  String get activityBlock => 'Blok';

  @override
  String get activityTxHash => 'Tx Hash';

  @override
  String get activityOnChain => 'On-chain';

  @override
  String get activityAwaitingDeposit => 'Čeká na vklad';

  @override
  String get activityDepositReceived => 'Vklad přijat';

  @override
  String get activityApproved => 'Schváleno';

  @override
  String get activityProcessingEllipsis => 'Zpracovává se…';

  @override
  String get usdAccountTab => 'Dolary';

  @override
  String activityFromAmount(String amount) {
    return 'z $amount';
  }

  @override
  String get activityUnclaimed => 'Nevyzvednuto';

  @override
  String activitySwapLegs(String from, String to) {
    return '$from → $to';
  }

  @override
  String get activityYourWallet => 'Tvoje peněženka';

  @override
  String get activityReference => 'Reference';

  @override
  String get activityDepositNetwork => 'Síť vkladu';

  @override
  String get activityReceiveNetwork => 'Síť příjmu';

  @override
  String get activityWithdrawalAddress => 'Adresa pro výběr';

  @override
  String get activityExchangeId => 'ID směny';

  @override
  String get activityInvoicePaidByCashApp => 'Faktura zaplacena přes Cash App';

  @override
  String get activityDeliveredTo => 'Doručeno na';

  @override
  String get activityRefundAddress => 'Adresa pro vrácení';

  @override
  String get predictionsCryptoMarkets => 'Krypto trhy';

  @override
  String get activitySettling => 'Vypořádává se';

  @override
  String get activitySettled => 'Vypořádáno';

  @override
  String activityAmountProfit(String amount) {
    return 'Zisk $amount';
  }

  @override
  String activityAmountLoss(String amount) {
    return 'Ztráta $amount';
  }

  @override
  String get activitySharesLowercase => 'podílů';

  @override
  String get activityTrade => 'Obchod';

  @override
  String get activityOutcome => 'Výsledek';

  @override
  String get activityBacked => 'Predikováno';

  @override
  String get activityProfit => 'Zisk';

  @override
  String get activityLoss => 'Ztráta';

  @override
  String get activityValueThen => 'Tehdejší hodnota';

  @override
  String get activityChangeSince => 'Změna od té doby';

  @override
  String get activityNerdData => 'Data pro nerdy';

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
  String get predictOrderBookUnavailable => 'Kniha pokynů není dostupná';

  @override
  String predictTradeYes(String price) {
    return 'Ano $price';
  }

  @override
  String predictTradeNo(String price) {
    return 'Ne $price';
  }

  @override
  String get predictInfoTab => 'Info';

  @override
  String get predictNewsTab => 'Zprávy';

  @override
  String get predictEndDate => 'Datum konce';

  @override
  String get predictTbd => 'Upřesní se';

  @override
  String get predictPayoutPerShare => '\$1.00 / podíl';

  @override
  String get predictJustNow => 'právě teď';

  @override
  String predictMinutesAgoShort(String minutes) {
    return 'před $minutes min';
  }

  @override
  String predictHoursAgoShort(String hours) {
    return 'před $hours h';
  }

  @override
  String predictDaysAgoShort(String days) {
    return 'před $days d';
  }

  @override
  String get predictNoCommentsYet => 'Zatím žádné komentáře';

  @override
  String get predictAnonymousUser => 'Anonym';

  @override
  String get betPlacedJustNow => 'zadáno právě teď';

  @override
  String betPlacedMinutesAgo(int minutes) {
    return 'zadáno před $minutes min';
  }

  @override
  String betPlacedHoursAgo(int hours) {
    return 'zadáno před $hours h';
  }

  @override
  String betPlacedDaysAgo(int days) {
    return 'zadáno před $days d';
  }

  @override
  String get polyChartBought => 'Koupeno';

  @override
  String polyChartChangePast(String change, String span) {
    return '$change za $span';
  }

  @override
  String get betTbd => 'Upřesní se';

  @override
  String get betClosed => 'Uzavřeno';

  @override
  String get betNow => 'Teď';

  @override
  String get homeNavPredictionsWalletNotReadyYet =>
      'Peněženka Predikcí ještě není připravená. Zkus to za chvíli.';

  @override
  String get homeNavPredictionsBalance => 'Zůstatek Predikcí';

  @override
  String get homeNavMasterFingerprint => 'Hlavní otisk';

  @override
  String get homeNavPasteYourHardwareWalletFingerprint =>
      'Vlož 8znakový otisk své hardwarové peněženky. Najdeš ho v nastavení zařízení nebo v nabídce identity.';

  @override
  String get homeNavDerivationPath => 'Derivační cesta';

  @override
  String get homeNavEnter8HexCharacters => 'Zadej 8 hexadecimálních znaků';

  @override
  String get homeNavMustBeExactly8HexCharacters =>
      'Musí to být přesně 8 hexadecimálních znaků (0-9, a-f)';

  @override
  String get homeNavBankAccount => 'Bankovní účet';

  @override
  String get homeNavPredictionsUnavailableHere => 'Predikce tu nejsou dostupné';

  @override
  String get hwScanningForDevices => 'Hledají se zařízení...';

  @override
  String get hwNoDevicesFound => 'Nenalezena žádná zařízení';

  @override
  String hwDevicesFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nalezeno $count zařízení',
      few: 'Nalezena $count zařízení',
      one: 'Nalezeno 1 zařízení',
    );
    return '$_temp0';
  }

  @override
  String hwLookingForDevices(String brand) {
    return 'Hledají se zařízení $brand...';
  }

  @override
  String hwNoBrandDevicesFound(String brand) {
    return 'Nenalezena žádná zařízení $brand';
  }

  @override
  String get hwMakeSureJadeOn =>
      'Ujisti se, že je Jade zapnutý a má zapnuté Bluetooth.';

  @override
  String get hwMakeSureLedgerUnlocked =>
      'Ujisti se, že je Ledger odemčený a má zapnuté Bluetooth.';

  @override
  String get hwJadeDevice => 'Zařízení Jade';

  @override
  String get hwLedgerDevice => 'Zařízení Ledger';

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
    return 'Hustota: $bytes bajtů';
  }

  @override
  String qrFrameCount(int count) {
    return 'QR kódů: $count';
  }

  @override
  String get milestones => 'Milníky';

  @override
  String get milestoneFirstSatTitle => 'Tvůj první sat';

  @override
  String get milestoneFirstSatSubtitle => 'Dorazil ti první bitcoin.';

  @override
  String get milestoneHundredKSatsTitle => '100k sats';

  @override
  String get milestoneHundredKSatsSubtitle =>
      'Tvůj zůstatek přesáhl 100 000 sats.';

  @override
  String get milestoneOneMSatsTitle => '1M sats';

  @override
  String get milestoneOneMSatsSubtitle =>
      'Tvůj zůstatek přesáhl 1 000 000 sats.';

  @override
  String get milestoneFirstLightningTitle => 'První Lightning platba';

  @override
  String get milestoneFirstLightningSubtitle =>
      'Tvoje první platba přes Lightning.';

  @override
  String get milestoneFirstSavingsDepositTitle => 'První vklad do spoření';

  @override
  String get milestoneFirstSavingsDepositSubtitle =>
      'Tvůj první vklad do spoření je hotový.';

  @override
  String get milestoneFirstPredictionTitle => 'První predikce';

  @override
  String get milestoneFirstPredictionSubtitle =>
      'Tvoje první predikce je zadaná.';

  @override
  String get milestoneFirstWinTitle => 'První vyhraná predikce';

  @override
  String get milestoneFirstWinSubtitle =>
      'Tvoje první predikce vyplatila výhru.';

  @override
  String get accountYourCode => 'Tvůj kód';

  @override
  String get revealYourRecoveryPhrase => 'Zobrazit obnovovací frázi';

  @override
  String get recoveryPhraseTitle => 'Obnovovací fráze';

  @override
  String get writeTheseDown => 'Zapiš si je';

  @override
  String wordsInOrderWarning(int count) {
    return '$count slov v tomto pořadí. Kdokoli je má, ovládá tvou peněženku.';
  }

  @override
  String get iHaveWrittenDownMyRecoveryPhrase =>
      'Obnovovací frázi mám zapsanou.';

  @override
  String get selectWallet => 'Vybrat peněženku';

  @override
  String get couldNotLoadRecoveryPhrase =>
      'Obnovovací frázi se nepodařilo načíst.';

  @override
  String get settingsSupportAndFeedback => 'Podpora a zpětná vazba';

  @override
  String get settingsRateTheApp => 'Ohodnotit aplikaci';

  @override
  String get settingsLeaveAReview => 'Napsat recenzi';

  @override
  String get getHelpFromKuteTeam => 'Získej pomoc od týmu Kute';

  @override
  String get settingsUnlockWithFaceIdOrTouchId =>
      'Odemykat pomocí Face ID nebo Touch ID';

  @override
  String get settingsShareUsageAnalytics => 'Sdílet analytiku používání';

  @override
  String get settingsShareUsageAnalyticsSubtitle =>
      'Pomoz zlepšit Kute daty o tom, jak aplikaci používáš';

  @override
  String get settingsPickLightOrDarkBelow => 'Níže vyber světlý nebo tmavý';

  @override
  String get settingsReferralProgram => 'Doporučovací program';

  @override
  String get hubReferrals => 'Doporučení';

  @override
  String get hubReferralsSubtitle => 'Pozvi přátele';

  @override
  String get hubSupportSubtitle => 'Získej pomoc';

  @override
  String get hubSettingsSubtitle => 'Zabezpečení a další';

  @override
  String get settingsEarnAShareOfFees =>
      'Získej podíl z toho, co Kute vydělá na tvých přátelích';

  @override
  String get settingsExportTransactions => 'Exportovat transakce';

  @override
  String get settingsGeneratingReport => 'Vytváří se přehled';

  @override
  String get settingsDone => 'Hotovo';

  @override
  String get autoLock => 'Automatické zamčení';

  @override
  String get autoLockImmediately => 'Okamžitě';

  @override
  String get autoLockAfterOneMinute => 'Po 1 minutě';

  @override
  String get autoLockAfterFiveMinutes => 'Po 5 minutách';

  @override
  String get changePinEnterCurrent => 'Zadej současný PIN';

  @override
  String get changePinCreateNew => 'Vytvoř 6místný PIN';

  @override
  String get changePinConfirmNew => 'Potvrď 6místný PIN';

  @override
  String get settingsCustomElectrumNode => 'Vlastní Bitcoin server';

  @override
  String get maximumClaimFee => 'Maximální poplatek za vyzvednutí';

  @override
  String get maximumClaimFeeExplanation =>
      'Nastav, kolik nejvýš smí toto vyzvednutí stát, v sats. Je to limit poplatku, ne rychlost potvrzení. Pokud bude potřebný poplatek vyšší, vyzvednutí se zastaví.';

  @override
  String get depositActionWalletChanged =>
      'Peněženka se změnila. Pro pokračování znovu otevři vklad.';

  @override
  String get depositActionBusy => 'U tohoto vkladu už probíhá jiná akce.';

  @override
  String get depositActionWalletUnavailable =>
      'Peněženka není připravená. Odemkni aplikaci, chvíli počkej a zkus to znovu.';

  @override
  String get depositActionInvalidDeposit =>
      'Tento vklad se nepodařilo načíst. Obnov stránku a zkus to znovu.';

  @override
  String get depositActionImmature => 'Tento vklad ještě čeká na potvrzení.';

  @override
  String get depositActionRefundInProgress =>
      'U tohoto vkladu už probíhá vrácení.';

  @override
  String get depositActionInvalidFee =>
      'Maximální poplatek za vyzvednutí musí být vyšší než nula a nižší než vklad.';

  @override
  String get depositAlreadyReceived =>
      'Tento vklad už byl přijat. Aktualizuje se tvůj zůstatek.';

  @override
  String get depositNoLongerPending =>
      'Tento vklad už nečeká. Obnovuje se jeho stav.';

  @override
  String claimFeeLastQuote(String sats) {
    return 'Navrženo podle poslední nabídky $sats sats s rezervou.';
  }

  @override
  String claimFeeQuoteExceedsDeposit(String sats) {
    return 'Poslední nabídka za vyzvednutí byla $sats sats, což by spotřebovalo celý vklad. Můžeš počkat na nižší poplatky nebo vklad vrátit.';
  }

  @override
  String get depositClaimStatusUnknown =>
      'Tvoje vyzvednutí mohlo být odesláno. Kontroluje se stav vkladu.';

  @override
  String get confirmationBitcoinSent => 'Bitcoin odeslán';

  @override
  String confirmationSentToRecipient(String recipient) {
    return 'Pro $recipient';
  }

  @override
  String get confirmationWalletBackedUp => 'Peněženka zálohována';

  @override
  String get confirmationPinUpdated => 'PIN změněn';

  @override
  String get confirmationWalletRecovered => 'Peněženka obnovena';

  @override
  String confirmationSentToWallet(String walletName) {
    return 'Odesláno do $walletName';
  }

  @override
  String confirmationMovedToWallet(String walletName) {
    return 'Přesunuto do $walletName';
  }

  @override
  String confirmationSwappedToWallet(String walletName) {
    return 'Směněno za $walletName';
  }

  @override
  String get confirmationOrderFilled => 'Pokyn vyplněn';

  @override
  String get confirmationWinningsClaimed => 'Výhra vyzvednuta';

  @override
  String get guardQuoteRejected =>
      'Tento převod jsme nemohli ověřit, takže se nic neodeslalo. Zkus to znovu.';

  @override
  String get guardAmountTooSmall =>
      'U tohoto převodu by se příliš mnoho ztratilo na poplatcích, takže se nic neodeslalo. Zkus vyšší částku.';

  @override
  String get guardQuoteExpired =>
      'Tato cena vypršela. Zkontroluj aktualizovanou částku a potvrď znovu.';

  @override
  String get guardDepositTermsRejected =>
      'Vklady do Investování teď nejsou dostupné. Nic nebylo odesláno.';

  @override
  String get guardWithdrawDestinationRejected =>
      'Tuto adresu pro výběr se nepodařilo ověřit, takže se nic nevybralo.';

  @override
  String get investingAccountNotReady =>
      'Tvůj účet Investování ještě není připravený. Jednou otevři Investování a zkus to znovu.';

  @override
  String get invalidRecipientNothingSent =>
      'Neplatná adresa příjemce. Nic nebylo odesláno.';

  @override
  String get walletSessionUnavailable =>
      'Teď jsme nemohli ověřit tvou peněženku, takže se nic neodeslalo. Zkus to za chvíli.';

  @override
  String get ledgerErrorLocked =>
      'Tvůj Ledger je zamčený. Odemkni ho a zkus to znovu.';

  @override
  String ledgerErrorOpenApp(String app) {
    return 'Otevři na Ledgeru aplikaci $app a zkus to znovu.';
  }

  @override
  String ledgerErrorInstallApp(String app) {
    return 'Nainstaluj na Ledger aplikaci $app přes Ledger Live.';
  }

  @override
  String ledgerErrorUpdateApp(String app) {
    return 'Aktualizuj na Ledgeru aplikaci $app přes Ledger Live.';
  }

  @override
  String get ledgerErrorRejected =>
      'Žádost byla na Ledgeru odmítnuta. Nic nebylo odesláno.';

  @override
  String get ledgerErrorDataRejected =>
      'Tvůj Ledger tato data odmítl. Zkontroluj typ adresy peněženky nebo nastavení aplikace na Ledgeru.';

  @override
  String get ledgerErrorPayloadTooLarge =>
      'Tato žádost je pro tvůj Ledger příliš velká.';

  @override
  String get ledgerErrorDisconnected =>
      'Ledger se odpojil před schválením. Nic nebylo odesláno.';

  @override
  String get ledgerErrorWrongDevice => 'Tento Ledger neodpovídá tomuto účtu.';

  @override
  String get ledgerErrorWrongSigner =>
      'Podpis z Ledgeru neodpovídá tomuto účtu. Nic nebylo odesláno.';

  @override
  String get ledgerErrorTimeout => 'Ledger neodpověděl včas. Zkus to znovu.';

  @override
  String get ledgerErrorBusy =>
      'Ledger ještě zpracovává jinou žádost. Nejdřív ji dokonči.';

  @override
  String get ledgerErrorPermission =>
      'Pro připojení Ledgeru povol Kute přístup k Bluetooth v Nastavení.';

  @override
  String get ledgerErrorUnknown =>
      'S Ledgerem se něco pokazilo. Zkus to znovu.';

  @override
  String ledgerErrorUnknownCode(String code) {
    return 'S Ledgerem se něco pokazilo (kód $code). Zkus to znovu.';
  }

  @override
  String get ledgerTransportLabel => 'Připojit přes';

  @override
  String get ledgerMakeSureUnlockedUsb =>
      'Ujisti se, že je Ledger odemčený a připojený USB kabelem.';

  @override
  String get ledgerVenueIconsLabel => 'Funguje s Hyperliquid a Polymarket';

  @override
  String get ledgerConnectTitle => 'Připojit Ledger';

  @override
  String get ledgerTabBitcoin => 'Bitcoin';

  @override
  String get ledgerTabInvesting => 'Investování';

  @override
  String get ledgerTabInvestingSemantics => 'Investování, Hyperliquid';

  @override
  String get ledgerTabPredictions => 'Predikce';

  @override
  String get ledgerTabPredictionsSemantics => 'Predikce, Polymarket';

  @override
  String get ledgerEnableInvestingTitle =>
      'Používat tento Ledger k investování';

  @override
  String get ledgerPartialLoad => 'Některé zůstatky se nepodařilo načíst';

  @override
  String get ledgerRetry => 'Zkusit znovu';

  @override
  String get ledgerBalanceUnavailable => 'Nedostupné';

  @override
  String get ledgerInvestCta => 'Připoj Ledger a investuj';

  @override
  String get ledgerSetupTurnOnCta => 'Zapnout investování';

  @override
  String get ledgerSetupTurnedOnTitle => 'Investování zapnuto';

  @override
  String get ledgerSetupBodyPlain =>
      'Tvůj Ledger může držet i tvé účty Investování a Predikcí. Jednou to potvrď na zařízení. Poté každá investice a predikce vyžaduje tvé schválení na Ledgeru.';

  @override
  String get ledgerSetupStepCheck => 'Zkontrolovat tento Ledger';

  @override
  String get ledgerSetupStepConfirm => 'Potvrdit na Ledgeru';

  @override
  String get ledgerEnableInvestingBodyPlain =>
      'Jednou potvrď na Ledgeru a uvidíš tady Investování a Predikce. Každá akce stále vyžaduje tvé schválení na zařízení.';

  @override
  String get ledgerTurnOnInvestingFirst =>
      'Nejdřív pro tento Ledger zapni investování.';

  @override
  String get ledgerTransferSubtitlePlain =>
      'Přesouvej peníze mezi hotovostí a investičním zůstatkem.';

  @override
  String get ledgerTransferToInvesting => 'Na investiční zůstatek';

  @override
  String get ledgerTransferToCash => 'Do hotovosti';

  @override
  String get ledgerHlCash => 'Hotovost';

  @override
  String get ledgerHlInvestingBalance => 'Investiční zůstatek';

  @override
  String get ledgerActivityMergedShares => 'Sloučené podíly';

  @override
  String get ledgerActivitySplitShares => 'Rozdělené podíly';

  @override
  String get ledgerFeeFree => 'Zdarma';

  @override
  String get ledgerFeeRelayerNote =>
      'Síťový poplatek Polygonu platí relayer Kute. Z této částky se nic nestrhává.';

  @override
  String get ledgerHowThisWorks => 'Jak to funguje';

  @override
  String get ledgerFundIntroLine =>
      'Na Ledgeru schválíš dvakrát. Prostředky jsou k dispozici po potvrzení sítí, obvykle do hodiny.';

  @override
  String get ledgerPmFundIntroLine =>
      'Na Ledgeru teď schválíš dvakrát a ještě jednou, až bitcoin dorazí.';

  @override
  String get ledgerWithdrawIntroLine =>
      'Na Ledgeru potvrdíš adresu pro příjem a výběr. Bitcoin dorazí po potvrzení sítí.';

  @override
  String get ledgerWithdrawExplainSteps =>
      'Na Ledgeru potvrď svou Bitcoin adresu pro příjem a výběr. Přesun peněz z investičního zůstatku může vyžadovat ještě jedno potvrzení.';

  @override
  String get ledgerFundArrivalPlain =>
      'Bitcoin dorazí na Ledger po potvrzení sítí.';

  @override
  String get ledgerFundExplainCashSeparate =>
      'Peníze dorazí jako hotovost na tvůj účet Investování. Přesun na investiční zůstatek je samostatný krok.';

  @override
  String get ledgerArrivesAfterNetwork => 'Dorazí po potvrzení sítí.';

  @override
  String get ledgerSubmitPendingPlain => 'Odesláno. Ještě to potvrzujeme.';

  @override
  String get ledgerFundReviewProvider => 'Poskytovatel';

  @override
  String get ledgerPmFundGasTitlePlain => 'Síťové poplatky jsou hrazené';

  @override
  String get ledgerPmFundGasBodyPlain =>
      'Síťový poplatek za tento krok platí Kute. Poplatek za převod je uveden v nabídce, než schválíš.';

  @override
  String get ledgerPmFundSheetGasPlain =>
      'Síťový poplatek za tento krok platí Kute.';

  @override
  String get ledgerPmWithdrawArrivalBodyPlain =>
      'Bitcoin dorazí po potvrzení sítí. Může to trvat až hodinu.';

  @override
  String get ledgerWithdrawSentPlain => 'Odesláno. Dorazí po potvrzení sítí.';

  @override
  String ledgerFailureCodeDetail(String code) {
    return 'Kód Ledgeru $code';
  }

  @override
  String get ledgerAdvancedTitle => 'Pokročilé';

  @override
  String get ledgerActivityEmpty => 'Zatím žádná aktivita';

  @override
  String get ledgerSetupStepSave => 'Uložit účet';

  @override
  String get ledgerSetupCompareAddress =>
      'Porovnej tuto adresu s adresou na displeji Ledgeru. Schval na zařízení jen tehdy, když se shodují.';

  @override
  String get ledgerSetupWhyBothApps =>
      'Kontroly v aplikaci Bitcoin před a po potvrzují, že oba účty drží stejný Ledger a stejná passphrase.';

  @override
  String get ledgerFundBalanceLabel => 'Zůstatek';

  @override
  String get ledgerPositionsTitle => 'Pozice';

  @override
  String get ledgerInvestingEmpty => 'Zatím žádné investice';

  @override
  String get ledgerSideBuy => 'Koupit';

  @override
  String get ledgerSideSell => 'Prodat';

  @override
  String ledgerOrderSummary(String side, String size, String price) {
    return '$side $size za $price';
  }

  @override
  String get ledgerClaimCta => 'Připoj Ledger a vyzvedni';

  @override
  String get ledgerSellCta => 'Připoj Ledger a prodej';

  @override
  String get ledgerPmLegacyReadOnly =>
      'Tento účet Predikcí zatím Kute nepodporuje. Můžeš ho tu vidět, ale nemůžeš s ním nic dělat.';

  @override
  String get ledgerPmClaimable => 'Připraveno k vyzvednutí';

  @override
  String get polyAwaitingResult => 'Skončeno · Výsledek za pár minut';

  @override
  String get polyAwaitingWon => 'Výhra';

  @override
  String get polyAwaitingLost => 'Skončeno · Prohra';

  @override
  String get polyAwaitingResultSoon => 'Skončeno · Čeká se na výsledek';

  @override
  String get polyAwaitingWonSoon => 'Výhra';

  @override
  String polyAwaitingResultInMinutes(int minutes) {
    return 'Skončeno · Výsledek asi za $minutes min';
  }

  @override
  String polyAwaitingResultInHours(int hours) {
    return 'Skončeno · Výsledek asi za $hours h';
  }

  @override
  String get polyAwaitingResultUnderMinute =>
      'Skončeno · Výsledek za méně než minutu';

  @override
  String polyAwaitingWonInMinutes(int minutes) {
    return 'Výhra · K vyzvednutí asi za $minutes min';
  }

  @override
  String polyAwaitingWonInHours(int hours) {
    return 'Výhra · K vyzvednutí asi za $hours h';
  }

  @override
  String get polyAwaitingWonUnderMinute =>
      'Výhra · K vyzvednutí za méně než minutu';

  @override
  String get ledgerSetupTitle => 'Investuj se svým Ledgerem';

  @override
  String get ledgerSetupTryAgainCta => 'Zkusit znovu';

  @override
  String get ledgerSetupBitcoinOnlyCta => 'Ponechat jen Bitcoin';

  @override
  String get ledgerSetupStepConnecting => 'Připojování k Ledgeru';

  @override
  String get ledgerSetupStepOpenBitcoinApp =>
      'Otevři na Ledgeru aplikaci Bitcoin';

  @override
  String get ledgerSetupStepCheckingAccount => 'Kontrola účtu';

  @override
  String get ledgerSetupStepOpenEthereumApp =>
      'Otevři na Ledgeru aplikaci Ethereum';

  @override
  String get ledgerSetupStepApproveAddress =>
      'Zkontroluj adresu na Ledgeru a schval';

  @override
  String get ledgerSetupStepSaving => 'Ukládání';

  @override
  String get ledgerAppAuthReason =>
      'Potvrď, že jsi to ty, a schval pomocí Ledgeru';

  @override
  String get ledgerApprovalConnectTitle => 'Připoj svůj Ledger';

  @override
  String get ledgerApprovalConnectBody =>
      'Vyber, jak se Ledger připojí k tomuto telefonu.';

  @override
  String get ledgerApprovalBluetooth => 'Bluetooth';

  @override
  String get ledgerApprovalUsb => 'USB kabel';

  @override
  String get ledgerApprovalScanningTitle => 'Hledá se tvůj Ledger';

  @override
  String get ledgerApprovalScanningBody =>
      'Zapni Ledger, odemkni ho a drž ho blízko telefonu.';

  @override
  String get ledgerApprovalNoDevices => 'Zatím nenalezen žádný Ledger';

  @override
  String get ledgerApprovalScanAgain => 'Hledat znovu';

  @override
  String get ledgerApprovalConnectingTitle => 'Připojování';

  @override
  String get ledgerApprovalConnectingBody => 'Nech Ledger odemčený a poblíž.';

  @override
  String get ledgerUnlockStep => 'Odemkni svůj Ledger';

  @override
  String get ledgerUnlockStepBody =>
      'Zadej PIN na Ledgeru a klepni na Zkusit znovu.';

  @override
  String get ledgerOpenAppStep => 'Otevři na Ledgeru aplikaci Ethereum';

  @override
  String get ledgerOpenAppStepBody =>
      'Pokud se Ledger zeptá na otevření aplikace, potvrď to.';

  @override
  String get ledgerOpenAppRetryBody =>
      'Otevři na Ledgeru aplikaci Ethereum a klepni na Zkusit znovu.';

  @override
  String get ledgerInstallAppStep =>
      'Nainstaluj na Ledger aplikaci Ethereum přes Ledger Live';

  @override
  String get ledgerUpdateAppStep =>
      'Aktualizuj na Ledgeru aplikaci Ethereum přes Ledger Live';

  @override
  String get ledgerAppStoreRetryBody =>
      'Až bude hotovo, klepni na Zkusit znovu.';

  @override
  String get ledgerCheckingAccountStep => 'Kontrola účtu';

  @override
  String get ledgerCheckingAccountBody =>
      'Ověřujeme, že tento Ledger odpovídá tomuto účtu.';

  @override
  String get ledgerReviewTitle => 'Kontrola';

  @override
  String get ledgerReviewBody =>
      'Zkontroluj údaje. Dokud neschválíš na Ledgeru, nic se nestane.';

  @override
  String get ledgerReadableNote =>
      'Tvůj Ledger ukazuje tyto údaje. Než schválíš, zkontroluj, že se shodují.';

  @override
  String get ledgerOpaqueNote =>
      'Tvůj Ledger ukazuje kód, ne údaje. Než schválíš, zkontroluj údaje tady.';

  @override
  String get ledgerApproveStep => 'Schválit na Ledgeru';

  @override
  String get ledgerApproveStepBody =>
      'Zkontroluj žádost na Ledgeru a schval ji tam.';

  @override
  String get ledgerSubmittingStep => 'Odesílání';

  @override
  String get ledgerSubmittingBody => 'Ledger schválil. Žádost se teď odesílá.';

  @override
  String get ledgerPendingStatus => 'Odesláno. Čeká se na potvrzení.';

  @override
  String get ledgerPendingBody =>
      'Můžeš to zavřít. Dál to kontrolujeme a nikdy to neodešleme dvakrát.';

  @override
  String get ledgerCheckStatus => 'Zkontrolovat stav';

  @override
  String get ledgerApprovalFailedTitle => 'Nedokončeno';

  @override
  String get ledgerApproveAgain => 'Schválit znovu';

  @override
  String get ledgerApprovalClose => 'Zavřít';

  @override
  String get ledgerRejectedAfterSignature =>
      'Na Ledgeru byla žádost odmítnuta. Než to zkusíš znovu, zkontroluj aktivitu.';

  @override
  String get ledgerDisconnectedAfterSignature =>
      'Ledger se po schválení odpojil. Než to zkusíš znovu, zkontroluj aktivitu.';

  @override
  String get ledgerErrorCheckActivity =>
      'Po schválení na Ledgeru se něco pokazilo. Než to zkusíš znovu, zkontroluj aktivitu.';

  @override
  String get ledgerErrorAppAuthDeclined =>
      'Pro pokračování potvrď, že jsi to ty.';

  @override
  String get ledgerErrorActionBlocked =>
      'Tato akce zatím není pro účty Ledger dostupná.';

  @override
  String get ledgerErrorGeoBlocked =>
      'Investování je omezeno v regionu, ve kterém se zdá být tvé internetové připojení. Pokud tam nejsi, zkontroluj nastavení VPN.';

  @override
  String get ledgerErrorTradingDisabled =>
      'Investování je dočasně nedostupné. Zkus to později.';

  @override
  String get ledgerErrorAccountUnsupported =>
      'Tento účet predikcí zatím Kute nepodporuje.';

  @override
  String get ledgerErrorDetailsChanged =>
      'Údaje se změnily. Před schválením je znovu zkontroluj.';

  @override
  String get ledgerErrorNonceRejected =>
      'Žádost vypršela dřív, než byla přijata. Pro nový pokus schval znovu.';

  @override
  String get ledgerErrorVenueRejected =>
      'Žádost nebyla přijata. Na tvém účtu se nic nezměnilo.';

  @override
  String get ledgerPriceUnavailable => 'Cena nedostupná';

  @override
  String ledgerAvailableAmount(String amount) {
    return 'K dispozici: $amount';
  }

  @override
  String get ledgerSummaryAction => 'Akce';

  @override
  String get ledgerSummaryAmount => 'Částka';

  @override
  String get ledgerSummaryMarket => 'Trh';

  @override
  String get ledgerSummaryOutcome => 'Výsledek';

  @override
  String get ledgerSummaryShares => 'Podíly';

  @override
  String get ledgerSummaryMinProceeds => 'Dostaneš nejméně';

  @override
  String get ledgerSummaryDestination => 'Cíl';

  @override
  String get ledgerSummaryFrom => 'Z';

  @override
  String get ledgerSummaryTo => 'Na';

  @override
  String get ledgerSummarySide => 'Strana';

  @override
  String get ledgerSummarySize => 'Velikost';

  @override
  String get ledgerSummaryLeverage => 'Páka';

  @override
  String get ledgerSummaryPriceType => 'Cena';

  @override
  String get ledgerSummaryLimitPrice => 'Nejhorší cena';

  @override
  String get ledgerSummaryFeeRate => 'Sazba poplatku';

  @override
  String get ledgerSummaryBuilder => 'Příjemce poplatku';

  @override
  String get ledgerSellSlippageNote =>
      'Prodá se hned za nejlepší dostupnou cenu, nejvýš o 5 % pod aktuální nabídkou.';

  @override
  String get ledgerSellTooSmall => 'Tato částka je na prodej příliš malá.';

  @override
  String get ledgerSold => 'Prodáno';

  @override
  String get ledgerClaimTitle => 'Vyzvednout výhru';

  @override
  String get ledgerClaimSubtitle => 'Každé vyzvednutí se schvaluje na Ledgeru.';

  @override
  String get ledgerClaimOneAtATime => 'Vyzvednutí se schvalují po jednom trhu.';

  @override
  String get ledgerClaimNotReady =>
      'Tento výsledek ještě není konečný. Zkus to později.';

  @override
  String get ledgerClaimRowSubmitted => 'Odesláno';

  @override
  String get ledgerClaimRowPending => 'Čeká';

  @override
  String get ledgerClaimSubmitted =>
      'Vyzvednutí odesláno. Prostředky dorazí po potvrzení sítí.';

  @override
  String get ledgerWithdrawTitle => 'Vybrat do Bitcoinu';

  @override
  String get ledgerWithdrawSubtitle =>
      'Pošle hotovost z predikcí na tvůj Bitcoin účet v Ledgeru.';

  @override
  String get ledgerWithdrawDestination => 'Tvůj Bitcoin účet v Ledgeru';

  @override
  String get ledgerWithdrawCta => 'Připoj Ledger a vyber';

  @override
  String get ledgerWithdrawUnwrapFirst =>
      'Nejdřív tyto prostředky zpřístupni pro výběr. Je to samostatné schválení na Ledgeru.';

  @override
  String get ledgerWithdrawUnwrapCta => 'Zpřístupnit k výběru';

  @override
  String get ledgerWithdrawNotEnough =>
      'Na tomto účtu není na tuto částku dost hotovosti.';

  @override
  String get ledgerUnwrapSummary => 'Zpřístupnit k výběru';

  @override
  String get ledgerUnwrapDone => 'Prostředky jsou připravené k výběru';

  @override
  String get ledgerTransferTitle => 'Přesunout prostředky';

  @override
  String get ledgerMoveCta => 'Připoj Ledger a přesuň';

  @override
  String get ledgerTransferDone => 'Prostředky přesunuty';

  @override
  String get ledgerOpaqueActionsUnavailable =>
      'Investování s Ledgerem zatím není dostupné. Ledger by místo údajů ukazoval kód, proto to zatím necháváme vypnuté.';

  @override
  String get depositToTrade => 'Vlož a investuj';

  @override
  String get depositToPredict => 'Vlož a predikuj';

  @override
  String slipDepositIncoming(String amount) {
    return 'Vklad je na cestě · $amount';
  }

  @override
  String get slipDepositIncomingNote =>
      'Tvoje peníze jsou na cestě. Tlačítko se odemkne, až dorazí.';

  @override
  String get slipOtherOrderPlacingNote =>
      'Tvůj druhý příkaz se ještě zadává. Tento můžeš zadat, až bude hotový.';

  @override
  String get betOtherPredictionPlacingNote =>
      'Tvoje druhá predikce se ještě zadává. Tuto můžeš zadat, až bude hotová.';

  @override
  String get slipDepositAddMore => 'Přidat další';

  @override
  String get slipDepositFailedNote =>
      'Tvůj vklad neprošel. Můžeš vložit znovu.';

  @override
  String get ledgerOrderStepsNote =>
      'Ledger může žádat až tři schválení: jednorázové schválení poplatku, páku a pokyn.';

  @override
  String get ledgerOrderMarketPrice => 'Trh';

  @override
  String get ledgerOrderTooSmall =>
      'Tato částka je pod minimální velikostí pokynu.';

  @override
  String get ledgerOrderFilled => 'Vyplněno';

  @override
  String get ledgerOrderPlaced => 'Pokyn zadán';

  @override
  String get ledgerOrderCancelled => 'Pokyn zrušen';

  @override
  String get ledgerCancelOrderSummary => 'Zrušit pokyn';

  @override
  String get ledgerCancelOrderCta => 'Připoj Ledger a zruš';

  @override
  String get ledgerVerifyAddressTitle => 'Zkontroluj adresu na Ledgeru';

  @override
  String ledgerVerifyAddressSubtitle(String name) {
    return 'Tvůj bitcoin půjde na tuto adresu v $name. Schval na Ledgeru jen tehdy, když ukazuje stejnou adresu.';
  }

  @override
  String get ledgerVerifyAddressLabel => 'Adresa doručení';

  @override
  String get ledgerVerifyAddressButton => 'Ověřit na Ledgeru';

  @override
  String get ledgerVerifyAddressWaiting =>
      'Zkontroluj Ledger. Schval jen tehdy, když adresa souhlasí.';

  @override
  String get ledgerVerifyAddressMismatch =>
      'Adresa na Ledgeru nesouhlasí. Nic nebylo koupeno.';

  @override
  String get ledgerVerifyAddressUnavailable =>
      'Tento účet Ledger nemůže zobrazit svou adresu. Nic nebylo koupeno.';

  @override
  String get ledgerCashAppAddressNotVerified =>
      'Pro nákup přes Cash App potvrď adresu na Ledgeru.';

  @override
  String get routeUnavailableNothingSent =>
      'Tento převod teď není dostupný. Nic nebylo odesláno.';

  @override
  String routeAmountTooSmall(String minimum) {
    return 'Minimum pro tento převod je $minimum.';
  }

  @override
  String routeAmountTooLarge(String maximum) {
    return 'Maximum pro tento převod je $maximum.';
  }

  @override
  String get routeAmountTooSmallGeneric =>
      'Tato částka je pod minimem pro tento převod.';

  @override
  String get routeAmountTooLargeGeneric =>
      'Tato částka je nad maximem pro tento převod.';

  @override
  String get routeAmountLiquidity =>
      'Tato částka je víc, než trasa teď zvládne. Zkus menší částku.';

  @override
  String get settlementExpiredNothingSent =>
      'Tato cena vypršela dřív, než se cokoli odeslalo. Z tvého účtu nic neodešlo.';

  @override
  String get settlementLedgerExpiredDuringApproval =>
      'Cena vypršela během schvalování na Ledgeru. Nic nebylo odesláno. Zkontroluj novou cenu a schval znovu.';

  @override
  String get settlementRegistering => 'Odesláno. Převod se registruje.';

  @override
  String get settlementFundingUnknownBody =>
      'Nemohli jsme potvrdit, zda převod odešel. Kontrolujeme to a znovu ho neodešleme.';

  @override
  String get withdrawalStillSettlingBody =>
      'Tvůj výběr byl odeslán a ještě se vypořádává. Sledujeme ho a znovu ho neodešleme.';

  @override
  String get withdrawalEarlierStillSettlingBody =>
      'Dřívější výběr se ještě vypořádává, takže se nic nového neodeslalo. Zkus to znovu, až bude hotový.';

  @override
  String get settlementBlockedPending =>
      'Předchozí převod na této trase se ještě kontroluje. Zkus to znovu, až bude vyřešený.';

  @override
  String get settlementQuoteChangedConfirmAgain =>
      'Cena se změnila dřív, než se cokoli odeslalo. Z tvého účtu nic neodešlo. Pro pokračování potvrď znovu.';

  @override
  String get ledgerFundInvestingTitle => 'Přidat Bitcoin do Investování';

  @override
  String get ledgerFundInvestingSubtitle => 'Z tvého Ledgeru';

  @override
  String ledgerFundExplainConfirmations(int count) {
    return 'Ledger tě požádá o potvrzení ${count}krát: nejdřív adresu pro vrácení, pak Bitcoin transakci.';
  }

  @override
  String get ledgerFundExplainUnavailable =>
      'Prostředky nelze použít, dokud síť Bitcoin transakci nepotvrdí. Může to trvat hodinu i déle.';

  @override
  String get ledgerFundAmountLabel => 'Částka k odeslání';

  @override
  String get ledgerFundConnectCta => 'Připoj Ledger a investuj';

  @override
  String get ledgerFundApproveCta => 'Schválit na Ledgeru';

  @override
  String get ledgerFundStepConnect => 'Připoj Ledger a otevři aplikaci Bitcoin';

  @override
  String get ledgerFundStepConfirmRefund =>
      'Zkontroluj adresu pro vrácení na Ledgeru a schval ji';

  @override
  String get ledgerFundStepQuote => 'Získává se cena';

  @override
  String get ledgerFundStepPrepare => 'Připravuje se transakce';

  @override
  String get ledgerFundStepSign =>
      'Zkontroluj částku a adresu na Ledgeru a schval';

  @override
  String get ledgerFundStepBroadcast => 'Odesílá se do sítě Bitcoin';

  @override
  String get ledgerFundReviewRefund => 'Adresa pro vrácení';

  @override
  String get ledgerFundReviewExpires => 'Cena platí';

  @override
  String ledgerFundReviewSecondsLeft(int seconds) {
    return '$seconds s';
  }

  @override
  String get ledgerFundReviewDeviceNote =>
      'Než schválíš, zkontroluj, že adresa a částka na Ledgeru odpovídají této obrazovce.';

  @override
  String get ledgerFundSentMessage => 'Bitcoin odeslán';

  @override
  String get ledgerFundSentDetail => 'Čeká se na potvrzení.';

  @override
  String get ledgerFundInvalidAmount => 'Zadej platnou částku.';

  @override
  String get ledgerFundGenericError =>
      'Něco se pokazilo. Nic nebylo odesláno. Zkus to znovu.';

  @override
  String get ledgerFundQuoteFailed =>
      'Nepodařilo se získat cenu. Nic nebylo odesláno. Zkus to znovu.';

  @override
  String get ledgerFundBuildFailed =>
      'Tuto transakci se nepodařilo připravit. Nic nebylo odesláno.';

  @override
  String get ledgerFundSignedTxMismatch =>
      'Podepsaná transakce neodpovídá zkontrolovaným údajům. Nic nebylo odesláno.';

  @override
  String get ledgerFundAddressMismatch =>
      'Adresa na Ledgeru neodpovídá tomuto účtu. Nic nebylo odesláno.';

  @override
  String get ledgerFundFingerprintMissing =>
      'Než s tímto Ledgerem přesuneš prostředky, importuj ho znovu.';

  @override
  String get ledgerFundRouteUnavailable =>
      'Tento převod teď není dostupný. Nic nebylo odesláno.';

  @override
  String get ledgerFundOutcomeUnknown =>
      'Nemohli jsme potvrdit, zda se to odeslalo. Než to zkusíš znovu, zkontroluj svůj účet Ledger.';

  @override
  String get ledgerWithdrawInvestingTitle => 'Vybrat na Ledger Bitcoin';

  @override
  String get ledgerWithdrawNotAvailableYet =>
      'Výběry na Ledger zatím nejsou dostupné.';

  @override
  String get ledgerWithdrawAmountLabel => 'Částka k výběru';

  @override
  String get ledgerWithdrawBalanceUnavailable =>
      'Zůstatek se nepodařilo načíst.';

  @override
  String get ledgerWithdrawExceedsAvailable =>
      'To je víc, než máš k dispozici.';

  @override
  String get ledgerWithdrawConnectCta => 'Připoj Ledger a vyber';

  @override
  String get ledgerWithdrawStepConfirmRecipient =>
      'Zkontroluj adresu pro příjem na Ledgeru a schval ji';

  @override
  String get ledgerWithdrawStepSend => 'Schval převod na Ledgeru';

  @override
  String get ledgerWithdrawReviewSend => 'Vybíráš';

  @override
  String get ledgerWithdrawReviewReceive => 'Dostaneš přibližně';

  @override
  String get ledgerWithdrawReviewTo => 'Na tvůj Ledger';

  @override
  String get ledgerWithdrawSentMessage => 'Výběr odeslán';

  @override
  String get ledgerPmFundExplainerTitle => 'Přidat bitcoin do Predikcí';

  @override
  String get ledgerPmFundExplainerSubtitle =>
      'Než začneš, takto to s Ledgerem funguje.';

  @override
  String ledgerPmFundApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count schválení na Ledgeru',
      few: '$count schválení na Ledgeru',
      one: '1 schválení na Ledgeru',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmFundApprovalsBody =>
      'Nejdřív schválíš bitcoinovou transakci. Až dorazí, schválíš ještě jednou zpřístupnění prostředků.';

  @override
  String get ledgerPmFundConfirmationsTitle => 'Bitcoin potřebuje potvrzení';

  @override
  String get ledgerPmFundConfirmationsBody =>
      'Tvůj bitcoin dorazí po potvrzení sítí. Obvykle to trvá 10 až 60 minut.';

  @override
  String get ledgerPmFundUnavailableTitle =>
      'Prostředky nejsou použitelné hned';

  @override
  String get ledgerPmFundUnavailableBody =>
      'Dokud je na Ledgeru nezpřístupníš, nelze prostředky použít na predikce.';

  @override
  String get ledgerPmDeployConfirmLabel => 'Vytvořit můj účet predikcí';

  @override
  String get ledgerPmDeployConfirmBody =>
      'Tento Ledger zatím nemá účet predikcí. Kute vytvoří účet propojený s tvým Ledgerem. Není potřeba žádné schválení ani poplatek.';

  @override
  String get ledgerPmDeployConfirmHint =>
      'Pro pokračování zaškrtni políčko výše.';

  @override
  String get ledgerPmExplainerContinue => 'Pokračovat';

  @override
  String get ledgerPmWithdrawExplainerTitle => 'Vybrat na Ledger';

  @override
  String get ledgerPmWithdrawExplainerSubtitle =>
      'Tvá dostupná hotovost se převede na bitcoin a pošle na adresu Ledgeru, kterou potvrdíš na zařízení.';

  @override
  String get ledgerPmWithdrawUnavailable =>
      'Výběry na Ledger zatím nejsou dostupné.';

  @override
  String get ledgerPmWithdrawPositionsTitle => 'Otevřené predikce zůstávají';

  @override
  String get ledgerPmWithdrawPositionsBody =>
      'Vybrat lze jen dostupnou hotovost. Chceš-li zahrnout predikci, nejdřív ji prodej nebo vyzvedni.';

  @override
  String ledgerPmWithdrawPositionsOpenBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Máš $count otevřených predikcí. Nelze je vybrat. Nejdřív je prodej nebo vyzvedni.',
      few:
          'Máš $count otevřené predikce. Nelze je vybrat. Nejdřív je prodej nebo vyzvedni.',
      one:
          'Máš 1 otevřenou predikci. Nelze ji vybrat. Nejdřív ji prodej nebo vyzvedni.',
    );
    return '$_temp0';
  }

  @override
  String ledgerPmWithdrawApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count schválení na Ledgeru',
      few: '$count schválení na Ledgeru',
      one: '1 schválení na Ledgeru',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmWithdrawApprovalsBody =>
      'Pokud je část hotovosti využitá pro predikce, nejdřív schválíš její uvolnění. Pak schválíš převod.';

  @override
  String get ledgerPmWithdrawOpaqueTitle => 'Tvůj Ledger ukazuje kód';

  @override
  String get ledgerPmWithdrawArrivalTitle => 'Dorazí po potvrzeních';

  @override
  String get ledgerPmFundSentHeadline => 'Bitcoin odeslán';

  @override
  String get ledgerPmFundSentDetail => 'Čeká se na potvrzení.';

  @override
  String get ledgerPmFundsAvailableHeadline => 'Převod odeslán';

  @override
  String get ledgerPmFundsAvailableDetail =>
      'Prostředky budou k dispozici po potvrzení sítí.';

  @override
  String get ledgerPmWithdrawSentHeadline => 'Výběr odeslán';

  @override
  String get ledgerPmWithdrawSentDetail =>
      'Dorazí po potvrzení od Orchestra a sítě.';

  @override
  String get ledgerPmFundSheetConfirmations =>
      'Ledger tě teď požádá o dvě schválení: adresu pro vrácení a pak bitcoinovou transakci. Až bitcoin dorazí, schválíš ještě jednou zpřístupnění prostředků.';

  @override
  String get ledgerPmFundSheetUnavailable =>
      'Prostředky nelze použít na predikce, dokud se bitcoin nepotvrdí a ty je nezpřístupníš.';

  @override
  String get ledgerPmFundSheetDeploy =>
      'Nejdřív se vytvoří tvůj účet predikcí. Není potřeba žádné schválení ani poplatek.';

  @override
  String get ledgerPmFundConnectCta => 'Připoj Ledger a pokračuj';

  @override
  String get ledgerPmFundStepPlan => 'Kontroluje se tvůj účet predikcí';

  @override
  String get ledgerPmFundStepQuote =>
      'Zkontroluj adresu pro vrácení na Ledgeru a schval ji. Pak získáme cenu.';

  @override
  String get ledgerPmFundReviewAccount => 'Účet predikcí';

  @override
  String get ledgerPmFundReviewNextStep =>
      'Až bitcoin dorazí, zpřístupni prostředky v Predikcích dalším schválením na Ledgeru.';

  @override
  String get ledgerPmFundErrorAccountUnsupported =>
      'Tento účet predikcí nemůže přijímat prostředky z tvého Ledgeru. Nic nebylo odesláno.';

  @override
  String get ledgerPmFundErrorDeployNotConfirmed =>
      'Nejdřív potvrď vytvoření účtu predikcí. Nic nebylo odesláno.';

  @override
  String get ledgerPmFundErrorAccountPending =>
      'Tvůj účet predikcí se ještě vytváří. Zkus to za minutu. Nic nebylo odesláno.';

  @override
  String get ledgerPmFundErrorAddressNotOwned =>
      'Některá adresa neodpovídala tomuto Ledgeru. Nic nebylo odesláno.';

  @override
  String get ledgerPmFundErrorBalanceUnknown =>
      'Nepodařilo se načíst tvůj účet predikcí. Nic nebylo odesláno. Zkus to znovu.';

  @override
  String get ledgerPmMakeAvailableCta => 'Zpřístupnit prostředky';

  @override
  String get ledgerPmMakeAvailableTitle => 'Zpřístupnit prostředky';

  @override
  String get ledgerPmMakeAvailableSubtitle =>
      'Použij dorazivší prostředky na predikce';

  @override
  String get ledgerPmMakeAvailableTabNote =>
      'Některé prostředky dorazily, ale zatím je nelze použít na predikce.';

  @override
  String get ledgerPmMakeAvailableBody =>
      'Tvůj bitcoin dorazil na účet predikcí. Ještě jeden krok ho převede na hotovost, kterou predikce používají.';

  @override
  String get ledgerPmMakeAvailableApproval =>
      'Ledger tě požádá o jedno schválení. Ukazuje kód, ne údaje, takže nejdřív zkontroluj částku tady.';

  @override
  String get ledgerPmMakeAvailableAmountLabel => 'Částka ke zpřístupnění';

  @override
  String get ledgerPmMakeAvailableNothing =>
      'Žádné dorazivší prostředky nečekají na zpřístupnění.';

  @override
  String get ledgerPmMakeAvailablePending =>
      'Tento převod ještě kontrolujeme. Nemusíš ho schvalovat znovu.';

  @override
  String get settlementOpenLedgerAccount => 'Otevřít účet Ledger';

  @override
  String get routePausedBody =>
      'Tato akce je zatím pozastavená. Tvé zůstatky a čekající převody nejsou dotčeny.';

  @override
  String get stepUpBiometricUnavailable =>
      'Face ID teď není k dispozici. Pro pokračování zadej PIN Kute.';

  @override
  String get stepUpBiometricUnavailableAndroid =>
      'Otisk prstu teď není k dispozici. Pro pokračování zadej PIN Kute.';

  @override
  String get stepUpBiometricChanged =>
      'Face ID se v tomto telefonu změnilo. Pro pokračování zadej PIN Kute.';

  @override
  String get stepUpDetailsChanged =>
      'Částka, cena nebo cíl se po potvrzení změnily. Zkontroluj údaje a potvrď znovu.';

  @override
  String get stepUpReviewAgain => 'Zkontrolovat znovu';

  @override
  String stepUpReasonSend(String amount) {
    return 'Potvrď odeslání $amount';
  }

  @override
  String stepUpReasonBet(String amount) {
    return 'Potvrď predikci $amount';
  }

  @override
  String get stepUpReasonSell => 'Potvrď prodej pozice';

  @override
  String stepUpReasonOrder(String market) {
    return 'Potvrď pokyn na $market';
  }

  @override
  String stepUpReasonDeposit(String amount) {
    return 'Potvrď vklad $amount';
  }

  @override
  String stepUpReasonWithdraw(String amount) {
    return 'Potvrď výběr $amount';
  }

  @override
  String get stepUpReasonRevealSeed => 'Zobrazit obnovovací frázi';

  @override
  String stepUpReasonSwitchWallet(String name) {
    return 'Přepnout na $name';
  }

  @override
  String get stepUpReasonRemoveWallet => 'Odebrat tuto peněženku';

  @override
  String get stepUpReasonBiometrics => 'Změnit biometrické odemknutí';

  @override
  String get removeWalletNotBackedUpTitle => 'Tato peněženka není zálohovaná';

  @override
  String get removeWalletNotBackedUpBody =>
      'Pokud ji odebereš bez svých 12 slov, nezískáš ji zpět.';

  @override
  String get removeWalletBackUpFirst => 'Nejdřív zálohovat';

  @override
  String get removeWalletAnyway => 'Přesto odebrat';

  @override
  String get pendingIntentExpired =>
      'Tvůj pokyn ve frontě vypršel. Pro zadání ho potvrď znovu.';

  @override
  String stepUpReasonBuilderOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Potvrď $count pokynů portfolia',
      few: 'Potvrď $count pokyny portfolia',
      one: 'Potvrď pokyn portfolia',
    );
    return '$_temp0';
  }

  @override
  String get builderLegApprovalExpired =>
      'Tvé schválení vypršelo. Zadej tento pokyn znovu.';

  @override
  String get stepUpApprovalExpired =>
      'Tvé schválení vypršelo. Pro pokračování potvrď znovu.';

  @override
  String get feeUiEstimatedFee => 'Odhadovaný poplatek';

  @override
  String get feeUiYouReceiveAtLeast => 'Dostaneš nejméně';

  @override
  String get feeUiShownBeforeYouConfirm => 'Zobrazí se před potvrzením';

  @override
  String get feeUiIncludedInTheAmountYouReceive =>
      'Zahrnuto v částce, kterou dostaneš';

  @override
  String get feeUiEstimateExactFeesShownBeforeYouConfirm =>
      'Odhad. Přesné poplatky se zobrazí před potvrzením.';

  @override
  String get feeUiTakenFromTheAmountYouSend =>
      'Strhává se z částky, kterou posíláš.';

  @override
  String feeUiKuteFeeWithRate(String rate) {
    return 'Poplatek Kute ($rate)';
  }

  @override
  String feeUiFriendDiscountIncluded(String discount) {
    return 'Zahrnuje tvou slevu $discount od kamaráda.';
  }

  @override
  String get feeUiUnavailable => 'Nedostupné';

  @override
  String get feeUiEnterAnAmount => 'Zadej částku';

  @override
  String get feeUiCalculating => 'Počítá se…';

  @override
  String get feeUiUnavailableRetry => 'Nedostupné · Zkusit znovu';

  @override
  String get feeUiTotalUnavailable => 'Celkem nedostupné';

  @override
  String get feeUiExchangeFeeEstimate => 'Odhad poplatku za směnu';

  @override
  String get feeUiKuteFee => 'Poplatek Kute';

  @override
  String get feeUiPolymarketFee => 'Poplatek Polymarket';

  @override
  String get feeUiEstimatedProceedsAfterFees =>
      'Odhadovaný výnos po poplatcích';

  @override
  String get feeUiConversionFeeEstimate => 'Odhad poplatku za převod';

  @override
  String get feeUiBridgeWithdrawalFee => 'Poplatek za výběr přes most';

  @override
  String get feeUiNetworkFee => 'Síťový poplatek';

  @override
  String get feeUiBitcoinNetworkFee => 'Poplatek sítě Bitcoin';

  @override
  String get feeUiShownOnLedgerBeforeSigning =>
      'Zobrazí se na Ledgeru před podpisem';

  @override
  String get feeUiCoveredByRelayer => 'Hradí relayer';

  @override
  String get feeUiPaidFee => 'Zaplacený poplatek';

  @override
  String get feeUiFeeRebate => 'Vrácení poplatku';

  @override
  String get feeUiPaidTradingFee => 'Zaplacený obchodní poplatek';

  @override
  String get feeUiNotReportedInActivity => 'Není uvedeno v aktivitě';

  @override
  String get feeUiProviderQuote => 'Nabídka poskytovatele';

  @override
  String get feeUiEntryHistoryUnavailable => 'Historie vstupu nedostupná';

  @override
  String get feeUiEntryCapitalUnavailable => 'Vstupní kapitál nedostupný';

  @override
  String get feeUiAvailableAfterSelling => 'K dispozici po prodeji';

  @override
  String get feeUiVsHoldingBitcoin => 'oproti držení Bitcoinu';

  @override
  String get feeUiPositionVsHoldingBitcoin => 'Pozice oproti držení Bitcoinu';

  @override
  String get feeUiEstimatedDailyBitcoinPricesBeforeFees =>
      'Odhad · denní ceny Bitcoinu · před poplatky';

  @override
  String get feeUiCurrentPositionDailyEntryBitcoinPricesBeforeFees =>
      'Aktuální pozice · denní vstupní ceny Bitcoinu · před poplatky';

  @override
  String get feeUiAheadOfHoldingBitcoin => 'Lepší než držení Bitcoinu.';

  @override
  String get feeUiBehindHoldingBitcoin => 'Horší než držení Bitcoinu.';

  @override
  String get feeUiIncludedInTheConversionNetworkFeesAndExchangeRateSpreadMayAlsoApply =>
      'Zahrnuto v převodu. Mohou se uplatnit i síťové poplatky a kurzový rozdíl.';

  @override
  String get feeUiIfFilledAsATakerMakerFeesMayBeLower =>
      'Při vyplnění jako taker. Poplatky pro makera mohou být nižší.';

  @override
  String get feeUiFinalFeeDependsOnTheFillPrice =>
      'Konečný poplatek závisí na ceně vyplnění.';

  @override
  String get feeUiOnFilledTradeValueFinalFeesMayVaryRebatesAreNotDeducted =>
      'Z hodnoty vyplněného obchodu. Konečné poplatky se mohou lišit. Vrácené poplatky se neodečítají.';

  @override
  String get feeUiVenueFeeVariesByMarketKuteFeeShownBelow =>
      'Poplatek platformy se liší podle trhu. Poplatek Kute je uveden níže.';

  @override
  String get feeUiIncludesAnyKuteBuilderFee =>
      'Zahrnuje případný builder poplatek Kute.';

  @override
  String get feeUiTransferFee => 'Poplatek za převod';

  @override
  String get feeUiNotQuotedByVenue => 'Platforma neuvádí';

  @override
  String get coinLabelHint => 'Pojmenuj to';

  @override
  String get coinBlockHeight => 'Výška bloku';

  @override
  String get coinsEmptyHint =>
      'Mince se tu zobrazí po synchronizaci peněženky.';

  @override
  String get coinLabelsLocal =>
      'Štítky zůstávají v tomto zařízení. Obnovovací fráze je neobnoví.';

  @override
  String get coinLabelInheritedHint =>
      'Nech prázdné a použije se štítek transakce.';

  @override
  String get coinLabelSaveFailed =>
      'Štítek se nepodařilo uložit. Zkus to znovu.';

  @override
  String get coinAddTransactionLabel => 'Označit transakci';

  @override
  String get coinTransactionLabel => 'Štítek transakce';

  @override
  String get coinDetails => 'Podrobnosti mince';

  @override
  String get coinAddLabel => 'Označit minci';

  @override
  String get coinLabel => 'Štítek mince';

  @override
  String get coinOutput => 'Výstup';

  @override
  String get coinSelection => 'Výběr mincí';

  @override
  String get coinSelectionAutomatic => 'Automaticky';

  @override
  String get coinSelectionHelp =>
      'Vyber mince k utracení. Pro automatický výběr nech vše nevybrané.';

  @override
  String get coinSelectionInsufficient =>
      'Vybrané mince musí pokrýt platbu i síťový poplatek.';

  @override
  String get feeUiAddFundsToContinue => 'Pro pokračování přidej prostředky';

  @override
  String get feeUiPriceUnavailable => 'Cena nedostupná';

  @override
  String get feeUiEstimateUnavailable => 'Odhad nedostupný';

  @override
  String get feeUiVariesByMarket => 'Liší se podle trhu';

  @override
  String get feeUiAvailableAfterAccountSetup => 'K dispozici po nastavení účtu';

  @override
  String get feeUiChooseALargerAmount => 'Zvol vyšší částku';

  @override
  String get feeUiShownInCashApp => 'Zobrazí se v Cash App';

  @override
  String get feeUiInsufficientBalance => 'Nedostatečný zůstatek';

  @override
  String get feeUiUpdatingBalance => 'Aktualizuje se zůstatek';

  @override
  String get feeUiBalanceUnavailable => 'Zůstatek nedostupný';

  @override
  String get walletImportedConfirmation => 'Peněženka importována';

  @override
  String get errorCopyGeneric => 'Něco se pokazilo. Zkus to znovu.';

  @override
  String get errorCopyOffline =>
      'Zdá se, že jsi offline. Zkontroluj připojení a zkus to znovu.';

  @override
  String get errorCopyTimeout => 'Trvalo to příliš dlouho. Zkus to znovu.';

  @override
  String get errorCopyLocked => 'Nejdřív odemkni Kute a pak to zkus znovu.';

  @override
  String get errorCopyBusy =>
      'Peněženka se ještě synchronizuje. Zkus to za chvíli.';

  @override
  String get errorCopyInsufficientFunds =>
      'Nedostatek prostředků na tuto částku a síťový poplatek.';

  @override
  String get errorCopyInvalidInput =>
      'Zkontroluj zadané údaje a zkus to znovu.';

  @override
  String get sendAmountUnitTitle => 'Částka v';

  @override
  String get sendAmountUnitSubtitle =>
      'Vyber jednotku, ve které chceš zadávat částku.';

  @override
  String get sendUnitSats => 'Bitcoin v sats';

  @override
  String get sendUnitBtc => 'Bitcoin';

  @override
  String get currencyNameUsd => 'Americký dolar';

  @override
  String get currencyNameEur => 'Euro';

  @override
  String get currencyNameBrl => 'Brazilský real';

  @override
  String get currencyNameGbp => 'Britská libra';

  @override
  String get currencyNameChf => 'Švýcarský frank';

  @override
  String get chartToolTrendLine => 'Trendová čára';

  @override
  String get chartToolLevel => 'Vodorovná úroveň';

  @override
  String get chartToolRay => 'Paprsek';

  @override
  String get chartToolRectangle => 'Obdélník';

  @override
  String get chartToolFibonacci => 'Fibonacciho retracement';

  @override
  String get chartToolText => 'Textová poznámka';

  @override
  String get chartToolHorizontalRay => 'Vodorovný paprsek';

  @override
  String get chartToolVerticalLine => 'Svislá čára';

  @override
  String get chartToolExtendedLine => 'Prodloužená čára';

  @override
  String get chartToolParallelChannel => 'Paralelní kanál';

  @override
  String get chartToolLongPosition => 'Long pozice';

  @override
  String get chartToolShortPosition => 'Short pozice';

  @override
  String get chartToolPriceRange => 'Cenové rozpětí';

  @override
  String get chartToolDateRange => 'Časové rozpětí';

  @override
  String get chartToolDateAndPriceRange => 'Časové a cenové rozpětí';

  @override
  String get chartToolsButton => 'Nástroje';

  @override
  String get chartStyleTitle => 'Styl grafu';

  @override
  String get hlAdvancedChart => 'Pokročilý graf';

  @override
  String get optionAdvancedChartSub => 'Kreslení a indikátory';

  @override
  String get optionAboutMarketSub => 'Statistiky a kniha pokynů';

  @override
  String get optionAddMarginSub => 'Dál od likvidace';

  @override
  String get optionPositionDetailsSub => 'Velikost, vstup a funding';

  @override
  String optionEndsOn(String date) {
    return 'Končí $date';
  }

  @override
  String optionEndedOn(String date) {
    return 'Skončilo $date';
  }

  @override
  String get optionHowItResolves => 'Jak se vyhodnotí';

  @override
  String get optionViewMarketSub => 'Graf a šance';

  @override
  String get optionPredictionDetailsSub => 'Podíly a zaplacená cena';

  @override
  String get optionProtectSellSub => 'Prodej za svou cenu';

  @override
  String get chartStyleCandles => 'Svíčky';

  @override
  String get chartStyleHollow => 'Duté svíčky';

  @override
  String get chartStyleBars => 'Sloupce';

  @override
  String get chartStyleHeikinAshi => 'Heikin Ashi';

  @override
  String get chartStyleLine => 'Čára';

  @override
  String get chartStyleArea => 'Plocha';

  @override
  String get chartStyleBaseline => 'Základní linie';

  @override
  String get chartToolGroupLines => 'Čáry';

  @override
  String get chartToolGroupShapes => 'Tvary';

  @override
  String get chartToolGroupPositions => 'Pozice';

  @override
  String get chartToolGroupMeasure => 'Měření';

  @override
  String get chartToolGroupNotes => 'Poznámky';

  @override
  String chartHintTapToPlace(String tool) {
    return 'Klepni do grafu a umísti: $tool';
  }

  @override
  String chartHintDragToPlace(String tool) {
    return 'Táhni v grafu a nakresli: $tool';
  }

  @override
  String get chartHintAdjust => 'Tažením úchytu uprav, tažením čáry přesuň.';

  @override
  String get chartHintPickTool =>
      'Vyber nástroj, nebo klepni na kresbu a uprav ji.';

  @override
  String get chartMoveOrderTitle => 'Přesunout pokyn';

  @override
  String get chartMoveOrderCta => 'Přesunout pokyn';

  @override
  String chartOrderMoved(String price) {
    return 'Pokyn přesunut na $price';
  }

  @override
  String get chartOrderMoveFailed =>
      'Pokyn se nepodařilo přesunout. Zůstává na původním místě.';

  @override
  String get chartUndo => 'Zpět';

  @override
  String get chartRedo => 'Znovu';

  @override
  String get chartDelete => 'Smazat kresbu';

  @override
  String get chartMagnet => 'Přichytit k cenám svíček';

  @override
  String get chartNoteHint => 'Přidej k grafu poznámku';

  @override
  String get chartEditNote => 'Upravit poznámku';

  @override
  String get chartNeutralColor => 'Neutrální barva';

  @override
  String get chartUpColor => 'Zelená';

  @override
  String get chartDownColor => 'Červená';

  @override
  String get chartHighlightColor => 'Jantarová';

  @override
  String get chartVolume => 'Objem';

  @override
  String get chartLogScale => 'Log. měřítko';

  @override
  String get chartVwapWindow => 'VWAP přes zobrazené svíčky';

  @override
  String get chartIndicators => 'Indikátory';

  @override
  String get chartInterval => 'Interval';

  @override
  String get chartIntervalMinute => '1 minuta';

  @override
  String get chartIntervalMinuteHint => 'Pohyby naživo';

  @override
  String get chartIntervalFiveMinutes => '5 minut';

  @override
  String get chartIntervalFiveMinutesHint => 'Dnešní výkyvy';

  @override
  String get chartIntervalFifteenMinutes => '15 minut';

  @override
  String get chartIntervalFifteenMinutesHint => 'Poslední den';

  @override
  String get chartIntervalHour => '1 hodina';

  @override
  String get chartIntervalHourHint => 'Posledních pár dní';

  @override
  String get chartIntervalFourHours => '4 hodiny';

  @override
  String get chartIntervalFourHoursHint => 'Posledních pár týdnů';

  @override
  String get chartIntervalDay => '1 den';

  @override
  String get chartIntervalDayHint => 'Poslední měsíce';

  @override
  String get chartIntervalWeek => '1 týden';

  @override
  String get chartIntervalWeekHint => 'Dlouhodobě';

  @override
  String get chartSelectTool => 'Vybrat a upravit kresby';

  @override
  String get chartStopDrawing => 'Ukončit kreslení';

  @override
  String get chartRemoveAllTitle => 'Odstranit všechny kresby';

  @override
  String get chartRemoveAllBody =>
      'Všechny kresby v tomto grafu se odstraní. Dokud je graf otevřený, vrátíš je tlačítkem Zpět.';

  @override
  String get chartRemoveAllCta => 'Odstranit vše';

  @override
  String get portfolioPerformanceUnavailable => 'Výkonnost nedostupná';

  @override
  String get portfolioStatRealized => 'Realizované zisky';

  @override
  String get portfolioStatAmountPredicted => 'Částka v predikcích';

  @override
  String get portfolioStatCount => 'Predikce';

  @override
  String portfolioPredictionEntry(String shares, String price) {
    return '$shares podílů za $price';
  }

  @override
  String get ledgerBetReviewTitle => 'Kontrola predikce';

  @override
  String get ledgerBetMaxSpend => 'Maximální útrata';

  @override
  String get ledgerBetMinShares => 'Minimum podílů před poplatky';

  @override
  String get ledgerBetWorstPrice => 'Maximální cena';

  @override
  String get ledgerBetVerifyCash =>
      'Připoj Ledger a ověř zůstatek Predikcí a otevřené pokyny.';

  @override
  String get ledgerBetCashUnavailable =>
      'Zůstatek Predikcí a otevřené pokyny se nepodařilo ověřit. Zkus to znovu.';

  @override
  String get ledgerBetInsufficientCash =>
      'Tato predikce převyšuje tvou dostupnou hotovost. Nejdřív vlož prostředky nebo zpřístupni ty, které dorazily.';

  @override
  String get ledgerBetPending =>
      'Předchozí predikce se ještě potvrzuje. Než zadáš další, zkontroluj její stav.';

  @override
  String get ledgerBetSubmitted => 'Predikce odeslána';

  @override
  String get ledgerBetDetailsChanged =>
      'Údaje o trhu nebo účtu se změnily. Zkontroluj predikci znovu.';

  @override
  String get ledgerBetUnavailable =>
      'Tento účet Ledger zatím nemůže zadávat predikce.';

  @override
  String get ledgerBetCheckStatus => 'Zkontrolovat stav predikce';

  @override
  String get chartPriceDelayed => 'Cena se zpožděním';

  @override
  String get chartMaxLeverage => 'Maximální páka';

  @override
  String get chartInstrument => 'Nástroj';

  @override
  String get chartYourInvestment => 'Tvoje investice';

  @override
  String get chartBoughtAt => 'Koupeno za';

  @override
  String get chartSoldAt => 'Prodáno za';

  @override
  String get chartManage => 'Spravovat';

  @override
  String get chartPositionSize => 'Velikost pozice';

  @override
  String get chartLeverage => 'Páka';

  @override
  String get chartLiquidationPrice => 'Likvidační cena';

  @override
  String get chartYouHold => 'Držíš';

  @override
  String polyPosIfReaches(String side) {
    return 'Když $side dosáhne';
  }

  @override
  String get polyPosWorthNow => 'Hodnota teď';

  @override
  String get polyPosWorthThen => 'Hodnota pak';

  @override
  String get polyPosNow => 'Teď';

  @override
  String polyPosIfWins(String side) {
    return 'Když $side vyhraje';
  }

  @override
  String polyPosSetSellAt(String percent) {
    return 'Nastavit prodej na $percent %';
  }

  @override
  String polyPosSinceBoughtAt(String price) {
    return 'od nákupu za $price';
  }

  @override
  String get polyPosDragHint =>
      'Posuň ručičku a uvidíš, jakou by to mělo hodnotu';

  @override
  String polyPosChangeSince(String percent, String price) {
    return '$percent od $price';
  }

  @override
  String polyPosYourAvg(String price) {
    return 'Tvůj průměr $price';
  }

  @override
  String get chartNoData => 'Žádná data grafu';

  @override
  String get ledgerBetPrepared =>
      'Útrata povolena. Pro pokračování zkontroluj predikci.';

  @override
  String get moveAddPredictions => 'Přidat do Predikcí';

  @override
  String get moveAddInvesting => 'Přidat do Investování';

  @override
  String get moveWithdrawPredictions => 'Vybrat z Predikcí';

  @override
  String get moveWithdrawInvesting => 'Vybrat z Investování';

  @override
  String get moveBuyBitcoin => 'Koupit bitcoin';

  @override
  String get dollarDeposit => 'Vklad do Dolarů';

  @override
  String get dollarWithdrawal => 'Výběr dolarů';

  @override
  String get moveSellBitcoin => 'Prodat bitcoin';

  @override
  String get moveTransfer => 'Přesunout peníze';

  @override
  String get moveVerb => 'Přesunout';

  @override
  String get moveToBitcoin => 'Přesunout do Bitcoinu';

  @override
  String get moveAdd => 'Přidat';

  @override
  String get moveWithdraw => 'Vybrat';

  @override
  String get moveBuy => 'Koupit';

  @override
  String get moveSell => 'Prodat';

  @override
  String get moveFailure =>
      'Přesun se nepodařilo dokončit. Než to zkusíš znovu, zkontroluj jeho stav.';

  @override
  String get moveInvestingBalance => 'Tvůj zůstatek Investování';

  @override
  String moveAmountArrived(String amount) {
    return '$amount dorazilo na tvůj výdajový účet';
  }

  @override
  String moveAmountSentWallet(String amount, String name) {
    return '$amount odesláno do $name. Čeká se na potvrzení.';
  }

  @override
  String recoveryCandidateBalance(String amount, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transakcí',
      few: '$count transakce',
      one: '1 transakce',
    );
    return '$amount · $_temp0';
  }

  @override
  String get ledgerBetEnableSpending => 'Povolit útratu na predikce';

  @override
  String get ledgerSummaryContracts => 'Povolené kontrakty';

  @override
  String get ledgerPmEnableShareTrading => 'Povolit prodej a vybírání výher';

  @override
  String get feeBitcoinNetwork => 'Síť Bitcoin';

  @override
  String get feeLightningNetwork => 'Lightning platba';

  @override
  String get feePredictions => 'Obchodování predikcí';

  @override
  String get feeConversion => 'Převod měn';

  @override
  String get feeApp => 'Poplatek aplikace';

  @override
  String get feeNoHistory => 'V tomto období žádné poplatky';

  @override
  String get feeTotalPaid => 'Poplatky celkem';

  @override
  String feeShareOfTotal(String share) {
    return '$share % z celku';
  }

  @override
  String feeTransactionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transakcí',
      few: '$count transakce',
      one: '1 transakce',
    );
    return '$_temp0';
  }

  @override
  String chartLastMinutes(int count) {
    return 'Posledních $count minut';
  }

  @override
  String get investingMinimumOrderUnknown =>
      'Pod minimální velikostí objednávky.';

  @override
  String investingMinimumOrder(String amount) {
    return 'Minimum je $amount.';
  }

  @override
  String investingMinimumScaleOrder(String amount) {
    return 'Každý pokyn musí být aspoň $amount.';
  }

  @override
  String investingFundingFromBalance(String amount) {
    return '$amount se strhne z tvého zůstatku Investování.';
  }

  @override
  String get investingThinMarket =>
      'Tento trh je teď málo likvidní. Můžeš dostat horší cenu, než je zobrazená.';

  @override
  String get investingFeeApprovalFailed =>
      'Schválení poplatku nebylo dokončeno. Zkus to znovu.';

  @override
  String get investingFeeSettingsUnavailable =>
      'Nastavení poplatků Investování se nepodařilo ověřit. Zkus to znovu.';

  @override
  String get investingViewOrders => 'Zobrazit pokyny';

  @override
  String get investingViewPositions => 'Zobrazit pozice';

  @override
  String get investingBought => 'Koupeno';

  @override
  String get investingSold => 'Prodáno';

  @override
  String get investingBalanceUpdating =>
      'Tvůj zůstatek se za chvíli aktualizuje.';

  @override
  String get investingNoFillConfirmed => 'Vyplnění nepotvrzeno';

  @override
  String get investingPartiallyClosed => 'Částečně uzavřeno';

  @override
  String get investingPositionClosed => 'Pozice uzavřena';

  @override
  String get investingAmountClosed => 'Uzavřená částka';

  @override
  String get investingExitPrice => 'Výstupní cena';

  @override
  String get investingProfitBeforeCosts =>
      'Zisk / ztráta (před poplatky a fundingem)';

  @override
  String get investingStillOpen => 'Stále otevřeno';

  @override
  String get investingOrderAccepted => 'Pokyn zadán';

  @override
  String get investingCloseOrderAccepted => 'Pokyn k uzavření zadán';

  @override
  String get investingOrderPendingFill =>
      'Tvůj pokyn byl přijat. Může se vyplňovat postupně. Zkontrolovat nebo zrušit ho můžeš v Investování.';

  @override
  String get investingCurrentPrice => 'Aktuální cena';

  @override
  String get investingInsufficientBalance =>
      'Na tento obchod nemáš dostatečný zůstatek.';

  @override
  String get investingTradeRejected =>
      'Burza tuto žádost odmítla. Než to zkusíš znovu, zkontroluj své pokyny.';

  @override
  String get investingSubmissionUnknown =>
      'Burza zatím nepotvrdila výsledek. Než to zkusíš znovu, zkontroluj pokyny a zůstatek.';

  @override
  String get betConfirmingWithVenue => 'Ověřuje se u Polymarketu…';

  @override
  String get investingConfirmingWithExchange => 'Ověřuje se u burzy…';

  @override
  String get investingOrderNotPlaced =>
      'Tento pokyn neprošel. Nic nebylo zadáno.';

  @override
  String get investingApprovalExpired =>
      'Schválení vypršelo. Zkontroluj obchod a schval ho znovu.';

  @override
  String investingLeverageCapped(int max) {
    return 'Kute ve tvém regionu omezuje páku na ${max}x.';
  }

  @override
  String get investingMarginMode => 'Režim marže';

  @override
  String get investingCrossMargin => 'Sdílený zůstatek';

  @override
  String get investingIsolatedMargin => 'Oddělený zůstatek';

  @override
  String get investingReturnOnInvestment => 'Návratnost investice';

  @override
  String get investingCollateral => 'Zajištění';

  @override
  String get investingFundingPaid => 'Zaplacený funding';

  @override
  String get investingFundingReceived => 'Přijatý funding';

  @override
  String get investingDepositsUnavailable =>
      'Vklady do Investování jsou dočasně nedostupné';

  @override
  String get investingWithdrawalsUnavailable =>
      'Výběry z Investování jsou dočasně nedostupné';

  @override
  String get betReceiptCost => 'Cena';

  @override
  String get betReceiptPayout => 'Výplata při výhře';

  @override
  String get betReceiptUpdating => 'Konečné částky se aktualizují.';

  @override
  String get betViewPrediction => 'Zobrazit predikci';

  @override
  String get betSaleProceeds => 'Výnos před poplatky';

  @override
  String get betSaleReturn => 'Odhadovaný zisk / ztráta před poplatky';

  @override
  String get betAddFundsToPredict => 'Přidej prostředky a predikuj';

  @override
  String get betMarketNotReady =>
      'Tento trh ještě není otevřený. Zkus to za chvíli.';

  @override
  String get betSaleNoBuyers =>
      'Tento výsledek teď nikdo nekupuje. Můžeš počkat nebo si podíly ponechat.';

  @override
  String get betSaleTooThin =>
      'Za tuto cenu není dost kupujících. Zkus menší částku nebo počkej.';

  @override
  String get betSaleBalanceChanged =>
      'Tvé dostupné podíly se změnily. Obnov pozici a zkontroluj to znovu.';

  @override
  String get betMarketEndedReview =>
      'Tento trh skončil. Obnov pozici a uvidíš dostupné akce.';

  @override
  String get betApprovalRefresh =>
      'Tvé schválení se nepodařilo ověřit. Zkontroluj akci znovu.';

  @override
  String get betActionNotCompleted =>
      'Tato akce se nedokončila. Než to zkusíš znovu, zkontroluj zůstatek a aktivitu.';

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
  String get investingPrelaunch => 'Před spuštěním';

  @override
  String get investingHip3 => 'HIP-3';

  @override
  String get investingKindOwn => 'Spot';

  @override
  String get investingLowLiquidity => 'Nízká likvidita';

  @override
  String get investingStats => 'Statistiky';

  @override
  String investingAboutMarket(String name) {
    return 'O $name';
  }

  @override
  String get investingKindLeveraged => 'Perp';

  @override
  String investingSlipHoldingCost(String amount) {
    return 'Držení tě při aktuální sazbě stojí asi $amount denně.';
  }

  @override
  String investingSlipHoldingPaid(String amount) {
    return 'Při aktuální sazbě tato pozice dostává asi $amount denně a to se může změnit v náklad.';
  }

  @override
  String get investingCancelled => 'Pokyn zrušen';

  @override
  String get investingAllCancelled => 'Pokyny zrušeny';

  @override
  String get investingRecurringStopped => 'Pokyn zastaven';

  @override
  String get investingCancelUnconfirmed =>
      'Zrušení není potvrzeno. Než to zkusíš znovu, zkontroluj otevřené pokyny.';

  @override
  String get investingOrderType => 'Typ pokynu';

  @override
  String get investingReference => 'Reference pokynu';

  @override
  String get investingCloseRemainderNote =>
      'Tvůj zůstatek se za chvíli aktualizuje. Zbývající pokyn k uzavření zkontroluj v otevřených pokynech.';

  @override
  String get betSalePending => 'Stav prodeje čeká';

  @override
  String get betSalePendingDetail =>
      'Zatím není potvrzeno žádné vyplnění. Než to zkusíš znovu, zkontroluj pozice a otevřené pokyny.';

  @override
  String get betClaimUpdating =>
      'Vyzvednutí potvrzeno. Připsaná částka se aktualizuje.';

  @override
  String get betClaimAdded => 'Přidáno do zůstatku Predikcí.';

  @override
  String get investingCancellationIncomplete =>
      'Některé pokyny se nepodařilo identifikovat. Nic nebylo zrušeno. Obnov pokyny a zkus to znovu.';

  @override
  String get investingOrderCount => 'Pokyny';

  @override
  String get investingCancellationDetails =>
      'Už vyplněné částky zůstávají na tvém účtu.';

  @override
  String get betPreviousOrderChecked =>
      'Předchozí pokyn zkontrolován. Před pokračováním zkontroluj pokyny a zůstatek.';

  @override
  String get walletPortfolioAction => 'Portfolio';

  @override
  String get seeFullPortfolioAndActivity =>
      'Zobrazit celé portfolio a aktivitu';

  @override
  String get walletActionsWalletChanged =>
      'Peněženka se změnila. Pro pokračování znovu otevři nabídku akcí.';

  @override
  String get ledgerBuilderReviewEach =>
      'Každou predikci zkontroluj na Ledgeru. Nastavení nebo nejisté odeslání portfolio pozastaví.';

  @override
  String get ledgerBuilderCashUnknown =>
      'Připoj Ledger a ověř dostupné prostředky.';

  @override
  String get builderRunPaused =>
      'Portfolio pozastaveno. Před pokračováním zkontroluj stav výše.';

  @override
  String get builderRunReviewRemaining => 'Zkontrolovat zbývající predikce';

  @override
  String get builderRunSummary => 'Odeslání portfolia';

  @override
  String get builderOrderStatusPending =>
      'Stav pokynu čeká. Před pokračováním zkontroluj jeho stav.';

  @override
  String get investingTwapPending =>
      'Tvůj předchozí časovaný pokyn už možná běží. Nové časované pokyny jsou blokované, dokud nebude znám jeho stav. Před pokračováním zkontroluj svůj účet Hyperliquid.';

  @override
  String get investingTwapPreviouslyAccepted =>
      'Předchozí časovaný pokyn byl přijat. Žádný nový pokyn nebyl odeslán. Než zadáš další, zkontroluj svůj účet.';

  @override
  String get investingTwapPreviouslyRejected =>
      'Předchozí časovaný pokyn nebyl přijat. Žádný nový pokyn nebyl odeslán. Než to zkusíš znovu, zkontroluj pokyn.';

  @override
  String get investingTwapPreviouslyExpired =>
      'Okno předchozího časovaného pokynu skončilo a jeho výsledek nebyl nikdy potvrzen. Žádný nový pokyn nebyl odeslán. Než zadáš další, zkontroluj vyplnění na účtu Hyperliquid.';

  @override
  String get investingTotal => 'Investování celkem';

  @override
  String get predictionsTotal => 'Predikce celkem';

  @override
  String investingInOpenOrders(String amount) {
    return '$amount v otevřených pokynech';
  }

  @override
  String get portfolioTabOpen => 'Otevřené';

  @override
  String get portfolioTabOrders => 'Pokyny';

  @override
  String get portfolioTabStatistics => 'Statistiky';

  @override
  String get portfolioBalanceDollars => 'Dolary';

  @override
  String get portfolioRebalance => 'Vyvážit';

  @override
  String get portfolioRebalanceMoving => 'Přesouvá se do USDB…';

  @override
  String get portfolioRebalanceMovingMinutes =>
      'Přesouvá se do USDB… trvá to pár minut';

  @override
  String get portfolioRebalanceHeldOrders => 'Drženo otevřenými příkazy';

  @override
  String get portfolioRebalanceHeldMargin =>
      'Ponecháno jako marže pro otevřené pozice';

  @override
  String get portfolioRebalanceBelowMinimum => 'Pod minimem pro přesun';

  @override
  String get portfolioRebalanceNotNow =>
      'Teď se přesunout nedá. Zkuste to znovu přes Vyvážit.';

  @override
  String get sendMoreThanAvailable => 'To je víc, než máš k dispozici.';

  @override
  String get receiveRequestAmount => 'Požadovaná částka';

  @override
  String get sendRecentRecipients => 'Nedávné';

  @override
  String get sendClipboardAddressFound => 'Ve schránce je adresa. Použít ji?';

  @override
  String get useIt => 'Použít';

  @override
  String get sendFailedTitle => 'Platba neodeslána';

  @override
  String get scannerCameraAccessOff =>
      'Přístup k fotoaparátu je vypnutý. Povol ho v Nastavení.';

  @override
  String get openSettings => 'Otevřít Nastavení';

  @override
  String get sendChooseAccountFirst => 'Před odesláním vyber dostupný účet.';

  @override
  String get sendWaitForFee =>
      'Počkej na síťový poplatek a pak platbu zkontroluj.';

  @override
  String get sendFeeEstimateFailed =>
      'Síťový poplatek se nepodařilo odhadnout.';

  @override
  String get lightningInvoiceMemo => 'Platba uživateli Kute';

  @override
  String get sendEstimatedNetworkFee => 'Odhadovaný síťový poplatek';

  @override
  String get searchInvestmentsHint => 'Hledat investice';

  @override
  String get searchPredictionsHint => 'Hledat predikce';

  @override
  String get assetDollars => 'Dolary';

  @override
  String get moveSourceDollarsSubtitle => 'Zaplať ze zůstatku v Dolarech';

  @override
  String hwSignKeepDeviceNearby(String device) {
    return 'Nech $device poblíž a odemčené.';
  }

  @override
  String get hwSignUnlockJadeTitle => 'Odemkni svůj Jade';

  @override
  String get hwSignUnlockJadeBody => 'Zadej PIN na zařízení.';

  @override
  String get hwSignReadyTitle => 'Připraveno k odeslání';

  @override
  String get hwSignReadyBody =>
      'Zařízení transakci podepsalo. Dokud ji neodešleš, nic neopustí tvou peněženku.';

  @override
  String get hwSignSendingTitle => 'Odesílá se tvá platba';

  @override
  String get hwSignSendingBody =>
      'Trvá to pár sekund. Nech aplikaci otevřenou.';

  @override
  String get usdSendTitle => 'Poslat dolary';

  @override
  String get usdSendPickCoin =>
      'Vyber, co příjemce dostane. Tvé dolary se cestou převedou.';

  @override
  String get usdSendAddressHint => 'Vlož adresu příjemce';

  @override
  String usdSendAddressWrongNetwork(String network) {
    return 'To není adresa v síti $network.';
  }

  @override
  String get usdSendRoutesUnavailable =>
      'Cíle se ještě načítají. Zkus to za chvíli.';

  @override
  String get usdSendDestinationsUnavailable =>
      'Teď nejsou dostupné žádné cíle. Zkontroluj připojení a zkus to znovu.';

  @override
  String usdSendMinimum(String amount) {
    return 'Nejmenší částka k odeslání je $amount.';
  }

  @override
  String get usdSendNotEnough => 'Tolik dolarů nemáš.';

  @override
  String get usdSendFailed => 'Odeslání se nezdařilo. Tvé dolary se nepohnuly.';

  @override
  String get receiveOneOffTag => 'jedna platba';

  @override
  String receiveOneOffExpiresIn(String time) {
    return 'Vyprší za $time';
  }

  @override
  String get receiveOneOffLateDepositRepriced =>
      'Opožděné vklady mohou dostat jinou cenu.';

  @override
  String get quotedReceiveWrongCoinWarning =>
      'Špatná mince nebo síť? Peníze se můžou ztratit.';

  @override
  String get receiveOneOffNewAddress => 'Získat novou adresu';

  @override
  String get usdFlowStepCoin => 'Vyber minci';

  @override
  String get usdSendAmountSubtitle => 'Kolik dolarů posíláš?';

  @override
  String get usdReceiveTitle => 'Přijmout dolary';

  @override
  String get usdReceivePickCoin =>
      'Vyber, co ti někdo posílá. Dorazí do tvých dolarů.';

  @override
  String get usdReceiveRoutesUnavailable =>
      'Mince se ještě načítají. Zkus to za chvíli.';

  @override
  String get usdReceiveCoinsUnavailable =>
      'Teď nejsou dostupné žádné mince. Zkontroluj připojení a zkus to znovu.';

  @override
  String get usdReceiveShareStep => 'Sdílej tohle';

  @override
  String usdReceiveShareSubtitle(String asset, String network) {
    return 'Na tuto adresu posílej jen $asset v síti $network.';
  }

  @override
  String get usdReceiveCreating => 'Nastavuje se tvá adresa.';

  @override
  String get receiveAlsoAccepts => 'Přijímá také';

  @override
  String receiveAlsoAcceptsMore(int count) {
    return '+$count';
  }

  @override
  String get receiveCoinsLoading =>
      'Mince se ještě načítají. Zkus to za chvíli.';

  @override
  String get receiveAlsoAcceptsSubtitle =>
      'Vyber, co ti někdo posílá. Dorazí jako bitcoin.';

  @override
  String get receivePickNetwork => 'Jaká síť?';

  @override
  String get betAdvancedSale => 'Pokročilý prodej';

  @override
  String get betSaleStatusChecked => 'Stav prodeje zkontrolován';

  @override
  String get betSaleStatusCheckedDetail =>
      'Zkontroluj pozice a otevřené pokyny a uvidíš, jak prodej dopadl.';

  @override
  String get betSoldConfirming => 'Prodáno · potvrzuje se';

  @override
  String get betSaleNotMatched =>
      'Za tvou cenu nezůstali žádní kupující, takže se nic neprodalo. Tvé podíly jsou v bezpečí.';

  @override
  String get betSaleFailedOnChain =>
      'Prodej se spároval, ale v síti neprošel. Podíly jsou stále tvoje.';

  @override
  String betLimitSellPartial(
      String sold, String total, String price, String remaining) {
    return 'Prodáno $sold z $total podílů za $price. $remaining podílů je stále na prodej za tvou cenu.';
  }

  @override
  String get betSaleSettlingNote =>
      'Vypořádává se v síti. Zůstatek se za chvíli aktualizuje.';

  @override
  String get betPlacingPrediction => 'Zadává se predikce…';

  @override
  String get betMatchedConfirming => 'Spárováno · potvrzuje se';

  @override
  String get betSettingUpWallet => 'Nastavuje se tvá peněženka pro predikce…';

  @override
  String get betSetupSlow =>
      'Tvůj účet Predikcí se ještě nastavuje. Může to trvat minutu. Zkus to za chvíli znovu.';

  @override
  String get betSetupFailed =>
      'Tvůj účet Predikcí se nepodařilo dokončit. Tvé peníze jsou v bezpečí. Zkus to znovu.';

  @override
  String get betVenueBalanceRefused =>
      'Pro tento trh není dostatečný zůstatek nebo povolení. Tvé peníze jsou v bezpečí. Zkus menší částku.';

  @override
  String get betVenueSettling =>
      'Polymarket ještě vypořádává dřívější obchod na tvém zůstatku. Tvé peníze jsou v bezpečí. Zkus to za chvíli znovu.';

  @override
  String get betDepositStillConverting =>
      'Tvůj vklad se ještě připravuje k použití. Zkus to za chvíli znovu.';

  @override
  String get betPreviousStillPlacing =>
      'Tvá poslední predikce se ještě zadává. Za chvíli zkontroluj její stav.';

  @override
  String get betApprovingSpend => 'Schvaluje se…';

  @override
  String betBuyPartialMarket(String bought, String total, String price) {
    return 'Koupeno $bought z $total podílů za $price. Za tvou cenu už nebyli další prodávající, takže zbytek se nekoupil.';
  }

  @override
  String betSellPartialMarket(String sold, String total, String price) {
    return 'Prodáno $sold z $total podílů za $price. Za tvou cenu už nebyli další kupující, takže zbytek se neprodal.';
  }

  @override
  String betBuyPartialLimit(String bought, String total, String price) {
    return 'Koupeno $bought z $total podílů za $price. Zbytek čeká za tvou cenu v Otevřených pokynech.';
  }

  @override
  String get betBuyNotMatched =>
      'Za tvou cenu nezůstali žádní prodávající, takže se nic nekoupilo. Tvé peníze nebyly utraceny.';

  @override
  String get betBuyFailedOnChain =>
      'Predikce se spárovala, ale v síti neprošla. Tvé peníze nebyly utraceny.';

  @override
  String get sendAlsoSendsTo => 'Posílá také na';

  @override
  String get ledgerSellOrderType => 'Typ pokynu';

  @override
  String get ledgerSellAdvancedFixedNote =>
      'Tyto podmínky jsou pevné. Ledger zkontroluje a podepíše přesně tento pokyn.';

  @override
  String get betSharesToSell => 'Podíly k prodeji';

  @override
  String get betPricePerShare => 'Cena za podíl';

  @override
  String get betOrderDuration => 'Platnost';

  @override
  String get betUntilCanceled => 'Do zrušení';

  @override
  String get advancedFillsNow => 'Vyplní se hned';

  @override
  String get advancedRests => 'Čeká v knize';

  @override
  String get betLimitOrderFilled => 'Limitní příkaz vyplněn';

  @override
  String betLimitBoughtShares(String shares, String outcome, String price) {
    return 'Koupeno $shares podílů $outcome za $price';
  }

  @override
  String betLimitPriceSteps(String step) {
    return 'Zvolte cenu v krocích po $step.';
  }

  @override
  String betLimitPriceRange(String low, String high) {
    return 'Zvolte cenu od $low do $high.';
  }

  @override
  String betLimitMinimumShares(String count) {
    return 'Nejmenší příkaz je zde $count podílů.';
  }

  @override
  String betSharesInOpenOrders(String count) {
    return '$count podílů v otevřených příkazech';
  }

  @override
  String betSellFreeShares(String count) {
    return 'K prodeji je volných jen $count podílů. Zbytek je ve vašich otevřených příkazech.';
  }

  @override
  String get ordersCancelAllTitle => 'Zrušit všechny příkazy?';

  @override
  String ordersCancelAllBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tímto odstraníte $count otevřených příkazů:',
      one: 'Tímto odstraníte 1 otevřený příkaz:',
    );
    return '$_temp0';
  }

  @override
  String get ordersKeep => 'Ponechat příkazy';

  @override
  String get betOrderTypeRow => 'Typ příkazu';

  @override
  String get betReservedRow => 'Rezervováno';

  @override
  String get betProceedsToPredictions => 'Do Predikcí';

  @override
  String get betYourPosition => 'Tvoje pozice';

  @override
  String get betAdvancedSaleSellingAll => 'Prodáváš celou pozici';

  @override
  String get moveWithdrawDestinationHint =>
      'Vyber, co dorazí na tvůj výdajový účet.';

  @override
  String get moveDestDollarsSubtitle => 'Na tvůj zůstatek v Dolarech';

  @override
  String get moveConversionOngoing => 'Probíhá převod';

  @override
  String get quotedReceiveExpired =>
      'Platnost této adresy vypršela. Další platbu neposílej. Pokud už je zaplaceno, zkontroluj Aktivitu.';

  @override
  String quotedReceiveExpectedOutput(String amount) {
    return 'Očekávaný příjem $amount';
  }

  @override
  String get quotedReceiveWalletChanged =>
      'Tvůj účet se změnil. Zavři tohle a začni znovu.';

  @override
  String get onetimeRefundAddressTitle => 'Adresa pro vrácení';

  @override
  String get optionalLabel => 'Volitelné';

  @override
  String get quotedReceiveReturnsTo => 'Vrací se na';

  @override
  String activityReturnedTo(String address, String network) {
    return 'Vráceno na $address v síti $network';
  }

  @override
  String stepUpReasonWithdrawWithSourceFee(
      String amount, String fee, String total) {
    return 'Potvrď výběr $amount se síťovým poplatkem až $fee. Maximální stržená částka: $total.';
  }

  @override
  String get errorCopyActivationFeeUnavailable =>
      'Aktivační poplatek sítě se nepodařilo zkontrolovat. Zkus to znovu.';

  @override
  String get errorCopyActivationFeeChanged =>
      'Aktivační poplatek sítě se změnil. Zkontroluj tento výběr znovu.';

  @override
  String get errorCopyActivationFeeBalanceRequired =>
      'Nech 1 USDC volný na aktivační poplatek sítě a zkus to znovu.';

  @override
  String get salProgressPreparing => 'Připravuji odpověď…';

  @override
  String get salProgressReading => 'Čtu tvou otázku…';

  @override
  String get salProgressConnecting => 'Dávám dohromady podrobnosti…';

  @override
  String get salProgressWriting => 'Formuluji odpověď…';

  @override
  String get salProgressChecking => 'Kontroluji podrobnosti…';

  @override
  String get receiveOwnRefundAddress =>
      'Pro vrácení použij adresu vlastní peněženky, která nevyžaduje memo ani tag.';

  @override
  String get standingDepositsRefund => 'Požádat o vrácení';

  @override
  String get standingDepositsRefundRequested =>
      'Vrácení vyžádáno. Zatím nebylo odesláno.';

  @override
  String get standingDepositsRefundNote =>
      'Vrať tento vklad na adresu ve zdrojové síti, kterou ovládáš. Mohou se účtovat síťové poplatky.';

  @override
  String get standingDepositsOperatorRefund =>
      'K vrácení tohoto vkladu je potřeba podpora poskytovatele.';

  @override
  String get standingDepositsUnknownRefund =>
      'Stav vrácení se kontroluje. Neodesílej další žádost.';

  @override
  String get activityNeedsReturn => 'Vyžaduje vrácení';

  @override
  String get activityReturnRequested => 'Vrácení vyžádáno';

  @override
  String get betOrderAcceptedPendingFill =>
      'Pokyn přijat. Vyplnění zkontroluj v pozicích a otevřených pokynech.';

  @override
  String get betAccountUnavailable =>
      'Tvůj účet Predikcí se nepodařilo ověřit. Obnov Predikce a zkus to znovu.';

  @override
  String get betConnectionUnavailable =>
      'Polymarket není dostupný. Zkontroluj připojení a zkus to znovu.';

  @override
  String get betConnectionSlowNotSent =>
      'Tvoje připojení je pomalé a tento pokyn neprošel.';

  @override
  String get betFeesUnavailable =>
      'Poplatky se nepodařilo ověřit. Obnov odhad a zkus to znovu.';

  @override
  String get betMarketUnavailable =>
      'Tento trh zatím nemůže přijmout tento pokyn. Obnov trh a zkus to znovu.';

  @override
  String get betOrderFormatRejected =>
      'Polymarket odmítl formát pokynu. Žádný pokyn nebyl zadán.';

  @override
  String get betBuyLiquidityUnavailable =>
      'Za tuto cenu není k dispozici dost podílů. Zkus menší částku nebo počkej.';

  @override
  String get betSideMismatchStopped =>
      'Objednávka neodpovídala zvolené straně, takže nic nebylo zadáno. Zkontrolujte svou volbu a zkuste to znovu.';

  @override
  String betBuyFillsUpTo(String amount) {
    return 'Za tuto cenu lze nyní nakoupit až $amount. Nic nebylo koupeno. Zkuste tuto částku nebo menší.';
  }

  @override
  String betBuyPriceMoved(String price, String limit) {
    return 'Cena se posunula na $price, nad váš limit $limit, takže nic nebylo koupeno. Zkuste to znovu za novou cenu.';
  }

  @override
  String betSlipMaxAt(String price) {
    return 'Až $price za podíl';
  }

  @override
  String betRetryAtPrice(String price) {
    return 'Zkusit znovu za $price';
  }

  @override
  String betSellPriceMoved(String price, String limit) {
    return 'Cena se posunula na $price, pod váš limit $limit, takže nic nebylo prodáno. Zkuste to znovu za novou cenu.';
  }

  @override
  String get walletsInvestingAndPredictions => 'Investování a Predikce';

  @override
  String get walletsEvmKey => 'Klíč pro Investování a Predikce';

  @override
  String get walletsInvestingAccount => 'Účet Investování';

  @override
  String get walletsInvestingAccountNote =>
      'Tvé prostředky Investování na Hyperliquid jsou na této adrese. Je to adresa tvého klíče pro Investování a Predikce. Lze bezpečně sdílet. Nedává přístup k tvým prostředkům.';

  @override
  String get walletsPredictionsWallet => 'Peněženka Predikcí';

  @override
  String get walletsPredictionsWalletNote =>
      'Tvé prostředky Predikcí jsou v této chytré peněžence na Polymarket, kterou ovládá tvůj klíč pro Investování a Predikce. Lze bezpečně sdílet. Nedává přístup k tvým prostředkům.';

  @override
  String get walletsEvmNotSetUp => 'Zatím nenastaveno';

  @override
  String get walletsEvmFormatStandard => 'Standardní formát';

  @override
  String get walletsEvmFormatLegacy => 'Starší formát';

  @override
  String get walletsPrivateKey => 'Soukromý klíč';

  @override
  String get walletsPrivateKeyWarning =>
      'Kdokoli s tímto klíčem ovládá tvé prostředky Investování a Predikcí. Nikdy ho nesdílej.';

  @override
  String get walletsShowPrivateKey => 'Zobrazit klíč';

  @override
  String get walletsPrivateKeyCopied =>
      'Klíč zkopírován. Schránka se vymaže za 60 sekund.';

  @override
  String get walletsPrivateKeyUnavailable =>
      'Tento klíč se nepodařilo přečíst. Zkus to znovu.';

  @override
  String get settingsNotifications => 'Oznámení';

  @override
  String get settingsNotificationsOn => 'Zapnuto';

  @override
  String get settingsNotificationsOffTapToTurnOn =>
      'Vypnuto · Klepni pro zapnutí';

  @override
  String get settingsNotificationsOffOpenSystemSettings =>
      'Vypnuto · Zapni v Nastavení zařízení';

  @override
  String get settingsNotificationsSystemSettingsHint =>
      'Zapni oznámení pro Kute v aplikaci Nastavení na zařízení.';

  @override
  String get buyUnavailableTitle => 'Nákup nedostupný';

  @override
  String get buyUnavailableBody =>
      'Momentálně nejsou dostupní žádní poskytovatelé nákupu.';

  @override
  String get capabilityComingSoon => 'Již brzy.';

  @override
  String get capabilityRegionRestricted =>
      'Tato funkce je omezena v regionu, ve kterém se zdá být tvé internetové připojení. Pokud tam nejsi, zkontroluj nastavení VPN.';

  @override
  String get capabilityUpdateRequired =>
      'Pro použití této funkce aktualizuj Kute na nejnovější verzi.';

  @override
  String get capabilityDeviceRestricted =>
      'Tato funkce není na tomto zařízení dostupná.';

  @override
  String get capabilityAccountRestricted =>
      'Tato funkce zatím není pro tvůj účet dostupná.';

  @override
  String get capabilityCountryUnknown =>
      'Tvůj region se nepodařilo u Kute ověřit. Zkus to znovu.';

  @override
  String get capabilityPolicyUnavailable =>
      'Dostupnost se nepodařilo u Kute ověřit. Zkus to znovu.';

  @override
  String get capabilityOfflineGrace =>
      'Kute je momentálně nedostupný. Toto je stále k dispozici podle vaší poslední kontroly.';

  @override
  String get capabilityUnavailable =>
      'Tato funkce je v Kute momentálně nedostupná.';

  @override
  String leverageCapExceeded(int maxLeverage) {
    return 'Páka nad ${maxLeverage}x není ve tvém regionu dostupná.';
  }

  @override
  String providerRegionRestricted(String provider) {
    return '$provider je omezen v regionu, ve kterém se zdá být tvé internetové připojení. Pokud tam nejsi, zkontroluj nastavení VPN.';
  }

  @override
  String providerAvailabilityUnknown(String provider) {
    return 'Dostupnost u $provider se nepodařilo ověřit. Zkus to znovu.';
  }

  @override
  String get tradingNotAvailableInRegion =>
      'Obchodování není ve tvém regionu dostupné.';

  @override
  String get gateNotAvailableFromConnection => 'Z tohoto připojení nedostupné';

  @override
  String get gatePredictionsUnavailable => 'Predikce nedostupné';

  @override
  String get gateInvestingUnavailable => 'Investování nedostupné';

  @override
  String get capabilityRegionTitle => 'Ve tvém regionu nedostupné';

  @override
  String get capabilityNotAvailableNow => 'Momentálně nedostupné';

  @override
  String capabilityRegionTitleNamed(String regions) {
    return 'Není dostupné v $regions';
  }

  @override
  String get capabilityRegionCheckVpn =>
      'Pokud tam nejsi, zkontroluj nastavení VPN.';

  @override
  String get checkConnection => 'Zkontrolovat připojení';

  @override
  String get gateUnavailableTitle => 'Nedostupné';

  @override
  String get ledgerInvestingUnavailable =>
      'Investování s Ledgerem je momentálně nedostupné.';

  @override
  String get ledgerPredictionsUnavailable =>
      'Predikce s Ledgerem jsou momentálně nedostupné.';

  @override
  String get salActionUnavailable => 'Tato akce není dostupná.';

  @override
  String get salPredictionMarketUnavailable =>
      'Tento predikční trh je nedostupný.';

  @override
  String get salMarketUnavailable => 'Tento trh je nedostupný.';

  @override
  String get salOpenFromOrder =>
      'Pro použití tohoto ovládání otevři Zeptej se Sala z pokynu.';

  @override
  String get salCouldNotOpenMarket =>
      'Tento trh se nepodařilo otevřít. Zkus to znovu.';

  @override
  String get sendUnsupportedAddressFormat =>
      'Nepodporovaný nebo neplatný formát adresy';

  @override
  String get errorCopyDepositTermsChanged =>
      'Podmínky vkladu se změnily. Zkus to znovu.';

  @override
  String get errorCopyReusableDepositTermsChanged =>
      'Podmínky opakovaného vkladu se změnily. Použij jednorázovou adresu pro vklad.';

  @override
  String get errorCopyFeesUnavailable =>
      'Poplatky se nepodařilo načíst. Zkus to znovu.';

  @override
  String get errorCopyWalletNameLength =>
      'Zadej název peněženky o délce nejvýš 60 znaků.';

  @override
  String get errorCopyUnsupportedAddressType =>
      'Vyber podporovaný typ Bitcoin adresy.';

  @override
  String get errorCopyInvalidTwelveWords =>
      'Zadej platnou obnovovací frázi z 12 slov.';

  @override
  String get feeUiEstimatedFees => 'Odhadované poplatky';

  @override
  String get feeUiNetworkActivation => 'Aktivace sítě';

  @override
  String get feeUiNetworkActivationUpTo => 'Aktivace sítě (až)';

  @override
  String get feeUiFeeSettingsUnavailable => 'Nastavení poplatků nedostupné';

  @override
  String get fillExecutionPrice => 'Cena provedení';

  @override
  String get fillDirection => 'Směr';

  @override
  String get fillId => 'ID vyplnění';

  @override
  String get ledgerTotalWithdrawal => 'Výběr celkem';

  @override
  String get hlFillLiquidated => 'Pozice zlikvidována';

  @override
  String get hlFillBoughtAsset => 'Aktivum koupeno';

  @override
  String get hlFillSoldAsset => 'Aktivum prodáno';

  @override
  String get hlFillOpened => 'Pozice otevřena';

  @override
  String get hlFillClosed => 'Pozice uzavřena';

  @override
  String get hlFillReversed => 'Pozice obrácena';

  @override
  String get hlFillAdded => 'Pozice navýšena';

  @override
  String get hlFillReduced => 'Pozice snížena';

  @override
  String get hlFillTradeFilled => 'Obchod vyplněn';

  @override
  String notificationsNewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nových oznámení',
      few: '$count nová oznámení',
      one: '1 nové oznámení',
    );
    return '$_temp0';
  }

  @override
  String get notificationsSheetTitle => 'Tvá oznámení';

  @override
  String get notificationsLoadFailedRetry =>
      'Oznámení se nepodařilo načíst. Zkusit znovu';

  @override
  String get notificationsEmpty =>
      'Zde se zobrazí vypořádané predikce a uzavírací obchody.';

  @override
  String get hlActivityRefreshFailedRetry =>
      'Obchody se nepodařilo obnovit. Zkusit znovu';

  @override
  String poweredByProvider(String provider) {
    return 'Využívá $provider';
  }

  @override
  String comingSoonWorkingOn(String title) {
    return 'Usilovně pracujeme na tom, abychom přinesli $title do Kute. Sleduj novinky!';
  }

  @override
  String pendingDepositArriving(String amount) {
    return '≈ $amount přichází · vklad se zpracovává';
  }

  @override
  String pendingWithdrawalLeaving(String amount) {
    return '≈ $amount odchází · výběr se zpracovává';
  }

  @override
  String get btcPredictPriceToBeat => 'Cena k překonání';

  @override
  String get liveBadge => 'Živě';

  @override
  String get addWalletCreateNew => 'Vytvořit novou peněženku';

  @override
  String get addWalletCreateNewSubtitle =>
      'Okamžité nastavení pro každodenní útratu.';

  @override
  String get addWalletRecover => 'Obnovit peněženku';

  @override
  String get addWalletRecoverSubtitle => 'Obnov pomocí 12/24 seed slov.';

  @override
  String get addWalletSeedSignerSubtitle => 'Air-gapped podpisové zařízení DIY';

  @override
  String get addWalletKruxSubtitle =>
      'Open-source air-gapped podpisové zařízení';

  @override
  String get addWalletOther => 'Jiná peněženka';

  @override
  String get addWalletOtherSubtitle => 'QR kód, soubor nebo vložení';

  @override
  String get addWalletTrackSubtitle =>
      'Sleduj libovolnou Bitcoin adresu (jen pro čtení).';

  @override
  String addWalletImportDevice(String device) {
    return 'Importovat $device';
  }

  @override
  String get addWalletImportWallet => 'Importovat peněženku';

  @override
  String get btcSetupSubtitle =>
      'Vytvoř novou peněženku nebo obnov tu, kterou už máš.';

  @override
  String get btcSetupCreateSubtitle =>
      'Samostatná peněženka s novou obnovovací frází z 12 slov.';

  @override
  String get btcSetupRecoverTitle => 'Obnovit pomocí 12 slov';

  @override
  String get btcSetupRecoverSubtitle =>
      'Obnov svou Bitcoin peněženku pomocí obnovovací fráze.';

  @override
  String get btcSetupUnlockFirst => 'Před přidáním peněženky odemkni Kute.';

  @override
  String get btcSetupCreateFailed =>
      'Bitcoin peněženku se nepodařilo vytvořit. Zkontroluj název a zkus to znovu.';

  @override
  String get btcSetupCreateTitle => 'Vytvořit Bitcoin peněženku';

  @override
  String get btcSetupCreateBody =>
      'Posílej a přijímej Bitcoin se samostatnou obnovovací frází z 12 slov.';

  @override
  String get btcSetupBackupTitle => 'Zálohuj svých 12 slov';

  @override
  String get btcSetupBackupBody =>
      'Zapiš si je na bezpečné místo. Budeš je potřebovat k obnovení této peněženky.';

  @override
  String get btcSetupCreateOrRecover => 'Vytvořit nebo obnovit pomocí 12 slov';

  @override
  String get kuteTagline01 =>
      'Starý systém nebyl postavený pro tebe. Tak jsme postavili nový.';

  @override
  String get kuteTagline02 =>
      'Udělali z peněz něco složitého. My z nich děláme něco jednoduchého.';

  @override
  String get kuteTagline03 => 'K budování majetku nepotřebuješ ničí svolení.';

  @override
  String get kuteTagline04 => 'Tvoje peníze. Tvoje budoucnost. Tvoje pravidla.';

  @override
  String get kuteTagline05 =>
      'Vlastni dnes trochu. Zítra vlastni svou budoucnost.';

  @override
  String get kuteTagline06 =>
      'Přestaň si budoucnost pronajímat. Začni ji vlastnit.';

  @override
  String get kuteTagline07 => 'Budoucnost patří těm, kdo ji budují.';

  @override
  String get kuteTagline08 => 'Nejsi pozadu. Teprve začínáš.';

  @override
  String get kuteTagline09 => 'Velké věci začínají v malém.';

  @override
  String get kuteTagline10 => 'Nejtěžší je začít. A to už máš za sebou.';

  @override
  String get kuteTagline11 => 'Lepší dny nepřijdou samy. Ty je stavíš.';

  @override
  String get kuteTagline12 =>
      'Nejlepší čas začít byl včera. Druhý nejlepší je teď.';

  @override
  String get splashTagline => 'Změna začíná tebou';

  @override
  String get shareCodeTitle => 'Pozvi přátele a vydělávejte spolu';

  @override
  String get shareCodeStartUsing => 'Začít používat Kute';

  @override
  String get shareCodeSettingUp => 'Nastavuje se tvůj kód…';

  @override
  String get shareCodeTimedOut =>
      'Tvůj kód se vytváří. Kdykoli ho najdeš v Nastavení → Doporučovací program.';

  @override
  String get referrerCaptureInvalid =>
      'Tvůj kód pozvánky se nepodařilo ověřit. Pokud nějaký máš, zadej ho ručně.';

  @override
  String get referrerCodeNotFound =>
      'Tento kód jsme nenašli. Ověř si ho u kamaráda.';

  @override
  String get referrerCodeNetwork =>
      'Kód se nepodařilo ověřit. Zkontroluj připojení a zkus to znovu.';

  @override
  String referrerPartnerInvite(String tier) {
    return 'Partnerská pozvánka $tier';
  }

  @override
  String get referrerGotCode => 'Máš kód od kamaráda?';

  @override
  String get referrerCodeAdded => 'Kód přidán';

  @override
  String get referrerAddLater =>
      'Můžeš ho přidat i později v Nastavení → Doporučovací program (do 7 dní).';

  @override
  String get referrerSkip => 'Přeskočit, nemám kód';

  @override
  String get recoverBtcFailed =>
      'Bitcoin peněženku se nepodařilo obnovit. Zkontroluj 12 slov a zkus to znovu.';

  @override
  String get recoverOriginalAddressType => 'Původní typ adresy';

  @override
  String get recoverOriginalAddressTypeSubtitle =>
      'Vyber typ, který používala obnovovaná peněženka.';

  @override
  String recoverAddressesStartWith(String prefix) {
    return 'Adresy začínají na $prefix';
  }

  @override
  String recoverPasskeyCreated(String date) {
    return 'Vytvořeno $date';
  }

  @override
  String get recoverFoundOnDevice =>
      'Nalezeno v tomto zařízení. Před obnovením zkontroluj, že zůstatek odpovídá.';

  @override
  String get recoverOlderVersionSection => 'Ze starší verze v tomto telefonu';

  @override
  String get recoverOlderVersionWallet => 'Peněženka ze starší verze';

  @override
  String get recoverOlderVersionNeedsPin =>
      'Otevře se PINem, který ta verze používala';

  @override
  String get recoverOlderVersionIcloud => 'Uloženo v iCloud Keychain';

  @override
  String get recoverOlderVersionEnterPin =>
      'Zadejte PIN, který ta verze používala';

  @override
  String get recoverOlderVersionFailed => 'Tuto kopii se nepodařilo obnovit.';

  @override
  String get restoreRescueOfferBody =>
      'Kopie vašich peněženek ze starší verze Kute jsou stále v tomto telefonu. Použít je místo začínání znovu?';

  @override
  String get restoreRescueOfferConfirm => 'Použít uložené kopie';

  @override
  String recoverConfirmWallet(String wallet) {
    return 'Potvrď otevření peněženky $wallet.';
  }

  @override
  String get btcSetupCreateTitleShort => 'Vytvořit novou peněženku';

  @override
  String get btcSetupWalletNameHint => 'Název peněženky';

  @override
  String get salControlUnavailable =>
      'Toto ovládání není na této obrazovce dostupné.';

  @override
  String get salChatWith => 'Chat se Salem';

  @override
  String get salUnavailable => 'Sal teď není dostupný.';

  @override
  String get salDisclaimer =>
      'Faktické informace od AI. Nejde o investiční poradenství.';

  @override
  String get salAskQuestionHint => 'Polož otázku';

  @override
  String get salStopResponse => 'Zastavit odpověď';

  @override
  String get salSendQuestion => 'Odeslat otázku';

  @override
  String get salPrivateDetailsRemoved => 'Soukromé údaje odstraněny';

  @override
  String get salPrivateInputBlocked =>
      'Odstraň soukromé údaje, jako jsou adresy peněženek, obnovovací fráze, e-mailové adresy nebo částky na osobních účtech, a polož obecnou otázku.';

  @override
  String get salAlreadyAccepted =>
      'Tato otázka už byla přijata. Nevyčerpala další otázku z tvého denního limitu.';

  @override
  String get salResponseStopped => 'Odpověď zastavena.';

  @override
  String get salResponseStoppedEarly =>
      'Odpověď byla zastavena před dokončením.';

  @override
  String get salResetNextDaily => 'při dalším denním resetu';

  @override
  String salResetAt(String time, String day, String month) {
    return 'v $time dne $day. $month.';
  }

  @override
  String salDailyLimit(String reset) {
    return 'Dnešní otázky jsou vyčerpané. Limit se obnoví $reset. Trhy můžeš dál vyhledávat.';
  }

  @override
  String salRetryInMinutes(int minutes) {
    return 'asi za $minutes minut';
  }

  @override
  String get salRetryInAMinute => 'asi za minutu';

  @override
  String get salRetryInAMoment => 'za chvíli';

  @override
  String salRateLimited(String when) {
    return 'Limit otázek je zatím vyčerpaný. Zeptej se znovu $when.';
  }

  @override
  String get salCouldNotCompose =>
      'Promiň, teď se mi to nepodařilo dát dohromady. Zkusíš to přeformulovat?';

  @override
  String get salStubReceiveLightning =>
      'V Kute klepni na Přijmout a vyber výdajovou peněženku. Můžeš sdílet její Lightning adresu nebo QR kód. Chceš-li požádat o konkrétní částku, otevři „Další možnosti“, zvol „Požádat o konkrétní částku“, zadej částku a klepni na „Vytvořit žádost“. Žádost nebo QR kód sdílej s odesílatelem. Běžný Bitcoin, hardwarový nebo sledovací účet přijímá on-chain. Pro příjem přes Lightning vyber výdajovou peněženku.';

  @override
  String get salStubReceiveBitcoin =>
      'V Kute klepni na Přijmout a vyber účet, který má Bitcoin přijmout. Sdílej jeho Bitcoin adresu nebo QR kód s odesílatelem. Výdajová peněženka podporuje i Lightning. Běžný Bitcoin účet přijímá přímo on-chain.';

  @override
  String get salStubSendBuy =>
      'V Kute klepni na Přijmout a získej Bitcoin z jiné peněženky. Pro nákup klepni na Domů na Nákup a postupuj podle nákupu přes Cash App. Pro odeslání klepni na Odeslat, vyber zdrojový účet, zadej částku a pak naskenuj nebo vlož příjemce do pole „Odeslat na“. Zkontroluj cíl a poplatek a potvrď platbu. Běžné Bitcoin účty posílají on-chain. Výdajová peněženka podporuje i Lightning. Otevřením pozice na bitcoin v Investování se do peněženky žádný Bitcoin nedostane.';

  @override
  String get salStubWallets =>
      'Kute má výdajovou peněženku pro Bitcoin a Lightning. V Přidat účet volba „Bitcoin peněženka“ vytvoří samostatný on-chain účet s novou obnovovací frází z 12 slov, nebo obnoví existující frázi. Její záloha se zobrazuje samostatně v Seeds. Sledovací účty sledují Bitcoin bez ukládání podpisových klíčů. Všechna obnovovací slova drž v soukromí a zadávej je jen na obrazovce obnovení peněženky, nikdy ne Salovi.';

  @override
  String get salStubLimitOrder =>
      'Limitní pokyn nastavuje nejvyšší cenu, kterou zaplatíš při nákupu, nebo nejnižší cenu, kterou přijmeš při prodeji. Může se vyplnit jen částečně nebo vůbec, pokud trh této ceny nedosáhne.';

  @override
  String get salStubLeverage =>
      'Páka vytváří expozici větší než marže, která pozici drží. Zvětšuje zisky i ztráty. K likvidaci může dojít, když marže přestane splňovat udržovací požadavek trhu.';

  @override
  String get salStubFunding =>
      'Perpetuální kontrakty nemají splatnost. Platby fundingu mezi long a short pozicemi pomáhají držet cenu kontraktu blízko referenční ceny. Sazba i to, kdo platí, se mohou měnit.';

  @override
  String get salStubRecoveryPhrase =>
      'Obnovovací fráze umí obnovit přístup k peněžence. Kdokoli ji má, může peněženku ovládat. Drž ji v soukromí a nikdy ji nevkládej do Sala ani do chatu podpory.';

  @override
  String get salStubApy =>
      'APY vyjadřuje roční výnos včetně složeného úročení. Zobrazená sazba se může měnit a nezaručuje budoucí výnosy.';

  @override
  String get salStubPredictionMarket =>
      'Predikční trh obchoduje kontrakty navázané na určenou událost. Výsledek určují zveřejněná pravidla vyhodnocení trhu. Ceny odrážejí obchodní aktivitu a nejsou zárukou výsledku.';

  @override
  String get salStubStocksPerps =>
      'Akcie představuje vlastnický podíl ve společnosti. Perpetuální kontrakt je derivát bez splatnosti a může nést riziko fundingu a likvidace. Perpetuál navázaný na akcii nedává vlastnictví akcií společnosti.';

  @override
  String get salStubOffline =>
      'Sal teď nemůže získat aktuální veřejné informace. Zkus to brzy znovu. Obecnou otázku o typech pokynů, páce nebo predikčních trzích můžeš položit i tak.';

  @override
  String get salStubLiveUnavailable => 'Aktuální informace nejsou dostupné.';

  @override
  String searchNoResultsFor(String query) {
    return 'Žádné výsledky pro „$query“';
  }

  @override
  String get searchTypeToSearchMarkets => 'Piš a hledej trhy';

  @override
  String get searchMarketsHint => 'Hledat trhy';

  @override
  String get searchYourWallet => 'Hledat v peněžence';

  @override
  String get searchNoMatchingActivity => 'Žádná odpovídající aktivita';

  @override
  String searchYourPosition(String outcome) {
    return 'Tvoje pozice · $outcome';
  }

  @override
  String searchMoreWaysToTrade(int count, String ticker) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ještě $count způsobů, jak obchodovat $ticker',
      few: 'Ještě $count způsoby, jak obchodovat $ticker',
      one: 'Ještě 1 způsob, jak obchodovat $ticker',
    );
    return '$_temp0';
  }

  @override
  String get searchSearchingMarkets => 'Hledají se trhy…';

  @override
  String get searchFilterAll => 'Vše';

  @override
  String get searchSearching => 'Hledání…';

  @override
  String get salViewMarket => 'Zobrazit trh';

  @override
  String get salPredictionsMarket => 'Trh Predikcí';

  @override
  String get salMarket => 'Trh';

  @override
  String get salStockLinkedInvestingMarket =>
      'Trh Investování navázaný na akcie';

  @override
  String get salCryptoInvestingMarket => 'Krypto trh Investování';

  @override
  String get salSpotMarket => 'Spotový trh';

  @override
  String get salStockLinkedSpotMarket => 'Spotový trh navázaný na akcie';

  @override
  String get salInvestingMarket => 'Trh Investování';

  @override
  String salSemanticsLabel(String label) {
    return 'Sal. $label';
  }

  @override
  String get salSectionPublicActivity => 'Veřejná aktivita';

  @override
  String get salMarkPrice => 'Mark cena';

  @override
  String get salResolutionRules => 'Pravidla vyhodnocení';

  @override
  String get salStockLinkedDisclaimer =>
      'Produkt navázaný na akcie, ne vlastnictví podkladových akcií.';

  @override
  String salAsOf(String date) {
    return 'K $date';
  }

  @override
  String get salShowLess => 'Zobrazit méně';

  @override
  String salShowMore(int count) {
    return 'Zobrazit dalších $count';
  }

  @override
  String salTransactionDate(String date) {
    return 'Transakce: $date';
  }

  @override
  String salDisclosedDate(String date) {
    return 'Zveřejněno: $date';
  }

  @override
  String get salCouldNotOpenSource => 'Tento zdroj se nepodařilo otevřít.';

  @override
  String get tnPredictionWon => 'Predikce vyhrála';

  @override
  String get tnPredictionLost => 'Predikce prohrála';

  @override
  String get tnPredictionSettled => 'Predikce vypořádána';

  @override
  String get tnPredictionBought => 'Predikce koupena';

  @override
  String get tnPredictionSold => 'Predikce prodána';

  @override
  String get tnTradeClosedProfit => 'Obchod uzavřen se ziskem';

  @override
  String get tnTradeClosed => 'Obchod uzavřen';

  @override
  String get tnClosingFill => 'Uzavírací vyplnění';

  @override
  String get tnSettlementPayout => 'Výplata z vypořádání';

  @override
  String get tnPositionCostBasis => 'Pořizovací cena pozice';

  @override
  String get tnReturnLessCost => 'Výnos minus pořizovací cena';

  @override
  String get tnProfitDetails => 'Podrobnosti zisku';

  @override
  String get tnFeesMayAffect => 'Čistý zisk mohou ovlivnit další poplatky';

  @override
  String get tnResult => 'Výsledek';

  @override
  String get tnCheckClaimStatus => 'Stav vyzvednutí zkontroluj v Pozicích';

  @override
  String get tnNetProfit => 'Čistý zisk';

  @override
  String get tnTradingPnl => 'Obchodní zisky';

  @override
  String get tnAllTradingFees => 'Všechny obchodní poplatky';

  @override
  String get tnFunding => 'Přijatý / zaplacený funding';

  @override
  String get tnIncludes => 'Zahrnuje';

  @override
  String get tnIncludesAllCloses =>
      'Otevření, částečná uzavření a konečné uzavření';

  @override
  String get tnClosedPnlExchange => 'Uzavřené zisky (burza)';

  @override
  String get tnFillFee => 'Poplatek za vyplnění';

  @override
  String get tnFilledSize => 'Vyplněná velikost';

  @override
  String get tnFillPrice => 'Cena vyplnění';

  @override
  String get tnAccounting => 'Účtování';

  @override
  String get tnSeeTradeHistory =>
      'Všechny poplatky a funding najdeš v historii obchodů';

  @override
  String get tnClaimCredited => 'Vyzvednutí připsáno';

  @override
  String get tnAverageFillPrice => 'Průměrná cena vyplnění';

  @override
  String get tnTransaction => 'Transakce';

  @override
  String get tnFullPosition => 'Celá pozice';

  @override
  String get tnPrediction => 'Predikce';

  @override
  String txValueAtTx(String value, String change) {
    return 'Hodnota při transakci: $value  ($change %)';
  }

  @override
  String get txTypeToken => 'Token';

  @override
  String get txTypeOnChainWithdrawal => 'On-chain výběr';

  @override
  String get txTypeOnChain => 'On-chain';

  @override
  String get txTypeUnknown => 'Neznámé';

  @override
  String get openInvestPlacementFailed => 'Zadání se nezdařilo';

  @override
  String get openInvestUpdatingPosition => 'Aktualizuje se pozice…';

  @override
  String get openInvestOpenPredictions => 'Otevřené predikce';

  @override
  String get openInvestPositionsUnavailable => 'Pozice nedostupné';

  @override
  String get openInvestNoOpenPredictions => 'Žádné otevřené predikce';

  @override
  String get openInvestNoOpenInvestments => 'Žádné otevřené investice';

  @override
  String openInvestHeld(String amount) {
    return 'Drženo $amount';
  }

  @override
  String get walletNotFound => 'Peněženka nenalezena';

  @override
  String get settingsSupportInfo => 'Informace pro podporu';

  @override
  String get settingsAppVersion => 'Verze aplikace';

  @override
  String get settingsAffiliateId => 'Číslo uživatele';

  @override
  String get settingsAffiliateIdNotRegistered => 'Zatím neregistrováno';

  @override
  String get feeVendorLightningRouting => 'Lightning směrování';

  @override
  String liveSince(String time) {
    return 'od $time';
  }

  @override
  String get jadeBluetoothPermission =>
      'Oprávnění k Bluetooth zamítnuto. Povol ho v Nastavení.';

  @override
  String get jadeBluetoothOff =>
      'Bluetooth není dostupné. Zapni Bluetooth a zkus to znovu.';

  @override
  String get jadeScanFailed => 'Hledání přes Bluetooth selhalo. Zkus to znovu.';

  @override
  String get jadeDisconnected =>
      'Jade se odpojil. Připoj ho znovu a zkus to znovu.';

  @override
  String get jadePinAuthFailed => 'Ověření PINem selhalo. Zkus to znovu.';

  @override
  String get jadeNotConnected => 'Jade není připojený nebo ověřený';

  @override
  String get jadeCancelledOnDevice => 'Operace byla na zařízení Jade zrušena.';

  @override
  String get jadeBadParams =>
      'Do Jade byly odeslány neplatné parametry. Zkus to znovu.';

  @override
  String get jadeCommunicationError =>
      'Chyba komunikace s Jade. Připoj ho znovu.';

  @override
  String get jadeLocked => 'Jade není odemčený. Zadej PIN.';

  @override
  String get jadeWrongPin =>
      'Zadán chybný PIN. Pozor: 3 neúspěšné pokusy zařízení resetují.';

  @override
  String get jadeNotAJade =>
      'Zařízení není Blockstream Jade. Zkontroluj své zařízení.';

  @override
  String get jadeNotFound =>
      'Žádný Jade nenalezen. Zkontroluj:\n1. Jade je zapnutý\n2. Bluetooth je zapnuté na Jade i v telefonu\n\nTip: Xpub můžeš naskenovat i v režimu QR.';

  @override
  String get jadePinServerUnreachable =>
      'PIN server není dostupný. Zkontroluj internet nebo použij režim QR.';

  @override
  String get jadePinServerEmpty =>
      'PIN server vrátil prázdnou odpověď. Zkontroluj internetové připojení nebo zkus režim QR.';

  @override
  String get jadePinServerBlockstream =>
      'PIN server Blockstream není dostupný. Zkontroluj internetové připojení nebo použij režim QR.';

  @override
  String get betConfirmedAppearing =>
      'Potvrzeno. Zobrazuje se v tvých predikcích…';

  @override
  String get hlDepositArrivedPricesMoved =>
      'Tvůj vklad dorazil. Ceny se od potvrzení pohnuly. Pro zadání znovu otevři pokyn.';

  @override
  String get hlFundsTimeout => 'Prostředky nedorazily včas. Zkus to znovu.';

  @override
  String get betAutofireFundsTimeout =>
      'Tvé prostředky jsou v bezpečí na zůstatku Polymarket, ale predikci se nepodařilo zadat automaticky. Otevři Predikce a klepnutím ji zadej znovu. Mělo by to být okamžité.';

  @override
  String get betAutofireBookUnavailable =>
      'Polymarket nebyl k zadání predikce dostupný. Tvé prostředky jsou v bezpečí na zůstatku Polymarket. Zkus to znovu.';

  @override
  String get moveInvestingDepositsUnavailable =>
      'Vklady do Investování jsou dočasně nedostupné.';

  @override
  String get movePredictionsWalletNotReady =>
      'Peněženka Predikcí ještě není připravená.';

  @override
  String get predictionsUnreachableNothingSent =>
      'Predikce teď nejsou dostupné. Nic nebylo odesláno. Zkontrolujte připojení a zkuste to znovu.';

  @override
  String get moveDepositRouteUnavailable =>
      'Tato trasa vkladu je dočasně nedostupná. Zkus to později.';

  @override
  String get moveWalletNotReady =>
      'Peněženka ještě není připravená. Zkus to za chvíli.';

  @override
  String get moveSelectCurrency => 'Vybrat měnu';

  @override
  String get moveLedgerMakeFundsAvailable =>
      'Otevři Predikce a zvol Zpřístupnit prostředky pro potvrzení na Ledgeru.';

  @override
  String get moveEstimatedConversionCost => 'Odhadované náklady na převod';

  @override
  String get moveNotQuoted => 'Bez nabídky';

  @override
  String get moveCashAppMayCharge => 'Cash App může účtovat další poplatky.';

  @override
  String get moveAvailableCaption => 'k dispozici';

  @override
  String moveFeeAbout(String amount) {
    return 'Poplatek asi $amount';
  }

  @override
  String moveActionWithAmount(String action, String amount) {
    return '$action $amount';
  }

  @override
  String moveAmountFrom(String amount, String source) {
    return '$amount z $source';
  }

  @override
  String moveAmountTo(String amount, String destination) {
    return '$amount do $destination';
  }

  @override
  String get moveBankComingSoon => 'Bankovní převody už brzy.';

  @override
  String get moveShownBeforeSigning => 'Zobrazí se před podpisem';

  @override
  String get movePurchaseFee => 'Poplatek za nákup';

  @override
  String get moveAddFunds => 'Přidat prostředky';

  @override
  String get moveHintAWallet => 'peněženku';

  @override
  String moveHintTwo(String first, String second) {
    return '$first nebo $second';
  }

  @override
  String moveHintFrom(String list) {
    return 'Vyber, odkud peníze půjdou: $list.';
  }

  @override
  String get moveBuyFrom => 'Koupit z';

  @override
  String get moveMoveFrom => 'Přesunout z';

  @override
  String get moveMoveTo => 'Přesunout do';

  @override
  String get moveSelectedBadge => 'VYBRÁNO';

  @override
  String durationShortMinutes(int count) {
    return '$count min';
  }

  @override
  String get predictLiveRound => 'Živé kolo';

  @override
  String predictUpOrDown(String asset, int minutes) {
    return '$asset nahoru, nebo dolů $minutes min';
  }

  @override
  String predictTargetPrice(String price) {
    return 'Cíl $price';
  }

  @override
  String get predictPastRounds => 'Předchozí kola';

  @override
  String get predictNoOpenMarketsCategory =>
      'V této kategorii teď nejsou žádné otevřené trhy';

  @override
  String predictSharesCount(String count) {
    return '$count podílů';
  }

  @override
  String predictStartsIn(String time) {
    return 'Začíná za $time';
  }

  @override
  String predictLiveEndsIn(String time) {
    return 'Živě · Končí za $time';
  }

  @override
  String predictEndsIn(String time) {
    return 'Končí za $time';
  }

  @override
  String get predictYesChance => 'Šance na Ano';

  @override
  String predictOutcomeLeading(String outcome) {
    return 'Vede $outcome';
  }

  @override
  String get betSlipBalanceUpdating => 'Aktualizuje se zůstatek…';

  @override
  String betSlipAvailableAmount(String amount) {
    return 'K dispozici $amount';
  }

  @override
  String get betSlipAdvancedTitle => 'Pokročilá predikce';

  @override
  String betSlipLimitAt(String price) {
    return 'Limit · $price';
  }

  @override
  String get betSlipLimitExplainer =>
      'Čeká za tvou cenu, dokud se nevyplní nebo ho nezrušíš. Nemusí se vyplnit nikdy.';

  @override
  String betSlipMarketExplainer(String slippage) {
    return 'Vyplní se hned za aktuální tržní cenu. Pokud se cena před provedením pohne, zaplatíš až o $slippage % víc.';
  }

  @override
  String get slipExpertSettings => 'Expertní nastavení';

  @override
  String get betSlipEstimatedShares => 'Odhadované podíly';

  @override
  String get betSlipFromPredictions => 'Z Predikcí';

  @override
  String marketCardStartsIn(String time) {
    return 'Začíná za $time';
  }

  @override
  String marketCardStartsOn(String date) {
    return 'Začíná $date';
  }

  @override
  String get marketCardSoon => 'brzy';

  @override
  String get pmOrdersConnectLedger =>
      'Pro načtení pokynů propoj obchodování Predikcí s tímto Ledgerem.';

  @override
  String get pmOrdersCancelAllFailed =>
      'Všechny pokyny se nepodařilo zrušit. Zkus to znovu.';

  @override
  String get ordersCancelAll => 'Zrušit vše';

  @override
  String get betHistoryTitle => 'Historie predikcí';

  @override
  String get betHistoryEmpty => 'Zatím žádné predikce';

  @override
  String get betHistoryEmptyBody =>
      'Zde se zobrazí tvé zadané, vyhrané a prohrané predikce.';

  @override
  String groupNoMatchesIn(String title) {
    return 'Žádné shody v $title';
  }

  @override
  String groupSearchIn(String title) {
    return 'Hledat v $title';
  }

  @override
  String get clearRulesTitle => 'Pravidla trhu';

  @override
  String get clearRulesUnavailable =>
      'Úplná pravidla vyhodnocení se teď nepodařilo načíst. Pozici můžeš vymazat i tak.';

  @override
  String get marketResolved => 'Trh vyhodnocen';

  @override
  String get slipDependsOnPosition => 'Závisí na tvé otevřené pozici';

  @override
  String get slipEnterLimitPrice => 'Zadej limitní cenu.';

  @override
  String get slipEnterStartEndPrices => 'Zadej počáteční a koncovou cenu.';

  @override
  String get slipScaleMinOrders => 'Scale vyžaduje aspoň 2 pokyny.';

  @override
  String get slipTwapDurationRange =>
      'Doba trvání musí být mezi 5 minutami a 7 dny.';

  @override
  String get slipEnterTriggerPrice => 'Zadej spouštěcí cenu.';

  @override
  String get slipTpAboveEntry => 'Take-profit musí být nad vstupní cenou.';

  @override
  String get slipTpBelowEntry => 'Take-profit musí být pod vstupní cenou.';

  @override
  String get slipSlBelowEntry => 'Stop-loss musí být pod vstupní cenou.';

  @override
  String get slipSlAboveEntry => 'Stop-loss musí být nad vstupní cenou.';

  @override
  String get slipTrailingBelow100 => 'Zadej trailing vzdálenost pod 100 %.';

  @override
  String get slipEnterTrailingDistance => 'Zadej trailing vzdálenost.';

  @override
  String get slipEnterActivationPrice => 'Zadej aktivační cenu.';

  @override
  String slipYouHold(String size, String coin, String value) {
    return 'Držíš $size $coin ($value).';
  }

  @override
  String slipYouHoldNone(String coin) {
    return 'Nedržíš žádné $coin k prodeji.';
  }

  @override
  String get slipWaitingForPrice => 'Čeká se na cenu…';

  @override
  String slipAdvancedTitle(String side, String coin) {
    return '$side $coin · Pokročilé';
  }

  @override
  String get slipMarketOrder => 'Tržní pokyn';

  @override
  String get slipLimitOrder => 'Limitní pokyn';

  @override
  String get slipReduceOnly => 'Jen snížit';

  @override
  String get slipTakeProfitStopLoss => 'Take profit / stop loss';

  @override
  String get slipPostOnly => 'Jen post';

  @override
  String slipMaxSlippageSummary(String percent) {
    return 'Max. skluz $percent %';
  }

  @override
  String get slipScaleOrder => 'Scale pokyn';

  @override
  String get slipStopLimit => 'Stop limit';

  @override
  String get slipStopMarket => 'Stop market';

  @override
  String get slipTakeLimit => 'Take limit';

  @override
  String get slipTakeMarket => 'Take market';

  @override
  String get slipTwapOrder => 'TWAP pokyn';

  @override
  String get slipScale => 'Scale';

  @override
  String get slipProtectPosition => 'Chránit tuto pozici';

  @override
  String get slipAttachTrailing => 'Připojit trailing stop';

  @override
  String get slipTrailingExplainLong =>
      'Sleduje maximum a prodá pozici, když cena klesne o tvou vzdálenost. Zadá se hned po vyplnění pokynu.';

  @override
  String get slipTrailingExplainShort =>
      'Sleduje minimum a koupí pozici zpět, když cena stoupne o tvou vzdálenost. Zadá se hned po vyplnění pokynu.';

  @override
  String get slipPercent => 'Procenta';

  @override
  String get slipDistancePercent => 'Vzdálenost (%)';

  @override
  String get slipDistance => 'Vzdálenost';

  @override
  String get slipActivationPrice => 'Aktivační cena';

  @override
  String get slipStartFollowingAtPrice => 'Začít sledovat od ceny';

  @override
  String slipTrailingNotPlaced(String reason) {
    return 'Pokyn se vyplnil, ale trailing stop nebyl zadán: $reason';
  }

  @override
  String get slipCross => 'Křížová';

  @override
  String get slipIsolated => 'Izolovaná';

  @override
  String slipMaxLeverage(String leverage) {
    return 'Max. ${leverage}x';
  }

  @override
  String get slipIsolatedOnly =>
      'Jen izolovaná marže. Tento trh nepodporuje křížovou marži.';

  @override
  String slipHeld(String amount) {
    return 'Drženo: $amount';
  }

  @override
  String get slipTotalMargin => 'Celková marže';

  @override
  String get slipStartPrice => 'Počáteční cena';

  @override
  String get slipEndPrice => 'Koncová cena';

  @override
  String get slipNumberOfOrders => 'Počet pokynů';

  @override
  String get slipTwapMinutes => 'Doba trvání (minuty, min. 5)';

  @override
  String get slipRandomizeTiming => 'Náhodné časování dílčích pokynů';

  @override
  String get slipTriggerPrice => 'Spouštěcí cena';

  @override
  String get slipPostOnlyOption => 'Jen post (maker, ALO)';

  @override
  String get slipReduceOnlyOption => 'Jen snížit (nikdy neotevře novou pozici)';

  @override
  String get slipTimeInForce => 'Platnost pokynu';

  @override
  String get slipAttachTpSl => 'Připojit take-profit / stop-loss';

  @override
  String get slipTakeProfitPrice => 'Cena take-profit';

  @override
  String get slipStopLossPrice => 'Cena stop-loss';

  @override
  String get slipVerbBuys => 'koupí';

  @override
  String get slipVerbSells => 'prodá';

  @override
  String get slipVerbGoesLong => 'otevře long';

  @override
  String get slipVerbGoesShort => 'otevře short';

  @override
  String get slipMarginCross => 'křížovou';

  @override
  String get slipMarginIsolated => 'izolovanou';

  @override
  String slipLeverageSuffix(String leverage, String mode) {
    return ' s pákou ${leverage}x a $mode marží';
  }

  @override
  String get slipReduceSentence =>
      ' Může pozici jen snížit, nikdy ji neotevře.';

  @override
  String get slipTpSlSentence =>
      ' Je připojen take-profit a stop-loss, které pozici při dosažení uzavřou.';

  @override
  String slipAction(String verb, String coin, String leverage) {
    return '$verb $coin$leverage';
  }

  @override
  String slipSliceAction(String verb, String coin, String leverage) {
    return '$verb část $coin$leverage';
  }

  @override
  String slipExplainMarket(String slippage, String action, String extra) {
    return 'Provede se hned za nejlepší dostupnou cenu, nejvýš $slippage % od aktuální ceny. Pokyn $action.$extra';
  }

  @override
  String get slipTifIoc => ' Co se nevyplní okamžitě, se zruší.';

  @override
  String get slipTifAlo =>
      ' Vždy jen čeká v knize pokynů (post-only), takže platí poplatek pro makera.';

  @override
  String get slipTifGtc =>
      ' Čeká v knize pokynů, dokud se nevyplní nebo nezruší.';

  @override
  String slipExplainLimit(String price, String action, String extra) {
    return 'Čeká za $price a vyplní se jen za tuto nebo lepší cenu. Pokyn $action.$extra';
  }

  @override
  String slipExplainScale(
      int count, String start, String end, String action, String extra) {
    return 'Zadá $count limitních pokynů rozložených mezi $start a $end. Každý $action.$extra';
  }

  @override
  String slipExplainTwap(int minutes, String action, String extra) {
    return 'Rozdělí pokyn na malé tržní pokyny během $minutes minut a sleduje průměrnou cenu. Pokyn $action.$extra';
  }

  @override
  String slipExplainStopMarket(
      String coin, String trigger, String action, String extra) {
    return 'Počká, až se $coin bude obchodovat za $trigger, a pak pošle tržní pokyn, který $action.$extra';
  }

  @override
  String slipExplainStopLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return 'Počká, až se $coin bude obchodovat za $trigger, a pak zadá limitní pokyn za $limit, který $action.$extra';
  }

  @override
  String slipExplainTakeMarket(
      String coin, String trigger, String action, String extra) {
    return 'Vybere zisk: jakmile $coin dosáhne $trigger, tržní pokyn $action.$extra';
  }

  @override
  String slipExplainTakeLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return 'Vybere zisk: jakmile $coin dosáhne $trigger, limitní pokyn za $limit $action.$extra';
  }

  @override
  String get slipPositionValue => 'Hodnota pozice';

  @override
  String get slipEstLiquidation => 'Odhad likvidace';

  @override
  String get slipNotional => 'Nominální hodnota';

  @override
  String get slipEstEntry => 'Odhad vstupu';

  @override
  String get slipRange => 'Rozpětí';

  @override
  String slipLegsCount(int count) {
    return '$count částí';
  }

  @override
  String get slipOver => 'Během';

  @override
  String slipMinutesValue(int minutes) {
    return '$minutes min';
  }

  @override
  String get slipTrigger => 'Spouštěč';

  @override
  String get slipLiqNoteCross =>
      'Odhad z vlastního kapitálu účtu, tvé páky a udržovací marže Hyperliquid (polovina počáteční marže při maximální páce). Ovlivňují ho další pozice, poplatky a funding. Konečnou hodnotu určí platforma po provedení.';

  @override
  String get slipLiqNoteIsolated =>
      'Odhad z tvé marže, tvé páky a udržovací marže Hyperliquid (polovina počáteční marže při maximální páce). Ovlivňují ho poplatky, funding a pásma velkých pozic. Konečnou hodnotu určí platforma po provedení.';

  @override
  String slipWideSpread(String percent) {
    return 'Široký spread: $percent %. Tržní pokyny se tu mohou vyplnit znatelně daleko od střední ceny.';
  }

  @override
  String slipCtaLimit(String side, String coin) {
    return 'Zadat limit $side $coin';
  }

  @override
  String slipCtaScale(int count, String side) {
    return 'Zadat $count rozložených pokynů $side';
  }

  @override
  String slipCtaTwap(int minutes) {
    return 'Spustit TWAP · $minutes min';
  }

  @override
  String get slipCtaStop => 'Zadat stop pokyn';

  @override
  String get slipCtaTakeProfit => 'Zadat take-profit';

  @override
  String get closeMarketUnavailable => 'Trh nedostupný. Zkus to později.';

  @override
  String get closeOrderDetailsUnavailable =>
      'Podrobnosti pokynu pro tento trh nejsou dostupné.';

  @override
  String closeTitle(String coin) {
    return 'Uzavřít $coin';
  }

  @override
  String closeNowPercent(int percent) {
    return 'Uzavřít $percent % teď';
  }

  @override
  String get closeMarketCta => 'Uzavřít tržně';

  @override
  String get closeLimitCta => 'Uzavřít limitem';

  @override
  String get closeStopMarketCta => 'Uzavřít stop market';

  @override
  String get closeStopLimitCta => 'Uzavřít stop limit';

  @override
  String get closeTakeMarketCta => 'Uzavřít take market';

  @override
  String get closeTakeLimitCta => 'Uzavřít take limit';

  @override
  String get closeTwapCta => 'Uzavřít přes TWAP';

  @override
  String get closeTwapMinutes => 'Doba trvání (minuty, 5–10080)';

  @override
  String get trailingClose => 'Uzavřít';

  @override
  String get trailingFollowsLowBuys =>
      'Sleduje minimum a koupí, když cena stoupne o trailing vzdálenost.';

  @override
  String get trailingFollowsHighSells =>
      'Sleduje maximum a prodá, když cena klesne o trailing vzdálenost.';

  @override
  String get trailingDistance => 'Trailing vzdálenost';

  @override
  String get trailingDistanceUsd => 'Vzdálenost (USD)';

  @override
  String get trailingActivationPriceUsd => 'Aktivační cena (USD)';

  @override
  String get trailingPlace => 'Zadat trailing stop';

  @override
  String get hlOrdersEmpty =>
      'Žádné čekající pokyny.\nZde se zobrazí pokyny, které se nevyplní okamžitě.';

  @override
  String get hlOrdersStop => 'Stop';

  @override
  String get hlOrdersReduceOnly => 'Jen snížit';

  @override
  String get hlOrdersTrailingStopMarket => 'Trailing stop market';

  @override
  String get hlNoHistoryYet => 'Zatím žádná historie';

  @override
  String get hlClosePosition => 'Uzavřít pozici';

  @override
  String get hlLongsPayShorts => 'Longy platí shortům';

  @override
  String get hlShortsPayLongs => 'Shorty platí longům';

  @override
  String get hlChartEntry => 'Vstup';

  @override
  String get hlChartLiq => 'Likv.';

  @override
  String hlChartYourEntry(String price) {
    return 'Tvůj vstup $price';
  }

  @override
  String hlChartLiquidationCaption(String price) {
    return 'Likvidace $price';
  }

  @override
  String get hlPositionYouPutIn => 'Tvůj vklad';

  @override
  String hlPositionLeverage(String leverage) {
    return 'Páka ${leverage}x';
  }

  @override
  String get hlPositionNoLeverage => 'Bez páky';

  @override
  String hlPositionWorthNow(String amount) {
    return 'Teď má hodnotu $amount';
  }

  @override
  String hlPositionProfit(String amount, String percent) {
    return 'Zisk $amount ($percent)';
  }

  @override
  String hlPositionLoss(String amount, String percent) {
    return 'Ztráta $amount ($percent)';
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
  String get hlBuyLimit => 'Nákupní limit';

  @override
  String get hlSellLimit => 'Prodejní limit';

  @override
  String get hlOrderBookUnavailable => 'Kniha pokynů nedostupná';

  @override
  String get hlOrderBook => 'Kniha pokynů';

  @override
  String get hlEmptyBook => 'Prázdná kniha';

  @override
  String get hlSpread => 'Spread';

  @override
  String get hlRecentTrades => 'Nedávné obchody';

  @override
  String get hlWaitingNextTrade => 'Čeká se na další obchod';

  @override
  String get hlMark => 'Mark';

  @override
  String get hlOpenInterest => 'Otevřený zájem';

  @override
  String get hlFunding => 'Funding';

  @override
  String hlChartBoughtSize(String size) {
    return 'Koupeno $size';
  }

  @override
  String hlChartSoldSize(String size) {
    return 'Prodáno $size';
  }

  @override
  String get hlChartYouTraded => 'Tvůj obchod';

  @override
  String get hlChartYouBought => 'Tvůj nákup';

  @override
  String get hlChartYouSold => 'Tvůj prodej';

  @override
  String hlChartOpenedLong(String size) {
    return 'Otevřen long $size';
  }

  @override
  String hlChartOpenedShort(String size) {
    return 'Otevřen short $size';
  }

  @override
  String hlChartAddedLong(String size) {
    return 'Přidáno k long $size';
  }

  @override
  String hlChartAddedShort(String size) {
    return 'Přidáno k short $size';
  }

  @override
  String hlChartReducedLong(String size) {
    return 'Snížen long $size';
  }

  @override
  String hlChartReducedShort(String size) {
    return 'Snížen short $size';
  }

  @override
  String hlChartClosedLong(String size) {
    return 'Uzavřen long $size';
  }

  @override
  String hlChartClosedShort(String size) {
    return 'Uzavřen short $size';
  }

  @override
  String hlChartFlippedLong(String size) {
    return 'Otočeno na long $size';
  }

  @override
  String hlChartFlippedShort(String size) {
    return 'Otočeno na short $size';
  }

  @override
  String hlChartLiquidatedSize(String size) {
    return 'Zlikvidováno $size';
  }

  @override
  String get hlChartYouWentLong => 'Tady jsi otevřel long';

  @override
  String get hlChartYouWentShort => 'Tady jsi otevřel short';

  @override
  String get hlChartYouClosedHere => 'Tady jsi uzavřel';

  @override
  String get hlWithdrawalsUnavailable =>
      'Výběry jsou dočasně nedostupné. Zkus to později.';

  @override
  String get hlNoMarketsNow => 'Teď nejsou žádné trhy k zobrazení';

  @override
  String hlChartFillTitle(String action, String coin, String price) {
    return '$action$coin za $price';
  }

  @override
  String get ledgerSummaryOrder => 'Pokyn';

  @override
  String get ledgerSummaryReduceOnly => 'Jen snížit';

  @override
  String get ledgerSummaryTrailingDistance => 'Trailing vzdálenost';

  @override
  String get ledgerSummaryActivation => 'Aktivace';

  @override
  String get ledgerSummaryImmediately => 'Okamžitě';

  @override
  String get ledgerSummaryActivationFeeMax =>
      'Aktivační poplatek sítě (maximum)';

  @override
  String get ledgerActionMakeFundsAvailable =>
      'Zpřístupnit prostředky k výběru';

  @override
  String get ledgerActionWithdrawToBitcoin =>
      'Vybrat do Bitcoin peněženky v Ledgeru';

  @override
  String ledgerTrailingStopSubtitle(String side, String size) {
    return '$side · Trailing stop · $size';
  }

  @override
  String get ledgerFiveMinuteMarkets => '5minutové trhy';

  @override
  String get builderSetAmount => 'Nastavit částku';

  @override
  String get builderOrderNotPlaced => 'Pokyn se nepodařilo zadat.';

  @override
  String get builderBetNotPlaced => 'Predikci se nepodařilo zadat.';

  @override
  String get builderMarketGone => 'Tento trh už není dostupný.';

  @override
  String get builderStepBuild => 'Sestavit portfolio';

  @override
  String get builderStepAmounts => 'Nastavit částky';

  @override
  String get builderStepReview => 'Zkontrolovat a zadat';

  @override
  String get builderClearSearch => 'Vymazat hledání';

  @override
  String get builderSearchCoinsStocks => 'Hledat mince a akcie';

  @override
  String get builderNoMarketsNow => 'Teď žádné trhy.';

  @override
  String get builderNoMarketsFound => 'Nenalezeny žádné trhy.';

  @override
  String get builderMarketsLoadFailed =>
      'Trhy se nepodařilo načíst. Zkus to později.';

  @override
  String get builderSelectMarkets => 'Vybrat trhy';

  @override
  String builderContinueSelected(int count) {
    return 'Pokračovat · vybráno $count';
  }

  @override
  String get builderChooseMarkets => 'Vyber trhy a sestav si portfolio.';

  @override
  String get builderReviewPortfolio => 'Zkontrolovat portfolio';

  @override
  String builderEditAmountSemantics(String amount) {
    return 'Upravit částku, $amount';
  }

  @override
  String builderBuySpot(String coin) {
    return 'Koupit $coin · Spot';
  }

  @override
  String get builderRemoveMarket => 'Odebrat trh';

  @override
  String builderFailedCount(int count) {
    return '$count selhalo. Podrobnosti výše.';
  }

  @override
  String get builderAllPlaced => 'Vše bylo zadáno.';

  @override
  String builderAddToContinue(String amount) {
    return 'Pro pokračování přidej $amount.';
  }

  @override
  String builderPlacingProgress(int done, int total) {
    return 'Zadává se $done z $total';
  }

  @override
  String builderDoneOfTotal(int done, int total) {
    return '$done z $total';
  }

  @override
  String builderDepositTo(String pool) {
    return 'Vložit do $pool';
  }

  @override
  String builderPlacePredictions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zadat $count predikcí',
      few: 'Zadat $count predikce',
      one: 'Zadat 1 predikci',
    );
    return '$_temp0';
  }

  @override
  String builderPlaceOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zadat $count pokynů',
      few: 'Zadat $count pokyny',
      one: 'Zadat 1 pokyn',
    );
    return '$_temp0';
  }

  @override
  String builderAvailableIn(String amount, String pool) {
    return '$amount k dispozici v $pool';
  }

  @override
  String get importEnterXpub => 'Zadej xPub';

  @override
  String get importInvalidXpub => 'Neplatný formát rozšířeného veřejného klíče';

  @override
  String importAlreadyImported(String name) {
    return 'Tato peněženka je už importovaná jako \"$name\"';
  }

  @override
  String get importEnterAddress => 'Zadej Bitcoin adresu';

  @override
  String get importInvalidAddress => 'Neplatný formát Bitcoin adresy';

  @override
  String get pdfNotTaxShort => 'Není daňový doklad. Jen pro osobní orientaci.';

  @override
  String pdfPage(String number) {
    return 'Strana $number';
  }

  @override
  String pdfPageOf(String number, String count) {
    return 'Strana $number z $count';
  }

  @override
  String get pdfTotalReceived => 'Celkem přijato';

  @override
  String get pdfTotalSent => 'Celkem odesláno';

  @override
  String get pdfNetFlow => 'Čistý tok';

  @override
  String get pdfOpeningBalance => 'Počáteční zůstatek';

  @override
  String pdfBefore(String date) {
    return 'Před $date';
  }

  @override
  String get pdfStartOfHistory => 'Začátek historie';

  @override
  String get pdfClosingBalance => 'Konečný zůstatek';

  @override
  String get pdfOpeningPlusNet => 'Počáteční zůstatek plus čistý tok';

  @override
  String get pdfFeesPaid => 'Zaplacené poplatky';

  @override
  String pdfPlusVenueFees(String amount) {
    return 'Plus $amount poplatky platforem';
  }

  @override
  String get pdfInvestingRealizedPnl => 'Realizovaný zisk a ztráta Investování';

  @override
  String get pdfPredictionsNet => 'Predikce netto';

  @override
  String get pdfSellsClaimsMinusBets => 'Prodeje a vyzvednutí minus predikce';

  @override
  String get pdfPredictionsClaimed => 'Vyzvednuté predikce';

  @override
  String pdfPlacedInBets(String amount) {
    return '$amount v predikcích';
  }

  @override
  String get pdfLargestTransaction => 'Největší transakce';

  @override
  String get pdfSummary => 'Souhrn';

  @override
  String get pdfSummaryDesc =>
      'Souhrny za období, zůstatky, poplatky a realizované výsledky';

  @override
  String get pdfYearlyBreakdown => 'Roční rozpis';

  @override
  String get pdfYearlyDesc => 'Roční a čtvrtletní souhrny podle kategorie';

  @override
  String get pdfPortfolioOverview => 'Přehled portfolia';

  @override
  String get pdfPortfolioDesc => 'Rozložení peněženek a typů transakcí';

  @override
  String get pdfActivityAnalysis => 'Analýza aktivity';

  @override
  String get pdfActivityDesc => 'Vzorce objemu a klíčové ukazatele';

  @override
  String get pdfActivityLedger => 'Kniha aktivity';

  @override
  String get pdfLedgerDesc =>
      'Tabulky každého záznamu v období podle platformy';

  @override
  String get pdfActivityReport => 'Přehled aktivity';

  @override
  String pdfPeriodRange(String from, String to) {
    return '$from až $to';
  }

  @override
  String get pdfGenerated => 'Vytvořeno';

  @override
  String get pdfWallets => 'Peněženky';

  @override
  String get pdfTransactions => 'Transakce';

  @override
  String get pdfDays => 'Dny';

  @override
  String get pdfBtcPrice => 'Cena BTC';

  @override
  String get pdfExecutiveSummary => 'Shrnutí';

  @override
  String get pdfContents => 'Obsah';

  @override
  String pdfCoversOne(String venue) {
    return 'Zahrnuje $venue.';
  }

  @override
  String pdfCoversMany(String list, String last) {
    return 'Zahrnuje $list a $last.';
  }

  @override
  String get pdfYear => 'Rok';

  @override
  String get pdfReceived => 'Přijato';

  @override
  String get pdfReceivedUsd => 'Přijato (USD)';

  @override
  String get pdfSent => 'Odesláno';

  @override
  String get pdfSentUsd => 'Odesláno (USD)';

  @override
  String get pdfTxs => 'Tx';

  @override
  String get pdfCategory => 'Kategorie';

  @override
  String get pdfValueUsd => 'Hodnota (USD)';

  @override
  String get pdfShare => 'Podíl';

  @override
  String get pdfAnnualSummary => 'Roční souhrn';

  @override
  String pdfQuarterlyBreakdown(String year) {
    return 'Čtvrtletní rozpis ($year)';
  }

  @override
  String get pdfCategoryBreakdown => 'Rozpis podle kategorie';

  @override
  String get pdfNotTaxTitle => 'Není daňový doklad';

  @override
  String get pdfTaxAdvice =>
      'O povinnostech vykazování ve tvé jurisdikci se poraď s kvalifikovaným daňovým poradcem. Uvedené hodnoty transakcí nemusí odpovídat přesné fiat hodnotě v okamžiku každé transakce.';

  @override
  String get pdfNoActivity => 'Žádná aktivita';

  @override
  String get pdfNet => 'Netto';

  @override
  String get pdfWallet => 'Peněženka';

  @override
  String pdfAsOf(String date) {
    return 'K $date';
  }

  @override
  String get pdfWalletAllocation => 'Rozložení peněženek';

  @override
  String get pdfTransactionTypes => 'Typy transakcí';

  @override
  String get pdfWalletBreakdown => 'Rozpis peněženek';

  @override
  String get pdfType => 'Typ';

  @override
  String get pdfBalance => 'Zůstatek';

  @override
  String get pdfAllocation => 'Alokace';

  @override
  String get pdfWalletTracked => 'Sledovaná';

  @override
  String get pdfWalletHardware => 'Hardwarová';

  @override
  String get pdfWalletWatchOnly => 'Jen sledování';

  @override
  String get pdfWalletStandard => 'Standardní';

  @override
  String get pdfKeyMetrics => 'Klíčové ukazatele';

  @override
  String get pdfMostActiveWallet => 'Nejaktivnější peněženka';

  @override
  String get pdfMostActiveMonth => 'Nejaktivnější měsíc';

  @override
  String get pdfLargestReceive => 'Největší příjem';

  @override
  String get pdfLargestSend => 'Největší odeslání';

  @override
  String get pdfMedianTx => 'Medián velikosti tx';

  @override
  String get pdfActiveMonths => 'Aktivní měsíce';

  @override
  String get pdfActivityByDay => 'Aktivita podle dne';

  @override
  String pdfLedgerIntro(String from, String to) {
    return '$from až $to. Směny a bankovní objednávky ukazují obě aktiva. Jejich vypořádací převody jsou uvedeny zvlášť.';
  }

  @override
  String get pdfLedgerContinued => 'Kniha aktivity (pokračování)';

  @override
  String get pdfDate => 'Datum';

  @override
  String get pdfMarket => 'Trh';

  @override
  String get pdfDetails => 'Podrobnosti';

  @override
  String get pdfAmountUsd => 'Částka (USD)';

  @override
  String get pdfAmount => 'Částka';

  @override
  String get pdfRealizedPnl => 'Realizovaný zisk a ztráta';

  @override
  String get pdfFiatUsd => 'Fiat (USD)';

  @override
  String get pdfFee => 'Poplatek';

  @override
  String get pdfStatus => 'Stav';

  @override
  String get pdfNoBalanceData => 'Žádná data o zůstatku';

  @override
  String get pdfWeekdaysShort => 'Po,Út,St,Čt,Pá,So,Ne';

  @override
  String get pdfVenueInvesting => 'Investování (Hyperliquid)';

  @override
  String get pdfVenuePredictions => 'Predikce (Polymarket)';

  @override
  String get pdfOther => 'Ostatní';

  @override
  String pdfRowSent(String rail) {
    return '$rail odesláno';
  }

  @override
  String pdfRowReceived(String rail) {
    return '$rail přijato';
  }

  @override
  String pdfRowPurchase(String provider) {
    return 'Nákup $provider';
  }

  @override
  String pdfRowSwap(String provider) {
    return 'Směna $provider';
  }

  @override
  String get pdfRowUnclaimedDeposit => 'Nevyzvednutý vklad';

  @override
  String get pdfRowBankPurchase => 'Bankovní nákup';

  @override
  String get pdfRowBankWithdrawal => 'Bankovní výběr';

  @override
  String get pdfRowBitcoinDeposit => 'Vklad Bitcoinu';

  @override
  String get pdfRowPredictionsReceived => 'Predikce přijato';

  @override
  String get pdfRowPredictionsDeposit => 'Predikce vklad';

  @override
  String get pdfRowPredictionsWithdrawal => 'Predikce výběr';

  @override
  String get pdfRowPredictionsBuy => 'Predikce nákup';

  @override
  String get pdfRowPredictionsSell => 'Predikce prodej';

  @override
  String get pdfRowPredictionsClaim => 'Predikce vyzvednutí';

  @override
  String get pdfCatExchange => 'Směna';

  @override
  String get pdfStatusConfirmed => 'Potvrzeno';

  @override
  String get pdfStatusPending => 'Čeká';

  @override
  String get pdfStatusUnclaimed => 'Nevyzvednuto';

  @override
  String get pdfStatusCompleted => 'Dokončeno';

  @override
  String get pdfStatusFilled => 'Vyplněno';

  @override
  String get pdfStatusFailed => 'Selhalo';

  @override
  String pdfFillsFees(int count, String fees) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vyplnění',
      few: '$count vyplnění',
      one: '1 vyplnění',
    );
    return '$_temp0, poplatky $fees';
  }

  @override
  String pdfEntriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count záznamů',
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
      other: '$count tx',
      few: '$count tx',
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
      'Tento přehled slouží jen pro tvou orientaci. Není to daňový doklad a může být neúplný nebo nepřesný.';

  @override
  String pdfShareSubject(String disclaimer) {
    return 'Přehled aktivity kute. $disclaimer';
  }

  @override
  String get hlChartRangeMax => 'Max';

  @override
  String get hlBookPrice => 'Cena';

  @override
  String get hlBookSize => 'Velikost';

  @override
  String get hl24hHigh => 'Maximum 24 h';

  @override
  String get hl24hLow => 'Minimum 24 h';

  @override
  String get hl24hVolume => 'Objem 24 h';

  @override
  String hlFundingIn(int minutes) {
    return 'za $minutes min';
  }

  @override
  String hlFundingRateLine(String payer, String hourly, String annual) {
    return '$payer $hourly/h (≈ $annual ročně)';
  }

  @override
  String get chartIndFundingNote => 'Platby mezi long a short';

  @override
  String chartFundingNow(String hourly, String annual, String countdown) {
    return '$hourly/h (≈ $annual ročně) · $countdown';
  }

  @override
  String chartFundingCumulative(String value) {
    return 'Kumulativně $value';
  }

  @override
  String get chartFundingEmpty => 'Pro tato data není funding';

  @override
  String get chartFundingError => 'Funding se nepodařilo načíst';

  @override
  String get hlWideSpreadAck =>
      'Rozumím, že tento trh má teď velmi široký spread.';

  @override
  String hlTwapOver(String size, int minutes) {
    return 'TWAP · $size během $minutes min';
  }

  @override
  String get ledgerNoPositionsYet => 'Zatím žádné pozice';

  @override
  String get pdfFooterTagline =>
      'kute. Bitcoin peněženka ve tvé vlastní úschově.';

  @override
  String get psbtShareText => 'Podepiš tuto transakci';

  @override
  String get usdSendAddressUnsupported => 'Na tuto adresu nelze dolary poslat.';

  @override
  String get usdSendConvertedFromDollars => 'Převedeno z tvých dolarů';

  @override
  String get polyPillTrending => 'Trendy';

  @override
  String get polyPillBreaking => 'Aktuálně';

  @override
  String get polyPillNew => 'Nové';

  @override
  String get polyPillLive => 'Živě';

  @override
  String get polyPillPolitics => 'Politika';

  @override
  String get polyPillSports => 'Sport';

  @override
  String get polyPillCrypto => 'Krypto';

  @override
  String get polyPillEconomy => 'Ekonomika';

  @override
  String get polyPillWorld => 'Svět';

  @override
  String get polyPillMore => 'Více';

  @override
  String get polySubAll => 'Vše';

  @override
  String get polySub5m => '5 min';

  @override
  String get polySub15m => '15 min';

  @override
  String get polySub1h => '1 hodina';

  @override
  String get polySub4h => '4 hodiny';

  @override
  String get polySubDaily => 'Denně';

  @override
  String get polySubWeekly => 'Týdně';

  @override
  String get polySubMonthly => 'Měsíčně';

  @override
  String get polySubYearly => 'Ročně';

  @override
  String get polySubPreMarket => 'Před otevřením';

  @override
  String get polySubFutures => 'Futures';

  @override
  String get polySubFinance => 'Finance';

  @override
  String get polyPillEsports => 'Esport';

  @override
  String get polyPillGeopolitics => 'Geopolitika';

  @override
  String get polyPillTech => 'Technologie';

  @override
  String get polyPillCulture => 'Kultura';

  @override
  String get polyPillWeather => 'Počasí';

  @override
  String get polyPillMentions => 'Zmínky';

  @override
  String get polyPillElections => 'Volby';

  @override
  String get polyPillArt => 'Umění';

  @override
  String get polySubTargets => 'Cíle';

  @override
  String get polySubInstitutions => 'Instituce';

  @override
  String get polySubIndustry => 'Odvětví';

  @override
  String get polySubProtocolMetrics => 'Metriky protokolů';

  @override
  String get polySubStocks => 'Akcie';

  @override
  String get polySubEarnings => 'Výsledky firem';

  @override
  String get polySubIndices => 'Indexy';

  @override
  String get polySubCommodities => 'Komodity';

  @override
  String get polySubForex => 'Forex';

  @override
  String get polySubPrivates => 'Soukromé firmy';

  @override
  String get polySubAcquisitions => 'Akvizice';

  @override
  String get polySubIpos => 'IPO';

  @override
  String get polySubFedRates => 'Sazby Fedu';

  @override
  String get polySubPredictionMarkets => 'Predikční trhy';

  @override
  String get polySubTreasuries => 'Státní dluhopisy';

  @override
  String get polySubKpis => 'KPI';

  @override
  String get polySubTemperature => 'Teplota';

  @override
  String get polySubPrecipitation => 'Srážky';

  @override
  String get polySubDrought => 'Sucho';

  @override
  String get polySubGlobal => 'Globální';

  @override
  String get polySubTornadoes => 'Tornáda';

  @override
  String get polySubHurricanes => 'Hurikány';

  @override
  String get polySubEarthquakes => 'Zemětřesení';

  @override
  String get polySubVolcanoes => 'Sopky';

  @override
  String get polySubPandemics => 'Pandemie';

  @override
  String get polySportSoccer => 'Fotbal';

  @override
  String get polySportTennis => 'Tenis';

  @override
  String get polySportCricket => 'Kriket';

  @override
  String get polySportBasketball => 'Basketbal';

  @override
  String get polySportBaseball => 'Baseball';

  @override
  String get polySportFootball => 'Americký fotbal';

  @override
  String get polySportHockey => 'Hokej';

  @override
  String get polySportRugby => 'Ragby';

  @override
  String get polySportTableTennis => 'Stolní tenis';

  @override
  String get polySportDarts => 'Šipky';

  @override
  String get polySportVolleyball => 'Volejbal';

  @override
  String get polySportHandball => 'Házená';

  @override
  String get polySportGolf => 'Golf';

  @override
  String get polySportCombat => 'Bojové sporty';

  @override
  String get polySportMotorsports => 'Motorsport';

  @override
  String get polySportCycling => 'Cyklistika';

  @override
  String get polySportChess => 'Šachy';

  @override
  String get polyDayTomorrow => 'Zítra';

  @override
  String get polyMoreTitle => 'Všechny kategorie';

  @override
  String get polyStatsTitle => 'Statistiky';

  @override
  String get polyStatEnds => 'Končí';

  @override
  String get polyStatEnded => 'Skončilo';

  @override
  String get polyRulesAndResolution => 'Pravidla a vyhodnocení';

  @override
  String polyCardMoveToday(String move) {
    return '$move dnes';
  }

  @override
  String polyCardMoreOutcomes(int count) {
    return '+$count dalších';
  }

  @override
  String polyCardMarkets(int count) {
    return 'Trhy: $count';
  }

  @override
  String polyCardVolume(String amount) {
    return 'Objem $amount';
  }

  @override
  String get polyCountSoFar => 'Zatím';

  @override
  String get polyCountNow => 'Teď';

  @override
  String get polyMapRepublican => 'Republikáni';

  @override
  String get polyMapDemocratic => 'Demokraté';

  @override
  String get polyMapIndependent => 'Nezávislí';

  @override
  String get polyMapNotRepublican => 'Nikoli republikáni';

  @override
  String get polyMapNotDemocratic => 'Nikoli demokraté';

  @override
  String polyMapRepublicansFavoured(int count, int total) {
    return 'Republikáni vedou v $count z $total států';
  }

  @override
  String polyMapDemocratsFavoured(int count, int total) {
    return 'Demokraté vedou v $count z $total států';
  }

  @override
  String polyMapYesLeads(int count, int total) {
    return '„Ano“ vede v $count z $total států';
  }

  @override
  String get polyMapNoMarket => 'Žádný otevřený trh';

  @override
  String get polyMapChanceOfYes => 'Šance na „Ano“';

  @override
  String get polyMapTapToBuild => 'Klepni na státy a sestav si svou mapu';

  @override
  String get polyMapMostLikely => 'Nejpravděpodobnější mapa';

  @override
  String get polyMapYourMap => 'Tvoje mapa';

  @override
  String get polyMapNoSuchMap => 'Pro tuto mapu není žádný trh';

  @override
  String get polyMapBackToMostLikely => 'Zpět na nejpravděpodobnější mapu';

  @override
  String polyMapStatePick(String state, String side) {
    return '$state: $side na tvé mapě';
  }

  @override
  String get polyPillWatchlist => 'Sledované';

  @override
  String get polyWatchlistAdd => 'Přidat do sledovaných';

  @override
  String get polyWatchlistRemove => 'Odebrat ze sledovaných';

  @override
  String get hlWatchlistCreate => 'Vytvořit seznam sledovaných';

  @override
  String get hlWatchlistCreateHint =>
      'Vyberte trhy, které sledujete. Investování se bude otevírat na nich.';

  @override
  String get livestreamInMiniPlayer => 'Přehrává se v mini přehrávači';

  @override
  String polyLivePossession(String team) {
    return '$team má míč';
  }

  @override
  String get polyMomentumTitle => 'Momentum';

  @override
  String polyPressureLabel(String team) {
    return 'Tlak: $team';
  }

  @override
  String polyPressureCaption(String points, String minutes) {
    return 'Odvozeno jen z tržních cen: šance na výhru vzrostla o $points bodů za $minutes min beze změny skóre.';
  }

  @override
  String polyPressureCaptionTotals(String points, String minutes) {
    return 'Odvozeno jen z tržních cen: šance na výhru vzrostla o $points bodů za $minutes min beze změny skóre a roste i cena Více.';
  }

  @override
  String polyMapsEarlier(String score) {
    return 'Předchozí mapy $score';
  }

  @override
  String get polyGameMoneyline => 'Vítěz';

  @override
  String get polyGameSpread => 'Handicap';

  @override
  String get polyGameTotal => 'Celkem';

  @override
  String get polyMoreMarkets => 'Další trhy';

  @override
  String get polyGroupHalves => 'Poločasy';

  @override
  String get polyGroupQuarters => 'Čtvrtiny';

  @override
  String get polySubStreams => 'Přenosy';

  @override
  String polyGameInPlayDelay(String seconds) {
    return 'Během živého zápasu čekají pokyny $seconds s, než se dostanou do knihy.';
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
  String get polyMarkerCorrection => 'Skóre opraveno';

  @override
  String get polyMarkerFinal => 'Konec';

  @override
  String polyMarkerFinalOn(String date) {
    return 'Konec · $date';
  }

  @override
  String polyKickoffToday(String time) {
    return 'Dnes $time';
  }

  @override
  String polyKickoffTomorrow(String time) {
    return 'Zítra $time';
  }

  @override
  String polyPosEndsTodayAt(String time) {
    return 'Končí dnes v $time';
  }

  @override
  String polyPosEndsTomorrowAt(String time) {
    return 'Končí zítra v $time';
  }

  @override
  String polyKickoffStartsInMinutes(int minutes) {
    return 'Začíná za $minutes min';
  }

  @override
  String get polyMarkerHalfTime => 'Poločas';

  @override
  String get polyMarkerSecondHalf => '2. poločas';

  @override
  String get polyMarkerFullTime => 'Konec zápasu';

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
    return 'Mapa $number vyhrána';
  }

  @override
  String polyMarkerMapWonBy(String number, String team) {
    return 'Mapa $number pro $team';
  }

  @override
  String polyMarkerApprox(String label) {
    return '$label (čas přibližný)';
  }

  @override
  String get livestreamMiniPlayer => 'Mini přehrávač';

  @override
  String livestreamOnHost(String host) {
    return 'Živě na $host';
  }

  @override
  String livestreamNowPlaying(String title) {
    return 'Právě hraje: $title';
  }

  @override
  String get hlPillTrending => 'Trendy';

  @override
  String get hlKindAll => 'Vše';

  @override
  String get comboCombineTitle => 'Spojit do jedné predikce';

  @override
  String get comboCombineSubtitle =>
      'Jedna částka. Vyhrát musí každá část, za vyšší výplatu.';

  @override
  String get comboStake => 'Částka';

  @override
  String get comboGettingPrice => 'Získává se cena';

  @override
  String get comboPaysIfAllWin => 'Vyplatí, pokud vyhraje každá část';

  @override
  String get comboMultiplier => 'Násobitel';

  @override
  String comboPriceValidFor(int seconds) {
    return 'Cena platí $seconds s';
  }

  @override
  String get comboRefreshingPrice => 'Obnovuje se cena';

  @override
  String get comboGetNewPrice => 'Získat novou cenu';

  @override
  String get comboNoPrice =>
      'Pro tuto kombinaci teď není cena. Zkus jinou částku nebo jiné části.';

  @override
  String get comboPriceFailed => 'Cenu se nepodařilo získat. Zkus to znovu.';

  @override
  String get comboTooManyPrices =>
      'Příliš mnoho dotazů na cenu. Počkej minutu a zkus to znovu.';

  @override
  String get comboPlace => 'Zadat kombinaci';

  @override
  String get comboPlaced => 'Kombinace zadána';

  @override
  String comboPlacedBody(String amount) {
    return 'Vyplatí $amount, pokud vyhraje každá část.';
  }

  @override
  String get comboSettling =>
      'Tvoje kombinace se vypořádává. Budeme to dál kontrolovat.';

  @override
  String get comboDeclined =>
      'Cena byla stažena dřív, než se kombinace vyplnila. Nic nebylo utraceno.';

  @override
  String get comboPriceChanged =>
      'Cena se změnila. Zkontroluj novou cenu a potvrď znovu.';

  @override
  String get comboStillSettling =>
      'Dřívější kombinace se ještě vypořádává. Zkus to za chvíli.';

  @override
  String comboLegsLabel(int count) {
    return 'Kombinace · $count částí';
  }

  @override
  String stepUpReasonCombo(int count) {
    return 'Potvrď kombinaci o $count částech';
  }

  @override
  String get stepUpReasonComboClose => 'Potvrď uzavření kombinace';

  @override
  String get combosTitle => 'Kombinace';

  @override
  String get comboPotentialPayout => 'Možná výplata';

  @override
  String get comboEstimatedValue => 'Odhad hodnoty';

  @override
  String get comboEstimateNote =>
      'Odhad z cen jednotlivých částí. Přesná cena se zobrazí při uzavření.';

  @override
  String comboLegsSettled(int settled, int total) {
    return 'Vypořádáno $settled z $total částí';
  }

  @override
  String get comboLegWon => 'Výhra';

  @override
  String get comboLegLost => 'Prohra';

  @override
  String get comboLegOpen => 'Otevřené';

  @override
  String get comboLegVoid => 'Neplatné';

  @override
  String get comboLegs => 'Části';

  @override
  String get comboChartEstimate => 'Odhad hodnoty v čase';

  @override
  String get comboChartUnavailable => 'Pro tuto kombinaci zatím není graf';

  @override
  String get comboClose => 'Uzavřít kombinaci';

  @override
  String comboCloseFor(String amount) {
    return 'Dostaneš $amount';
  }

  @override
  String get comboCloseExact => 'Přesná částka po poplatcích';

  @override
  String comboClosed(String amount) {
    return 'Kombinace uzavřena za $amount';
  }

  @override
  String get comboNoBuyers =>
      'Tuto kombinaci teď nikdo nekupuje. Zkus to později.';

  @override
  String comboClaim(String amount) {
    return 'Vyzvednout $amount';
  }

  @override
  String get comboLost => 'Tato kombinace prohrála';

  @override
  String get hlOrdersEndedTitle => 'Ukončeno Hyperliquid';

  @override
  String get hlOrderEndedMargin =>
      'Zrušeno: nebylo dost marže na jeho udržení.';

  @override
  String get hlOrderEndedReduceOnly =>
      'Zrušeno: mohl jen zmenšit pozici, která už neexistuje.';

  @override
  String get hlOrderEndedSibling =>
      'Zrušeno: vyplnil se jeho párový take-profit nebo stop-loss.';

  @override
  String get hlOrderEndedOiCap =>
      'Zrušeno: tento trh dosáhl limitu otevřeného zájmu.';

  @override
  String get hlOrderEndedDelisted => 'Zrušeno: tento trh byl stažen.';

  @override
  String get hlOrderEndedLiquidated => 'Zrušeno: pozice byla zlikvidována.';

  @override
  String get hlOrderEndedSelfTrade =>
      'Zrušeno: obchodoval by proti jinému tvému pokynu.';

  @override
  String get hlOrderEndedScheduled => 'Zrušeno plánovaným zrušením.';

  @override
  String get hlOrderEndedTriggered =>
      'Spuštěno: cena byla dosažena a pokyn odeslán.';

  @override
  String get hlOrderEndedRejected => 'Odmítnuto Hyperliquid.';

  @override
  String get hlOrderEndedOther => 'Ukončeno Hyperliquid.';

  @override
  String hlBannerFilled(String coin) {
    return 'Pokyn $coin vyplněn';
  }

  @override
  String hlBannerTakeProfit(String coin) {
    return 'Take-profit $coin spuštěn';
  }

  @override
  String hlBannerStopLoss(String coin) {
    return 'Stop-loss $coin spuštěn';
  }

  @override
  String hlBannerTriggered(String coin) {
    return 'Podmíněný pokyn $coin odeslán';
  }

  @override
  String hlBannerLiquidated(String coin) {
    return 'Tvoje pozice $coin byla zlikvidována';
  }

  @override
  String hlBannerLiquidationRisk(String coin, String distance, String price) {
    return '$coin je $distance od likvidační ceny ($price). Přidej marži nebo sniž pozici.';
  }

  @override
  String hlBannerFunding(String coin, String amount) {
    return 'Funding $coin je vysoký: tvoje pozice platí asi $amount denně.';
  }

  @override
  String hlBannerOrderCancelled(String coin, String reason) {
    return 'Pokyn $coin: $reason';
  }

  @override
  String hlNextFundingPay(String time, String amount) {
    return 'Další funding za $time: zaplatíš asi $amount';
  }

  @override
  String hlNextFundingReceive(String time, String amount) {
    return 'Další funding za $time: dostaneš asi $amount';
  }

  @override
  String hlMinutesShort(int count) {
    return '$count min';
  }

  @override
  String hlBannerTakeProfitNear(String coin, String distance, String price) {
    return '$coin je $distance od tvé ceny take-profit ($price).';
  }

  @override
  String hlBannerStopLossNear(String coin, String distance, String price) {
    return '$coin je $distance od tvé ceny stop-loss ($price).';
  }

  @override
  String get hlLayerPressure => 'Tlak nákupů/prodejů';

  @override
  String get hlLayerPressureNote =>
      'Podíl nakoupeného a prodaného za posledních 5 minut';

  @override
  String get hlLayerBigTrades => 'Velké obchody';

  @override
  String get hlLayerBigTradesNote =>
      'Neobvykle velké obchody od otevření grafu';

  @override
  String get hlLayerOi => 'Signál otevřeného zájmu';

  @override
  String get hlLayerOiNote =>
      'Zobrazí se po 10 minutách na grafu, když se prudce pohne';

  @override
  String get hlLayerCrowd => 'Úrovně z Predikcí';

  @override
  String get hlLayerCrowdNote => 'Šance na dosažení ceny podle Predikcí';

  @override
  String get hlLayerMacro => 'Termíny Fedu a inflace';

  @override
  String get hlLayerMacroNote =>
      'Příští rozhodnutí Fedu a zpráva o inflaci v USA';

  @override
  String hlChartCrowdLevel(String percent, String date) {
    return '$percent do $date';
  }

  @override
  String get hlChartFedDecision => 'Rozhodnutí Fedu';

  @override
  String get hlChartUsInflation => 'Inflace v USA';

  @override
  String hlChartOiRising(String percent, int minutes) {
    return 'Otevřený zájem roste: $percent za $minutes min';
  }

  @override
  String hlChartOiFalling(String percent, int minutes) {
    return 'Otevřený zájem klesá: $percent za $minutes min';
  }

  @override
  String get hlMarginAdd => 'Přidat marži';

  @override
  String get hlMarginRemove => 'Odebrat marži';

  @override
  String get hlMarginAddExplain =>
      'Víc marže posune likvidační cenu dál. Bere se z tvé dostupné hotovosti.';

  @override
  String get hlMarginRemoveExplain =>
      'Méně marže posune likvidační cenu blíž. Vrací se do tvé dostupné hotovosti.';

  @override
  String hlMarginCanAdd(String amount) {
    return 'K dispozici: $amount';
  }

  @override
  String hlMarginCanRemove(String amount) {
    return 'Lze odebrat: $amount';
  }

  @override
  String get hlMarginLeverageAfter => 'Páka poté';

  @override
  String get hlMarginTooMuch => 'To je víc, než můžeš přesunout.';

  @override
  String get hlMarginAdded => 'Marže přidána';

  @override
  String get hlMarginRemoved => 'Marže odebrána';

  @override
  String hlMarginStepUp(String coin) {
    return 'Změnit marži u $coin';
  }

  @override
  String get hlPositionMoney => 'Tvoje peníze v pozici';

  @override
  String get hlIfYouCloseNow => 'Když zavřeš teď';

  @override
  String get hlMargin => 'Marže';

  @override
  String get hlPositionSizeExplain =>
      'Velikost pozice je částka, kterou ovládáš s pákou, ne tvoje peníze. Po zavření dostaneš zpět marži plus zisk nebo ztrátu.';

  @override
  String get hlLiquidation => 'Likvidace';

  @override
  String hlLiqAway(String percent) {
    return 'vzdálenost $percent';
  }

  @override
  String get hlNoLiquidationPrice => 'Bez likvidační ceny';

  @override
  String get hlMarginModeAdd => 'Přidat';

  @override
  String get hlMarginModeRemove => 'Odebrat';

  @override
  String hlMarginAddTitle(String coin) {
    return 'Přidat marži k $coin';
  }

  @override
  String hlMarginRemoveTitle(String coin) {
    return 'Odebrat marži z $coin';
  }

  @override
  String hlMarginAddSummary(String amount) {
    return 'Přidá $amount z tvého zůstatku Investování do této pozice.';
  }

  @override
  String hlMarginRemoveSummary(String amount) {
    return 'Vezme $amount z této pozice zpět do tvého zůstatku Investování.';
  }

  @override
  String hlMarginLiqMoves(String from, String to) {
    return 'Likvidační cena se posune z $from na $to.';
  }

  @override
  String hlMarginCashMoves(String from, String to) {
    return 'Tvůj zůstatek Investování se změní z $from na $to.';
  }

  @override
  String hlSlipChangesPosition(String coin) {
    return 'Tím se změní i páka a režim marže tvé otevřené pozice $coin.';
  }

  @override
  String hlSlipOiCapWarning(String coin) {
    return '$coin je na limitu otevřeného zájmu. Pokyny, které pozici zvětšují, mohou být odmítnuty. Snížení nebo uzavření stále funguje.';
  }

  @override
  String get hlRejectTick =>
      'Cena neodpovídá cenovým krokům tohoto trhu. Zkus zaokrouhlenou cenu.';

  @override
  String get hlRejectMinNotional => 'Pokyny musí mít hodnotu aspoň \$10.';

  @override
  String get hlRejectReduceOnly =>
      'Tento pokyn může pozici jen zmenšit, ale zvětšil by ji. Pozice už možná je uzavřená.';

  @override
  String get hlRejectPostOnly =>
      'Post-only pokyn nemůže obchodovat okamžitě. Posuň cenu dál od trhu.';

  @override
  String get hlRejectNoLiquidity =>
      'Za tuto cenu nebylo s kým obchodovat. Zkus to znovu nebo povol větší skluz.';

  @override
  String get hlRejectTpsl =>
      'Cena take-profit nebo stop-loss je na špatné straně aktuální ceny.';

  @override
  String get hlRejectOiCap =>
      'Tento trh je na limitu otevřeného zájmu, takže zvětšování pozic je pozastavené. Snížit nebo uzavřít můžeš i tak.';

  @override
  String get hlRejectOracle => 'Tato cena je příliš daleko od tržní ceny.';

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
  String get investingDeposit => 'Vklad do Investování';

  @override
  String get predictionsDeposit => 'Vklad do Predikcí';

  @override
  String get walletActionsTitle => 'Finanční centrum';

  @override
  String portfolioCategoryShare(String percent) {
    return '$percent z celku';
  }

  @override
  String get shareHeaderLabel => 'Poslat kamarádovi';

  @override
  String get bragPositionAction => 'Pochlub se touto pozicí';

  @override
  String get bragPositionActionSub => 'Karta s tvým výsledkem';

  @override
  String get bragPortfolioAction => 'Pochlub se svým portfoliem';

  @override
  String get bragBarLabel => 'Sdílej a chlub se';

  @override
  String get bragPortfolioBarLabel => 'Sdílej portfolio';

  @override
  String get bragPnlBarLabel => 'Sdílej zisky';

  @override
  String get bragMyPnl => 'Moje zisky';

  @override
  String bragShareText(String title, String link) {
    return '$title na Kute $link';
  }

  @override
  String get bragMyPortfolio => 'Moje portfolio';

  @override
  String bragHoldingsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count dalších',
      few: '+$count další',
      one: '+$count další',
    );
    return '$_temp0';
  }

  @override
  String get bragCodeLabel => 'Kód';

  @override
  String get bragSinceYouBought => 'Od nákupu';

  @override
  String get bragAboutIt => 'Pochlub se tím';

  @override
  String get positionShareCardSub => 'Pošli trh nebo se pochlub výsledkem';

  @override
  String get recoverYourAccountTitle => 'Obnov svůj účet';

  @override
  String get barNeedAmount => 'Zadej částku';

  @override
  String get barNeedLowerAmount => 'Sniž částku';

  @override
  String get barNeedRaiseAmount => 'Zvyš částku';

  @override
  String get barNeedRecipient => 'Přidej příjemce';

  @override
  String get barNeedNetwork => 'Vyber síť';

  @override
  String get barNeedCoin => 'Vyber minci';

  @override
  String get barNeedAddress => 'Vlož adresu';

  @override
  String get barNeedValidAddress => 'Zkontroluj adresu';

  @override
  String get barNeedTick => 'Pro pokračování zaškrtni políčko';

  @override
  String get barNeedPin => 'Zadej svůj 6místný PIN';

  @override
  String get barNeedPinAgain => 'Zadej PIN znovu';

  @override
  String get barNeedPinCreate => 'Vytvoř';

  @override
  String get barNeedName => 'Zadej jméno';

  @override
  String get barNeedCode => 'Zadej kód';

  @override
  String get barNeedPhrase => 'Zadej svých 12 slov';

  @override
  String get passkeyChoiceHaveWallet => 'Už mám peněženku';

  @override
  String get startLogIn => 'Přihlásit se';

  @override
  String get logInChoiceDescription => 'Vyber, jak otevřeš svou peněženku.';

  @override
  String get logInWithWords => 'Použij svých 12 slov';

  @override
  String get barNeedPublicKey => 'Vlož veřejný klíč';

  @override
  String get barNeedNote => 'Napiš poznámku';

  @override
  String get barNeedFee => 'Vyber poplatek';

  @override
  String get barNeedPrice => 'Načítáme cenu…';

  @override
  String get barNeedOption => 'Vyber možnost';

  @override
  String get barNeedWallet => 'Vyber peněženku';

  @override
  String get barNeedCheckAmount => 'Zkontroluj částku';

  @override
  String get barNeedWait => 'Okamžik…';

  @override
  String get searchPredictionsOrManageAi => 'Hledej predikce nebo spravuj s AI';

  @override
  String get searchInvestmentsOrManageAi =>
      'Hledej investice nebo spravuj s AI';

  @override
  String get searchOrManageAi => 'Hledej nebo spravuj s AI';

  @override
  String get connectOwnAiTitle => 'Připoj vlastní AI';

  @override
  String get connectOwnAiSubtitle =>
      'Nech Claude, ChatGPT nebo Grok spravovat tvou peněženku';

  @override
  String get financialHubAndSettings => 'Finanční centrum a nastavení';

  @override
  String get portfolioStatsActive => 'Aktivní';

  @override
  String get portfolioStatsHistoric => 'Historie';

  @override
  String get portfolioStatAtStake => 'Vložená částka';

  @override
  String get portfolioProfitLoss => 'Zisky';

  @override
  String slipCtaAddTo(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Navýšit pozici long · $amount',
        'other': 'Navýšit pozici short · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaReduce(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Snížit pozici long · $amount',
        'other': 'Snížit pozici short · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaClose(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Zavřít pozici long',
        'other': 'Zavřít pozici short',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaFlip(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Otočit na long · $amount',
        'other': 'Otočit na short · $amount',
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
            'Držíte pozici long o velikosti $size $coin — tímto ji navýšíte',
        'other':
            'Držíte pozici short o velikosti $size $coin — tímto ji navýšíte',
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
            'Držíte pozici long o velikosti $size $coin — tímto ji snížíte na $remaining $coin',
        'other':
            'Držíte pozici short o velikosti $size $coin — tímto ji snížíte na $remaining $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionCloses(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Držíte pozici long o velikosti $size $coin — tímto ji zavřete',
        'other':
            'Držíte pozici short o velikosti $size $coin — tímto ji zavřete',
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
            'Držíte pozici long o velikosti $size $coin — tímto ji zavřete a otevřete pozici short o velikosti $remainder $coin',
        'other':
            'Držíte pozici short o velikosti $size $coin — tímto ji zavřete a otevřete pozici long o velikosti $remainder $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptAddedTo(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Navýšena pozice long',
        'other': 'Navýšena pozice short',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptReduced(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Snížena pozice long · $size $coin',
        'other': 'Snížena pozice short · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptClosed(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Zavřena pozice long',
        'other': 'Zavřena pozice short',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptFlipped(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Otočeno na long · $size $coin',
        'other': 'Otočeno na short · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String get investmentsTotal => 'Investice celkem';

  @override
  String oneBalanceMovingTo(String amount, String venue) {
    return '$amount se přesouvá do $venue';
  }

  @override
  String oneBalanceComingBack(String amount, String venue) {
    return '$amount se vrací z $venue';
  }

  @override
  String oneBalanceWaitingToWithdraw(String amount) {
    return '$amount nedostupné do dokončení vyrovnání';
  }

  @override
  String oneBalanceIncoming(String amount) {
    return 'Příchozí $amount';
  }

  @override
  String slipAddToInvestments(String amount) {
    return 'Přidat $amount do Dolarů';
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
    return 'Predikovat minimum na $side';
  }

  @override
  String betAmountOnSide(String amount, String side) {
    return '$amount na $side';
  }

  @override
  String slipAddThenOrder(String amount, String order) {
    return 'Přidat $amount · $order';
  }

  @override
  String slipShortOfMinimum(String amount) {
    return 'Do minima chybí $amount';
  }

  @override
  String slipAddsToYourPosition(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Navyšuje tvůj Long',
        'other': 'Navyšuje tvůj Short',
      },
    );
    return '$_temp0';
  }

  @override
  String betSlipPaysIfYouWin(String side, String amount) {
    return '$side · vyplatí $amount při výhře';
  }

  @override
  String get slipMoveFee => 'Poplatek za přesun';

  @override
  String get slipMoveFromDollars => 'Přesun z Dolarů';

  @override
  String get slipMoveFromBitcoin => 'Přesun z Bitcoinu';

  @override
  String get slipMoveFromInvesting => 'Přesun z Investování';

  @override
  String get slipMoveFromPredictions => 'Přesun z Predikcí';

  @override
  String get addMoneyToInvestments => 'Přidat peníze do Dolarů';

  @override
  String get depositFromSpendingWallet => 'Vaše peněženka na útratu';

  @override
  String depositFromSpendingWalletWithBalance(String amount) {
    return 'Vaše peněženka na útratu · $amount';
  }

  @override
  String get depositFromAnotherWalletSubtitle =>
      'Získejte adresu, na kterou pošlete dolary';

  @override
  String get portfolioStatOpenPnl => 'Otevřené zisky';

  @override
  String multiMoveSendTitle(String amount) {
    return 'Odeslat $amount';
  }

  @override
  String multiMoveTitle(String amount, String destination) {
    return 'Přesunout $amount do $destination';
  }

  @override
  String multiMoveDeliveredRemaining(String delivered, String remaining) {
    return '$delivered doručeno · $remaining zbývá';
  }

  @override
  String get activityPartlyDone => 'Částečně hotovo';

  @override
  String multiMoveStillIn(String amount, String place) {
    return '$amount zůstává na účtu $place';
  }

  @override
  String multiMovePurchaseWaiting(String amount, String balance) {
    return 'Vašich $amount je v $balance. Klepnutím je přesunete do Bitcoinu';
  }

  @override
  String multiMoveSendWaiting(String amount, String balance) {
    return 'Vašich $amount je v $balance. Odeslání neproběhlo';
  }

  @override
  String get usdReceiveDepositNow => 'Vložit nyní';

  @override
  String get usdReceiveFromYourWallet => 'Z tvé peněženky';

  @override
  String get usdReceiveFromAnotherWallet => 'Z jiné peněženky nebo burzy';

  @override
  String get receiveAnotherCrypto => 'Jiné krypto';

  @override
  String anotherCryptoCoinsAndMore(String coins) {
    return '$coins a další';
  }

  @override
  String anotherCryptoCoinsPair(String first, String second) {
    return '$first a $second';
  }

  @override
  String get usdWithdrawToYourWallet => 'Do tvé peněženky';

  @override
  String get usdWithdrawToAnotherWallet => 'Do jiné peněženky nebo na burzu';

  @override
  String get usdWithdrawNow => 'Vybrat nyní';

  @override
  String slipStepAddingToInvestments(String amount) {
    return 'Přidávání $amount do Dolarů';
  }

  @override
  String get slipStepPreparingPrediction => 'Připravujeme tvou predikci';

  @override
  String get slipStepPreparingOrder => 'Připravujeme tvůj příkaz';

  @override
  String slipStepPlacingBet(String amount, String side) {
    return 'Sázka $amount na $side';
  }

  @override
  String slipStepOpeningOrder(String amount, String side, String market) {
    return 'Otevírání $amount $side $market';
  }

  @override
  String get slipStepTakingLonger =>
      'Trvá to déle, než se čekalo. Chvilku strpení, už to skoro je.';

  @override
  String slipFundingReadyToPlace(String amount) {
    return 'Tvých $amount je v Dolarech. Klepnutím zadáš.';
  }

  @override
  String get slipFundingBitcoinBack =>
      'Přidání do Dolarů neproběhlo. Tvůj bitcoin se vrací.';

  @override
  String get slipFundingPriceMoved => 'Cena se pohnula příliš rychle.';

  @override
  String get slipFundingRoundClosed =>
      'Toto kolo skončilo dřív, než tvoje peníze dorazily.';

  @override
  String slipFundingRoundPriceMoved(String price) {
    return 'Cena se změnila na $price, zatímco se tvoje peníze přesouvaly.';
  }

  @override
  String slipFundingRoundEnded(String amount) {
    return 'Toto kolo skončilo, zatímco se tvoje peníze přesouvaly. Tvých $amount je v Predikcích.';
  }

  @override
  String slipFundingInPredictions(String amount) {
    return 'Tvých $amount je v Predikcích. Klepnutím to zkusíš znovu.';
  }

  @override
  String slipFundingInInvesting(String amount) {
    return 'Tvých $amount je v Investování. Klepnutím to zkusíš znovu.';
  }

  @override
  String hlMarginStepAdding(String amount, String coin) {
    return 'Přidávání marže $amount do $coin';
  }

  @override
  String hlMarginFundingReady(String amount) {
    return 'Tvých $amount je v Dolarech. Klepnutím přidáš marži.';
  }

  @override
  String get positionProtectIt => 'Ochránit';

  @override
  String hlRiskLiquidationLong(String market, String price, String amount) {
    return 'Pokud $market klesne na $price, tato pozice se uzavře a přijdeš o $amount.';
  }

  @override
  String hlRiskLiquidationShort(String market, String price, String amount) {
    return 'Pokud $market stoupne na $price, tato pozice se uzavře a přijdeš o $amount.';
  }

  @override
  String polyRiskOutcome(String outcome, String cost, String payout) {
    return 'Pokud $outcome prohraje, přijdeš o $cost; pokud vyhraje, dostaneš $payout.';
  }

  @override
  String moneyStepMovingFrom(String amount, String source) {
    return 'Přesouváme $amount ze zůstatku $source';
  }

  @override
  String moneyStepMovedFrom(String amount, String source) {
    return 'Přesunuto $amount ze zůstatku $source';
  }

  @override
  String moneyStepMovingFromTo(
      String amount, String source, String destination) {
    return 'Přesouváme $amount: $source → $destination';
  }

  @override
  String moneyStepMovedFromTo(
      String amount, String source, String destination) {
    return 'Přesunuto $amount: $source → $destination';
  }

  @override
  String moneyStepMoveFailed(String amount, String source) {
    return '$amount ze zůstatku $source se nepřesunulo';
  }

  @override
  String moneyStepFellBack(String source, String via) {
    return 'Trasa $source je vytížená, jdeme přes zůstatek $via';
  }

  @override
  String moneyStepViaDollars(String source, String via) {
    return 'Ze zůstatku $source jdeme přes zůstatek $via';
  }

  @override
  String moneyStepRouteUnavailable(String source, String via) {
    return 'Trasa $source není dostupná, jdeme přes zůstatek $via';
  }

  @override
  String moneyStepTooSmallDirect(String source, String via) {
    return 'Částka je na přímou cestu ze zůstatku $source příliš malá, jdeme přes zůstatek $via';
  }

  @override
  String multiMoveOrderWaiting(String amount, String balance) {
    return 'Vašich $amount je v $balance. Pokyn neproběhl';
  }

  @override
  String get moneyStepConverting => 'Převod na pUSD';

  @override
  String get moneyStepConverted => 'Převedeno na pUSD';

  @override
  String moneyStepGathering(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Čekáme, až dorazí vše',
      two: 'Čekáme, až dorazí obojí',
    );
    return '$_temp0';
  }

  @override
  String moneyStepGathered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vše dorazilo',
      two: 'Obojí dorazilo',
    );
    return '$_temp0';
  }

  @override
  String moneyStepMovingTwo(
      String amount1, String source1, String amount2, String source2) {
    return 'Přesouváme $amount1 z $source1 a $amount2 z $source2';
  }

  @override
  String moneyStepMovingMany(String amount, int count) {
    return 'Přesouváme $amount z $count zůstatků';
  }

  @override
  String get moneyStepApproving => 'Povolujeme útratu';

  @override
  String get moneyStepApproved => 'Útrata povolena';

  @override
  String get moneyStepConfirming => 'Ověřujeme zůstatek';

  @override
  String get moneyStepConfirmed => 'Zůstatek ověřen';

  @override
  String get moneyStepCrediting => 'Připisujeme na obchodní zůstatek';

  @override
  String get moneyStepCredited => 'Připsáno na obchodní zůstatek';

  @override
  String moneyStepBuying(String amount) {
    return 'Přesouváme $amount do Bitcoinu';
  }

  @override
  String moneyStepBought(String amount) {
    return 'Přesunuto $amount do Bitcoinu';
  }

  @override
  String get moneyStepArriving => 'Přichází na zůstatek Bitcoin';

  @override
  String get moneyStepArrived => 'Připsáno na zůstatek Bitcoin';

  @override
  String moneyStepSending(String amount) {
    return 'Odesíláme $amount';
  }

  @override
  String moneyStepSent(String amount) {
    return 'Odesláno $amount';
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
  String get moneyJourneyPlaced => 'Zadáno!';

  @override
  String cctpRefundReturnedTo(String network, String address) {
    return 'Vráceno na tvou adresu v síti $network $address.';
  }

  @override
  String get cctpRefundMoveWithWallet =>
      'Chceš-li je přesunout, použij peněženku jako MetaMask se stejnou obnovovací frází.';

  @override
  String get cctpRefundContactSupport =>
      'Chceš-li je přesunout, kontaktuj podporu.';

  @override
  String get portfolioSectionPnlCharts => 'Zisky';

  @override
  String get portfolioSectionBalances => 'Pozice';

  @override
  String balanceChangePastWeek(String change) {
    return '$change za poslední týden';
  }

  @override
  String balanceChangePastMonth(String change) {
    return '$change za poslední měsíc';
  }

  @override
  String balanceChangePast3Months(String change) {
    return '$change za poslední 3 měsíce';
  }

  @override
  String balanceChangePastYear(String change) {
    return '$change za poslední rok';
  }

  @override
  String balanceChangeAllTime(String change) {
    return '$change za celou dobu';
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
  String get balanceNoChangePastWeek => 'Za poslední týden beze změny';

  @override
  String get balanceNoChangePastMonth => 'Za poslední měsíc beze změny';

  @override
  String get balanceNoChangePast3Months => 'Za poslední 3 měsíce beze změny';

  @override
  String get balanceNoChangePastYear => 'Za poslední rok beze změny';

  @override
  String balanceNoChangeSince(String date) {
    return 'Od $date beze změny';
  }

  @override
  String balanceNoChangeBetween(String start, String end) {
    return 'Beze změny, $start – $end';
  }

  @override
  String get balanceChartEmptyBitcoin =>
      'Až budete mít bitcoin, uvidíte zde vývoj svého zůstatku';

  @override
  String get balanceChartEmptyDollars =>
      'Až budete mít dolary, uvidíte zde vývoj svého zůstatku';

  @override
  String get chartPeriodPastDay => 'Poslední den';

  @override
  String get chartPeriodPastWeek => 'Poslední týden';

  @override
  String get chartPeriodPastMonth => 'Poslední měsíc';

  @override
  String get chartPeriodPast3Months => 'Poslední 3 měsíce';

  @override
  String get chartPeriodPastYear => 'Poslední rok';

  @override
  String get chartPeriodAllTime => 'Celé období';

  @override
  String get chartNoChange => 'Beze změny';

  @override
  String get pnlChartNoHistory => 'Tvoje zisky se zobrazí po první pozici.';

  @override
  String get balanceChartNoHistory =>
      'Historie zůstatku začíná tvou první transakcí.';

  @override
  String get pnlChartEmpty =>
      'Až začnete obchodovat nebo predikovat, uvidíte zde své zisky';

  @override
  String portfolioPositionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pozic',
      few: '$count pozice',
      one: '1 pozice',
    );
    return '$_temp0';
  }

  @override
  String get portfolioBuyingPower => 'K dispozici k investování';

  @override
  String get portfolioNoOpenPositions => 'Žádné otevřené pozice';

  @override
  String portfolioRowShares(String shares, String price) {
    return '$shares podílů · prům. $price';
  }

  @override
  String portfolioRowEntry(String price) {
    return 'vstup $price';
  }

  @override
  String get activityOnItsWay => 'Na cestě';

  @override
  String get investingTradfi => 'Tradiční';

  @override
  String get purchaseShort => 'Koupit';

  @override
  String get categoryGroupDiscover => 'Objevuj';

  @override
  String get categoryGroupMarkets => 'Trhy';

  @override
  String get categoryGroupTopics => 'Témata';

  @override
  String get categoryGroupTrendingNow => 'Právě v trendu';

  @override
  String categoryStatMarkets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trhů',
      many: '$count trhu',
      few: '$count trhy',
      one: '1 trh',
    );
    return '$_temp0';
  }

  @override
  String get categoryStatMostActive => 'Nejaktivnější';

  @override
  String get categoryStatToday => 'dnes';

  @override
  String categoryStatVolToday(String amount) {
    return 'Objem $amount dnes';
  }

  @override
  String categoryAllOf(String group) {
    return 'Vše: $group';
  }

  @override
  String get searchHomeMovingNow => 'Právě v pohybu';

  @override
  String get searchHomeTrendingPredictions => 'Populární predikce';

  @override
  String get barPickMarketGroup => 'Vyber skupinu trhů';

  @override
  String get barPickMarketGroupSub => 'nebo nech Sala nějakou najít';

  @override
  String get barShareWithFriends => 'Poslat kamarádovi';

  @override
  String get barShareMarketSub => 'Pošli trh nebo predikci';

  @override
  String get barSharePositionSub => 'Pošli trh nebo svou pozici';

  @override
  String get shareTheMarket => 'Poslat trh';

  @override
  String get shareTheMarketSub => 'Dostanou odkaz, aby si ho prohlédli';

  @override
  String get shareThisPosition => 'Poslat tuto pozici';

  @override
  String get shareThisPositionSub => 'Trh a jak se ti daří';

  @override
  String get sendThisPrediction => 'Poslat tuto predikci';

  @override
  String get sendThisInvestment => 'Poslat tuto investici';

  @override
  String get sendThisPickSub => 'Dostanou tvou volbu připravenou k zadání';

  @override
  String sharePickOn(String outcome, String title) {
    return '$title: $outcome';
  }

  @override
  String get portfolioInvestedLabel => 'Investováno';

  @override
  String get portfolioAvailableLabel => 'Dostupné';

  @override
  String get balanceNoHistoryTitle => 'Zatím žádná historie zůstatku';

  @override
  String get balanceNoHistorySub => 'Začíná tvou první transakcí.';

  @override
  String balanceGoalLevel(int level) {
    return 'Úroveň $level';
  }

  @override
  String get balanceLevelName0 => 'Kute Šlofík';

  @override
  String get balanceLevelName1 => 'Kute Mince';

  @override
  String get balanceLevelName2 => 'Kute Hromádka';

  @override
  String get balanceLevelName3 => 'Kute Pódium';

  @override
  String get balanceLevelName4 => 'Kute Kufřík';

  @override
  String get balanceLevelName5 => 'Kute Trezor';

  @override
  String get balanceLevelName6 => 'Kute Věž';

  @override
  String get balanceLevelName7 => 'Kute Slitky';

  @override
  String get balanceLevelName8 => 'Kute Hromada';

  @override
  String get balanceLevelName9 => 'Kute Koruna';

  @override
  String get balanceLevelName10 => 'Kute Legenda';

  @override
  String get balanceLevelName11 => 'Mimo grafy Kute';

  @override
  String balanceGoalProgress(int percent, String goal) {
    return '$percent % do $goal';
  }

  @override
  String get balanceGoalsHeading => 'Cíle';

  @override
  String get balanceGoalsTab => 'Cíle';

  @override
  String get balanceLadderTitle => 'Úrovně';

  @override
  String balanceLadderFrom(String amount) {
    return 'Od $amount';
  }

  @override
  String balanceLadderUnder(String amount) {
    return 'Pod $amount';
  }

  @override
  String get balanceGoalNext => 'Další cíl';

  @override
  String balanceGoalToGo(String amount) {
    return 'Zbývá $amount';
  }

  @override
  String balanceGoalChartLabel(String goal) {
    return 'Další: $goal';
  }

  @override
  String balanceGoalMove(String amount) {
    return 'Přesunout $amount do Dolarů';
  }

  @override
  String get balanceGoalMovePlain => 'Přesunout do Dolarů';

  @override
  String balanceMilestonePassed(String amount) {
    return 'Máš za sebou $amount';
  }

  @override
  String get balanceMilestonePassedLine =>
      'Bitcoin a dolary dohromady. Sal dělá, že o nic nejde.';

  @override
  String get pnlNoHistoryTitle => 'Zatím žádné zisky';

  @override
  String get pnlByVenue => 'Podle platformy';

  @override
  String get portfolioPnlAllVenues => 'Vše';

  @override
  String portfolioOpenPnlNotCharted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pozic není v grafu (historie nedostupná)',
      few: '$count pozice nejsou v grafu (historie nedostupná)',
      one: '1 pozice není v grafu (historie nedostupná)',
    );
    return '$_temp0';
  }

  @override
  String portfolioHeroUp(String amount) {
    return 'Nahoru o $amount';
  }

  @override
  String portfolioHeroDown(String amount) {
    return 'Dolů o $amount';
  }

  @override
  String portfolioPnlYoureUp(String amount) {
    return 'Jsi v plusu $amount';
  }

  @override
  String portfolioPnlYoureDown(String amount) {
    return 'Jsi v minusu $amount';
  }

  @override
  String get portfolioPnlFromClosed => 'Z uzavřených pozic';

  @override
  String get portfolioPnlOnOpen => 'Na otevřených pozicích';

  @override
  String get portfolioPnlByProduct => 'Podle produktu';

  @override
  String get portfolioClosedPositions => 'Uzavřené pozice';

  @override
  String get portfolioBrowseInvesting => 'Procházet Investování';

  @override
  String get dollarsStartInvesting => 'Začít investovat';

  @override
  String get activityFilterTrades => 'Obchody';

  @override
  String get activityFilterPayouts => 'Výplaty';

  @override
  String get activityFilterTransfers => 'Převody';

  @override
  String activityRowClosedLong(String coin) {
    return 'Uzavřeno · $coin Long';
  }

  @override
  String activityRowClosedShort(String coin) {
    return 'Uzavřeno · $coin Short';
  }

  @override
  String get pnlStatRealisedAllTime => 'Realizovaný celkem';

  @override
  String get pnlStatUnrealisedAllTime => 'Nerealizovaný celkem';

  @override
  String portfolioInvestedInVenue(String venue) {
    return 'Investováno v $venue';
  }

  @override
  String get pnlStatWinRate => 'Úspěšnost';

  @override
  String get portfolioAllTime => 'Celé období';

  @override
  String get barWhatIsThis => 'Co to je?';

  @override
  String get barReceiveExplainSub => 'Sal vysvětlí, jak funguje přijímání';

  @override
  String get barReceiveQuestion =>
      'Vysvětli mi tuto obrazovku pro přijetí: QR kód, Lightning adresu, Sjednocený vs Jen Bitcoin vs Jen Lightning a co znamená „Přijímá také“';

  @override
  String get barScannerLabel => 'Co můžu naskenovat?';

  @override
  String get barScannerQuestion =>
      'Co můžu naskenovat skenerem Kute: adresy, faktury, QR kódy, a co se stane po naskenování?';

  @override
  String get barBackupLabel => 'Proč zálohovat?';

  @override
  String get barBackupQuestion =>
      'Proč zálohovat peněženku, co je obnovovací fráze a jak ji bezpečně uchovat?';

  @override
  String get barReceiptLabel => 'Co se tu stalo?';

  @override
  String get barReceiptQuestion =>
      'Vysvětli mi toto potvrzení transakce: co se přesunulo, poplatky, stav a co znamená každý řádek';

  @override
  String get barAskSalSub => 'Zeptej se Sala na tuto obrazovku';

  @override
  String get barMoveMoney => 'Přesunout peníze';

  @override
  String get barMoveMoneySub => 'zeptej se Sala, kam je poslat';

  @override
  String get barAskWhatNext => 'Zeptej se Sala, co bude dál';

  @override
  String get barAskAboutKute => 'Zeptej se Sala na Kute';

  @override
  String get searchHomeRecent => 'Nedávné';

  @override
  String get searchHomeClear => 'Vymazat';

  @override
  String get searchScopeTitle => 'Hledat v';

  @override
  String get searchShowMore => 'Zobrazit více';

  @override
  String get shareSendToAnyone => 'Poslat komukoli';

  @override
  String get shareSendToAnyoneSubtitle => 'Odkaz k vyzvednutí přes Kute';

  @override
  String get shareWhoIsItFor => 'Pro koho to je?';

  @override
  String get shareFirstNameHint => 'Křestní jméno (nepovinné)';

  @override
  String get shareCreateLink => 'Vytvořit odkaz';

  @override
  String get shareCreatingLink => 'Vytváří se odkaz';

  @override
  String get shareCreateFailed =>
      'Odkaz se nepodařilo vytvořit. Zkus to znovu.';

  @override
  String shareAmountInBitcoin(String amount) {
    return '$amount v Bitcoinu';
  }

  @override
  String shareMessageNamed(String name, String amount, String url) {
    return '$name, posílám ti $amount přes Kute. Vyzvedni si to tady: $url';
  }

  @override
  String shareMessageUnnamed(String amount, String url) {
    return 'Posílám ti $amount přes Kute. Vyzvedni si to tady: $url';
  }

  @override
  String shareMessagePredictionNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, posílám ti predikci na Kute: $title: $outcome, $amount. Vyzvedni si ji: $url';
  }

  @override
  String shareMessagePredictionUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Posílám ti predikci na Kute: $title: $outcome, $amount. Vyzvedni si ji: $url';
  }

  @override
  String shareMessageInvestmentNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, posílám ti investici na Kute: $title: $outcome, $amount. Vyzvedni si ji: $url';
  }

  @override
  String shareMessageInvestmentUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Posílám ti investici na Kute: $title: $outcome, $amount. Vyzvedni si ji: $url';
  }

  @override
  String shareLinkSentWaiting(String name) {
    return 'Odkaz odeslán · čeká se, až si ho $name vyzvedne';
  }

  @override
  String get shareLinkSentWaitingUnnamed =>
      'Odkaz odeslán · čeká na vyzvednutí';

  @override
  String get shareLinkClaimedReady => 'Vyzvednuto · připraveno k odeslání';

  @override
  String get shareLinkPaid => 'Odesláno';

  @override
  String get shareLinkCancelled => 'Zrušeno';

  @override
  String get shareLinkExpired => 'Vypršelo';

  @override
  String get shareLinkCancel => 'Zrušit odkaz';

  @override
  String get shareLinkCancelFailed =>
      'Odkaz se nepodařilo zrušit. Zkus to znovu.';

  @override
  String get shareLinkShareAgain => 'Sdílet znovu';

  @override
  String get sharePendingLinksTitle => 'Odeslané odkazy';

  @override
  String shareClaimedPromptTitle(String name, String amount) {
    return '$name si vyzvedává tvou částku $amount';
  }

  @override
  String shareClaimedPromptTitleUnnamed(String amount) {
    return 'Tvoje částka $amount je vyzvednutá';
  }

  @override
  String get shareClaimedPromptBody =>
      'Pošli ji teď a dokonči to. Peněženku opustí, až když to potvrdíš.';

  @override
  String get shareSendNow => 'Poslat teď';

  @override
  String get shareLater => 'Později';

  @override
  String get storageWarningBackupTitle => 'Zapiš si svých 12 slov';

  @override
  String get storageWarningBackupBody =>
      'Tahle peněženka je v tomto prohlížeči. Prohlížeč může smazat data webu, když ho 7 dní neotevřeš. Tvých 12 slov je jediný způsob, jak ji získat zpět.';

  @override
  String get storageWarningHomeScreenTitle => 'Přidej Kute na plochu';

  @override
  String get storageWarningHomeScreenBody =>
      'Na ploše si Kute uchová svá data, i když ho nějakou dobu neotevřeš. Otevři nabídku Sdílet a vyber Přidat na plochu. Kute tam začne prázdný: klepni na Přihlásit se a zadej svých 12 slov.';

  @override
  String get storageWarningDockTitle => 'Přidej Kute do Docku';

  @override
  String get storageWarningDockBody =>
      'V Safari vyber Soubor a pak Přidat do Docku. Kute se pak otevírá z Docku jako samostatná aplikace, odděleně od Safari. Začne prázdný: vyber Přihlásit se a zadej svých 12 slov.';

  @override
  String get shareSendFailed =>
      'Odeslání se nezdařilo. Kute se zeptá znovu při dalším otevření.';

  @override
  String claimTitle(String sender, String amount) {
    return '$sender ti posílá $amount';
  }

  @override
  String get claimSomeone => 'Někdo';

  @override
  String claimMarketLine(String market) {
    return 'na předpověď: $market';
  }

  @override
  String get claimButton => 'Vyzvednout';

  @override
  String get claimClaiming => 'Vyzvedává se';

  @override
  String get claimOnItsWay => 'Na cestě';

  @override
  String claimArrivesWhenOpens(String sender) {
    return 'Dorazí, jakmile $sender otevře Kute.';
  }

  @override
  String claimSentPrediction(String sender) {
    return '$sender ti posílá predikci';
  }

  @override
  String claimSentInvestment(String sender) {
    return '$sender ti posílá investici';
  }

  @override
  String claimPickAmount(String outcome, String amount) {
    return '$outcome · $amount';
  }

  @override
  String claimWaitingForSender(String sender) {
    return 'Čeká se, až to $sender pošle';
  }

  @override
  String claimArrivedInDollars(String amount) {
    return '$amount je v tvých Dolarech';
  }

  @override
  String get claimPlacePrediction => 'Zadat predikci';

  @override
  String get claimPlaceInvestment => 'Zadat investici';

  @override
  String get claimOpenMarket => 'Otevřít trh';

  @override
  String get claimAlreadyClaimed => 'Tento odkaz už byl vyzvednut.';

  @override
  String get claimExpired => 'Platnost tohoto odkazu vypršela.';

  @override
  String get claimUnavailable => 'Tento odkaz není dostupný.';

  @override
  String get claimFailed => 'Vyzvednutí se nezdařilo. Zkus to znovu.';

  @override
  String get claimNeedsWallet =>
      'Tvoje peněženka se ještě připravuje. Zkus to za chvíli znovu.';

  @override
  String get shareMarketShareLink => 'Poslat odkaz';

  @override
  String shareMarketLookAt(String title, String link) {
    return 'Mrkni na tohle na Kute: $title $link';
  }

  @override
  String shareMarketChance(String chance) {
    return 'Šance $chance %';
  }

  @override
  String get sendRecipientSearchHint => 'Jméno, telefon či krypto adresa';

  @override
  String get sendRecipientSearchHintNoPhone => 'Jméno či krypto adresa';

  @override
  String get sendMoveToYourDollars => 'Přesunout na tvé Dolary';

  @override
  String get sendMoveToYourBitcoin => 'Přesunout na tvůj Bitcoin';

  @override
  String sendWhatTitle(String name) {
    return 'Příjemce: $name';
  }

  @override
  String get sendWhatSubtitle => 'Co posíláš?';

  @override
  String get sendWhatGift => 'Predikce nebo investice';

  @override
  String get sendDollarsTitle => 'Poslat dolary';

  @override
  String sendCoinTitle(String coin) {
    return 'Poslat $coin';
  }

  @override
  String get sendContacts => 'Kontakty';

  @override
  String get sendToAFriend => 'Poslat kamarádovi';

  @override
  String get sendToAFriendSub =>
      'Vyzvednou si to přes Kute, peněženka není potřeba';

  @override
  String get sendDollarsToAFriend => 'Pošli dolary příteli';

  @override
  String get sendSomeoneElse => 'Někdo jiný';

  @override
  String get sendAllowContactsInSettings => 'Povol kontakty v Nastavení';

  @override
  String get sendAllowContactsInSettingsSub =>
      'Kute může zobrazit jen kontakty, které povolíš';

  @override
  String get sendNoContactsMatch => 'Žádné odpovídající kontakty';

  @override
  String get sendContactsSearchHint => 'Hledat kontakty';

  @override
  String get sendContactsSeeYours => 'Zobrazit kontakty';

  @override
  String get sendContactsSeeYoursSub =>
      'Posílej přátelům z telefonního seznamu';

  @override
  String sendLinkToPhone(String phone) {
    return 'Poslat odkaz na $phone';
  }

  @override
  String get sendBadgeKute => 'Na Kute';

  @override
  String get sendBadgeLightning => 'Lightning adresa';

  @override
  String get usdReceiveFromYourBitcoin => 'Z tvého Bitcoinu';

  @override
  String get receiveFromYourDollars => 'Z tvých Dolarů';

  @override
  String usdDollarsBalanceLine(String amount) {
    return '$amount v Dolarech';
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
    return 'Není to adresa $network';
  }

  @override
  String usdSendResolvedRail(String network, String asset) {
    return '$network · $asset';
  }

  @override
  String get sendPickMarket => 'Poslat predikci nebo investici';

  @override
  String get sendPickMarketSub => 'Vyhledej trh a pak vyber stranu';

  @override
  String get sendPickMarketSearchHint => 'Hledat v predikcích a investování';

  @override
  String get sendPickMarketNoResults => 'Nic neodpovídá';

  @override
  String get sendPickSideSub => 'Vyber stranu, kterou dostanou';

  @override
  String get shareSendAgainWhatsApp => 'Poslat znovu přes WhatsApp';

  @override
  String get shareSendAgainSms => 'Poslat znovu přes SMS';

  @override
  String get sendToLabel => 'Příjemce';

  @override
  String get predictionsChance => 'šance';

  @override
  String get actionSoon => 'Brzy';

  @override
  String get sendDollarsCaption => '\$ · stocks · ₿';

  @override
  String get buyDollarsAction => 'Koupit dolary';

  @override
  String get passkeyPrfUnsupportedTitle =>
      'Tento správce hesel neumí uchovat tvou peněženku Kute';

  @override
  String get passkeyPrfUnsupportedBody =>
      'Nepodporuje klíč, který Kute potřebuje, takže se nic nevytvořilo.';

  @override
  String get passkeyPrfUseApplePasswords => 'Použít Apple Hesla';

  @override
  String get passkeyPrfUseGooglePasswordManager =>
      'Použít Správce hesel Google';

  @override
  String get passkeyPrfPickApplePasswords => 'Až budeš vyzván, vyber Hesla';

  @override
  String get passkeyPrfPickGooglePasswordManager =>
      'Až budeš vyzván, vyber Správce hesel Google';

  @override
  String get passkeyPrfUsePhraseInstead => 'Použít raději obnovovací frázi';

  @override
  String get passkeyPrfTryAgain => 'Zkusit znovu';

  @override
  String get passkeyPrfSignInTitle =>
      'Tento správce hesel nevrátil tvůj klíč pro Kute';

  @override
  String get passkeyPrfSignInBody =>
      'Nic se nezměnilo. Zkus to znovu a vyber správce hesel, ve kterém je tvůj passkey pro Kute.';

  @override
  String get passkeyPrfRestoreBody =>
      'Nepodporuje klíč, který Kute potřebuje k otevření tvé peněženky. Obnov ji raději obnovovací frází.';

  @override
  String get passkeyPrfRestoreWithPhrase => 'Obnovit pomocí obnovovací fráze';

  @override
  String get passkeyChoiceWorksWithApple => 'Funguje s Apple Hesla';

  @override
  String get passkeyChoiceWorksWithGoogle => 'Funguje se Správcem hesel Google';

  @override
  String get sendRecipientSendingTo => 'Komu';

  @override
  String get sendRecipientChange => 'Změnit';

  @override
  String get sendOtherContacts => 'Další kontakty';

  @override
  String get chartSheetTitle => 'Graf';

  @override
  String get chartIndEmaNote => 'Krátkodobý trend, rychle se otáčí';

  @override
  String get chartIndBb => 'Bollingerova pásma';

  @override
  String get chartIndBbNote => 'Jak moc cena obvykle kolísá';

  @override
  String get chartIndRsiNote => 'Zda je nákup nebo prodej přehnaný';

  @override
  String get chartIndMacdNote => 'Momentum se otáčí nahoru nebo dolů';

  @override
  String get chartIndVwapNote => 'Průměrná zaplacená cena vážená objemem';

  @override
  String get chartIndVolumeNote => 'Kolik se zobchodovalo v každém období';

  @override
  String get chartReset => 'Obnovit';

  @override
  String chartPaneLimit(String name) {
    return '$name je vypnuto: pod graf se vejdou dva';
  }

  @override
  String get chartToolCursor => 'Kurzor';

  @override
  String get chartToolHorizontalLine => 'Vodorovná čára';

  @override
  String get chartToolPriceLine => 'Cenová linie';

  @override
  String get chartPriceLines => 'Cenové linie';

  @override
  String get chartPriceLineNew => 'Nová linie';

  @override
  String get chartPriceLineNewNote => 'Kontroluje se jen při otevřeném Kute';

  @override
  String get chartPriceLineAbove => 'Nad cenou';

  @override
  String get chartPriceLineBelow => 'Pod cenou';

  @override
  String chartPriceLineReachedOn(String when) {
    return 'Dosaženo $when';
  }

  @override
  String chartPriceLineReachedToast(String coin, String price) {
    return '$coin dosáhl $price';
  }

  @override
  String chartPriceLineLimit(int count) {
    return 'Máte $count cenových linií. Odeberte jednu a přidejte další.';
  }

  @override
  String get chartPriceLineAtPrice =>
      'To je aktuální cena. Vyberte úroveň nad ní nebo pod ní.';

  @override
  String get chartPriceLineTooFar =>
      'To je od ceny příliš daleko. Vyberte bližší úroveň.';

  @override
  String get chartPriceLineRemoveTitle => 'Odebrat tuto cenovou linii?';

  @override
  String chartPriceLineRemoveBody(String coin, String price) {
    return '$coin na $price';
  }

  @override
  String get chartPriceLineRemoveCta => 'Odebrat';

  @override
  String get chartMoreTools => 'Další';

  @override
  String get chartColor => 'Barva';

  @override
  String get chartBlueColor => 'Modrá';

  @override
  String get chartLineSolid => 'Plná čára';

  @override
  String get chartLineDashed => 'Přerušovaná čára';

  @override
  String get chartExtendLine => 'Prodloužit doprava';

  @override
  String get chartLock => 'Zamknout';

  @override
  String get chartUnlock => 'Odemknout';

  @override
  String get chartDuplicate => 'Duplikovat';

  @override
  String chartHintTapFirstPoint(String tool) {
    return 'Klepni na první bod: $tool';
  }

  @override
  String get chartHintTapSecondPoint => 'Teď klepni na druhý bod.';

  @override
  String chartHintToolKept(String tool) {
    return '$tool zůstává zapnutý. Klepnutím ho vypneš.';
  }

  @override
  String get chartHintLocked => 'Zamčeno. Odemkni, abys ho mohl přesunout.';

  @override
  String get chartHintPickToolKeep =>
      'Vyber nástroj. Dvojitým klepnutím ho necháš zapnutý.';

  @override
  String hlAboutTradedOn(String venue, String kind) {
    return 'Obchoduje se na $venue · $kind';
  }

  @override
  String hlAboutMarketLabel(String name, String ticker) {
    return '$name ($ticker)';
  }

  @override
  String hlAboutFallbackBuilder(String market, String kind, String venue) {
    return '$market · $kind obchodovaný na $venue přes Hyperliquid.';
  }

  @override
  String hlAboutFallbackMain(String market, String kind) {
    return '$market · $kind obchodovaný na Hyperliquid.';
  }

  @override
  String get hlAboutKindCryptoPerp => 'perpetuální kontrakt na kryptotoken';

  @override
  String get hlAboutKindStockPerp => 'perpetuální kontrakt navázaný na akcii';

  @override
  String get hlAboutKindCommodityPerp =>
      'perpetuální kontrakt navázaný na komoditu';

  @override
  String get hlAboutKindIndexPerp => 'perpetuální kontrakt navázaný na index';

  @override
  String get hlAboutKindFxPerp => 'perpetuální kontrakt na měnový pár';

  @override
  String get hlAboutKindPreIpoPerp =>
      'perpetuální kontrakt na soukromou firmu před IPO';

  @override
  String get hlAboutKindRatesPerp => 'perpetuální kontrakt na úrokovou sazbu';

  @override
  String get hlAboutKindPerp => 'perpetuální kontrakt';

  @override
  String get hlAboutKindSpot => 'spotový token';

  @override
  String get hlAboutKindStockSpot => 'spotový token sledující akcii';

  @override
  String get hlAboutKindCommoditySpot => 'spotový token sledující komoditu';

  @override
  String get hlAboutKindIndexSpot => 'spotový token sledující index';

  @override
  String get receiptAskWhatHappened => 'Co se tu stalo?';

  @override
  String receiptCardOnSide(String side) {
    return 'Jsem pro $side';
  }

  @override
  String get receiptCardEntryChance => 'Šance při mém vstupu';

  @override
  String get receiptCardCashedOut => 'Zpeněženo';

  @override
  String receiptCardSoldFor(String amount) {
    return 'Prodáno za $amount';
  }

  @override
  String get receiptCardNotThisTime => 'Tentokrát ne';

  @override
  String get receiptCardPaidOut => 'Vyplaceno';

  @override
  String get receiptCardMoved => 'Přesunuto';

  @override
  String get receiptEdgeNoBank => 'Při této platbě nebyla zraněna žádná banka.';

  @override
  String get receiptEdgeSentNext => 'Odesláno. Další.';

  @override
  String get receiptEdgeLanded => 'Dorazilo. Žádné formuláře.';

  @override
  String get receiptEdgeIncoming => 'Je na cestě. Trpělivost je funkce.';

  @override
  String get receiptEdgeMoved => 'Stejné peníze. Lepší místo.';

  @override
  String get receiptEdgeStacked => 'Zase o kousek víc.';

  @override
  String get receiptEdgeTookSome => 'Něco jsem si vzal ze stolu.';

  @override
  String get receiptEdgeLockedIn => 'Rozhodnuto. Teď čekáme.';

  @override
  String get receiptEdgeOnRecord => 'Můj odhad. Oficiálně.';

  @override
  String get receiptEdgeTookWin => 'Vzal jsem zisk a odešel.';

  @override
  String get receiptEdgeCutIt => 'Uťal jsem to. Jdu dál.';

  @override
  String get receiptEdgeInAndOut => 'Dovnitř a ven.';

  @override
  String get receiptEdgeWrongToday => 'Dnes vedle. Zítra znovu.';

  @override
  String get receiptEdgeLesson => 'Lekce zaplacena v plné výši.';

  @override
  String get receiptEdgeCollected => 'Trefil jsem to. Vybral jsem to.';

  @override
  String get receiptEdgeOpened => 'Jsem uvnitř. Teď je řada na trhu.';

  @override
  String get receiptResult => 'Výsledek';

  @override
  String get categoryFilterPrompt => 'Filtr';

  @override
  String activityPaidFrom(String source) {
    return 'Zaplaceno z $source';
  }

  @override
  String activityPaidFromBoth(String first, String second) {
    return 'Zaplaceno z $first a $second';
  }

  @override
  String predictNextWindow(String time) {
    return 'Další · $time';
  }

  @override
  String predictRoundWindow(String asset, String start, String end) {
    return '$asset nahoru, nebo dolů · $start–$end';
  }

  @override
  String predictUpOrDownCompact(String asset, int minutes) {
    return '$asset nahoru, nebo dolů · $minutes min';
  }

  @override
  String get sendFrequent => 'Časté';

  @override
  String get sendAllContacts => 'Všechny kontakty';

  @override
  String get shareCardReadyTitle => 'Tvoje karta je hotová';

  @override
  String shareCardToday(String change) {
    return '$change dnes';
  }

  @override
  String shareCardForNamed(String name) {
    return '$name, pro tebe';
  }

  @override
  String get shareCardForYou => 'Pro tebe';

  @override
  String shareCardPickForNamed(String name) {
    return '$name, tip pro tebe';
  }

  @override
  String get shareCardPickForYou => 'Tip pro tebe';

  @override
  String get shareCardInvestmentForYou => 'Investice pro tebe';

  @override
  String shareCardInvestmentForNamed(String name) {
    return '$name, investice pro tebe';
  }

  @override
  String shareCardPositionInvest(String side, String asset) {
    return '$side $asset';
  }

  @override
  String shareCardOutcomeToWin(String outcome) {
    return '$outcome vyhraje';
  }

  @override
  String shareCardInBitcoin(String amount) {
    return 'v bitcoinu · $amount';
  }

  @override
  String get shareCardClaimOnKute => 'Vyzvedni si to v Kute';

  @override
  String get shareEdgeStockEarly => 'Někteří z nás nakupují před titulky.';

  @override
  String shareEdgeStockWelcome(String change) {
    return 'Nahoru o $change. Rádo se stalo.';
  }

  @override
  String shareEdgeStockToldYou(String name) {
    return '$name. Kdo poslouchal, vydělal.';
  }

  @override
  String get shareEdgeStockDiscount => 'Sleva, ne katastrofa.';

  @override
  String get shareEdgeStockPanic => 'Nakupuju, zatímco ty panikaříš.';

  @override
  String shareEdgePredictionEarly(String chance) {
    return '$chance říká, že jsem napřed, ne vedle.';
  }

  @override
  String shareEdgePredictionCrowd(String chance) {
    return '$chance davu se mýlí.';
  }

  @override
  String get shareEdgePredictionDare => 'Vezmi opačnou stranu. Troufneš si?';

  @override
  String get shareEdgePredictionPolitics =>
      'Průzkumy jsou názory. Tohle jsou peníze.';

  @override
  String shareEdgePredictionSports(String outcome) {
    return '$outcome, nebo nic.';
  }

  @override
  String get shareEdgeMoneyWisely => 'Utrať to s rozumem. Nebo ne.';

  @override
  String get shareEdgeMoneyFlex => 'Ber to jako flex.';

  @override
  String get shareEdgeMoneyBitcoin => 'Bitcoin zdarma. Vzácný pohled.';

  @override
  String get shareEdgeBragPattern => 'Žádné štěstí. Rozpoznávání vzorců.';

  @override
  String shareEdgeBragScrolling(String amount) {
    return '$amount, a ty pořád scrolluješ.';
  }

  @override
  String get shareEdgeBragStillTrading => 'Hluboko v mínusu, pořád obchoduju.';

  @override
  String shareEdgeBragCharacter(String amount) {
    return 'Budování charakteru, po $amount.';
  }

  @override
  String get shareEdgePatience => 'Trpělivost je taky pozice.';

  @override
  String shareCardChanceOf(String outcome) {
    return 'Šance na $outcome';
  }

  @override
  String shareCardAmountOn(String amount, String outcome) {
    return '$amount na $outcome';
  }

  @override
  String get bragMyPosition => 'Moje pozice';

  @override
  String get shareCardOutcomeYes => 'Ano';

  @override
  String get shareCardOutcomeNo => 'Ne';

  @override
  String shareCardHeadlineUp(String name, String price, String change) {
    return '$name: $price, dnes růst o $change';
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
    return '$name: $price za unci';
  }

  @override
  String shareCardHeadlineAt(String name, String price) {
    return '$name: $price';
  }

  @override
  String shareCardHeadlinePoliticsNamed(String outcome, String chance) {
    return 'Podle trhů má $outcome šanci $chance';
  }

  @override
  String shareCardHeadlinePoliticsBinary(String chance) {
    return 'Podle trhů je šance $chance';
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
    return '$outcome: šance na výhru $chance';
  }

  @override
  String shareCardHeadlineCryptoBinary(String chance) {
    return 'Šance $chance, že se to stane';
  }

  @override
  String shareCardHeadlineCryptoNamed(String chance, String outcome) {
    return 'Šance $chance na $outcome';
  }

  @override
  String shareCardHeadlineEconomyBinary(String chance) {
    return 'Pravděpodobnost $chance, že to nastane';
  }

  @override
  String shareCardHeadlineEconomyNamed(String chance, String outcome) {
    return 'Pravděpodobnost $chance: $outcome';
  }

  @override
  String shareCardHeadlineSayYes(String chance) {
    return '$chance říká ano';
  }

  @override
  String shareCardHeadlineSayNo(String chance) {
    return '$chance říká ne';
  }

  @override
  String shareCardHeadlineFallback(String outcome, String chance) {
    return '$outcome: šance $chance';
  }

  @override
  String claimCardFromFriendNamed(String name) {
    return '$name, kamarád ti posílá';
  }

  @override
  String get claimCardFromFriend => 'Kamarád ti posílá';

  @override
  String claimCardPickNamed(String name) {
    return '$name, kamarád ti posílá tip';
  }

  @override
  String get claimCardPick => 'Kamarád ti posílá tip';

  @override
  String get claimCardTapClaim => 'Je to tvoje. Klepni na Vyzvednout.';

  @override
  String get bragWonCaps => 'Trefa';

  @override
  String bragWonFrom(String entry) {
    return 'Výhra z $entry';
  }

  @override
  String bragWonPaidPayout(String paid, String payout) {
    return 'Zaplaceno $paid · Vyplaceno $payout';
  }

  @override
  String get bragWonAction => 'Pochlub se touto výhrou';

  @override
  String get bragEdgeWonReceipts => 'Vyhodnoceno. Důkazy přiloženy.';

  @override
  String bragEdgeWonAgedWell(String entry) {
    return 'Vstup za $entry. Vyplatilo se.';
  }

  @override
  String bragEdgeWonRight(String amount) {
    return '$amount za správný odhad.';
  }

  @override
  String get challengeToggle => 'Vyzvi kamaráda';

  @override
  String get challengeToggleSub => 'Ať si zvolí opačnou stranu';

  @override
  String get challengeCaps => 'Vyzývám tě';

  @override
  String challengeCapsNamed(String name) {
    return '$name, vyzývám tě';
  }

  @override
  String get challengeCapsRecipient => 'Kamarád tě vyzývá';

  @override
  String challengeCapsRecipientNamed(String name) {
    return '$name, výzva pro tebe';
  }

  @override
  String get challengeMySide => 'Moje strana';

  @override
  String get challengeFriendSide => 'Kamarád';

  @override
  String get challengeYourSide => 'Tvoje strana?';

  @override
  String challengeStake(String amount) {
    return '$amount na hru, platím já';
  }

  @override
  String challengeEdgeWrong(String side) {
    return 'Jsem pro $side. Myslíš, že se pletu? Vezmi opačnou stranu.';
  }

  @override
  String challengeEdgeFight(String side) {
    return 'Říkám $side. Půjdeš do toho?';
  }

  @override
  String challengeEdgeProve(String side) {
    return '$side. Dokaž, že se pletu.';
  }

  @override
  String challengeEdgeMove(String side) {
    return 'Moje volba: $side. Jsi na tahu.';
  }

  @override
  String get shareEdgeMoneyNoStrings => 'Bez háčku. Prověřeno.';

  @override
  String get shareEdgeMoneyMakeItText => 'Peníze, ale jako zpráva.';

  @override
  String get shareEdgeMoneyLowBar => 'Rychleji než banka. Laťka je nízko.';

  @override
  String get shareEdgeMoneyNoForms => 'Žádné formuláře. Žádné řečičky.';

  @override
  String get shareEdgeMoneyActNatural => 'Překvápko. Chovej se přirozeně.';

  @override
  String get shareEdgeMoneyInAdvance => 'Rádo se stalo. Předem.';

  @override
  String shareEdgeMoneyNoQuestions(String amount) {
    return '$amount, bez zbytečných otázek.';
  }

  @override
  String get shareEdgeMoneyNotALoan => 'Dárek. Ne půjčka. Asi.';

  @override
  String get shareEdgeMoneyAllAtOnce => 'Neutrať to všechno najednou.';

  @override
  String get shareEdgeMoneyGetUsed => 'Nezvykej si.';

  @override
  String get shareEdgeMoneyLittleEgo => 'Posláno s láskou. A trochou ega.';

  @override
  String get shareEdgeMoneyNoBank => 'Banky se nikdo neptal.';

  @override
  String get shareEdgeMoneyHandlePatience => 'Bitcoin. Zacházet trpělivě.';

  @override
  String get shareEdgeMoneyStackResponsibly => 'Střádej zodpovědně.';

  @override
  String get shareEdgeMoneyNoLecture => 'Bitcoin. Přednáška není v balení.';

  @override
  String get shareEdgeMoneyTinySats => 'Pár satoshi. Velká zodpovědnost.';

  @override
  String get shareEdgeMoneySameDollars => 'Digitální dolary. Stejné dolary.';

  @override
  String get shareEdgeMoneyNoEnvelope => 'Hotovost, jen bez obálky.';

  @override
  String get shareEdgeMoneyNoExchange => 'Dolary. Bez letištní směnárny.';

  @override
  String get shareEdgePickScreenshot => 'Můj tip. Udělej si screen.';

  @override
  String get shareEdgePickSaidFirst => 'Archiv: věci, co říkám první.';

  @override
  String shareEdgePickFinalAnswer(String side) {
    return '$side. Konečná odpověď.';
  }

  @override
  String get shareEdgePickStrongOpinion => 'Není to rada. Jen silný názor.';

  @override
  String get shareEdgePickDidReading => 'Nastudováno. Většinou.';

  @override
  String get shareEdgePickToldYouSo => 'Schovávám si to na „já to říkal“.';

  @override
  String get shareEdgePickConviction => 'Přesvědčení mi padne jako ulité.';

  @override
  String get shareEdgePickNotFree => 'Názory jsou zdarma. Tenhle ne.';

  @override
  String shareEdgePickAmountSays(String amount, String side) {
    return '$amount říká: $side.';
  }

  @override
  String get shareEdgePickLowDrama => 'Málo dramatu. Hodně jistoty.';

  @override
  String get shareEdgePickInsufferable => 'Jestli to vyjde, budu k nevydržení.';

  @override
  String get shareEdgePickRevolutionary => 'Fandím favoritovi. Jak revoluční.';

  @override
  String shareEdgePickSmartCrowd(String chance) {
    return '$chance souhlasí. Chytrý dav.';
  }

  @override
  String get shareEdgePickSafePick => 'Bezpečný tip. Pořád tip.';

  @override
  String get shareEdgePickWithOdds => 'Jdu s čísly. Šokující.';

  @override
  String get shareEdgePickOnPurpose => 'Outsider. Schválně.';

  @override
  String shareEdgePickOnlySee(String chance) {
    return 'Vidí to jen $chance. Mně to nevadí.';
  }

  @override
  String get shareEdgePickLongShot => 'Šance malá. Vysvětlení krátké.';

  @override
  String get shareEdgePickContrarian => 'Proti proudu. Ne omylem.';

  @override
  String get shareEdgeTopicDebates => 'Debaty jsou šum. Šance ne.';

  @override
  String get shareEdgeTopicCoach => 'Dneska je každý trenér.';

  @override
  String get shareEdgeTopicVolatility => 'Volatilita v ceně. Bez příplatku.';

  @override
  String get shareEdgeTopicMinutes => 'Přečti si zápis. Celý.';

  @override
  String get shareEdgeMarketPickOrWatch => 'Vyber si stranu. Nebo jen koukej.';

  @override
  String get shareEdgeMarketHasOdds => 'Názory jsou zdarma. Tenhle má cenu.';

  @override
  String get shareEdgeMarketUntilResolves => 'Každý je expert. Do vyhodnocení.';

  @override
  String get shareEdgeMarketGroupChat => 'Skupinový chate, tady jsou šance.';

  @override
  String get shareEdgeMarketHotTakes => 'Horké názory? Šance v příloze.';

  @override
  String get shareEdgeMarketJustMarket => 'Není to rada. Jen trh.';

  @override
  String get shareEdgeMarketOddsMove => 'Šance se hýbou. Otázka ne.';

  @override
  String get shareEdgeMarketYourCall => 'Tvoje volba. Žádný tlak.';

  @override
  String get shareEdgeMarketDiscuss => 'Diskutujte. V klidu.';

  @override
  String get shareEdgeMarketWhereLand => 'A ty jsi na které straně?';

  @override
  String shareEdgeMarketSayDiscuss(String chance, String side) {
    return '$chance říká: $side. Diskutujte.';
  }

  @override
  String get shareEdgeMarketHarder => 'Ano, nebo ne. Snadno se řekne.';

  @override
  String get shareEdgeMarketTwoAnswers => 'Jedna otázka. Dvě odpovědi.';

  @override
  String shareEdgeMarketNotGuarantee(String chance) {
    return '$chance není záruka.';
  }

  @override
  String get shareEdgeMarketFeelings => 'Jednoduchá otázka. Smíšené pocity.';

  @override
  String get shareEdgeMarketLikely => 'Pravděpodobné neznamená jisté.';

  @override
  String shareEdgeMarketLeads(String leader) {
    return '$leader vede. Nic není rozhodnuto.';
  }

  @override
  String shareEdgeMarketCoronation(String chance) {
    return '$chance ještě není korunovace.';
  }

  @override
  String shareEdgeMarketHistoryWait(String leader) {
    return 'Graf říká $leader. Historie: počkej.';
  }

  @override
  String get shareEdgeMarketAskTomorrow => 'Dnes favorit. Zeptej se zítra.';

  @override
  String get shareEdgeMarketCrowdedField => 'Hodně jmen. Jedna odpověď.';

  @override
  String shareEdgeMarketStayTuned(String leader, String chance) {
    return '$leader: $chance. Nepřepínej.';
  }

  @override
  String get shareEdgeMarketLeadingNotWinning => 'Vést neznamená vyhrát.';

  @override
  String get shareEdgeMarketNotSureThing => 'Favorit není jistota.';

  @override
  String get shareEdgeMarketUpsets => 'Senzace se stávají. Favoriti taky.';

  @override
  String get shareEdgeMarketGameDecides => 'Rozhodne zápas. Ne komentáře.';

  @override
  String get shareEdgeMarketOddsDontPlay => 'Šance na hřiště nenastupují.';

  @override
  String get shareEdgeMarketScoreboard => 'Teď řeči. Výsledek potom.';

  @override
  String challengeEdgeComeAtMe(String side) {
    return '$side. Tak pojď.';
  }

  @override
  String challengeEdgeOnNotice(String side) {
    return 'Jsem pro $side. Dej si pozor.';
  }

  @override
  String challengeEdgeTalkCheap(String side) {
    return '$side. Řeči nic nestojí. Vyber si.';
  }

  @override
  String challengeEdgeScared(String side) {
    return '$side. Bojíš se? Chápu.';
  }

  @override
  String challengeEdgeKnowBetter(String side) {
    return '$side. Pokud to nevíš líp.';
  }

  @override
  String challengeEdgeTurnWrong(String side) {
    return 'Jsem pro $side. Teď se spleť ty.';
  }

  @override
  String challengeEdgeNotSorry(String side) {
    return '$side a vůbec se neomlouvám.';
  }

  @override
  String challengeEdgeAllYours(String side) {
    return 'Beru $side. Druhá strana je tvoje.';
  }

  @override
  String challengeEdgeConvince(String side) {
    return '$side. Přesvědč mě o opaku.';
  }

  @override
  String challengeEdgeSeeYou(String side) {
    return '$side. Uvidíme se u vyhodnocení.';
  }

  @override
  String challengeEdgeReceipts(String side) {
    return 'Jsem pro $side. Přines důkazy.';
  }

  @override
  String get shareEdgeStockJustChart => 'Není to rada. Jen graf.';

  @override
  String get shareEdgeStockFeelings => 'Grafu jsou pocity ukradené.';

  @override
  String shareEdgeStockHeardOfIt(String name) {
    return '$name. Možná ti to něco říká.';
  }

  @override
  String get shareEdgeStockActNormal => 'Zelený den. Chovej se normálně.';

  @override
  String shareEdgeStockJustChange(String change) {
    return 'Klid. Je to jen $change.';
  }

  @override
  String get shareEdgeStockIKnew => 'Neříkám, že to vím. Ale vím.';

  @override
  String get shareEdgeStockTomorrow => 'Dnes nahoru. Zítřek mě nezajímá.';

  @override
  String shareEdgeStockGreenLooks(String name) {
    return '$name v zeleném. Sluší to.';
  }

  @override
  String get shareEdgeStockEgoSteady => 'Graf nahoru. Ego beze změny.';

  @override
  String get shareEdgeStockDontClap => 'Netleskej. Jen se dívej.';

  @override
  String get shareEdgeStockDoubleDigits => 'Dvouciferně. Budiž.';

  @override
  String shareEdgeStockCheckShorts(String change) {
    return 'Nahoru o $change. Co na to shortaři?';
  }

  @override
  String get shareEdgeStockCalmAsEver => 'Červený den. Klid jako vždy.';

  @override
  String shareEdgeStockZoomOut(String change) {
    return 'Dolů o $change. Oddal graf.';
  }

  @override
  String get shareEdgeStockPanicOptional => 'Poklesy bývají. Panika volitelná.';

  @override
  String shareEdgeStockCharacterArc(String change) {
    return 'Dolů o $change. Vývoj postavy.';
  }

  @override
  String get shareEdgeStockPlotTwist => 'Pokles, ne zvrat v ději.';

  @override
  String get shareEdgeStockStillHere => 'Dnes dolů. Pořád tady.';

  @override
  String get shareEdgeStockAsIntended => 'Volatilita: funguje, jak má.';

  @override
  String get shareEdgeStockBadDay => 'Každý graf má někdy špatný den.';

  @override
  String shareEdgeStockDeepBreaths(String change) {
    return 'Dolů o $change. Zhluboka dýchej.';
  }

  @override
  String get shareEdgeStockRiveting => 'Nic se nestalo. Napínavé.';

  @override
  String get shareEdgeStockBoringUnderrated =>
      'Plochý den. Nuda je podceňovaná.';

  @override
  String get shareEdgeStockSideways => 'Do strany je taky směr.';

  @override
  String get shareEdgeStockSuspicious => 'Dnes žádné drama. Podezřelé.';

  @override
  String get shareEdgeStockNap => 'Graf si dal šlofíka.';

  @override
  String get shareEdgeStockPaintDry => 'Sleduju, jak schne barva. Pracovně.';

  @override
  String get shareEdgeStockUnchanged => 'Beze změny. V klidu.';

  @override
  String get shareEdgeStockShortUnbothered => 'Na shortu a v klidu.';

  @override
  String get shareEdgeStockNotEverythingUp => 'Ne všechno roste.';

  @override
  String get shareEdgeStockGravity => 'Gravitace je taky strategie.';

  @override
  String get shareEdgeStockShortHype => 'Shortuju hype. Zdvořile.';

  @override
  String get shareEdgeStockShortContrarian => 'Proti proudu. S grafem.';

  @override
  String get shareEdgeStockFlipSide => 'Někdo musí stát na druhé straně.';

  @override
  String shareEdgeStockAsPlanned(String change) {
    return 'Dolů o $change. Podle plánu.';
  }

  @override
  String get shareEdgeStockICanWait => 'Dnes nahoru. Počkám si.';

  @override
  String get shareEdgeBragQuietlyGreen => 'Potichu v plusu.';

  @override
  String get shareEdgeBragGreenSuits => 'Zelená mi sluší.';

  @override
  String get shareEdgeBragCopyMe => 'Nevysvětluju. Kopírovat se nebude.';

  @override
  String get shareEdgeBragHumbleWorking => 'Skromnost? Pracuju na tom.';

  @override
  String get shareEdgeBragNotVibes => 'Výsledky, ne dojmy.';

  @override
  String get shareEdgeBragMildlyPleased => 'Žádné překvapení. Mírná radost.';

  @override
  String get shareEdgeBragNotAPromise => 'Minulé výsledky. Žádný slib.';

  @override
  String get shareEdgeBragBeforeItChanges => 'Screenshot, než se to změní.';

  @override
  String get shareEdgeBragMainCharacter => 'Energie hlavní postavy.';

  @override
  String shareEdgeBragUnbearable(String amount) {
    return '$amount. Teď budu k nevydržení.';
  }

  @override
  String get shareEdgeBragBeingCalm => 'Tohle jsem já v klidu.';

  @override
  String get shareEdgeBragAllegedly => 'Velké číslo. Malé ego. Prý.';

  @override
  String get shareEdgeBragStillAWin => 'Malá výhra. Pořád výhra.';

  @override
  String shareEdgeBragRome(String amount) {
    return '$amount. Řím taky nevznikl za den.';
  }

  @override
  String get shareEdgeBragModest => 'Skromné. Jako já.';

  @override
  String get shareEdgeBragHumbled => 'Dočasná lekce pokory.';

  @override
  String get shareEdgeBragRedPhase => 'Červená je jen fáze.';

  @override
  String shareEdgeBragLessons(String amount) {
    return 'Mínus $amount. Lekce v ceně.';
  }

  @override
  String get shareEdgeBragNotOut => 'Dole, ale ne mimo hru.';

  @override
  String get shareEdgeBragGrowth => 'Sdílím svoje ztráty. Osobní růst.';

  @override
  String get shareEdgeBragHumbleEra => 'Tohle je moje éra pokory.';

  @override
  String get shareEdgeBragOnTheChin => 'Rána přijata. S grácií.';

  @override
  String get shareEdgeBragNotMyBest => 'Ne můj nejlepší. Ne můj poslední.';

  @override
  String get shareEdgeBragDignified => 'Červená, ale s důstojností.';

  @override
  String get shareEdgeBragTuition => 'Ztráty jsou školné.';

  @override
  String get shareEdgeBragNetCalm => 'Na nule. V klidu.';

  @override
  String get shareEdgeBragBalanced => 'Rovně. Dokonale vyvážené.';

  @override
  String get shareEdgeBragDidntPanic => 'Bez výhry. Bez ztráty. Bez paniky.';

  @override
  String get shareEdgeBragUndefeated => 'Vyrovnaný účet je neporažený.';

  @override
  String get shareEdgeBragWithStyle => 'Do strany, ale se stylem.';

  @override
  String get shareEdgeBragSharedAnyway => 'Není na co koukat. Sdílím stejně.';

  @override
  String get shareEdgeBragSteadyHands => 'Rovná čára. Klidná ruka.';

  @override
  String get shareEdgeBragBlinked => 'Trh mrkl. Já ne.';

  @override
  String get shareEdgeBragEvenTemper => 'Vyrovnané. Jako moje nervy.';

  @override
  String get shareEdgeBragNoDrama => 'Nula dramatu. Nula změn.';

  @override
  String get bragEdgeWonToldPolitely => 'Bylo řečeno. Zdvořile.';

  @override
  String get bragEdgeWonNormal => 'Měl jsem pravdu. Zůstanu normální.';

  @override
  String get bragEdgeWonMyFavour => 'Vyhodnoceno v můj prospěch.';

  @override
  String get bragEdgeWonPaysSometimes => 'Mít pravdu se vyplácí. Občas.';

  @override
  String get bragEdgeWonAgreed => 'Trh souhlasil. Nakonec.';

  @override
  String get bragEdgeWonMySide => 'Moje strana to dotáhla.';

  @override
  String get bragEdgeWonThenPayout => 'Nejdřív trpělivost, pak výplata.';

  @override
  String get bragEdgeWonNoNotes => 'Bez připomínek.';

  @override
  String get bragEdgeWonFutureSelf => 'Screenshot pro budoucí já.';

  @override
  String get bragEdgeWonEarlyThenRight => 'Nejdřív moc brzy, pak přesně.';

  @override
  String get bragEdgeWonCollecting => 'Potichu vybírám.';

  @override
  String get bragEdgeWonNotSurprised => 'Tvářit se překvapeně? Nejde mi to.';

  @override
  String get receiptEdgeSentNoHold => 'Odesláno. Žádná čekací melodie.';

  @override
  String get receiptEdgeSentBeforeBank => 'Hotovo dřív, než banka otevřela.';

  @override
  String get receiptEdgeSentDrama => 'Peníze se pohnuly. Drama ne.';

  @override
  String get receiptEdgeSentBusinessDays => 'Vteřiny, ne pracovní dny.';

  @override
  String get receiptEdgeSentThankLater => 'Odesláno. Poděkuješ později.';

  @override
  String get receiptEdgeSentEfficient => 'Štědře a efektivně.';

  @override
  String get receiptEdgeSentOneTap => 'Jedno klepnutí. Žádné formuláře.';

  @override
  String get receiptEdgeSentPaidUp => 'Splaceno. Jdu dál.';

  @override
  String get receiptEdgeSentAdult => 'Vyrovnáno. Po dospělácku.';

  @override
  String receiptEdgeSentGone(String amount) {
    return '$amount pryč za pár vteřin.';
  }

  @override
  String get receiptEdgeSentSaga => 'Poslat peníze nemá být sága.';

  @override
  String get receiptEdgeReceivedCasual => 'Přišly peníze. Dělám, že nic.';

  @override
  String get receiptEdgeReceivedNoted => 'Přijato. Zaznamenáno. Oceněno.';

  @override
  String receiptEdgeReceivedRicher(String amount) {
    return 'O $amount bohatší. V klidu.';
  }

  @override
  String get receiptEdgeReceivedThankYou => 'Dorazilo dřív než „díky“.';

  @override
  String get receiptEdgeReceivedMoodUp => 'Peníze tu. Nálada nahoru.';

  @override
  String get receiptEdgeReceivedGrace => 'Přijato s grácií.';

  @override
  String get receiptEdgeReceivedAskTwice => 'Ani nebylo třeba prosit dvakrát.';

  @override
  String get receiptEdgeReceivedUnscheduled => 'Výplata mimo plán.';

  @override
  String get receiptEdgeReceivedNoMiddle => 'Dorazilo. Žádná banka mezi námi.';

  @override
  String get receiptEdgeReceivedCompliments => 'Přijímám komplimenty i platby.';

  @override
  String get receiptEdgeIncomingAlmost => 'Už to skoro je. Nestůj nad tím.';

  @override
  String get receiptEdgeIncomingLoading => 'Načítá se. Klid.';

  @override
  String get receiptEdgeIncomingRefreshing => 'Je na cestě. Refresh nepomůže.';

  @override
  String get receiptEdgeIncomingNotChecking => 'Je na cestě. Nekontroluju.';

  @override
  String get receiptEdgeIncomingPending => 'Zpracovává se. Jako vše dobré.';

  @override
  String get receiptEdgeIncomingPatienceMode =>
      'Na cestě. Režim trpělivosti zapnut.';

  @override
  String get receiptEdgeIncomingSnacks => 'Na cestě. Svačina není v ceně.';

  @override
  String get receiptEdgeIncomingMinute => 'Dobré věci chvíli trvají.';

  @override
  String get receiptEdgeIncomingMotion => 'Peníze v pohybu.';

  @override
  String get receiptEdgeIncomingWatched => 'Sledovaný převod nikdy nedorazí.';

  @override
  String get receiptEdgeMovedFurniture => 'Přestavuju nábytek.';

  @override
  String get receiptEdgeMovedDidntLose => 'Přesunuto. Neztraceno.';

  @override
  String get receiptEdgeMovedPockets => 'Z levé kapsy do pravé.';

  @override
  String get receiptEdgeMovedRelocated => 'Peníze se přestěhovaly.';

  @override
  String get receiptEdgeMovedNewRoom => 'Stejný majitel. Nový pokoj.';

  @override
  String get receiptEdgeMovedHousekeeping => 'Úklid, ale v penězích.';

  @override
  String get receiptEdgeMovedShuffle => 'Strategické přeskupení.';

  @override
  String get receiptEdgeMovedGrownUp => 'Přesouvám peníze po dospělácku.';

  @override
  String get receiptEdgeMovedOrganised => 'Uspořádáno. Na chvíli.';

  @override
  String get receiptEdgeMovedTidying => 'Jen uklízím.';

  @override
  String get receiptEdgeMovedAllocating => 'Alokuju. Velmi klidně.';

  @override
  String get receiptEdgeBoughtOverthink => 'Bez zbytečného přemýšlení.';

  @override
  String get receiptEdgeBoughtPile => 'Přihozeno na hromádku.';

  @override
  String get receiptEdgeBoughtAccumulation => 'Tichá akumulace.';

  @override
  String get receiptEdgeBoughtToldNoOne => 'Nikdo to nevěděl. Až doteď.';

  @override
  String get receiptEdgeBoughtNotTiming => 'Nakupuju, nečasuju.';

  @override
  String receiptEdgeBoughtConviction(String amount) {
    return '$amount čistého přesvědčení.';
  }

  @override
  String get receiptEdgeBoughtPatience => 'Nejdřív koupit. Pak trpělivost.';

  @override
  String get receiptEdgeBoughtNoise => 'Nakupuju. Ignoruju šum.';

  @override
  String get receiptEdgeBoughtBackToDay => 'Koupeno. A jedu dál.';

  @override
  String get receiptEdgeBoughtShoes => 'Někdo si kupuje boty.';

  @override
  String get receiptEdgeSoldKeptCool => 'Něco prodáno. Chladná hlava.';

  @override
  String get receiptEdgeSoldNoRegrets => 'Převedeno. Bez lítosti. Zatím.';

  @override
  String get receiptEdgeSoldDidntCheck => 'Prodáno. Cenu už nekontroluju.';

  @override
  String get receiptEdgeSoldLiquidity => 'Likvidita získána.';

  @override
  String get receiptEdgeSoldLeftDrama => 'Peníze beru. Drama nechávám.';

  @override
  String get receiptEdgeSoldSleeping => 'Prodáno. Spím klidně.';

  @override
  String get receiptEdgeSoldCashPosition => 'Hotovost je taky pozice.';

  @override
  String get receiptEdgeSoldDeliberately => 'Do hotovosti. Záměrně.';

  @override
  String get receiptEdgeSoldPressed => 'Tlačítko Prodat: zmáčknuto. V klidu.';

  @override
  String get receiptEdgeSoldLittleCash => 'Trocha hotovosti nikdy neuškodí.';

  @override
  String get receiptEdgePredictedCommitted => 'Rozhodnuto. Skoro.';

  @override
  String get receiptEdgePredictedHardPart => 'Nejtěžší je čekání.';

  @override
  String get receiptEdgePredictedSkin => 'Názor, teď i s vlastními penězi.';

  @override
  String get receiptEdgePredictedNails => 'Zadáno. Nehty v pořádku.';

  @override
  String get receiptEdgePredictedTookSide => 'Strana zvolena. Klid zachován.';

  @override
  String get receiptEdgePredictedJustMySide => 'Není to rada. Jen moje strana.';

  @override
  String get receiptEdgePredictedResolution => 'Uvidíme se u vyhodnocení.';

  @override
  String receiptEdgePredictedThatsThePost(String amount, String side) {
    return '$amount na $side. To je celý post.';
  }

  @override
  String get receiptEdgeUpInUpOut => 'Dovnitř. Nahoru. Ven.';

  @override
  String get receiptEdgeUpEgo => 'Zisk beru. Ego nechávám.';

  @override
  String get receiptEdgeUpWhileGreen => 'Odchod, dokud bylo zeleno.';

  @override
  String get receiptEdgeUpWhenToLeave => 'Vědět, kdy odejít, je umění.';

  @override
  String receiptEdgeUpDoneHere(String amount) {
    return '$amount. Tady hotovo.';
  }

  @override
  String get receiptEdgeUpBooked => 'Zaúčtováno.';

  @override
  String get receiptEdgeUpNoEncore => 'Zelený odchod. Bez přídavku.';

  @override
  String get receiptEdgeUpGreed => 'Chamtivost není strategie.';

  @override
  String get receiptEdgeUpDiscipline => 'Odchod v plusu. Vzácná disciplína.';

  @override
  String get receiptEdgeUpWinIsWin => 'Výhra je výhra.';

  @override
  String get receiptEdgeDownDignity => 'Ztráta uťata. Důstojnost zachována.';

  @override
  String get receiptEdgeDownExits => 'Odejít je taky umění.';

  @override
  String get receiptEdgeDownQuick => 'Vedle, ale rychle vyřešeno.';

  @override
  String get receiptEdgeDownLessonKept => 'Brzký odchod. Lekce zůstává.';

  @override
  String get receiptEdgeDownStubborn => 'Radši odejít než trucovat.';

  @override
  String get receiptEdgeDownTookL => 'Prohra přijata. Účtenka zůstává.';

  @override
  String get receiptEdgeDownNotMyDay => 'Zavřeno. Není můj den.';

  @override
  String get receiptEdgeDownZeroTears => 'Červený odchod. Nula slz.';

  @override
  String get receiptEdgeDownHalfSkill => 'Přiznat to je půl úspěchu.';

  @override
  String receiptEdgeDownTuition(String amount) {
    return '$amount. Školné zaplaceno.';
  }

  @override
  String get receiptEdgeFlatRoundTrip => 'Zpáteční cesta. Bez suvenýrů.';

  @override
  String get receiptEdgeFlatWiser => 'Zpátky na začátku. Moudřejší.';

  @override
  String get receiptEdgeFlatZeroStress => 'Nulový součet. Nulový stres.';

  @override
  String get receiptEdgeFlatNoHarm => 'Bez škody. Bez faulu.';

  @override
  String get receiptEdgeFlatShrugged => 'Trh pokrčil rameny. Já taky.';

  @override
  String get receiptEdgeFlatStory => 'Čistý výsledek: historka.';

  @override
  String get receiptEdgeLostNextQuestion => 'Další otázka.';

  @override
  String get receiptEdgeLostRudely => 'Trh nesouhlasil. Nezdvořile.';

  @override
  String get receiptEdgeLostHumour => 'Jedna prohra. Humor zůstává.';

  @override
  String get receiptEdgeLostCompany => 'Vedle, ale v dobré společnosti.';

  @override
  String get receiptEdgeLostOnMe => 'Tohle jde za mnou.';

  @override
  String get receiptEdgeLostConfidence => 'Lehčí peněženka. Stejná jistota.';

  @override
  String get receiptEdgeLostWrongly => 'Tipnuto. Špatně.';

  @override
  String get receiptEdgeLostGraceful => 'Prohrávat s grácií je flex.';

  @override
  String get receiptEdgeLostOddsWereOdds => 'Šance byly, jaké byly.';

  @override
  String get receiptEdgeLostAlreadyMoved => 'Jdu dál. Vlastně už jsem dál.';

  @override
  String get receiptEdgeLostUpLesson => 'Predikce v mínusu. Lekce v plusu.';

  @override
  String get receiptEdgePaidResolved => 'Vyhodnoceno. Přijato.';

  @override
  String get receiptEdgePaidNormal => 'Výplata je tu. Chovám se normálně.';

  @override
  String receiptEdgePaidInFull(String amount) {
    return '$amount, vyplaceno v plné výši.';
  }

  @override
  String get receiptEdgePaidCourtesy => 'Výplata. Sponzor: správný odhad.';

  @override
  String get receiptEdgeOpenedPulse => 'Pozice otevřena. Tep v normě.';

  @override
  String get receiptEdgeOpenedCalmly => 'Klidný vstup. Klidný výstup.';

  @override
  String receiptEdgeOpenedInAt(String price) {
    return 'Vstup za $price. Zaznamenáno.';
  }

  @override
  String get receiptEdgeOpenedNotRefreshing =>
      'Uvnitř. Neobnovuju každou minutu.';

  @override
  String get receiptEdgeOpenedSized => 'Přesvědčení v rozumné velikosti.';

  @override
  String get receiptEdgeOpenedJustMine => 'Není to rada. Jen můj obchod.';

  @override
  String get receiptEdgeOpenedUnderstanding => 'Graf a já si rozumíme.';

  @override
  String get receiptEdgeOpenedMyProblem => 'Můj vstup. Můj problém.';

  @override
  String get receiptEdgeOpenedEither => 'Oba směry? Žádný problém.';

  @override
  String shareMessageChallengeNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, můj tip: $outcome na $title. Vezmi opačnou stranu, nebo se přidej. $amount platím já: $url';
  }

  @override
  String shareMessageChallengeUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Můj tip: $outcome na $title. Vezmi opačnou stranu, nebo se přidej. $amount platím já: $url';
  }

  @override
  String get claimChallengeOtherSide => 'Vzít opačnou stranu';

  @override
  String get claimChallengeSameSide => 'Stejná strana jako kamarád';

  @override
  String claimChallengeFriendOn(String outcome) {
    return 'Kamarád je pro $outcome';
  }

  @override
  String get activityLatest => 'Nejnovější';

  @override
  String get activityEarlier => 'Dříve';

  @override
  String polyRowLeads(String leader, String chance) {
    return '$leader vede · $chance';
  }

  @override
  String get predictAboveTarget => 'nad cílem';

  @override
  String get predictBelowTarget => 'pod cílem';

  @override
  String get sendAPrediction => 'Poslat predikci';

  @override
  String get sendAnInvestment => 'Poslat investici';

  @override
  String get sendAPredictionSub => 'Dostanou predikci, kterou vybereš';

  @override
  String get sendAnInvestmentSub => 'Dostanou investici, kterou vybereš';

  @override
  String get sendPickOutcomeSub => 'Vyber výsledek, který dostanou';

  @override
  String get sendPickAmountSub => 'Kolik dostanou?';

  @override
  String get sendToAFriendLabel => 'Kamarádovi';

  @override
  String get sendPickRowSub => 'Nebo investici. Vyhledej trh, vyber stranu';

  @override
  String get chartSheetChartType => 'Typ grafu';

  @override
  String get chartGroupTrend => 'Trend';

  @override
  String get chartGroupMomentum => 'Momentum';

  @override
  String get chartGroupVolatility => 'Volatilita';

  @override
  String get chartGroupDisplay => 'Zobrazení';

  @override
  String get chartLogScaleNote => 'Stejné % pohyby, stejná výška';

  @override
  String get chartYourTrades => 'Tvoje obchody';

  @override
  String get chartYourTradesNote => 'Tvoje nákupy a prodeje na tomto trhu';

  @override
  String get chartIndSmaNote => 'Dlouhodobý trend, otáčí se pomalu';

  @override
  String get chartIndStNote => 'Posuvný stop, který se otočí s trendem';

  @override
  String get chartIndSrsiNote => 'Rychlé výkyvy překoupenosti a přeprodanosti';

  @override
  String get chartIndAtrNote => 'Jak daleko se jedno období obvykle pohne';

  @override
  String get chartIndIchimokuNote => 'Trend a úrovně v jednom oblaku';

  @override
  String get chartIndPivotNote => 'Dnešní úrovně ze včerejšího rozpětí';

  @override
  String get chartIndAdxNote => 'Jak silný je trend';

  @override
  String get chartIndObvNote => 'Zda pohyb podporuje objem';

  @override
  String get chartIndVp => 'Objemový profil';

  @override
  String get chartIndVpNote => 'Ceny, kde se nejvíc obchodovalo';

  @override
  String chartPriceLimit(String name) {
    return '$name je vypnuto: na cenu se vejdou čtyři';
  }

  @override
  String chartIndSettingsTitle(String name) {
    return 'Nastavení $name';
  }

  @override
  String get chartParamLength => 'Délka';

  @override
  String get chartParamFast => 'Rychlá';

  @override
  String get chartParamSlow => 'Pomalá';

  @override
  String get chartParamSignal => 'Signál';

  @override
  String get chartParamMultiplier => 'Násobitel';

  @override
  String get chartParamRsiLength => 'Délka RSI';

  @override
  String get chartParamStochLength => 'Délka stochastiku';

  @override
  String get chartParamSmoothK => 'Vyhlazení %K';

  @override
  String get chartParamSmoothD => 'Vyhlazení %D';

  @override
  String get chartParamRows => 'Řádky';

  @override
  String get chartParamSmoothing => 'Vyhlazení';

  @override
  String get chartParamConversion => 'Konverzní linie';

  @override
  String get chartParamBase => 'Základní linie';

  @override
  String get chartParamSpanB => 'Rozpětí B';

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
  String get polyPeriodFirstHalf => '1. poločas';

  @override
  String get polyPeriodSecondHalf => '2. poločas';

  @override
  String polyPeriodQuarter(int number) {
    return 'Q$number';
  }

  @override
  String polyPeriodPeriod(int number) {
    return '$number. třetina';
  }

  @override
  String get polyPeriodFirstFive => 'Prvních 5 směn';

  @override
  String get polyPeriodFirstInning => '1. směna';

  @override
  String get polyLineSetHandicap => 'Handicap na sety';

  @override
  String get polyLineTotalGames => 'Celkem her';

  @override
  String get polyLineTotalSets => 'Celkem setů';

  @override
  String get polyLineTotalKills => 'Celkem zabití';

  @override
  String get polyLineTotalRounds => 'Celkem kol';

  @override
  String get polyLineDuration => 'Délka';

  @override
  String get polyLineTeamTotals => 'Týmové součty';

  @override
  String get polyLinePlayers => 'Hráči';

  @override
  String polyLinesNotTrading(int count) {
    return 'Zatím se neobchoduje · $count';
  }

  @override
  String polyLinesSettled(int count) {
    return 'Rozhodnuté · $count';
  }

  @override
  String get polySideOver => 'Více';

  @override
  String get polySideUnder => 'Méně';

  @override
  String get sendPickCardSub => 'Vyber trh, stranu a částku';

  @override
  String get sendPredictionCta => 'Poslat predikci';

  @override
  String get sendInvestmentCta => 'Poslat investici';

  @override
  String get sendPickYourFriend => 'Tvůj kamarád';

  @override
  String sendPickGets(String who, String amount, String market, String side) {
    return '$who dostane $amount na $market — $side';
  }

  @override
  String sendPickSideAtChance(String side, String chance) {
    return '$side při $chance';
  }

  @override
  String get sendPickHowItWorks => 'Vyzvedne si je a jedním klepnutím zadá';

  @override
  String get shareCardPredictionForYou => 'Predikce pro tebe';

  @override
  String shareCardPredictionForNamed(String name) {
    return '$name, predikce pro tebe';
  }

  @override
  String get slipShareEnterAmount => 'Zadej částku k odeslání';

  @override
  String slipShareMinimum(String amount) {
    return 'Pro odeslání zadej aspoň $amount';
  }

  @override
  String slipShareYesOnly(String outcome) {
    return 'Poslat jde jen „Ano“ na $outcome. Přepni na „Ano“ a pošli to.';
  }

  @override
  String get sendPickMarketHow =>
      'Najdi trh, vyber stranu a částku a pak klepni na Sal a pošli to';

  @override
  String slipSendCta(String amount, String side) {
    return 'Poslat $amount · $side';
  }

  @override
  String slipSendYesOnly(String outcome) {
    return 'Poslat jde jen „Ano“ na $outcome';
  }

  @override
  String get sendPickChipFriend => 'Posíláš kamarádovi';

  @override
  String get sendPickSearchHint => 'Hledat predikce a investice';

  @override
  String get sendPickSheetTitle => 'Vyber dárek';

  @override
  String sendPickSheetTitleNamed(String name) {
    return 'Vyber dárek pro příjemce: $name';
  }

  @override
  String sendPickChipForNamed(String name) {
    return 'Příjemce: $name';
  }

  @override
  String sendPickTradeSide(String side) {
    return 'Poslat $side';
  }

  @override
  String get sendPickBarPickOutcome => 'Vyber výsledek';

  @override
  String sendPickBarBuyingFor(String name) {
    return 'Koupíš to a dostane to $name';
  }

  @override
  String get sendPickBarBuyingForFriend => 'Kupuješ to pro kamaráda';

  @override
  String get inviteCardCaps => 'Máš pozvánku';

  @override
  String inviteCardDiscount(String discount) {
    return 'Sleva $discount';
  }

  @override
  String get inviteCardFees => 'na poplatky Kute';

  @override
  String get inviteCardJoin => 'Přidej se ke mně na Kute';

  @override
  String get inviteCardUseCode => 'Při registraci použij můj kód';

  @override
  String get shareEdgeInviteWelcome => 'Přivedl jsem tě sem. Není zač.';

  @override
  String get shareEdgeInviteGroupChat =>
      'Tvůj skupinový chat tohle potřeboval.';

  @override
  String get shareEdgeInviteSurprised =>
      'Dostal jsi doporučení. Tvař se překvapeně.';

  @override
  String get shareEdgeInviteTwice => 'Nenuť mě ptát se dvakrát.';

  @override
  String get shareEdgeInviteChainLetter =>
      'Není to řetězový e-mail. Je to o něco lepší.';

  @override
  String get shareEdgeInviteCut =>
      'Já dostanu podíl. Ty slevu. Všichni jsou v pohodě.';

  @override
  String get shareEdgeInviteFees => 'Nižší poplatky. Stejně názorů.';

  @override
  String get shareEdgeInviteDog => 'Sleva je skutečná. Psa to nechává klidným.';

  @override
  String get balanceGoalShareMyLevel => 'Sdílet moji úroveň';

  @override
  String get goalCardCaps => 'Moje úroveň';

  @override
  String get shareEdgeGoalNotFlex => 'Žádné chlubení. Jen úroveň.';

  @override
  String get shareEdgeGoalUnimpressed => 'Sal to prověřil. Pořád bez dojmu.';

  @override
  String get shareEdgeGoalNoRush => 'Úroveň po úrovni. Žádný spěch.';

  @override
  String get shareEdgeGoalNobodyAsked => 'Nikdo se neptal. Sdílím stejně.';

  @override
  String get shareEdgeGoalSaysNothing =>
      'Sal říká, že to nic není. Říká to často.';

  @override
  String get shareEdgeGoalOnPurpose => 'Pomalý výstup. Schválně.';

  @override
  String get shareEdgeGoalNoTrophy => 'Žádná trofej. Jen pes a úroveň.';

  @override
  String get shareEdgeGoalYourTurn => 'Jsi na řadě. Sal počká.';

  @override
  String get receiveArrivesAsBitcoin => 'Dorazí jako bitcoin';

  @override
  String get sendEmailNoLightning => 'E-mail, bez adresy Lightning';

  @override
  String get barNeedLightningAddress => 'Žádná adresa Lightning';

  @override
  String get orderNoticePlacingPrediction => 'Zadává se tvá predikce';

  @override
  String get orderNoticePlacingOrder => 'Zadává se tvůj pokyn';

  @override
  String get orderNoticeWaitingMoney => 'Čekáme, až dorazí tvé peníze';

  @override
  String get orderNoticeConverting => 'Převádíme tvé dolary';

  @override
  String get orderNoticeSettingUp => 'Nastavujeme tvůj účet';

  @override
  String get orderNoticeSending => 'Odesíláme tvůj pokyn';

  @override
  String get orderNoticeConfirming => 'Ověřuje se u platformy';

  @override
  String get orderNoticePredictionPlaced => 'Predikce zadána';

  @override
  String get orderNoticeOrderPlaced => 'Pokyn zadán';

  @override
  String get orderNoticePredictionNotPlaced => 'Predikce nebyla zadána';

  @override
  String get orderNoticeOrderNotPlaced => 'Pokyn nebyl zadán';

  @override
  String get orderNoticeNotConfirmed => 'Zatím nepotvrzeno';

  @override
  String get orderNoticeOpenToSee => 'Otevři Kute a podívej se, co se stalo.';

  @override
  String get orderNoticeProgressChannel => 'Zadávané pokyny';

  @override
  String get orderNoticeProgressChannelDescription =>
      'Průběh predikce nebo pokynu, když je Kute na pozadí.';

  @override
  String get orderNoticeResultChannel => 'Výsledky pokynů';

  @override
  String get orderNoticeResultChannelDescription =>
      'Zda predikce nebo pokyn zadané, když byl Kute na pozadí, prošly.';

  @override
  String get predictionsInstant => 'Okamžité';

  @override
  String get categoryInstantLengths => '5 min · 15 min · 1 hodina · 4 hodiny';

  @override
  String get categoryFiveMinuteMarkets => '5minutové trhy';

  @override
  String predictRoundNow(String time) {
    return 'Teď · $time';
  }

  @override
  String get predictRoundNoPricesYet => 'Zatím bez cen';

  @override
  String predictQuickWin(String amount, String payout) {
    return '$amount · výhra $payout';
  }

  @override
  String predictUpOrDownLength(String asset, String length) {
    return '$asset nahoru, nebo dolů · $length';
  }

  @override
  String get standingPlacingPrediction => 'Zadáváme vaši předpověď';

  @override
  String get standingPlacingOrder => 'Zadáváme váš příkaz';

  @override
  String get standingPlacingInvestment => 'Zadáváme vaši investici';

  @override
  String get standingPredictionPlaced => 'Předpověď zadána';

  @override
  String get standingOrderPlaced => 'Příkaz zadán';

  @override
  String get standingPredictionFailed =>
      'Vaše předpověď nebyla zadána. Peníze jsou v Předpovědích, k dispozici.';

  @override
  String get standingOrderFailed =>
      'Váš příkaz nebyl zadán. Peníze jsou v Investování, k dispozici.';

  @override
  String get standingPredictionCancelled =>
      'Zrušeno. Peníze zůstávají v Předpovědích, k dispozici.';

  @override
  String get standingOrderCancelled =>
      'Zrušeno. Peníze zůstávají v Investování, k dispozici.';

  @override
  String standingPriceMoved(String price) {
    return 'Cena se změnila na $price. Klepnutím zadáte za novou cenu.';
  }

  @override
  String get standingStagePlacing => 'Zadáváme';

  @override
  String get standingStageApproval => 'Čeká na vaše schválení';

  @override
  String get activityDollarsYield => 'Výnos z Dolarů';

  @override
  String chartHintPointOf(int current, int total) {
    return 'Bod $current z $total: klepni do grafu.';
  }

  @override
  String get chartHintFinishShape =>
      'Klepni znovu na poslední bod pro dokončení.';

  @override
  String get chartToolGroupChannels => 'Kanály';

  @override
  String get chartToolGroupFibonacci => 'Fibonacci';

  @override
  String get chartToolGroupPositionsMeasure => 'Pozice a měření';

  @override
  String chartToolGroupShowAll(String group) {
    return 'Všechny nástroje: $group';
  }

  @override
  String get chartLineWidth => 'Tloušťka čáry';

  @override
  String get chartFillOpacity => 'Výplň';

  @override
  String get chartDrawingLabels => 'Popisky';

  @override
  String get chartTextSize => 'Velikost textu';

  @override
  String get chartFibLevels => 'Úrovně';

  @override
  String chartPositionTarget(String price, String change) {
    return 'Cíl $price  $change';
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
      other: '$count svíček',
      few: '$count svíčky',
      one: '1 svíčka',
    );
    return '$_temp0 · $duration';
  }

  @override
  String get hlAdvTpNotPlaced => 'Take-profit nebyl zadán.';

  @override
  String get hlAdvSlNotPlaced => 'Stop-loss nebyl zadán.';

  @override
  String get hlAdvTpSlNotPlaced => 'Take-profit a stop-loss nebyly zadány.';

  @override
  String hlAdvScaleLegsPlaced(int placed, int total) {
    return 'Zadáno bylo jen $placed z $total objednávek.';
  }

  @override
  String get hlAdvPartlyFilled => 'Objednávka částečně vyplněna';

  @override
  String get hlAdvStillOpen => 'Stále otevřeno';

  @override
  String get hlAdvRestStillOpen => 'Zbytek objednávky je stále otevřený.';

  @override
  String hlAdvTwapMinimum(String amount) {
    return 'Objednávka TWAP musí mít alespoň $amount.';
  }

  @override
  String hlAdvTwapRunning(int minutes) {
    return 'Vaše objednávka TWAP běží $minutes min.';
  }

  @override
  String hlAdvScaleCountRange(int min, int max) {
    return 'Škálování bere $min až $max objednávek.';
  }

  @override
  String get hlAdvScaleSamePrice => 'Počáteční a koncová cena se musí lišit.';

  @override
  String get hlAdvScaleBelowPrice => 'Obě ceny musí být pod aktuální cenou.';

  @override
  String get hlAdvScaleAbovePrice => 'Obě ceny musí být nad aktuální cenou.';

  @override
  String get hlAdvSlPastLiquidation =>
      'Tento stop-loss je za odhadovanou likvidační cenou, takže pozice může být zlikvidována dřív.';

  @override
  String get hlAdvTrailingNotApproved =>
      'Objednávka se vyplnila, ale trailing stop nebyl zadán, protože nebyl schválen.';

  @override
  String get getAppBannerTitle => 'Stáhni si aplikaci Kute';

  @override
  String get getAppBannerSubtitle => 'K dispozici pro iPhone a Android';

  @override
  String get chartPriceScale => 'Cenová stupnice';

  @override
  String get shareOpenInBrowserSafari =>
      'Tato stránka je otevřená v jiné aplikaci. Pro Face ID a uchování peněženky ji otevřete v Safari.';

  @override
  String get shareOpenInBrowserChrome =>
      'Tato stránka je otevřená v jiné aplikaci. Chcete-li použít přístupový klíč a uchovat peněženku, otevřete ji v Chromu.';

  @override
  String get shareOpenInAppBody => 'Máte aplikaci Kute? Otevřete to tam.';

  @override
  String get shareOpenInApp => 'Otevřít v aplikaci';

  @override
  String get hlLeftLedgerStopsOpen =>
      'Uzavření s Ledgerem nezruší příkazy stop a take profit dané pozice: každé zrušení vyžaduje váš Ledger. Zrušte je v Příkazech, aby neuzavřely novou pozici.';

  @override
  String get maxChoiceDollars => 'Dolary';

  @override
  String get maxChoiceWallet => 'Dolary a Bitcoin';

  @override
  String get maxChoiceWalletNote =>
      'Váš Bitcoin se pro tento příkaz směnil na dolary.';

  @override
  String get passkeyFoundTitleOne => 'Našli jsme tvou peněženku';

  @override
  String get passkeyFoundTitleMany => 'Našli jsme tvé peněženky';

  @override
  String passkeyFoundBodyOne(String method) {
    return 'Je uložená pomocí $method. Obnov ji, nebo vytvoř novou peněženku.';
  }

  @override
  String passkeyFoundBodyMany(String method) {
    return 'Jsou uložené pomocí $method. Obnov jednu z nich, nebo vytvoř novou peněženku.';
  }

  @override
  String get passkeyFoundRestore => 'Obnovit';

  @override
  String get passkeyFoundCreateNew => 'Vytvořit novou peněženku';

  @override
  String get passkeyFoundFindOlder => 'Najít starší peněženky';

  @override
  String get passkeyFoundFindNewer => 'Najít novější peněženky';

  @override
  String get passkeyReadyTitle => 'Vytvoř si peněženku';

  @override
  String passkeyReadyBody(String method) {
    return '$method je připraveno. Vytvořit s ním peněženku?';
  }

  @override
  String get orderWaiting => 'Čeká';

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
    return 'Koupit $outcome · za $price nebo méně';
  }

  @override
  String waitingPolySellLine(String outcome, String price) {
    return 'Prodat $outcome · za $price nebo více';
  }

  @override
  String waitingNowFillsAt(String now, String price) {
    return 'Teď $now · vyplní se za $price';
  }

  @override
  String waitingFillsAt(String price) {
    return 'Vyplní se za $price';
  }

  @override
  String waitingBuyAt(String price) {
    return 'koupit za $price';
  }

  @override
  String waitingSellAt(String price) {
    return 'prodat za $price';
  }

  @override
  String waitingNowAbove(String now, String percent) {
    return 'Teď $now · $percent nad vaší cenou';
  }

  @override
  String waitingNowBelow(String now, String percent) {
    return 'Teď $now · $percent pod vaší cenou';
  }

  @override
  String waitingNowAtPrice(String now) {
    return 'Teď $now · na vaší ceně';
  }

  @override
  String waitingTwapElapsed(String percent) {
    return 'Uplynulo $percent %';
  }

  @override
  String get orderScreenYourPrice => 'Vaše cena';

  @override
  String get orderScreenNow => 'Teď';

  @override
  String orderScreenAbove(String percent) {
    return '$percent nad';
  }

  @override
  String orderScreenBelow(String percent) {
    return '$percent pod';
  }

  @override
  String get orderScreenFilledSoFar => 'Zatím vyplněno';

  @override
  String get orderScreenChangePrice => 'Změnit cenu';

  @override
  String get orderScreenChangePriceSub => 'Přetáhněte čáru své ceny v grafu';

  @override
  String get orderScreenCancel => 'Zrušit pokyn';

  @override
  String get orderScreenEnded => 'Už nečeká';

  @override
  String get webMovedTitle => 'Kute Money se přestěhovalo';

  @override
  String webMovedBodyPasskey(String address, String method) {
    return 'Kute Money je teď na $address. Přihlas se tam takto: $method.';
  }

  @override
  String webMovedBodyPhrase(String address) {
    return 'Kute Money je teď na $address. Zapiš si svých 12 slov a pak se jimi přihlas tam.';
  }

  @override
  String webMovedOpen(String address) {
    return 'Otevřít $address';
  }

  @override
  String get passkeyChoiceFooterWeb =>
      'Tvé přihlášení je uložené jako přístupový klíč v prohlížeči nebo ve správci hesel. Dokud ten klíč máš, vždy se dostaneš zpět.';

  @override
  String get restoreUsePasskeyWeb => 'Použít přístupový klíč';

  @override
  String get restorePasskeyFailedWeb =>
      'Kute nemohl obnovit tuto peněženku pomocí přístupového klíče. Zkus to znovu.';
}
