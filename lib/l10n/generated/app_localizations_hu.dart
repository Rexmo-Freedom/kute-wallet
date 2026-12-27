// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String slipFundingInInvestingNormalTicket(String amount) {
    return 'A(z) $amount a Befektetésben van. Az űrlap visszaállt egy szokásos 1x-es megbízásra.';
  }

  @override
  String slipFundingInDollarsNormalTicket(String amount) {
    return 'A(z) $amount a Dollárban van. Az űrlap visszaállt egy szokásos 1x-es megbízásra.';
  }

  @override
  String get slipAdvancedOrderOnItsWay =>
      'A Haladó módból adott megbízásod még úton van. Újat akkor adhatsz, ha befejeződött.';

  @override
  String get hlNoOrderMoneyInInvesting =>
      'Nem került megbízás a piacra. A pénz a befektetési egyenlegeden van.';

  @override
  String get hlExpoMoveNotReduceOnly =>
      'Ez a megbízás nem csak csökkentő, ezért nem mozgatható, amíg a pozíciód itt tőkeáttételt vagy közös egyenleget használ. Töröld, és adj helyette csak csökkentő megbízást.';

  @override
  String get slipLiqDependsOnShared =>
      'Az ezen az egyenlegen osztozó többi pozíciótól függ';

  @override
  String get slipLiqNoteTiers =>
      'A nagy pozíciókat hamarabb likvidálják (a platform fedezeti sávjai).';

  @override
  String get hlExpoReductionNoBracket =>
      'A pozíciót csökkentő megbízás csak csökkentő megbízásként megy ki, ezért nem lehet rajta take profit vagy stop loss. Távolítsd el őket a megbízáshoz.';

  @override
  String get hlLeverageNotAvailable => 'A tőkeáttétel most nem érhető el.';

  @override
  String get hlExpoAboveOffer =>
      'Ez a pozíció nagyobb tőkeáttételt használ, mint amit itt kínálunk, ezért csak csökkentheted vagy lezárhatod.';

  @override
  String get hlExpoCloseFirst =>
      'Ez a pozíció tőkeáttételt vagy közös egyenleget használ. Zárd le, mielőtt az ellenkező oldalt megnyitod.';

  @override
  String get hlLeverageSettingGone =>
      'A pozíció vagy a megbízások, amelyekre ezt a megbízást számoltuk, már nincsenek meg. Nézd át újra a megbízást.';

  @override
  String hlSimpleTicketPosition(String setting) {
    return 'A pozíciód ezen a piacon ezt használja: $setting. Növelni a Haladó módban lehet.';
  }

  @override
  String hlSimpleTicketOrders(String setting) {
    return 'A nyitott megbízásaid ezen a piacon ezt használják: $setting. Új megbízást itt a Haladó módban adhatsz.';
  }

  @override
  String get slipLiqNotEstimated => 'Nincs becslés';

  @override
  String get hlExpoCrossPosition =>
      'Ez a pozíció közös egyenleget használ, ezért itt csak csökkentheted vagy lezárhatod.';

  @override
  String hlLeverageAboveMarketMax(int max) {
    return 'Ez a piac legfeljebb $max× tőkeáttételt enged.';
  }

  @override
  String get hlCrossMarginUnavailable =>
      'A közös egyenleg ennél a megbízásnál nem érhető el.';

  @override
  String hlLeverageSetByPosition(String setting) {
    return 'A pozíciód ezen a piacon ezt használja: $setting. Az itteni megbízásnak ugyanezt kell használnia.';
  }

  @override
  String hlLeverageSetByOrders(String setting) {
    return 'A nyitott megbízásaid ezen a piacon ezt használják: $setting. Az itteni megbízásnak ugyanezt kell használnia.';
  }

  @override
  String get hlLeverageSettingUnreadable =>
      'Nem sikerült ellenőrizni ennek a piacnak a tőkeáttételét. Próbáld újra egy pillanat múlva.';

  @override
  String get hlLeverageSettingChecking => 'A piac tőkeáttételének ellenőrzése.';

  @override
  String hlLeverageLossLine(String leverage, String pct) {
    return '$leverage× mellett egy nagyjából $pct%-os ellened ható mozgás a teljes összeg elvesztésével jár.';
  }

  @override
  String get hlLeverageSharedLine =>
      'Közös egyenleggel egy veszteség ezen a pozíción a Befektetésben lévő többi pénzedet is elviheti, nem csak ezt az összeget.';

  @override
  String get hlLeverageLockedPosition =>
      'A nyitott pozíciód határozza meg ezen a piacon.';

  @override
  String get hlLeverageLockedOrders =>
      'A nyitott megbízásaid határozzák meg ezen a piacon.';

  @override
  String get hlExpoLeveragedPosition =>
      'Ez a pozíció tőkeáttételt használ, ezért itt csak csökkentheted vagy lezárhatod.';

  @override
  String get webBiometricOfferBody =>
      'Legközelebb nyisd meg a Kute-ot a PIN-kód beírása nélkül. A PIN-kódod továbbra is működik.';

  @override
  String get webBiometricOfferFailed =>
      'Ebben a böngészőben nem sikerült bekapcsolni. A PIN-kódod továbbra is megnyitja a Kute-ot.';

  @override
  String webBiometricOfferWalletTitle(String method) {
    return 'A Kute megnyitása ezzel: $method';
  }

  @override
  String webBiometricOfferWalletBody(String method) {
    return 'A PIN-kód helyett használd ugyanazt ($method), mint a tárcádhoz. Új passkey nem jön létre.';
  }

  @override
  String get webBiometricBrowserPasskeyTitle =>
      'Mentesz egy passkeyt ehhez a böngészőhöz?';

  @override
  String get webBiometricBrowserPasskeyBody =>
      'Ha bekapcsolod, a jelszókezelődbe egy passkey kerül ehhez a böngészőhöz. Csak itt nyitja meg a Kute-ot, és a PIN-kódod továbbra is működik.';

  @override
  String get hlExpoNothingToReduce =>
      'Itt nincs olyan pozíció, amelyet ez a megbízás csökkenthetne.';

  @override
  String get hlRejectNoAccount =>
      'Még nincs pénz a kereskedéshez. Adj hozzá pénzt, mielőtt megadod ezt a megbízást.';

  @override
  String get hlExpoPositionUnknown =>
      'Nem sikerült ellenőrizni a pozíciódat ezen a piacon. Próbáld újra egy pillanat múlva.';

  @override
  String get hlProtectStopBelowPrice =>
      'A stop losst az aktuális ár alá állítsa, különben azonnal lezárja a pozíciót.';

  @override
  String get hlProtectStopAbovePrice =>
      'A stop losst az aktuális ár fölé állítsa, különben azonnal lezárja a pozíciót.';

  @override
  String get hlProtectTakeAbovePrice =>
      'A take profitot az aktuális ár fölé állítsa, különben azonnal lezárja a pozíciót.';

  @override
  String get hlProtectTakeBelowPrice =>
      'A take profitot az aktuális ár alá állítsa, különben azonnal lezárja a pozíciót.';

  @override
  String get hlProtectLimitAtOrBelowTrigger =>
      'A limitárat a trigger árra vagy az alá állítsa.';

  @override
  String get hlProtectLimitAtOrAboveTrigger =>
      'A limitárat a trigger árra vagy a fölé állítsa.';

  @override
  String get hlProtectStopPastLiquidation =>
      'Ez a stop a likvidációs áron túl van: a pozíciót likvidálnák, mielőtt aktiválódna.';

  @override
  String get hlProtectLimitFillsNow =>
      'Ez az ár a piaci áron túl van: azonnal teljesül, a magasabb taker díjjal.';

  @override
  String hlProtectCloseCancelsOrders(int count) {
    return 'A teljes zárás a stop és take profit megbízásait is törli ($count).';
  }

  @override
  String get hlProtectOrdersCancelledRow => 'Törölt védő megbízások';

  @override
  String get hlProtectOrdersNotCancelledRow => 'Még nyitott védő megbízások';

  @override
  String get hlProtectCancelAfterCloseFailed =>
      'A stop és take profit megbízásait nem sikerült törölni. Törölje őket a Megbízásokban, hogy ne zárjanak le egy új pozíciót.';

  @override
  String get hlProtectReplaceCancelFailed =>
      'Az új stop loss elhelyezve, de a régit nem sikerült törölni. Törölje a Megbízásokban.';

  @override
  String hlProtectExistingStop(String price) {
    return 'Ennek a pozíciónak már van stop lossa ennél az árnál: $price. Cserénél a régit csak az új elhelyezése után töröljük.';
  }

  @override
  String hlProtectExistingStops(int count) {
    return 'Ennek a pozíciónak már van ennyi stop lossa: $count. Cserénél a régieket csak az új elhelyezése után töröljük.';
  }

  @override
  String get hlProtectReplaceStop => 'Csere';

  @override
  String get hlProtectAddStop => 'Még egy hozzáadása';

  @override
  String get hlProtectCancelAllTitle => 'Minden megbízás törlése?';

  @override
  String hlProtectCancelAllCount(int count) {
    return 'Ez minden nyitott megbízást töröl ($count).';
  }

  @override
  String hlProtectCancelAllWithStops(int count, int stops) {
    return 'Ez minden nyitott megbízást töröl ($count), köztük pozíciót védőt: $stops.';
  }

  @override
  String get hlProtectCancelAllPredictionsToo =>
      'A Predictions megbízásai is törlődnek.';

  @override
  String hlProtectSizeLeft(String left, String total) {
    return '$left / $total maradt';
  }

  @override
  String hlProtectPercentFilled(String percent) {
    return '$percent% teljesült';
  }

  @override
  String get hlProtectTrailPending =>
      'Az utolsó trailing stopja ezen a piacon még nincs megerősítve. Ellenőrizze a nyitott megbízásait. Második megbízás nem lett elküldve.';

  @override
  String hlProtectStopAt(String price) {
    return 'Stop: $price';
  }

  @override
  String get hlProtectCancelOrderTitle => 'Törli ezt a megbízást?';

  @override
  String get totalBalance => 'Teljes egyenleg';

  @override
  String get or => 'vagy';

  @override
  String get recoverAccount => 'Fiók helyreállítása';

  @override
  String get recoverPickWalletOne => 'Visszaállítod ezt a tárcát?';

  @override
  String get recoverPickWalletMany => 'Válaszd ki a visszaállítandó tárcát';

  @override
  String get setPin => 'PIN beállítása';

  @override
  String get unlock => 'Feloldás';

  @override
  String get exchange => 'Váltás';

  @override
  String get pay => 'Fizetés';

  @override
  String get home => 'Kezdőlap';

  @override
  String get analytics => 'Elemzések';

  @override
  String get currency => 'Pénznem';

  @override
  String get language => 'Nyelv';

  @override
  String get bitcoinUnit => 'Bitcoin egység';

  @override
  String get deleteWallet => 'Tárca törlése';

  @override
  String get receiving => 'Fogadás';

  @override
  String get sending => 'Küldés';

  @override
  String get portuguese => 'Portugál';

  @override
  String get english => 'Angol';

  @override
  String get assets => 'Eszközök';

  @override
  String get comingSoon => 'Hamarosan';

  @override
  String get swap => 'Csere';

  @override
  String get receive => 'Fogadás';

  @override
  String get fastest => 'Leggyorsabb';

  @override
  String get paste => 'Beillesztés';

  @override
  String get flash => 'Vaku';

  @override
  String get sent => 'Elküldve';

  @override
  String get received => 'Megérkezett';

  @override
  String get fee => 'Díj';

  @override
  String get allTransactions => 'Összes tranzakció';

  @override
  String get confirm => 'Megerősítés';

  @override
  String get cancel => 'Mégse';

  @override
  String get yes => 'Igen';

  @override
  String get outgoing => 'Kimenő';

  @override
  String get incoming => 'Bejövő';

  @override
  String get multiple => 'Több';

  @override
  String get amount => 'Összeg';

  @override
  String get type => 'Típus';

  @override
  String get invoice => 'Számla';

  @override
  String get pleaseAuthenticateToOpenTheApp =>
      'Az app megnyitásához azonosítsd magad';

  @override
  String get invalidAddress => 'Érvénytelen cím';

  @override
  String get transactionSent => 'Tranzakció elküldve';

  @override
  String get transactionReceived => 'Tranzakció megérkezett';

  @override
  String get unconfirmed => 'Megerősítetlen';

  @override
  String get confirmed => 'Megerősítve';

  @override
  String get unknown => 'Ismeretlen';

  @override
  String get burn => 'Égetés';

  @override
  String get settings => 'Beállítások';

  @override
  String get swaps => 'Cserék';

  @override
  String get orderId => 'Rendelésazonosító';

  @override
  String get receivedAt => 'Megérkezett';

  @override
  String get sendTransaction => 'Tranzakció küldése';

  @override
  String get status => 'Állapot';

  @override
  String get confirmations => 'Megerősítések';

  @override
  String get needed => 'Szükséges';

  @override
  String get processing => 'Feldolgozás';

  @override
  String get done => 'Kész';

  @override
  String get error => 'Hiba';

  @override
  String get details => 'Részletek';

  @override
  String get days => 'Nap';

  @override
  String get weeks => 'Hét';

  @override
  String get amountIsTooSmall => 'Az összeg túl kicsi';

  @override
  String get deleted => 'Törölve';

  @override
  String get delete => 'Törlés';

  @override
  String get claimed => 'Átvéve';

  @override
  String get claim => 'Átvétel';

  @override
  String get currentBalance => 'Jelenlegi egyenleg';

  @override
  String get addressCopiedToClipboard => 'Cím a vágólapra másolva';

  @override
  String get refund => 'Visszatérítés';

  @override
  String get custom => 'Egyéni';

  @override
  String get spending => 'Kiadások';

  @override
  String get income => 'Bevétel';

  @override
  String get words => 'szó';

  @override
  String get word => 'Szó';

  @override
  String get backupWallet => 'Tárca mentése';

  @override
  String get verify => 'Ellenőrzés';

  @override
  String get incorrectSelectionsPleaseTryAgain =>
      'Hibás választás. Próbáld újra.';

  @override
  String get balance => 'Egyenleg';

  @override
  String get today => ' ma';

  @override
  String get skip => 'Kihagyás';

  @override
  String get send => 'Küldés';

  @override
  String get change => 'változás';

  @override
  String get services => 'Szolgáltatások';

  @override
  String get wallets => 'Tárcák';

  @override
  String get security => 'Biztonság';

  @override
  String get logout => 'Kijelentkezés';

  @override
  String get networkFee => 'Hálózati díj';

  @override
  String get failed => 'Sikertelen';

  @override
  String get retry => 'Újra';

  @override
  String get createWallet => 'Tárca létrehozása';

  @override
  String get dashboards => 'Irányítópultok';

  @override
  String get charts => 'Grafikonok';

  @override
  String get history => 'előzmények';

  @override
  String get transactionDetails => 'Tranzakció részletei';

  @override
  String get date => 'Dátum';

  @override
  String get pending => 'Függőben';

  @override
  String get origin => 'Eredet';

  @override
  String get name => 'Név';

  @override
  String get completed => 'Befejezve';

  @override
  String get instant => 'Azonnali';

  @override
  String get openSupportChat => 'Ügyfélszolgálati chat megnyitása';

  @override
  String get paymentId => 'Fizetési azonosító';

  @override
  String get welcome => 'Üdv,';

  @override
  String get dailyLimit => 'Napi limit';

  @override
  String get recover => 'Helyreállítás';

  @override
  String get affiliate => 'Partner';

  @override
  String get share => 'Megosztás';

  @override
  String get copy => 'Másolás';

  @override
  String get silver => 'Ezüst';

  @override
  String get gold => 'Arany';

  @override
  String get registered => 'Regisztrált:';

  @override
  String get submit => 'Beküldés';

  @override
  String get affiliateCode => 'Partnerkód';

  @override
  String get close => 'Bezárás';

  @override
  String get insufficientFunds => 'Nincs elég fedezet';

  @override
  String get waiting => 'Várakozás';

  @override
  String get amounts => 'Összegek';

  @override
  String get fees => 'Díjak';

  @override
  String get awaitingPayment => 'Fizetésre vár';

  @override
  String get about => 'Kb. ';

  @override
  String get paymentReceived => 'Fizetés megérkezett';

  @override
  String get totalFees => 'Összes díj';

  @override
  String get confirmPin => 'PIN megerősítése';

  @override
  String get pinsDoNotMatch => 'A PIN-kódok nem egyeznek';

  @override
  String get attemptsRemaining => 'próbálkozás maradt';

  @override
  String get support => 'Ügyfélszolgálat';

  @override
  String get price => 'Ár: ';

  @override
  String get register => 'Regisztráció';

  @override
  String get bitcoin => 'Bitcoin';

  @override
  String get username => 'Felhasználónév';

  @override
  String get payments => 'fizetés';

  @override
  String get migrate => 'Áttérés';

  @override
  String get invalidInput => 'Érvénytelen adat';

  @override
  String get warning => 'Figyelmeztetés';

  @override
  String get information => 'Információ';

  @override
  String get fromAsset => 'Forráseszköz';

  @override
  String get toAsset => 'Céleszköz';

  @override
  String get providerFee => 'Szolgáltatói díj';

  @override
  String get networkFee2 => 'Hálózati díj';

  @override
  String get minAmount => 'Min. összeg';

  @override
  String get price2 => 'Ár';

  @override
  String get feeRate => 'Díjráta';

  @override
  String get loading => 'Betöltés...';

  @override
  String get buy => 'Vétel';

  @override
  String get sell => 'Eladás';

  @override
  String get deposit => 'Befizetés';

  @override
  String get serviceFee => 'Szolgáltatási díj';

  @override
  String get store => 'Bolt';

  @override
  String get paymentStatus => 'Fizetés állapota';

  @override
  String get paid => 'Kifizetve';

  @override
  String get asset => 'Eszköz';

  @override
  String get recipient => 'Címzett';

  @override
  String get confirmation => 'Megerősítés';

  @override
  String get transactionId => 'Tranzakcióazonosító';

  @override
  String get copied => 'Másolva';

  @override
  String get blocks => 'blokk';

  @override
  String get purchase => 'Vásárlás';

  @override
  String get purchaseBitcoin => 'Bitcoin vásárlása';

  @override
  String get next => 'Tovább';

  @override
  String get accounts => 'Számlák';

  @override
  String get searchAction => 'Keresés';

  @override
  String get all => 'ÖSSZES';

  @override
  String get confirmTransaction => 'Tranzakció megerősítése';

  @override
  String get syncing => 'Szinkronizálás';

  @override
  String get online => 'Online';

  @override
  String get offline => 'Offline';

  @override
  String get transactions => 'Tranzakciók';

  @override
  String get optional => '(Nem kötelező)';

  @override
  String get recipientAddress => 'Címzett címe';

  @override
  String get variation => 'Változás';

  @override
  String get chatWithSupport => 'Chat az ügyfélszolgálattal';

  @override
  String get id => 'Azonosító';

  @override
  String get from => 'Innen';

  @override
  String get to => 'Ide';

  @override
  String get paymentMethod => 'Fizetési mód';

  @override
  String get provider => 'Szolgáltató';

  @override
  String get sync => 'Szinkronizálás';

  @override
  String get min => 'Min.';

  @override
  String get max => 'Max.';

  @override
  String get amountUseMaximum => 'Maximum használata';

  @override
  String get serviceFee2 => 'Szolgáltatási díj';

  @override
  String get backupCompleted => 'Mentés kész';

  @override
  String get waitingForDeposit => 'Befizetésre vár';

  @override
  String get refundInProgress => 'Visszatérítés folyamatban';

  @override
  String get shift => 'Váltás';

  @override
  String get expiresAt => 'Lejárat';

  @override
  String get coin => 'Érme';

  @override
  String get network => 'Hálózat';

  @override
  String get address => 'Cím';

  @override
  String get memo => 'Megjegyzés';

  @override
  String get networkFeeUsd => 'Hálózati díj USD';

  @override
  String get save => 'Mentés';

  @override
  String get copiedToClipboard => 'Vágólapra másolva';

  @override
  String get expired => 'Lejárt';

  @override
  String get receiveAddress => 'Fogadó cím';

  @override
  String get mandatory => '(Kötelező)';

  @override
  String get refreshing => 'Frissítés';

  @override
  String get release => 'Felszabadítás';

  @override
  String get insufficientBalance => 'Nincs elég egyenleg';

  @override
  String get welcomeBack => 'Üdv újra';

  @override
  String get forgotPin2 => 'Elfelejtetted a PIN-t?';

  @override
  String get biometricUnlock => 'Biometrikus feloldás';

  @override
  String get createAPin => 'PIN létrehozása';

  @override
  String get confirmYourPin => 'Erősítsd meg a PIN-t';

  @override
  String get depositAddress => 'Befizetési cím';

  @override
  String get rate => 'Árfolyam';

  @override
  String get marketData => 'Piaci adatok';

  @override
  String get swapInitiated => 'Csere elindítva';

  @override
  String get reverse => 'Megfordítás';

  @override
  String get refunded => 'Visszatérítve';

  @override
  String get comment => 'Megjegyzés';

  @override
  String get pleaseEnterAValidAmount => 'Adj meg érvényes összeget';

  @override
  String get usernameUpdatedSuccessfully => 'Felhasználónév frissítve!';

  @override
  String get editUsername => 'Felhasználónév szerkesztése';

  @override
  String get editLightningAddress => 'Lightning-cím szerkesztése';

  @override
  String get pleaseEnterAUsername => 'Adj meg egy felhasználónevet.';

  @override
  String get saveChanges => 'Módosítások mentése';

  @override
  String get usernameAlreadyExists => 'A felhasználónév már foglalt';

  @override
  String get anErrorOccurredPleaseTryAgain => 'Hiba történt. Próbáld újra.';

  @override
  String get paymentPending => 'Fizetés függőben';

  @override
  String get expires => 'Lejár';

  @override
  String get description => 'Leírás';

  @override
  String get onChainTxid => 'On-chain TXID';

  @override
  String get paymentHash => 'Fizetési hash';

  @override
  String get sendTx => 'Küldési TX';

  @override
  String get verifyBackup => 'Mentés ellenőrzése';

  @override
  String get slow => 'Lassú';

  @override
  String get fast => 'Gyors';

  @override
  String get edit => 'Szerkesztés';

  @override
  String get transactionIdCopied => 'Tranzakcióazonosító másolva';

  @override
  String get quoting => 'Árajánlat kérése';

  @override
  String get valuation => 'Értékelés';

  @override
  String get allocation => 'Megoszlás';

  @override
  String get checking => 'Ellenőrzés...';

  @override
  String get comingSoon2 => 'Hamarosan';

  @override
  String get sendTo => 'Küldés ide';

  @override
  String get quoteExpired => 'Az árajánlat lejárt';

  @override
  String get account => 'Számla';

  @override
  String get actionRequired => 'Teendő van';

  @override
  String get activeWallet => 'Aktív tárca';

  @override
  String get activity => 'Tevékenység';

  @override
  String get addressCopied => 'Cím másolva';

  @override
  String get addressMismatchTheAddressOnYourJadeDoesNotMatch =>
      'A cím nem egyezik! A Jade-en látható cím eltér.';

  @override
  String get addressMismatchTheAddressOnYourLedgerDoesNotMatch =>
      'A cím nem egyezik! A Ledgeren látható cím eltér.';

  @override
  String get addressVerifiedOnJade => 'Cím ellenőrizve a Jade-en';

  @override
  String get addressVerifiedOnLedger => 'Cím ellenőrizve a Ledgeren';

  @override
  String get afterYourDeviceSignsTheTransactionScanTheSignedQrCodeItDisplays =>
      'Miután az eszközöd aláírta a tranzakciót, olvasd be az általa mutatott aláírt QR-kódot.';

  @override
  String get appPin => 'App PIN';

  @override
  String get appearance => 'Megjelenés';

  @override
  String get available => 'Elérhető';

  @override
  String get avg => 'Átl.';

  @override
  String get btc => 'BTC';

  @override
  String get back => 'Vissza';

  @override
  String get bitcoinAddress => 'Bitcoin-cím';

  @override
  String get bitcoinNetwork => 'Bitcoin-hálózat';

  @override
  String get bitcoinLightningSpark => 'Bitcoin, Lightning és Spark';

  @override
  String get blockHeight => 'Blokkmagasság';

  @override
  String get buys => 'Vételek';

  @override
  String get changeUnlockCode => 'Feloldókód módosítása';

  @override
  String get chooseWhichWalletsToIncludeInTheReport =>
      'Válaszd ki, mely tárcák szerepeljenek a jelentésben.';

  @override
  String get claimDeposit => 'Befizetés átvétele';

  @override
  String get clear => 'Törlés';

  @override
  String get confirmClaim => 'Átvétel megerősítése';

  @override
  String get connectSign => 'Csatlakozás és aláírás';

  @override
  String get continueLabel => 'Tovább';

  @override
  String get createdAt => 'Létrehozva';

  @override
  String get creatingWallet => 'Tárca létrehozása...';

  @override
  String get currentWallet => 'Jelenlegi tárca';

  @override
  String get darkMode => 'Sötét mód';

  @override
  String get deselectAll => 'Kijelölés törlése';

  @override
  String get destinationNetwork => 'Célhálózat';

  @override
  String get displayCurrency => 'Megjelenített pénznem';

  @override
  String get electrumNode => 'Bitcoin-szerver';

  @override
  String get encrypted => 'Titkosítva';

  @override
  String get ensureTheNodeIsActiveIncorrectNodesMayShowIncorrectBalances =>
      'Ellenőrizd, hogy a csomópont aktív. Hibás csomópont hibás egyenleget mutathat.';

  @override
  String get enterAmount => 'Adj meg egy összeget.';

  @override
  String enterAAssetCodeAddress(String assetCode) {
    return 'Adj meg egy $assetCode címet';
  }

  @override
  String get enterYourPinOnTheJadeDevice =>
      'Add meg a PIN-t a Jade eszközön...';

  @override
  String get errorLoadingUtxos => 'Nem sikerült betölteni az érméket';

  @override
  String get errorLoadingData => 'Hiba az adatok betöltésekor';

  @override
  String get errorLoadingPriceData => 'Hiba az árfolyamadatok betöltésekor';

  @override
  String get export => 'Exportálás';

  @override
  String get exportPeriod => 'Időszak';

  @override
  String get exportPeriodAllTime => 'Teljes időszak';

  @override
  String get exportPeriodThisYear => 'Idén';

  @override
  String get exportPeriodLastYear => 'Tavaly';

  @override
  String get exportPeriodLast90Days => 'Elmúlt 90 nap';

  @override
  String get exportOrientationOnly =>
      'Ez a jelentés csak személyes tájékozódásra szolgál. Nem adóügyi dokumentum, és hiányos vagy pontatlan lehet.';

  @override
  String get exportActivitySubtitle =>
      'PDF-jelentés vagy CSV-táblázat a tárcád, a befektetéseid és az előrejelzéseid tevékenységéről';

  @override
  String get exportTransactionsSheetTitle => 'Tranzakciók exportálása';

  @override
  String get exported => 'Exportálva';

  @override
  String get failedToGetAddress => 'Nem sikerült lekérni a címet';

  @override
  String get failedToLoadUtxos => 'Nem sikerült betölteni az érméket';

  @override
  String get fasterIsMoreExpensiveSlowerIsCheaperButTakesLonger =>
      'A gyorsabb drágább, a lassabb olcsóbb, de tovább tart.';

  @override
  String get feeRate2 => 'Díjszint';

  @override
  String get hlMarketInvestCta => 'Befektetés';

  @override
  String get financials => 'Pénzügyek';

  @override
  String get createAccount => 'Fiók létrehozása';

  @override
  String get startTaglineLead => 'A változás ';

  @override
  String get startTaglineAccent => 'veled kezdődik.';

  @override
  String get goBack => 'Vissza';

  @override
  String get gotIt => 'Értem';

  @override
  String get howItWorks2 => 'Hogyan működik';

  @override
  String get importSignedFile => 'Aláírt fájl importálása';

  @override
  String get importTheSignedFileBackFromYourSdCard =>
      'Importáld vissza az aláírt fájlt az SD-kártyáról.';

  @override
  String get incorrectPin => 'Hibás PIN';

  @override
  String get inputsOutputs => 'Bemenetek / Kimenetek';

  @override
  String get insufficientBalanceForFees => 'Nincs elég egyenleg a díjakra';

  @override
  String get invalidAddressOrAmount => 'Érvénytelen cím vagy összeg';

  @override
  String get liquidity => 'LIKVIDITÁS';

  @override
  String get lastUpdated => 'Utoljára frissítve';

  @override
  String get lastAttemptWalletWillBeErased =>
      'Utolsó próbálkozás. A tárca törlődik.';

  @override
  String get lightMode => 'Világos mód';

  @override
  String get lightningBitcoin => 'Lightning Bitcoin';

  @override
  String get loadTheFileOnYourSigningDeviceAndApproveTheTransaction =>
      'Töltsd be a fájlt az aláíró eszközödre, és hagyd jóvá a tranzakciót.';

  @override
  String get mustBe6Digits => '6 számjegyből kell állnia';

  @override
  String get netFlow => 'Nettó áramlás';

  @override
  String get networkSpeed => 'Hálózati sebesség';

  @override
  String get feeEstimateUnavailable =>
      'A díjbecslés nem érhető el. Próbáld újra, vagy állíts be egyéni díjat.';

  @override
  String get feeRatesStale =>
      'Az élő díjszintek most nem érhetők el. Ezek friss becslések.';

  @override
  String feeSpeedTimeRate(String time, String rate) {
    return '$time  ·  $rate sat/vB';
  }

  @override
  String get advanced => 'Speciális';

  @override
  String customFeeActive(String rate) {
    return 'Egyéni díj: $rate sat/vB';
  }

  @override
  String coinSelectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count érme kiválasztva',
      one: '1 érme kiválasztva',
    );
    return '$_temp0';
  }

  @override
  String get coinSelectionToSend => 'Küldendő';

  @override
  String get coinSelectionEstimatedFee => 'Becsült díj';

  @override
  String get coinSelectionEnough => 'Elég a fizetésre és a hálózati díjra.';

  @override
  String get coinSelectionNotEnough => 'Még nem elég. Válassz ki több érmét.';

  @override
  String get coinSelectionAutomaticHint =>
      'Az automatikus kiválasztás helyetted választja ki az érméket.';

  @override
  String get coinSelectionDrainHint =>
      'Minden kiválasztott érme teljes egészében elküldésre kerül.';

  @override
  String get noUtxosAvailable => 'Nincs elérhető érme';

  @override
  String get noActiveWalletFound => 'Nincs aktív tárca.';

  @override
  String get noPriceDataForThisRange => 'Nincs áradat erre az időszakra';

  @override
  String get noResults => 'Nincs találat';

  @override
  String get noTransactionSelected => 'Nincs kiválasztott tranzakció';

  @override
  String get noTransactionsToExport => 'Nincs exportálható tranzakció';

  @override
  String get noWalletSelected => 'Nincs kiválasztott tárca';

  @override
  String get nodeId => 'Node azonosító';

  @override
  String get notAvailable => 'Nem érhető el';

  @override
  String get onlyLowercaseLettersNumbersAndAreAllowed2 =>
      'Csak kisbetűk, számok és a \"._-\" karakterek használhatók.';

  @override
  String get out => 'Ki';

  @override
  String get overview => 'Áttekintés';

  @override
  String get pasteSignedTransactionHere =>
      'Illeszd be ide az aláírt tranzakciót...';

  @override
  String get pasteTheSignedTransactionBelowAndSubmit =>
      'Illeszd be lent az aláírt tranzakciót, és küldd be.';

  @override
  String get pleaseEnterAWalletName => 'Adj meg egy tárcanevet';

  @override
  String get pleaseEnterAnAddress => 'Adj meg egy címet.';

  @override
  String get pleaseSetUpYourPinFirst => 'Előbb állítsd be a PIN-t';

  @override
  String get popular => 'Népszerű';

  @override
  String get preferences => 'Beállítások';

  @override
  String get preimage => 'Preimage';

  @override
  String get private => 'Privát';

  @override
  String get receiveBitcoin => 'Bitcoin fogadása';

  @override
  String get refunding => 'Visszatérítés';

  @override
  String get refundingDeposit => 'Befizetés visszatérítése folyamatban';

  @override
  String get rename => 'Átnevezés';

  @override
  String get renameWallet => 'Tárca átnevezése';

  @override
  String get requirements => 'Követelmények:';

  @override
  String get scan => 'Beolvasás';

  @override
  String get scanSignedQr => 'Aláírt QR beolvasása';

  @override
  String get seeAll => 'Összes';

  @override
  String get selectAll => 'Összes kijelölése';

  @override
  String get selectADateRange => 'Válassz időszakot.';

  @override
  String get selectTheCorrectWordForEachPosition2 =>
      'Válaszd ki a helyes szót minden pozícióhoz';

  @override
  String get sells => 'Eladások';

  @override
  String get signedTransactionDoesNotMatchOriginalBroadcastAborted =>
      'Az aláírt tranzakció nem egyezik az eredetivel. A küldést biztonsági okból leállítottuk.';

  @override
  String get showThisQrCodeToYourSigningDeviceAndLetItScanAllFrames =>
      'Mutasd ezt a QR-kódot az aláíró eszközödnek, és hagyd, hogy minden képkockát beolvasson.';

  @override
  String get signTheTransactionWithYourExternalToolOrDevice =>
      'Írd alá a tranzakciót a külső eszközöddel.';

  @override
  String get sparkTransfer => 'Spark átutalás';

  @override
  String get split => 'Felosztás';

  @override
  String get tapBelowToConnectYouLlBePromptedToOpenTheBitcoinAppIfNeeded =>
      'Koppints lent a csatlakozáshoz. Ha szükséges, a rendszer kéri a Bitcoin app megnyitását.';

  @override
  String get technicalDetails => 'Technikai részletek';

  @override
  String get timestamp => 'Időbélyeg';

  @override
  String get total => 'Összesen';

  @override
  String get totalFee => 'Teljes díj';

  @override
  String hlYieldAvailableLine(String amount) {
    return '$amount elérhető';
  }

  @override
  String get trackAddress => 'Cím követése';

  @override
  String get trading => 'Befektetés';

  @override
  String get turnOnYourJadeAndEnableBluetooth =>
      'Kapcsold be a Jade-et, és engedélyezd a Bluetooth-t.';

  @override
  String get txId => 'Tx azonosító';

  @override
  String get unclaimedDeposit => 'Nem igényelt befizetés';

  @override
  String get verifyYourBackup => 'Ellenőrizd a mentést';

  @override
  String get verifyOnJade => 'Ellenőrzés a Jade-en';

  @override
  String get verifyOnLedger => 'Ellenőrzés a Ledgeren';

  @override
  String get verifying => 'Ellenőrzés...';

  @override
  String get viewInMempool => 'Megtekintés a Mempoolon';

  @override
  String get viewOnSparkScan => 'Megtekintés a Spark Scanen';

  @override
  String get volume => 'Forgalom';

  @override
  String get vout => 'Vout';

  @override
  String get walletCreated => 'Tárca létrehozva';

  @override
  String get walletName => 'Tárca neve';

  @override
  String get watchOnly => 'Csak megtekintés';

  @override
  String get withdraw => 'Kivétel';

  @override
  String get youReceive => 'Kapsz';

  @override
  String get youSend => 'Küldesz';

  @override
  String get k10Min => '~10 perc';

  @override
  String get k30Min => '~30 perc';

  @override
  String get k60Min => '~60 perc';

  @override
  String get predictions => 'Előrejelzések';

  @override
  String get enterPinToContinue => 'Add meg a PIN-t a folytatáshoz';

  @override
  String get verifyYourIdentity => 'Igazold a személyazonosságod';

  @override
  String get restoreSecretsTitle =>
      'Állítsd vissza a tárcáidat ezen a telefonon';

  @override
  String get restoreSecretsBody =>
      'A tárcakulcsod a biztonságod érdekében a régi telefonodon marad, ezért nem költözött át az adataiddal. Állítsd vissza az egyes tárcákat, hogy itt folytathasd.';

  @override
  String get restoreNeedsRecovery => 'Helyreállítás szükséges';

  @override
  String get restoreWalletRestored => 'Visszaállítva';

  @override
  String get restoreEnterPhrase => 'Helyreállítási kifejezés megadása';

  @override
  String restorePhraseMatch(String walletName) {
    return 'Ezek a szavak egyeznek ezzel: $walletName.';
  }

  @override
  String get restorePhraseMismatch =>
      'Ezek a szavak egy másik tárcához tartoznak. Ellenőrizd őket, és próbáld újra.';

  @override
  String restorePhraseUnverified(String walletName, String amount) {
    return '$walletName tárcához nincs mentett ellenőrzés. Ezekhez a szavakhoz $amount tartozik a Bitcoin hálózaton. Ezeket használod ehhez a tárcához?';
  }

  @override
  String get restoreBalanceUnknown => 'ismeretlen összeg';

  @override
  String get restoreAddAsNewWallet => 'Hozzáadás új tárcaként';

  @override
  String get restoreUseLegacyCopy =>
      'Mentett helyreállítási másolat használata';

  @override
  String restoreUsePasskey(String account) {
    return '$account használata';
  }

  @override
  String restorePasskeyFailed(String account) {
    return 'A Kute nem tudta visszaállítani ezt a tárcát a(z) $account fiókkal. Próbáld újra.';
  }

  @override
  String get restoreUsePhraseInstead => 'Inkább a 12 szót használom';

  @override
  String get restoreStartFresh => 'Újrakezdés';

  @override
  String restoreStartFreshConfirm(String word) {
    return 'Írd be: $word, hogy minden tárcát eltávolíts erről a telefonról.';
  }

  @override
  String get restoreStartFreshWord => 'TÖRLÉS';

  @override
  String get restoreWalletsAction => 'Tárcák visszaállítása';

  @override
  String get seedUnavailableBanner =>
      'Ezt a tárcát vissza kell állítani ezen a telefonon.';

  @override
  String get seedUnavailableAction => 'Visszaállítás';

  @override
  String get storageUnavailableTitle =>
      'A Kute most nem éri el a telefonod biztonságos tárolóját.';

  @override
  String get storageUnavailableBody =>
      'A tárcáid biztonságban vannak. Próbáld újra egy kicsit később.';

  @override
  String get storageUnavailableRetry => 'Újra';

  @override
  String get pinSheetLocked =>
      'Túl sok hibás PIN. A Kute egyelőre zárolva van.';

  @override
  String get changePinBlocked =>
      'A Kute nem tudja módosítani a PIN-t, amíg egy tárca nem olvasható. Próbáld újra később.';

  @override
  String get backupDoneDeviceBound =>
      'A 12 szóval tudod visszaállítani ezt a tárcát egy új telefonon. A telefonos mentések és átvitelek nem viszik át a tárcakulcsot.';

  @override
  String get walletsShowQr => 'QR-kód megjelenítése';

  @override
  String get seedHiddenWhileRecording =>
      'A helyreállítási kifejezés rejtve van, amíg a képernyőt rögzítik.';

  @override
  String get seedScreenshotWarning =>
      'Képernyőképet készítettél a helyreállítási kifejezésről. Töröld a fotóid közül, hogy a tárcád biztonságban legyen.';

  @override
  String lockedForTime(String time) {
    return 'Zárolva: $time';
  }

  @override
  String get customFee => 'Egyéni díj';

  @override
  String get setLabel => 'Beállítás';

  @override
  String get standard => 'Normál';

  @override
  String get sendRouteDetails => 'Útvonal részletei';

  @override
  String get sendRouteDetailsSubtitle => 'Ki mozgatja a pénzt, és hová kerül';

  @override
  String sendAssetOnNetwork(String asset, String network) {
    return '$asset ($network)';
  }

  @override
  String get sendWhichNetworkIsThisAddressOn =>
      'Melyik hálózaton van ez a cím?';

  @override
  String get sendTapToChoose => 'Koppints a választáshoz';

  @override
  String get sendThisWalletCanOnlySendBitcoin =>
      'Ez a tárca csak Bitcoint tud küldeni.';

  @override
  String get sendWhereTo => 'Hová?';

  @override
  String sendNetworkFeeFor(String speed) {
    return 'Hálózati díj ($speed)';
  }

  @override
  String get scanOnlyFromSpendingWallet =>
      'Ezt a kódot csak a költési tárcádból lehet kifizetni.';

  @override
  String get scanAddressOnAnotherNetwork =>
      'Ez a cím egy másik hálózaton van. Következő lépésben válaszd ki, melyiken.';

  @override
  String get hwUnsignedTransactionCopied => 'Aláíratlan tranzakció másolva';

  @override
  String get hwApproveOnLedger => 'Hagyd jóvá a Ledgeren';

  @override
  String get hwApproveOnJade => 'Hagyd jóvá a Jade-en';

  @override
  String get hwOtherWaysToSign => 'Más aláírási módok';

  @override
  String get hwExportUnsignedTransactionStep =>
      'Mentsd az aláíratlan tranzakciós fájlt az SD-kártyára vagy az eszköz tárhelyére.';

  @override
  String get hwSaveUnsignedTransaction => 'Aláíratlan tranzakció mentése';

  @override
  String get hwCopyUnsignedTransactionStep =>
      'Másold ki az aláíratlan tranzakciót, és illeszd be az aláíró eszközödbe.';

  @override
  String get hwCopyUnsignedTransaction => 'Aláíratlan tranzakció másolása';

  @override
  String get hwNerdFormat => 'Formátum';

  @override
  String get hwNerdSize => 'Méret';

  @override
  String hwNerdBytes(String count) {
    return '$count bájt';
  }

  @override
  String get hwNerdFingerprint => 'Tárca ujjlenyomata';

  @override
  String get hwNerdUnsignedTransaction => 'Aláíratlan tranzakció';

  @override
  String get qrHavingTroubleScanning => 'Gond van a beolvasással?';

  @override
  String get qrCouldNotBuild =>
      'Nem sikerült QR-kódot készíteni ehhez a tranzakcióhoz.';

  @override
  String qrTooLargeSwitchAnimated(String count) {
    return 'Ez a tranzakció túl nagy egyetlen QR-kódhoz. Válts Animáltra, és az aláíró eszközöd magától beolvassa mind a(z) $count képkockát.';
  }

  @override
  String get qrTooLargeUseAnimated =>
      'Ez a tranzakció túl nagy egyetlen QR-kódhoz. Használd inkább az Animált módot.';

  @override
  String get sendApproveOnYourDeviceNext => 'Ezután az eszközödön hagyod jóvá';

  @override
  String get sendPreparingTransaction => 'Tranzakció előkészítése…';

  @override
  String get sendDetectedLightningPayment => 'Lightning fizetés';

  @override
  String get sendDetectedLightningAddress => 'Lightning-cím';

  @override
  String get sendVerifiedByBranta => 'A Branta ellenőrizte';

  @override
  String get sendBrantaTampered =>
      'A Branta szerint ezt a címet kicserélték. Küldés előtt egyeztesd a címzettel.';

  @override
  String get sendDetectedBitcoinAddress => 'Bitcoin-cím';

  @override
  String get sendDetectedSpendingWalletAddress => 'Költési tárca címe';

  @override
  String get sendDetectedEthereumStyleAddress => 'Ethereum típusú cím';

  @override
  String get sendDetectedSolanaAddress => 'Solana-cím';

  @override
  String walletImportedWithOthers(String wallet) {
    return '$wallet mostantól a többi tárcád között látható.';
  }

  @override
  String get sendCouldNotSend =>
      'Nem sikerült a küldés. Semmi sem hagyta el a tárcádat.';

  @override
  String get sendCouldNotComplete =>
      'Nem sikerült befejezni ezt a küldést. Mielőtt újrapróbálod, nézd meg a tevékenységeidet.';

  @override
  String get sendCouldNotEstimateFee =>
      'Nem sikerült megbecsülni a díjat. Próbáld újra.';

  @override
  String get sendCouldNotPrepare =>
      'Nem sikerült előkészíteni ezt a fizetést. Ellenőrizd az összeget és a címet, majd próbáld újra.';

  @override
  String get scanCouldNotRead =>
      'Nem sikerült beolvasni a kódot. Próbáld újra.';

  @override
  String get scanSecretRefused =>
      'Ez a kód helyreállítási kifejezésnek vagy privát kulcsnak tűnik, nem címnek. Tartsd titokban.';

  @override
  String get walletImportCouldNotImport =>
      'Nem sikerült importálni ezt a tárcát. Próbáld újra.';

  @override
  String get receiveWithdrawalCouldNotClaim =>
      'Nem sikerült igényelni ezt a kivételt. Próbáld újra.';

  @override
  String get hwCouldNotReadSignedFile =>
      'Nem sikerült beolvasni a fájlt. Válaszd ki az aláírt tranzakciós fájlt, és próbáld újra.';

  @override
  String get hwCouldNotSignWithJade =>
      'Nem sikerült aláírni a Jade-del. Ellenőrizd az eszközt, és próbáld újra.';

  @override
  String get jadeErrorWrongDevice =>
      'Ez nem az ehhez a tárcához párosított Jade. Semmi sem lett aláírva. Csatlakoztasd a párosított Jade-et, vagy párosítsd újra ezt a tárca mester-ujjlenyomatának frissítésével.';

  @override
  String get medium => 'Közepes';

  @override
  String get claimFeeWarning => 'A díj több, mint a befizetés értékének fele';

  @override
  String get claimFeeExceedsDeposit => 'A díj meghaladja a befizetés értékét';

  @override
  String get btcUsd => 'BTC/USD';

  @override
  String get longLabel => 'Long';

  @override
  String get shortLabel => 'Short';

  @override
  String get upLabel => 'Fel';

  @override
  String get downLabel => 'Le';

  @override
  String get backUpBannerTitle => 'Mentsd el a tárcádat';

  @override
  String get backUpBannerSubtitle =>
      'Arra az esetre, ha elveszítenéd a telefonod';

  @override
  String get backUpBannerAction => 'Mentés';

  @override
  String get cancelOrder => 'Megbízás törlése';

  @override
  String get requestRefund => 'Visszatérítés kérése';

  @override
  String get unspent => 'NEM ELKÖLTÖTT';

  @override
  String get scanQrCode => 'QR-kód beolvasása';

  @override
  String get importFile => 'Fájl importálása';

  @override
  String get confirmImport => 'Importálás megerősítése';

  @override
  String get openBitcoinApp => 'Bitcoin app megnyitása';

  @override
  String get addWallet => 'Fiók hozzáadása';

  @override
  String get recoveryPhrase => 'Helyreállítási kifejezés';

  @override
  String get qrError => 'QR-hiba';

  @override
  String get satVb => 'sat/vB';

  @override
  String get method => 'Mód';

  @override
  String get payout => 'Kifizetés';

  @override
  String get maxSlippage => 'Max. csúszás';

  @override
  String get tapToRetry => 'Koppints az újrapróbáláshoz';

  @override
  String get resolved => 'Eldőlt';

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
    return 'Hiba: $err';
  }

  @override
  String get ledgerBitcoinAppNotOpenMessage =>
      'A Ledgered csatlakoztatva van, de a Bitcoin app még nincs megnyitva.\\n\\nNyisd meg a Bitcoin appot a Ledger eszközön, majd koppints az Újra gombra.';

  @override
  String get selectWalletType => 'Tárcatípus kiválasztása';

  @override
  String get chooseDeviceForXpub =>
      'Válaszd ki az eszközt, amely ezt az xpubot létrehozta';

  @override
  String connectViaBluetooth(String device) {
    return 'Csatlakozás ehhez Bluetooth-on: $device';
  }

  @override
  String get scanBitcoinAddressQr => 'Bitcoin-cím QR-kódjának beolvasása';

  @override
  String get findBitcoinAddressToTrack =>
      'Keresd meg a követni kívánt Bitcoin-címet.';

  @override
  String get tapToScanQrCode => 'Koppints lent a QR-kód beolvasásához.';

  @override
  String get pasteBitcoinAddressFromClipboard =>
      'Bitcoin-cím beillesztése a vágólapról';

  @override
  String get searchPredictions => 'Keresés az előrejelzésekben...';

  @override
  String get labelOptional => 'Címke (opcionális)';

  @override
  String get bluetooth => 'Bluetooth';

  @override
  String get connectJade => 'Jade csatlakoztatása';

  @override
  String get connectLedger => 'Ledger csatlakoztatása';

  @override
  String get target => 'Cél';

  @override
  String get attention => 'Figyelem';

  @override
  String get sdCard => 'SD-kártya';

  @override
  String get utxoDust => 'Por';

  @override
  String get coinMapAgeTitle => 'Kor';

  @override
  String get coinMapAgeDay => 'Egy napnál fiatalabb';

  @override
  String get coinMapAgeMonth => 'Egy hónapnál fiatalabb';

  @override
  String get coinMapAgeYear => 'Egy évnél fiatalabb';

  @override
  String get coinMapAgeOlder => 'Egy évnél idősebb';

  @override
  String coinMapDustLegend(String sats) {
    return 'Por $sats sats alatt';
  }

  @override
  String get coinMapDustCoins => 'Por érmék';

  @override
  String get coinMapSmallCoins => 'Kisebb érmék';

  @override
  String coinMapAgeShortHours(int count) {
    return '$count ó';
  }

  @override
  String coinMapAgeShortDays(int count) {
    return '$count n';
  }

  @override
  String coinMapAgeShortMonths(int count) {
    return '$count hó';
  }

  @override
  String coinMapAgeShortYears(int count) {
    return '$count é';
  }

  @override
  String get pinsDoNotMatchRetry => 'Nem egyezik. Add meg újra.';

  @override
  String get referrerFriendInvitedYou => 'Egy barátod meghívott';

  @override
  String accountInviteMoreForRate(int count, String rate) {
    return 'Hívj meg még $count barátot, hogy $rate% járjon neked';
  }

  @override
  String get restoreReconnectDeviceRow => 'Csatlakoztasd újra az eszközt';

  @override
  String get restoreAddAddressAgainRow => 'Add hozzá újra a címet';

  @override
  String get restoreImportWalletAgainRow => 'Importáld újra a tárcát';

  @override
  String removeWalletTitle(String name) {
    return 'Eltávolítod a(z) $name tárcát erről a telefonról?';
  }

  @override
  String get removeWalletHardwareBody =>
      'A bitcoinod az eszközödön marad. Bármikor újra hozzáadhatod.';

  @override
  String get removeWalletViewOnlyBody =>
      'A Kute nem mutatja tovább ezt a tárcát. Semmit nem költünk el és nem mozgatunk.';

  @override
  String get removeWalletTrackedBody =>
      'A Kute nem követi tovább ezt a címet. Semmit nem költünk el és nem mozgatunk.';

  @override
  String get removeWalletHotBody =>
      'Csak a helyreállítási kifejezéssel kaphatod vissza. Győződj meg róla, hogy leírtad.';

  @override
  String get removeWalletPasskeyBody =>
      'Később visszaadhatod azzal a fiókkal, amellyel létrehoztad.';

  @override
  String get removeWalletAction => 'Eltávolítás';

  @override
  String get forgotPinTitle => 'Elfelejtetted a PIN-t?';

  @override
  String get forgotPinBody => 'Add vissza a jelkulcsoddal vagy a 12 szavaddal.';

  @override
  String get forgotPinAction => 'Eltávolítás és újrakezdés';

  @override
  String get walletTypeHardware => 'Hardveres tárca';

  @override
  String get walletTypeViewOnly => 'Csak megtekintés';

  @override
  String get walletTypeTracked => 'Követett cím';

  @override
  String get walletTypeBitcoin => 'Bitcoin tárca';

  @override
  String get walletTypeKute => 'Kute tárca';

  @override
  String get walletPublicKey => 'Tárca nyilvános kulcsa';

  @override
  String get walletPublicKeyShowFull => 'Teljes kulcs megjelenítése';

  @override
  String get sparkRecoveryNote =>
      'A Spark egy gyors réteg a Bitcoin fölött, ahol a Kute az egyenlegedet tartja. Csak te irányítod. Egy sima Bitcoin tárca ezekből a szavakból nem mutatja ezt az egyenleget. Állítsd vissza őket egy Sparkot támogató tárcában, például a Kute, a Wallet of Satoshi vagy a Breez Glow alkalmazásban.';

  @override
  String get walletsNeverShareWordsPlain =>
      'Soha ne oszd meg ezeket a szavakat. Aki ismeri őket, mindent elvihet ebből a tárcából.';

  @override
  String get viewOnlyWalletTitle => 'Csak megtekinthető tárca';

  @override
  String get seedWordsViewOnlyNote =>
      'Ez a tárca csak megtekinthető. A kulcsai nincsenek ezen a telefonon, ezért nincs megjeleníthető helyreállítási kifejezés.';

  @override
  String get exportCollectingActivity => 'Tevékenységeid összegyűjtése';

  @override
  String get exportBuildingReport => 'Jelentés készítése';

  @override
  String get exportFormatPdf => 'PDF';

  @override
  String get exportFormatCsv => 'CSV';

  @override
  String get settingsAdvancedSubtitle =>
      'Támogatási információk és technikai beállítások';

  @override
  String get settingsServerDefault => 'Alapértelmezett';

  @override
  String get settingsServerCustom => 'Egyéni';

  @override
  String get settingsServerCustomSubtitle => 'Saját szerver';

  @override
  String get settingsMoreServers => 'További szerverek';

  @override
  String get settingsServerAddress => 'Szerver címe';

  @override
  String get settingsServerAddressExample =>
      'Például electrum.example.com:50002';

  @override
  String get settingsServerFormatError =>
      'Adj meg egy szervercímet, például electrum.example.com:50002, vagy egy https címet.';

  @override
  String get importScanQrDescription =>
      'Olvasd be az eszközödön látható QR-kódot';

  @override
  String get importFileDescription =>
      'Töltsd be az eszközöd által exportált fájlt';

  @override
  String get importPasteDescription => 'Illeszd be ide a kulcsot';

  @override
  String get importPasteHint => 'Illeszd be az eszközöd nyilvános kulcsát';

  @override
  String get importKeyLooksGood => 'Rendben van';

  @override
  String get importCustomPath => 'Egyéni';

  @override
  String get importWhereIsQr => 'Hol találom a QR-kódot?';

  @override
  String get scannerKeepInFrame => 'Tartsd a kódot a keretben';

  @override
  String get trackAddressPasteHint => 'Illessz be egy Bitcoin-címet';

  @override
  String get trackAddressWatchOnlyNote =>
      'Ezt a címet követheted, de nem küldhetsz róla.';

  @override
  String get trackAddressHeroTitle => 'Bitcoin-cím követése';

  @override
  String get trackAddressHeroSubtitle =>
      'Lásd az egyenlegét és tevékenységét a Kute-ban.';

  @override
  String get settingsBackupAndRecovery => 'Mentés és helyreállítás';

  @override
  String get settingsBackupAndRecoverySubtitle =>
      'Helyreállítási kifejezés megtekintése';

  @override
  String get recoveryPhraseCopied =>
      'Helyreállítási kifejezés másolva. A vágólap 60 másodperc múlva törlődik.';

  @override
  String recoveryPhraseLoadFailed(String walletName) {
    return 'Nem sikerült megjeleníteni a(z) $walletName helyreállítási kifejezését. Próbáld újra.';
  }

  @override
  String get recoveryPhraseLoadFailedGeneric =>
      'Nem sikerült betölteni a helyreállítási kifejezést. Próbáld újra.';

  @override
  String get enterPinToViewRecoveryPhrase =>
      'Add meg a PIN-t a helyreállítási kifejezés megtekintéséhez';

  @override
  String get recoveryPhraseInvalid =>
      'Ezek a szavak nem alkotnak érvényes helyreállítási kifejezést. Ellenőrizd az összes szót, és próbáld újra.';

  @override
  String get recoverWithRecoveryPhrase =>
      'Add meg a helyreállítási kifejezést a tárcád visszaállításához.';

  @override
  String get recoveryPhraseSectionLabel => 'Helyreállítási kifejezés';

  @override
  String get recoverChoicePasskeyLookupFailed =>
      'Nem található a tárcád. Próbáld újra, vagy jelentkezz be a 12 szavaddal.';

  @override
  String get recoverChoicePasskeyRestoreFailed =>
      'Ezt a tárcát nem sikerült megnyitni. Próbáld újra, vagy jelentkezz be a 12 szavaddal.';

  @override
  String get recoverChoiceNoPasskeyWallet =>
      'Nem található tárca. Jelentkezz be inkább a 12 szavaddal.';

  @override
  String passkeyChoiceTitle(String method) {
    return 'Feloldás ezzel: $method';
  }

  @override
  String get passkeyChoiceTitleNoBiometrics => 'Állítsd be a tárcádat';

  @override
  String passkeyChoiceSubtitle(String method) {
    return 'A Kute ezzel védi a tárcádat: $method. Semmit sem kell leírnod.';
  }

  @override
  String passkeyChoiceToggle(String method) {
    return '$method használata';
  }

  @override
  String passkeyChoiceFooter(String account) {
    return 'A belépésed a(z) $account fiókodban van mentve. Ha megtartod ezt a fiókot, új telefonon is vissza tudsz lépni.';
  }

  @override
  String get passkeyChoiceAppleAccount => 'Apple-fiók';

  @override
  String get passkeyChoiceGoogleAccount => 'Google-fiók';

  @override
  String get passkeyChoiceCancelled =>
      'Beállítás megszakítva. Semmi sem jött létre.';

  @override
  String get passkeyBackupSyncing => 'Biztonsági mentés szinkronizálása…';

  @override
  String get passkeyFinishBackupTitle => 'Fejezd be a tárca mentését';

  @override
  String get passkeyFinishBackupSubtitle => 'A nevét menti, a kulcsaidat soha';

  @override
  String get passkeyFinishBackupBody =>
      'Erősítsd meg a passkey-ddel, hogy elmentsük a tárca nevét, és egy új telefon megtalálja. A kulcsaidat soha nem osztjuk meg.';

  @override
  String get passkeyFinishBackupFailed =>
      'A tárca nevét nem sikerült menteni. Ellenőrizd a kapcsolatot, és próbáld újra.';

  @override
  String get passkeyCreateNewTitle => 'Nem található passkey';

  @override
  String passkeyCreateNewBody(String method) {
    return 'Semmi sem jött létre. Hozzunk létre inkább új passkey-t ehhez a tárcához $method használatával?';
  }

  @override
  String get passkeyCreateNewAction => 'Új passkey létrehozása';

  @override
  String passkeyChoiceFallbackWords(String method) {
    return 'Nem sikerült beállítani ezt: $method. A tárcád helyreállítási szavakkal jött létre.';
  }

  @override
  String get biometricFaceId => 'Face ID';

  @override
  String get biometricTouchId => 'Touch ID';

  @override
  String get biometricFingerprint => 'ujjlenyomat';

  @override
  String get biometricFaceUnlock => 'arcfelismerés';

  @override
  String get confirmationAddressTracked => 'Cím hozzáadva';

  @override
  String get errorCopyCreateWallet =>
      'Nem sikerült létrehozni a tárcádat. Próbáld újra.';

  @override
  String get errorCopySetPin => 'Nem sikerült menteni a PIN-t. Próbáld újra.';

  @override
  String get errorCopyUnlock =>
      'Nem sikerült feloldani a Kute-ot. Próbáld újra.';

  @override
  String get errorCopyRecoverWallet =>
      'Nem sikerült helyreállítani ezt a tárcát. Ellenőrizd a szavakat, és próbáld újra.';

  @override
  String get errorCopyImportWallet =>
      'Nem sikerült hozzáadni ezt a tárcát. Próbáld újra.';

  @override
  String get errorCopyTrackAddress =>
      'Nem sikerült hozzáadni ezt a címet. Próbáld újra.';

  @override
  String get errorCopyReadFile =>
      'Nem sikerült beolvasni a fájlt. Próbáld újra.';

  @override
  String get errorCopyExport =>
      'Nem sikerült elkészíteni a jelentést. Próbáld újra.';

  @override
  String get errorCopyChangePin =>
      'Nem sikerült frissíteni a PIN-t. Próbáld újra.';

  @override
  String get restoreWriteFailedPlain =>
      'A Kute nem tudta menteni ezt a tárcát ezen a telefonon. Semmi sem törlődött. Próbáld újra.';

  @override
  String get swapRouteTemporarilyUnavailable =>
      'Ez az útvonal átmenetileg nem érhető el. Próbáld újra később.';

  @override
  String get pleaseSetUpPINFirst => 'Előbb állítsd be a PIN-t';

  @override
  String connectingToDevice(String device) {
    return 'Csatlakozás: $device...';
  }

  @override
  String get failedToRetrieveWalletData =>
      'Nem sikerült lekérni a tárca adatait.';

  @override
  String get enterPINOnJadeDevice => 'Add meg a PIN-t a Jade eszközön...';

  @override
  String get orderCancelled => 'Megbízás törölve';

  @override
  String get cannotSellTokenUnavailable =>
      'Nem adható el: a token azonosító nem érhető el';

  @override
  String soldShares(String shares, String outcome) {
    return 'Eladva: $shares egység ($outcome)';
  }

  @override
  String get loadingAccount => 'Fiók betöltése...';

  @override
  String get outcomeNotAvailable =>
      'Ez a kimenetel még nem érhető el kereskedésre.';

  @override
  String orderPlaced(String shares, String outcome) {
    return 'Megbízás leadva: $shares egység ($outcome)';
  }

  @override
  String get tradingUnavailableRegion =>
      'A kereskedés korlátozott abban a régióban, ahol az internetkapcsolatod látszólag van. Ha nem ott vagy, ellenőrizd a VPN-beállításaidat.';

  @override
  String get ohlcOpen => 'Nyitó: ';

  @override
  String get ohlcHigh => 'Max: ';

  @override
  String get ohlcLow => 'Min: ';

  @override
  String get ohlcClose => 'Záró: ';

  @override
  String get ok => 'OK';

  @override
  String get betaSurveyTitle => 'Mesélj magadról egy kicsit';

  @override
  String get betaSurveySubtitle =>
      'Ez segít, hogy a Kute-ot a hozzád hasonlókra szabjuk. Teljesen opcionális.';

  @override
  String get betaSurveyGender => 'NEM';

  @override
  String get betaSurveyMale => 'Férfi';

  @override
  String get betaSurveyFemale => 'Nő';

  @override
  String get betaSurveyAge => 'KORCSOPORT';

  @override
  String get betaSurveyContinue => 'Tovább';

  @override
  String get betaSurveySkip => 'Lépés kihagyása';

  @override
  String cashAppMinPerOrder(String amount) {
    return 'A minimum $amount megbízásonként.';
  }

  @override
  String cashAppMaxPerOrder(String amount) {
    return 'A maximum $amount megbízásonként.';
  }

  @override
  String get cashAppWaitingPayment => 'Várakozás a fizetésedre';

  @override
  String get cashAppScanInvoice =>
      'Vagy olvasd be a számlát bármelyik Lightning tárcával.';

  @override
  String get cashAppCopyInvoice => 'Számla másolása';

  @override
  String get cashAppInvoiceCopied => 'Számla másolva';

  @override
  String get cashAppWaitingForApp => 'Várakozás a Cash Appra';

  @override
  String get cashAppOpenAgain => 'Cash App újbóli megnyitása';

  @override
  String get cashAppRefundNote =>
      'Ha már fizettél, az összeget visszatérítjük.';

  @override
  String get cashAppPaymentWindowEnded => 'A fizetési időszak lejárt';

  @override
  String get cashAppPaymentWindowEndedChecking =>
      'A fizetési időszak lejárt. A végső állapot ellenőrzése.';

  @override
  String get cashAppCheckStatus => 'Állapot ellenőrzése';

  @override
  String get cashAppCreateNewPurchase => 'Új vásárlás';

  @override
  String get cashAppPreviousPurchaseTracked =>
      'Az előző vásárlás a Tevékenység között marad. A már elküldött fizetéseket továbbra is követjük.';

  @override
  String get cashAppCancelPurchase => 'Vásárlás törlése';

  @override
  String get cashAppCancelPurchaseTitle => 'Törlöd ezt a vásárlást?';

  @override
  String get cashAppCancelPurchaseBody =>
      'A számla eltűnik a Tevékenység közül, és nem várunk rá több fizetést. Csak akkor töröld, ha nem küldted el a fizetést a Cash Appban. A már elküldött fizetés így is megérkezik.';

  @override
  String get cashAppKeepPurchase => 'Megtartás';

  @override
  String get cashAppPurchaseCancelled => 'Vásárlás törölve';

  @override
  String get cashAppInvoice => 'Cash App számla';

  @override
  String get cashAppBitcoinPurchased => 'Bitcoin megvásárolva';

  @override
  String get cashAppDollarsPurchased => 'Dollár megvásárolva';

  @override
  String coldWalletAddressUnavailable(String name) {
    return 'Nem sikerült fogadási címet lekérni ehhez: $name. Próbáld újra.';
  }

  @override
  String get openCashApp => 'Cash App megnyitása';

  @override
  String get purchaseProcessing => 'Vásárlás feldolgozása...';

  @override
  String get purchaseFailed => 'Sikertelen vásárlás';

  @override
  String get tryAgain => 'Újra';

  @override
  String get shareLink => 'Megosztás';

  @override
  String get deletePayLink => 'Törlés';

  @override
  String get receiveInto => 'Fogadás ide';

  @override
  String get receiveScanOrShareSubtitle =>
      'Olvastasd be vagy oszd meg ezt a kódot, hogy fizethessenek neked.';

  @override
  String get receiveSyncingWalletCaption =>
      'A tárca szinkronizálása. A cím hamarosan megjelenik.';

  @override
  String get receiveBeneficiary => 'Kedvezményezett';

  @override
  String get receiveFailedToGetRate => 'Nem sikerült lekérni az árfolyamot';

  @override
  String get receiveNetworkErrorTapToRetry =>
      'Hálózati hiba. Koppints az újrapróbáláshoz.';

  @override
  String get receiveUsdcWalletNotReady =>
      'Az Előrejelzések fiókod még beállítás alatt van. Próbáld újra egy kicsit később.';

  @override
  String get receiveConnectionFailed => 'A csatlakozás sikertelen.';

  @override
  String get receiveAuthenticationFailed => 'A hitelesítés sikertelen.';

  @override
  String get receiveFailedToVerifyAddressOnJade =>
      'Nem sikerült ellenőrizni a címet a Jade-en.';

  @override
  String get receivePickANewHandle =>
      'Válassz új azonosítót, amellyel fizethetnek neked.';

  @override
  String get receiveQrFormatUnified => 'Egységes';

  @override
  String get receiveQrFormatBitcoinOnly => 'Csak Bitcoin';

  @override
  String get receiveQrFormatLightningOnly => 'Csak Lightning';

  @override
  String get receiveQrCodeLabel => 'QR-kód';

  @override
  String get receiveCopyAndPaste => 'Másolás és beillesztés';

  @override
  String get receiveSigningCancelledOrFailed =>
      'Az aláírás megszakadt vagy sikertelen volt.';

  @override
  String get receiveVerifyDetailsMatchDevice =>
      'Ellenőrizd, hogy ezek az adatok egyeznek-e az eszközödön láthatóval.';

  @override
  String receiveSendingBitcoinTo(String amount, String unit, String address) {
    return '$amount $unit Bitcoin küldése ide: $address';
  }

  @override
  String get receiveUsingQrPinUnlockJade =>
      'QR PIN-t használsz? Előbb itt oldd fel a Jade-et';

  @override
  String get receiveConnecting => 'Csatlakozás...';

  @override
  String get receiveVerifyOnJadeScreenBeforeConfirming =>
      'Megerősítés előtt ellenőrizd a címet és az összeget a Jade képernyőjén.';

  @override
  String get receiveVerifyOnLedgerScreenBeforeConfirming =>
      'Megerősítés előtt ellenőrizd a címet és az összeget a Ledger képernyőjén.';

  @override
  String get receiveWithdrawalNoBalance =>
      'Ehhez a kivételi kérelemhez nincs elérhető egyenleg.';

  @override
  String get receiveLightningWithdrawal => 'Lightning kivétel';

  @override
  String get receiveWithdrawalLinkAlreadyUsed =>
      'Ezt a kivételi linket már felhasználták.';

  @override
  String get receiveWithdrawalLinkExpired => 'Ez a kivételi link lejárt.';

  @override
  String get receiveWithdrawalServiceUnreachable =>
      'Nem érhető el a kivételi szolgáltatás. Ellenőrizd a kapcsolatot, és próbáld újra.';

  @override
  String get receiveNoQrCodeFoundInImage => 'Nem található QR-kód a képen.';

  @override
  String get receiveCameraUnavailable => 'A kamera nem érhető el';

  @override
  String get receiveProcessing => 'Feldolgozás...';

  @override
  String get receiveGallery => 'Galéria';

  @override
  String get walletsSpendingAccountSection => 'Költési fiók';

  @override
  String get walletsHardwareWalletsSection => 'Hardveres tárcák';

  @override
  String get walletsWatchAnAddressSection => 'Cím követése';

  @override
  String get walletsBank => 'Bank';

  @override
  String get walletsBankConnectionsComingSoon => 'Bankkapcsolatok. Hamarosan.';

  @override
  String get walletsExchange => 'Tőzsde';

  @override
  String get walletsExchangeImportComingSoon =>
      'Tőzsdei importálás. Hamarosan.';

  @override
  String get walletsWalletConnect => 'WalletConnect';

  @override
  String get walletsWalletConnectComingSoon => 'WalletConnect. Hamarosan.';

  @override
  String get walletsNostrWalletConnect => 'Nostr Wallet Connect';

  @override
  String get walletsNostrWalletConnectComingSoon =>
      'Nostr Wallet Connect. Hamarosan.';

  @override
  String get walletsSoon => 'Hamarosan';

  @override
  String walletsCouldntConnectToDevice(String device) {
    return 'Nem sikerült csatlakozni ehhez: $device.';
  }

  @override
  String get walletsConnectionFailed => 'A csatlakozás sikertelen';

  @override
  String get walletsAuthenticationFailed => 'A hitelesítés sikertelen';

  @override
  String get walletsJadeUnlockExportXpub =>
      'Oldd fel a Jade-et, és menj ide: Options > Wallet > Export Xpub.';

  @override
  String get walletsUsingQrPinUnlockJade =>
      'QR PIN-t használsz? Előbb itt oldd fel a Jade-et';

  @override
  String get walletsJadeQrAppearScan =>
      'A Jade képernyőjén megjelenik egy QR-kód. Koppints lent a beolvasásához.';

  @override
  String walletsNavigateExportXpubQr(String device) {
    return 'Az eszközön ($device) menj az Export Xpub menüponthoz, és jelenítsd meg a QR-kódot.';
  }

  @override
  String get walletsTapToScanQrFromDevice =>
      'Koppints lent az eszközöd QR-kódjának beolvasásához.';

  @override
  String get walletsTurnOnJadeBluetoothEnabled =>
      'Kapcsold be a Jade-et, és győződj meg róla, hogy a Bluetooth be van kapcsolva.';

  @override
  String get walletsTapConnectEnterPinJade =>
      'Koppints lent a csatlakozáshoz. Ha a Jade kéri, add meg a PIN-t.';

  @override
  String get walletsCloseLedgerLiveCompletely =>
      'Zárd be teljesen a Ledger Live-ot a számítógépeden és a telefonodon.';

  @override
  String get walletsTurnOnUnlockLedger =>
      'Kapcsold be és oldd fel a Ledger eszközt.';

  @override
  String get walletsAdvanced => 'Speciális';

  @override
  String get walletsAddressType => 'Címtípus';

  @override
  String get walletsAddressTypeHelper =>
      'A legtöbb modern tárca Native SegWitet használ. Csak akkor módosítsd, ha az eszközöd ezt kéri.';

  @override
  String get walletsDerivationPath => 'Származtatási útvonal';

  @override
  String get walletsUsingCustomPathWarning =>
      'Egyéni útvonalat használsz. Győződj meg róla, hogy egyezik a hardveres tárcádéval.';

  @override
  String get walletsConnect => 'Csatlakozás';

  @override
  String get walletsImportXpubExplainer =>
      'Csatlakoztasd az eszközödet a nyilvános kulcsa importálásához. A Kute mutatja az egyenleget és fogadhat pénzt, a kulcsaid pedig az eszközön maradnak.';

  @override
  String get walletsInvalidKeyHint =>
      'Ez még nem tűnik érvényes nyilvános kulcsnak';

  @override
  String get walletsInvalidAddressHint =>
      'Ez még nem tűnik érvényes Bitcoin-címnek';

  @override
  String get walletsOtherWaysToImport => 'Más importálási módok';

  @override
  String get walletsFixTurnOnJadeUnlockPin =>
      'Kapcsold be a Jade-et, és oldd fel a PIN-nel.';

  @override
  String get walletsFixBluetoothOnBothDevices =>
      'Győződj meg róla, hogy mindkét eszközön be van kapcsolva a Bluetooth.';

  @override
  String get walletsFixKeepJadeClose =>
      'Tartsd a Jade-et a telefonod közelében.';

  @override
  String get walletsFixCloseLedgerLive =>
      'Zárd be a Ledger Live-ot a számítógépeden és a telefonodon.';

  @override
  String get walletsFixUnlockLedgerOpenBitcoinApp =>
      'Oldd fel a Ledgert, és nyisd meg a Bitcoin appot.';

  @override
  String get walletsTryAgain => 'Újra';

  @override
  String get walletsSupportedModels => 'Támogatott modellek';

  @override
  String walletsExportWalletToFile(String device) {
    return 'Az eszközön ($device) exportáld a tárcát egy fájlba (SD-kártya vagy tárhely).';
  }

  @override
  String get walletsTapToImportFile => 'Koppints lent a fájl importálásához.';

  @override
  String get walletsTrackedAddress => 'Követett cím';

  @override
  String get walletsNoRecoveryPhraseStored =>
      'Ehhez a tárcához nincs tárolt helyreállítási kifejezés.';

  @override
  String get walletsNoAddressStored => 'Ehhez a tárcához nincs tárolt cím.';

  @override
  String get walletsSafeToShareViewOnly =>
      'Biztonságosan megosztható. Aki ismeri, látja a tárca egyenlegét és előzményeit, de nem költhet belőle.';

  @override
  String get walletsNoXpubStored => 'Ehhez a tárcához nincs tárolt xpub.';

  @override
  String get walletsXpubSafeToShare =>
      'Biztonságosan megosztható csak megtekintő appokkal. Nem ad költési jogot.';

  @override
  String get accountName => 'Fiók neve';

  @override
  String get walletsCheckingYourDevice => 'Az eszközöd ellenőrzése…';

  @override
  String get walletsNotAvailableOnDevice => 'Ezen az eszközön nem érhető el.';

  @override
  String get walletsNoRecoveryPhraseToManage =>
      'Nincs kezelhető helyreállítási kifejezés.';

  @override
  String get walletsWriteDown12WordsInstead =>
      'Helyette egy 12 szavas helyreállítási kifejezést írsz le.';

  @override
  String get walletsShown12WordsWarning =>
      'Egy 12 szavas helyreállítási kifejezést fogsz látni. Aki ismeri, hozzáfér a tárcádhoz. Írd le, és tartsd biztonságos helyen.';

  @override
  String walletsShareCodeEarnDescription(String rate) {
    return 'Oszd meg a kódodat, és kapj akár $rate részt abból, amit a Kute a meghívott barátaidon keres.';
  }

  @override
  String get walletsShareCodeEarnDescriptionNoRate =>
      'Oszd meg a kódodat, és kapj részt abból, amit a Kute a meghívott barátaidon keres.';

  @override
  String walletsShareTextWithLink(String link, String discount) {
    return 'A Kute-ot használom. Csatlakozz a linkemmel, és kapj $discount kedvezményt a Kute díjaiból: $link';
  }

  @override
  String walletsShareTextWithLinkNoDiscount(String link) {
    return 'A Kute-ot használom. Csatlakozz a linkemmel: $link';
  }

  @override
  String walletsShareTextWithCodeNoDiscount(String code) {
    return 'A Kute-ot használom. Csatlakozz a kódommal: $code.';
  }

  @override
  String walletsShareTextWithCode(String code, String discount) {
    return 'A Kute-ot használom. Csatlakozz a kódommal ($code), és kapj $discount kedvezményt a Kute díjaiból.';
  }

  @override
  String walletsConfirmFriendInvite(String discount) {
    return 'Erősítsd meg a barátod meghívását, és kapj $discount kedvezményt a Kute díjaiból.';
  }

  @override
  String get walletsConfirmFriendInviteNoDiscount =>
      'Erősítsd meg a barátod meghívását.';

  @override
  String walletsEnterFriendCodeDescription(String discount) {
    return 'Ha egy barátod meghívott, add meg a kódját, és kapj $discount kedvezményt a Kute díjaiból.';
  }

  @override
  String get walletsEnterFriendCodeDescriptionNoDiscount =>
      'Ha egy barátod meghívott, add meg a kódját.';

  @override
  String get accountInviteFriendsEarnShare =>
      'Hívd meg a barátaidat, és kapj részt abból, amit a Kute rajtuk keres.';

  @override
  String get accountCouldntLoadEarnData =>
      'Nem sikerült betölteni a Hozam adataidat';

  @override
  String get accountTryAgain => 'Újra';

  @override
  String get accountCopyLink => 'Link másolása';

  @override
  String get accountLinkCopied => 'Link másolva';

  @override
  String get accountCodeCopied => 'Kód másolva';

  @override
  String accountShareTextWithLink(String link, String discount) {
    return 'A Kute-ot használom. Csatlakozz a linkemmel, és kapj $discount kedvezményt a Kute díjaiból: $link';
  }

  @override
  String accountShareTextWithCode(String code, String discount) {
    return 'A Kute-ot használom. Csatlakozz a kódommal ($code), és kapj $discount kedvezményt a Kute díjaiból.';
  }

  @override
  String get accountPendingPayout => 'Függő kifizetés';

  @override
  String get accountPaidToDate => 'Eddig kifizetve';

  @override
  String get accountEarnings => 'Bevételek';

  @override
  String get accountNotEnoughDataYet => 'Még nincs elég adat';

  @override
  String accountDaysAbbrev(int days) {
    return '$days n';
  }

  @override
  String accountRuleEarningsStep(String rate, int count) {
    return '$rate $count barát esetén';
  }

  @override
  String accountRuleFriendDiscount(String discount) {
    return 'A barátaid $discount kedvezményt kapnak a Kute díjaiból, amíg veled vannak.';
  }

  @override
  String referralHeroTitle(String rate) {
    return 'A barátaid díjainak $rate-a a tiéd';
  }

  @override
  String referralHeroLine(String discount) {
    return 'Ők $discount kedvezményt kapnak a Kute díjaiból';
  }

  @override
  String get referralShareInvite => 'Meghívó megosztása';

  @override
  String get referralFriendsJoined => 'Csatlakozott barátok';

  @override
  String get referralYourRate => 'A jutalékod';

  @override
  String get referralTopRate => 'Elérted a legmagasabb jutalékot';

  @override
  String referralTierFriends(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count barát',
      one: '1 barát',
    );
    return '$_temp0';
  }

  @override
  String get referralStepShare => 'Oszd meg a linkedet';

  @override
  String get referralStepShareLine =>
      'Küldd el a linkedet vagy a kódodat a barátaidnak.';

  @override
  String get referralStepJoin => 'Csatlakoznak és kereskednek';

  @override
  String referralStepEarn(String rate) {
    return 'Díjaik $rate-a a tiéd';
  }

  @override
  String get accountPayments => 'Kifizetések';

  @override
  String get accountYourFriends => 'Barátaid';

  @override
  String accountUserNumber(int number) {
    return '#$number felhasználó';
  }

  @override
  String get accountGotAFriendsCode => 'Van egy barátodtól kódod?';

  @override
  String accountEnterFriendCode(String discount) {
    return 'Add meg, hogy a barátod jóváírást kapjon, te pedig $discount kedvezményt a Kute díjaiból.';
  }

  @override
  String get accountEnterFriendCodeNoDiscount =>
      'Add meg, hogy a barátod jóváírást kapjon.';

  @override
  String get accountCodeHint => 'KÓD';

  @override
  String get accountApplyCode => 'Kód beváltása';

  @override
  String accountCodeApplied(String discount) {
    return 'Kód beváltva. Mostantól $discount kedvezményt kapsz a Kute díjaiból.';
  }

  @override
  String get accountCodeAppliedNoDiscount => 'Kód beváltva.';

  @override
  String get accountCodeDoesntExist => 'Ez a kód nem létezik.';

  @override
  String get accountFriendCodeAlreadySet => 'Már van beállított baráti kódod.';

  @override
  String get accountCodeEntryClosed => 'A kód megadása 7 nap után lezárul.';

  @override
  String get accountCantUseOwnCode => 'A saját kódodat nem használhatod.';

  @override
  String get accountSomethingWentWrong => 'Valami hiba történt. Próbáld újra.';

  @override
  String get accountFollowSystemTheme => 'Rendszertéma követése';

  @override
  String get accountThemeMatchesDevice => 'A téma igazodik az eszközödhöz';

  @override
  String get accountPreparingExport => 'Exportálás előkészítése...';

  @override
  String accountLoadingWallet(String walletName) {
    return '$walletName betöltése...';
  }

  @override
  String accountWalletNumber(int number) {
    return '$number. tárca';
  }

  @override
  String get accountSats => 'Sats';

  @override
  String accountCouldntReachNode(String input) {
    return 'Nem érhető el: $input. Ellenőrizd a hosztot és a portot, vagy válassz egy előre beállított szervert.';
  }

  @override
  String get accountWallet => 'Tárca';

  @override
  String get accountHardwareWallets => 'Hardveres tárcák';

  @override
  String get accountWatchOnly => 'Csak megtekintés';

  @override
  String get accountOpenPositions => 'Nyitott pozíciók';

  @override
  String get accountSpendableBalance => 'Elkölthető egyenleg';

  @override
  String get betCouldNotLoadTopic =>
      'Nem sikerült betölteni ezt a témát. Húzd le az újrapróbáláshoz.';

  @override
  String get betNoOpenMarketsInTopic =>
      'Ebben a témában most nincs nyitott piac.';

  @override
  String betMinimumBetIs(String amount) {
    return 'A minimum $amount.';
  }

  @override
  String get betOrderTypeSpot => 'Spot';

  @override
  String get betOrderTypeLimit => 'Limit';

  @override
  String get betLimitPrice => 'Limitár';

  @override
  String betMarketPrice(String price) {
    return 'Piaci $price';
  }

  @override
  String get betLimitRestsOnBook =>
      'Azonnal teljesülhet a megadott vagy jobb áron. A nem teljesült egységek a Nyitott megbízások között maradnak, amíg nem teljesülnek vagy nem törlöd őket.';

  @override
  String betPlaceLimitCta(String price, String amount) {
    return '$amount limit $price áron';
  }

  @override
  String betPredictSide(String side, String amount) {
    return '$amount erre: $side';
  }

  @override
  String betPredictAmount(String amount) {
    return 'Előrejelzés: $amount';
  }

  @override
  String get betPredictionPlaced => 'Előrejelzés leadva';

  @override
  String get betCouldNotPlacePrediction =>
      'Nem sikerült leadni az előrejelzést';

  @override
  String get betFundsSafeRetryOrClose =>
      'A pénzed biztonságban van. Próbáld újra, vagy zárd be. Semmi sem akadt el.';

  @override
  String get betPlacingOrder => 'Megbízás leadása';

  @override
  String get betSendingBitcoin => 'Bitcoin küldése';

  @override
  String get betContactingPolymarket => 'Kapcsolódás a Polymarkethez';

  @override
  String get betSwitchToSpendingWallet => 'Válts a költési tárcádra';

  @override
  String get betAddSpendingWallet => 'Költési tárca hozzáadása';

  @override
  String get betSigningOnlyCantPlaceOrders =>
      'Az előrejelzéseket a költési tárcádból adod le. A jelenlegi fiókod csak aláírásra képes, megbízást nem adhat le.';

  @override
  String get betNeedSpendingWallet =>
      'Előrejelzések leadásához költési tárca kell. Hardveres, csak megtekinthető és követett fiókok nem írhatnak alá megbízást.';

  @override
  String get betSwitchWallet => 'Tárcaváltás';

  @override
  String get betCreateSpendingWallet => 'Költési tárca létrehozása';

  @override
  String betYesPrice(String price) {
    return 'Igen $price';
  }

  @override
  String betNoPrice(String price) {
    return 'Nem $price';
  }

  @override
  String get betPlacingOrderEllipsis => 'Megbízás leadása...';

  @override
  String get betCurrentValue => 'Jelenlegi érték';

  @override
  String betPercentChance(String percent) {
    return '$percent% esély';
  }

  @override
  String get betShares => 'Egységek';

  @override
  String get betInvested => 'Befektetve';

  @override
  String betEndsDate(String date) {
    return 'Vége: $date';
  }

  @override
  String get betNoHistoryYet => 'Még nincsenek előzmények';

  @override
  String get betClosingConditions => 'Lezárási feltételek';

  @override
  String get betMarketCategory => 'Piac';

  @override
  String get betLiveUpper => 'ÉLŐ';

  @override
  String get betVersus => 'vs';

  @override
  String get betEndsIn => 'Vége';

  @override
  String get betYesChance => 'Igen esély';

  @override
  String get betAwaitingLiquidity => 'Még nem nyílt meg';

  @override
  String get betNoPricesYet => 'Még nincsenek árak';

  @override
  String get betTapMarketToPredict => 'Koppints egy piacra az előrejelzéshez';

  @override
  String get betMarketsSuffix => 'piac';

  @override
  String get betNo => 'Nem';

  @override
  String get betDraw => 'Döntetlen';

  @override
  String get bet24hVolume => '24 órás forgalom';

  @override
  String get betTotalVolume => 'Teljes forgalom';

  @override
  String get betLiquidity => 'Likviditás';

  @override
  String get betMarketInfo => 'Piaci információ';

  @override
  String get betLivestream => 'Élő közvetítés';

  @override
  String get betAbout => 'Leírás';

  @override
  String get betResolution => 'Kiértékelés';

  @override
  String get betMarketCreated => 'Piac létrehozva';

  @override
  String get betTradingIsOpen => 'A kereskedés nyitva';

  @override
  String get betTradingActive => 'Kereskedés aktív';

  @override
  String get betBuyAndSellShares => 'Egységek vétele és eladása';

  @override
  String get betMarketCloses => 'A piac zárul';

  @override
  String get betDateTbd => 'Időpont később';

  @override
  String get betWinnersPaid => 'A nyertesek egységenként \$1.00-t kapnak';

  @override
  String get betGroupMoneyline => 'Győztes';

  @override
  String get betGroupSpread => 'Hendikep';

  @override
  String get betGroupTotals => 'Alatta-felette';

  @override
  String get betGroupProps => 'Egyéb előrejelzések';

  @override
  String get betGroupOther => 'Egyéb';

  @override
  String betLimitSellPlaced(String price) {
    return 'Limites eladás leadva $price áron. A nem teljesült egységeket a Nyitott megbízások között követheted.';
  }

  @override
  String get betPositionSold => 'Pozíció eladva';

  @override
  String get betCouldNotSell => 'Nem sikerült eladni';

  @override
  String get betSharesSafeRetryOrClose =>
      'Az egységeid biztonságban vannak. Próbáld újra, vagy zárd be. Semmi sem akadt el.';

  @override
  String get betSellAt => 'Eladás ezen';

  @override
  String betSharesCount(String count) {
    return '$count egység';
  }

  @override
  String betAvgNowPrice(String avg, String now) {
    return 'Átl. $avg  ·  Most $now';
  }

  @override
  String get betSellingEllipsis => 'Eladás...';

  @override
  String betPlaceLimitAtPrice(String price) {
    return 'Eladás $price áron · limit';
  }

  @override
  String get betPlaceLimit => 'Limitár megadása';

  @override
  String get sellNow => 'Eladás most';

  @override
  String get betPositionCleared => 'Pozíció lezárva';

  @override
  String get predictDustSellError =>
      'Erre a kimenetelre már senki sem vásárol. Gyakorlatilag \$0-n forog, ezért ezek az egységek nem adhatók el. Amint a piac eldől, lezárhatod a pozíciót.';

  @override
  String get betAlreadyClaimedRefreshing => 'Már igényelve. Frissítés…';

  @override
  String get betClaimNothingHeld =>
      'Már eladva vagy átvéve. Ennél az előrejelzésnél nincs több átvehető összeg.';

  @override
  String betClaimResultRecording(String amount) {
    return 'A Polymarket még rögzíti ezt az eredményt. A(z) $amount néhány perc múlva átvehető.';
  }

  @override
  String get betNoPayout => 'Nincs kifizetés';

  @override
  String betClaimAmount(String amount) {
    return '$amount igénylése';
  }

  @override
  String get betClearPosition => 'Pozíció lezárása';

  @override
  String get betOpenOrders => 'Nyitott megbízások';

  @override
  String get betLoadingEllipsis => 'Betöltés…';

  @override
  String get betNoRestingOrders =>
      'Nincs várakozó megbízás.\nA leadott limites megbízásaid itt jelennek meg.';

  @override
  String get betCouldNotCancel => 'Nem sikerült törölni. Próbáld újra.';

  @override
  String get betBuyUpper => 'VÉTEL';

  @override
  String get betSellUpper => 'ELADÁS';

  @override
  String get betOrder => 'Megbízás';

  @override
  String get betLimitPending => 'Limit · függőben';

  @override
  String betExecutesAt(String price) {
    return 'Teljesül $price áron';
  }

  @override
  String betBuysWhenPriceDrops(String price) {
    return 'Vásárol, ha az ár $price értékre esik';
  }

  @override
  String betBuysWhenPriceReaches(String price) {
    return 'Vásárol, ha az ár eléri a(z) $price értéket';
  }

  @override
  String betSellsWhenPriceRises(String price) {
    return 'Elad, ha az ár $price értékre emelkedik';
  }

  @override
  String betSellsWhenPriceReaches(String price) {
    return 'Elad, ha az ár eléri a(z) $price értéket';
  }

  @override
  String betBuySharesCost(String count, String cost) {
    return '$count egység vétele · $cost';
  }

  @override
  String betSellSharesCost(String count, String cost) {
    return '$count egység eladása · $cost';
  }

  @override
  String betPercentFilled(String percent) {
    return '$percent% teljesült, részben párosítva';
  }

  @override
  String get betRestingBuyNote =>
      'A könyvben várakozik. Amíg nem teljesül, nem jelenik meg a pozícióid között.';

  @override
  String get betRestingSellNote =>
      'A könyvben várakozik. Az egységeid zárolva maradnak, amíg nem teljesül.';

  @override
  String get betRoutingToBitcoinWallet => 'Továbbítás a Bitcoin tárcádba…';

  @override
  String betEndsCountdown(String time) {
    return 'VÉGE: $time';
  }

  @override
  String get depositToPickerTitle => 'Befizetés ide';

  @override
  String get depositPickHowYouWantToPay => 'Válaszd ki, hogyan fizetsz.';

  @override
  String get homeNavConversionStarted => 'Átváltás elindítva';

  @override
  String get sendBitcoinLightningOrSparkAddressHint =>
      'Bitcoin-, Lightning- vagy Spark-cím';

  @override
  String get sendAutoSwapFromBitcoin => 'A Bitcoinodból';

  @override
  String get sendAddressNotIdentified => 'Ismeretlen cím';

  @override
  String get sendChooseANetworkFromTheSheetToContinue =>
      'A folytatáshoz válassz hálózatot a listából';

  @override
  String get sendOtherCrypto => 'Más kripto';

  @override
  String sendFeeTimeTotal(String time, String total) {
    return '$time  ·  ₿$total';
  }

  @override
  String get sendWhereShouldTheMoneyLand => 'Hová érkezzen a pénz?';

  @override
  String get sendWalletChangedMidPrepare =>
      'A tárca megváltozott előkészítés közben. Koppints az Újra gombra az aktuális tárcával való újraépítéshez.';

  @override
  String get sendAmountBelowNetworkMinimumOnChain =>
      'Ez az összeg kisebb a hálózat on-chain tranzakciós minimumánál. Próbálj nagyobb összeget vagy alacsonyabb díjat.';

  @override
  String get sendNotEnoughBalanceCoverFee =>
      'Nincs elég egyenleg az összegre és a hálózati díjra. Csökkentsd az összeget, vagy koppints a 100%-ra, hogy mindent elküldj.';

  @override
  String get sendFeeChangedTryAgain =>
      'A hálózati díj megváltozott az áttekintés óta. Semmi sem hagyta el a tárcádat. Próbáld újra az új összeg megtekintéséhez.';

  @override
  String get sendTheDestinationAddressIsInvalid => 'A célcím érvénytelen.';

  @override
  String get sendWalletCantSignLightningDestinationPicker =>
      'Ez a tárca on-chain Bitcoint küld. Lightning fizetéshez válts a költési tárcádra.';

  @override
  String get sendFromPickerTitle => 'Küldés innen';

  @override
  String get sendHowMuchBitcoin => 'Mennyi Bitcoint?';

  @override
  String get sendHowMuch => 'Mennyit?';

  @override
  String get sendWhereShouldItLand => 'Hová érkezzen?';

  @override
  String get sendReview => 'Áttekintés';

  @override
  String get sendConfirmTheDetails => 'Erősítsd meg az adatokat.';

  @override
  String get sendSign => 'Aláírás';

  @override
  String get sendSignTheTransactionOnYourDevice =>
      'Írd alá a tranzakciót az eszközödön.';

  @override
  String get sendCalculatingEllipsis => 'Számítás…';

  @override
  String sendLiveQuoteProvider(String provider) {
    return 'Élő ajánlat · $provider';
  }

  @override
  String sendLiveQuoteProviderWithFee(String provider, String fee) {
    return 'Élő ajánlat · $provider · $fee díj';
  }

  @override
  String sendAvailableBalanceSubtitle(String balance) {
    return 'Elérhető · $balance';
  }

  @override
  String get sendEstimatedTime => 'Becsült idő';

  @override
  String get sendNetworkSpeed => 'Hálózati sebesség';

  @override
  String sendNeedHaveBalance(String needed, String available) {
    return 'Szükséges ₿$needed · van ₿$available';
  }

  @override
  String get sendAmountTooSmallForOnChainSend =>
      'Az összeg túl kicsi on-chain küldéshez. Növeld az összeget.';

  @override
  String get sendAmountBelowNetworkMinimum =>
      'Az összeg a hálózati minimum alatt van. Növeld az összeget.';

  @override
  String get sendDestinationAddressIsInvalid => 'A célcím érvénytelen.';

  @override
  String sendFeeSatsWithFiat(String sats, String fiat) {
    return '$sats sats · $fiat';
  }

  @override
  String get sendRoutingFee => 'Útválasztási díj';

  @override
  String get sendPaymentRequestOnlySupportsLightning =>
      'Ez a fizetési kérelem csak Lightninggal fizethető. Válts Lightningot támogató tárcára a fizetéshez.';

  @override
  String get sendPasteBitcoinAddress => 'Bitcoin-cím beillesztése';

  @override
  String get sendPasteAddressOrLightning => 'Cím vagy @lightning beillesztése';

  @override
  String get sendWalletCantSignLightningOtherNetwork =>
      'Ez a tárca on-chain Bitcoint küld. Lightning fizetéshez válts a költési tárcádra.';

  @override
  String get sendSendingEllipsis => 'Küldés…';

  @override
  String get sendFundsLeaveYourWalletImmediately =>
      'A pénz azonnal elhagyja a tárcádat';

  @override
  String get sendBuildingUnsignedTransaction =>
      'Aláíratlan tranzakció összeállítása…';

  @override
  String get sendCouldntPrepareTheTransaction =>
      'Nem sikerült előkészíteni a tranzakciót';

  @override
  String get sendUnknownError => 'Ismeretlen hiba';

  @override
  String get sendSendFailed => 'Sikertelen küldés';

  @override
  String get sendReadyToSend => 'Küldésre kész';

  @override
  String get sendSteps => 'Lépések';

  @override
  String get sendProgress => 'Folyamat';

  @override
  String get sendDontCloseTheAppWhileThisFinishes =>
      'Ne zárd be az appot, amíg ez befejeződik.';

  @override
  String get activityTracked => 'Követett';

  @override
  String get activitySignerDevices => 'Aláíró eszközök';

  @override
  String get activityNoAccountsMatchAction =>
      'Egyik fiók sem felel meg ennek a műveletnek.';

  @override
  String get activityUtxos => 'Érmék';

  @override
  String get activityBitcoinWaiting => 'Várakozó Bitcoin';

  @override
  String get activityTapToAddToWallet => 'Koppints a tárcához adáshoz';

  @override
  String get activityDepositWaiting => 'Várakozó befizetés';

  @override
  String get activityTapToAddToBalance =>
      'Koppints, hogy hozzáadd az egyenlegedhez';

  @override
  String get activityAddingToBalance => 'Hozzáadás az egyenlegedhez…';

  @override
  String depositStatusConfirming(String current) {
    return 'Megerősítés · $current / 3';
  }

  @override
  String get depositStatusWaitingFee => 'Alacsonyabb díjra vár';

  @override
  String get depositStatusFailed => 'Még nem sikerült hozzáadni';

  @override
  String get depositAutoAfterConfirmations =>
      'Automatikusan jóváírjuk, gyakran perceken belül, legkésőbb 3 megerősítés után. Az első megerősítéstől díj ellenében talán előbb is igényelheted.';

  @override
  String get activityClaimNowAvailable => 'Most igényelhető';

  @override
  String get depositReasonFeeHigh =>
      'A hozzáadás díja most szokatlanul magas. Automatikusan hozzáadódik, amint a díj csökken, vagy most is átveheted.';

  @override
  String get depositReasonFailed => 'Még nem sikerült hozzáadni. Próbáld újra.';

  @override
  String depositClaimNowFee(String fee) {
    return 'Átvétel most · $fee díj';
  }

  @override
  String get depositFeeToClaimNow => 'Azonnali átvétel díja';

  @override
  String get depositWaitForLowerFee => 'Várj alacsonyabb díjra';

  @override
  String depositHomeWaiting(String amount) {
    return '$amount arra vár, hogy hozzáadódjon az egyenlegedhez';
  }

  @override
  String stepUpReasonClaimDeposit(String fee) {
    return 'Erősítsd meg a legfeljebb $fee díjat';
  }

  @override
  String get depositClaimFailedTitle => 'Nem sikerült hozzáadni a bitcoinodat';

  @override
  String get activityAddToWallet => 'Hozzáadás a tárcához';

  @override
  String get activityArriving => 'Érkezik';

  @override
  String activityConfirmationsOfThree(String current) {
    return '$current / 3 megerősítés';
  }

  @override
  String activityReadyAfterConfirmations(String current) {
    return '$current / 3 megerősítés. A bitcoinod a harmadiknál, gyakran hamarabb, használható.';
  }

  @override
  String get activityFeeLimit => 'Díjlimit';

  @override
  String activityUpToAmount(String amount) {
    return 'Legfeljebb $amount';
  }

  @override
  String get activityFeeQuotedWhenAdded => 'Hozzáadáskor kerül megadásra';

  @override
  String get activityBitcoinAdded => 'Bitcoin hozzáadva a tárcádhoz';

  @override
  String get activityBitcoinAddedPending =>
      'Néhány percig tarthat, amíg megjelenik az egyenlegedben.';

  @override
  String depositAddFeeAboveLimit(String amount) {
    return 'Ennek a bitcoinnak a hozzáadásához $amount hálózati díj kell, ami a limited felett van. Emeld a limitet a Speciális részben, és próbáld újra.';
  }

  @override
  String get receiveMoreOptions => 'További lehetőségek';

  @override
  String get investingTrailingStop => 'Követő stop';

  @override
  String get receiveCreateRequest => 'Kérelem létrehozása';

  @override
  String get receiveSendUsdcOnPolygonAutoConvert =>
      'Küldj USDC-t a Polygonon. Beérkezés után bitcoinra váltódik.';

  @override
  String get receiveSendUsdcOnPolygon => 'Küldj USDC-t a Polygonon.';

  @override
  String get receiveBridgedUsdcAccepted =>
      'Az áthidalt USDC (USDC.e) is elfogadott.';

  @override
  String get activityChangeOutput => 'Visszajáró';

  @override
  String get activityNetworkFee => 'Hálózati díj';

  @override
  String get activityOtherOutputs => 'Egyéb';

  @override
  String get activityNeedsAttention => 'Figyelmet igényel';

  @override
  String get activityStatusCode => 'Állapotkód';

  @override
  String get activityNoLongerTracked => 'Már nem követett';

  @override
  String get activityLegacyOrderNote =>
      'A Kute már nem támogatja ezt a szolgáltatót, ezért ez a megbízás nem frissül. A részletek a Kute által utoljára látott állapotot mutatják.';

  @override
  String get activityTrackExchange => 'Átváltás követése';

  @override
  String get activityViewOnBlockchain => 'Megtekintés a blokkláncon';

  @override
  String get searchIdlePrompt =>
      'Keress tranzakciók, Előrejelzések és Befektetés között';

  @override
  String get searchInvestingMarket => 'Befektetési piac';

  @override
  String get searchCryptoMarkets => 'Kriptopiacok';

  @override
  String get activitySender => 'Küldő';

  @override
  String get depositAddFailed =>
      'Nem sikerült hozzáadni ezt a bitcoint a tárcádhoz. Próbáld újra.';

  @override
  String get receiveRequestFailed =>
      'Nem sikerült létrehozni a fizetési kérelmet. Próbáld újra.';

  @override
  String get receiveDepositAddressFailed =>
      'Nem sikerült befizetési címet létrehozni. Próbáld újra.';

  @override
  String get receiveOtherCoinsSpendingOnly =>
      'Más érmék csak a költési tárcádba érkezhetnek. Válts rá, és próbáld újra.';

  @override
  String get receiveCoinNetworkUnavailable =>
      'Ez az érme és hálózat még nem érhető el befizetéshez. Válassz másikat.';

  @override
  String get activityStables => 'Stabilcoinok';

  @override
  String get activityBitcoinWallet => 'Bitcoin tárca';

  @override
  String get activityNoBalancesYet => 'Még nincs egyenleg';

  @override
  String activityUtxoCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count érme',
      one: '1 érme',
    );
    return '$_temp0';
  }

  @override
  String get activityLiveLine => 'élő vonal';

  @override
  String get activityToday => 'Ma';

  @override
  String get activityYesterday => 'Tegnap';

  @override
  String activityRowBought(String name) {
    return 'Megvéve · $name';
  }

  @override
  String activityRowSold(String name) {
    return 'Eladva · $name';
  }

  @override
  String activityRowWon(String name) {
    return 'Nyert · $name';
  }

  @override
  String activityRowLost(String name) {
    return 'Vesztett · $name';
  }

  @override
  String activityRowPrediction(String name) {
    return 'Előrejelzés · $name';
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
    return 'Csökkentve · $coin';
  }

  @override
  String activityRowLiquidated(String coin) {
    return 'Likvidálva · $coin';
  }

  @override
  String activityRowTo(String name) {
    return 'ide: $name';
  }

  @override
  String activityRowFrom(String name) {
    return 'innen: $name';
  }

  @override
  String get activityRowDeposit => 'Befizetés';

  @override
  String get activityRowWithdraw => 'Kifizetés';

  @override
  String get activityNoTransactionsYet => 'Még nincs tranzakció';

  @override
  String get activityDollar => 'Dollár';

  @override
  String get activityBlock => 'Blokk';

  @override
  String get activityTxHash => 'Tx hash';

  @override
  String get activityOnChain => 'On-chain';

  @override
  String get activityAwaitingDeposit => 'Befizetésre vár';

  @override
  String get activityDepositReceived => 'Befizetés beérkezett';

  @override
  String get activityApproved => 'Jóváhagyva';

  @override
  String get activityProcessingEllipsis => 'Feldolgozás…';

  @override
  String get usdAccountTab => 'Dollár';

  @override
  String activityFromAmount(String amount) {
    return 'ebből: $amount';
  }

  @override
  String get activityUnclaimed => 'Nem igényelt';

  @override
  String activitySwapLegs(String from, String to) {
    return '$from → $to';
  }

  @override
  String get activityYourWallet => 'A tárcád';

  @override
  String get activityReference => 'Hivatkozás';

  @override
  String get activityDepositNetwork => 'Befizetési hálózat';

  @override
  String get activityReceiveNetwork => 'Fogadó hálózat';

  @override
  String get activityWithdrawalAddress => 'Kivételi cím';

  @override
  String get activityExchangeId => 'Átváltás azonosító';

  @override
  String get activityInvoicePaidByCashApp => 'Számla kifizetve Cash Appon';

  @override
  String get activityDeliveredTo => 'Kézbesítve ide';

  @override
  String get activityRefundAddress => 'Visszatérítési cím';

  @override
  String get predictionsCryptoMarkets => 'Kriptopiacok';

  @override
  String get activitySettling => 'Elszámolás alatt';

  @override
  String get activitySettled => 'Elszámolva';

  @override
  String activityAmountProfit(String amount) {
    return '$amount nyereség';
  }

  @override
  String activityAmountLoss(String amount) {
    return '$amount veszteség';
  }

  @override
  String get activitySharesLowercase => 'egység';

  @override
  String get activityTrade => 'Ügylet';

  @override
  String get activityOutcome => 'Kimenetel';

  @override
  String get activityBacked => 'Választott';

  @override
  String get activityProfit => 'Nyereség';

  @override
  String get activityLoss => 'Veszteség';

  @override
  String get activityValueThen => 'Akkori érték';

  @override
  String get activityChangeSince => 'Változás azóta';

  @override
  String get activityNerdData => 'Kocka adatok';

  @override
  String activityInputIndex(String index) {
    return '#$index bemenet';
  }

  @override
  String activityOutputIndex(String index) {
    return '#$index kimenet';
  }

  @override
  String get activityOnChainDeposit => 'On-chain befizetés';

  @override
  String get predictOrderBookUnavailable => 'A megbízási könyv nem érhető el';

  @override
  String predictTradeYes(String price) {
    return 'Igen $price';
  }

  @override
  String predictTradeNo(String price) {
    return 'Nem $price';
  }

  @override
  String get predictInfoTab => 'Infó';

  @override
  String get predictNewsTab => 'Hírek';

  @override
  String get predictEndDate => 'Záró dátum';

  @override
  String get predictTbd => 'Később';

  @override
  String get predictPayoutPerShare => '\$1.00 / egység';

  @override
  String get predictJustNow => 'épp most';

  @override
  String predictMinutesAgoShort(String minutes) {
    return '$minutes perce';
  }

  @override
  String predictHoursAgoShort(String hours) {
    return '$hours órája';
  }

  @override
  String predictDaysAgoShort(String days) {
    return '$days napja';
  }

  @override
  String get predictNoCommentsYet => 'Még nincs hozzászólás';

  @override
  String get predictAnonymousUser => 'Anonim';

  @override
  String get betPlacedJustNow => 'épp most leadva';

  @override
  String betPlacedMinutesAgo(int minutes) {
    return '$minutes perce leadva';
  }

  @override
  String betPlacedHoursAgo(int hours) {
    return '$hours órája leadva';
  }

  @override
  String betPlacedDaysAgo(int days) {
    return '$days napja leadva';
  }

  @override
  String get polyChartBought => 'Vétel';

  @override
  String polyChartChangePast(String change, String span) {
    return '$change az elmúlt $span alatt';
  }

  @override
  String get betTbd => 'Később';

  @override
  String get betClosed => 'Lezárva';

  @override
  String get betNow => 'Most';

  @override
  String get homeNavPredictionsWalletNotReadyYet =>
      'Az Előrejelzések tárca még nem kész. Próbáld újra egy kicsit később.';

  @override
  String get homeNavPredictionsBalance => 'Előrejelzések egyenleg';

  @override
  String get homeNavMasterFingerprint => 'Mester-ujjlenyomat';

  @override
  String get homeNavPasteYourHardwareWalletFingerprint =>
      'Illeszd be a hardveres tárcád 8 karakteres ujjlenyomatát. Az eszköz beállításaiban vagy azonosító menüjében találod.';

  @override
  String get homeNavDerivationPath => 'Származtatási útvonal';

  @override
  String get homeNavEnter8HexCharacters => 'Adj meg 8 hexa karaktert';

  @override
  String get homeNavMustBeExactly8HexCharacters =>
      'Pontosan 8 hexa karakter kell (0-9, a-f)';

  @override
  String get homeNavBankAccount => 'Bankszámla';

  @override
  String get homeNavPredictionsUnavailableHere =>
      'Az Előrejelzések itt nem érhetők el';

  @override
  String get hwScanningForDevices => 'Eszközök keresése...';

  @override
  String get hwNoDevicesFound => 'Nem található eszköz';

  @override
  String hwDevicesFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count eszköz található',
      one: '1 eszköz található',
    );
    return '$_temp0';
  }

  @override
  String hwLookingForDevices(String brand) {
    return '$brand eszközök keresése...';
  }

  @override
  String hwNoBrandDevicesFound(String brand) {
    return 'Nem található $brand eszköz';
  }

  @override
  String get hwMakeSureJadeOn =>
      'Győződj meg róla, hogy a Jade be van kapcsolva, és a Bluetooth engedélyezve van.';

  @override
  String get hwMakeSureLedgerUnlocked =>
      'Győződj meg róla, hogy a Ledger fel van oldva, és a Bluetooth engedélyezve van.';

  @override
  String get hwJadeDevice => 'Jade eszköz';

  @override
  String get hwLedgerDevice => 'Ledger eszköz';

  @override
  String get hwUsb => 'USB';

  @override
  String get qrModeAnimated => 'Animált';

  @override
  String get qrModeStatic => 'Statikus';

  @override
  String get qrSingleCode => 'Egyetlen QR-kód';

  @override
  String qrDensityBytes(int bytes) {
    return 'Sűrűség: $bytes bájt';
  }

  @override
  String qrFrameCount(int count) {
    return '$count QR-kód';
  }

  @override
  String get milestones => 'Mérföldkövek';

  @override
  String get milestoneFirstSatTitle => 'Az első satod';

  @override
  String get milestoneFirstSatSubtitle => 'Megkaptad az első bitcoinodat.';

  @override
  String get milestoneHundredKSatsTitle => '100k sats';

  @override
  String get milestoneHundredKSatsSubtitle =>
      'Az egyenleged túllépte a 100 000 satsot.';

  @override
  String get milestoneOneMSatsTitle => '1M sats';

  @override
  String get milestoneOneMSatsSubtitle =>
      'Az egyenleged túllépte az 1 000 000 satsot.';

  @override
  String get milestoneFirstLightningTitle => 'Első Lightning fizetés';

  @override
  String get milestoneFirstLightningSubtitle => 'Először fizettél Lightningon.';

  @override
  String get milestoneFirstSavingsDepositTitle =>
      'Első megtakarítási befizetés';

  @override
  String get milestoneFirstSavingsDepositSubtitle =>
      'Megtetted az első megtakarítási befizetésed.';

  @override
  String get milestoneFirstPredictionTitle => 'Első előrejelzés';

  @override
  String get milestoneFirstPredictionSubtitle =>
      'Leadtad az első előrejelzésedet.';

  @override
  String get milestoneFirstWinTitle => 'Első nyertes előrejelzés';

  @override
  String get milestoneFirstWinSubtitle =>
      'Az első előrejelzésed kifizetést hozott.';

  @override
  String get accountYourCode => 'A kódod';

  @override
  String get revealYourRecoveryPhrase => 'Helyreállítási kifejezés felfedése';

  @override
  String get recoveryPhraseTitle => 'Helyreállítási kifejezés';

  @override
  String get writeTheseDown => 'Írd le ezeket';

  @override
  String wordsInOrderWarning(int count) {
    return '$count szó sorrendben. Aki ismeri őket, irányítja a tárcádat.';
  }

  @override
  String get iHaveWrittenDownMyRecoveryPhrase =>
      'Leírtam a helyreállítási kifejezésemet.';

  @override
  String get selectWallet => 'Tárca kiválasztása';

  @override
  String get couldNotLoadRecoveryPhrase =>
      'Nem sikerült betölteni a helyreállítási kifejezést.';

  @override
  String get settingsSupportAndFeedback => 'Támogatás és visszajelzés';

  @override
  String get settingsRateTheApp => 'Értékeld az appot';

  @override
  String get settingsLeaveAReview => 'Írj értékelést';

  @override
  String get getHelpFromKuteTeam => 'Kérj segítséget a Kute csapatától';

  @override
  String get settingsUnlockWithFaceIdOrTouchId =>
      'Feloldás Face ID-val vagy Touch ID-val';

  @override
  String get settingsShareUsageAnalytics => 'Használati adatok megosztása';

  @override
  String get settingsShareUsageAnalyticsSubtitle =>
      'Segíts fejleszteni a Kute-ot az apphasználatod adataival';

  @override
  String get settingsPickLightOrDarkBelow =>
      'Válassz lent világos vagy sötét módot';

  @override
  String get settingsReferralProgram => 'Ajánlói program';

  @override
  String get hubReferrals => 'Ajánlások';

  @override
  String get hubReferralsSubtitle => 'Hívd meg a barátaidat';

  @override
  String get hubSupportSubtitle => 'Kérj segítséget';

  @override
  String get hubSettingsSubtitle => 'Biztonság és egyebek';

  @override
  String get settingsEarnAShareOfFees =>
      'Kapj részt abból, amit a Kute a barátaidon keres';

  @override
  String get settingsExportTransactions => 'Tranzakciók exportálása';

  @override
  String get settingsGeneratingReport => 'Jelentés készítése';

  @override
  String get settingsDone => 'Kész';

  @override
  String get autoLock => 'Automatikus zárolás';

  @override
  String get autoLockImmediately => 'Azonnal';

  @override
  String get autoLockAfterOneMinute => '1 perc után';

  @override
  String get autoLockAfterFiveMinutes => '5 perc után';

  @override
  String get changePinEnterCurrent => 'Add meg a jelenlegi PIN-t';

  @override
  String get changePinCreateNew => 'Hozz létre egy 6 jegyű PIN-t';

  @override
  String get changePinConfirmNew => 'Erősítsd meg a 6 jegyű PIN-t';

  @override
  String get settingsCustomElectrumNode => 'Egyéni Bitcoin-szerver';

  @override
  String get maximumClaimFee => 'Maximális átvételi díj';

  @override
  String get maximumClaimFeeExplanation =>
      'Add meg satsban, legfeljebb mennyibe kerülhet ez az átvétel. Ez díjlimit, nem megerősítési sebesség. Ha a szükséges díj magasabb, az átvétel leáll.';

  @override
  String get depositActionWalletChanged =>
      'A tárca megváltozott. A folytatáshoz nyisd meg újra a befizetést.';

  @override
  String get depositActionBusy =>
      'Ennél a befizetésnél már folyamatban van egy művelet.';

  @override
  String get depositActionWalletUnavailable =>
      'A tárca nem áll készen. Oldd fel az appot, várj egy kicsit, és próbáld újra.';

  @override
  String get depositActionInvalidDeposit =>
      'Ezt a befizetést nem sikerült beolvasni. Frissíts, és próbáld újra.';

  @override
  String get depositActionImmature => 'Ez a befizetés még megerősítésekre vár.';

  @override
  String get depositActionRefundInProgress =>
      'Ennél a befizetésnél már folyamatban van egy visszatérítés.';

  @override
  String get depositActionInvalidFee =>
      'A maximális átvételi díjnak nullánál nagyobbnak és a befizetésnél kisebbnek kell lennie.';

  @override
  String get depositAlreadyReceived =>
      'Ez a befizetés már megérkezett. Az egyenleged frissül.';

  @override
  String get depositNoLongerPending =>
      'Ez a befizetés már nem függőben lévő. Az állapota frissül.';

  @override
  String claimFeeLastQuote(String sats) {
    return 'Javaslat a legutóbbi $sats sats ajánlat alapján, némi tartalékkal.';
  }

  @override
  String claimFeeQuoteExceedsDeposit(String sats) {
    return 'A legutóbbi átvételi ajánlat $sats sats volt, ami felemésztené ezt a befizetést. Várhatsz alacsonyabb díjakra, vagy visszatérítheted.';
  }

  @override
  String get depositClaimStatusUnknown =>
      'Lehet, hogy az átvételed beküldésre került. A befizetés állapotát ellenőrizzük.';

  @override
  String get confirmationBitcoinSent => 'Bitcoin elküldve';

  @override
  String confirmationSentToRecipient(String recipient) {
    return 'Címzett: $recipient';
  }

  @override
  String get confirmationWalletBackedUp => 'Tárca mentve';

  @override
  String get confirmationPinUpdated => 'PIN frissítve';

  @override
  String get confirmationWalletRecovered => 'Tárca helyreállítva';

  @override
  String confirmationSentToWallet(String walletName) {
    return 'Elküldve ide: $walletName';
  }

  @override
  String confirmationMovedToWallet(String walletName) {
    return 'Áthelyezve ide: $walletName';
  }

  @override
  String confirmationSwappedToWallet(String walletName) {
    return 'Cserélve ide: $walletName';
  }

  @override
  String get confirmationOrderFilled => 'Megbízás teljesült';

  @override
  String get confirmationWinningsClaimed => 'Nyeremény átvéve';

  @override
  String get guardQuoteRejected =>
      'Nem tudtuk ellenőrizni ezt az átutalást, ezért semmi sem lett elküldve. Próbáld újra.';

  @override
  String get guardAmountTooSmall =>
      'Ennél az átutalásnál túl sok menne el díjakra, ezért semmi sem lett elküldve. Próbálj nagyobb összeget.';

  @override
  String get guardQuoteExpired =>
      'Ez az ár lejárt. Nézd meg a frissített összeget, és erősítsd meg újra.';

  @override
  String get guardDepositTermsRejected =>
      'A Befektetés befizetések most nem érhetők el. Semmi sem lett elküldve.';

  @override
  String get guardWithdrawDestinationRejected =>
      'Ezt a kivételi címet nem sikerült ellenőrizni, ezért semmi sem lett kivéve.';

  @override
  String get investingAccountNotReady =>
      'A Befektetés fiókod még nem áll készen. Nyisd meg egyszer a Befektetést, majd próbáld újra.';

  @override
  String get invalidRecipientNothingSent =>
      'Érvénytelen címzett cím. Semmi sem lett elküldve.';

  @override
  String get walletSessionUnavailable =>
      'Most nem tudtuk ellenőrizni a tárcádat, ezért semmi sem lett elküldve. Próbáld újra egy kicsit később.';

  @override
  String get ledgerErrorLocked =>
      'A Ledgered zárolva van. Oldd fel, és próbáld újra.';

  @override
  String ledgerErrorOpenApp(String app) {
    return 'Nyisd meg a(z) $app appot a Ledgeren, és próbáld újra.';
  }

  @override
  String ledgerErrorInstallApp(String app) {
    return 'Telepítsd a(z) $app appot a Ledgerre a Ledger Live-val.';
  }

  @override
  String ledgerErrorUpdateApp(String app) {
    return 'Frissítsd a(z) $app appot a Ledgeren a Ledger Live-val.';
  }

  @override
  String get ledgerErrorRejected =>
      'Elutasítottad a kérést a Ledgeren. Semmi sem lett elküldve.';

  @override
  String get ledgerErrorDataRejected =>
      'A Ledgered elutasította ezeket az adatokat. Ellenőrizd a tárca címtípusát vagy az app beállításait a Ledgeren.';

  @override
  String get ledgerErrorPayloadTooLarge => 'Ez a kérés túl nagy a Ledgerednek.';

  @override
  String get ledgerErrorDisconnected =>
      'A Ledgered a jóváhagyás előtt lecsatlakozott. Semmi sem lett elküldve.';

  @override
  String get ledgerErrorWrongDevice =>
      'Ez a Ledger nem egyezik ezzel a fiókkal.';

  @override
  String get ledgerErrorWrongSigner =>
      'A Ledgered aláírása nem egyezik ezzel a fiókkal. Semmi sem lett elküldve.';

  @override
  String get ledgerErrorTimeout =>
      'A Ledgered nem válaszolt időben. Próbáld újra.';

  @override
  String get ledgerErrorBusy =>
      'A Ledgered még egy másik kérést kezel. Előbb azt fejezd be.';

  @override
  String get ledgerErrorPermission =>
      'A Ledger csatlakoztatásához engedélyezd a Bluetooth-hozzáférést a Kute számára a Beállításokban.';

  @override
  String get ledgerErrorUnknown =>
      'Valami hiba történt a Ledgereddel. Próbáld újra.';

  @override
  String ledgerErrorUnknownCode(String code) {
    return 'Valami hiba történt a Ledgereddel ($code kód). Próbáld újra.';
  }

  @override
  String get ledgerTransportLabel => 'Csatlakozás ezzel';

  @override
  String get ledgerMakeSureUnlockedUsb =>
      'Győződj meg róla, hogy a Ledger fel van oldva, és USB-kábellel csatlakozik.';

  @override
  String get ledgerVenueIconsLabel =>
      'Működik a Hyperliquiddel és a Polymarkettel';

  @override
  String get ledgerConnectTitle => 'Ledger csatlakoztatása';

  @override
  String get ledgerTabBitcoin => 'Bitcoin';

  @override
  String get ledgerTabInvesting => 'Befektetés';

  @override
  String get ledgerTabInvestingSemantics => 'Befektetés, Hyperliquid';

  @override
  String get ledgerTabPredictions => 'Előrejelzések';

  @override
  String get ledgerTabPredictionsSemantics => 'Előrejelzések, Polymarket';

  @override
  String get ledgerEnableInvestingTitle => 'Ledger használata befektetéshez';

  @override
  String get ledgerPartialLoad => 'Néhány egyenleget nem sikerült betölteni';

  @override
  String get ledgerRetry => 'Újra';

  @override
  String get ledgerBalanceUnavailable => 'Nem érhető el';

  @override
  String get ledgerInvestCta => 'Csatlakoztasd a Ledgert a befektetéshez';

  @override
  String get ledgerSetupTurnOnCta => 'Befektetés bekapcsolása';

  @override
  String get ledgerSetupTurnedOnTitle => 'Befektetés bekapcsolva';

  @override
  String get ledgerSetupBodyPlain =>
      'A Ledgered a Befektetés és az Előrejelzések fiókodat is tárolhatja. Erősítsd meg egyszer az eszközön. Ezután minden befektetéshez és előrejelzéshez ott kell jóváhagyást adnod.';

  @override
  String get ledgerSetupStepCheck => 'Ledger ellenőrzése';

  @override
  String get ledgerSetupStepConfirm => 'Megerősítés a Ledgeren';

  @override
  String get ledgerEnableInvestingBodyPlain =>
      'Erősítsd meg egyszer a Ledgeren, hogy itt lásd a Befektetést és az Előrejelzéseket. Minden művelethez továbbra is az eszközön kell jóváhagyást adnod.';

  @override
  String get ledgerTurnOnInvestingFirst =>
      'Előbb kapcsold be a befektetést ehhez a Ledgerhez.';

  @override
  String get ledgerTransferSubtitlePlain =>
      'Pénz mozgatása a készpénz és a befektetési egyenleged között.';

  @override
  String get ledgerTransferToInvesting => 'Befektetési egyenlegre';

  @override
  String get ledgerTransferToCash => 'Készpénzbe';

  @override
  String get ledgerHlCash => 'Készpénz';

  @override
  String get ledgerHlInvestingBalance => 'Befektetési egyenleg';

  @override
  String get ledgerActivityMergedShares => 'Összevont egységek';

  @override
  String get ledgerActivitySplitShares => 'Szétválasztott egységek';

  @override
  String get ledgerFeeFree => 'Ingyenes';

  @override
  String get ledgerFeeRelayerNote =>
      'A Polygon hálózati díjat a Kute továbbítója fizeti. Ebből az összegből semmi nem kerül levonásra.';

  @override
  String get ledgerHowThisWorks => 'Hogyan működik';

  @override
  String get ledgerFundIntroLine =>
      'Kétszer hagyod jóvá a Ledgeren. A pénz a hálózati megerősítés után áll rendelkezésre, általában egy órán belül.';

  @override
  String get ledgerPmFundIntroLine =>
      'Most kétszer hagyod jóvá a Ledgeren, és még egyszer, amikor a bitcoin megérkezik.';

  @override
  String get ledgerWithdrawIntroLine =>
      'A Ledgeren megerősíted a fogadó címet és a kivételt. A bitcoin a hálózati megerősítés után érkezik.';

  @override
  String get ledgerWithdrawExplainSteps =>
      'Erősítsd meg a Ledgeren a fogadó Bitcoin-címedet és a kivételt. A pénz kivétele a befektetési egyenlegedből még egy megerősítést igényelhet.';

  @override
  String get ledgerFundArrivalPlain =>
      'A bitcoin a hálózati megerősítés után érkezik a Ledgeredre.';

  @override
  String get ledgerFundExplainCashSeparate =>
      'A pénz készpénzként érkezik a Befektetés fiókodba. A befektetési egyenlegre mozgatása külön lépés.';

  @override
  String get ledgerArrivesAfterNetwork =>
      'A hálózati megerősítés után érkezik.';

  @override
  String get ledgerSubmitPendingPlain => 'Elküldve. Még megerősítjük.';

  @override
  String get ledgerFundReviewProvider => 'Szolgáltató';

  @override
  String get ledgerPmFundGasTitlePlain => 'A hálózati díjakat fedezzük';

  @override
  String get ledgerPmFundGasBodyPlain =>
      'Ennél a lépésnél a hálózati díjat a Kute fizeti. Az átváltási díj a jóváhagyás előtt megjelenik az ajánlatban.';

  @override
  String get ledgerPmFundSheetGasPlain =>
      'Ennél a lépésnél a hálózati díjat a Kute fizeti.';

  @override
  String get ledgerPmWithdrawArrivalBodyPlain =>
      'A bitcoin a hálózati megerősítés után érkezik. Ez akár egy órát is igénybe vehet.';

  @override
  String get ledgerWithdrawSentPlain =>
      'Elküldve. A hálózati megerősítés után érkezik.';

  @override
  String ledgerFailureCodeDetail(String code) {
    return 'Ledger kód: $code';
  }

  @override
  String get ledgerAdvancedTitle => 'Speciális';

  @override
  String get ledgerActivityEmpty => 'Még nincs tevékenység';

  @override
  String get ledgerSetupStepSave => 'Fiók mentése';

  @override
  String get ledgerSetupCompareAddress =>
      'Hasonlítsd össze ezt a címet a Ledger képernyőjén láthatóval. Csak akkor hagyd jóvá az eszközön, ha egyeznek.';

  @override
  String get ledgerSetupWhyBothApps =>
      'Az előtte és utána végzett Bitcoin-ellenőrzés igazolja, hogy mindkét fiókot ugyanaz a Ledger és jelmondat tárolja.';

  @override
  String get ledgerFundBalanceLabel => 'Egyenleg';

  @override
  String get ledgerPositionsTitle => 'Pozíciók';

  @override
  String get ledgerInvestingEmpty => 'Még nincs befektetés';

  @override
  String get ledgerSideBuy => 'Vétel';

  @override
  String get ledgerSideSell => 'Eladás';

  @override
  String ledgerOrderSummary(String side, String size, String price) {
    return '$side $size $price áron';
  }

  @override
  String get ledgerClaimCta => 'Csatlakoztasd a Ledgert az átvételhez';

  @override
  String get ledgerSellCta => 'Csatlakoztasd a Ledgert az eladáshoz';

  @override
  String get ledgerPmLegacyReadOnly =>
      'Ezt az Előrejelzések fiókot a Kute még nem támogatja. Itt láthatod, de műveletet nem végezhetsz vele.';

  @override
  String get ledgerPmClaimable => 'Átvehető';

  @override
  String get polyAwaitingResult => 'Véget ért · Eredmény néhány perc múlva';

  @override
  String get polyAwaitingWon => 'Nyertél';

  @override
  String get polyAwaitingLost => 'Véget ért · Vesztett';

  @override
  String get polyAwaitingResultSoon => 'Véget ért · Az eredményre vár';

  @override
  String get polyAwaitingWonSoon => 'Nyertél';

  @override
  String polyAwaitingResultInMinutes(int minutes) {
    return 'Véget ért · Eredmény kb. $minutes perc múlva';
  }

  @override
  String polyAwaitingResultInHours(int hours) {
    return 'Véget ért · Eredmény kb. $hours óra múlva';
  }

  @override
  String get polyAwaitingResultUnderMinute =>
      'Véget ért · Eredmény egy percen belül';

  @override
  String polyAwaitingWonInMinutes(int minutes) {
    return 'Nyertél · Kb. $minutes perc múlva átvehető';
  }

  @override
  String polyAwaitingWonInHours(int hours) {
    return 'Nyertél · Kb. $hours óra múlva átvehető';
  }

  @override
  String get polyAwaitingWonUnderMinute =>
      'Nyertél · Egy percen belül átvehető';

  @override
  String get ledgerSetupTitle => 'Befektetés a Ledgereddel';

  @override
  String get ledgerSetupTryAgainCta => 'Újra';

  @override
  String get ledgerSetupBitcoinOnlyCta => 'Maradok a Bitcoinnál';

  @override
  String get ledgerSetupStepConnecting => 'Csatlakozás a Ledgeredhez';

  @override
  String get ledgerSetupStepOpenBitcoinApp =>
      'Nyisd meg a Bitcoin appot a Ledgeren';

  @override
  String get ledgerSetupStepCheckingAccount => 'Fiók ellenőrzése';

  @override
  String get ledgerSetupStepOpenEthereumApp =>
      'Nyisd meg az Ethereum appot a Ledgeren';

  @override
  String get ledgerSetupStepApproveAddress =>
      'Ellenőrizd a címet a Ledgeren, és hagyd jóvá';

  @override
  String get ledgerSetupStepSaving => 'Mentés';

  @override
  String get ledgerAppAuthReason =>
      'Igazold, hogy te vagy, a Ledgerrel való jóváhagyáshoz';

  @override
  String get ledgerApprovalConnectTitle => 'Csatlakoztasd a Ledgered';

  @override
  String get ledgerApprovalConnectBody =>
      'Válaszd ki, hogyan csatlakozzon a Ledgered ehhez a telefonhoz.';

  @override
  String get ledgerApprovalBluetooth => 'Bluetooth';

  @override
  String get ledgerApprovalUsb => 'USB-kábel';

  @override
  String get ledgerApprovalScanningTitle => 'A Ledgered keresése';

  @override
  String get ledgerApprovalScanningBody =>
      'Kapcsold be a Ledgert, oldd fel, és tartsd a telefonod közelében.';

  @override
  String get ledgerApprovalNoDevices => 'Még nem található Ledger';

  @override
  String get ledgerApprovalScanAgain => 'Keresés újra';

  @override
  String get ledgerApprovalConnectingTitle => 'Csatlakozás';

  @override
  String get ledgerApprovalConnectingBody =>
      'Tartsd a Ledgert feloldva és a közelben.';

  @override
  String get ledgerUnlockStep => 'Oldd fel a Ledgered';

  @override
  String get ledgerUnlockStepBody =>
      'Add meg a PIN-t a Ledgeren, majd koppints az Újra gombra.';

  @override
  String get ledgerOpenAppStep => 'Nyisd meg az Ethereum appot a Ledgeren';

  @override
  String get ledgerOpenAppStepBody =>
      'Ha a Ledger kéri az app megnyitását, erősítsd meg.';

  @override
  String get ledgerOpenAppRetryBody =>
      'Nyisd meg az Ethereum appot a Ledgeren, majd koppints az Újra gombra.';

  @override
  String get ledgerInstallAppStep =>
      'Telepítsd az Ethereum appot a Ledgerre a Ledger Live-val';

  @override
  String get ledgerUpdateAppStep =>
      'Frissítsd az Ethereum appot a Ledgeren a Ledger Live-val';

  @override
  String get ledgerAppStoreRetryBody => 'Ha kész, koppints az Újra gombra.';

  @override
  String get ledgerCheckingAccountStep => 'Fiók ellenőrzése';

  @override
  String get ledgerCheckingAccountBody =>
      'Ellenőrizzük, hogy ez a Ledger egyezik-e ezzel a fiókkal.';

  @override
  String get ledgerReviewTitle => 'Áttekintés';

  @override
  String get ledgerReviewBody =>
      'Ellenőrizd az adatokat. Semmi sem történik, amíg nem hagyod jóvá a Ledgeren.';

  @override
  String get ledgerReadableNote =>
      'A Ledgered ezeket az adatokat mutatja. Jóváhagyás előtt ellenőrizd, hogy egyeznek.';

  @override
  String get ledgerOpaqueNote =>
      'A Ledgered egy kódot mutat, nem az adatokat. Jóváhagyás előtt itt ellenőrizd az adatokat.';

  @override
  String get ledgerApproveStep => 'Jóváhagyás a Ledgeren';

  @override
  String get ledgerApproveStepBody =>
      'Ellenőrizd a kérést a Ledgeren, és ott hagyd jóvá.';

  @override
  String get ledgerSubmittingStep => 'Beküldés';

  @override
  String get ledgerSubmittingBody =>
      'A Ledgered jóváhagyta. A kérés küldése folyamatban.';

  @override
  String get ledgerPendingStatus => 'Beküldve. Megerősítésre vár.';

  @override
  String get ledgerPendingBody =>
      'Ezt bezárhatod. Tovább ellenőrizzük, és soha nem küldjük el kétszer.';

  @override
  String get ledgerCheckStatus => 'Állapot ellenőrzése';

  @override
  String get ledgerApprovalFailedTitle => 'Nem fejeződött be';

  @override
  String get ledgerApproveAgain => 'Jóváhagyás újra';

  @override
  String get ledgerApprovalClose => 'Bezárás';

  @override
  String get ledgerRejectedAfterSignature =>
      'Elutasítottál egy kérést a Ledgeren. Mielőtt újrapróbálod, nézd meg a tevékenységeidet.';

  @override
  String get ledgerDisconnectedAfterSignature =>
      'A Ledgered a jóváhagyás után lecsatlakozott. Mielőtt újrapróbálod, nézd meg a tevékenységeidet.';

  @override
  String get ledgerErrorCheckActivity =>
      'Valami hiba történt, miután a Ledgered jóváhagyta. Mielőtt újrapróbálod, nézd meg a tevékenységeidet.';

  @override
  String get ledgerErrorAppAuthDeclined =>
      'A folytatáshoz igazold, hogy te vagy.';

  @override
  String get ledgerErrorActionBlocked =>
      'Ez a művelet Ledger fiókokhoz még nem érhető el.';

  @override
  String get ledgerErrorGeoBlocked =>
      'A Befektetés korlátozott abban a régióban, ahol az internetkapcsolatod látszólag van. Ha nem ott vagy, ellenőrizd a VPN-beállításaidat.';

  @override
  String get ledgerErrorTradingDisabled =>
      'A Befektetés átmenetileg nem érhető el. Próbáld újra később.';

  @override
  String get ledgerErrorAccountUnsupported =>
      'Ezt az Előrejelzések fiókot a Kute még nem támogatja.';

  @override
  String get ledgerErrorDetailsChanged =>
      'Az adatok megváltoztak. Jóváhagyás előtt nézd át újra.';

  @override
  String get ledgerErrorNonceRejected =>
      'A kérés lejárt, mielőtt elfogadták volna. Hagyd jóvá újra az újrapróbáláshoz.';

  @override
  String get ledgerErrorVenueRejected =>
      'A kérést nem fogadták el. A fiókodban semmi sem változott.';

  @override
  String get ledgerPriceUnavailable => 'Az ár nem érhető el';

  @override
  String ledgerAvailableAmount(String amount) {
    return 'Elérhető: $amount';
  }

  @override
  String get ledgerSummaryAction => 'Művelet';

  @override
  String get ledgerSummaryAmount => 'Összeg';

  @override
  String get ledgerSummaryMarket => 'Piac';

  @override
  String get ledgerSummaryOutcome => 'Kimenetel';

  @override
  String get ledgerSummaryShares => 'Egységek';

  @override
  String get ledgerSummaryMinProceeds => 'Legalább ennyit kapsz';

  @override
  String get ledgerSummaryDestination => 'Cél';

  @override
  String get ledgerSummaryFrom => 'Innen';

  @override
  String get ledgerSummaryTo => 'Ide';

  @override
  String get ledgerSummarySide => 'Irány';

  @override
  String get ledgerSummarySize => 'Méret';

  @override
  String get ledgerSummaryLeverage => 'Tőkeáttétel';

  @override
  String get ledgerSummaryPriceType => 'Ár';

  @override
  String get ledgerSummaryLimitPrice => 'Legrosszabb ár';

  @override
  String get ledgerSummaryFeeRate => 'Díjmérték';

  @override
  String get ledgerSummaryBuilder => 'Díj kedvezményezettje';

  @override
  String get ledgerSellSlippageNote =>
      'Azonnal elad a legjobb elérhető áron, legfeljebb 5%-kal a jelenlegi vételi ár alatt.';

  @override
  String get ledgerSellTooSmall => 'Ez az összeg túl kicsi az eladáshoz.';

  @override
  String get ledgerSold => 'Eladva';

  @override
  String get ledgerClaimTitle => 'Nyeremény átvétele';

  @override
  String get ledgerClaimSubtitle => 'Minden átvételt a Ledgeren hagysz jóvá.';

  @override
  String get ledgerClaimOneAtATime =>
      'Az átvételeket piaconként egyenként hagyod jóvá.';

  @override
  String get ledgerClaimNotReady =>
      'Ez az eredmény még nem végleges. Próbáld újra később.';

  @override
  String get ledgerClaimRowSubmitted => 'Beküldve';

  @override
  String get ledgerClaimRowPending => 'Várakozik';

  @override
  String get ledgerClaimSubmitted =>
      'Átvétel beküldve. A pénz a hálózati megerősítés után érkezik.';

  @override
  String get ledgerWithdrawTitle => 'Kivétel Bitcoinba';

  @override
  String get ledgerWithdrawSubtitle =>
      'Az Előrejelzések készpénzedet a Ledger Bitcoin-fiókodba küldi.';

  @override
  String get ledgerWithdrawDestination => 'A Ledger Bitcoin-fiókod';

  @override
  String get ledgerWithdrawCta => 'Csatlakoztasd a Ledgert a kivételhez';

  @override
  String get ledgerWithdrawUnwrapFirst =>
      'Előbb tedd kivehetővé ezt a pénzt. Ez egy külön jóváhagyás a Ledgeren.';

  @override
  String get ledgerWithdrawUnwrapCta => 'Pénz kivehetővé tétele';

  @override
  String get ledgerWithdrawNotEnough =>
      'Ebben a fiókban nincs elég készpénz ehhez az összeghez.';

  @override
  String get ledgerUnwrapSummary => 'Pénz kivehetővé tétele';

  @override
  String get ledgerUnwrapDone => 'A pénz kivehető';

  @override
  String get ledgerTransferTitle => 'Pénz mozgatása';

  @override
  String get ledgerMoveCta => 'Csatlakoztasd a Ledgert a mozgatáshoz';

  @override
  String get ledgerTransferDone => 'Pénz áthelyezve';

  @override
  String get ledgerOpaqueActionsUnavailable =>
      'A Ledgerrel való befektetés még nem érhető el. A Ledgered az adatok helyett egy kódot mutatna, ezért ezt egyelőre kikapcsolva tartjuk.';

  @override
  String get depositToTrade => 'Befizetés a befektetéshez';

  @override
  String get depositToPredict => 'Befizetés az előrejelzéshez';

  @override
  String slipDepositIncoming(String amount) {
    return 'Befizetés úton · $amount';
  }

  @override
  String get slipDepositIncomingNote =>
      'A pénzed úton van. A gomb akkor lesz elérhető, amikor megérkezik.';

  @override
  String get slipOtherOrderPlacingNote =>
      'A másik megbízásod leadása még folyamatban van. Ezt akkor adhatod le, ha az elkészült.';

  @override
  String get betOtherPredictionPlacingNote =>
      'A másik előrejelzésed leadása még folyamatban van. Ezt akkor adhatod le, ha az elkészült.';

  @override
  String get slipDepositAddMore => 'Kiegészítés';

  @override
  String get slipDepositFailedNote =>
      'A befizetésed nem sikerült. Újra befizethetsz.';

  @override
  String get ledgerOrderStepsNote =>
      'A Ledgered legfeljebb három jóváhagyást kérhet: egy egyszeri díjjóváhagyást, a tőkeáttételt és a megbízást.';

  @override
  String get ledgerOrderMarketPrice => 'Piaci';

  @override
  String get ledgerOrderTooSmall =>
      'Ez az összeg a minimális megbízási méret alatt van.';

  @override
  String get ledgerOrderFilled => 'Teljesült';

  @override
  String get ledgerOrderPlaced => 'Megbízás leadva';

  @override
  String get ledgerOrderCancelled => 'Megbízás törölve';

  @override
  String get ledgerCancelOrderSummary => 'Megbízás törlése';

  @override
  String get ledgerCancelOrderCta => 'Csatlakoztasd a Ledgert a törléshez';

  @override
  String get ledgerVerifyAddressTitle => 'Ellenőrizd a címet a Ledgeren';

  @override
  String ledgerVerifyAddressSubtitle(String name) {
    return 'A bitcoinod erre a címre megy itt: $name. Csak akkor hagyd jóvá a Ledgeren, ha ugyanazt a címet mutatja.';
  }

  @override
  String get ledgerVerifyAddressLabel => 'Kézbesítési cím';

  @override
  String get ledgerVerifyAddressButton => 'Ellenőrzés a Ledgeren';

  @override
  String get ledgerVerifyAddressWaiting =>
      'Nézd meg a Ledgered. Csak akkor hagyd jóvá, ha a cím egyezik.';

  @override
  String get ledgerVerifyAddressMismatch =>
      'A Ledgeren látható cím nem egyezik. Semmit sem vásároltunk.';

  @override
  String get ledgerVerifyAddressUnavailable =>
      'Ez a Ledger fiók nem tudja megmutatni a címét. Semmit sem vásároltunk.';

  @override
  String get ledgerCashAppAddressNotVerified =>
      'A Cash Appos vásárláshoz erősítsd meg a címet a Ledgeren.';

  @override
  String get routeUnavailableNothingSent =>
      'Ez az átutalás most nem érhető el. Semmi sem lett elküldve.';

  @override
  String routeAmountTooSmall(String minimum) {
    return 'Ennél az átutalásnál a minimum $minimum.';
  }

  @override
  String routeAmountTooLarge(String maximum) {
    return 'Ennél az átutalásnál a maximum $maximum.';
  }

  @override
  String get routeAmountTooSmallGeneric =>
      'Ez az összeg az átutalás minimuma alatt van.';

  @override
  String get routeAmountTooLargeGeneric =>
      'Ez az összeg az átutalás maximuma felett van.';

  @override
  String get routeAmountLiquidity =>
      'Ez az összeg több, mint amennyit az útvonal most fogadni tud. Próbálj kisebb összeget.';

  @override
  String get settlementExpiredNothingSent =>
      'Ez az ár lejárt, mielőtt bármi elküldésre került volna. Semmi sem hagyta el a fiókodat.';

  @override
  String get settlementLedgerExpiredDuringApproval =>
      'Az ár lejárt, amíg a Ledgeren jóváhagytad. Semmi sem lett elküldve. Nézd meg az új árat, és hagyd jóvá újra.';

  @override
  String get settlementRegistering =>
      'Elküldve. Az átutalásod regisztrálása folyamatban.';

  @override
  String get settlementFundingUnknownBody =>
      'Nem tudtuk megerősíteni, hogy az átutalásod elindult-e. Ellenőrizzük, és nem küldjük el újra.';

  @override
  String get withdrawalStillSettlingBody =>
      'A kivételed elküldve, és még elszámolás alatt van. Követjük, és nem küldjük el újra.';

  @override
  String get withdrawalEarlierStillSettlingBody =>
      'Egy korábbi kivétel még elszámolás alatt van, ezért nem küldtünk újat. Próbáld újra, ha az befejeződött.';

  @override
  String get settlementBlockedPending =>
      'Egy korábbi átutalást ezen az útvonalon még ellenőrzünk. Próbáld újra, ha lezárult.';

  @override
  String get settlementQuoteChangedConfirmAgain =>
      'Az ár megváltozott, mielőtt bármi elküldésre került volna. Semmi sem hagyta el a fiókodat. A folytatáshoz erősítsd meg újra.';

  @override
  String get ledgerFundInvestingTitle => 'Bitcoin hozzáadása a Befektetéshez';

  @override
  String get ledgerFundInvestingSubtitle => 'A Ledgeredről';

  @override
  String ledgerFundExplainConfirmations(int count) {
    return 'A Ledgered $count megerősítést fog kérni: először a visszatérítési címet, aztán a Bitcoin-tranzakciót.';
  }

  @override
  String get ledgerFundExplainUnavailable =>
      'A pénz nem használható, amíg a Bitcoin-hálózat meg nem erősíti a tranzakciót. Ez egy órát vagy tovább is tarthat.';

  @override
  String get ledgerFundAmountLabel => 'Küldendő összeg';

  @override
  String get ledgerFundConnectCta => 'Csatlakoztasd a Ledgert a befektetéshez';

  @override
  String get ledgerFundApproveCta => 'Jóváhagyás a Ledgeren';

  @override
  String get ledgerFundStepConnect =>
      'Csatlakoztasd a Ledgert, és nyisd meg a Bitcoin appot';

  @override
  String get ledgerFundStepConfirmRefund =>
      'Ellenőrizd a visszatérítési címet a Ledgeren, és hagyd jóvá';

  @override
  String get ledgerFundStepQuote => 'Ár lekérése';

  @override
  String get ledgerFundStepPrepare => 'Tranzakció előkészítése';

  @override
  String get ledgerFundStepSign =>
      'Ellenőrizd az összeget és a címet a Ledgeren, és hagyd jóvá';

  @override
  String get ledgerFundStepBroadcast => 'Küldés a Bitcoin-hálózatra';

  @override
  String get ledgerFundReviewRefund => 'Visszatérítési cím';

  @override
  String get ledgerFundReviewExpires => 'Az ár érvényes még';

  @override
  String ledgerFundReviewSecondsLeft(int seconds) {
    return '$seconds mp';
  }

  @override
  String get ledgerFundReviewDeviceNote =>
      'Jóváhagyás előtt ellenőrizd, hogy a Ledgeren látható cím és összeg egyezik ezzel a képernyővel.';

  @override
  String get ledgerFundSentMessage => 'Bitcoin elküldve';

  @override
  String get ledgerFundSentDetail => 'Megerősítésekre vár.';

  @override
  String get ledgerFundInvalidAmount => 'Adj meg érvényes összeget.';

  @override
  String get ledgerFundGenericError =>
      'Valami hiba történt. Semmi sem lett elküldve. Próbáld újra.';

  @override
  String get ledgerFundQuoteFailed =>
      'Nem sikerült árat lekérni. Semmi sem lett elküldve. Próbáld újra.';

  @override
  String get ledgerFundBuildFailed =>
      'Nem sikerült előkészíteni ezt a tranzakciót. Semmi sem lett elküldve.';

  @override
  String get ledgerFundSignedTxMismatch =>
      'Az aláírt tranzakció nem egyezik azzal, amit áttekintettél. Semmi sem lett elküldve.';

  @override
  String get ledgerFundAddressMismatch =>
      'A Ledgeren látható cím nem egyezik ezzel a fiókkal. Semmi sem lett elküldve.';

  @override
  String get ledgerFundFingerprintMissing =>
      'Importáld újra ezt a Ledgert, mielőtt pénzt mozgatnál vele.';

  @override
  String get ledgerFundRouteUnavailable =>
      'Ez az átutalás most nem érhető el. Semmi sem lett elküldve.';

  @override
  String get ledgerFundOutcomeUnknown =>
      'Nem tudtuk megerősíteni, hogy ez elküldésre került-e. Mielőtt újrapróbálod, ellenőrizd a Ledger fiókodat.';

  @override
  String get ledgerWithdrawInvestingTitle => 'Kivétel a Ledger Bitcoinba';

  @override
  String get ledgerWithdrawNotAvailableYet =>
      'A Ledgeredre való kivétel még nem érhető el.';

  @override
  String get ledgerWithdrawAmountLabel => 'Kivenni kívánt összeg';

  @override
  String get ledgerWithdrawBalanceUnavailable =>
      'Nem sikerült betölteni az egyenlegedet.';

  @override
  String get ledgerWithdrawExceedsAvailable =>
      'Ez több, mint amennyi elérhető.';

  @override
  String get ledgerWithdrawConnectCta => 'Csatlakoztasd a Ledgert a kivételhez';

  @override
  String get ledgerWithdrawStepConfirmRecipient =>
      'Ellenőrizd a fogadó címet a Ledgeren, és hagyd jóvá';

  @override
  String get ledgerWithdrawStepSend => 'Hagyd jóvá az átutalást a Ledgeren';

  @override
  String get ledgerWithdrawReviewSend => 'Kiveszel';

  @override
  String get ledgerWithdrawReviewReceive => 'Nagyjából ennyit kapsz';

  @override
  String get ledgerWithdrawReviewTo => 'A Ledgeredre';

  @override
  String get ledgerWithdrawSentMessage => 'Kivétel elküldve';

  @override
  String get ledgerPmFundExplainerTitle =>
      'Bitcoin hozzáadása az Előrejelzésekhez';

  @override
  String get ledgerPmFundExplainerSubtitle =>
      'Mielőtt elkezded, így működik ez a Ledgereddel.';

  @override
  String ledgerPmFundApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jóváhagyás a Ledgeren',
      one: '1 jóváhagyás a Ledgeren',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmFundApprovalsBody =>
      'Először a bitcoin-tranzakciót hagyod jóvá. Miután megérkezett, még egyszer jóváhagyod, hogy a pénz elérhető legyen.';

  @override
  String get ledgerPmFundConfirmationsTitle =>
      'A bitcoinnak megerősítések kellenek';

  @override
  String get ledgerPmFundConfirmationsBody =>
      'A bitcoinod a hálózati megerősítés után érkezik meg. Ez általában 10 és 60 perc között tart.';

  @override
  String get ledgerPmFundUnavailableTitle => 'A pénz nem használható azonnal';

  @override
  String get ledgerPmFundUnavailableBody =>
      'Amíg nem teszed elérhetővé a Ledgeren, a pénz nem használható előrejelzésekre.';

  @override
  String get ledgerPmDeployConfirmLabel => 'Előrejelzések fiókom létrehozása';

  @override
  String get ledgerPmDeployConfirmBody =>
      'Ehhez a Ledgerhez még nincs Előrejelzések fiók. A Kute létrehoz egyet a Ledgeredhez kapcsolva. Nem kell hozzá jóváhagyás vagy díj.';

  @override
  String get ledgerPmDeployConfirmHint =>
      'A folytatáshoz jelöld be a fenti négyzetet.';

  @override
  String get ledgerPmExplainerContinue => 'Tovább';

  @override
  String get ledgerPmWithdrawExplainerTitle => 'Kivétel a Ledgeredre';

  @override
  String get ledgerPmWithdrawExplainerSubtitle =>
      'Az elérhető készpénzed bitcoinra váltódik, és egy olyan Ledger-címre kerül, amelyet az eszközön erősítesz meg.';

  @override
  String get ledgerPmWithdrawUnavailable =>
      'A Ledgeredre való kivétel még nem érhető el.';

  @override
  String get ledgerPmWithdrawPositionsTitle =>
      'A nyitott előrejelzések maradnak';

  @override
  String get ledgerPmWithdrawPositionsBody =>
      'Csak az elérhető készpénz vehető ki. Ha egy előrejelzést is bele akarsz venni, előbb add el vagy vedd át.';

  @override
  String ledgerPmWithdrawPositionsOpenBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count nyitott előrejelzésed van. Ezek nem vehetők ki. Előbb add el vagy vedd át őket.',
      one:
          '1 nyitott előrejelzésed van. Ez nem vehető ki. Előbb add el vagy vedd át.',
    );
    return '$_temp0';
  }

  @override
  String ledgerPmWithdrawApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jóváhagyás a Ledgeren',
      one: '1 jóváhagyás a Ledgeren',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmWithdrawApprovalsBody =>
      'Ha a készpénzed egy része előrejelzésekben van lekötve, először a felszabadítását hagyod jóvá. Utána az átutalást.';

  @override
  String get ledgerPmWithdrawOpaqueTitle => 'A Ledgered egy kódot mutat';

  @override
  String get ledgerPmWithdrawArrivalTitle => 'Megerősítések után érkezik';

  @override
  String get ledgerPmFundSentHeadline => 'Bitcoin elküldve';

  @override
  String get ledgerPmFundSentDetail => 'Megerősítésekre vár.';

  @override
  String get ledgerPmFundsAvailableHeadline => 'Átváltás beküldve';

  @override
  String get ledgerPmFundsAvailableDetail =>
      'A pénzed a hálózati megerősítés után lesz elérhető.';

  @override
  String get ledgerPmWithdrawSentHeadline => 'Kivétel elküldve';

  @override
  String get ledgerPmWithdrawSentDetail =>
      'Az Orchestra és a hálózat megerősítése után érkezik.';

  @override
  String get ledgerPmFundSheetConfirmations =>
      'A Ledgered most kétszer kér jóváhagyást: a visszatérítési címre, majd a bitcoin-tranzakcióra. Miután a bitcoin megérkezett, még egyszer jóváhagyod, hogy a pénz elérhető legyen.';

  @override
  String get ledgerPmFundSheetUnavailable =>
      'A pénz nem használható előrejelzésekre, amíg a bitcoin meg nem erősödik, és elérhetővé nem teszed.';

  @override
  String get ledgerPmFundSheetDeploy =>
      'Először az Előrejelzések fiókod jön létre. Nem kell hozzá jóváhagyás vagy díj.';

  @override
  String get ledgerPmFundConnectCta => 'Csatlakoztasd a Ledgert a folytatáshoz';

  @override
  String get ledgerPmFundStepPlan => 'Az Előrejelzések fiókod ellenőrzése';

  @override
  String get ledgerPmFundStepQuote =>
      'Ellenőrizd a visszatérítési címet a Ledgeren, és hagyd jóvá. Ezután lekérünk egy árat.';

  @override
  String get ledgerPmFundReviewAccount => 'Előrejelzések fiók';

  @override
  String get ledgerPmFundReviewNextStep =>
      'Miután a bitcoin megérkezett, egy újabb Ledger-jóváhagyással tedd elérhetővé a pénzt az Előrejelzésekben.';

  @override
  String get ledgerPmFundErrorAccountUnsupported =>
      'Ez az Előrejelzések fiók nem fogadhat pénzt a Ledgeredről. Semmi sem lett elküldve.';

  @override
  String get ledgerPmFundErrorDeployNotConfirmed =>
      'Előbb erősítsd meg az Előrejelzések fiókod létrehozását. Semmi sem lett elküldve.';

  @override
  String get ledgerPmFundErrorAccountPending =>
      'Az Előrejelzések fiókod még létrehozás alatt van. Próbáld újra egy perc múlva. Semmi sem lett elküldve.';

  @override
  String get ledgerPmFundErrorAddressNotOwned =>
      'Egy cím nem egyezett ezzel a Ledgerrel. Semmi sem lett elküldve.';

  @override
  String get ledgerPmFundErrorBalanceUnknown =>
      'Nem sikerült beolvasni az Előrejelzések fiókodat. Semmi sem lett elküldve. Próbáld újra.';

  @override
  String get ledgerPmMakeAvailableCta => 'Pénz elérhetővé tétele';

  @override
  String get ledgerPmMakeAvailableTitle => 'Pénz elérhetővé tétele';

  @override
  String get ledgerPmMakeAvailableSubtitle =>
      'A beérkezett pénz használata előrejelzésekhez';

  @override
  String get ledgerPmMakeAvailableTabNote =>
      'Beérkezett némi pénz, amely még nem használható előrejelzésekre.';

  @override
  String get ledgerPmMakeAvailableBody =>
      'A bitcoinod megérkezett az Előrejelzések fiókodba. Egy további lépés átváltja arra a készpénzre, amelyet az előrejelzések használnak.';

  @override
  String get ledgerPmMakeAvailableApproval =>
      'A Ledgered egyszer kér jóváhagyást. Egy kódot mutat, nem az adatokat, ezért előbb itt ellenőrizd az összeget.';

  @override
  String get ledgerPmMakeAvailableAmountLabel => 'Elérhetővé teendő összeg';

  @override
  String get ledgerPmMakeAvailableNothing =>
      'Nincs elérhetővé tételre váró beérkezett pénz.';

  @override
  String get ledgerPmMakeAvailablePending =>
      'Ezt az átváltást még ellenőrizzük. Nem kell újra jóváhagynod.';

  @override
  String get settlementOpenLedgerAccount => 'Ledger fiók megnyitása';

  @override
  String get routePausedBody =>
      'Ez a művelet egyelőre szünetel. Az egyenlegeidet és a függő átutalásaidat ez nem érinti.';

  @override
  String get stepUpBiometricUnavailable =>
      'A Face ID most nem érhető el. A folytatáshoz add meg a Kute PIN-kódodat.';

  @override
  String get stepUpBiometricUnavailableAndroid =>
      'Az ujjlenyomatod most nem érhető el. A folytatáshoz add meg a Kute PIN-kódodat.';

  @override
  String get stepUpBiometricChanged =>
      'A Face ID megváltozott ezen a telefonon. A folytatáshoz add meg a Kute PIN-kódodat.';

  @override
  String get stepUpDetailsChanged =>
      'Az összeg, az ár vagy a cél megváltozott a megerősítésed után. Ellenőrizd az adatokat, és erősítsd meg újra.';

  @override
  String get stepUpReviewAgain => 'Áttekintés újra';

  @override
  String stepUpReasonSend(String amount) {
    return '$amount küldésének megerősítése';
  }

  @override
  String stepUpReasonBet(String amount) {
    return '$amount előrejelzés megerősítése';
  }

  @override
  String get stepUpReasonSell => 'Pozíciód eladásának megerősítése';

  @override
  String stepUpReasonOrder(String market) {
    return '$market megbízásod megerősítése';
  }

  @override
  String stepUpReasonDeposit(String amount) {
    return '$amount befizetésének megerősítése';
  }

  @override
  String stepUpReasonWithdraw(String amount) {
    return '$amount kivételének megerősítése';
  }

  @override
  String get stepUpReasonRevealSeed => 'Helyreállítási kifejezés megjelenítése';

  @override
  String stepUpReasonSwitchWallet(String name) {
    return 'Váltás erre: $name';
  }

  @override
  String get stepUpReasonRemoveWallet => 'Tárca eltávolítása';

  @override
  String get stepUpReasonBiometrics => 'Biometrikus feloldás módosítása';

  @override
  String get removeWalletNotBackedUpTitle => 'Ez a tárca nincs elmentve';

  @override
  String get removeWalletNotBackedUpBody =>
      'Ha a 12 szó nélkül távolítod el, nem kaphatod vissza.';

  @override
  String get removeWalletBackUpFirst => 'Előbb mentés';

  @override
  String get removeWalletAnyway => 'Eltávolítás mégis';

  @override
  String get pendingIntentExpired =>
      'A sorba állított megbízásod lejárt. A leadásához erősítsd meg újra.';

  @override
  String stepUpReasonBuilderOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count portfólió-megbízásod megerősítése',
      one: 'Portfólió-megbízásod megerősítése',
    );
    return '$_temp0';
  }

  @override
  String get builderLegApprovalExpired =>
      'A jóváhagyásod lejárt. Add le újra ezt a megbízást.';

  @override
  String get stepUpApprovalExpired =>
      'A jóváhagyásod lejárt. A folytatáshoz erősítsd meg újra.';

  @override
  String get feeUiEstimatedFee => 'Becsült díj';

  @override
  String get feeUiYouReceiveAtLeast => 'Legalább ennyit kapsz';

  @override
  String get feeUiShownBeforeYouConfirm => 'Megerősítés előtt látod';

  @override
  String get feeUiIncludedInTheAmountYouReceive =>
      'Benne van a kapott összegben';

  @override
  String get feeUiEstimateExactFeesShownBeforeYouConfirm =>
      'Becslés. A pontos díjakat megerősítés előtt látod.';

  @override
  String get feeUiTakenFromTheAmountYouSend => 'A küldött összegből vonjuk le.';

  @override
  String feeUiKuteFeeWithRate(String rate) {
    return 'Kute díj ($rate)';
  }

  @override
  String feeUiFriendDiscountIncluded(String discount) {
    return 'Tartalmazza a(z) $discount baráti kedvezményedet.';
  }

  @override
  String get feeUiUnavailable => 'Nem érhető el';

  @override
  String get feeUiEnterAnAmount => 'Adj meg egy összeget';

  @override
  String get feeUiCalculating => 'Számítás…';

  @override
  String get feeUiUnavailableRetry => 'Nem érhető el · Újra';

  @override
  String get feeUiTotalUnavailable => 'Az összeg nem érhető el';

  @override
  String get feeUiExchangeFeeEstimate => 'Becsült váltási díj';

  @override
  String get feeUiKuteFee => 'Kute díj';

  @override
  String get feeUiPolymarketFee => 'Polymarket díj';

  @override
  String get feeUiEstimatedProceedsAfterFees => 'Becsült bevétel díjak után';

  @override
  String get feeUiConversionFeeEstimate => 'Becsült átváltási díj';

  @override
  String get feeUiBridgeWithdrawalFee => 'Híd kivételi díj';

  @override
  String get feeUiNetworkFee => 'Hálózati díj';

  @override
  String get feeUiBitcoinNetworkFee => 'Bitcoin hálózati díj';

  @override
  String get feeUiShownOnLedgerBeforeSigning =>
      'Aláírás előtt a Ledgeren látod';

  @override
  String get feeUiCoveredByRelayer => 'A továbbító fedezi';

  @override
  String get feeUiPaidFee => 'Fizetett díj';

  @override
  String get feeUiFeeRebate => 'Díj-visszatérítés';

  @override
  String get feeUiPaidTradingFee => 'Fizetett ügyleti díj';

  @override
  String get feeUiNotReportedInActivity => 'Nem szerepel a tevékenységben';

  @override
  String get feeUiProviderQuote => 'Szolgáltatói ajánlat';

  @override
  String get feeUiEntryHistoryUnavailable =>
      'A belépési előzmények nem érhetők el';

  @override
  String get feeUiEntryCapitalUnavailable => 'A belépési tőke nem érhető el';

  @override
  String get feeUiAvailableAfterSelling => 'Eladás után érhető el';

  @override
  String get feeUiVsHoldingBitcoin => 'a Bitcoin tartásához képest';

  @override
  String get feeUiPositionVsHoldingBitcoin =>
      'Pozíció a Bitcoin tartásához képest';

  @override
  String get feeUiEstimatedDailyBitcoinPricesBeforeFees =>
      'Becslés · napi Bitcoin-árak · díjak előtt';

  @override
  String get feeUiCurrentPositionDailyEntryBitcoinPricesBeforeFees =>
      'Jelenlegi pozíció · napi belépési Bitcoin-árak · díjak előtt';

  @override
  String get feeUiAheadOfHoldingBitcoin =>
      'Jobban áll, mint a Bitcoin tartása.';

  @override
  String get feeUiBehindHoldingBitcoin =>
      'Rosszabbul áll, mint a Bitcoin tartása.';

  @override
  String get feeUiIncludedInTheConversionNetworkFeesAndExchangeRateSpreadMayAlsoApply =>
      'Benne van az átváltásban. Hálózati díjak és árfolyamrés is felmerülhetnek.';

  @override
  String get feeUiIfFilledAsATakerMakerFeesMayBeLower =>
      'Ha takerként teljesül. A maker díjak alacsonyabbak lehetnek.';

  @override
  String get feeUiFinalFeeDependsOnTheFillPrice =>
      'A végső díj a teljesülési ártól függ.';

  @override
  String get feeUiOnFilledTradeValueFinalFeesMayVaryRebatesAreNotDeducted =>
      'A teljesült ügyleti értékre. A végső díjak eltérhetnek; a visszatérítéseket nem vonjuk le.';

  @override
  String get feeUiVenueFeeVariesByMarketKuteFeeShownBelow =>
      'A platform díja piaconként változik. A Kute díja lent látható.';

  @override
  String get feeUiIncludesAnyKuteBuilderFee =>
      'Tartalmazza az esetleges Kute builder díjat.';

  @override
  String get feeUiTransferFee => 'Átutalási díj';

  @override
  String get feeUiNotQuotedByVenue => 'A platform nem adott meg árat';

  @override
  String get coinLabelHint => 'Adj neki nevet';

  @override
  String get coinBlockHeight => 'Blokkmagasság';

  @override
  String get coinsEmptyHint =>
      'Az érmék akkor jelennek meg itt, ha a tárca szinkronizált.';

  @override
  String get coinLabelsLocal =>
      'A címkék ezen az eszközön maradnak. A helyreállítási kifejezés nem állítja vissza őket.';

  @override
  String get coinLabelInheritedHint =>
      'Hagyd üresen a tranzakció címkéjének használatához.';

  @override
  String get coinLabelSaveFailed =>
      'Nem sikerült menteni a címkét. Próbáld újra.';

  @override
  String get coinAddTransactionLabel => 'Tranzakció címkézése';

  @override
  String get coinTransactionLabel => 'Tranzakció címkéje';

  @override
  String get coinDetails => 'Érme részletei';

  @override
  String get coinAddLabel => 'Érme címkézése';

  @override
  String get coinLabel => 'Érme címkéje';

  @override
  String get coinOutput => 'Kimenet';

  @override
  String get coinSelection => 'Érmeválasztás';

  @override
  String get coinSelectionAutomatic => 'Automatikus';

  @override
  String get coinSelectionHelp =>
      'Válaszd ki az elköltendő érméket. Automatikus kiválasztáshoz hagyd mindet kijelöletlenül.';

  @override
  String get coinSelectionInsufficient =>
      'A kiválasztott érméknek fedezniük kell a fizetést és a hálózati díjat.';

  @override
  String get feeUiAddFundsToContinue => 'A folytatáshoz tölts fel pénzt';

  @override
  String get feeUiPriceUnavailable => 'Az ár nem érhető el';

  @override
  String get feeUiEstimateUnavailable => 'A becslés nem érhető el';

  @override
  String get feeUiVariesByMarket => 'Piaconként változik';

  @override
  String get feeUiAvailableAfterAccountSetup =>
      'A fiók beállítása után érhető el';

  @override
  String get feeUiChooseALargerAmount => 'Válassz nagyobb összeget';

  @override
  String get feeUiShownInCashApp => 'A Cash Appban látható';

  @override
  String get feeUiInsufficientBalance => 'Nincs elég egyenleg';

  @override
  String get feeUiUpdatingBalance => 'Egyenleg frissítése';

  @override
  String get feeUiBalanceUnavailable => 'Az egyenleg nem érhető el';

  @override
  String get walletImportedConfirmation => 'Tárca importálva';

  @override
  String get errorCopyGeneric => 'Valami hiba történt. Próbáld újra.';

  @override
  String get errorCopyOffline =>
      'Úgy tűnik, offline vagy. Ellenőrizd a kapcsolatot, és próbáld újra.';

  @override
  String get errorCopyTimeout => 'Ez túl sokáig tartott. Próbáld újra.';

  @override
  String get errorCopyLocked => 'Előbb oldd fel a Kute-ot, majd próbáld újra.';

  @override
  String get errorCopyBusy =>
      'A tárcád még szinkronizál. Próbáld újra egy kicsit később.';

  @override
  String get errorCopyInsufficientFunds =>
      'Nincs elég pénz az összegre és a hálózati díjra.';

  @override
  String get errorCopyInvalidInput =>
      'Ellenőrizd, amit megadtál, és próbáld újra.';

  @override
  String get sendAmountUnitTitle => 'Összeg ebben';

  @override
  String get sendAmountUnitSubtitle =>
      'Válaszd ki, milyen egységben adod meg az összeget.';

  @override
  String get sendUnitSats => 'Bitcoin, satsban';

  @override
  String get sendUnitBtc => 'Bitcoin';

  @override
  String get currencyNameUsd => 'Amerikai dollár';

  @override
  String get currencyNameEur => 'Euró';

  @override
  String get currencyNameBrl => 'Brazil reál';

  @override
  String get currencyNameGbp => 'Brit font';

  @override
  String get currencyNameChf => 'Svájci frank';

  @override
  String get chartToolTrendLine => 'Trendvonal';

  @override
  String get chartToolLevel => 'Vízszintes szint';

  @override
  String get chartToolRay => 'Sugár';

  @override
  String get chartToolRectangle => 'Téglalap';

  @override
  String get chartToolFibonacci => 'Fibonacci-visszarendeződés';

  @override
  String get chartToolText => 'Szöveges jegyzet';

  @override
  String get chartToolHorizontalRay => 'Vízszintes sugár';

  @override
  String get chartToolVerticalLine => 'Függőleges vonal';

  @override
  String get chartToolExtendedLine => 'Meghosszabbított vonal';

  @override
  String get chartToolParallelChannel => 'Párhuzamos csatorna';

  @override
  String get chartToolLongPosition => 'Long pozíció';

  @override
  String get chartToolShortPosition => 'Short pozíció';

  @override
  String get chartToolPriceRange => 'Ártartomány';

  @override
  String get chartToolDateRange => 'Időtartomány';

  @override
  String get chartToolDateAndPriceRange => 'Idő- és ártartomány';

  @override
  String get chartToolsButton => 'Eszközök';

  @override
  String get chartStyleTitle => 'Diagramstílus';

  @override
  String get hlAdvancedChart => 'Speciális diagram';

  @override
  String get optionAdvancedChartSub => 'Rajzok és indikátorok';

  @override
  String get optionAboutMarketSub => 'Statisztika és megbízási könyv';

  @override
  String get optionAddMarginSub => 'Távolabb a likvidációtól';

  @override
  String get optionPositionDetailsSub => 'Méret, belépés és finanszírozás';

  @override
  String optionEndsOn(String date) {
    return 'Vége: $date';
  }

  @override
  String optionEndedOn(String date) {
    return 'Véget ért: $date';
  }

  @override
  String get optionHowItResolves => 'Hogyan értékelik ki';

  @override
  String get optionViewMarketSub => 'Diagram és esélyek';

  @override
  String get optionPredictionDetailsSub => 'Egységek és fizetett ár';

  @override
  String get optionProtectSellSub => 'Add el a saját áradon';

  @override
  String get chartStyleCandles => 'Gyertyák';

  @override
  String get chartStyleHollow => 'Üreges gyertyák';

  @override
  String get chartStyleBars => 'Oszlopok';

  @override
  String get chartStyleHeikinAshi => 'Heikin Ashi';

  @override
  String get chartStyleLine => 'Vonal';

  @override
  String get chartStyleArea => 'Terület';

  @override
  String get chartStyleBaseline => 'Alapvonal';

  @override
  String get chartToolGroupLines => 'Vonalak';

  @override
  String get chartToolGroupShapes => 'Alakzatok';

  @override
  String get chartToolGroupPositions => 'Pozíciók';

  @override
  String get chartToolGroupMeasure => 'Mérés';

  @override
  String get chartToolGroupNotes => 'Jegyzetek';

  @override
  String chartHintTapToPlace(String tool) {
    return 'Koppints a diagramra az elhelyezéshez: $tool';
  }

  @override
  String chartHintDragToPlace(String tool) {
    return 'Húzd az ujjad a diagramon a rajzoláshoz: $tool';
  }

  @override
  String get chartHintAdjust =>
      'Fogópont húzásával igazíthatod, a vonal húzásával mozgathatod.';

  @override
  String get chartHintPickTool =>
      'Válassz egy eszközt, vagy koppints egy rajzra a szerkesztéshez.';

  @override
  String get chartMoveOrderTitle => 'Megbízás áthelyezése';

  @override
  String get chartMoveOrderCta => 'Megbízás áthelyezése';

  @override
  String chartOrderMoved(String price) {
    return 'Megbízás áthelyezve ide: $price';
  }

  @override
  String get chartOrderMoveFailed =>
      'A megbízást nem sikerült áthelyezni. Ott maradt, ahol volt.';

  @override
  String get chartUndo => 'Visszavonás';

  @override
  String get chartRedo => 'Mégis';

  @override
  String get chartDelete => 'Rajz törlése';

  @override
  String get chartMagnet => 'Igazítás a gyertyaárakhoz';

  @override
  String get chartNoteHint => 'Adj jegyzetet ehhez a diagramhoz';

  @override
  String get chartEditNote => 'Jegyzet szerkesztése';

  @override
  String get chartNeutralColor => 'Semleges szín';

  @override
  String get chartUpColor => 'Zöld';

  @override
  String get chartDownColor => 'Piros';

  @override
  String get chartHighlightColor => 'Borostyán';

  @override
  String get chartVolume => 'Forgalom';

  @override
  String get chartLogScale => 'Logaritmikus skála';

  @override
  String get chartVwapWindow => 'VWAP a megjelenített gyertyákon';

  @override
  String get chartIndicators => 'Indikátorok';

  @override
  String get chartInterval => 'Időköz';

  @override
  String get chartIntervalMinute => '1 perc';

  @override
  String get chartIntervalMinuteHint => 'Élő mozgások';

  @override
  String get chartIntervalFiveMinutes => '5 perc';

  @override
  String get chartIntervalFiveMinutesHint => 'A mai kilengések';

  @override
  String get chartIntervalFifteenMinutes => '15 perc';

  @override
  String get chartIntervalFifteenMinutesHint => 'Az elmúlt nap';

  @override
  String get chartIntervalHour => '1 óra';

  @override
  String get chartIntervalHourHint => 'Az elmúlt néhány nap';

  @override
  String get chartIntervalFourHours => '4 óra';

  @override
  String get chartIntervalFourHoursHint => 'Az elmúlt hetek';

  @override
  String get chartIntervalDay => '1 nap';

  @override
  String get chartIntervalDayHint => 'Az elmúlt hónapok';

  @override
  String get chartIntervalWeek => '1 hét';

  @override
  String get chartIntervalWeekHint => 'Hosszú távon';

  @override
  String get chartSelectTool => 'Rajzok kijelölése és szerkesztése';

  @override
  String get chartStopDrawing => 'Rajzolás befejezése';

  @override
  String get chartRemoveAllTitle => 'Összes rajz eltávolítása';

  @override
  String get chartRemoveAllBody =>
      'A diagram összes rajza törlődik. A Visszavonás visszahozza őket, amíg a diagram nyitva van.';

  @override
  String get chartRemoveAllCta => 'Összes eltávolítása';

  @override
  String get portfolioPerformanceUnavailable => 'A teljesítmény nem érhető el';

  @override
  String get portfolioStatRealized => 'Realizált nyereség';

  @override
  String get portfolioStatAmountPredicted => 'Előrejelzések összege';

  @override
  String get portfolioStatCount => 'Előrejelzések';

  @override
  String portfolioPredictionEntry(String shares, String price) {
    return '$shares egység $price áron';
  }

  @override
  String get ledgerBetReviewTitle => 'Előrejelzés áttekintése';

  @override
  String get ledgerBetMaxSpend => 'Maximális ráfordítás';

  @override
  String get ledgerBetMinShares => 'Minimális egységek díjak előtt';

  @override
  String get ledgerBetWorstPrice => 'Maximális ár';

  @override
  String get ledgerBetVerifyCash =>
      'Csatlakoztasd a Ledgert az Előrejelzések egyenleged és nyitott megbízásaid ellenőrzéséhez.';

  @override
  String get ledgerBetCashUnavailable =>
      'Az Előrejelzések egyenlegedet és nyitott megbízásaidat nem sikerült ellenőrizni. Próbáld újra.';

  @override
  String get ledgerBetInsufficientCash =>
      'Ez az előrejelzés meghaladja az elérhető készpénzedet. Előbb fizess be, vagy tedd elérhetővé a beérkezett pénzt.';

  @override
  String get ledgerBetPending =>
      'Egy korábbi előrejelzést még megerősítünk. Újabb leadása előtt ellenőrizd az állapotát.';

  @override
  String get ledgerBetSubmitted => 'Előrejelzés beküldve';

  @override
  String get ledgerBetDetailsChanged =>
      'A piac vagy a fiók adatai megváltoztak. Nézd át újra az előrejelzést.';

  @override
  String get ledgerBetUnavailable =>
      'Ez a Ledger fiók még nem adhat le előrejelzéseket.';

  @override
  String get ledgerBetCheckStatus => 'Előrejelzés állapotának ellenőrzése';

  @override
  String get chartPriceDelayed => 'Késleltetett ár';

  @override
  String get chartMaxLeverage => 'Maximális tőkeáttétel';

  @override
  String get chartInstrument => 'Instrumentum';

  @override
  String get chartYourInvestment => 'A befektetésed';

  @override
  String get chartBoughtAt => 'Vételi ár';

  @override
  String get chartSoldAt => 'Eladási ár';

  @override
  String get chartManage => 'Kezelés';

  @override
  String get chartPositionSize => 'Pozícióméret';

  @override
  String get chartLeverage => 'Tőkeáttétel';

  @override
  String get chartLiquidationPrice => 'Likvidációs ár';

  @override
  String get chartYouHold => 'Birtokodban';

  @override
  String polyPosIfReaches(String side) {
    return 'Ha $side eléri';
  }

  @override
  String get polyPosWorthNow => 'Érték most';

  @override
  String get polyPosWorthThen => 'Érték akkor';

  @override
  String get polyPosNow => 'Most';

  @override
  String polyPosIfWins(String side) {
    return 'Ha $side nyer';
  }

  @override
  String polyPosSetSellAt(String percent) {
    return 'Eladás beállítása $percent%-on';
  }

  @override
  String polyPosSinceBoughtAt(String price) {
    return 'a vétel óta, $price áron';
  }

  @override
  String get polyPosDragHint => 'Húzd a mutatót, és lásd, mennyit érne';

  @override
  String polyPosChangeSince(String percent, String price) {
    return '$percent $price óta';
  }

  @override
  String polyPosYourAvg(String price) {
    return 'Átlagod $price';
  }

  @override
  String get chartNoData => 'Nincs diagramadat';

  @override
  String get ledgerBetPrepared =>
      'Költés engedélyezve. A folytatáshoz nézd át az előrejelzésedet.';

  @override
  String get moveAddPredictions => 'Hozzáadás az Előrejelzésekhez';

  @override
  String get moveAddInvesting => 'Hozzáadás a Befektetéshez';

  @override
  String get moveWithdrawPredictions => 'Kivétel az Előrejelzésekből';

  @override
  String get moveWithdrawInvesting => 'Kivétel a Befektetésből';

  @override
  String get moveBuyBitcoin => 'Bitcoin vétele';

  @override
  String get dollarDeposit => 'Befizetés Dollárba';

  @override
  String get dollarWithdrawal => 'Dollár kivétel';

  @override
  String get moveSellBitcoin => 'Bitcoin eladása';

  @override
  String get moveTransfer => 'Pénz mozgatása';

  @override
  String get moveVerb => 'Áthelyezés';

  @override
  String get moveToBitcoin => 'Áthelyezés Bitcoinba';

  @override
  String get moveAdd => 'Hozzáadás';

  @override
  String get moveWithdraw => 'Kivétel';

  @override
  String get moveBuy => 'Vétel';

  @override
  String get moveSell => 'Eladás';

  @override
  String get moveFailure =>
      'A mozgatást nem sikerült befejezni. Mielőtt újrapróbálod, ellenőrizd az állapotát.';

  @override
  String get moveInvestingBalance => 'A Befektetés egyenleged';

  @override
  String moveAmountArrived(String amount) {
    return '$amount megérkezett a Költési fiókodba';
  }

  @override
  String moveAmountSentWallet(String amount, String name) {
    return '$amount elküldve ide: $name. Megerősítésre vár.';
  }

  @override
  String recoveryCandidateBalance(String amount, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tranzakció',
      one: '1 tranzakció',
    );
    return '$amount · $_temp0';
  }

  @override
  String get ledgerBetEnableSpending => 'Előrejelzési költés engedélyezése';

  @override
  String get ledgerSummaryContracts => 'Engedélyezett szerződések';

  @override
  String get ledgerPmEnableShareTrading =>
      'Eladás és nyeremény-felvétel engedélyezése';

  @override
  String get feeBitcoinNetwork => 'Bitcoin-hálózat';

  @override
  String get feeLightningNetwork => 'Lightning fizetés';

  @override
  String get feePredictions => 'Előrejelzési ügyletek';

  @override
  String get feeConversion => 'Pénznemváltás';

  @override
  String get feeApp => 'App díj';

  @override
  String get feeNoHistory => 'Ebben az időszakban nincs díj';

  @override
  String get feeTotalPaid => 'Összes díj';

  @override
  String feeShareOfTotal(String share) {
    return 'Az összes $share%-a';
  }

  @override
  String feeTransactionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tranzakció',
      one: '1 tranzakció',
    );
    return '$_temp0';
  }

  @override
  String chartLastMinutes(int count) {
    return 'Utolsó $count perc';
  }

  @override
  String get investingMinimumOrderUnknown =>
      'A minimális megbízási méret alatt.';

  @override
  String investingMinimumOrder(String amount) {
    return 'A minimum $amount.';
  }

  @override
  String investingMinimumScaleOrder(String amount) {
    return 'Minden megbízásnak legalább $amount értékűnek kell lennie.';
  }

  @override
  String investingFundingFromBalance(String amount) {
    return '$amount a Befektetés egyenlegedből kerül levonásra.';
  }

  @override
  String get investingThinMarket =>
      'Ez a piac most gyenge likviditású. A mutatottnál rosszabb árat kaphatsz.';

  @override
  String get investingFeeApprovalFailed =>
      'A díj jóváhagyása nem fejeződött be. Próbáld újra.';

  @override
  String get investingFeeSettingsUnavailable =>
      'A Befektetés díjbeállításait nem sikerült ellenőrizni. Próbáld újra.';

  @override
  String get investingViewOrders => 'Megbízások megtekintése';

  @override
  String get investingViewPositions => 'Pozíciók megtekintése';

  @override
  String get investingBought => 'Megvéve';

  @override
  String get investingSold => 'Eladva';

  @override
  String get investingBalanceUpdating => 'Az egyenleged hamarosan frissül.';

  @override
  String get investingNoFillConfirmed => 'Nincs megerősített teljesülés';

  @override
  String get investingPartiallyClosed => 'Részben lezárva';

  @override
  String get investingPositionClosed => 'Pozíció lezárva';

  @override
  String get investingAmountClosed => 'Lezárt mennyiség';

  @override
  String get investingExitPrice => 'Kilépési ár';

  @override
  String get investingProfitBeforeCosts =>
      'Nyereség / veszteség (díjak és finanszírozás előtt)';

  @override
  String get investingStillOpen => 'Még nyitva';

  @override
  String get investingOrderAccepted => 'Megbízás leadva';

  @override
  String get investingCloseOrderAccepted => 'Zárási megbízás leadva';

  @override
  String get investingOrderPendingFill =>
      'A megbízásodat elfogadták. Idővel teljesülhet. A Befektetésben áttekintheted vagy törölheted.';

  @override
  String get investingCurrentPrice => 'Jelenlegi ár';

  @override
  String get investingInsufficientBalance =>
      'Nincs elég egyenleg ehhez az ügylethez.';

  @override
  String get investingTradeRejected =>
      'A tőzsde elutasította ezt a kérést. Mielőtt újrapróbálod, nézd át a megbízásaidat.';

  @override
  String get investingSubmissionUnknown =>
      'A tőzsde még nem erősítette meg az eredményt. Mielőtt újrapróbálod, ellenőrizd a megbízásaidat és az egyenlegedet.';

  @override
  String get betConfirmingWithVenue => 'Megerősítés a Polymarkettel…';

  @override
  String get investingConfirmingWithExchange => 'Megerősítés a tőzsdével…';

  @override
  String get investingOrderNotPlaced =>
      'Ez a megbízás nem teljesült. Semmi sem lett leadva.';

  @override
  String get investingApprovalExpired =>
      'A jóváhagyás lejárt. Nézd át az ügyletet, és hagyd jóvá újra.';

  @override
  String investingLeverageCapped(int max) {
    return 'A Kute a régiódban ${max}x-re korlátozza a tőkeáttételt.';
  }

  @override
  String get investingMarginMode => 'Fedezeti mód';

  @override
  String get investingCrossMargin => 'Közös egyenleg';

  @override
  String get investingIsolatedMargin => 'Külön egyenleg';

  @override
  String get investingReturnOnInvestment => 'Befektetés megtérülése';

  @override
  String get investingCollateral => 'Fedezet';

  @override
  String get investingFundingPaid => 'Fizetett finanszírozás';

  @override
  String get investingFundingReceived => 'Kapott finanszírozás';

  @override
  String get investingDepositsUnavailable =>
      'A Befektetés befizetések átmenetileg nem érhetők el';

  @override
  String get investingWithdrawalsUnavailable =>
      'A Befektetés kivételek átmenetileg nem érhetők el';

  @override
  String get betReceiptCost => 'Költség';

  @override
  String get betReceiptPayout => 'Kifizetés, ha nyersz';

  @override
  String get betReceiptUpdating => 'A végső összegek frissülnek.';

  @override
  String get betViewPrediction => 'Előrejelzés megtekintése';

  @override
  String get betSaleProceeds => 'Bevétel díjak előtt';

  @override
  String get betSaleReturn => 'Becsült nyereség / veszteség díjak előtt';

  @override
  String get betAddFundsToPredict => 'Tölts fel pénzt az előrejelzéshez';

  @override
  String get betMarketNotReady =>
      'Ez a piac még nem nyílt meg. Próbáld újra egy kicsit később.';

  @override
  String get betSaleNoBuyers =>
      'Erre a kimenetelre most senki sem vásárol. Várhatsz, vagy megtarthatod az egységeidet.';

  @override
  String get betSaleTooThin =>
      'Ezen az áron nincs elég vevő. Próbálj kisebb összeget, vagy várj.';

  @override
  String get betSaleBalanceChanged =>
      'Az elérhető egységeid megváltoztak. Frissítsd a pozíciódat, és nézd át újra.';

  @override
  String get betMarketEndedReview =>
      'Ez a piac véget ért. Frissítsd a pozíciódat az elérhető műveletek megtekintéséhez.';

  @override
  String get betApprovalRefresh =>
      'A jóváhagyásodat nem sikerült ellenőrizni. Nézd át újra a műveletet.';

  @override
  String get betActionNotCompleted =>
      'Ez a művelet nem fejeződött be. Mielőtt újrapróbálod, ellenőrizd az egyenlegedet és a tevékenységeidet.';

  @override
  String get investingPerps => 'Perps';

  @override
  String get investingCrypto => 'Kripto';

  @override
  String get investingSpot => 'Spot';

  @override
  String get investingStocks => 'Részvények';

  @override
  String get investingCommodities => 'Árucikkek';

  @override
  String get investingIndices => 'Indexek';

  @override
  String get investingPrelaunch => 'Indulás előtt';

  @override
  String get investingHip3 => 'HIP-3';

  @override
  String get investingKindOwn => 'Spot';

  @override
  String get investingLowLiquidity => 'Alacsony likviditás';

  @override
  String get investingStats => 'Statisztika';

  @override
  String investingAboutMarket(String name) {
    return 'A(z) $name piacról';
  }

  @override
  String get investingKindLeveraged => 'Perp';

  @override
  String investingSlipHoldingCost(String amount) {
    return 'A jelenlegi rátán ennek tartása naponta kb. $amount költséggel jár.';
  }

  @override
  String investingSlipHoldingPaid(String amount) {
    return 'A jelenlegi rátán ez a pozíció naponta kb. $amount összeget kap, de ez költséggé is fordulhat.';
  }

  @override
  String get investingCancelled => 'Megbízás törölve';

  @override
  String get investingAllCancelled => 'Megbízások törölve';

  @override
  String get investingRecurringStopped => 'Megbízás leállítva';

  @override
  String get investingCancelUnconfirmed =>
      'A törlés nincs megerősítve. Mielőtt újrapróbálod, ellenőrizd a nyitott megbízásaidat.';

  @override
  String get investingOrderType => 'Megbízás típusa';

  @override
  String get investingReference => 'Megbízás azonosítója';

  @override
  String get investingCloseRemainderNote =>
      'Az egyenleged hamarosan frissül. Nézd meg a nyitott megbízásokat, maradt-e zárási megbízás.';

  @override
  String get betSalePending => 'Az eladás állapota függőben';

  @override
  String get betSalePendingDetail =>
      'Még nincs megerősített teljesülés. Mielőtt újrapróbálod, ellenőrizd a pozícióidat és a nyitott megbízásaidat.';

  @override
  String get betClaimUpdating =>
      'Átvétel megerősítve. A jóváírt összeg frissül.';

  @override
  String get betClaimAdded => 'Hozzáadva az Előrejelzések egyenlegedhez.';

  @override
  String get investingCancellationIncomplete =>
      'Néhány megbízást nem sikerült azonosítani. Semmi sem lett törölve. Frissítsd a megbízásaidat, és próbáld újra.';

  @override
  String get investingOrderCount => 'Megbízások';

  @override
  String get investingCancellationDetails =>
      'A már teljesült összegek a fiókodban maradnak.';

  @override
  String get betPreviousOrderChecked =>
      'Az előző megbízás ellenőrizve. A folytatás előtt nézd át a megbízásaidat és az egyenlegedet.';

  @override
  String get walletPortfolioAction => 'Portfólió';

  @override
  String get seeFullPortfolioAndActivity => 'Teljes portfólió és tevékenység';

  @override
  String get walletActionsWalletChanged =>
      'A tárca megváltozott. A folytatáshoz nyisd meg újra a műveletek menüt.';

  @override
  String get ledgerBuilderReviewEach =>
      'Minden előrejelzést nézz át a Ledgeren. Beállítás vagy bizonytalan beküldés esetén a portfólió szünetel.';

  @override
  String get ledgerBuilderCashUnknown =>
      'Csatlakoztasd a Ledgert az elérhető pénz ellenőrzéséhez.';

  @override
  String get builderRunPaused =>
      'Portfólió szüneteltetve. A folytatás előtt nézd át a fenti állapotot.';

  @override
  String get builderRunReviewRemaining => 'Hátralévő előrejelzések áttekintése';

  @override
  String get builderRunSummary => 'Portfólió-beküldések';

  @override
  String get builderOrderStatusPending =>
      'A megbízás állapota függőben. A folytatás előtt ellenőrizd az állapotát.';

  @override
  String get investingTwapPending =>
      'Lehet, hogy az előző időzített megbízásod már fut. Amíg az állapota nem ismert, új időzített megbízás nem adható le. A folytatás előtt ellenőrizd a Hyperliquid fiókodat.';

  @override
  String get investingTwapPreviouslyAccepted =>
      'Az előző időzített megbízást elfogadták. Új megbízás nem lett elküldve. Mielőtt újat adsz le, nézd át a fiókodat.';

  @override
  String get investingTwapPreviouslyRejected =>
      'Az előző időzített megbízást nem fogadták el. Új megbízás nem lett elküldve. Mielőtt újrapróbálod, nézd át a megbízást.';

  @override
  String get investingTwapPreviouslyExpired =>
      'Az előző időzített megbízás időablaka véget ért, és az eredménye nem lett megerősítve. Új megbízás nem lett elküldve. Mielőtt újat adsz le, ellenőrizd a teljesüléseket a Hyperliquid fiókodban.';

  @override
  String get investingTotal => 'Befektetés összesen';

  @override
  String get predictionsTotal => 'Előrejelzések összesen';

  @override
  String investingInOpenOrders(String amount) {
    return '$amount nyitott megbízásokban';
  }

  @override
  String get portfolioTabOpen => 'Nyitott';

  @override
  String get portfolioTabOrders => 'Megbízások';

  @override
  String get portfolioTabStatistics => 'Statisztika';

  @override
  String get portfolioBalanceDollars => 'Dollár';

  @override
  String get portfolioRebalance => 'Újraegyensúlyozás';

  @override
  String get portfolioRebalanceMoving => 'Áthelyezés USDB-be…';

  @override
  String get portfolioRebalanceMovingMinutes =>
      'Áthelyezés USDB-be… néhány percet vesz igénybe';

  @override
  String get portfolioRebalanceHeldOrders =>
      'Nyitott megbízások tartják vissza';

  @override
  String get portfolioRebalanceHeldMargin =>
      'Fedezetként megtartva a nyitott pozíciókhoz';

  @override
  String get portfolioRebalanceBelowMinimum => 'Az áthelyezési minimum alatt';

  @override
  String get portfolioRebalanceNotNow =>
      'Most nem sikerült. Koppints az Újraegyensúlyozás gombra az újrapróbáláshoz.';

  @override
  String get sendMoreThanAvailable => 'Ez több, mint amennyi elérhető.';

  @override
  String get receiveRequestAmount => 'Összeg kérése';

  @override
  String get sendRecentRecipients => 'Legutóbbiak';

  @override
  String get sendClipboardAddressFound =>
      'Címet találtunk a vágólapon. Használod?';

  @override
  String get useIt => 'Használom';

  @override
  String get sendFailedTitle => 'A fizetés nem lett elküldve';

  @override
  String get scannerCameraAccessOff =>
      'A kamerahozzáférés ki van kapcsolva. Engedélyezd a Beállításokban.';

  @override
  String get openSettings => 'Beállítások megnyitása';

  @override
  String get sendChooseAccountFirst =>
      'Küldés előtt válassz egy elérhető fiókot.';

  @override
  String get sendWaitForFee =>
      'Várd meg a hálózati díjat, majd nézd át a fizetést.';

  @override
  String get sendFeeEstimateFailed =>
      'Nem sikerült megbecsülni a hálózati díjat.';

  @override
  String get lightningInvoiceMemo => 'Fizetés egy Kute-felhasználónak';

  @override
  String get sendEstimatedNetworkFee => 'Becsült hálózati díj';

  @override
  String get searchInvestmentsHint => 'Keresés a befektetésekben';

  @override
  String get searchPredictionsHint => 'Keresés az előrejelzésekben';

  @override
  String get assetDollars => 'Dollár';

  @override
  String get moveSourceDollarsSubtitle => 'Fizess a Dollár egyenlegeddel';

  @override
  String hwSignKeepDeviceNearby(String device) {
    return 'Tartsd a(z) $device eszközt a közelben és feloldva.';
  }

  @override
  String get hwSignUnlockJadeTitle => 'Oldd fel a Jade-et';

  @override
  String get hwSignUnlockJadeBody => 'Add meg a PIN-t az eszközön.';

  @override
  String get hwSignReadyTitle => 'Küldésre kész';

  @override
  String get hwSignReadyBody =>
      'Az eszközöd aláírta. Semmi sem hagyja el a tárcádat, amíg el nem küldöd.';

  @override
  String get hwSignSendingTitle => 'Fizetés küldése';

  @override
  String get hwSignSendingBody =>
      'Ez néhány másodpercig tart. Tartsd nyitva az appot.';

  @override
  String get usdSendTitle => 'Dollár küldése';

  @override
  String get usdSendPickCoin =>
      'Válaszd ki, mit kapjon a címzett. A dollárjaid küldéskor átváltódnak.';

  @override
  String get usdSendAddressHint => 'Illeszd be a címzett címét';

  @override
  String usdSendAddressWrongNetwork(String network) {
    return 'Ez nem $network cím.';
  }

  @override
  String get usdSendRoutesUnavailable =>
      'A célok még töltődnek. Próbáld újra egy kicsit később.';

  @override
  String get usdSendDestinationsUnavailable =>
      'Most nincs elérhető cél. Ellenőrizd a kapcsolatot, és próbáld újra.';

  @override
  String usdSendMinimum(String amount) {
    return 'A legkisebb küldhető összeg $amount.';
  }

  @override
  String get usdSendNotEnough => 'Nincs ennyi dollárod.';

  @override
  String get usdSendFailed =>
      'Nem sikerült a küldés. A dollárjaid nem mozdultak.';

  @override
  String get receiveOneOffTag => 'egy fizetés';

  @override
  String receiveOneOffExpiresIn(String time) {
    return 'Lejár: $time';
  }

  @override
  String get receiveOneOffLateDepositRepriced =>
      'A késve érkező befizetés más árat kaphat.';

  @override
  String get quotedReceiveWrongCoinWarning =>
      'Rossz érme vagy hálózat? A pénzed elveszhet.';

  @override
  String get receiveOneOffNewAddress => 'Új cím kérése';

  @override
  String get usdFlowStepCoin => 'Válassz érmét';

  @override
  String get usdSendAmountSubtitle => 'Hány dollárt küldesz?';

  @override
  String get usdReceiveTitle => 'Dollár fogadása';

  @override
  String get usdReceivePickCoin =>
      'Válaszd ki, mit küldenek neked. Dollárként érkezik.';

  @override
  String get usdReceiveRoutesUnavailable =>
      'Az érmék még töltődnek. Próbáld újra egy kicsit később.';

  @override
  String get usdReceiveCoinsUnavailable =>
      'Most nincs elérhető érme. Ellenőrizd a kapcsolatot, és próbáld újra.';

  @override
  String get usdReceiveShareStep => 'Oszd meg';

  @override
  String usdReceiveShareSubtitle(String asset, String network) {
    return 'Erre a címre csak $asset küldhető a(z) $network hálózaton.';
  }

  @override
  String get usdReceiveCreating => 'A címed beállítása.';

  @override
  String get receiveAlsoAccepts => 'Ezt is fogadja';

  @override
  String receiveAlsoAcceptsMore(int count) {
    return '+$count';
  }

  @override
  String get receiveCoinsLoading =>
      'Az érmék még töltődnek. Próbáld újra egy kicsit később.';

  @override
  String get receiveAlsoAcceptsSubtitle =>
      'Válaszd ki, mit küldenek neked. Bitcoinként érkezik.';

  @override
  String get receivePickNetwork => 'Melyik hálózat?';

  @override
  String get betAdvancedSale => 'Speciális eladás';

  @override
  String get betSaleStatusChecked => 'Eladás állapota ellenőrizve';

  @override
  String get betSaleStatusCheckedDetail =>
      'Nézd át a pozícióidat és a nyitott megbízásaidat, hogy lásd, hogyan alakult az eladás.';

  @override
  String get betSoldConfirming => 'Eladva · megerősítés';

  @override
  String get betSaleNotMatched =>
      'A te áradon nem maradt vevő, így semmi sem kelt el. Az egységeid biztonságban vannak.';

  @override
  String get betSaleFailedOnChain =>
      'Az eladás párosítva lett, de a hálózaton nem ment át. Az egységek továbbra is a tieid.';

  @override
  String betLimitSellPartial(
      String sold, String total, String price, String remaining) {
    return '$total egységből $sold eladva $price áron. $remaining egység továbbra is eladó a te áradon.';
  }

  @override
  String get betSaleSettlingNote =>
      'Elszámolás a hálózaton. Az egyenleged mindjárt frissül.';

  @override
  String get betPlacingPrediction => 'Előrejelzés leadása…';

  @override
  String get betMatchedConfirming => 'Párosítva · megerősítés';

  @override
  String get betSettingUpWallet => 'Az előrejelzési tárcád beállítása…';

  @override
  String get betSetupSlow =>
      'Az Előrejelzések fiókod még beállítás alatt van. Ez egy percig is eltarthat. Próbáld újra hamarosan.';

  @override
  String get betSetupFailed =>
      'Az Előrejelzések fiókod beállítása nem fejeződött be. A pénzed biztonságban van. Próbáld újra.';

  @override
  String get betVenueBalanceRefused =>
      'Nincs elég egyenleg vagy jóváhagyás ehhez a piachoz. A pénzed biztonságban van. Próbálj kisebb összeget.';

  @override
  String get betVenueSettling =>
      'A Polymarket még elszámol egy korábbi kötést az egyenlegeden. A pénzed biztonságban van. Próbáld újra egy pillanat múlva.';

  @override
  String get betDepositStillConverting =>
      'A befizetésed még előkészítés alatt áll. Próbáld újra egy kicsit később.';

  @override
  String get betPreviousStillPlacing =>
      'A legutóbbi előrejelzésed leadása még folyamatban van. Egy kicsit később ellenőrizd az állapotát.';

  @override
  String get betApprovingSpend => 'Jóváhagyás…';

  @override
  String betBuyPartialMarket(String bought, String total, String price) {
    return '$total egységből $bought megvéve $price áron. A te áradon nem volt több eladó, így a többit nem vettük meg.';
  }

  @override
  String betSellPartialMarket(String sold, String total, String price) {
    return '$total egységből $sold eladva $price áron. A te áradon nem volt több vevő, így a többi nem kelt el.';
  }

  @override
  String betBuyPartialLimit(String bought, String total, String price) {
    return '$total egységből $bought megvéve $price áron. A többi a te áradon vár a Nyitott megbízások között.';
  }

  @override
  String get betBuyNotMatched =>
      'A te áradon nem maradt eladó, így semmit sem vettünk. A pénzed nem lett elköltve.';

  @override
  String get betBuyFailedOnChain =>
      'Az előrejelzés párosítva lett, de a hálózaton nem ment át. A pénzed nem lett elköltve.';

  @override
  String get sendAlsoSendsTo => 'Ide is küld';

  @override
  String get ledgerSellOrderType => 'Megbízás típusa';

  @override
  String get ledgerSellAdvancedFixedNote =>
      'Ezek a feltételek rögzítettek. A Ledgered pontosan ezt a megbízást nézi át és írja alá.';

  @override
  String get betSharesToSell => 'Eladandó egységek';

  @override
  String get betPricePerShare => 'Egységár';

  @override
  String get betOrderDuration => 'Időtartam';

  @override
  String get betUntilCanceled => 'Visszavonásig';

  @override
  String get advancedFillsNow => 'Azonnal teljesül';

  @override
  String get advancedRests => 'Vár a könyvben';

  @override
  String get betLimitOrderFilled => 'Limitáras megbízás teljesült';

  @override
  String betLimitBoughtShares(String shares, String outcome, String price) {
    return '$shares $outcome részesedés vásárolva $price áron';
  }

  @override
  String betLimitPriceSteps(String step) {
    return 'Válassz árat $step lépésekben.';
  }

  @override
  String betLimitPriceRange(String low, String high) {
    return 'Válassz árat $low és $high között.';
  }

  @override
  String betLimitMinimumShares(String count) {
    return 'A legkisebb megbízás itt $count részesedés.';
  }

  @override
  String betSharesInOpenOrders(String count) {
    return '$count részesedés nyitott megbízásokban';
  }

  @override
  String betSellFreeShares(String count) {
    return 'Csak $count részesedés szabad eladásra. A többi a nyitott megbízásaidban van.';
  }

  @override
  String get ordersCancelAllTitle => 'Minden megbízás visszavonása?';

  @override
  String ordersCancelAllBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ez $count nyitott megbízást töröl:',
      one: 'Ez 1 nyitott megbízást töröl:',
    );
    return '$_temp0';
  }

  @override
  String get ordersKeep => 'Megbízások megtartása';

  @override
  String get betOrderTypeRow => 'Megbízás típusa';

  @override
  String get betReservedRow => 'Lefoglalva';

  @override
  String get betProceedsToPredictions => 'Az Előrejelzésekbe';

  @override
  String get betYourPosition => 'A pozíciód';

  @override
  String get betAdvancedSaleSellingAll => 'A teljes pozíciód eladása';

  @override
  String get moveWithdrawDestinationHint =>
      'Válaszd ki, mi érkezzen a költési fiókodba.';

  @override
  String get moveDestDollarsSubtitle => 'A Dollár egyenlegedre';

  @override
  String get moveConversionOngoing => 'Átváltás folyamatban';

  @override
  String get quotedReceiveExpired =>
      'Ez a cím lejárt. Ne küldj újabb fizetést. Ha már fizettél, nézd meg a Tevékenységet.';

  @override
  String quotedReceiveExpectedOutput(String amount) {
    return 'Várhatóan ennyit kapsz: $amount';
  }

  @override
  String get quotedReceiveWalletChanged =>
      'A fiókod megváltozott. Zárd be ezt, és kezdd újra.';

  @override
  String get onetimeRefundAddressTitle => 'Visszaküldési cím';

  @override
  String get optionalLabel => 'Nem kötelező';

  @override
  String get quotedReceiveReturnsTo => 'Visszaküldés ide';

  @override
  String activityReturnedTo(String address, String network) {
    return 'Visszaküldve ide: $address, $network hálózaton';
  }

  @override
  String stepUpReasonWithdrawWithSourceFee(
      String amount, String fee, String total) {
    return '$amount kivételének megerősítése, legfeljebb $fee hálózati díjjal. Maximális terhelés: $total.';
  }

  @override
  String get errorCopyActivationFeeUnavailable =>
      'Nem sikerült ellenőrizni a hálózati aktiválási díjat. Próbáld újra.';

  @override
  String get errorCopyActivationFeeChanged =>
      'A hálózati aktiválási díj megváltozott. Nézd át újra ezt a kivételt.';

  @override
  String get errorCopyActivationFeeBalanceRequired =>
      'Hagyj 1 USDC-t elérhetőként a hálózati aktiválási díjra, majd próbáld újra.';

  @override
  String get salProgressPreparing => 'Válasz előkészítése…';

  @override
  String get salProgressReading => 'Kérdésed olvasása…';

  @override
  String get salProgressConnecting => 'Részletek összekapcsolása…';

  @override
  String get salProgressWriting => 'Megfogalmazás…';

  @override
  String get salProgressChecking => 'Részletek ellenőrzése…';

  @override
  String get receiveOwnRefundAddress =>
      'Visszatérítéshez olyan saját tárcacímet használj, amelyhez nem kell memo vagy tag.';

  @override
  String get standingDepositsRefund => 'Visszatérítés kérése';

  @override
  String get standingDepositsRefundRequested =>
      'Visszatérítés kérve. Még nem lett elküldve.';

  @override
  String get standingDepositsRefundNote =>
      'Küldd vissza ezt a befizetést egy általad kezelt címre a forráshálózaton. Hálózati díjak merülhetnek fel.';

  @override
  String get standingDepositsOperatorRefund =>
      'Ennek a befizetésnek a visszaküldéséhez a szolgáltató segítsége kell.';

  @override
  String get standingDepositsUnknownRefund =>
      'A visszatérítés állapotát ellenőrizzük. Ne küldj be újabb kérést.';

  @override
  String get activityNeedsReturn => 'Visszaküldésre vár';

  @override
  String get activityReturnRequested => 'Visszaküldés kérve';

  @override
  String get betOrderAcceptedPendingFill =>
      'Megbízás elfogadva. A teljesülést a pozícióid és a nyitott megbízásaid között ellenőrizheted.';

  @override
  String get betAccountUnavailable =>
      'Nem sikerült ellenőrizni az Előrejelzések fiókodat. Frissítsd az Előrejelzéseket, és próbáld újra.';

  @override
  String get betConnectionUnavailable =>
      'Nem érhető el a Polymarket. Ellenőrizd a kapcsolatot, és próbáld újra.';

  @override
  String get betConnectionSlowNotSent =>
      'Lassú a kapcsolatod, és ez a megbízás nem ment át.';

  @override
  String get betFeesUnavailable =>
      'Nem sikerült ellenőrizni az ügyleti díjakat. Frissítsd a becslést, és próbáld újra.';

  @override
  String get betMarketUnavailable =>
      'Ez a piac még nem fogadhatja ezt a megbízást. Frissítsd a piacot, és próbáld újra.';

  @override
  String get betOrderFormatRejected =>
      'A Polymarket elutasította a megbízás formátumát. Nem lett megbízás leadva.';

  @override
  String get betBuyLiquidityUnavailable =>
      'Ezen az áron nincs elég elérhető egység. Próbálj kisebb összeget, vagy várj.';

  @override
  String get betSideMismatchStopped =>
      'A megbízás nem egyezett a választott oldallal, ezért semmi sem került feladásra. Ellenőrizd a választásod, és próbáld újra.';

  @override
  String betBuyFillsUpTo(String amount) {
    return 'Ezen az áron most legfeljebb $amount teljesíthető. Semmi sem került megvásárlásra. Próbáld ezzel az összeggel vagy kevesebbel.';
  }

  @override
  String betBuyPriceMoved(String price, String limit) {
    return 'Az ár $price lett, túllépve a(z) $limit limitedet, ezért semmi sem került megvásárlásra. Próbáld újra az új áron.';
  }

  @override
  String betSlipMaxAt(String price) {
    return 'Legfeljebb $price részesedésenként';
  }

  @override
  String betRetryAtPrice(String price) {
    return 'Újra $price áron';
  }

  @override
  String betSellPriceMoved(String price, String limit) {
    return 'Az ár $price lett, a(z) $limit limited alá esett, ezért semmi sem került eladásra. Próbáld újra az új áron.';
  }

  @override
  String get walletsInvestingAndPredictions => 'Befektetés és Előrejelzések';

  @override
  String get walletsEvmKey => 'Befektetés és Előrejelzések kulcs';

  @override
  String get walletsInvestingAccount => 'Befektetés fiók';

  @override
  String get walletsInvestingAccountNote =>
      'A Befektetés pénzed a Hyperliquiden ezen a címen van. Ez a Befektetés és Előrejelzések kulcsod címe. Biztonságosan megosztható. Nem ad hozzáférést a pénzedhez.';

  @override
  String get walletsPredictionsWallet => 'Előrejelzések tárca';

  @override
  String get walletsPredictionsWalletNote =>
      'Az Előrejelzések pénzed ebben a Polymarket okostárcában van, amelyet a Befektetés és Előrejelzések kulcsod kezel. Biztonságosan megosztható. Nem ad hozzáférést a pénzedhez.';

  @override
  String get walletsEvmNotSetUp => 'Még nincs beállítva';

  @override
  String get walletsEvmFormatStandard => 'Szabványos formátum';

  @override
  String get walletsEvmFormatLegacy => 'Régebbi formátum';

  @override
  String get walletsPrivateKey => 'Privát kulcs';

  @override
  String get walletsPrivateKeyWarning =>
      'Aki ismeri ezt a kulcsot, rendelkezik a Befektetés és Előrejelzések pénzed felett. Soha ne oszd meg.';

  @override
  String get walletsShowPrivateKey => 'Kulcs megjelenítése';

  @override
  String get walletsPrivateKeyCopied =>
      'Kulcs másolva. A vágólap 60 másodperc múlva törlődik.';

  @override
  String get walletsPrivateKeyUnavailable =>
      'Nem sikerült beolvasni ezt a kulcsot. Próbáld újra.';

  @override
  String get settingsNotifications => 'Értesítések';

  @override
  String get settingsNotificationsOn => 'Be';

  @override
  String get settingsNotificationsOffTapToTurnOn =>
      'Ki · Koppints a bekapcsoláshoz';

  @override
  String get settingsNotificationsOffOpenSystemSettings =>
      'Ki · Kapcsold be az eszköz Beállításaiban';

  @override
  String get settingsNotificationsSystemSettingsHint =>
      'Kapcsold be a Kute értesítéseit az eszközöd Beállítások appjában.';

  @override
  String get buyUnavailableTitle => 'A vásárlás nem érhető el';

  @override
  String get buyUnavailableBody =>
      'Jelenleg nincs elérhető vásárlási szolgáltató.';

  @override
  String get capabilityComingSoon => 'Hamarosan.';

  @override
  String get capabilityRegionRestricted =>
      'Ez a funkció korlátozott abban a régióban, ahol az internetkapcsolatod látszólag van. Ha nem ott vagy, ellenőrizd a VPN-beállításaidat.';

  @override
  String get capabilityUpdateRequired =>
      'A funkció használatához frissítsd a Kute-ot a legújabb verzióra.';

  @override
  String get capabilityDeviceRestricted =>
      'Ez a funkció ezen az eszközön nem érhető el.';

  @override
  String get capabilityAccountRestricted =>
      'Ez a funkció a fiókodhoz még nem érhető el.';

  @override
  String get capabilityCountryUnknown =>
      'A Kute nem tudta ellenőrizni a régiódat. Próbáld újra.';

  @override
  String get capabilityPolicyUnavailable =>
      'A Kute nem tudta ellenőrizni az elérhetőséget. Próbáld újra.';

  @override
  String get capabilityOfflineGrace =>
      'A Kute jelenleg nem érhető el. Ez a legutóbbi ellenőrzésed alapján továbbra is elérhető.';

  @override
  String get capabilityUnavailable =>
      'Ez a funkció jelenleg nem érhető el a Kute-ban.';

  @override
  String leverageCapExceeded(int maxLeverage) {
    return '${maxLeverage}x feletti tőkeáttétel a régiódban nem érhető el.';
  }

  @override
  String providerRegionRestricted(String provider) {
    return 'A(z) $provider korlátozott abban a régióban, ahol az internetkapcsolatod látszólag van. Ha nem ott vagy, ellenőrizd a VPN-beállításaidat.';
  }

  @override
  String providerAvailabilityUnknown(String provider) {
    return 'Nem sikerült ellenőrizni az elérhetőséget a(z) $provider szolgáltatónál. Próbáld újra.';
  }

  @override
  String get tradingNotAvailableInRegion =>
      'Az ügyletkötés nem érhető el a régiódban.';

  @override
  String get gateNotAvailableFromConnection =>
      'Erről a kapcsolatról nem érhető el';

  @override
  String get gatePredictionsUnavailable => 'Az Előrejelzések nem érhetők el';

  @override
  String get gateInvestingUnavailable => 'A Befektetés nem érhető el';

  @override
  String get capabilityRegionTitle => 'A régiódban nem érhető el';

  @override
  String get capabilityNotAvailableNow => 'Jelenleg nem érhető el';

  @override
  String capabilityRegionTitleNamed(String regions) {
    return 'Nem érhető el: $regions';
  }

  @override
  String get capabilityRegionCheckVpn =>
      'Ha nem ott vagy, ellenőrizd a VPN-beállításaidat.';

  @override
  String get checkConnection => 'Kapcsolat ellenőrzése';

  @override
  String get gateUnavailableTitle => 'Nem érhető el';

  @override
  String get ledgerInvestingUnavailable =>
      'A Ledgerrel való befektetés jelenleg nem érhető el.';

  @override
  String get ledgerPredictionsUnavailable =>
      'Az Előrejelzések Ledgerrel jelenleg nem érhetők el.';

  @override
  String get salActionUnavailable => 'Ez a művelet nem érhető el.';

  @override
  String get salPredictionMarketUnavailable =>
      'Ez az előrejelzési piac nem érhető el.';

  @override
  String get salMarketUnavailable => 'Ez a piac nem érhető el.';

  @override
  String get salOpenFromOrder =>
      'Ennek a vezérlőnek a használatához nyisd meg a Kérdezd Salt a megbízásból.';

  @override
  String get salCouldNotOpenMarket =>
      'Nem sikerült megnyitni ezt a piacot. Próbáld újra.';

  @override
  String get sendUnsupportedAddressFormat =>
      'Nem támogatott vagy érvénytelen címformátum';

  @override
  String get errorCopyDepositTermsChanged =>
      'A befizetési feltételek megváltoztak. Próbáld újra.';

  @override
  String get errorCopyReusableDepositTermsChanged =>
      'Az újrahasználható befizetés feltételei megváltoztak. Használj egyszer használatos befizetési címet.';

  @override
  String get errorCopyFeesUnavailable =>
      'Nem sikerült betölteni a díjakat. Próbáld újra.';

  @override
  String get errorCopyWalletNameLength =>
      'Legfeljebb 60 karakteres tárcanevet adj meg.';

  @override
  String get errorCopyUnsupportedAddressType =>
      'Válassz támogatott Bitcoin-címtípust.';

  @override
  String get errorCopyInvalidTwelveWords =>
      'Adj meg érvényes 12 szavas helyreállítási kifejezést.';

  @override
  String get feeUiEstimatedFees => 'Becsült díjak';

  @override
  String get feeUiNetworkActivation => 'Hálózati aktiválás';

  @override
  String get feeUiNetworkActivationUpTo => 'Hálózati aktiválás (legfeljebb)';

  @override
  String get feeUiFeeSettingsUnavailable => 'A díjbeállítások nem érhetők el';

  @override
  String get fillExecutionPrice => 'Teljesülési ár';

  @override
  String get fillDirection => 'Irány';

  @override
  String get fillId => 'Teljesülés azonosítója';

  @override
  String get ledgerTotalWithdrawal => 'Teljes kivétel';

  @override
  String get hlFillLiquidated => 'Pozíció likvidálva';

  @override
  String get hlFillBoughtAsset => 'Eszköz megvéve';

  @override
  String get hlFillSoldAsset => 'Eszköz eladva';

  @override
  String get hlFillOpened => 'Pozíció nyitva';

  @override
  String get hlFillClosed => 'Pozíció lezárva';

  @override
  String get hlFillReversed => 'Pozíció megfordítva';

  @override
  String get hlFillAdded => 'Pozíció növelve';

  @override
  String get hlFillReduced => 'Pozíció csökkentve';

  @override
  String get hlFillTradeFilled => 'Ügylet teljesült';

  @override
  String notificationsNewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count új értesítés',
      one: '1 új értesítés',
    );
    return '$_temp0';
  }

  @override
  String get notificationsSheetTitle => 'Értesítéseid';

  @override
  String get notificationsLoadFailedRetry =>
      'Nem sikerült betölteni az értesítéseket. Újra';

  @override
  String get notificationsEmpty =>
      'Az eldőlt előrejelzések és a lezáruló ügyletek itt jelennek meg.';

  @override
  String get hlActivityRefreshFailedRetry =>
      'Nem sikerült frissíteni az ügyleteket. Újra';

  @override
  String poweredByProvider(String provider) {
    return 'Szolgáltató: $provider';
  }

  @override
  String comingSoonWorkingOn(String title) {
    return 'Keményen dolgozunk, hogy a(z) $title elérhető legyen a Kute-ban. Maradj velünk!';
  }

  @override
  String pendingDepositArriving(String amount) {
    return '≈ $amount érkezik · befizetés feldolgozás alatt';
  }

  @override
  String pendingWithdrawalLeaving(String amount) {
    return '≈ $amount távozik · kivétel feldolgozás alatt';
  }

  @override
  String get btcPredictPriceToBeat => 'Megverendő ár';

  @override
  String get liveBadge => 'Élő';

  @override
  String get addWalletCreateNew => 'Új tárca létrehozása';

  @override
  String get addWalletCreateNewSubtitle =>
      'Azonnali beállítás a mindennapi költéshez.';

  @override
  String get addWalletRecover => 'Tárca helyreállítása';

  @override
  String get addWalletRecoverSubtitle =>
      'Visszaállítás 12/24 szavas kifejezéssel.';

  @override
  String get addWalletSeedSignerSubtitle => 'Offline, saját építésű aláíró';

  @override
  String get addWalletKruxSubtitle => 'Nyílt forráskódú offline aláíró';

  @override
  String get addWalletOther => 'Egyéb tárca';

  @override
  String get addWalletOtherSubtitle => 'QR-kód, fájl vagy beillesztés';

  @override
  String get addWalletTrackSubtitle =>
      'Bármely Bitcoin-cím figyelése (csak megtekintés).';

  @override
  String addWalletImportDevice(String device) {
    return '$device importálása';
  }

  @override
  String get addWalletImportWallet => 'Tárca importálása';

  @override
  String get btcSetupSubtitle =>
      'Hozz létre új tárcát, vagy állítsd vissza egy meglévőt.';

  @override
  String get btcSetupCreateSubtitle =>
      'Külön tárca új, 12 szavas helyreállítási kifejezéssel.';

  @override
  String get btcSetupRecoverTitle => 'Helyreállítás 12 szóval';

  @override
  String get btcSetupRecoverSubtitle =>
      'Állítsd vissza a Bitcoin-tárcádat a helyreállítási kifejezésével.';

  @override
  String get btcSetupUnlockFirst =>
      'Tárca hozzáadása előtt oldd fel a Kute-ot.';

  @override
  String get btcSetupCreateFailed =>
      'Nem sikerült létrehozni a Bitcoin-tárcát. Ellenőrizd a nevet, és próbáld újra.';

  @override
  String get btcSetupCreateTitle => 'Bitcoin-tárca létrehozása';

  @override
  String get btcSetupCreateBody =>
      'Küldj és fogadj Bitcoint egy külön, 12 szavas helyreállítási kifejezéssel.';

  @override
  String get btcSetupBackupTitle => 'Mentsd el a 12 szót';

  @override
  String get btcSetupBackupBody =>
      'Írd le őket, és tartsd biztonságos helyen. Ezekkel tudod helyreállítani ezt a tárcát.';

  @override
  String get btcSetupCreateOrRecover =>
      'Létrehozás vagy helyreállítás 12 szóval';

  @override
  String get kuteTagline01 =>
      'A régi rendszer nem neked készült. Ezért építettünk egy újat.';

  @override
  String get kuteTagline02 =>
      'Ők bonyolulttá tették a pénzt. Mi egyszerűvé tettük.';

  @override
  String get kuteTagline03 => 'Nem kell engedély ahhoz, hogy vagyont építs.';

  @override
  String get kuteTagline04 => 'A pénzed. A jövőd. A te feltételeid.';

  @override
  String get kuteTagline05 =>
      'Birtokolj ma egy keveset. Birtokold holnap a jövődet.';

  @override
  String get kuteTagline06 => 'Ne bérbe vedd a jövődet. Legyen a tiéd.';

  @override
  String get kuteTagline07 => 'A jövő azoké, akik építik.';

  @override
  String get kuteTagline08 => 'Nem vagy lemaradva. Csak most kezded.';

  @override
  String get kuteTagline09 => 'A nagy dolgok kicsiben kezdődnek.';

  @override
  String get kuteTagline10 => 'A legnehezebb az elindulás. Ezen már túl vagy.';

  @override
  String get kuteTagline11 =>
      'A szebb napok nem jönnek maguktól. Te építed őket.';

  @override
  String get kuteTagline12 =>
      'Tegnap lett volna a legjobb elkezdeni. A második legjobb most.';

  @override
  String get splashTagline => 'A változás veled kezdődik';

  @override
  String get shareCodeTitle => 'Hívd meg a barátaidat, keressetek együtt';

  @override
  String get shareCodeStartUsing => 'Kezdd el használni a Kute-ot';

  @override
  String get shareCodeSettingUp => 'A kódod beállítása…';

  @override
  String get shareCodeTimedOut =>
      'A kódod most készül. Bármikor megtalálod a Beállítások → Ajánlói program menüben.';

  @override
  String get referrerCaptureInvalid =>
      'Nem tudtuk ellenőrizni a meghívókódodat. Ha van, add meg kézzel.';

  @override
  String get referrerCodeNotFound =>
      'Nem találjuk ezt a kódot. Kérdezz rá a barátodnál.';

  @override
  String get referrerCodeNetwork =>
      'Nem sikerült ellenőrizni a kódot. Ellenőrizd a kapcsolatot, és próbáld újra.';

  @override
  String referrerPartnerInvite(String tier) {
    return '$tier partnermeghívó';
  }

  @override
  String get referrerGotCode => 'Van egy barátodtól kódod?';

  @override
  String get referrerCodeAdded => 'Kód hozzáadva';

  @override
  String get referrerAddLater =>
      'Később is megadhatod a Beállítások → Ajánlói program menüben (7 napon belül).';

  @override
  String get referrerSkip => 'Kihagyom, nincs kódom';

  @override
  String get recoverBtcFailed =>
      'Nem sikerült helyreállítani a Bitcoin-tárcát. Ellenőrizd a 12 szót, és próbáld újra.';

  @override
  String get recoverOriginalAddressType => 'Eredeti címtípus';

  @override
  String get recoverOriginalAddressTypeSubtitle =>
      'Válaszd ki a visszaállított tárca által használt típust.';

  @override
  String recoverAddressesStartWith(String prefix) {
    return 'A címek így kezdődnek: $prefix';
  }

  @override
  String recoverPasskeyCreated(String date) {
    return 'Létrehozva: $date';
  }

  @override
  String get recoverFoundOnDevice =>
      'Ezen az eszközön található. Visszaállítás előtt ellenőrizd, hogy az egyenleg stimmel.';

  @override
  String get recoverOlderVersionSection =>
      'Egy régebbi verzióból ezen a telefonon';

  @override
  String get recoverOlderVersionWallet => 'Tárca egy régebbi verzióból';

  @override
  String get recoverOlderVersionNeedsPin =>
      'Az adott verzió PIN-kódjával nyílik meg';

  @override
  String get recoverOlderVersionIcloud => 'Az iCloud kulcskarikán mentve';

  @override
  String get recoverOlderVersionEnterPin =>
      'Add meg az adott verzió PIN-kódját';

  @override
  String get recoverOlderVersionFailed =>
      'Ezt a másolatot nem sikerült visszaállítani.';

  @override
  String get restoreRescueOfferBody =>
      'A Kute egy régebbi verziójából származó tárcamásolatok még ezen a telefonon vannak. Ezeket használod inkább az újrakezdés helyett?';

  @override
  String get restoreRescueOfferConfirm => 'Mentett másolatok használata';

  @override
  String recoverConfirmWallet(String wallet) {
    return 'Erősítsd meg a(z) $wallet megnyitását.';
  }

  @override
  String get btcSetupCreateTitleShort => 'Új tárca létrehozása';

  @override
  String get btcSetupWalletNameHint => 'Tárca neve';

  @override
  String get salControlUnavailable =>
      'Ez a vezérlő ezen a képernyőn nem érhető el.';

  @override
  String get salChatWith => 'Csevegés Sallal';

  @override
  String get salUnavailable => 'Sal most nem érhető el.';

  @override
  String get salDisclaimer =>
      'Tényszerű MI-információ. Nem befektetési tanácsadás.';

  @override
  String get salAskQuestionHint => 'Tegyél fel egy kérdést';

  @override
  String get salStopResponse => 'Válasz leállítása';

  @override
  String get salSendQuestion => 'Kérdés elküldése';

  @override
  String get salPrivateDetailsRemoved => 'Privát adatok eltávolítva';

  @override
  String get salPrivateInputBlocked =>
      'Távolítsd el a privát adatokat, például tárcacímeket, helyreállítási kifejezéseket, e-mail-címeket vagy személyes számlaösszegeket, majd tegyél fel egy általános kérdést.';

  @override
  String get salAlreadyAccepted =>
      'Ezt a kérdést már elfogadtuk. Nem használt fel újabb kérdést a napi keretedből.';

  @override
  String get salResponseStopped => 'Válasz leállítva.';

  @override
  String get salResponseStoppedEarly => 'A válasz a befejezés előtt leállt.';

  @override
  String get salResetNextDaily => 'a következő napi visszaállításkor';

  @override
  String salResetAt(String time, String day, String month) {
    return '$month.$day. $time-kor';
  }

  @override
  String salDailyLimit(String reset) {
    return 'Felhasználtad a mai kérdéseidet. A kereted $reset áll vissza. Piacokat továbbra is kereshetsz.';
  }

  @override
  String salRetryInMinutes(int minutes) {
    return 'kb. $minutes perc múlva';
  }

  @override
  String get salRetryInAMinute => 'kb. egy perc múlva';

  @override
  String get salRetryInAMoment => 'egy pillanat múlva';

  @override
  String salRateLimited(String when) {
    return 'Egyelőre elérted a kérdéskereted. Kérdezz újra $when.';
  }

  @override
  String get salCouldNotCompose =>
      'Bocs, ezt most nem sikerült összeraknom. Megfogalmaznád másképp?';

  @override
  String get salStubReceiveLightning =>
      'A Kute-ban koppints a Fogadás gombra, és válaszd ki a költési tárcát. Megoszthatod a Lightning-címét vagy QR-kódját. Konkrét összeg kéréséhez nyisd meg a „További lehetőségek” menüt, válaszd a „Konkrét összeg kérése” opciót, add meg az összeget, és koppints a „Kérelem létrehozása” gombra. Oszd meg a kérelmet vagy a QR-kódot a küldővel. A normál Bitcoin-, hardveres vagy csak megtekinthető fiók on-chain fogad; Lightningon való fogadáshoz válaszd a költési tárcát.';

  @override
  String get salStubReceiveBitcoin =>
      'A Kute-ban koppints a Fogadás gombra, és válaszd ki a fiókot, amelybe a Bitcoint fogadnád. Oszd meg a Bitcoin-címét vagy QR-kódját a küldővel. A költési tárca a Lightningot is támogatja. A normál Bitcoin-fiók közvetlenül on-chain fogad.';

  @override
  String get salStubSendBuy =>
      'A Kute-ban koppints a Fogadás gombra, hogy Bitcoint kapj egy másik tárcából. Vásárláshoz koppints a Vásárlás gombra a Kezdőlapon, és kövesd a Cash Appos vásárlási folyamatot. Küldéshez koppints a Küldés gombra, válaszd ki a forrásfiókot, add meg az összeget, majd olvasd be vagy illeszd be a címzettet a „Küldés ide” mezőbe. Nézd át a célt és a díjat, majd erősítsd meg a fizetést. A normál Bitcoin-fiókok on-chain küldenek; a költési tárca a Lightningot is támogatja. Egy bitcoinra nyitott Befektetés pozíció nem tesz Bitcoint a tárcába.';

  @override
  String get salStubWallets =>
      'A Kute-ban van egy költési tárca Bitcoinhoz és Lightninghoz. A Fiók hozzáadása menüben a „Bitcoin tárca” egy külön on-chain fiókot hoz létre új, 12 szavas helyreállítási kifejezéssel, vagy helyreállít egy meglévő kifejezést. A mentése külön jelenik meg a Seeds részben. A csak megtekinthető fiókok aláírókulcsok tárolása nélkül figyelik a Bitcoint. Minden helyreállítási szót tarts titokban, és csak a tárca-helyreállítási képernyőn add meg őket, soha ne Salnak.';

  @override
  String get salStubLimitOrder =>
      'A limitáras megbízás megadja a legmagasabb árat, amelyet vételkor fizetsz, vagy a legalacsonyabb árat, amelyet eladáskor elfogadsz. Részben teljesülhet, vagy teljesületlen maradhat, ha a piac nem éri el ezt az árat.';

  @override
  String get salStubLeverage =>
      'A tőkeáttétel a pozíciót fedező letétnél nagyobb kitettséget hoz létre. Felnagyítja a nyereséget és a veszteséget is. Likvidáció következhet be, ha a letét már nem felel meg a piac fenntartási követelményének.';

  @override
  String get salStubFunding =>
      'Az örökös (perpetual) szerződéseknek nincs lejárata. A long és short pozíciók közötti finanszírozási kifizetések segítenek a szerződés árát a referenciaár közelében tartani. A ráta és az, hogy ki fizet, változhat.';

  @override
  String get salStubRecoveryPhrase =>
      'A helyreállítási kifejezéssel visszaállítható a hozzáférés egy tárcához. Aki ismeri, rendelkezhet a tárca felett. Tartsd titokban, és soha ne illeszd be Salba vagy egy ügyfélszolgálati chatbe.';

  @override
  String get salStubApy =>
      'Az APY a kamatos kamatot is tartalmazó, évesített hozamot jelöli. A megjelenített ráta változhat, és nem garantál jövőbeli hozamot.';

  @override
  String get salStubPredictionMarket =>
      'Egy előrejelzési piacon egy meghatározott eseményhez kötött szerződésekkel kereskednek. Az eredményt a piac közzétett kiértékelési szabályai határozzák meg. Az árak a kereskedési aktivitást tükrözik, és nem garantálják a kimenetelt.';

  @override
  String get salStubStocksPerps =>
      'A részvény tulajdonrészt jelent egy vállalatban. Az örökös (perpetual) szerződés lejárat nélküli származtatott termék, amely finanszírozási és likvidációs kockázattal járhat. A részvényhez kötött örökös szerződés nem ad tulajdonjogot a vállalat részvényeiben.';

  @override
  String get salStubOffline =>
      'Sal most nem tud aktuális nyilvános információt lekérni. Próbáld újra kicsit később. Általános kérdést továbbra is feltehetsz a megbízástípusokról, a tőkeáttételről vagy az előrejelzési piacokról.';

  @override
  String get salStubLiveUnavailable => 'Élő információ nem érhető el.';

  @override
  String searchNoResultsFor(String query) {
    return 'Nincs találat erre: „$query”';
  }

  @override
  String get searchTypeToSearchMarkets => 'Írj a piacok kereséséhez';

  @override
  String get searchMarketsHint => 'Piacok keresése';

  @override
  String get searchYourWallet => 'Keresés a tárcádban';

  @override
  String get searchNoMatchingActivity => 'Nincs egyező tevékenység';

  @override
  String searchYourPosition(String outcome) {
    return 'A pozíciód · $outcome';
  }

  @override
  String searchMoreWaysToTrade(int count, String ticker) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$ticker: még $count kereskedési mód',
      one: '$ticker: még 1 kereskedési mód',
    );
    return '$_temp0';
  }

  @override
  String get searchSearchingMarkets => 'Piacok keresése…';

  @override
  String get searchFilterAll => 'Összes';

  @override
  String get searchSearching => 'Keresés…';

  @override
  String get salViewMarket => 'Piac megtekintése';

  @override
  String get salPredictionsMarket => 'Előrejelzési piac';

  @override
  String get salMarket => 'Piac';

  @override
  String get salStockLinkedInvestingMarket =>
      'Részvényhez kötött Befektetés piac';

  @override
  String get salCryptoInvestingMarket => 'Kripto Befektetés piac';

  @override
  String get salSpotMarket => 'Spot piac';

  @override
  String get salStockLinkedSpotMarket => 'Részvényhez kötött spot piac';

  @override
  String get salInvestingMarket => 'Befektetés piac';

  @override
  String salSemanticsLabel(String label) {
    return 'Sal. $label';
  }

  @override
  String get salSectionPublicActivity => 'Nyilvános tevékenység';

  @override
  String get salMarkPrice => 'Jelölőár';

  @override
  String get salResolutionRules => 'Kiértékelési szabályok';

  @override
  String get salStockLinkedDisclaimer =>
      'Részvényhez kötött termék, nem ad tulajdonjogot a mögöttes részvényekben.';

  @override
  String salAsOf(String date) {
    return 'Állapot: $date';
  }

  @override
  String get salShowLess => 'Kevesebb';

  @override
  String salShowMore(int count) {
    return 'Még $count megjelenítése';
  }

  @override
  String salTransactionDate(String date) {
    return 'Tranzakció: $date';
  }

  @override
  String salDisclosedDate(String date) {
    return 'Közzétéve: $date';
  }

  @override
  String get salCouldNotOpenSource => 'Nem sikerült megnyitni ezt a forrást.';

  @override
  String get tnPredictionWon => 'Nyertes előrejelzés';

  @override
  String get tnPredictionLost => 'Vesztes előrejelzés';

  @override
  String get tnPredictionSettled => 'Előrejelzés elszámolva';

  @override
  String get tnPredictionBought => 'Előrejelzés megvéve';

  @override
  String get tnPredictionSold => 'Előrejelzés eladva';

  @override
  String get tnTradeClosedProfit => 'Ügylet nyereséggel lezárva';

  @override
  String get tnTradeClosed => 'Ügylet lezárva';

  @override
  String get tnClosingFill => 'Záró teljesülés';

  @override
  String get tnSettlementPayout => 'Elszámolási kifizetés';

  @override
  String get tnPositionCostBasis => 'Pozíció bekerülési értéke';

  @override
  String get tnReturnLessCost => 'Hozam mínusz bekerülési érték';

  @override
  String get tnProfitDetails => 'Nyereség részletei';

  @override
  String get tnFeesMayAffect =>
      'További díjak befolyásolhatják a nettó nyereséget';

  @override
  String get tnResult => 'Eredmény';

  @override
  String get tnCheckClaimStatus =>
      'Az átvétel állapotát a Pozíciókban ellenőrizheted';

  @override
  String get tnNetProfit => 'Nettó nyereség';

  @override
  String get tnTradingPnl => 'Ügyleti nyereség';

  @override
  String get tnAllTradingFees => 'Összes ügyleti díj';

  @override
  String get tnFunding => 'Kapott / fizetett finanszírozás';

  @override
  String get tnIncludes => 'Tartalmazza';

  @override
  String get tnIncludesAllCloses => 'Nyitás, részleges zárások és végső zárás';

  @override
  String get tnClosedPnlExchange => 'Lezárt nyereség (tőzsde)';

  @override
  String get tnFillFee => 'Teljesülési díj';

  @override
  String get tnFilledSize => 'Teljesült méret';

  @override
  String get tnFillPrice => 'Teljesülési ár';

  @override
  String get tnAccounting => 'Elszámolás';

  @override
  String get tnSeeTradeHistory =>
      'Az összes díjat és finanszírozást az ügyletelőzményekben látod';

  @override
  String get tnClaimCredited => 'Átvétel jóváírva';

  @override
  String get tnAverageFillPrice => 'Átlagos teljesülési ár';

  @override
  String get tnTransaction => 'Tranzakció';

  @override
  String get tnFullPosition => 'Teljes pozíció';

  @override
  String get tnPrediction => 'Előrejelzés';

  @override
  String txValueAtTx(String value, String change) {
    return 'Érték a tranzakciókor: $value  ($change%)';
  }

  @override
  String get txTypeToken => 'Token';

  @override
  String get txTypeOnChainWithdrawal => 'On-chain kivétel';

  @override
  String get txTypeOnChain => 'On-chain';

  @override
  String get txTypeUnknown => 'Ismeretlen';

  @override
  String get openInvestPlacementFailed => 'A leadás sikertelen';

  @override
  String get openInvestUpdatingPosition => 'Pozíció frissítése…';

  @override
  String get openInvestOpenPredictions => 'Nyitott előrejelzések';

  @override
  String get openInvestPositionsUnavailable => 'A pozíciók nem érhetők el';

  @override
  String get openInvestNoOpenPredictions => 'Nincs nyitott előrejelzés';

  @override
  String get openInvestNoOpenInvestments => 'Nincs nyitott befektetés';

  @override
  String openInvestHeld(String amount) {
    return '$amount birtokban';
  }

  @override
  String get walletNotFound => 'A tárca nem található';

  @override
  String get settingsSupportInfo => 'Támogatási információk';

  @override
  String get settingsAppVersion => 'App verzió';

  @override
  String get settingsAffiliateId => 'Felhasználói szám';

  @override
  String get settingsAffiliateIdNotRegistered => 'Még nincs regisztrálva';

  @override
  String get feeVendorLightningRouting => 'Lightning útválasztás';

  @override
  String liveSince(String time) {
    return '$time óta';
  }

  @override
  String get jadeBluetoothPermission =>
      'A Bluetooth-engedély megtagadva. Engedélyezd a Beállításokban.';

  @override
  String get jadeBluetoothOff =>
      'A Bluetooth nem érhető el. Kapcsold be a Bluetooth-t, és próbáld újra.';

  @override
  String get jadeScanFailed => 'A Bluetooth-keresés sikertelen. Próbáld újra.';

  @override
  String get jadeDisconnected =>
      'A Jade lecsatlakozott. Csatlakoztasd újra, és próbáld újra.';

  @override
  String get jadePinAuthFailed => 'A PIN-hitelesítés sikertelen. Próbáld újra.';

  @override
  String get jadeNotConnected => 'A Jade nincs csatlakoztatva vagy hitelesítve';

  @override
  String get jadeCancelledOnDevice =>
      'A műveletet megszakították a Jade eszközön.';

  @override
  String get jadeBadParams =>
      'Érvénytelen paraméterek lettek elküldve a Jade-nek. Próbáld újra.';

  @override
  String get jadeCommunicationError =>
      'Kommunikációs hiba a Jade-del. Csatlakoztasd újra.';

  @override
  String get jadeLocked => 'A Jade nincs feloldva. Add meg a PIN-t.';

  @override
  String get jadeWrongPin =>
      'Hibás PIN. Figyelem: 3 sikertelen próbálkozás után az eszköz alaphelyzetbe áll.';

  @override
  String get jadeNotAJade =>
      'Az eszköz nem Blockstream Jade. Ellenőrizd az eszközt.';

  @override
  String get jadeNotFound =>
      'Nem található Jade. Ellenőrizd:\n1. A Jade be van kapcsolva\n2. A Bluetooth be van kapcsolva a Jade-en és a telefonodon\n\nTipp: QR módban is beolvashatod az xpubot.';

  @override
  String get jadePinServerUnreachable =>
      'A PIN-szerver nem érhető el. Ellenőrizd az internetkapcsolatot, vagy használd a QR módot.';

  @override
  String get jadePinServerEmpty =>
      'A PIN-szerver üres választ adott. Ellenőrizd az internetkapcsolatot, vagy próbáld a QR módot.';

  @override
  String get jadePinServerBlockstream =>
      'A Blockstream PIN-szerver nem érhető el. Ellenőrizd az internetkapcsolatot, vagy használd inkább a QR módot.';

  @override
  String get betConfirmedAppearing =>
      'Megerősítve. Hamarosan megjelenik az előrejelzéseid között…';

  @override
  String get hlDepositArrivedPricesMoved =>
      'A befizetésed megérkezett. Az árak elmozdultak a megerősítésed óta. A leadáshoz nyisd meg újra a megbízást.';

  @override
  String get hlFundsTimeout => 'A pénz nem érkezett meg időben. Próbáld újra.';

  @override
  String get betAutofireFundsTimeout =>
      'A pénzed biztonságban van a Polymarket egyenlegedben, de az előrejelzést nem sikerült automatikusan leadni. Nyisd meg az Előrejelzéseket, és koppints az újbóli leadáshoz. Azonnal meg kell történnie.';

  @override
  String get betAutofireBookUnavailable =>
      'Nem értük el a Polymarketet az előrejelzés leadásához. A pénzed biztonságban van a Polymarket egyenlegedben. Próbáld újra.';

  @override
  String get moveInvestingDepositsUnavailable =>
      'A Befektetés befizetések átmenetileg nem érhetők el.';

  @override
  String get movePredictionsWalletNotReady =>
      'Az Előrejelzések tárca még nem áll készen.';

  @override
  String get predictionsUnreachableNothingSent =>
      'Az Előrejelzések jelenleg nem érhetők el. Semmi sem lett elküldve. Ellenőrizd a kapcsolatot, és próbáld újra.';

  @override
  String get moveDepositRouteUnavailable =>
      'Ez a befizetési útvonal átmenetileg nem érhető el. Próbáld újra később.';

  @override
  String get moveWalletNotReady =>
      'A tárca még nem áll készen. Próbáld újra egy kicsit később.';

  @override
  String get moveSelectCurrency => 'Pénznem kiválasztása';

  @override
  String get moveLedgerMakeFundsAvailable =>
      'Nyisd meg az Előrejelzéseket, és válaszd a Pénz elérhetővé tétele lehetőséget a Ledgeren való megerősítéshez.';

  @override
  String get moveEstimatedConversionCost => 'Becsült átváltási költség';

  @override
  String get moveNotQuoted => 'Nincs ajánlat';

  @override
  String get moveCashAppMayCharge =>
      'A Cash App további díjakat számíthat fel.';

  @override
  String get moveAvailableCaption => 'elérhető';

  @override
  String moveFeeAbout(String amount) {
    return 'Díj kb. $amount';
  }

  @override
  String moveActionWithAmount(String action, String amount) {
    return '$action $amount';
  }

  @override
  String moveAmountFrom(String amount, String source) {
    return '$amount innen: $source';
  }

  @override
  String moveAmountTo(String amount, String destination) {
    return '$amount ide: $destination';
  }

  @override
  String get moveBankComingSoon => 'A banki átutalások hamarosan érkeznek.';

  @override
  String get moveShownBeforeSigning => 'Aláírás előtt látod';

  @override
  String get movePurchaseFee => 'Vásárlási díj';

  @override
  String get moveAddFunds => 'Pénz feltöltése';

  @override
  String get moveHintAWallet => 'egy tárca';

  @override
  String moveHintTwo(String first, String second) {
    return '$first vagy $second';
  }

  @override
  String moveHintFrom(String list) {
    return 'Válaszd ki, honnan jön a pénz: $list.';
  }

  @override
  String get moveBuyFrom => 'Vétel innen';

  @override
  String get moveMoveFrom => 'Mozgatás innen';

  @override
  String get moveMoveTo => 'Mozgatás ide';

  @override
  String get moveSelectedBadge => 'KIVÁLASZTVA';

  @override
  String durationShortMinutes(int count) {
    return '$count p';
  }

  @override
  String get predictLiveRound => 'Élő kör';

  @override
  String predictUpOrDown(String asset, int minutes) {
    return '$asset fel vagy le $minutes p';
  }

  @override
  String predictTargetPrice(String price) {
    return 'Cél: $price';
  }

  @override
  String get predictPastRounds => 'Korábbi körök';

  @override
  String get predictNoOpenMarketsCategory =>
      'Ebben a kategóriában most nincs nyitott piac';

  @override
  String predictSharesCount(String count) {
    return '$count egység';
  }

  @override
  String predictStartsIn(String time) {
    return 'Kezdés: $time múlva';
  }

  @override
  String predictLiveEndsIn(String time) {
    return 'Élő · Vége: $time múlva';
  }

  @override
  String predictEndsIn(String time) {
    return 'Vége: $time múlva';
  }

  @override
  String get predictYesChance => 'Igen esély';

  @override
  String predictOutcomeLeading(String outcome) {
    return '$outcome vezet';
  }

  @override
  String get betSlipBalanceUpdating => 'Egyenleg frissítése…';

  @override
  String betSlipAvailableAmount(String amount) {
    return 'Elérhető: $amount';
  }

  @override
  String get betSlipAdvancedTitle => 'Speciális előrejelzés';

  @override
  String betSlipLimitAt(String price) {
    return 'Limit · $price';
  }

  @override
  String get betSlipLimitExplainer =>
      'A megadott áron várakozik, amíg nem teljesül vagy nem törlöd. Lehet, hogy soha nem teljesül.';

  @override
  String betSlipMarketExplainer(String slippage) {
    return 'Azonnal teljesül a jelenlegi piaci áron, és legfeljebb $slippage%-kal többet fizet, ha az ár elmozdul, mielőtt teljesülne.';
  }

  @override
  String get slipExpertSettings => 'Szakértői beállítások';

  @override
  String get betSlipEstimatedShares => 'Becsült egységek';

  @override
  String get betSlipFromPredictions => 'Az Előrejelzésekből';

  @override
  String marketCardStartsIn(String time) {
    return 'Kezdés: $time múlva';
  }

  @override
  String marketCardStartsOn(String date) {
    return 'Kezdés: $date';
  }

  @override
  String get marketCardSoon => 'hamarosan';

  @override
  String get pmOrdersConnectLedger =>
      'A megbízások betöltéséhez kapcsold be az Előrejelzéseket ehhez a Ledgerhez.';

  @override
  String get pmOrdersCancelAllFailed =>
      'Nem sikerült az összes megbízást törölni. Próbáld újra.';

  @override
  String get ordersCancelAll => 'Összes törlése';

  @override
  String get betHistoryTitle => 'Előrejelzési előzmények';

  @override
  String get betHistoryEmpty => 'Még nincs előrejelzés';

  @override
  String get betHistoryEmptyBody =>
      'A leadott, nyertes és vesztes előrejelzéseid itt jelennek meg.';

  @override
  String groupNoMatchesIn(String title) {
    return 'Nincs találat itt: $title';
  }

  @override
  String groupSearchIn(String title) {
    return 'Keresés itt: $title';
  }

  @override
  String get clearRulesTitle => 'Piaci szabályok';

  @override
  String get clearRulesUnavailable =>
      'A teljes kiértékelési szabályokat most nem sikerült betölteni. A pozíciót így is lezárhatod.';

  @override
  String get marketResolved => 'A piac eldőlt';

  @override
  String get slipDependsOnPosition => 'A nyitott pozíciódtól függ';

  @override
  String get slipEnterLimitPrice => 'Adj meg limitárat.';

  @override
  String get slipEnterStartEndPrices => 'Adj meg kezdő- és záróárat.';

  @override
  String get slipScaleMinOrders => 'A skálázáshoz legalább 2 megbízás kell.';

  @override
  String get slipTwapDurationRange =>
      'Az időtartamnak 5 perc és 7 nap között kell lennie.';

  @override
  String get slipEnterTriggerPrice => 'Adj meg aktiválási árat.';

  @override
  String get slipTpAboveEntry =>
      'A take-profitnak a belépési ár felett kell lennie.';

  @override
  String get slipTpBelowEntry =>
      'A take-profitnak a belépési ár alatt kell lennie.';

  @override
  String get slipSlBelowEntry =>
      'A stop-lossnak a belépési ár alatt kell lennie.';

  @override
  String get slipSlAboveEntry =>
      'A stop-lossnak a belépési ár felett kell lennie.';

  @override
  String get slipTrailingBelow100 =>
      '100%-nál kisebb követési távolságot adj meg.';

  @override
  String get slipEnterTrailingDistance => 'Adj meg követési távolságot.';

  @override
  String get slipEnterActivationPrice => 'Adj meg aktiválási árat.';

  @override
  String slipYouHold(String size, String coin, String value) {
    return 'Birtokodban: $size $coin ($value).';
  }

  @override
  String slipYouHoldNone(String coin) {
    return 'Nincs eladható $coin a birtokodban.';
  }

  @override
  String get slipWaitingForPrice => 'Várakozás az árra…';

  @override
  String slipAdvancedTitle(String side, String coin) {
    return '$side $coin · Speciális';
  }

  @override
  String get slipMarketOrder => 'Piaci megbízás';

  @override
  String get slipLimitOrder => 'Limitáras megbízás';

  @override
  String get slipReduceOnly => 'Csak csökkentés';

  @override
  String get slipTakeProfitStopLoss => 'Take profit / stop loss';

  @override
  String get slipPostOnly => 'Csak maker (post only)';

  @override
  String slipMaxSlippageSummary(String percent) {
    return 'Max. $percent% csúszás';
  }

  @override
  String get slipScaleOrder => 'Skálázott megbízás';

  @override
  String get slipStopLimit => 'Stop limit';

  @override
  String get slipStopMarket => 'Stop market';

  @override
  String get slipTakeLimit => 'Take limit';

  @override
  String get slipTakeMarket => 'Take market';

  @override
  String get slipTwapOrder => 'TWAP megbízás';

  @override
  String get slipScale => 'Skálázás';

  @override
  String get slipProtectPosition => 'Pozíció védelme';

  @override
  String get slipAttachTrailing => 'Követő stop hozzáadása';

  @override
  String get slipTrailingExplainLong =>
      'Követi a csúcsot, és eladja a pozíciót, ha az ár a megadott távolsággal esik. A megbízás teljesülésekor azonnal létrejön.';

  @override
  String get slipTrailingExplainShort =>
      'Követi a mélypontot, és visszavásárolja a pozíciót, ha az ár a megadott távolsággal emelkedik. A megbízás teljesülésekor azonnal létrejön.';

  @override
  String get slipPercent => 'Százalék';

  @override
  String get slipDistancePercent => 'Távolság (%)';

  @override
  String get slipDistance => 'Távolság';

  @override
  String get slipActivationPrice => 'Aktiválási ár';

  @override
  String get slipStartFollowingAtPrice => 'Követés indítása egy adott áron';

  @override
  String slipTrailingNotPlaced(String reason) {
    return 'A megbízás teljesült, de a követő stop nem jött létre: $reason';
  }

  @override
  String get slipCross => 'Cross';

  @override
  String get slipIsolated => 'Izolált';

  @override
  String slipMaxLeverage(String leverage) {
    return 'Max. ${leverage}x';
  }

  @override
  String get slipIsolatedOnly =>
      'Csak izolált fedezet. Ez a piac nem támogatja a cross fedezetet.';

  @override
  String slipHeld(String amount) {
    return 'Birtokban: $amount';
  }

  @override
  String get slipTotalMargin => 'Teljes fedezet';

  @override
  String get slipStartPrice => 'Kezdőár';

  @override
  String get slipEndPrice => 'Záróár';

  @override
  String get slipNumberOfOrders => 'Megbízások száma';

  @override
  String get slipTwapMinutes => 'Időtartam (perc, min. 5)';

  @override
  String get slipRandomizeTiming => 'Részmegbízások véletlenszerű időzítése';

  @override
  String get slipTriggerPrice => 'Aktiválási ár';

  @override
  String get slipPostOnlyOption => 'Csak maker (post-only, ALO)';

  @override
  String get slipReduceOnlyOption =>
      'Csak csökkentés (soha nem nyit új pozíciót)';

  @override
  String get slipTimeInForce => 'Érvényesség';

  @override
  String get slipAttachTpSl => 'Take-profit / stop-loss csatolása';

  @override
  String get slipTakeProfitPrice => 'Take-profit ár';

  @override
  String get slipStopLossPrice => 'Stop-loss ár';

  @override
  String get slipVerbBuys => 'vétel';

  @override
  String get slipVerbSells => 'eladás';

  @override
  String get slipVerbGoesLong => 'long';

  @override
  String get slipVerbGoesShort => 'short';

  @override
  String get slipMarginCross => 'cross';

  @override
  String get slipMarginIsolated => 'izolált';

  @override
  String slipLeverageSuffix(String leverage, String mode) {
    return ' ${leverage}x tőkeáttétellel, $mode fedezettel';
  }

  @override
  String get slipReduceSentence =>
      ' Csak csökkentheti a pozíciódat, újat soha nem nyit.';

  @override
  String get slipTpSlSentence =>
      ' Take-profit és stop-loss van csatolva, amelyek elérésükkor lezárják a pozíciót.';

  @override
  String slipAction(String verb, String coin, String leverage) {
    return '$coin $verb$leverage';
  }

  @override
  String slipSliceAction(String verb, String coin, String leverage) {
    return '$coin $verb részletekben$leverage';
  }

  @override
  String slipExplainMarket(String slippage, String action, String extra) {
    return 'Azonnal teljesül a legjobb elérhető áron, legfeljebb $slippage%-kal eltérve a jelenlegi ártól. Művelet: $action.$extra';
  }

  @override
  String get slipTifIoc => ' Ami nem teljesül azonnal, törlődik.';

  @override
  String get slipTifAlo =>
      ' Mindig csak a könyvben várakozik (post-only), így maker díjat fizet.';

  @override
  String get slipTifGtc =>
      ' A könyvben várakozik, amíg nem teljesül vagy nem törlöd.';

  @override
  String slipExplainLimit(String price, String action, String extra) {
    return '$price áron várakozik, és csak ezen vagy jobb áron teljesül. Művelet: $action.$extra';
  }

  @override
  String slipExplainScale(
      int count, String start, String end, String action, String extra) {
    return '$count limitáras megbízást helyez el $start és $end között elosztva. Mindegyik: $action.$extra';
  }

  @override
  String slipExplainTwap(int minutes, String action, String extra) {
    return 'A megbízást $minutes perc alatt kis piaci megbízásokra bontja, hogy az átlagárat kövesse. Művelet: $action.$extra';
  }

  @override
  String slipExplainStopMarket(
      String coin, String trigger, String action, String extra) {
    return 'Megvárja, amíg a(z) $coin ára eléri a(z) $trigger szintet, majd piaci megbízást küld. Művelet: $action.$extra';
  }

  @override
  String slipExplainStopLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return 'Megvárja, amíg a(z) $coin ára eléri a(z) $trigger szintet, majd limitáras megbízást ad le $limit áron. Művelet: $action.$extra';
  }

  @override
  String slipExplainTakeMarket(
      String coin, String trigger, String action, String extra) {
    return 'Nyereségrealizálás: amint a(z) $coin eléri a(z) $trigger szintet, piaci megbízás jön létre. Művelet: $action.$extra';
  }

  @override
  String slipExplainTakeLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return 'Nyereségrealizálás: amint a(z) $coin eléri a(z) $trigger szintet, limitáras megbízás jön létre $limit áron. Művelet: $action.$extra';
  }

  @override
  String get slipPositionValue => 'Pozíció értéke';

  @override
  String get slipEstLiquidation => 'Becsült likvidáció';

  @override
  String get slipNotional => 'Névérték';

  @override
  String get slipEstEntry => 'Becsült belépés';

  @override
  String get slipRange => 'Tartomány';

  @override
  String slipLegsCount(int count) {
    return '$count rész';
  }

  @override
  String get slipOver => 'Időtartam';

  @override
  String slipMinutesValue(int minutes) {
    return '$minutes perc';
  }

  @override
  String get slipTrigger => 'Aktiválás';

  @override
  String get slipLiqNoteCross =>
      'Becslés a számlád saját tőkéje, a tőkeáttételed és a Hyperliquid fenntartási fedezete alapján (a maximális tőkeáttételnél vett kezdeti fedezet fele). Más pozíciók, díjak és finanszírozás módosítják; a végső értéket a platform határozza meg a teljesülés után.';

  @override
  String get slipLiqNoteIsolated =>
      'Becslés a fedezeted, a tőkeáttételed és a Hyperliquid fenntartási fedezete alapján (a maximális tőkeáttételnél vett kezdeti fedezet fele). Díjak, finanszírozás és nagy pozícióméret-sávok módosítják; a végső értéket a platform határozza meg a teljesülés után.';

  @override
  String slipWideSpread(String percent) {
    return 'Széles árrés: $percent%. A piaci megbízások itt érezhetően a középártól eltérve teljesülhetnek.';
  }

  @override
  String slipCtaLimit(String side, String coin) {
    return '$coin $side limit leadása';
  }

  @override
  String slipCtaScale(int count, String side) {
    return '$count skálázott $side megbízás leadása';
  }

  @override
  String slipCtaTwap(int minutes) {
    return 'TWAP indítása · $minutes p';
  }

  @override
  String get slipCtaStop => 'Stop megbízás leadása';

  @override
  String get slipCtaTakeProfit => 'Take-profit leadása';

  @override
  String get closeMarketUnavailable =>
      'A piac nem érhető el. Próbáld újra később.';

  @override
  String get closeOrderDetailsUnavailable =>
      'Ehhez a piachoz nem érhetők el a megbízás részletei.';

  @override
  String closeTitle(String coin) {
    return '$coin zárása';
  }

  @override
  String closeNowPercent(int percent) {
    return '$percent% zárása most';
  }

  @override
  String get closeMarketCta => 'Piaci zárás leadása';

  @override
  String get closeLimitCta => 'Limitáras zárás leadása';

  @override
  String get closeStopMarketCta => 'Stop market zárás leadása';

  @override
  String get closeStopLimitCta => 'Stop limit zárás leadása';

  @override
  String get closeTakeMarketCta => 'Take market zárás leadása';

  @override
  String get closeTakeLimitCta => 'Take limit zárás leadása';

  @override
  String get closeTwapCta => 'TWAP zárás leadása';

  @override
  String get closeTwapMinutes => 'Időtartam (perc, 5 és 10080 között)';

  @override
  String get trailingClose => 'Zárás';

  @override
  String get trailingFollowsLowBuys =>
      'Követi a mélypontot, majd vásárol, ha az ár a követési távolsággal emelkedik.';

  @override
  String get trailingFollowsHighSells =>
      'Követi a csúcsot, majd elad, ha az ár a követési távolsággal esik.';

  @override
  String get trailingDistance => 'Követési távolság';

  @override
  String get trailingDistanceUsd => 'Távolság (USD)';

  @override
  String get trailingActivationPriceUsd => 'Aktiválási ár (USD)';

  @override
  String get trailingPlace => 'Követő stop leadása';

  @override
  String get hlOrdersEmpty =>
      'Nincs várakozó megbízás.\nAz azonnal nem teljesülő megbízások itt jelennek meg.';

  @override
  String get hlOrdersStop => 'Stop';

  @override
  String get hlOrdersReduceOnly => 'Csak csökkentés';

  @override
  String get hlOrdersTrailingStopMarket => 'Követő stop market';

  @override
  String get hlNoHistoryYet => 'Még nincsenek előzmények';

  @override
  String get hlClosePosition => 'Pozíció zárása';

  @override
  String get hlLongsPayShorts => 'A longok fizetnek a shortoknak';

  @override
  String get hlShortsPayLongs => 'A shortok fizetnek a longoknak';

  @override
  String get hlChartEntry => 'Belépés';

  @override
  String get hlChartLiq => 'Likv.';

  @override
  String hlChartYourEntry(String price) {
    return 'Belépésed $price';
  }

  @override
  String hlChartLiquidationCaption(String price) {
    return 'Likvidáció $price';
  }

  @override
  String get hlPositionYouPutIn => 'Befektetésed';

  @override
  String hlPositionLeverage(String leverage) {
    return '${leverage}x tőkeáttétel';
  }

  @override
  String get hlPositionNoLeverage => 'Nincs tőkeáttétel';

  @override
  String hlPositionWorthNow(String amount) {
    return 'Most $amount értékű';
  }

  @override
  String hlPositionProfit(String amount, String percent) {
    return 'Nyereség $amount ($percent)';
  }

  @override
  String hlPositionLoss(String amount, String percent) {
    return 'Veszteség $amount ($percent)';
  }

  @override
  String get hlChartTrail => 'Követés';

  @override
  String get hlChartStop => 'Stop';

  @override
  String get hlTakeProfit => 'Take profit';

  @override
  String get hlStopLoss => 'Stop loss';

  @override
  String get hlBuyLimit => 'Vételi limit';

  @override
  String get hlSellLimit => 'Eladási limit';

  @override
  String get hlOrderBookUnavailable => 'A megbízási könyv nem érhető el';

  @override
  String get hlOrderBook => 'Megbízási könyv';

  @override
  String get hlEmptyBook => 'Üres könyv';

  @override
  String get hlSpread => 'Árrés';

  @override
  String get hlRecentTrades => 'Legutóbbi ügyletek';

  @override
  String get hlWaitingNextTrade => 'Várakozás a következő ügyletre';

  @override
  String get hlMark => 'Jelölőár';

  @override
  String get hlOpenInterest => 'Nyitott kamat';

  @override
  String get hlFunding => 'Finanszírozás';

  @override
  String hlChartBoughtSize(String size) {
    return 'Vétel: $size';
  }

  @override
  String hlChartSoldSize(String size) {
    return 'Eladás: $size';
  }

  @override
  String get hlChartYouTraded => 'Itt kötöttél ügyletet';

  @override
  String get hlChartYouBought => 'Itt vettél';

  @override
  String get hlChartYouSold => 'Itt adtál el';

  @override
  String hlChartOpenedLong(String size) {
    return 'Long nyitva: $size';
  }

  @override
  String hlChartOpenedShort(String size) {
    return 'Short nyitva: $size';
  }

  @override
  String hlChartAddedLong(String size) {
    return 'Long bővítve: $size';
  }

  @override
  String hlChartAddedShort(String size) {
    return 'Short bővítve: $size';
  }

  @override
  String hlChartReducedLong(String size) {
    return 'Long csökkentve: $size';
  }

  @override
  String hlChartReducedShort(String size) {
    return 'Short csökkentve: $size';
  }

  @override
  String hlChartClosedLong(String size) {
    return 'Long zárva: $size';
  }

  @override
  String hlChartClosedShort(String size) {
    return 'Short zárva: $size';
  }

  @override
  String hlChartFlippedLong(String size) {
    return 'Átfordítva longba: $size';
  }

  @override
  String hlChartFlippedShort(String size) {
    return 'Átfordítva shortba: $size';
  }

  @override
  String hlChartLiquidatedSize(String size) {
    return 'Likvidálva: $size';
  }

  @override
  String get hlChartYouWentLong => 'Itt nyitottál longot';

  @override
  String get hlChartYouWentShort => 'Itt nyitottál shortot';

  @override
  String get hlChartYouClosedHere => 'Itt zártál';

  @override
  String get hlWithdrawalsUnavailable =>
      'A kivételek átmenetileg nem érhetők el. Próbáld újra később.';

  @override
  String get hlNoMarketsNow => 'Most nincs megjeleníthető piac';

  @override
  String hlChartFillTitle(String action, String coin, String price) {
    return '$action$coin $price áron';
  }

  @override
  String get ledgerSummaryOrder => 'Megbízás';

  @override
  String get ledgerSummaryReduceOnly => 'Csak csökkentés';

  @override
  String get ledgerSummaryTrailingDistance => 'Követési távolság';

  @override
  String get ledgerSummaryActivation => 'Aktiválás';

  @override
  String get ledgerSummaryImmediately => 'Azonnal';

  @override
  String get ledgerSummaryActivationFeeMax =>
      'Hálózati aktiválási díj (maximum)';

  @override
  String get ledgerActionMakeFundsAvailable => 'Pénz kivehetővé tétele';

  @override
  String get ledgerActionWithdrawToBitcoin =>
      'Kivétel a Ledger Bitcoin-tárcádba';

  @override
  String ledgerTrailingStopSubtitle(String side, String size) {
    return '$side · Követő stop · $size';
  }

  @override
  String get ledgerFiveMinuteMarkets => '5 perces piacok';

  @override
  String get builderSetAmount => 'Összeg megadása';

  @override
  String get builderOrderNotPlaced => 'A megbízást nem sikerült leadni.';

  @override
  String get builderBetNotPlaced => 'Az előrejelzést nem sikerült leadni.';

  @override
  String get builderMarketGone => 'Ez a piac már nem érhető el.';

  @override
  String get builderStepBuild => 'Portfólió összeállítása';

  @override
  String get builderStepAmounts => 'Összegek megadása';

  @override
  String get builderStepReview => 'Áttekintés és leadás';

  @override
  String get builderClearSearch => 'Keresés törlése';

  @override
  String get builderSearchCoinsStocks => 'Érmék és részvények keresése';

  @override
  String get builderNoMarketsNow => 'Most nincs piac.';

  @override
  String get builderNoMarketsFound => 'Nem található piac.';

  @override
  String get builderMarketsLoadFailed =>
      'Nem sikerült betölteni a piacokat. Próbáld újra később.';

  @override
  String get builderSelectMarkets => 'Piacok kiválasztása';

  @override
  String builderContinueSelected(int count) {
    return 'Tovább · $count kiválasztva';
  }

  @override
  String get builderChooseMarkets =>
      'Válassz piacokat a portfóliód összeállításához.';

  @override
  String get builderReviewPortfolio => 'Portfólió áttekintése';

  @override
  String builderEditAmountSemantics(String amount) {
    return 'Összeg szerkesztése, $amount';
  }

  @override
  String builderBuySpot(String coin) {
    return '$coin vétele · Spot';
  }

  @override
  String get builderRemoveMarket => 'Piac eltávolítása';

  @override
  String builderFailedCount(int count) {
    return '$count sikertelen. Részletek fent.';
  }

  @override
  String get builderAllPlaced => 'Minden le lett adva.';

  @override
  String builderAddToContinue(String amount) {
    return 'A folytatáshoz tölts fel $amount összeget.';
  }

  @override
  String builderPlacingProgress(int done, int total) {
    return 'Leadás: $done / $total';
  }

  @override
  String builderDoneOfTotal(int done, int total) {
    return '$done / $total';
  }

  @override
  String builderDepositTo(String pool) {
    return 'Befizetés ide: $pool';
  }

  @override
  String builderPlacePredictions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count előrejelzés leadása',
      one: '1 előrejelzés leadása',
    );
    return '$_temp0';
  }

  @override
  String builderPlaceOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count megbízás leadása',
      one: '1 megbízás leadása',
    );
    return '$_temp0';
  }

  @override
  String builderAvailableIn(String amount, String pool) {
    return '$amount elérhető itt: $pool';
  }

  @override
  String get importEnterXpub => 'Adj meg egy xPubot';

  @override
  String get importInvalidXpub =>
      'Érvénytelen kiterjesztett nyilvános kulcs formátum';

  @override
  String importAlreadyImported(String name) {
    return 'Ez a tárca már importálva van \"$name\" néven';
  }

  @override
  String get importEnterAddress => 'Adj meg egy Bitcoin-címet';

  @override
  String get importInvalidAddress => 'Érvénytelen Bitcoin-cím formátum';

  @override
  String get pdfNotTaxShort =>
      'Nem adóügyi dokumentum. Csak személyes tájékozódásra.';

  @override
  String pdfPage(String number) {
    return '$number. oldal';
  }

  @override
  String pdfPageOf(String number, String count) {
    return '$number. oldal / $count';
  }

  @override
  String get pdfTotalReceived => 'Összes fogadott';

  @override
  String get pdfTotalSent => 'Összes küldött';

  @override
  String get pdfNetFlow => 'Nettó áramlás';

  @override
  String get pdfOpeningBalance => 'Nyitóegyenleg';

  @override
  String pdfBefore(String date) {
    return '$date előtt';
  }

  @override
  String get pdfStartOfHistory => 'Az előzmények kezdete';

  @override
  String get pdfClosingBalance => 'Záróegyenleg';

  @override
  String get pdfOpeningPlusNet => 'Nyitóegyenleg plusz nettó áramlás';

  @override
  String get pdfFeesPaid => 'Fizetett díjak';

  @override
  String pdfPlusVenueFees(String amount) {
    return 'Plusz $amount platformdíj';
  }

  @override
  String get pdfInvestingRealizedPnl => 'Befektetés realizált eredménye';

  @override
  String get pdfPredictionsNet => 'Előrejelzések nettó';

  @override
  String get pdfSellsClaimsMinusBets =>
      'Eladások és átvételek mínusz előrejelzések';

  @override
  String get pdfPredictionsClaimed => 'Átvett előrejelzések';

  @override
  String pdfPlacedInBets(String amount) {
    return '$amount előrejelzésekben';
  }

  @override
  String get pdfLargestTransaction => 'Legnagyobb tranzakció';

  @override
  String get pdfSummary => 'Összefoglaló';

  @override
  String get pdfSummaryDesc =>
      'Időszaki összesítések, egyenlegek, díjak és realizált eredmények';

  @override
  String get pdfYearlyBreakdown => 'Éves bontás';

  @override
  String get pdfYearlyDesc => 'Éves és negyedéves összesítések kategóriánként';

  @override
  String get pdfPortfolioOverview => 'Portfólió-áttekintés';

  @override
  String get pdfPortfolioDesc =>
      'Tárcák megoszlása és tranzakciótípusok eloszlása';

  @override
  String get pdfActivityAnalysis => 'Tevékenységelemzés';

  @override
  String get pdfActivityDesc => 'Forgalmi minták és fő mutatók';

  @override
  String get pdfActivityLedger => 'Tevékenységnapló';

  @override
  String get pdfLedgerDesc =>
      'Platformonkénti táblázatok az időszak összes tételéről';

  @override
  String get pdfActivityReport => 'Tevékenységi jelentés';

  @override
  String pdfPeriodRange(String from, String to) {
    return '$from – $to';
  }

  @override
  String get pdfGenerated => 'Készült';

  @override
  String get pdfWallets => 'Tárcák';

  @override
  String get pdfTransactions => 'Tranzakciók';

  @override
  String get pdfDays => 'Napok';

  @override
  String get pdfBtcPrice => 'BTC-ár';

  @override
  String get pdfExecutiveSummary => 'Vezetői összefoglaló';

  @override
  String get pdfContents => 'Tartalom';

  @override
  String pdfCoversOne(String venue) {
    return 'Tartalmazza: $venue.';
  }

  @override
  String pdfCoversMany(String list, String last) {
    return 'Tartalmazza: $list és $last.';
  }

  @override
  String get pdfYear => 'Év';

  @override
  String get pdfReceived => 'Fogadott';

  @override
  String get pdfReceivedUsd => 'Fogadott (USD)';

  @override
  String get pdfSent => 'Küldött';

  @override
  String get pdfSentUsd => 'Küldött (USD)';

  @override
  String get pdfTxs => 'Tx';

  @override
  String get pdfCategory => 'Kategória';

  @override
  String get pdfValueUsd => 'Érték (USD)';

  @override
  String get pdfShare => 'Arány';

  @override
  String get pdfAnnualSummary => 'Éves összefoglaló';

  @override
  String pdfQuarterlyBreakdown(String year) {
    return 'Negyedéves bontás ($year)';
  }

  @override
  String get pdfCategoryBreakdown => 'Kategóriabontás';

  @override
  String get pdfNotTaxTitle => 'Nem adóügyi dokumentum';

  @override
  String get pdfTaxAdvice =>
      'A joghatóságodban érvényes bevallási kötelezettségekkel kapcsolatban kérd képzett adószakértő tanácsát. A megjelenített tranzakcióértékek nem feltétlenül tükrözik a pontos fiat értéket az egyes tranzakciók időpontjában.';

  @override
  String get pdfNoActivity => 'Nincs tevékenység';

  @override
  String get pdfNet => 'Nettó';

  @override
  String get pdfWallet => 'Tárca';

  @override
  String pdfAsOf(String date) {
    return 'Állapot: $date';
  }

  @override
  String get pdfWalletAllocation => 'Tárcák megoszlása';

  @override
  String get pdfTransactionTypes => 'Tranzakciótípusok';

  @override
  String get pdfWalletBreakdown => 'Tárcabontás';

  @override
  String get pdfType => 'Típus';

  @override
  String get pdfBalance => 'Egyenleg';

  @override
  String get pdfAllocation => 'Megoszlás';

  @override
  String get pdfWalletTracked => 'Követett';

  @override
  String get pdfWalletHardware => 'Hardveres';

  @override
  String get pdfWalletWatchOnly => 'Csak megtekintés';

  @override
  String get pdfWalletStandard => 'Normál';

  @override
  String get pdfKeyMetrics => 'Fő mutatók';

  @override
  String get pdfMostActiveWallet => 'Legaktívabb tárca';

  @override
  String get pdfMostActiveMonth => 'Legaktívabb hónap';

  @override
  String get pdfLargestReceive => 'Legnagyobb fogadás';

  @override
  String get pdfLargestSend => 'Legnagyobb küldés';

  @override
  String get pdfMedianTx => 'Medián tranzakcióméret';

  @override
  String get pdfActiveMonths => 'Aktív hónapok';

  @override
  String get pdfActivityByDay => 'Tevékenység naponként';

  @override
  String pdfLedgerIntro(String from, String to) {
    return '$from – $to. A váltási és banki megbízások mindkét eszközt mutatják; az elszámolási átutalásaik külön jelennek meg.';
  }

  @override
  String get pdfLedgerContinued => 'Tevékenységnapló (folytatás)';

  @override
  String get pdfDate => 'Dátum';

  @override
  String get pdfMarket => 'Piac';

  @override
  String get pdfDetails => 'Részletek';

  @override
  String get pdfAmountUsd => 'Összeg (USD)';

  @override
  String get pdfAmount => 'Összeg';

  @override
  String get pdfRealizedPnl => 'Realizált eredmény';

  @override
  String get pdfFiatUsd => 'Fiat (USD)';

  @override
  String get pdfFee => 'Díj';

  @override
  String get pdfStatus => 'Állapot';

  @override
  String get pdfNoBalanceData => 'Nincs egyenlegadat';

  @override
  String get pdfWeekdaysShort => 'H,K,Sze,Cs,P,Szo,V';

  @override
  String get pdfVenueInvesting => 'Befektetés (Hyperliquid)';

  @override
  String get pdfVenuePredictions => 'Előrejelzések (Polymarket)';

  @override
  String get pdfOther => 'Egyéb';

  @override
  String pdfRowSent(String rail) {
    return '$rail küldés';
  }

  @override
  String pdfRowReceived(String rail) {
    return '$rail fogadás';
  }

  @override
  String pdfRowPurchase(String provider) {
    return '$provider vásárlás';
  }

  @override
  String pdfRowSwap(String provider) {
    return '$provider váltás';
  }

  @override
  String get pdfRowUnclaimedDeposit => 'Nem igényelt befizetés';

  @override
  String get pdfRowBankPurchase => 'Banki vásárlás';

  @override
  String get pdfRowBankWithdrawal => 'Banki kivétel';

  @override
  String get pdfRowBitcoinDeposit => 'Bitcoin befizetés';

  @override
  String get pdfRowPredictionsReceived => 'Előrejelzések fogadás';

  @override
  String get pdfRowPredictionsDeposit => 'Előrejelzések befizetés';

  @override
  String get pdfRowPredictionsWithdrawal => 'Előrejelzések kivétel';

  @override
  String get pdfRowPredictionsBuy => 'Előrejelzések vétel';

  @override
  String get pdfRowPredictionsSell => 'Előrejelzések eladás';

  @override
  String get pdfRowPredictionsClaim => 'Előrejelzések átvétel';

  @override
  String get pdfCatExchange => 'Váltás';

  @override
  String get pdfStatusConfirmed => 'Megerősítve';

  @override
  String get pdfStatusPending => 'Függőben';

  @override
  String get pdfStatusUnclaimed => 'Nem igényelt';

  @override
  String get pdfStatusCompleted => 'Befejezve';

  @override
  String get pdfStatusFilled => 'Teljesült';

  @override
  String get pdfStatusFailed => 'Sikertelen';

  @override
  String pdfFillsFees(int count, String fees) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count teljesülés',
      one: '1 teljesülés',
    );
    return '$_temp0, $fees díj';
  }

  @override
  String pdfEntriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tétel',
      one: '1 tétel',
    );
    return '$_temp0';
  }

  @override
  String pdfBtcPriceSuffix(String price) {
    return '. BTC-ár: $price';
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
    return '$entries, nettó $net';
  }

  @override
  String get pdfDisclaimer =>
      'Ez a jelentés csak személyes tájékozódásra szolgál. Nem adóügyi dokumentum, és hiányos vagy pontatlan lehet.';

  @override
  String pdfShareSubject(String disclaimer) {
    return 'kute tevékenységi jelentés. $disclaimer';
  }

  @override
  String get hlChartRangeMax => 'Max.';

  @override
  String get hlBookPrice => 'Ár';

  @override
  String get hlBookSize => 'Méret';

  @override
  String get hl24hHigh => '24 órás csúcs';

  @override
  String get hl24hLow => '24 órás mélypont';

  @override
  String get hl24hVolume => '24 órás forgalom';

  @override
  String hlFundingIn(int minutes) {
    return '$minutes p múlva';
  }

  @override
  String hlFundingRateLine(String payer, String hourly, String annual) {
    return '$payer $hourly/óra (≈ $annual évesítve)';
  }

  @override
  String get chartIndFundingNote => 'Long és short közti fizetések';

  @override
  String chartFundingNow(String hourly, String annual, String countdown) {
    return '$hourly/óra (≈ $annual évesítve) · $countdown';
  }

  @override
  String chartFundingCumulative(String value) {
    return 'Halmozott $value';
  }

  @override
  String get chartFundingEmpty => 'Nincs finanszírozás ezekre a napokra';

  @override
  String get chartFundingError => 'A finanszírozást nem sikerült betölteni';

  @override
  String get hlWideSpreadAck =>
      'Tudomásul veszem, hogy ezen a piacon most nagyon széles az árrés.';

  @override
  String hlTwapOver(String size, int minutes) {
    return 'TWAP · $size, $minutes p alatt';
  }

  @override
  String get ledgerNoPositionsYet => 'Még nincs pozíció';

  @override
  String get pdfFooterTagline => 'kute. Önkezelt Bitcoin-tárca.';

  @override
  String get psbtShareText => 'Írd alá ezt a tranzakciót';

  @override
  String get usdSendAddressUnsupported => 'Erre a címre nem küldhető dollár.';

  @override
  String get usdSendConvertedFromDollars => 'A dollárjaidból átváltva';

  @override
  String get polyPillTrending => 'Felkapott';

  @override
  String get polyPillBreaking => 'Friss hírek';

  @override
  String get polyPillNew => 'Új';

  @override
  String get polyPillLive => 'Élő';

  @override
  String get polyPillPolitics => 'Politika';

  @override
  String get polyPillSports => 'Sport';

  @override
  String get polyPillCrypto => 'Kripto';

  @override
  String get polyPillEconomy => 'Gazdaság';

  @override
  String get polyPillWorld => 'Világ';

  @override
  String get polyPillMore => 'Több';

  @override
  String get polySubAll => 'Összes';

  @override
  String get polySub5m => '5 perc';

  @override
  String get polySub15m => '15 perc';

  @override
  String get polySub1h => '1 óra';

  @override
  String get polySub4h => '4 óra';

  @override
  String get polySubDaily => 'Napi';

  @override
  String get polySubWeekly => 'Heti';

  @override
  String get polySubMonthly => 'Havi';

  @override
  String get polySubYearly => 'Éves';

  @override
  String get polySubPreMarket => 'Nyitás előtt';

  @override
  String get polySubFutures => 'Határidős';

  @override
  String get polySubFinance => 'Pénzügy';

  @override
  String get polyPillEsports => 'E-sport';

  @override
  String get polyPillGeopolitics => 'Geopolitika';

  @override
  String get polyPillTech => 'Tech';

  @override
  String get polyPillCulture => 'Kultúra';

  @override
  String get polyPillWeather => 'Időjárás';

  @override
  String get polyPillMentions => 'Említések';

  @override
  String get polyPillElections => 'Választások';

  @override
  String get polyPillArt => 'Művészet';

  @override
  String get polySubTargets => 'Célok';

  @override
  String get polySubInstitutions => 'Intézmények';

  @override
  String get polySubIndustry => 'Iparág';

  @override
  String get polySubProtocolMetrics => 'Protokollmutatók';

  @override
  String get polySubStocks => 'Részvények';

  @override
  String get polySubEarnings => 'Gyorsjelentések';

  @override
  String get polySubIndices => 'Indexek';

  @override
  String get polySubCommodities => 'Árucikkek';

  @override
  String get polySubForex => 'Deviza';

  @override
  String get polySubPrivates => 'Magáncégek';

  @override
  String get polySubAcquisitions => 'Felvásárlások';

  @override
  String get polySubIpos => 'IPO-k';

  @override
  String get polySubFedRates => 'Fed-kamatok';

  @override
  String get polySubPredictionMarkets => 'Előrejelzési piacok';

  @override
  String get polySubTreasuries => 'Állampapírok';

  @override
  String get polySubKpis => 'KPI-k';

  @override
  String get polySubTemperature => 'Hőmérséklet';

  @override
  String get polySubPrecipitation => 'Csapadék';

  @override
  String get polySubDrought => 'Aszály';

  @override
  String get polySubGlobal => 'Globális';

  @override
  String get polySubTornadoes => 'Tornádók';

  @override
  String get polySubHurricanes => 'Hurrikánok';

  @override
  String get polySubEarthquakes => 'Földrengések';

  @override
  String get polySubVolcanoes => 'Vulkánok';

  @override
  String get polySubPandemics => 'Járványok';

  @override
  String get polySportSoccer => 'Labdarúgás';

  @override
  String get polySportTennis => 'Tenisz';

  @override
  String get polySportCricket => 'Krikett';

  @override
  String get polySportBasketball => 'Kosárlabda';

  @override
  String get polySportBaseball => 'Baseball';

  @override
  String get polySportFootball => 'Amerikai futball';

  @override
  String get polySportHockey => 'Jégkorong';

  @override
  String get polySportRugby => 'Rögbi';

  @override
  String get polySportTableTennis => 'Asztalitenisz';

  @override
  String get polySportDarts => 'Darts';

  @override
  String get polySportVolleyball => 'Röplabda';

  @override
  String get polySportHandball => 'Kézilabda';

  @override
  String get polySportGolf => 'Golf';

  @override
  String get polySportCombat => 'Küzdősportok';

  @override
  String get polySportMotorsports => 'Motorsport';

  @override
  String get polySportCycling => 'Kerékpár';

  @override
  String get polySportChess => 'Sakk';

  @override
  String get polyDayTomorrow => 'Holnap';

  @override
  String get polyMoreTitle => 'Összes kategória';

  @override
  String get polyStatsTitle => 'Statisztika';

  @override
  String get polyStatEnds => 'Vége';

  @override
  String get polyStatEnded => 'Véget ért';

  @override
  String get polyRulesAndResolution => 'Szabályok és kiértékelés';

  @override
  String polyCardMoveToday(String move) {
    return '$move ma';
  }

  @override
  String polyCardMoreOutcomes(int count) {
    return '+$count további';
  }

  @override
  String polyCardMarkets(int count) {
    return '$count piac';
  }

  @override
  String polyCardVolume(String amount) {
    return '$amount forgalom';
  }

  @override
  String get polyCountSoFar => 'Eddigi szám';

  @override
  String get polyCountNow => 'Most';

  @override
  String get polyMapRepublican => 'Republikánus';

  @override
  String get polyMapDemocratic => 'Demokrata';

  @override
  String get polyMapIndependent => 'Független';

  @override
  String get polyMapNotRepublican => 'Nem republikánus';

  @override
  String get polyMapNotDemocratic => 'Nem demokrata';

  @override
  String polyMapRepublicansFavoured(int count, int total) {
    return 'A republikánusok vezetnek: $count/$total állam';
  }

  @override
  String polyMapDemocratsFavoured(int count, int total) {
    return 'A demokraták vezetnek: $count/$total állam';
  }

  @override
  String polyMapYesLeads(int count, int total) {
    return 'Az Igen vezet: $count/$total állam';
  }

  @override
  String get polyMapNoMarket => 'Nincs nyitott piac';

  @override
  String get polyMapChanceOfYes => 'Az Igen esélye';

  @override
  String get polyMapTapToBuild =>
      'Koppints az államokra, és állítsd össze a térképed';

  @override
  String get polyMapMostLikely => 'Legvalószínűbb térkép';

  @override
  String get polyMapYourMap => 'A te térképed';

  @override
  String get polyMapNoSuchMap => 'Ehhez a térképhez nincs piac';

  @override
  String get polyMapBackToMostLikely => 'Vissza a legvalószínűbb térképhez';

  @override
  String polyMapStatePick(String state, String side) {
    return '$state: $side a térképeden';
  }

  @override
  String get polyPillWatchlist => 'Figyelőlista';

  @override
  String get polyWatchlistAdd => 'Hozzáadás a figyelőlistához';

  @override
  String get polyWatchlistRemove => 'Eltávolítás a figyelőlistáról';

  @override
  String get hlWatchlistCreate => 'Figyelőlista létrehozása';

  @override
  String get hlWatchlistCreateHint =>
      'Válaszd ki a követett piacokat. A Befektetés ezekkel nyílik meg.';

  @override
  String get livestreamInMiniPlayer => 'Lejátszás a minilejátszóban';

  @override
  String polyLivePossession(String team) {
    return '$team birtokolja a labdát';
  }

  @override
  String get polyMomentumTitle => 'Lendület';

  @override
  String polyPressureLabel(String team) {
    return 'Nyomás: $team';
  }

  @override
  String polyPressureCaption(String points, String minutes) {
    return 'Csak a piaci árakból: a győzelmi esély $points ponttal nőtt $minutes perc alatt, változatlan állás mellett.';
  }

  @override
  String polyPressureCaptionTotals(String points, String minutes) {
    return 'Csak a piaci árakból: a győzelmi esély $points ponttal nőtt $minutes perc alatt, változatlan állás mellett, és a Felette ár is emelkedik.';
  }

  @override
  String polyMapsEarlier(String score) {
    return 'Korábbi pályák $score';
  }

  @override
  String get polyGameMoneyline => 'Győztes';

  @override
  String get polyGameSpread => 'Hendikep';

  @override
  String get polyGameTotal => 'Alatta-felette';

  @override
  String get polyMoreMarkets => 'További piacok';

  @override
  String get polyGroupHalves => 'Félidők';

  @override
  String get polyGroupQuarters => 'Negyedek';

  @override
  String get polySubStreams => 'Közvetítések';

  @override
  String polyGameInPlayDelay(String seconds) {
    return 'Amíg a meccs élőben zajlik, a megbízások $seconds mp-et várnak, mielőtt a könyvbe kerülnek.';
  }

  @override
  String get polyMarkerGoal => 'Gól';

  @override
  String get polyMarkerTouchdown => 'TD';

  @override
  String get polyMarkerFieldGoal => 'FG';

  @override
  String get polyMarkerScore => 'Pont';

  @override
  String get polyMarkerCorrection => 'Állás javítva';

  @override
  String get polyMarkerFinal => 'Vége';

  @override
  String polyMarkerFinalOn(String date) {
    return 'Vége · $date';
  }

  @override
  String polyKickoffToday(String time) {
    return 'Ma $time';
  }

  @override
  String polyKickoffTomorrow(String time) {
    return 'Holnap $time';
  }

  @override
  String polyPosEndsTodayAt(String time) {
    return 'Vége: ma $time';
  }

  @override
  String polyPosEndsTomorrowAt(String time) {
    return 'Vége: holnap $time';
  }

  @override
  String polyKickoffStartsInMinutes(int minutes) {
    return 'Kezdés $minutes perc múlva';
  }

  @override
  String get polyMarkerHalfTime => 'Félidő';

  @override
  String get polyMarkerSecondHalf => '2. félidő';

  @override
  String get polyMarkerFullTime => 'Rendes játékidő vége';

  @override
  String polyMarkerSet(String number) {
    return '$number. szett';
  }

  @override
  String polyMarkerMap(String number) {
    return '$number. pálya';
  }

  @override
  String polyMarkerMapWon(String number) {
    return '$number. pálya megnyerve';
  }

  @override
  String polyMarkerMapWonBy(String number, String team) {
    return '$number. pálya: $team';
  }

  @override
  String polyMarkerApprox(String label) {
    return '$label (az idő közelítő)';
  }

  @override
  String get livestreamMiniPlayer => 'Minilejátszó';

  @override
  String livestreamOnHost(String host) {
    return 'Élőben itt: $host';
  }

  @override
  String livestreamNowPlaying(String title) {
    return 'Most megy: $title';
  }

  @override
  String get hlPillTrending => 'Felkapott';

  @override
  String get hlKindAll => 'Összes';

  @override
  String get comboCombineTitle => 'Összevonás egy előrejelzésbe';

  @override
  String get comboCombineSubtitle =>
      'Egy összeg. Minden tételnek nyernie kell, a nagyobb kifizetésért.';

  @override
  String get comboStake => 'Összeg';

  @override
  String get comboGettingPrice => 'Ár lekérése';

  @override
  String get comboPaysIfAllWin => 'Akkor fizet, ha minden tétel nyer';

  @override
  String get comboMultiplier => 'Szorzó';

  @override
  String comboPriceValidFor(int seconds) {
    return 'Az ár $seconds mp-ig érvényes';
  }

  @override
  String get comboRefreshingPrice => 'Ár frissítése';

  @override
  String get comboGetNewPrice => 'Új ár kérése';

  @override
  String get comboNoPrice =>
      'Erre a kombira most nincs ár. Próbálj másik összeget vagy más tételeket.';

  @override
  String get comboPriceFailed => 'Nem sikerült árat lekérni. Próbáld újra.';

  @override
  String get comboTooManyPrices =>
      'Túl sok árat kértél. Várj egy percet, és próbáld újra.';

  @override
  String get comboPlace => 'Kombi leadása';

  @override
  String get comboPlaced => 'Kombi leadva';

  @override
  String comboPlacedBody(String amount) {
    return '$amount kifizetés, ha minden tétel nyer.';
  }

  @override
  String get comboSettling =>
      'A kombid elszámolás alatt van. Tovább ellenőrizzük.';

  @override
  String get comboDeclined =>
      'Az árat visszavonták, mielőtt a kombid teljesült volna. Semmit sem költöttél.';

  @override
  String get comboPriceChanged =>
      'Az ár megváltozott. Nézd meg az új árat, és erősítsd meg újra.';

  @override
  String get comboStillSettling =>
      'Egy korábbi kombi még elszámolás alatt van. Próbáld újra egy kicsit később.';

  @override
  String comboLegsLabel(int count) {
    return 'Kombi · $count tétel';
  }

  @override
  String stepUpReasonCombo(int count) {
    return '$count tételes kombid megerősítése';
  }

  @override
  String get stepUpReasonComboClose => 'Kombid zárásának megerősítése';

  @override
  String get combosTitle => 'Kombik';

  @override
  String get comboPotentialPayout => 'Lehetséges kifizetés';

  @override
  String get comboEstimatedValue => 'Becsült érték';

  @override
  String get comboEstimateNote =>
      'Becslés a tételek árai alapján. A pontos árat záráskor látod.';

  @override
  String comboLegsSettled(int settled, int total) {
    return '$settled / $total tétel elszámolva';
  }

  @override
  String get comboLegWon => 'Nyert';

  @override
  String get comboLegLost => 'Vesztett';

  @override
  String get comboLegOpen => 'Nyitott';

  @override
  String get comboLegVoid => 'Érvénytelen';

  @override
  String get comboLegs => 'Tételek';

  @override
  String get comboChartEstimate => 'Becsült érték az idő függvényében';

  @override
  String get comboChartUnavailable => 'Ehhez a kombihoz még nincs diagram';

  @override
  String get comboClose => 'Kombi zárása';

  @override
  String comboCloseFor(String amount) {
    return 'Ennyit kapsz: $amount';
  }

  @override
  String get comboCloseExact => 'Pontos összeg díjak után';

  @override
  String comboClosed(String amount) {
    return 'Kombi lezárva $amount értékben';
  }

  @override
  String get comboNoBuyers =>
      'Erre a kombira most senki sem vásárol. Próbáld újra később.';

  @override
  String comboClaim(String amount) {
    return '$amount átvétele';
  }

  @override
  String get comboLost => 'Ez a kombi vesztett';

  @override
  String get hlOrdersEndedTitle => 'A Hyperliquid lezárta';

  @override
  String get hlOrderEndedMargin =>
      'Törölve: nem volt elég fedezet a nyitva tartásához.';

  @override
  String get hlOrderEndedReduceOnly =>
      'Törölve: csak egy már nem létező pozíciót csökkenthetett volna.';

  @override
  String get hlOrderEndedSibling =>
      'Törölve: a hozzá tartozó take-profit vagy stop-loss teljesült.';

  @override
  String get hlOrderEndedOiCap =>
      'Törölve: ez a piac elérte a nyitottkamat-limitjét.';

  @override
  String get hlOrderEndedDelisted => 'Törölve: ezt a piacot kivezették.';

  @override
  String get hlOrderEndedLiquidated => 'Törölve: a pozíciót likvidálták.';

  @override
  String get hlOrderEndedSelfTrade =>
      'Törölve: egy másik saját megbízásoddal kötött volna ügyletet.';

  @override
  String get hlOrderEndedScheduled => 'Ütemezett törlés miatt törölve.';

  @override
  String get hlOrderEndedTriggered =>
      'Aktiválva: az ár elérte a szintet, és a megbízás elküldésre került.';

  @override
  String get hlOrderEndedRejected => 'A Hyperliquid elutasította.';

  @override
  String get hlOrderEndedOther => 'A Hyperliquid lezárta.';

  @override
  String hlBannerFilled(String coin) {
    return '$coin megbízás teljesült';
  }

  @override
  String hlBannerTakeProfit(String coin) {
    return '$coin take-profit aktiválva';
  }

  @override
  String hlBannerStopLoss(String coin) {
    return '$coin stop-loss aktiválva';
  }

  @override
  String hlBannerTriggered(String coin) {
    return '$coin feltételes megbízás elküldve';
  }

  @override
  String hlBannerLiquidated(String coin) {
    return 'A(z) $coin pozíciódat likvidálták';
  }

  @override
  String hlBannerLiquidationRisk(String coin, String distance, String price) {
    return 'A(z) $coin $distance távolságra van a likvidációs árától ($price). Adj hozzá fedezetet, vagy csökkentsd a pozíciót.';
  }

  @override
  String hlBannerFunding(String coin, String amount) {
    return 'A(z) $coin finanszírozása magas: a pozíciód naponta kb. $amount összeget fizet.';
  }

  @override
  String hlBannerOrderCancelled(String coin, String reason) {
    return '$coin megbízás: $reason';
  }

  @override
  String hlNextFundingPay(String time, String amount) {
    return 'Következő finanszírozás $time múlva: kb. $amount összeget fizetsz';
  }

  @override
  String hlNextFundingReceive(String time, String amount) {
    return 'Következő finanszírozás $time múlva: kb. $amount összeget kapsz';
  }

  @override
  String hlMinutesShort(int count) {
    return '$count perc';
  }

  @override
  String hlBannerTakeProfitNear(String coin, String distance, String price) {
    return 'A(z) $coin $distance távolságra van a take-profit áradtól ($price).';
  }

  @override
  String hlBannerStopLossNear(String coin, String distance, String price) {
    return 'A(z) $coin $distance távolságra van a stop-loss áradtól ($price).';
  }

  @override
  String get hlLayerPressure => 'Vételi/eladási nyomás';

  @override
  String get hlLayerPressureNote => 'Az elmúlt 5 percben vett és eladott arány';

  @override
  String get hlLayerBigTrades => 'Nagy ügyletek';

  @override
  String get hlLayerBigTradesNote =>
      'Szokatlanul nagy ügyletek a diagram megnyitása óta';

  @override
  String get hlLayerOi => 'Nyitott kamat jelzés';

  @override
  String get hlLayerOiNote =>
      'A diagramon 10 perc után jelenik meg, ha élesen változik';

  @override
  String get hlLayerCrowd => 'Előrejelzési szintek';

  @override
  String get hlLayerCrowdNote =>
      'Egy ár elérésének esélye az Előrejelzések alapján';

  @override
  String get hlLayerMacro => 'Fed- és inflációs dátumok';

  @override
  String get hlLayerMacroNote =>
      'Következő Fed-döntés és amerikai inflációs jelentés';

  @override
  String hlChartCrowdLevel(String percent, String date) {
    return '$percent eddig: $date';
  }

  @override
  String get hlChartFedDecision => 'Fed-döntés';

  @override
  String get hlChartUsInflation => 'Amerikai infláció';

  @override
  String hlChartOiRising(String percent, int minutes) {
    return 'Nyitott kamat emelkedik: $percent $minutes perc alatt';
  }

  @override
  String hlChartOiFalling(String percent, int minutes) {
    return 'Nyitott kamat csökken: $percent $minutes perc alatt';
  }

  @override
  String get hlMarginAdd => 'Fedezet hozzáadása';

  @override
  String get hlMarginRemove => 'Fedezet elvétele';

  @override
  String get hlMarginAddExplain =>
      'Több fedezettel a likvidációs ár távolabb kerül. Az elérhető készpénzedből származik.';

  @override
  String get hlMarginRemoveExplain =>
      'Kevesebb fedezettel a likvidációs ár közelebb kerül. Visszakerül az elérhető készpénzedbe.';

  @override
  String hlMarginCanAdd(String amount) {
    return 'Elérhető: $amount';
  }

  @override
  String hlMarginCanRemove(String amount) {
    return 'Elvehető: $amount';
  }

  @override
  String get hlMarginLeverageAfter => 'Tőkeáttétel utána';

  @override
  String get hlMarginTooMuch => 'Ez több, mint amennyit mozgathatsz.';

  @override
  String get hlMarginAdded => 'Fedezet hozzáadva';

  @override
  String get hlMarginRemoved => 'Fedezet elvéve';

  @override
  String hlMarginStepUp(String coin) {
    return 'Fedezet módosítása: $coin';
  }

  @override
  String get hlPositionMoney => 'A pénzed a pozícióban';

  @override
  String get hlIfYouCloseNow => 'Ha most zárod';

  @override
  String get hlMargin => 'Fedezet';

  @override
  String get hlPositionSizeExplain =>
      'A pozícióméret az az összeg, amelyet a tőkeáttételed mozgat, nem a pénzed. Záráskor visszakapod a fedezetet a nyereséggel vagy veszteséggel együtt.';

  @override
  String get hlLiquidation => 'Likvidáció';

  @override
  String hlLiqAway(String percent) {
    return '$percent távolságra';
  }

  @override
  String get hlNoLiquidationPrice => 'Nincs likvidációs ár';

  @override
  String get hlMarginModeAdd => 'Hozzáadás';

  @override
  String get hlMarginModeRemove => 'Elvétel';

  @override
  String hlMarginAddTitle(String coin) {
    return 'Fedezet hozzáadása: $coin';
  }

  @override
  String hlMarginRemoveTitle(String coin) {
    return 'Fedezet elvétele: $coin';
  }

  @override
  String hlMarginAddSummary(String amount) {
    return '$amount kerül a Befektetés egyenlegedből ebbe a pozícióba.';
  }

  @override
  String hlMarginRemoveSummary(String amount) {
    return '$amount kerül vissza ebből a pozícióból a Befektetés egyenlegedbe.';
  }

  @override
  String hlMarginLiqMoves(String from, String to) {
    return 'A likvidációs ár: $from → $to.';
  }

  @override
  String hlMarginCashMoves(String from, String to) {
    return 'A Befektetés egyenleged: $from → $to.';
  }

  @override
  String hlSlipChangesPosition(String coin) {
    return 'Ez a nyitott $coin pozíciód tőkeáttételét és fedezeti módját is megváltoztatja.';
  }

  @override
  String hlSlipOiCapWarning(String coin) {
    return 'A(z) $coin elérte a nyitottkamat-limitjét. A pozíciót növelő megbízások elutasításra kerülhetnek; a csökkentés vagy zárás továbbra is működik.';
  }

  @override
  String get hlRejectTick =>
      'Az ár nem illeszkedik a piac árlépcsőihez. Próbálj kerekebb árat.';

  @override
  String get hlRejectMinNotional =>
      'A megbízásoknak legalább \$10 értékűnek kell lenniük.';

  @override
  String get hlRejectReduceOnly =>
      'Ez a megbízás csak csökkentheti a pozíciódat, de növelte volna. Lehet, hogy a pozíció már le van zárva.';

  @override
  String get hlRejectPostOnly =>
      'A post-only megbízás nem teljesülhet azonnal. Vidd távolabb az árat a piaci ártól.';

  @override
  String get hlRejectNoLiquidity =>
      'Ezen az áron nem volt ellenfél az ügylethez. Próbáld újra, vagy engedj nagyobb csúszást.';

  @override
  String get hlRejectTpsl =>
      'A take-profit vagy stop-loss ár a jelenlegi ár rossz oldalán van.';

  @override
  String get hlRejectOiCap =>
      'Ez a piac elérte a nyitottkamat-limitjét, ezért a pozíciónövelés szünetel. Csökkenteni vagy zárni továbbra is lehet.';

  @override
  String get hlRejectOracle => 'Ez az ár túl messze van a piaci ártól.';

  @override
  String amountMinimumInline(String amount) {
    return 'Minimum: $amount';
  }

  @override
  String get salSource => 'Forrás';

  @override
  String get portfolioStatVolume => 'Kereskedett forgalom';

  @override
  String get portfolioStatTrades => 'Ügyletek';

  @override
  String get investingDeposit => 'Befektetési befizetés';

  @override
  String get predictionsDeposit => 'Előrejelzési befizetés';

  @override
  String get walletActionsTitle => 'Pénzügyi központ';

  @override
  String portfolioCategoryShare(String percent) {
    return '$percent az összesből';
  }

  @override
  String get shareHeaderLabel => 'Küldés barátnak';

  @override
  String get bragPositionAction => 'Dicsekedj ezzel a pozícióval';

  @override
  String get bragPositionActionSub => 'Kártya az eredményeddel';

  @override
  String get bragPortfolioAction => 'Dicsekedj a portfólióddal';

  @override
  String get bragBarLabel => 'Oszd meg és dicsekedj';

  @override
  String get bragPortfolioBarLabel => 'Oszd meg a portfóliód';

  @override
  String get bragPnlBarLabel => 'Oszd meg a nyereséged';

  @override
  String get bragMyPnl => 'Az én nyereségem';

  @override
  String bragShareText(String title, String link) {
    return '$title a Kute-ban $link';
  }

  @override
  String get bragMyPortfolio => 'Az én portfólióm';

  @override
  String bragHoldingsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count további',
      one: '+$count további',
    );
    return '$_temp0';
  }

  @override
  String get bragCodeLabel => 'Kód';

  @override
  String get bragSinceYouBought => 'Vétel óta';

  @override
  String get bragAboutIt => 'Dicsekedj vele';

  @override
  String get positionShareCardSub =>
      'Küldd el a piacot, vagy dicsekedj az eredményeddel';

  @override
  String get recoverYourAccountTitle => 'Fiókod helyreállítása';

  @override
  String get barNeedAmount => 'Adj meg egy összeget';

  @override
  String get barNeedLowerAmount => 'Csökkentsd az összeget';

  @override
  String get barNeedRaiseAmount => 'Növeld az összeget';

  @override
  String get barNeedRecipient => 'Add meg a címzettet';

  @override
  String get barNeedNetwork => 'Válassz hálózatot';

  @override
  String get barNeedCoin => 'Válassz érmét';

  @override
  String get barNeedAddress => 'Illessz be egy címet';

  @override
  String get barNeedValidAddress => 'Ellenőrizd a címet';

  @override
  String get barNeedTick => 'A folytatáshoz pipáld ki a négyzetet';

  @override
  String get barNeedPin => 'Add meg a 6 jegyű PIN-kódodat';

  @override
  String get barNeedPinAgain => 'Add meg újra a PIN-kódot';

  @override
  String get barNeedPinCreate => 'Létrehozás';

  @override
  String get barNeedName => 'Adj meg egy nevet';

  @override
  String get barNeedCode => 'Adj meg egy kódot';

  @override
  String get barNeedPhrase => 'Add meg a 12 szavadat';

  @override
  String get passkeyChoiceHaveWallet => 'Már van tárcám';

  @override
  String get startLogIn => 'Bejelentkezés';

  @override
  String get logInChoiceDescription =>
      'Válaszd ki, hogyan nyitod meg a tárcádat.';

  @override
  String get logInWithWords => 'A 12 szavad használata';

  @override
  String get barNeedPublicKey => 'Illessz be egy nyilvános kulcsot';

  @override
  String get barNeedNote => 'Írj egy jegyzetet';

  @override
  String get barNeedFee => 'Válassz díjat';

  @override
  String get barNeedPrice => 'Ár lekérése…';

  @override
  String get barNeedOption => 'Válassz egy lehetőséget';

  @override
  String get barNeedWallet => 'Válassz tárcát';

  @override
  String get barNeedCheckAmount => 'Ellenőrizd az összeget';

  @override
  String get barNeedWait => 'Egy pillanat…';

  @override
  String get searchPredictionsOrManageAi =>
      'Keress előrejelzést, vagy kezeld AI-jal';

  @override
  String get searchInvestmentsOrManageAi =>
      'Keress befektetést, vagy kezeld AI-jal';

  @override
  String get searchOrManageAi => 'Keress, vagy kezeld AI-jal';

  @override
  String get connectOwnAiTitle => 'Kapcsold be a saját AI-odat';

  @override
  String get connectOwnAiSubtitle =>
      'Hagyd, hogy a Claude, a ChatGPT vagy a Grok kezelje a tárcádat';

  @override
  String get financialHubAndSettings => 'Pénzügyi központ és beállítások';

  @override
  String get portfolioStatsActive => 'Aktív';

  @override
  String get portfolioStatsHistoric => 'Előzmények';

  @override
  String get portfolioStatAtStake => 'Lekötött összeg';

  @override
  String get portfolioProfitLoss => 'Nyereség';

  @override
  String slipCtaAddTo(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'long pozíció növelése · $amount',
        'other': 'short pozíció növelése · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaReduce(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'long pozíció csökkentése · $amount',
        'other': 'short pozíció csökkentése · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaClose(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'long pozíció zárása',
        'other': 'short pozíció zárása',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaFlip(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Átfordítás long irányba · $amount',
        'other': 'Átfordítás short irányba · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionAdds(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Van egy $size $coin long pozíciód — ez növeli',
        'other': 'Van egy $size $coin short pozíciód — ez növeli',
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
            'Van egy $size $coin long pozíciód — ez $remaining $coin méretre csökkenti',
        'other':
            'Van egy $size $coin short pozíciód — ez $remaining $coin méretre csökkenti',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionCloses(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Van egy $size $coin long pozíciód — ez lezárja',
        'other': 'Van egy $size $coin short pozíciód — ez lezárja',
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
            'Van egy $size $coin long pozíciód — ez lezárja, és nyit egy $remainder $coin short pozíciót',
        'other':
            'Van egy $size $coin short pozíciód — ez lezárja, és nyit egy $remainder $coin long pozíciót',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptAddedTo(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'long pozíció növelve',
        'other': 'short pozíció növelve',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptReduced(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'long pozíció csökkentve · $size $coin',
        'other': 'short pozíció csökkentve · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptClosed(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'long pozíció zárva',
        'other': 'short pozíció zárva',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptFlipped(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Átfordítva long irányba · $size $coin',
        'other': 'Átfordítva short irányba · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String get investmentsTotal => 'Befektetések összesen';

  @override
  String oneBalanceMovingTo(String amount, String venue) {
    return '$amount úton ide: $venue';
  }

  @override
  String oneBalanceComingBack(String amount, String venue) {
    return '$amount visszaúton innen: $venue';
  }

  @override
  String oneBalanceWaitingToWithdraw(String amount) {
    return '$amount nem elérhető, amíg a kiegyenlítés be nem fejeződik';
  }

  @override
  String oneBalanceIncoming(String amount) {
    return 'Beérkező: $amount';
  }

  @override
  String slipAddToInvestments(String amount) {
    return '$amount hozzáadása a Dollárhoz';
  }

  @override
  String slipCtaSideCoin(String side, String coin) {
    return '$side $coin';
  }

  @override
  String slipCtaSideMinimum(String side, String coin) {
    return '$side minimum: $coin';
  }

  @override
  String slipCtaSideAmount(String side, String amount) {
    return '$side $amount';
  }

  @override
  String betPlaceOnSide(String side) {
    return 'Minimum erre: $side';
  }

  @override
  String betAmountOnSide(String amount, String side) {
    return '$amount erre: $side';
  }

  @override
  String slipAddThenOrder(String amount, String order) {
    return '$amount hozzáadása · $order';
  }

  @override
  String slipShortOfMinimum(String amount) {
    return '$amount hiányzik a minimumhoz';
  }

  @override
  String slipAddsToYourPosition(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Növeli a Long pozíciódat',
        'other': 'Növeli a Short pozíciódat',
      },
    );
    return '$_temp0';
  }

  @override
  String betSlipPaysIfYouWin(String side, String amount) {
    return '$side · $amount kifizetés, ha nyersz';
  }

  @override
  String get slipMoveFee => 'Átvezetési díj';

  @override
  String get slipMoveFromDollars => 'Átvezetés a Dollárból';

  @override
  String get slipMoveFromBitcoin => 'Átvezetés a Bitcoinból';

  @override
  String get slipMoveFromInvesting => 'Átvezetés a Befektetésből';

  @override
  String get slipMoveFromPredictions => 'Átvezetés az Előrejelzésekből';

  @override
  String get addMoneyToInvestments => 'Pénz hozzáadása a Dollárhoz';

  @override
  String get depositFromSpendingWallet => 'A költési tárcád';

  @override
  String depositFromSpendingWalletWithBalance(String amount) {
    return 'A költési tárcád · $amount';
  }

  @override
  String get depositFromAnotherWalletSubtitle =>
      'Kérj egy címet, ahová dollárt küldhetsz';

  @override
  String get portfolioStatOpenPnl => 'Nyitott nyereség';

  @override
  String multiMoveSendTitle(String amount) {
    return '$amount küldése';
  }

  @override
  String multiMoveTitle(String amount, String destination) {
    return '$amount mozgatása ide: $destination';
  }

  @override
  String multiMoveDeliveredRemaining(String delivered, String remaining) {
    return '$delivered megérkezett · $remaining hátravan';
  }

  @override
  String get activityPartlyDone => 'Részben kész';

  @override
  String multiMoveStillIn(String amount, String place) {
    return '$amount még itt van: $place';
  }

  @override
  String multiMovePurchaseWaiting(String amount, String balance) {
    return '$amount a(z) $balance egyenlegeden van. Koppints, hogy áthelyezd Bitcoinba';
  }

  @override
  String multiMoveSendWaiting(String amount, String balance) {
    return '$amount a(z) $balance egyenlegeden van. A küldés nem ment végbe';
  }

  @override
  String get usdReceiveDepositNow => 'Befizetés most';

  @override
  String get usdReceiveFromYourWallet => 'A tárcádból';

  @override
  String get usdReceiveFromAnotherWallet => 'Másik tárcából vagy tőzsdéről';

  @override
  String get receiveAnotherCrypto => 'Másik kripto';

  @override
  String anotherCryptoCoinsAndMore(String coins) {
    return '$coins és mások';
  }

  @override
  String anotherCryptoCoinsPair(String first, String second) {
    return '$first és $second';
  }

  @override
  String get usdWithdrawToYourWallet => 'A tárcádba';

  @override
  String get usdWithdrawToAnotherWallet => 'Másik tárcába vagy tőzsdére';

  @override
  String get usdWithdrawNow => 'Kivétel most';

  @override
  String slipStepAddingToInvestments(String amount) {
    return '$amount hozzáadása a Dollárhoz';
  }

  @override
  String get slipStepPreparingPrediction => 'Előkészítjük a tippedet';

  @override
  String get slipStepPreparingOrder => 'Előkészítjük a megbízásodat';

  @override
  String slipStepPlacingBet(String amount, String side) {
    return '$amount feltétele erre: $side';
  }

  @override
  String slipStepOpeningOrder(String amount, String side, String market) {
    return '$amount $side $market nyitása';
  }

  @override
  String get slipStepTakingLonger =>
      'A vártnál tovább tart. Még egy kis türelem, mindjárt kész.';

  @override
  String slipFundingReadyToPlace(String amount) {
    return 'A(z) $amount a Dollárban van. Koppints a megadáshoz.';
  }

  @override
  String get slipFundingBitcoinBack =>
      'A Dollárhoz adás nem sikerült. A bitcoinod visszaérkezik.';

  @override
  String get slipFundingPriceMoved => 'Az ár túl gyorsan mozdult.';

  @override
  String get slipFundingRoundClosed =>
      'Ez a kör lezárult, mielőtt a pénzed megérkezett.';

  @override
  String slipFundingRoundPriceMoved(String price) {
    return 'Az ár $price lett, amíg a pénzed úton volt.';
  }

  @override
  String slipFundingRoundEnded(String amount) {
    return 'Ez a kör véget ért, amíg a pénzed úton volt. A(z) $amount az Előrejelzésekben van.';
  }

  @override
  String slipFundingInPredictions(String amount) {
    return 'A(z) $amount az Előrejelzésekben van. Koppints az újrapróbáláshoz.';
  }

  @override
  String slipFundingInInvesting(String amount) {
    return 'A(z) $amount a Befektetésben van. Koppints az újrapróbáláshoz.';
  }

  @override
  String hlMarginStepAdding(String amount, String coin) {
    return '$amount fedezet hozzáadása: $coin';
  }

  @override
  String hlMarginFundingReady(String amount) {
    return 'A(z) $amount a Dollárban van. Koppints a fedezet hozzáadásához.';
  }

  @override
  String get positionProtectIt => 'Védd meg';

  @override
  String hlRiskLiquidationLong(String market, String price, String amount) {
    return 'Ha a(z) $market $price szintre esik, ez a pozíció lezárul, és $amount a veszteséged.';
  }

  @override
  String hlRiskLiquidationShort(String market, String price, String amount) {
    return 'Ha a(z) $market $price szintre emelkedik, ez a pozíció lezárul, és $amount a veszteséged.';
  }

  @override
  String polyRiskOutcome(String outcome, String cost, String payout) {
    return 'Ha a(z) $outcome veszít, $cost a veszteséged; ha nyer, $payout összeget kapsz.';
  }

  @override
  String moneyStepMovingFrom(String amount, String source) {
    return '$amount áthelyezése innen: $source';
  }

  @override
  String moneyStepMovedFrom(String amount, String source) {
    return '$amount áthelyezve innen: $source';
  }

  @override
  String moneyStepMovingFromTo(
      String amount, String source, String destination) {
    return '$amount áthelyezése: $source → $destination';
  }

  @override
  String moneyStepMovedFromTo(
      String amount, String source, String destination) {
    return '$amount áthelyezve: $source → $destination';
  }

  @override
  String moneyStepMoveFailed(String amount, String source) {
    return '$amount nem mozdult innen: $source';
  }

  @override
  String moneyStepFellBack(String source, String via) {
    return 'Foglalt az útvonal ($source), kerülő ezen át: $via';
  }

  @override
  String moneyStepViaDollars(String source, String via) {
    return 'Kerülő ezen át: $via ($source)';
  }

  @override
  String moneyStepRouteUnavailable(String source, String via) {
    return 'Az útvonal nem érhető el ($source), kerülő ezen át: $via';
  }

  @override
  String moneyStepTooSmallDirect(String source, String via) {
    return 'Túl kis összeg a közvetlen úthoz ($source), kerülő ezen át: $via';
  }

  @override
  String multiMoveOrderWaiting(String amount, String balance) {
    return '$amount a(z) $balance egyenlegeden van. A megbízás nem ment végbe';
  }

  @override
  String get moneyStepConverting => 'Átváltás pUSD-re';

  @override
  String get moneyStepConverted => 'Átváltva pUSD-re';

  @override
  String moneyStepGathering(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Várakozás, amíg minden megérkezik',
      two: 'Várakozás, amíg mindkettő megérkezik',
    );
    return '$_temp0';
  }

  @override
  String moneyStepGathered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Minden megérkezett',
      two: 'Mindkettő megérkezett',
    );
    return '$_temp0';
  }

  @override
  String moneyStepMovingTwo(
      String amount1, String source1, String amount2, String source2) {
    return '$amount1 mozgatása innen: $source1, és $amount2 innen: $source2';
  }

  @override
  String moneyStepMovingMany(String amount, int count) {
    return '$amount mozgatása $count egyenlegből';
  }

  @override
  String get moneyStepApproving => 'Költés jóváhagyása';

  @override
  String get moneyStepApproved => 'Költés jóváhagyva';

  @override
  String get moneyStepConfirming => 'Egyenleg megerősítése';

  @override
  String get moneyStepConfirmed => 'Egyenleg megerősítve';

  @override
  String get moneyStepCrediting => 'Jóváírás a kereskedési egyenlegre';

  @override
  String get moneyStepCredited => 'Jóváírva a kereskedési egyenlegre';

  @override
  String moneyStepBuying(String amount) {
    return '$amount áthelyezése Bitcoinba';
  }

  @override
  String moneyStepBought(String amount) {
    return '$amount áthelyezve Bitcoinba';
  }

  @override
  String get moneyStepArriving => 'Érkezik ide: Bitcoin';

  @override
  String get moneyStepArrived => 'Megérkezett ide: Bitcoin';

  @override
  String moneyStepSending(String amount) {
    return '$amount küldése';
  }

  @override
  String moneyStepSent(String amount) {
    return '$amount elküldve';
  }

  @override
  String moneyStepCompact(String source, String destination, String amount) {
    return '$source → $destination · $amount';
  }

  @override
  String moneyJourneyAt(String place) {
    return 'Itt: $place';
  }

  @override
  String moneyJourneyArrived(int count, int total) {
    return '$count/$total megérkezett';
  }

  @override
  String get moneyJourneyPlaced => 'Elhelyezve!';

  @override
  String cctpRefundReturnedTo(String network, String address) {
    return 'Visszatérítve a(z) $network címedre: $address.';
  }

  @override
  String get cctpRefundMoveWithWallet =>
      'Az áthelyezéséhez használj egy MetaMaskhoz hasonló tárcát ugyanazzal a helyreállítási kifejezéssel.';

  @override
  String get cctpRefundContactSupport =>
      'Az áthelyezéséhez fordulj az ügyfélszolgálathoz.';

  @override
  String get portfolioSectionPnlCharts => 'Nyereség';

  @override
  String get portfolioSectionBalances => 'Pozíciók';

  @override
  String balanceChangePastWeek(String change) {
    return '$change az elmúlt héten';
  }

  @override
  String balanceChangePastMonth(String change) {
    return '$change az elmúlt hónapban';
  }

  @override
  String balanceChangePast3Months(String change) {
    return '$change az elmúlt 3 hónapban';
  }

  @override
  String balanceChangePastYear(String change) {
    return '$change az elmúlt évben';
  }

  @override
  String balanceChangeAllTime(String change) {
    return '$change összesen';
  }

  @override
  String balanceChangeSince(String change, String date) {
    return '$change $date óta';
  }

  @override
  String balanceChangeBetween(String change, String start, String end) {
    return '$change, $start – $end';
  }

  @override
  String get balanceNoChangePastWeek => 'Nincs változás az elmúlt héten';

  @override
  String get balanceNoChangePastMonth => 'Nincs változás az elmúlt hónapban';

  @override
  String get balanceNoChangePast3Months =>
      'Nincs változás az elmúlt 3 hónapban';

  @override
  String get balanceNoChangePastYear => 'Nincs változás az elmúlt évben';

  @override
  String balanceNoChangeSince(String date) {
    return 'Nincs változás $date óta';
  }

  @override
  String balanceNoChangeBetween(String start, String end) {
    return 'Nincs változás, $start – $end';
  }

  @override
  String get balanceChartEmptyBitcoin =>
      'Az egyenleged alakulása itt jelenik meg, amint lesz bitcoinod';

  @override
  String get balanceChartEmptyDollars =>
      'Az egyenleged alakulása itt jelenik meg, amint lesz dollárod';

  @override
  String get chartPeriodPastDay => 'Elmúlt nap';

  @override
  String get chartPeriodPastWeek => 'Elmúlt hét';

  @override
  String get chartPeriodPastMonth => 'Elmúlt hónap';

  @override
  String get chartPeriodPast3Months => 'Elmúlt 3 hónap';

  @override
  String get chartPeriodPastYear => 'Elmúlt év';

  @override
  String get chartPeriodAllTime => 'Teljes időszak';

  @override
  String get chartNoChange => 'Nincs változás';

  @override
  String get pnlChartNoHistory =>
      'A nyereséged az első pozíciód után jelenik meg.';

  @override
  String get balanceChartNoHistory =>
      'Az egyenlegelőzményed az első tranzakcióddal kezdődik.';

  @override
  String get pnlChartEmpty =>
      'A nyereséged itt jelenik meg, amint befektetsz vagy előrejelzést adsz';

  @override
  String portfolioPositionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pozíció',
      one: '1 pozíció',
    );
    return '$_temp0';
  }

  @override
  String get portfolioBuyingPower => 'Befektethető';

  @override
  String get portfolioNoOpenPositions => 'Nincs nyitott pozíció';

  @override
  String portfolioRowShares(String shares, String price) {
    return '$shares egység · átl. $price';
  }

  @override
  String portfolioRowEntry(String price) {
    return 'belépés $price';
  }

  @override
  String get activityOnItsWay => 'Úton';

  @override
  String get investingTradfi => 'Hagyományos';

  @override
  String get purchaseShort => 'Vásárlás';

  @override
  String get categoryGroupDiscover => 'Felfedezés';

  @override
  String get categoryGroupMarkets => 'Piacok';

  @override
  String get categoryGroupTopics => 'Témák';

  @override
  String get categoryGroupTrendingNow => 'Most felkapott';

  @override
  String categoryStatMarkets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count piac',
      one: '1 piac',
    );
    return '$_temp0';
  }

  @override
  String get categoryStatMostActive => 'Legaktívabb';

  @override
  String get categoryStatToday => 'ma';

  @override
  String categoryStatVolToday(String amount) {
    return '$amount forgalom ma';
  }

  @override
  String categoryAllOf(String group) {
    return 'Összes: $group';
  }

  @override
  String get searchHomeMovingNow => 'Most mozog';

  @override
  String get searchHomeTrendingPredictions => 'Felkapott előrejelzések';

  @override
  String get barPickMarketGroup => 'Válassz piaccsoportot';

  @override
  String get barPickMarketGroupSub => 'vagy kérd meg Salt, hogy keressen egyet';

  @override
  String get barShareWithFriends => 'Küldés barátnak';

  @override
  String get barShareMarketSub => 'Küldd el a piacot vagy egy előrejelzést';

  @override
  String get barSharePositionSub => 'Küldd el a piacot vagy a pozíciódat';

  @override
  String get shareTheMarket => 'Piac küldése';

  @override
  String get shareTheMarketSub => 'Kapnak egy linket, hogy megnézzék';

  @override
  String get shareThisPosition => 'Pozíció küldése';

  @override
  String get shareThisPositionSub => 'A piac, és hogy hogyan állsz';

  @override
  String get sendThisPrediction => 'Küldd el ezt az előrejelzést';

  @override
  String get sendThisInvestment => 'Küldd el ezt a befektetést';

  @override
  String get sendThisPickSub => 'Megkapják a választásodat, leadásra készen';

  @override
  String sharePickOn(String outcome, String title) {
    return '$title: $outcome';
  }

  @override
  String get portfolioInvestedLabel => 'Befektetve';

  @override
  String get portfolioAvailableLabel => 'Elérhető';

  @override
  String get balanceNoHistoryTitle => 'Még nincs egyenlegelőzmény';

  @override
  String get balanceNoHistorySub => 'Az első tranzakcióddal kezdődik.';

  @override
  String balanceGoalLevel(int level) {
    return '$level. szint';
  }

  @override
  String get balanceLevelName0 => 'Kute Szundi';

  @override
  String get balanceLevelName1 => 'Kute Érme';

  @override
  String get balanceLevelName2 => 'Kute Oszlop';

  @override
  String get balanceLevelName3 => 'Kute Dobogó';

  @override
  String get balanceLevelName4 => 'Kute Aktatáska';

  @override
  String get balanceLevelName5 => 'Kute Széf';

  @override
  String get balanceLevelName6 => 'Kute Torony';

  @override
  String get balanceLevelName7 => 'Kute Rudak';

  @override
  String get balanceLevelName8 => 'Kute Halom';

  @override
  String get balanceLevelName9 => 'Kute Korona';

  @override
  String get balanceLevelName10 => 'Kute Legenda';

  @override
  String get balanceLevelName11 => 'A Kute grafikonjain túl';

  @override
  String balanceGoalProgress(int percent, String goal) {
    return '$percent% · cél: $goal';
  }

  @override
  String get balanceGoalsHeading => 'Célok';

  @override
  String get balanceGoalsTab => 'Célok';

  @override
  String get balanceLadderTitle => 'Szintek';

  @override
  String balanceLadderFrom(String amount) {
    return 'Legalább $amount';
  }

  @override
  String balanceLadderUnder(String amount) {
    return '$amount alatt';
  }

  @override
  String get balanceGoalNext => 'Következő cél';

  @override
  String balanceGoalToGo(String amount) {
    return 'Még $amount';
  }

  @override
  String balanceGoalChartLabel(String goal) {
    return 'Következő: $goal';
  }

  @override
  String balanceGoalMove(String amount) {
    return '$amount áthelyezése Dollárba';
  }

  @override
  String get balanceGoalMovePlain => 'Áthelyezés Dollárba';

  @override
  String balanceMilestonePassed(String amount) {
    return 'Túl vagy rajta: $amount';
  }

  @override
  String get balanceMilestonePassedLine =>
      'Bitcoin és dollár együtt. Sal úgy tesz, mintha semmi sem történt volna.';

  @override
  String get pnlNoHistoryTitle => 'Még nincs nyereség';

  @override
  String get pnlByVenue => 'Platformonként';

  @override
  String get portfolioPnlAllVenues => 'Összes';

  @override
  String portfolioOpenPnlNotCharted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pozíció nincs a grafikonon (nincs előzmény)',
      one: '1 pozíció nincs a grafikonon (nincs előzmény)',
    );
    return '$_temp0';
  }

  @override
  String portfolioHeroUp(String amount) {
    return '$amount plusz';
  }

  @override
  String portfolioHeroDown(String amount) {
    return '$amount mínusz';
  }

  @override
  String portfolioPnlYoureUp(String amount) {
    return '$amount pluszban vagy';
  }

  @override
  String portfolioPnlYoureDown(String amount) {
    return '$amount mínuszban vagy';
  }

  @override
  String get portfolioPnlFromClosed => 'Lezárt pozíciókból';

  @override
  String get portfolioPnlOnOpen => 'Nyitott pozíciókon';

  @override
  String get portfolioPnlByProduct => 'Termékenként';

  @override
  String get portfolioClosedPositions => 'Lezárt pozíciók';

  @override
  String get portfolioBrowseInvesting => 'Befektetések böngészése';

  @override
  String get dollarsStartInvesting => 'Kezdj befektetni';

  @override
  String get activityFilterTrades => 'Ügyletek';

  @override
  String get activityFilterPayouts => 'Kifizetések';

  @override
  String get activityFilterTransfers => 'Átvezetések';

  @override
  String activityRowClosedLong(String coin) {
    return 'Lezárva · $coin Long';
  }

  @override
  String activityRowClosedShort(String coin) {
    return 'Lezárva · $coin Short';
  }

  @override
  String get pnlStatRealisedAllTime => 'Realizált (összesen)';

  @override
  String get pnlStatUnrealisedAllTime => 'Nem realizált (összesen)';

  @override
  String portfolioInvestedInVenue(String venue) {
    return 'Befektetve: $venue';
  }

  @override
  String get pnlStatWinRate => 'Nyerési arány';

  @override
  String get portfolioAllTime => 'Teljes időszak';

  @override
  String get barWhatIsThis => 'Mi ez?';

  @override
  String get barReceiveExplainSub =>
      'Sal elmagyarázza, hogyan működik a fogadás';

  @override
  String get barReceiveQuestion =>
      'Magyarázd el ezt a fogadási képernyőt: a QR-kódot, a Lightning-címet, az Egységes, Csak Bitcoin és Csak Lightning közti különbséget, és hogy mit jelent az „Ezt is fogadja”';

  @override
  String get barScannerLabel => 'Mit szkennelhetek?';

  @override
  String get barScannerQuestion =>
      'Mit szkennelhetek a Kute szkennerével: címeket, számlákat, QR-kódokat, és mi történik a szkennelés után?';

  @override
  String get barBackupLabel => 'Miért kell mentés?';

  @override
  String get barBackupQuestion =>
      'Miért kell biztonsági mentést készítenem a tárcámról, mi a helyreállítási kifejezés, és hogyan őrizzem biztonságban?';

  @override
  String get barReceiptLabel => 'Mi történt itt?';

  @override
  String get barReceiptQuestion =>
      'Magyarázd el ezt a tranzakciós bizonylatot: mi mozdult, a díjakat, az állapotot, és mit jelentenek az egyes sorok';

  @override
  String get barAskSalSub => 'Kérdezd Salt erről a képernyőről';

  @override
  String get barMoveMoney => 'Pénz mozgatása';

  @override
  String get barMoveMoneySub => 'kérdezd Salt, hová kerüljön';

  @override
  String get barAskWhatNext => 'Kérdezd Salt, mi jön ezután';

  @override
  String get barAskAboutKute => 'Kérdezd Salt a Kute-ról';

  @override
  String get searchHomeRecent => 'Legutóbbiak';

  @override
  String get searchHomeClear => 'Törlés';

  @override
  String get searchScopeTitle => 'Keresés itt';

  @override
  String get searchShowMore => 'Több megjelenítése';

  @override
  String get shareSendToAnyone => 'Küldés bárkinek';

  @override
  String get shareSendToAnyoneSubtitle =>
      'Egy link, amit a Kute-ban vehetnek át';

  @override
  String get shareWhoIsItFor => 'Kinek szól?';

  @override
  String get shareFirstNameHint => 'Keresztnév (nem kötelező)';

  @override
  String get shareCreateLink => 'Link létrehozása';

  @override
  String get shareCreatingLink => 'Link létrehozása folyamatban';

  @override
  String get shareCreateFailed =>
      'Nem sikerült létrehozni a linket. Próbáld újra.';

  @override
  String shareAmountInBitcoin(String amount) {
    return '$amount Bitcoinban';
  }

  @override
  String shareMessageNamed(String name, String amount, String url) {
    return '$name, küldtem neked $amount összeget a Kute-ban. Itt veheted át: $url';
  }

  @override
  String shareMessageUnnamed(String amount, String url) {
    return 'Küldtem neked $amount összeget a Kute-ban. Itt veheted át: $url';
  }

  @override
  String shareMessagePredictionNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, küldtem neked egy előrejelzést a Kute-ban: $title: $outcome, $amount. Itt veheted át: $url';
  }

  @override
  String shareMessagePredictionUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Küldtem neked egy előrejelzést a Kute-ban: $title: $outcome, $amount. Itt veheted át: $url';
  }

  @override
  String shareMessageInvestmentNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, küldtem neked egy befektetést a Kute-ban: $title: $outcome, $amount. Itt veheted át: $url';
  }

  @override
  String shareMessageInvestmentUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Küldtem neked egy befektetést a Kute-ban: $title: $outcome, $amount. Itt veheted át: $url';
  }

  @override
  String shareLinkSentWaiting(String name) {
    return 'Link elküldve · arra vár, hogy $name átvegye';
  }

  @override
  String get shareLinkSentWaitingUnnamed => 'Link elküldve · átvételre vár';

  @override
  String get shareLinkClaimedReady => 'Átvéve · küldésre kész';

  @override
  String get shareLinkPaid => 'Elküldve';

  @override
  String get shareLinkCancelled => 'Visszavonva';

  @override
  String get shareLinkExpired => 'Lejárt';

  @override
  String get shareLinkCancel => 'Link visszavonása';

  @override
  String get shareLinkCancelFailed =>
      'Nem sikerült visszavonni a linket. Próbáld újra.';

  @override
  String get shareLinkShareAgain => 'Megosztás újra';

  @override
  String get sharePendingLinksTitle => 'Elküldött linkjeid';

  @override
  String shareClaimedPromptTitle(String name, String amount) {
    return '$name átvette a(z) $amount összeget';
  }

  @override
  String shareClaimedPromptTitleUnnamed(String amount) {
    return 'A(z) $amount összeget átvették';
  }

  @override
  String get shareClaimedPromptBody =>
      'Küldd el most a befejezéshez. Csak akkor hagyja el a tárcádat, ha megerősíted.';

  @override
  String get shareSendNow => 'Küldés most';

  @override
  String get shareLater => 'Később';

  @override
  String get storageWarningBackupTitle => 'Írd le a 12 szavadat';

  @override
  String get storageWarningBackupBody =>
      'Ez a tárca ebben a böngészőben van. A böngésző törölheti egy webhely adatait, ha 7 napig nem nyitod meg. A 12 szavad az egyetlen módja, hogy visszakapd.';

  @override
  String get storageWarningHomeScreenTitle =>
      'Add hozzá a Kute-ot a Főképernyőhöz';

  @override
  String get storageWarningHomeScreenBody =>
      'A Főképernyőn a Kute megtartja az adatait akkor is, ha egy ideig nem nyitod meg. Nyisd meg a Megosztás menüt, és válaszd a Főképernyőhöz adás lehetőséget. Ott a Kute üresen indul: koppints a Bejelentkezés gombra, és add meg a 12 szavadat.';

  @override
  String get storageWarningDockTitle => 'Add hozzá a Kute-ot a Dockhoz';

  @override
  String get storageWarningDockBody =>
      'A Safariban válaszd a Fájl, majd a Hozzáadás a Dockhoz menüpontot. Ezután a Kute a Dockból nyílik meg saját appként, a Safaritól külön. Üresen indul: válaszd a Bejelentkezés lehetőséget, és add meg a 12 szavadat.';

  @override
  String get shareSendFailed =>
      'Nem sikerült elküldeni. A Kute a következő megnyitáskor újra rákérdez.';

  @override
  String claimTitle(String sender, String amount) {
    return '$sender küldött neked $amount összeget';
  }

  @override
  String get claimSomeone => 'Valaki';

  @override
  String claimMarketLine(String market) {
    return 'előrejelzésre erre: $market';
  }

  @override
  String get claimButton => 'Átvétel';

  @override
  String get claimClaiming => 'Átvétel folyamatban';

  @override
  String get claimOnItsWay => 'Úton van';

  @override
  String claimArrivesWhenOpens(String sender) {
    return 'Akkor érkezik meg, amikor $sender megnyitja a Kute-ot.';
  }

  @override
  String claimSentPrediction(String sender) {
    return '$sender küldött neked egy előrejelzést';
  }

  @override
  String claimSentInvestment(String sender) {
    return '$sender küldött neked egy befektetést';
  }

  @override
  String claimPickAmount(String outcome, String amount) {
    return '$outcome · $amount';
  }

  @override
  String claimWaitingForSender(String sender) {
    return 'Várakozás, hogy $sender elküldje';
  }

  @override
  String claimArrivedInDollars(String amount) {
    return '$amount megérkezett a Dollár egyenlegedre';
  }

  @override
  String get claimPlacePrediction => 'Előrejelzés leadása';

  @override
  String get claimPlaceInvestment => 'Befektetés leadása';

  @override
  String get claimOpenMarket => 'Piac megnyitása';

  @override
  String get claimAlreadyClaimed => 'Ezt a linket már átvették.';

  @override
  String get claimExpired => 'Ez a link lejárt.';

  @override
  String get claimUnavailable => 'Ez a link nem érhető el.';

  @override
  String get claimFailed => 'Nem sikerült az átvétel. Próbáld újra.';

  @override
  String get claimNeedsWallet =>
      'A tárcád még készül. Próbáld újra egy kicsit később.';

  @override
  String get shareMarketShareLink => 'Link küldése';

  @override
  String shareMarketLookAt(String title, String link) {
    return 'Nézd meg ezt a Kute-ban: $title $link';
  }

  @override
  String shareMarketChance(String chance) {
    return '$chance% esély';
  }

  @override
  String get sendRecipientSearchHint => 'Név, telefon vagy bármilyen kriptocím';

  @override
  String get sendRecipientSearchHintNoPhone => 'Név vagy bármilyen kriptocím';

  @override
  String get sendMoveToYourDollars => 'Áthelyezés a Dollárodba';

  @override
  String get sendMoveToYourBitcoin => 'Áthelyezés a Bitcoinodba';

  @override
  String sendWhatTitle(String name) {
    return 'Címzett: $name';
  }

  @override
  String get sendWhatSubtitle => 'Mit küldesz?';

  @override
  String get sendWhatGift => 'Előrejelzés vagy befektetés';

  @override
  String get sendDollarsTitle => 'Dollár küldése';

  @override
  String sendCoinTitle(String coin) {
    return '$coin küldése';
  }

  @override
  String get sendContacts => 'Névjegyek';

  @override
  String get sendToAFriend => 'Küldés barátnak';

  @override
  String get sendToAFriendSub => 'A Kute-ban veszik át, tárca sem kell';

  @override
  String get sendDollarsToAFriend => 'Dollár küldése egy barátnak';

  @override
  String get sendSomeoneElse => 'Valaki más';

  @override
  String get sendAllowContactsInSettings =>
      'Engedélyezd a névjegyeket a Beállításokban';

  @override
  String get sendAllowContactsInSettingsSub =>
      'A Kute csak az általad engedélyezett névjegyeket mutatja';

  @override
  String get sendNoContactsMatch => 'Nincs egyező névjegy';

  @override
  String get sendContactsSearchHint => 'Névjegyek keresése';

  @override
  String get sendContactsSeeYours => 'Névjegyeid megtekintése';

  @override
  String get sendContactsSeeYoursSub =>
      'Küldj a barátaidnak a telefonkönyvedből';

  @override
  String sendLinkToPhone(String phone) {
    return 'Link küldése ide: $phone';
  }

  @override
  String get sendBadgeKute => 'Kute-felhasználó';

  @override
  String get sendBadgeLightning => 'Lightning-cím';

  @override
  String get usdReceiveFromYourBitcoin => 'A Bitcoinodból';

  @override
  String get receiveFromYourDollars => 'A Dollárodból';

  @override
  String usdDollarsBalanceLine(String amount) {
    return '$amount Dollárban';
  }

  @override
  String get receiveBitcoinAndLightning => 'Bitcoin és Lightning';

  @override
  String get sendRailBitcoinOnchain => 'Bitcoin · on-chain';

  @override
  String get sendRailLightning => 'Lightning';

  @override
  String get sendRailSpark => 'Spark';

  @override
  String usdSendNotNetworkAddress(String network) {
    return 'Nem $network-cím';
  }

  @override
  String usdSendResolvedRail(String network, String asset) {
    return '$network · $asset';
  }

  @override
  String get sendPickMarket => 'Előrejelzés vagy befektetés küldése';

  @override
  String get sendPickMarketSub => 'Keress egy piacot, aztán válassz oldalt';

  @override
  String get sendPickMarketSearchHint =>
      'Keresés az előrejelzésekben és befektetésekben';

  @override
  String get sendPickMarketNoResults => 'Nincs találat';

  @override
  String get sendPickSideSub => 'Válaszd ki, melyik oldalt kapják';

  @override
  String get shareSendAgainWhatsApp => 'Újraküldés WhatsAppon';

  @override
  String get shareSendAgainSms => 'Újraküldés SMS-ben';

  @override
  String get sendToLabel => 'Címzett';

  @override
  String get predictionsChance => 'esély';

  @override
  String get actionSoon => 'Hamarosan';

  @override
  String get sendDollarsCaption => '\$ · stocks · ₿';

  @override
  String get buyDollarsAction => 'Dollárvásárlás';

  @override
  String get passkeyPrfUnsupportedTitle =>
      'Ez a jelszókezelő nem tudja tárolni a Kute-tárcádat';

  @override
  String get passkeyPrfUnsupportedBody =>
      'Nem támogatja a Kute által igényelt kulcsot, így semmi sem jött létre.';

  @override
  String get passkeyPrfUseApplePasswords => 'Az Apple Jelszavak app használata';

  @override
  String get passkeyPrfUseGooglePasswordManager =>
      'A Google Password Manager használata';

  @override
  String get passkeyPrfPickApplePasswords =>
      'Amikor kéri, válaszd a Jelszavak appot';

  @override
  String get passkeyPrfPickGooglePasswordManager =>
      'Amikor kéri, válaszd a Google Password Managert';

  @override
  String get passkeyPrfUsePhraseInstead =>
      'Inkább helyreállítási kifejezés használata';

  @override
  String get passkeyPrfTryAgain => 'Próbáld újra';

  @override
  String get passkeyPrfSignInTitle =>
      'Ez a jelszókezelő nem adta vissza a Kute-kulcsodat';

  @override
  String get passkeyPrfSignInBody =>
      'Semmi sem változott. Próbáld újra, és válaszd azt a jelszókezelőt, amelyben a Kute passkeyed van.';

  @override
  String get passkeyPrfRestoreBody =>
      'Nem támogatja a kulcsot, amely a Kute-nak a tárcád megnyitásához kell. Állítsd helyre inkább a helyreállítási kifejezéseddel.';

  @override
  String get passkeyPrfRestoreWithPhrase =>
      'Helyreállítás a helyreállítási kifejezéseddel';

  @override
  String get passkeyChoiceWorksWithApple => 'Működik az Apple Jelszavak appal';

  @override
  String get passkeyChoiceWorksWithGoogle =>
      'Működik a Google Password Managerrel';

  @override
  String get sendRecipientSendingTo => 'Címzett';

  @override
  String get sendRecipientChange => 'Módosítás';

  @override
  String get sendOtherContacts => 'Egyéb névjegyek';

  @override
  String get chartSheetTitle => 'Grafikon';

  @override
  String get chartIndEmaNote => 'Rövid távú trend, gyorsan fordul';

  @override
  String get chartIndBb => 'Bollinger-szalagok';

  @override
  String get chartIndBbNote => 'Mennyire ingadozik általában az ár';

  @override
  String get chartIndRsiNote => 'Túlfeszített-e a vétel vagy az eladás';

  @override
  String get chartIndMacdNote => 'A momentum felfelé vagy lefelé fordul';

  @override
  String get chartIndVwapNote => 'Átlagosan fizetett ár, forgalommal súlyozva';

  @override
  String get chartIndVolumeNote => 'Mennyi forgalom volt egyes periódusokban';

  @override
  String get chartReset => 'Visszaállítás';

  @override
  String chartPaneLimit(String name) {
    return '$name kikapcsolva: a grafikon alá kettő fér';
  }

  @override
  String get chartToolCursor => 'Kurzor';

  @override
  String get chartToolHorizontalLine => 'Vízszintes vonal';

  @override
  String get chartToolPriceLine => 'Árvonal';

  @override
  String get chartPriceLines => 'Árvonalak';

  @override
  String get chartPriceLineNew => 'Új vonal';

  @override
  String get chartPriceLineNewNote =>
      'Csak akkor ellenőrizzük, ha a Kute nyitva van';

  @override
  String get chartPriceLineAbove => 'Az ár felett';

  @override
  String get chartPriceLineBelow => 'Az ár alatt';

  @override
  String chartPriceLineReachedOn(String when) {
    return 'Elérve: $when';
  }

  @override
  String chartPriceLineReachedToast(String coin, String price) {
    return '$coin elérte ezt az árat: $price';
  }

  @override
  String chartPriceLineLimit(int count) {
    return '$count árvonalad van. Távolíts el egyet, hogy újat adhass hozzá.';
  }

  @override
  String get chartPriceLineAtPrice =>
      'Ez a jelenlegi ár. Válassz fölötte vagy alatta lévő szintet.';

  @override
  String get chartPriceLineTooFar =>
      'Ez túl messze van az ártól. Válassz közelebbi szintet.';

  @override
  String get chartPriceLineRemoveTitle => 'Eltávolítod ezt az árvonalat?';

  @override
  String chartPriceLineRemoveBody(String coin, String price) {
    return '$coin: $price';
  }

  @override
  String get chartPriceLineRemoveCta => 'Eltávolítás';

  @override
  String get chartMoreTools => 'Továbbiak';

  @override
  String get chartColor => 'Szín';

  @override
  String get chartBlueColor => 'Kék';

  @override
  String get chartLineSolid => 'Folytonos vonal';

  @override
  String get chartLineDashed => 'Szaggatott vonal';

  @override
  String get chartExtendLine => 'Meghosszabbítás jobbra';

  @override
  String get chartLock => 'Zárolás';

  @override
  String get chartUnlock => 'Feloldás';

  @override
  String get chartDuplicate => 'Másolat';

  @override
  String chartHintTapFirstPoint(String tool) {
    return 'Koppints az első pontra: $tool';
  }

  @override
  String get chartHintTapSecondPoint => 'Most koppints a második pontra.';

  @override
  String chartHintToolKept(String tool) {
    return 'A(z) $tool bekapcsolva marad. Koppints rá a leállításhoz.';
  }

  @override
  String get chartHintLocked => 'Zárolva. Oldd fel az áthelyezéshez.';

  @override
  String get chartHintPickToolKeep =>
      'Válassz eszközt. Dupla koppintással bekapcsolva marad.';

  @override
  String hlAboutTradedOn(String venue, String kind) {
    return 'Kereskedési hely: $venue · $kind';
  }

  @override
  String hlAboutMarketLabel(String name, String ticker) {
    return '$name ($ticker)';
  }

  @override
  String hlAboutFallbackBuilder(String market, String kind, String venue) {
    return '$market · $kind, amellyel a(z) $venue platformon kereskednek a Hyperliquiden keresztül.';
  }

  @override
  String hlAboutFallbackMain(String market, String kind) {
    return '$market · $kind, amellyel a Hyperliquiden kereskednek.';
  }

  @override
  String get hlAboutKindCryptoPerp => 'kriptotokenre szóló örökös szerződés';

  @override
  String get hlAboutKindStockPerp => 'részvényhez kötött örökös szerződés';

  @override
  String get hlAboutKindCommodityPerp =>
      'nyersanyaghoz kötött örökös szerződés';

  @override
  String get hlAboutKindIndexPerp => 'indexhez kötött örökös szerződés';

  @override
  String get hlAboutKindFxPerp => 'devizapárra szóló örökös szerződés';

  @override
  String get hlAboutKindPreIpoPerp =>
      'magáncégre szóló örökös szerződés a tőzsdei bevezetése előtt';

  @override
  String get hlAboutKindRatesPerp => 'kamatlábhoz kötött örökös szerződés';

  @override
  String get hlAboutKindPerp => 'örökös szerződés';

  @override
  String get hlAboutKindSpot => 'spot token';

  @override
  String get hlAboutKindStockSpot => 'részvényt követő spot token';

  @override
  String get hlAboutKindCommoditySpot => 'nyersanyagot követő spot token';

  @override
  String get hlAboutKindIndexSpot => 'indexet követő spot token';

  @override
  String get receiptAskWhatHappened => 'Mi történt itt?';

  @override
  String receiptCardOnSide(String side) {
    return 'A választásom: $side';
  }

  @override
  String get receiptCardEntryChance => 'Esély, amikor beszálltam';

  @override
  String get receiptCardCashedOut => 'Kiszálltam';

  @override
  String receiptCardSoldFor(String amount) {
    return 'Eladva: $amount';
  }

  @override
  String get receiptCardNotThisTime => 'Most nem jött össze';

  @override
  String get receiptCardPaidOut => 'Kifizetve';

  @override
  String get receiptCardMoved => 'Áthelyezve';

  @override
  String get receiptEdgeNoBank =>
      'Ennél a fizetésnél egyetlen bank sem sérült meg.';

  @override
  String get receiptEdgeSentNext => 'Elküldve. Jöhet a következő.';

  @override
  String get receiptEdgeLanded => 'Megérkezett. Űrlap nélkül.';

  @override
  String get receiptEdgeIncoming => 'Úton van. A türelem is egy funkció.';

  @override
  String get receiptEdgeMoved => 'Ugyanaz a pénz. Jobb helyen.';

  @override
  String get receiptEdgeStacked => 'Gyűjtöttem még egy kicsit.';

  @override
  String get receiptEdgeTookSome => 'Levettem egy kicsit az asztalról.';

  @override
  String get receiptEdgeLockedIn => 'Eldöntve. Most várunk.';

  @override
  String get receiptEdgeOnRecord => 'Az én tippem. Hivatalosan.';

  @override
  String get receiptEdgeTookWin => 'Elvittem a nyereséget, és távoztam.';

  @override
  String get receiptEdgeCutIt => 'Elvágtam. Megyünk tovább.';

  @override
  String get receiptEdgeInAndOut => 'Be és ki.';

  @override
  String get receiptEdgeWrongToday => 'Ma mellé. Holnap újra.';

  @override
  String get receiptEdgeLesson => 'A lecke teljes áron kifizetve.';

  @override
  String get receiptEdgeCollected => 'Megmondtam. Bezsebeltem.';

  @override
  String get receiptEdgeOpened => 'Benne vagyok. Most a piacon a sor.';

  @override
  String get receiptResult => 'Eredmény';

  @override
  String get categoryFilterPrompt => 'Szűrés';

  @override
  String activityPaidFrom(String source) {
    return 'Fizetve innen: $source';
  }

  @override
  String activityPaidFromBoth(String first, String second) {
    return 'Fizetve innen: $first és $second';
  }

  @override
  String predictNextWindow(String time) {
    return 'Következő · $time';
  }

  @override
  String predictRoundWindow(String asset, String start, String end) {
    return '$asset fel vagy le · $start–$end';
  }

  @override
  String predictUpOrDownCompact(String asset, int minutes) {
    return '$asset fel vagy le · $minutes perc';
  }

  @override
  String get sendFrequent => 'Gyakori';

  @override
  String get sendAllContacts => 'Összes névjegy';

  @override
  String get shareCardReadyTitle => 'Kész a kártyád';

  @override
  String shareCardToday(String change) {
    return '$change ma';
  }

  @override
  String shareCardForNamed(String name) {
    return '$name, neked';
  }

  @override
  String get shareCardForYou => 'Neked';

  @override
  String shareCardPickForNamed(String name) {
    return '$name, egy tipp neked';
  }

  @override
  String get shareCardPickForYou => 'Egy tipp neked';

  @override
  String get shareCardInvestmentForYou => 'Egy befektetés neked';

  @override
  String shareCardInvestmentForNamed(String name) {
    return '$name, egy befektetés neked';
  }

  @override
  String shareCardPositionInvest(String side, String asset) {
    return '$side $asset';
  }

  @override
  String shareCardOutcomeToWin(String outcome) {
    return '$outcome nyer';
  }

  @override
  String shareCardInBitcoin(String amount) {
    return 'bitcoinban · $amount';
  }

  @override
  String get shareCardClaimOnKute => 'Vedd át a Kute-ban';

  @override
  String get shareEdgeStockEarly => 'Néhányan még a szalagcímek előtt vesznek.';

  @override
  String shareEdgeStockWelcome(String change) {
    return '$change plusz. Szívesen.';
  }

  @override
  String shareEdgeStockToldYou(String name) {
    return '$name. Megmondtam.';
  }

  @override
  String get shareEdgeStockDiscount => 'Leárazás, nem katasztrófa.';

  @override
  String get shareEdgeStockPanic => 'Veszek, amíg te pánikolsz.';

  @override
  String shareEdgePredictionEarly(String chance) {
    return '$chance szerint korán vagyok, nem tévedek.';
  }

  @override
  String shareEdgePredictionCrowd(String chance) {
    return 'A tömeg $chance-a téved.';
  }

  @override
  String get shareEdgePredictionDare => 'Válaszd a másik oldalt. Ha mersz.';

  @override
  String get shareEdgePredictionPolitics =>
      'A közvélemény-kutatás vélemény. Ez itt pénz.';

  @override
  String shareEdgePredictionSports(String outcome) {
    return '$outcome vagy semmi.';
  }

  @override
  String get shareEdgeMoneyWisely => 'Költsd okosan. Vagy ne.';

  @override
  String get shareEdgeMoneyFlex => 'Tekintsd ezt flexnek.';

  @override
  String get shareEdgeMoneyBitcoin => 'Ingyen bitcoin. Ritka látvány.';

  @override
  String get shareEdgeBragPattern => 'Nem szerencse. Mintafelismerés.';

  @override
  String shareEdgeBragScrolling(String amount) {
    return '$amount, amíg te görgettél.';
  }

  @override
  String get shareEdgeBragStillTrading =>
      'Mélyen mínuszban, de még kereskedem.';

  @override
  String shareEdgeBragCharacter(String amount) {
    return 'Jellemformálás, $amount egyszerre.';
  }

  @override
  String get shareEdgePatience => 'A türelem is pozíció.';

  @override
  String shareCardChanceOf(String outcome) {
    return '$outcome: esély';
  }

  @override
  String shareCardAmountOn(String amount, String outcome) {
    return '$amount: $outcome';
  }

  @override
  String get bragMyPosition => 'Az én pozícióm';

  @override
  String get shareCardOutcomeYes => 'Igen';

  @override
  String get shareCardOutcomeNo => 'Nem';

  @override
  String shareCardHeadlineUp(String name, String price, String change) {
    return '$name: $price, ma $change emelkedés';
  }

  @override
  String shareCardHeadlineDown(String name, String price, String change) {
    return '$name: $price, ma $change esés';
  }

  @override
  String shareCardHeadlineIs(String name, String price) {
    return '$name: $price';
  }

  @override
  String shareCardHeadlinePreIpo(String name, String price) {
    return '$name: implikált ár $price';
  }

  @override
  String shareCardHeadlineBarrel(String name, String price) {
    return '$name: $price hordónként';
  }

  @override
  String shareCardHeadlineOunce(String name, String price) {
    return '$name: $price unciánként';
  }

  @override
  String shareCardHeadlineAt(String name, String price) {
    return '$name: $price';
  }

  @override
  String shareCardHeadlinePoliticsNamed(String outcome, String chance) {
    return 'A piacok szerint $outcome esélye $chance';
  }

  @override
  String shareCardHeadlinePoliticsBinary(String chance) {
    return 'A piacok szerint az esély $chance';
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
    return '$outcome: $chance esély a győzelemre';
  }

  @override
  String shareCardHeadlineCryptoBinary(String chance) {
    return '$chance esély, hogy megtörténik';
  }

  @override
  String shareCardHeadlineCryptoNamed(String chance, String outcome) {
    return '$outcome: $chance esély';
  }

  @override
  String shareCardHeadlineEconomyBinary(String chance) {
    return '$chance esély, hogy megtörténik';
  }

  @override
  String shareCardHeadlineEconomyNamed(String chance, String outcome) {
    return '$outcome: $chance esély';
  }

  @override
  String shareCardHeadlineSayYes(String chance) {
    return '$chance szerint igen';
  }

  @override
  String shareCardHeadlineSayNo(String chance) {
    return '$chance szerint nem';
  }

  @override
  String shareCardHeadlineFallback(String outcome, String chance) {
    return '$outcome: $chance esély';
  }

  @override
  String claimCardFromFriendNamed(String name) {
    return '$name, egy barátod küldött neked';
  }

  @override
  String get claimCardFromFriend => 'Egy barátod küldött neked';

  @override
  String claimCardPickNamed(String name) {
    return '$name, egy barátod küldött egy tippet';
  }

  @override
  String get claimCardPick => 'Egy barátod küldött egy tippet';

  @override
  String get claimCardTapClaim => 'A tiéd. Koppints az Átvétel gombra.';

  @override
  String get bragWonCaps => 'Megmondtam';

  @override
  String bragWonFrom(String entry) {
    return 'Nyert $entry árról';
  }

  @override
  String bragWonPaidPayout(String paid, String payout) {
    return 'Fizettem $paid · Kaptam $payout';
  }

  @override
  String get bragWonAction => 'Dicsekedj ezzel a nyereménnyel';

  @override
  String get bragEdgeWonReceipts => 'Eldőlt. A bizonyíték mellékelve.';

  @override
  String bragEdgeWonAgedWell(String entry) {
    return 'Beszállás $entry áron. Jól öregedett.';
  }

  @override
  String bragEdgeWonRight(String amount) {
    return '$amount, mert igazam volt.';
  }

  @override
  String get challengeToggle => 'Hívd ki';

  @override
  String get challengeToggleSub => 'Hívd ki, hogy a másik oldalt válassza';

  @override
  String get challengeCaps => 'Kihívlak';

  @override
  String challengeCapsNamed(String name) {
    return '$name, kihívlak';
  }

  @override
  String get challengeCapsRecipient => 'Egy barátod kihív';

  @override
  String challengeCapsRecipientNamed(String name) {
    return '$name, egy barátod kihív';
  }

  @override
  String get challengeMySide => 'Az én oldalam';

  @override
  String get challengeFriendSide => 'A barátod';

  @override
  String get challengeYourSide => 'A te oldalad?';

  @override
  String challengeStake(String amount) {
    return '$amount a játékhoz, én állom';
  }

  @override
  String challengeEdgeWrong(String side) {
    return 'A tippem: $side. Tévedek? Válaszd a másik oldalt.';
  }

  @override
  String challengeEdgeFight(String side) {
    return 'Szerintem $side. Mersz ellenem menni?';
  }

  @override
  String challengeEdgeProve(String side) {
    return '$side. Bizonyítsd, hogy tévedek.';
  }

  @override
  String challengeEdgeMove(String side) {
    return 'A választásom: $side. Te jössz.';
  }

  @override
  String get shareEdgeMoneyNoStrings => 'Apróbetű nincs. Megnéztem.';

  @override
  String get shareEdgeMoneyMakeItText => 'Pénz, de üzenetként.';

  @override
  String get shareEdgeMoneyLowBar => 'Gyorsabb a banknál. Nem nagy kunszt.';

  @override
  String get shareEdgeMoneyNoForms => 'Nincs űrlap. Nincs csevej.';

  @override
  String get shareEdgeMoneyActNatural => 'Meglepetés. Csak lazán.';

  @override
  String get shareEdgeMoneyInAdvance => 'Előre is szívesen.';

  @override
  String shareEdgeMoneyNoQuestions(String amount) {
    return '$amount, kérdések nélkül.';
  }

  @override
  String get shareEdgeMoneyNotALoan => 'Ajándék. Nem kölcsön. Valószínűleg.';

  @override
  String get shareEdgeMoneyAllAtOnce => 'Ne költsd el egyszerre.';

  @override
  String get shareEdgeMoneyGetUsed => 'Ne szokj hozzá.';

  @override
  String get shareEdgeMoneyLittleEgo => 'Szeretettel. És egy kis egóval.';

  @override
  String get shareEdgeMoneyNoBank => 'Bankot nem kérdeztem meg.';

  @override
  String get shareEdgeMoneyHandlePatience => 'Bitcoin. Türelemmel kezelendő.';

  @override
  String get shareEdgeMoneyStackResponsibly => 'Gyűjts felelősen.';

  @override
  String get shareEdgeMoneyNoLecture => 'Bitcoin. Kiselőadás nélkül.';

  @override
  String get shareEdgeMoneyTinySats => 'Kevés sat. Nagy felelősség.';

  @override
  String get shareEdgeMoneySameDollars => 'Digitális dollár. Ugyanaz a dollár.';

  @override
  String get shareEdgeMoneyNoEnvelope => 'Készpénz, csak boríték nélkül.';

  @override
  String get shareEdgeMoneyNoExchange => 'Dollár. Reptéri árfolyam nélkül.';

  @override
  String get shareEdgePickScreenshot => 'Az én tippem. Képernyőkép kötelező.';

  @override
  String get shareEdgePickSaidFirst => 'Iktatva: én mondtam először.';

  @override
  String shareEdgePickFinalAnswer(String side) {
    return '$side. Végleges válasz.';
  }

  @override
  String get shareEdgePickStrongOpinion => 'Nem tanács. Csak erős vélemény.';

  @override
  String get shareEdgePickDidReading => 'Utánaolvastam. Nagyjából.';

  @override
  String get shareEdgePickToldYouSo => 'Ezt elteszem a megmondtam napjára.';

  @override
  String get shareEdgePickConviction => 'Jól áll nekem a meggyőződés.';

  @override
  String get shareEdgePickNotFree => 'A vélemény ingyenes. Ez nem az.';

  @override
  String shareEdgePickAmountSays(String amount, String side) {
    return '$amount szerint: $side.';
  }

  @override
  String get shareEdgePickLowDrama => 'Kis dráma. Nagy meggyőződés.';

  @override
  String get shareEdgePickInsufferable => 'Ha bejön, elviselhetetlen leszek.';

  @override
  String get shareEdgePickRevolutionary => 'A favoritot választom. Forradalmi.';

  @override
  String shareEdgePickSmartCrowd(String chance) {
    return '$chance egyetért. Okos tömeg.';
  }

  @override
  String get shareEdgePickSafePick => 'Biztos tipp. Attól még tipp.';

  @override
  String get shareEdgePickWithOdds => 'Mentem az esélyekkel. Sokkoló.';

  @override
  String get shareEdgePickOnPurpose => 'Az esélytelen. Szándékosan.';

  @override
  String shareEdgePickOnlySee(String chance) {
    return 'Csak $chance látja így. Nekem jó.';
  }

  @override
  String get shareEdgePickLongShot => 'Kis esély. Rövid magyarázat.';

  @override
  String get shareEdgePickContrarian => 'Szembemegyek, nem tévedtem el.';

  @override
  String get shareEdgeTopicDebates => 'A vita zaj. Az esély nem.';

  @override
  String get shareEdgeTopicCoach => 'Ma mindenki szövetségi kapitány.';

  @override
  String get shareEdgeTopicVolatility => 'Volatilitás benne. Felár nélkül.';

  @override
  String get shareEdgeTopicMinutes => 'Jegyzőkönyvek: mind elolvasva.';

  @override
  String get shareEdgeMarketPickOrWatch => 'Válassz oldalt. Vagy csak nézd.';

  @override
  String get shareEdgeMarketHasOdds => 'Vélemény ingyen. Ehhez esély is jár.';

  @override
  String get shareEdgeMarketUntilResolves => 'Eldőlésig mindenki szakértő.';

  @override
  String get shareEdgeMarketGroupChat => 'Csoportchat, íme az esélyek.';

  @override
  String get shareEdgeMarketHotTakes => 'Jöhet a vélemény. Esély mellékelve.';

  @override
  String get shareEdgeMarketJustMarket => 'Nem tanács. Csak a piac.';

  @override
  String get shareEdgeMarketOddsMove => 'Az esély mozog. A kérdés marad.';

  @override
  String get shareEdgeMarketYourCall => 'Te döntesz. Semmi nyomás.';

  @override
  String get shareEdgeMarketDiscuss => 'Vitassátok meg. Higgadtan.';

  @override
  String get shareEdgeMarketWhereLand => 'Te hol állsz?';

  @override
  String shareEdgeMarketSayDiscuss(String chance, String side) {
    return '$chance szerint: $side. Mehet a vita.';
  }

  @override
  String get shareEdgeMarketHarder => 'Igen vagy nem. Nem olyan egyszerű.';

  @override
  String get shareEdgeMarketTwoAnswers => 'Egy kérdés. Két válasz.';

  @override
  String shareEdgeMarketNotGuarantee(String chance) {
    return '$chance esély nem garancia.';
  }

  @override
  String get shareEdgeMarketFeelings => 'Egyszerű kérdés. Bonyolult érzések.';

  @override
  String get shareEdgeMarketLikely => 'A valószínű nem biztos.';

  @override
  String shareEdgeMarketLeads(String leader) {
    return '$leader vezet. Semmi sincs eldőlve.';
  }

  @override
  String shareEdgeMarketCoronation(String chance) {
    return '$chance még nem koronázás.';
  }

  @override
  String shareEdgeMarketHistoryWait(String leader) {
    return 'Grafikon: $leader. Történelem: várj.';
  }

  @override
  String get shareEdgeMarketAskTomorrow => 'Ma ő vezet. Kérdezz holnap újra.';

  @override
  String get shareEdgeMarketCrowdedField => 'Sok jelölt. Egy válasz.';

  @override
  String shareEdgeMarketStayTuned(String leader, String chance) {
    return '$leader: $chance. Maradj velünk.';
  }

  @override
  String get shareEdgeMarketLeadingNotWinning => 'Vezetni még nem nyerni.';

  @override
  String get shareEdgeMarketNotSureThing => 'Favorit, nem biztos befutó.';

  @override
  String get shareEdgeMarketUpsets => 'Meglepetések vannak. Favoritok is.';

  @override
  String get shareEdgeMarketGameDecides => 'A meccs dönt. Nem a kommentek.';

  @override
  String get shareEdgeMarketOddsDontPlay => 'Az esélyek nem lépnek pályára.';

  @override
  String get shareEdgeMarketScoreboard => 'Most beszéd. Később eredményjelző.';

  @override
  String challengeEdgeComeAtMe(String side) {
    return '$side. Gyere, ha mersz.';
  }

  @override
  String challengeEdgeOnNotice(String side) {
    return 'Tippem: $side. Figyelmeztettelek.';
  }

  @override
  String challengeEdgeTalkCheap(String side) {
    return '$side. Dumálni könnyű. Válassz.';
  }

  @override
  String challengeEdgeScared(String side) {
    return '$side. Félsz? Megértem.';
  }

  @override
  String challengeEdgeKnowBetter(String side) {
    return '$side. Hacsak nem tudod jobban.';
  }

  @override
  String challengeEdgeTurnWrong(String side) {
    return 'Tippem: $side. Te jössz tévedni.';
  }

  @override
  String challengeEdgeNotSorry(String side) {
    return '$side, és nem kérek bocsánatot.';
  }

  @override
  String challengeEdgeAllYours(String side) {
    return 'Tippem: $side. A másik oldal a tiéd.';
  }

  @override
  String challengeEdgeConvince(String side) {
    return '$side. Győzz meg az ellenkezőjéről.';
  }

  @override
  String challengeEdgeSeeYou(String side) {
    return '$side. Találkozunk, ha eldőlt.';
  }

  @override
  String challengeEdgeReceipts(String side) {
    return 'Tippem: $side. Hozz bizonyítékot.';
  }

  @override
  String get shareEdgeStockJustChart => 'Nem tanács. Csak egy grafikon.';

  @override
  String get shareEdgeStockFeelings => 'A grafikont nem érdeklik az érzések.';

  @override
  String shareEdgeStockHeardOfIt(String name) {
    return '$name. Talán hallottál róla.';
  }

  @override
  String get shareEdgeStockActNormal => 'Zöld nap. Viselkedj normálisan.';

  @override
  String shareEdgeStockJustChange(String change) {
    return 'Nyugi. Ez csak $change.';
  }

  @override
  String get shareEdgeStockIKnew => 'Nem mondom, hogy tudtam. De tudtam.';

  @override
  String get shareEdgeStockTomorrow => 'Ma fent. A holnap nem az én gondom.';

  @override
  String shareEdgeStockGreenLooks(String name) {
    return '$name zöldben. Jól áll neki.';
  }

  @override
  String get shareEdgeStockEgoSteady => 'Grafikon fel. Ego stabil.';

  @override
  String get shareEdgeStockDontClap => 'Ne tapsolj. Csak nézd.';

  @override
  String get shareEdgeStockDoubleDigits => 'Kétjegyű szám. Belefér.';

  @override
  String shareEdgeStockCheckShorts(String change) {
    return 'Plusz $change. Szegény shortosok.';
  }

  @override
  String get shareEdgeStockCalmAsEver => 'Piros nap. Higgadt, mint mindig.';

  @override
  String shareEdgeStockZoomOut(String change) {
    return 'Mínusz $change. Zoomolj ki.';
  }

  @override
  String get shareEdgeStockPanicOptional => 'Esés van. A pánik opcionális.';

  @override
  String shareEdgeStockCharacterArc(String change) {
    return 'Mínusz $change. Jellemfejlődés.';
  }

  @override
  String get shareEdgeStockPlotTwist => 'Esés, nem csavar a sztoriban.';

  @override
  String get shareEdgeStockStillHere => 'Ma lent. Még mindig itt.';

  @override
  String get shareEdgeStockAsIntended => 'Volatilitás: működik, ahogy kell.';

  @override
  String get shareEdgeStockBadDay => 'Minden grafikonnak van rossz napja.';

  @override
  String shareEdgeStockDeepBreaths(String change) {
    return 'Mínusz $change. Mély levegő.';
  }

  @override
  String get shareEdgeStockRiveting => 'Nem történt semmi. Lebilincselő.';

  @override
  String get shareEdgeStockBoringUnderrated =>
      'Lapos nap. Az unalom alulértékelt.';

  @override
  String get shareEdgeStockSideways => 'Az oldalazás is irány.';

  @override
  String get shareEdgeStockSuspicious => 'Ma nincs dráma. Gyanús.';

  @override
  String get shareEdgeStockNap => 'A grafikon szundít egyet.';

  @override
  String get shareEdgeStockPaintDry => 'Festékszáradást nézek. Profin.';

  @override
  String get shareEdgeStockUnchanged => 'Változatlan. Zavartalan.';

  @override
  String get shareEdgeStockShortUnbothered => 'Shortban, teljes nyugalommal.';

  @override
  String get shareEdgeStockNotEverythingUp => 'Nem minden megy felfelé.';

  @override
  String get shareEdgeStockGravity => 'A gravitáció is stratégia.';

  @override
  String get shareEdgeStockShortHype => 'Shortolom a hype-ot. Udvariasan.';

  @override
  String get shareEdgeStockShortContrarian => 'Szembemegyek, grafikonnal.';

  @override
  String get shareEdgeStockFlipSide => 'A másik oldalra is kell valaki.';

  @override
  String shareEdgeStockAsPlanned(String change) {
    return 'Mínusz $change. Ahogy terveztem.';
  }

  @override
  String get shareEdgeStockICanWait => 'Ma fent. Ráérek.';

  @override
  String get shareEdgeBragQuietlyGreen => 'Csendben pluszban.';

  @override
  String get shareEdgeBragGreenSuits => 'Jól áll nekem a zöld.';

  @override
  String get shareEdgeBragCopyMe => 'Elmagyaráznám, de lemásolnál.';

  @override
  String get shareEdgeBragHumbleWorking => 'Szerény? Dolgozom rajta.';

  @override
  String get shareEdgeBragNotVibes => 'Eredmény, nem vibe.';

  @override
  String get shareEdgeBragMildlyPleased => 'Nem meglepő. Enyhén elégedett.';

  @override
  String get shareEdgeBragNotAPromise => 'Múltbeli eredmény. Nem ígéret.';

  @override
  String get shareEdgeBragBeforeItChanges => 'Képernyőkép, mielőtt változik.';

  @override
  String get shareEdgeBragMainCharacter => 'Főszereplő-energia.';

  @override
  String shareEdgeBragUnbearable(String amount) {
    return '$amount. Elviselhetetlen leszek.';
  }

  @override
  String get shareEdgeBragBeingCalm => 'Ez nálam a nyugalom.';

  @override
  String get shareEdgeBragAllegedly => 'Nagy szám. Kis ego. Állítólag.';

  @override
  String get shareEdgeBragStillAWin => 'Kis nyereség. Attól még nyereség.';

  @override
  String shareEdgeBragRome(String amount) {
    return '$amount. Lassan járj, tovább érsz.';
  }

  @override
  String get shareEdgeBragModest => 'Szerény. Mint én.';

  @override
  String get shareEdgeBragHumbled => 'Ideiglenesen szerény.';

  @override
  String get shareEdgeBragRedPhase => 'A piros csak egy fázis.';

  @override
  String shareEdgeBragLessons(String amount) {
    return 'Mínusz $amount. Leckével együtt.';
  }

  @override
  String get shareEdgeBragNotOut => 'Lent, de nem kiütve.';

  @override
  String get shareEdgeBragGrowth => 'Posztolom a veszteségem. Fejlődés.';

  @override
  String get shareEdgeBragHumbleEra => 'Ez a szerény korszakom.';

  @override
  String get shareEdgeBragOnTheChin => 'Lenyeltem. Méltósággal.';

  @override
  String get shareEdgeBragNotMyBest => 'Nem a legjobb. Nem az utolsó.';

  @override
  String get shareEdgeBragDignified => 'Piros, de méltósággal.';

  @override
  String get shareEdgeBragTuition => 'A veszteség tandíj.';

  @override
  String get shareEdgeBragNetCalm => 'Nettó nulla. Nettó nyugalom.';

  @override
  String get shareEdgeBragBalanced => 'Nulla. Tökéletes egyensúly.';

  @override
  String get shareEdgeBragDidntPanic => 'Se nyerés, se bukta, se pánik.';

  @override
  String get shareEdgeBragUndefeated => 'A nullszaldó veretlen.';

  @override
  String get shareEdgeBragWithStyle => 'Oldalazás, stílusosan.';

  @override
  String get shareEdgeBragSharedAnyway => 'Nincs mit nézni. Azért megosztom.';

  @override
  String get shareEdgeBragSteadyHands => 'Egyenes vonal. Biztos kéz.';

  @override
  String get shareEdgeBragBlinked => 'A piac pislogott. Én nem.';

  @override
  String get shareEdgeBragEvenTemper => 'Kiegyensúlyozott. Mint én.';

  @override
  String get shareEdgeBragNoDrama => 'Nulla dráma. Nulla változás.';

  @override
  String get bragEdgeWonToldPolitely => 'Megmondtam. Udvariasan.';

  @override
  String get bragEdgeWonNormal => 'Igazam lett. Normálisan kezelem.';

  @override
  String get bragEdgeWonMyFavour => 'Javamra dőlt el.';

  @override
  String get bragEdgeWonPaysSometimes => 'Ha igazad van, fizet. Néha.';

  @override
  String get bragEdgeWonAgreed => 'A piac egyetértett. Végül.';

  @override
  String get bragEdgeWonMySide => 'Az én oldalam hozta.';

  @override
  String get bragEdgeWonThenPayout => 'Türelem, aztán kifizetés.';

  @override
  String get bragEdgeWonNoNotes => 'Nincs mit hozzátenni.';

  @override
  String get bragEdgeWonFutureSelf => 'Képernyőkép a jövőbeli énemnek.';

  @override
  String get bragEdgeWonEarlyThenRight => 'Korán szóltam. Igazam lett.';

  @override
  String get bragEdgeWonCollecting => 'Csendben bezsebelem.';

  @override
  String get bragEdgeWonNotSurprised => 'Meglepődnék, de minek?';

  @override
  String get receiptEdgeSentNoHold => 'Elküldve. Várakozási zene nélkül.';

  @override
  String get receiptEdgeSentBeforeBank => 'Kész, mielőtt a bank kinyitott.';

  @override
  String get receiptEdgeSentDrama => 'A pénz mozdult. A dráma nem.';

  @override
  String get receiptEdgeSentBusinessDays => 'Másodpercek, nem munkanapok.';

  @override
  String get receiptEdgeSentThankLater => 'Elküldve. Majd megköszönöd.';

  @override
  String get receiptEdgeSentEfficient => 'Nagyvonalú és hatékony.';

  @override
  String get receiptEdgeSentOneTap => 'Egy koppintás. Űrlap nélkül.';

  @override
  String get receiptEdgeSentPaidUp => 'Kifizetve. Megyünk tovább.';

  @override
  String get receiptEdgeSentAdult => 'Rendezve. Felnőtt módra.';

  @override
  String receiptEdgeSentGone(String amount) {
    return '$amount, másodpercek alatt elment.';
  }

  @override
  String get receiptEdgeSentSaga => 'Pénzt küldeni nem kalandregény.';

  @override
  String get receiptEdgeReceivedCasual => 'Fizettek. Lazán veszem.';

  @override
  String get receiptEdgeReceivedNoted => 'Megjött. Nyugtázva. Köszönöm.';

  @override
  String receiptEdgeReceivedRicher(String amount) {
    return 'Plusz $amount. Semmi izgalom.';
  }

  @override
  String get receiptEdgeReceivedThankYou => 'Előbb ért ide, mint a köszi.';

  @override
  String get receiptEdgeReceivedMoodUp => 'Pénz be. Hangulat fel.';

  @override
  String get receiptEdgeReceivedGrace => 'Méltósággal átvéve.';

  @override
  String get receiptEdgeReceivedAskTwice => 'Kétszer se kellett kérnem.';

  @override
  String get receiptEdgeReceivedUnscheduled => 'Fizetésnap, menetrenden kívül.';

  @override
  String get receiptEdgeReceivedNoMiddle => 'Megérkezett. Bank nem állt közé.';

  @override
  String get receiptEdgeReceivedCompliments => 'Bókok és utalások jöhetnek.';

  @override
  String get receiptEdgeIncomingAlmost => 'Mindjárt itt. Ne lesd folyton.';

  @override
  String get receiptEdgeIncomingLoading => 'Töltődik. Maradj nyugodt.';

  @override
  String get receiptEdgeIncomingRefreshing =>
      'Úton van. A frissítés nem segít.';

  @override
  String get receiptEdgeIncomingNotChecking => 'Úton van. Nem nézegetem.';

  @override
  String get receiptEdgeIncomingPending => 'Függőben. Mint a legtöbb jó dolog.';

  @override
  String get receiptEdgeIncomingPatienceMode =>
      'Érkezik. Türelem mód bekapcsolva.';

  @override
  String get receiptEdgeIncomingSnacks => 'Úton van. Nasi nem jár hozzá.';

  @override
  String get receiptEdgeIncomingMinute => 'A jó dolgokhoz idő kell.';

  @override
  String get receiptEdgeIncomingMotion => 'Pénz mozgásban.';

  @override
  String get receiptEdgeIncomingWatched => 'A figyelt utalás sosem ér ide.';

  @override
  String get receiptEdgeMovedFurniture => 'Átrendezem a bútorokat.';

  @override
  String get receiptEdgeMovedDidntLose => 'Áttettem. Nem vesztettem el.';

  @override
  String get receiptEdgeMovedPockets => 'Bal zseb, jobb zseb.';

  @override
  String get receiptEdgeMovedRelocated => 'Pénz, átköltöztetve.';

  @override
  String get receiptEdgeMovedNewRoom => 'Ugyanaz a gazda. Új szoba.';

  @override
  String get receiptEdgeMovedHousekeeping => 'Rendrakás, csak pénzben.';

  @override
  String get receiptEdgeMovedShuffle => 'Stratégiai átrendezés.';

  @override
  String get receiptEdgeMovedGrownUp => 'Pénzt mozgatok, mint egy felnőtt.';

  @override
  String get receiptEdgeMovedOrganised => 'Rendezett. Egy darabig.';

  @override
  String get receiptEdgeMovedTidying => 'Csak rendet rakok.';

  @override
  String get receiptEdgeMovedAllocating => 'Allokálok. Nagyon nyugodtan.';

  @override
  String get receiptEdgeBoughtOverthink => 'Nem gondoltam túl.';

  @override
  String get receiptEdgeBoughtPile => 'Ment a kupacra.';

  @override
  String get receiptEdgeBoughtAccumulation => 'Csendes gyűjtögetés.';

  @override
  String get receiptEdgeBoughtToldNoOne => 'Senkinek se szóltam. Eddig.';

  @override
  String get receiptEdgeBoughtNotTiming => 'Veszek, nem időzítek.';

  @override
  String receiptEdgeBoughtConviction(String amount) {
    return '$amount értékű meggyőződés.';
  }

  @override
  String get receiptEdgeBoughtPatience =>
      'Első lépés: venni. Második: türelem.';

  @override
  String get receiptEdgeBoughtNoise => 'Veszek. A zajt kiszűröm.';

  @override
  String get receiptEdgeBoughtBackToDay => 'Megvettem. Megyek a dolgomra.';

  @override
  String get receiptEdgeBoughtShoes => 'Van, aki cipőt vesz.';

  @override
  String get receiptEdgeSoldKeptCool => 'Eladtam egy kicsit. Hidegvérrel.';

  @override
  String get receiptEdgeSoldNoRegrets => 'Átváltva. Semmi megbánás. Egyelőre.';

  @override
  String get receiptEdgeSoldDidntCheck => 'Eladva. Az árat többet nem nézem.';

  @override
  String get receiptEdgeSoldLiquidity => 'Likviditás megszerezve.';

  @override
  String get receiptEdgeSoldLeftDrama => 'A pénzt vittem. A drámát nem.';

  @override
  String get receiptEdgeSoldSleeping => 'Eladva. Nyugodtan alszom.';

  @override
  String get receiptEdgeSoldCashPosition => 'A készpénz is pozíció.';

  @override
  String get receiptEdgeSoldDeliberately => 'Készpénzbe tettem. Szándékosan.';

  @override
  String get receiptEdgeSoldPressed => 'Eladás gomb: megnyomva. Nyugodtan.';

  @override
  String get receiptEdgeSoldLittleCash => 'Egy kis készpénz sosem árt.';

  @override
  String get receiptEdgePredictedCommitted => 'Elköteleződtem. Nagyjából.';

  @override
  String get receiptEdgePredictedHardPart => 'A várakozás a nehéz rész.';

  @override
  String get receiptEdgePredictedSkin => 'Vélemény, immár téttel.';

  @override
  String get receiptEdgePredictedNails => 'Leadva. A körmöm még megvan.';

  @override
  String get receiptEdgePredictedTookSide =>
      'Oldalt választottam. Hidegvérrel.';

  @override
  String get receiptEdgePredictedJustMySide =>
      'Nem tanács. Csak az én oldalam.';

  @override
  String get receiptEdgePredictedResolution => 'Találkozunk, ha eldőlt.';

  @override
  String receiptEdgePredictedThatsThePost(String amount, String side) {
    return '$side, $amount. Ennyi volt a poszt.';
  }

  @override
  String get receiptEdgeUpInUpOut => 'Be. Fel. Ki.';

  @override
  String get receiptEdgeUpEgo => 'Nyereség elvive. Ego otthagyva.';

  @override
  String get receiptEdgeUpWhileGreen => 'Kiszálltam, amíg zöld volt.';

  @override
  String get receiptEdgeUpWhenToLeave => 'Időben kiszállni is tudomány.';

  @override
  String receiptEdgeUpDoneHere(String amount) {
    return '$amount. Végeztem.';
  }

  @override
  String get receiptEdgeUpBooked => 'Elkönyvelve.';

  @override
  String get receiptEdgeUpNoEncore => 'Zöld kiszállás. Nincs ráadás.';

  @override
  String get receiptEdgeUpGreed => 'A kapzsiság nem stratégia.';

  @override
  String get receiptEdgeUpDiscipline => 'Pluszban léptem le. Ritka fegyelem.';

  @override
  String get receiptEdgeUpWinIsWin => 'Nyereség az nyereség.';

  @override
  String get receiptEdgeDownDignity => 'Veszteség lezárva. Méltóság megvan.';

  @override
  String get receiptEdgeDownExits => 'Kiszállni is tudni kell.';

  @override
  String get receiptEdgeDownQuick => 'Tévedtem, de gyorsan.';

  @override
  String get receiptEdgeDownLessonKept => 'Korán ki. A lecke marad.';

  @override
  String get receiptEdgeDownStubborn => 'Inkább kint, mint makacsul.';

  @override
  String get receiptEdgeDownTookL => 'Bebuktam. A nyugtát megtartom.';

  @override
  String get receiptEdgeDownNotMyDay => 'Lezártam. Nem az én napom.';

  @override
  String get receiptEdgeDownZeroTears => 'Piros kiszállás. Nulla könny.';

  @override
  String get receiptEdgeDownHalfSkill => 'Beismerni a tudás fele.';

  @override
  String receiptEdgeDownTuition(String amount) {
    return '$amount. Tandíj kifizetve.';
  }

  @override
  String get receiptEdgeFlatRoundTrip => 'Oda-vissza út. Szuvenír nélkül.';

  @override
  String get receiptEdgeFlatWiser => 'Ott vagyok, ahol kezdtem. Okosabban.';

  @override
  String get receiptEdgeFlatZeroStress => 'Nullszaldó. Nulla stressz.';

  @override
  String get receiptEdgeFlatNoHarm => 'Kár nincs. Baj nincs.';

  @override
  String get receiptEdgeFlatShrugged => 'A piac vállat vont. Én is.';

  @override
  String get receiptEdgeFlatStory => 'Nettó eredmény: egy sztori.';

  @override
  String get receiptEdgeLostNextQuestion => 'Következő kérdés.';

  @override
  String get receiptEdgeLostRudely => 'A piac nem értett egyet. Durván.';

  @override
  String get receiptEdgeLostHumour => 'Egyet buktam. A humorom megvan.';

  @override
  String get receiptEdgeLostCompany => 'Tévedtem, de jó társaságban.';

  @override
  String get receiptEdgeLostOnMe => 'Ez az én számlámra megy.';

  @override
  String get receiptEdgeLostConfidence => 'Soványabb tárca. Önbizalom a régi.';

  @override
  String get receiptEdgeLostWrongly => 'Megmondtam. Rosszul.';

  @override
  String get receiptEdgeLostGraceful => 'Elegánsan veszíteni is flex.';

  @override
  String get receiptEdgeLostOddsWereOdds => 'Az esély esély volt.';

  @override
  String get receiptEdgeLostAlreadyMoved => 'Lépünk tovább. Már léptem is.';

  @override
  String get receiptEdgeLostUpLesson => 'Egy tipp mínusz. Egy lecke plusz.';

  @override
  String get receiptEdgePaidResolved => 'Eldőlt. Megjött.';

  @override
  String get receiptEdgePaidNormal => 'Megjött a kifizetés. Csak lazán.';

  @override
  String receiptEdgePaidInFull(String amount) {
    return '$amount, hiánytalanul kifizetve.';
  }

  @override
  String get receiptEdgePaidCourtesy => 'Fizetésnap, mert igazam volt.';

  @override
  String get receiptEdgeOpenedPulse => 'Pozíció nyitva. Pulzus normális.';

  @override
  String get receiptEdgeOpenedCalmly => 'Nyugodtan be. Nyugodtan ki.';

  @override
  String receiptEdgeOpenedInAt(String price) {
    return 'Beszállás: $price. Feljegyezve.';
  }

  @override
  String get receiptEdgeOpenedNotRefreshing =>
      'Bent. Nem frissítek percenként.';

  @override
  String get receiptEdgeOpenedSized => 'Meggyőződés, felelős méretben.';

  @override
  String get receiptEdgeOpenedJustMine => 'Nem tanács. Csak az én kötésem.';

  @override
  String get receiptEdgeOpenedUnderstanding =>
      'A grafikon és én értjük egymást.';

  @override
  String get receiptEdgeOpenedMyProblem => 'Én szálltam be. Az én gondom.';

  @override
  String get receiptEdgeOpenedEither => 'Bármelyik irányra készen.';

  @override
  String shareMessageChallengeNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, a tippem: $outcome, $title. Válaszd a másik oldalt, vagy tarts velem. $amount én állom: $url';
  }

  @override
  String shareMessageChallengeUnnamed(
      String outcome, String title, String amount, String url) {
    return 'A tippem: $outcome, $title. Válaszd a másik oldalt, vagy tarts velem. $amount én állom: $url';
  }

  @override
  String get claimChallengeOtherSide => 'A másik oldalt választom';

  @override
  String get claimChallengeSameSide => 'Ugyanaz az oldal, mint a barátodé';

  @override
  String claimChallengeFriendOn(String outcome) {
    return 'A barátod tippje: $outcome';
  }

  @override
  String get activityLatest => 'Legújabbak';

  @override
  String get activityEarlier => 'Korábbiak';

  @override
  String polyRowLeads(String leader, String chance) {
    return '$leader vezet · $chance';
  }

  @override
  String get predictAboveTarget => 'a cél felett';

  @override
  String get predictBelowTarget => 'a cél alatt';

  @override
  String get sendAPrediction => 'Előrejelzés küldése';

  @override
  String get sendAnInvestment => 'Befektetés küldése';

  @override
  String get sendAPredictionSub =>
      'Megkapják az általad választott előrejelzést';

  @override
  String get sendAnInvestmentSub =>
      'Megkapják az általad választott befektetést';

  @override
  String get sendPickOutcomeSub => 'Válaszd ki, melyik kimenetelt kapják';

  @override
  String get sendPickAmountSub => 'Mennyit kapnak?';

  @override
  String get sendToAFriendLabel => 'Barátnak';

  @override
  String get sendPickRowSub => 'Vagy befektetés. Keress piacot, válassz oldalt';

  @override
  String get chartSheetChartType => 'Diagramtípus';

  @override
  String get chartGroupTrend => 'Trend';

  @override
  String get chartGroupMomentum => 'Momentum';

  @override
  String get chartGroupVolatility => 'Volatilitás';

  @override
  String get chartGroupDisplay => 'Megjelenítés';

  @override
  String get chartLogScaleNote => 'Azonos % mozgás, azonos magasság';

  @override
  String get chartYourTrades => 'Az ügyleteid';

  @override
  String get chartYourTradesNote => 'A vételeid és eladásaid itt';

  @override
  String get chartIndSmaNote => 'Hosszú távú trend, lassan fordul';

  @override
  String get chartIndStNote => 'Követő stop, amely a trenddel fordul';

  @override
  String get chartIndSrsiNote => 'Gyors túlvett és túladott kilengések';

  @override
  String get chartIndAtrNote => 'Mekkorát mozdul általában egy periódus';

  @override
  String get chartIndIchimokuNote => 'Trend és szintek egy felhőben';

  @override
  String get chartIndPivotNote => 'A mai szintek a tegnapi sávból';

  @override
  String get chartIndAdxNote => 'Milyen erős a trend';

  @override
  String get chartIndObvNote => 'Alátámasztja-e a forgalom a mozgást';

  @override
  String get chartIndVp => 'Volumenprofil';

  @override
  String get chartIndVpNote => 'Árak, ahol a legtöbb kereskedés zajlott';

  @override
  String chartPriceLimit(String name) {
    return '$name kikapcsolva: az árra négy fér';
  }

  @override
  String chartIndSettingsTitle(String name) {
    return '$name beállításai';
  }

  @override
  String get chartParamLength => 'Hossz';

  @override
  String get chartParamFast => 'Gyors';

  @override
  String get chartParamSlow => 'Lassú';

  @override
  String get chartParamSignal => 'Jelzés';

  @override
  String get chartParamMultiplier => 'Szorzó';

  @override
  String get chartParamRsiLength => 'RSI hossza';

  @override
  String get chartParamStochLength => 'Sztochasztikus hossz';

  @override
  String get chartParamSmoothK => '%K simítás';

  @override
  String get chartParamSmoothD => '%D simítás';

  @override
  String get chartParamRows => 'Sorok';

  @override
  String get chartParamSmoothing => 'Simítás';

  @override
  String get chartParamConversion => 'Konverziós vonal';

  @override
  String get chartParamBase => 'Alapvonal';

  @override
  String get chartParamSpanB => 'Span B';

  @override
  String get chartParamDisplacement => 'Eltolás';

  @override
  String get polyPeriodMatch => 'Mérkőzés';

  @override
  String get polyPeriodFullGame => 'Teljes mérkőzés';

  @override
  String polyPeriodGame(int number) {
    return '$number. játék';
  }

  @override
  String polyPeriodMap(int number) {
    return '$number. pálya';
  }

  @override
  String polyPeriodSet(int number) {
    return '$number. szett';
  }

  @override
  String get polyPeriodFirstHalf => '1. félidő';

  @override
  String get polyPeriodSecondHalf => '2. félidő';

  @override
  String polyPeriodQuarter(int number) {
    return 'Q$number';
  }

  @override
  String polyPeriodPeriod(int number) {
    return '$number. harmad';
  }

  @override
  String get polyPeriodFirstFive => 'Első 5 játékrész';

  @override
  String get polyPeriodFirstInning => '1. játékrész';

  @override
  String get polyLineSetHandicap => 'Szetthendikep';

  @override
  String get polyLineTotalGames => 'Összes játék';

  @override
  String get polyLineTotalSets => 'Összes szett';

  @override
  String get polyLineTotalKills => 'Összes ölés';

  @override
  String get polyLineTotalRounds => 'Összes kör';

  @override
  String get polyLineDuration => 'Időtartam';

  @override
  String get polyLineTeamTotals => 'Csapatösszesítők';

  @override
  String get polyLinePlayers => 'Játékosok';

  @override
  String polyLinesNotTrading(int count) {
    return 'Még nincs kereskedés · $count';
  }

  @override
  String polyLinesSettled(int count) {
    return 'Eldőlt · $count';
  }

  @override
  String get polySideOver => 'Felett';

  @override
  String get polySideUnder => 'Alatt';

  @override
  String get sendPickCardSub => 'Válassz piacot, oldalt és összeget';

  @override
  String get sendPredictionCta => 'Előrejelzés küldése';

  @override
  String get sendInvestmentCta => 'Befektetés küldése';

  @override
  String get sendPickYourFriend => 'A barátod';

  @override
  String sendPickGets(String who, String amount, String market, String side) {
    return '$who $amount összeget kap erre: $market — $side';
  }

  @override
  String sendPickSideAtChance(String side, String chance) {
    return '$side, $chance eséllyel';
  }

  @override
  String get sendPickHowItWorks => 'Átveszi, majd egy koppintással megteszi';

  @override
  String get shareCardPredictionForYou => 'Előrejelzés neked';

  @override
  String shareCardPredictionForNamed(String name) {
    return '$name, egy előrejelzés neked';
  }

  @override
  String get slipShareEnterAmount => 'Add meg a küldendő összeget';

  @override
  String slipShareMinimum(String amount) {
    return 'A küldéshez legalább $amount kell';
  }

  @override
  String slipShareYesOnly(String outcome) {
    return 'Csak az Igen küldhető erre: $outcome. Válts Igenre a küldéshez.';
  }

  @override
  String get sendPickMarketHow =>
      'Keress egy piacot, válassz oldalt és összeget, majd koppints Salra a küldéshez';

  @override
  String slipSendCta(String amount, String side) {
    return '$amount küldése · $side';
  }

  @override
  String slipSendYesOnly(String outcome) {
    return 'Csak az Igen küldhető erre: $outcome';
  }

  @override
  String get sendPickChipFriend => 'Küldés egy barátnak';

  @override
  String get sendPickSearchHint => 'Előrejelzések és befektetések keresése';

  @override
  String get sendPickSheetTitle => 'Válassz ajándékot';

  @override
  String sendPickSheetTitleNamed(String name) {
    return 'Válassz ajándékot $name részére';
  }

  @override
  String sendPickChipForNamed(String name) {
    return '$name részére';
  }

  @override
  String sendPickTradeSide(String side) {
    return '$side küldése';
  }

  @override
  String get sendPickBarPickOutcome => 'Válassz kimenetelt';

  @override
  String sendPickBarBuyingFor(String name) {
    return 'Te veszed meg, $name kapja';
  }

  @override
  String get sendPickBarBuyingForFriend => 'Egy barátodnak veszed';

  @override
  String get inviteCardCaps => 'Meghívást kaptál';

  @override
  String inviteCardDiscount(String discount) {
    return '$discount kedvezmény';
  }

  @override
  String get inviteCardFees => 'a Kute díjaiból';

  @override
  String get inviteCardJoin => 'Csatlakozz hozzám a Kute-on';

  @override
  String get inviteCardUseCode => 'Regisztrációnál használd a kódomat';

  @override
  String get shareEdgeInviteWelcome => 'Idehoztalak. Szívesen.';

  @override
  String get shareEdgeInviteGroupChat =>
      'A csoportos csevegésednek ez kellett.';

  @override
  String get shareEdgeInviteSurprised =>
      'Ajánlottak. Tégy úgy, mintha meglepődnél.';

  @override
  String get shareEdgeInviteTwice => 'Ne kelljen kétszer kérnem.';

  @override
  String get shareEdgeInviteChainLetter => 'Nem lánclevél. Kicsit jobb annál.';

  @override
  String get shareEdgeInviteCut =>
      'Én részesedést kapok. Te kedvezményt. Mindenki jól jár.';

  @override
  String get shareEdgeInviteFees => 'Alacsonyabb díjak. Ugyanannyi vélemény.';

  @override
  String get shareEdgeInviteDog =>
      'A kedvezmény valódi. A kutya rezzenéstelen.';

  @override
  String get balanceGoalShareMyLevel => 'A szintem megosztása';

  @override
  String get goalCardCaps => 'A szintem';

  @override
  String get shareEdgeGoalNotFlex => 'Nem hencegés. Csak egy szint.';

  @override
  String get shareEdgeGoalUnimpressed =>
      'Sal megnézte. Továbbra sem hatódott meg.';

  @override
  String get shareEdgeGoalNoRush => 'Szintről szintre. Semmi sietség.';

  @override
  String get shareEdgeGoalNobodyAsked => 'Senki nem kérdezte. Mégis megosztom.';

  @override
  String get shareEdgeGoalSaysNothing =>
      'Sal szerint ez semmiség. Ezt gyakran mondja.';

  @override
  String get shareEdgeGoalOnPurpose => 'Lassú emelkedés. Szándékosan.';

  @override
  String get shareEdgeGoalNoTrophy =>
      'Nincs trófea. Csak egy kutya és egy szint.';

  @override
  String get shareEdgeGoalYourTurn => 'Te jössz. Sal megvár.';

  @override
  String get receiveArrivesAsBitcoin => 'Bitcoinként érkezik';

  @override
  String get sendEmailNoLightning => 'E-mail, nincs Lightning-cím';

  @override
  String get barNeedLightningAddress => 'Nincs Lightning-cím';

  @override
  String get orderNoticePlacingPrediction =>
      'Előrejelzésed leadása folyamatban';

  @override
  String get orderNoticePlacingOrder => 'Megbízásod leadása folyamatban';

  @override
  String get orderNoticeWaitingMoney => 'Várjuk, hogy megérkezzen a pénzed';

  @override
  String get orderNoticeConverting => 'Dollárjaid átváltása';

  @override
  String get orderNoticeSettingUp => 'Fiókod beállítása';

  @override
  String get orderNoticeSending => 'Megbízásod küldése';

  @override
  String get orderNoticeConfirming => 'Megerősítés a platformmal';

  @override
  String get orderNoticePredictionPlaced => 'Előrejelzés leadva';

  @override
  String get orderNoticeOrderPlaced => 'Megbízás leadva';

  @override
  String get orderNoticePredictionNotPlaced => 'Az előrejelzés nem lett leadva';

  @override
  String get orderNoticeOrderNotPlaced => 'A megbízás nem lett leadva';

  @override
  String get orderNoticeNotConfirmed => 'Még nincs megerősítve';

  @override
  String get orderNoticeOpenToSee =>
      'Nyisd meg a Kute-ot, hogy lásd, mi történt.';

  @override
  String get orderNoticeProgressChannel => 'Folyamatban lévő megbízások';

  @override
  String get orderNoticeProgressChannelDescription =>
      'Egy előrejelzés vagy megbízás állása, amíg a Kute a háttérben van.';

  @override
  String get orderNoticeResultChannel => 'Megbízások eredménye';

  @override
  String get orderNoticeResultChannelDescription =>
      'Hogy a Kute háttérben léte alatt leadott előrejelzés vagy megbízás sikerült-e.';

  @override
  String get predictionsInstant => 'Azonnali';

  @override
  String get categoryInstantLengths => '5 perc · 15 perc · 1 óra · 4 óra';

  @override
  String get categoryFiveMinuteMarkets => '5 perces piacok';

  @override
  String predictRoundNow(String time) {
    return 'Most · $time';
  }

  @override
  String get predictRoundNoPricesYet => 'Még nincs ár';

  @override
  String predictQuickWin(String amount, String payout) {
    return '$amount · nyeremény $payout';
  }

  @override
  String predictUpOrDownLength(String asset, String length) {
    return '$asset fel vagy le · $length';
  }

  @override
  String get standingPlacingPrediction => 'Előrejelzésed leadása folyamatban';

  @override
  String get standingPlacingOrder => 'Megbízásod leadása folyamatban';

  @override
  String get standingPlacingInvestment => 'Befektetésed leadása folyamatban';

  @override
  String get standingPredictionPlaced => 'Előrejelzés leadva';

  @override
  String get standingOrderPlaced => 'Megbízás leadva';

  @override
  String get standingPredictionFailed =>
      'Az előrejelzésed nem lett leadva. A pénz az Előrejelzésekben van, elérhető.';

  @override
  String get standingOrderFailed =>
      'A megbízásod nem lett leadva. A pénz a Befektetésben van, elérhető.';

  @override
  String get standingPredictionCancelled =>
      'Megszakítva. A pénz az Előrejelzésekben marad, elérhető.';

  @override
  String get standingOrderCancelled =>
      'Megszakítva. A pénz a Befektetésben marad, elérhető.';

  @override
  String standingPriceMoved(String price) {
    return 'Az ár $price lett. Koppints, hogy az új áron add le.';
  }

  @override
  String get standingStagePlacing => 'Leadás';

  @override
  String get standingStageApproval => 'Jóváhagyásodra vár';

  @override
  String get activityDollarsYield => 'Dollárhozam';

  @override
  String chartHintPointOf(int current, int total) {
    return '$current. pont (összesen $total): koppints a grafikonra.';
  }

  @override
  String get chartHintFinishShape =>
      'A befejezéshez koppints újra az utolsó pontra.';

  @override
  String get chartToolGroupChannels => 'Csatornák';

  @override
  String get chartToolGroupFibonacci => 'Fibonacci';

  @override
  String get chartToolGroupPositionsMeasure => 'Pozíciók és mérés';

  @override
  String chartToolGroupShowAll(String group) {
    return 'Minden eszköz: $group';
  }

  @override
  String get chartLineWidth => 'Vonalvastagság';

  @override
  String get chartFillOpacity => 'Kitöltés';

  @override
  String get chartDrawingLabels => 'Címkék';

  @override
  String get chartTextSize => 'Szövegméret';

  @override
  String get chartFibLevels => 'Szintek';

  @override
  String chartPositionTarget(String price, String change) {
    return 'Cél $price  $change';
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
      other: '$count gyertya',
    );
    return '$_temp0 · $duration';
  }

  @override
  String get hlAdvTpNotPlaced => 'A take-profit nem került be.';

  @override
  String get hlAdvSlNotPlaced => 'A stop-loss nem került be.';

  @override
  String get hlAdvTpSlNotPlaced =>
      'A take-profit és a stop-loss nem került be.';

  @override
  String hlAdvScaleLegsPlaced(int placed, int total) {
    return 'Csak $placed megbízás került be a(z) $total-ből.';
  }

  @override
  String get hlAdvPartlyFilled => 'A megbízás részben teljesült';

  @override
  String get hlAdvStillOpen => 'Még nyitott';

  @override
  String get hlAdvRestStillOpen => 'A megbízás többi része még nyitott.';

  @override
  String hlAdvTwapMinimum(String amount) {
    return 'A TWAP megbízásnak legalább $amount kell legyen.';
  }

  @override
  String hlAdvTwapRunning(int minutes) {
    return 'A TWAP megbízásod $minutes percig fut.';
  }

  @override
  String hlAdvScaleCountRange(int min, int max) {
    return 'A lépcsőzetes megbízás $min–$max megbízást vesz fel.';
  }

  @override
  String get hlAdvScaleSamePrice => 'A kezdő és a záró ár nem lehet azonos.';

  @override
  String get hlAdvScaleBelowPrice =>
      'Mindkét árnak a jelenlegi ár alatt kell lennie.';

  @override
  String get hlAdvScaleAbovePrice =>
      'Mindkét árnak a jelenlegi ár felett kell lennie.';

  @override
  String get hlAdvSlPastLiquidation =>
      'Ez a stop-loss a becsült likvidációs áron túl van, így a pozíció előbb likvidálódhat.';

  @override
  String get hlAdvTrailingNotApproved =>
      'A megbízás teljesült, de a követő stop nem került be, mert nem hagytad jóvá.';

  @override
  String get getAppBannerTitle => 'Töltsd le a Kute appot';

  @override
  String get getAppBannerSubtitle => 'Elérhető iPhone-ra és Androidra';

  @override
  String get chartPriceScale => 'Árskála';

  @override
  String get shareOpenInBrowserSafari =>
      'Ez az oldal egy másik alkalmazásban van megnyitva. A Face ID-hoz és a tárcád megőrzéséhez nyisd meg a Safariban.';

  @override
  String get shareOpenInBrowserChrome =>
      'Ez az oldal egy másik alkalmazásban van megnyitva. A hozzáférési kulcs használatához és a tárcád megőrzéséhez nyisd meg a Chrome-ban.';

  @override
  String get shareOpenInAppBody => 'Megvan a Kute alkalmazás? Nyisd meg ott.';

  @override
  String get shareOpenInApp => 'Megnyitás az alkalmazásban';

  @override
  String get hlLeftLedgerStopsOpen =>
      'A Ledgerrel történő zárás nem törli a pozíció stop és take profit megbízásait: minden törléshez a Ledgerére van szükség. Törölje őket a Megbízásokban, hogy ne zárjanak le egy új pozíciót.';

  @override
  String get maxChoiceDollars => 'Dollár';

  @override
  String get maxChoiceWallet => 'Dollár és Bitcoin';

  @override
  String get maxChoiceWalletNote =>
      'A Bitcoinod dollárra váltjuk ehhez a megbízáshoz.';

  @override
  String get passkeyFoundTitleOne => 'Megtaláltuk a tárcádat';

  @override
  String get passkeyFoundTitleMany => 'Megtaláltuk a tárcáidat';

  @override
  String passkeyFoundBodyOne(String method) {
    return 'Ezzel van mentve: $method. Állítsd vissza, vagy hozz létre új tárcát.';
  }

  @override
  String passkeyFoundBodyMany(String method) {
    return 'Ezzel vannak mentve: $method. Állíts vissza egyet, vagy hozz létre új tárcát.';
  }

  @override
  String get passkeyFoundRestore => 'Visszaállítás';

  @override
  String get passkeyFoundCreateNew => 'Új tárca létrehozása';

  @override
  String get passkeyFoundFindOlder => 'Régebbi tárcák keresése';

  @override
  String get passkeyFoundFindNewer => 'Újabb tárcák keresése';

  @override
  String get passkeyReadyTitle => 'Hozd létre a tárcádat';

  @override
  String passkeyReadyBody(String method) {
    return 'Kész: $method. Létrehozod vele a tárcádat?';
  }

  @override
  String get orderWaiting => 'Várakozik';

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
    return '$outcome vétele · $price vagy kevesebb áron';
  }

  @override
  String waitingPolySellLine(String outcome, String price) {
    return '$outcome eladása · $price vagy több áron';
  }

  @override
  String waitingNowFillsAt(String now, String price) {
    return 'Most $now · teljesül $price áron';
  }

  @override
  String waitingFillsAt(String price) {
    return 'Teljesül $price áron';
  }

  @override
  String waitingBuyAt(String price) {
    return 'vétel $price áron';
  }

  @override
  String waitingSellAt(String price) {
    return 'eladás $price áron';
  }

  @override
  String waitingNowAbove(String now, String percent) {
    return 'Most $now · $percent az árad felett';
  }

  @override
  String waitingNowBelow(String now, String percent) {
    return 'Most $now · $percent az árad alatt';
  }

  @override
  String waitingNowAtPrice(String now) {
    return 'Most $now · az áradon';
  }

  @override
  String waitingTwapElapsed(String percent) {
    return '$percent% telt el';
  }

  @override
  String get orderScreenYourPrice => 'Az árad';

  @override
  String get orderScreenNow => 'Most';

  @override
  String orderScreenAbove(String percent) {
    return '$percent felett';
  }

  @override
  String orderScreenBelow(String percent) {
    return '$percent alatt';
  }

  @override
  String get orderScreenFilledSoFar => 'Eddig teljesült';

  @override
  String get orderScreenChangePrice => 'Ár módosítása';

  @override
  String get orderScreenChangePriceSub =>
      'Húzd el az árad vonalát a grafikonon';

  @override
  String get orderScreenCancel => 'Megbízás törlése';

  @override
  String get orderScreenEnded => 'Már nem várakozik';

  @override
  String get webMovedTitle => 'A Kute Money elköltözött';

  @override
  String webMovedBodyPasskey(String address, String method) {
    return 'A Kute Money mostantól itt van: $address. Ott jelentkezz be ezzel: $method.';
  }

  @override
  String webMovedBodyPhrase(String address) {
    return 'A Kute Money mostantól itt van: $address. Írd le a 12 szavadat, aztán ott jelentkezz be velük.';
  }

  @override
  String webMovedOpen(String address) {
    return '$address megnyitása';
  }

  @override
  String get passkeyChoiceFooterWeb =>
      'A belépésedet a böngésződ vagy a jelszókezelőd jelkulcsként menti. Ha megtartod ezt a jelkulcsot, mindig vissza tudsz lépni.';

  @override
  String get restoreUsePasskeyWeb => 'Jelkulcs használata';

  @override
  String get restorePasskeyFailedWeb =>
      'A Kute nem tudta visszaállítani ezt a tárcát a jelkulcsoddal. Próbáld újra.';
}
