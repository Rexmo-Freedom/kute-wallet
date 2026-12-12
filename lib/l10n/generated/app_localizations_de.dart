// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String slipFundingInInvestingNormalTicket(String amount) {
    return 'Deine $amount sind in Investieren. Das Ticket ist wieder eine normale 1x-Order.';
  }

  @override
  String slipFundingInDollarsNormalTicket(String amount) {
    return 'Deine $amount sind in Dollar. Das Ticket ist wieder eine normale 1x-Order.';
  }

  @override
  String get slipAdvancedOrderOnItsWay =>
      'Deine Order aus Erweitert ist noch unterwegs. Eine neue Order geht, sobald sie fertig ist.';

  @override
  String get hlNoOrderMoneyInInvesting =>
      'Es wurde keine Order platziert. Das Geld liegt in deinem Investitionsguthaben.';

  @override
  String get hlExpoMoveNotReduceOnly =>
      'Diese Order ist nicht nur reduzierend, daher kann sie nicht verschoben werden, solange deine Position hier einen Hebel oder ein gemeinsames Guthaben nutzt. Storniere sie und platziere eine nur reduzierende Order.';

  @override
  String get slipLiqDependsOnShared =>
      'Hängt von den anderen Positionen ab, die dieses Guthaben teilen';

  @override
  String get slipLiqNoteTiers =>
      'Große Positionen werden früher liquidiert (die Margin-Stufen der Plattform).';

  @override
  String get hlExpoReductionNoBracket =>
      'Eine Order, die diese Position verkleinert, geht nur reduzierend raus und kann daher keinen Take-Profit oder Stop-Loss tragen. Entferne sie, um sie zu platzieren.';

  @override
  String get hlLeverageNotAvailable => 'Hebel ist gerade nicht verfügbar.';

  @override
  String get hlExpoAboveOffer =>
      'Diese Position nutzt mehr Hebel, als hier angeboten wird, daher kannst du sie nur verkleinern oder schließen.';

  @override
  String get hlExpoCloseFirst =>
      'Diese Position nutzt einen Hebel oder ein gemeinsames Guthaben. Schließe sie, bevor du die Gegenseite eröffnest.';

  @override
  String get hlLeverageSettingGone =>
      'Die Position oder Orders, für die diese Order berechnet wurde, gibt es nicht mehr. Prüfe die Order erneut.';

  @override
  String hlSimpleTicketPosition(String setting) {
    return 'Deine Position in diesem Markt nutzt $setting. Aufstocken geht über Erweitert.';
  }

  @override
  String hlSimpleTicketOrders(String setting) {
    return 'Deine offenen Orders in diesem Markt nutzen $setting. Neue Orders hier werden über Erweitert platziert.';
  }

  @override
  String get slipLiqNotEstimated => 'Nicht geschätzt';

  @override
  String get hlExpoCrossPosition =>
      'Diese Position nutzt ein gemeinsames Guthaben, daher kannst du sie hier nur verkleinern oder schließen.';

  @override
  String hlLeverageAboveMarketMax(int max) {
    return 'Dieser Markt erlaubt einen Hebel von bis zu $max×.';
  }

  @override
  String get hlCrossMarginUnavailable =>
      'Gemeinsames Guthaben ist für diese Order nicht verfügbar.';

  @override
  String hlLeverageSetByPosition(String setting) {
    return 'Deine Position in diesem Markt nutzt $setting. Eine Order hier muss dasselbe nutzen.';
  }

  @override
  String hlLeverageSetByOrders(String setting) {
    return 'Deine offenen Orders in diesem Markt nutzen $setting. Eine Order hier muss dasselbe nutzen.';
  }

  @override
  String get hlLeverageSettingUnreadable =>
      'Der Hebel dieses Markts konnte nicht geprüft werden. Versuche es gleich noch einmal.';

  @override
  String get hlLeverageSettingChecking => 'Hebel dieses Markts wird geprüft.';

  @override
  String hlLeverageLossLine(String leverage, String pct) {
    return 'Bei $leverage× kostet eine Bewegung von etwa $pct % gegen dich den ganzen Betrag.';
  }

  @override
  String get hlLeverageSharedLine =>
      'Mit gemeinsamem Guthaben kann ein Verlust bei dieser Position auch dein restliches Geld unter Investieren kosten, nicht nur diesen Betrag.';

  @override
  String get hlLeverageLockedPosition =>
      'Festgelegt durch deine offene Position in diesem Markt.';

  @override
  String get hlLeverageLockedOrders =>
      'Festgelegt durch deine offenen Orders in diesem Markt.';

  @override
  String get hlExpoLeveragedPosition =>
      'Diese Position nutzt einen Hebel, daher kannst du sie hier nur verkleinern oder schließen.';

  @override
  String get webBiometricOfferBody =>
      'Öffne Kute beim nächsten Mal, ohne deine PIN einzugeben. Deine PIN funktioniert weiterhin.';

  @override
  String get webBiometricOfferFailed =>
      'In diesem Browser ließ es sich nicht einschalten. Deine PIN öffnet Kute weiterhin.';

  @override
  String webBiometricOfferWalletTitle(String method) {
    return 'Kute mit $method öffnen';
  }

  @override
  String webBiometricOfferWalletBody(String method) {
    return 'Nutze statt deiner PIN dasselbe $method wie für deine Wallet. Es wird kein neuer Passkey erstellt.';
  }

  @override
  String get webBiometricBrowserPasskeyTitle =>
      'Passkey für diesen Browser speichern?';

  @override
  String get webBiometricBrowserPasskeyBody =>
      'Wenn du das einschaltest, wird in deinem Passwortmanager ein Passkey für diesen Browser gespeichert. Er öffnet Kute nur hier, und deine PIN funktioniert weiterhin.';

  @override
  String get hlExpoNothingToReduce =>
      'Hier gibt es keine Position, die dieser Auftrag verkleinern könnte.';

  @override
  String get hlRejectNoAccount =>
      'Es ist noch kein Geld zum Handeln da. Füge Geld hinzu, bevor du diesen Auftrag aufgibst.';

  @override
  String get hlExpoPositionUnknown =>
      'Deine Position in diesem Markt konnte nicht geprüft werden. Versuche es gleich noch einmal.';

  @override
  String get hlProtectStopBelowPrice =>
      'Setze den Stop-Loss unter den aktuellen Preis, sonst schließt er die Position sofort.';

  @override
  String get hlProtectStopAbovePrice =>
      'Setze den Stop-Loss über den aktuellen Preis, sonst schließt er die Position sofort.';

  @override
  String get hlProtectTakeAbovePrice =>
      'Setze den Take-Profit über den aktuellen Preis, sonst schließt er die Position sofort.';

  @override
  String get hlProtectTakeBelowPrice =>
      'Setze den Take-Profit unter den aktuellen Preis, sonst schließt er die Position sofort.';

  @override
  String get hlProtectLimitAtOrBelowTrigger =>
      'Setze den Limitpreis auf oder unter den Auslösepreis.';

  @override
  String get hlProtectLimitAtOrAboveTrigger =>
      'Setze den Limitpreis auf oder über den Auslösepreis.';

  @override
  String get hlProtectStopPastLiquidation =>
      'Dieser Stop liegt jenseits des Liquidationspreises: Die Position würde liquidiert, bevor er auslöst.';

  @override
  String get hlProtectLimitFillsNow =>
      'Dieser Preis liegt jenseits des Marktpreises: Er wird sofort ausgeführt, zur höheren Taker-Gebühr.';

  @override
  String hlProtectCloseCancelsOrders(int count) {
    return 'Wenn du alles schließt, werden auch die Stop- und Take-Profit-Aufträge storniert ($count).';
  }

  @override
  String get hlProtectOrdersCancelledRow => 'Schutzaufträge storniert';

  @override
  String get hlProtectOrdersNotCancelledRow => 'Schutzaufträge noch offen';

  @override
  String get hlProtectCancelAfterCloseFailed =>
      'Die Stop- und Take-Profit-Aufträge konnten nicht storniert werden. Storniere sie unter Aufträge, damit sie keine neue Position schließen.';

  @override
  String get hlProtectReplaceCancelFailed =>
      'Dein neuer Stop-Loss ist platziert, aber der alte konnte nicht storniert werden. Storniere ihn unter Aufträge.';

  @override
  String hlProtectExistingStop(String price) {
    return 'Diese Position hat bereits einen Stop-Loss bei $price. Beim Ersetzen wird der alte erst storniert, wenn der neue platziert ist.';
  }

  @override
  String hlProtectExistingStops(int count) {
    return 'Diese Position hat bereits $count Stop-Losses. Beim Ersetzen werden die alten erst storniert, wenn der neue platziert ist.';
  }

  @override
  String get hlProtectReplaceStop => 'Ersetzen';

  @override
  String get hlProtectAddStop => 'Weiteren hinzufügen';

  @override
  String get hlProtectCancelAllTitle => 'Alle Aufträge stornieren?';

  @override
  String hlProtectCancelAllCount(int count) {
    return 'Damit werden alle offenen Aufträge storniert ($count).';
  }

  @override
  String hlProtectCancelAllWithStops(int count, int stops) {
    return 'Damit werden alle offenen Aufträge storniert ($count), davon $stops, die eine Position schützen.';
  }

  @override
  String get hlProtectCancelAllPredictionsToo =>
      'Deine Predictions-Aufträge werden ebenfalls storniert.';

  @override
  String hlProtectSizeLeft(String left, String total) {
    return '$left von $total übrig';
  }

  @override
  String hlProtectPercentFilled(String percent) {
    return '$percent % ausgeführt';
  }

  @override
  String get hlProtectTrailPending =>
      'Dein letzter Trailing-Stop in diesem Markt ist noch nicht bestätigt. Prüfe deine offenen Aufträge. Es wurde kein zweiter Auftrag gesendet.';

  @override
  String hlProtectStopAt(String price) {
    return 'Stop bei $price';
  }

  @override
  String get hlProtectCancelOrderTitle => 'Diesen Auftrag stornieren?';

  @override
  String get totalBalance => 'Gesamtguthaben';

  @override
  String get or => 'oder';

  @override
  String get recoverAccount => 'Konto wiederherstellen';

  @override
  String get recoverPickWalletOne => 'Dieses Wallet wiederherstellen?';

  @override
  String get recoverPickWalletMany => 'Wähle ein Wallet zum Wiederherstellen';

  @override
  String get setPin => 'PIN festlegen';

  @override
  String get unlock => 'Entsperren';

  @override
  String get exchange => 'Umtausch';

  @override
  String get pay => 'Bezahlen';

  @override
  String get home => 'Start';

  @override
  String get analytics => 'Analysen';

  @override
  String get currency => 'Währung';

  @override
  String get language => 'Sprache';

  @override
  String get bitcoinUnit => 'Bitcoin-Einheit';

  @override
  String get deleteWallet => 'Wallet löschen';

  @override
  String get receiving => 'Empfang';

  @override
  String get sending => 'Versand';

  @override
  String get portuguese => 'Portugiesisch';

  @override
  String get english => 'Englisch';

  @override
  String get assets => 'Assets';

  @override
  String get comingSoon => 'Demnächst';

  @override
  String get swap => 'Tauschen';

  @override
  String get receive => 'Empfangen';

  @override
  String get fastest => 'Am schnellsten';

  @override
  String get paste => 'Einfügen';

  @override
  String get flash => 'Flash';

  @override
  String get sent => 'Gesendet';

  @override
  String get received => 'Empfangen';

  @override
  String get fee => 'Gebühr';

  @override
  String get allTransactions => 'Alle Transaktionen';

  @override
  String get confirm => 'Bestätigen';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get yes => 'Ja';

  @override
  String get outgoing => 'Ausgehend';

  @override
  String get incoming => 'Eingehend';

  @override
  String get multiple => 'Mehrere';

  @override
  String get amount => 'Betrag';

  @override
  String get type => 'Typ';

  @override
  String get invoice => 'Rechnung';

  @override
  String get pleaseAuthenticateToOpenTheApp =>
      'Bitte authentifiziere dich, um die App zu öffnen';

  @override
  String get invalidAddress => 'Ungültige Adresse';

  @override
  String get transactionSent => 'Transaktion gesendet';

  @override
  String get transactionReceived => 'Transaktion empfangen';

  @override
  String get unconfirmed => 'Unbestätigt';

  @override
  String get confirmed => 'Bestätigt';

  @override
  String get unknown => 'Unbekannt';

  @override
  String get burn => 'Verbrennen';

  @override
  String get settings => 'Einstellungen';

  @override
  String get swaps => 'Swaps';

  @override
  String get orderId => 'Auftrags-ID';

  @override
  String get receivedAt => 'Empfangen am';

  @override
  String get sendTransaction => 'Transaktion senden';

  @override
  String get status => 'Status';

  @override
  String get confirmations => 'Bestätigungen';

  @override
  String get needed => 'Benötigt';

  @override
  String get processing => 'In Bearbeitung';

  @override
  String get done => 'Fertig';

  @override
  String get error => 'Fehler';

  @override
  String get details => 'Details';

  @override
  String get days => 'Tage';

  @override
  String get weeks => 'Wochen';

  @override
  String get amountIsTooSmall => 'Betrag ist zu klein';

  @override
  String get deleted => 'Gelöscht';

  @override
  String get delete => 'Löschen';

  @override
  String get claimed => 'Abgeholt';

  @override
  String get claim => 'Abholen';

  @override
  String get currentBalance => 'Aktuelles Guthaben';

  @override
  String get addressCopiedToClipboard =>
      'Adresse in die Zwischenablage kopiert';

  @override
  String get refund => 'Rückerstattung';

  @override
  String get custom => 'Eigene';

  @override
  String get spending => 'Ausgaben';

  @override
  String get income => 'Einnahmen';

  @override
  String get words => 'Wörter';

  @override
  String get word => 'Wort';

  @override
  String get backupWallet => 'Wallet sichern';

  @override
  String get verify => 'Prüfen';

  @override
  String get incorrectSelectionsPleaseTryAgain =>
      'Falsche Auswahl. Bitte versuche es erneut.';

  @override
  String get balance => 'Guthaben';

  @override
  String get today => ' heute';

  @override
  String get skip => 'Überspringen';

  @override
  String get send => 'Senden';

  @override
  String get change => 'Wechselgeld';

  @override
  String get services => 'Dienste';

  @override
  String get wallets => 'Wallets';

  @override
  String get security => 'Sicherheit';

  @override
  String get logout => 'Abmelden';

  @override
  String get networkFee => 'Netzwerkgebühr';

  @override
  String get failed => 'Fehlgeschlagen';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get createWallet => 'Wallet erstellen';

  @override
  String get dashboards => 'Dashboards';

  @override
  String get charts => 'Charts';

  @override
  String get history => 'Verlauf';

  @override
  String get transactionDetails => 'Transaktionsdetails';

  @override
  String get date => 'Datum';

  @override
  String get pending => 'Ausstehend';

  @override
  String get origin => 'Herkunft';

  @override
  String get name => 'Name';

  @override
  String get completed => 'Abgeschlossen';

  @override
  String get instant => 'Sofort';

  @override
  String get openSupportChat => 'Support-Chat öffnen';

  @override
  String get paymentId => 'Zahlungs-ID';

  @override
  String get welcome => 'Willkommen,';

  @override
  String get dailyLimit => 'Tageslimit';

  @override
  String get recover => 'Wiederherstellen';

  @override
  String get affiliate => 'Partner';

  @override
  String get share => 'Teilen';

  @override
  String get copy => 'Kopieren';

  @override
  String get silver => 'Silber';

  @override
  String get gold => 'Gold';

  @override
  String get registered => 'Registriert:';

  @override
  String get submit => 'Absenden';

  @override
  String get affiliateCode => 'Partnercode';

  @override
  String get close => 'Schließen';

  @override
  String get insufficientFunds => 'Unzureichendes Guthaben';

  @override
  String get waiting => 'Warten';

  @override
  String get amounts => 'Beträge';

  @override
  String get fees => 'Gebühren';

  @override
  String get awaitingPayment => 'Warte auf Zahlung';

  @override
  String get about => 'Über ';

  @override
  String get paymentReceived => 'Zahlung erhalten';

  @override
  String get totalFees => 'Gebühren gesamt';

  @override
  String get confirmPin => 'PIN bestätigen';

  @override
  String get pinsDoNotMatch => 'PINs stimmen nicht überein';

  @override
  String get attemptsRemaining => 'Versuche übrig';

  @override
  String get support => 'Support';

  @override
  String get price => 'Preis: ';

  @override
  String get register => 'Registrieren';

  @override
  String get bitcoin => 'Bitcoin';

  @override
  String get username => 'Benutzername';

  @override
  String get payments => 'Zahlungen';

  @override
  String get migrate => 'Migrieren';

  @override
  String get invalidInput => 'Ungültige Eingabe';

  @override
  String get warning => 'Warnung';

  @override
  String get information => 'Information';

  @override
  String get fromAsset => 'Von Asset';

  @override
  String get toAsset => 'Zu Asset';

  @override
  String get providerFee => 'Anbietergebühr';

  @override
  String get networkFee2 => 'Netzwerkgebühr';

  @override
  String get minAmount => 'Mindestbetrag';

  @override
  String get price2 => 'Preis';

  @override
  String get feeRate => 'Gebührensatz';

  @override
  String get loading => 'Wird geladen...';

  @override
  String get buy => 'Kaufen';

  @override
  String get sell => 'Verkaufen';

  @override
  String get deposit => 'Einzahlen';

  @override
  String get serviceFee => 'Servicegebühr';

  @override
  String get store => 'Shop';

  @override
  String get paymentStatus => 'Zahlungsstatus';

  @override
  String get paid => 'Bezahlt';

  @override
  String get asset => 'Asset';

  @override
  String get recipient => 'Empfänger';

  @override
  String get confirmation => 'Bestätigung';

  @override
  String get transactionId => 'Transaktions-ID';

  @override
  String get copied => 'Kopiert';

  @override
  String get blocks => 'Blöcke';

  @override
  String get purchase => 'Kauf';

  @override
  String get purchaseBitcoin => 'Bitcoin kaufen';

  @override
  String get next => 'Weiter';

  @override
  String get accounts => 'Konten';

  @override
  String get searchAction => 'Suchen';

  @override
  String get all => 'ALLE';

  @override
  String get confirmTransaction => 'Transaktion bestätigen';

  @override
  String get syncing => 'Synchronisiert';

  @override
  String get online => 'Online';

  @override
  String get offline => 'Offline';

  @override
  String get transactions => 'Transaktionen';

  @override
  String get optional => '(Optional)';

  @override
  String get recipientAddress => 'Empfängeradresse';

  @override
  String get variation => 'Veränderung';

  @override
  String get chatWithSupport => 'Mit dem Support chatten';

  @override
  String get id => 'ID';

  @override
  String get from => 'Von';

  @override
  String get to => 'An';

  @override
  String get paymentMethod => 'Zahlungsmethode';

  @override
  String get provider => 'Anbieter';

  @override
  String get sync => 'Synchronisieren';

  @override
  String get min => 'Min';

  @override
  String get max => 'Max';

  @override
  String get amountUseMaximum => 'Maximum verwenden';

  @override
  String get serviceFee2 => 'Servicegebühr';

  @override
  String get backupCompleted => 'Sicherung abgeschlossen';

  @override
  String get waitingForDeposit => 'Warte auf Einzahlung';

  @override
  String get refundInProgress => 'Rückerstattung läuft';

  @override
  String get shift => 'Shift';

  @override
  String get expiresAt => 'Läuft ab am';

  @override
  String get coin => 'Coin';

  @override
  String get network => 'Netzwerk';

  @override
  String get address => 'Adresse';

  @override
  String get memo => 'Memo';

  @override
  String get networkFeeUsd => 'Netzwerkgebühr USD';

  @override
  String get save => 'Speichern';

  @override
  String get copiedToClipboard => 'In die Zwischenablage kopiert';

  @override
  String get expired => 'Abgelaufen';

  @override
  String get receiveAddress => 'Empfangsadresse';

  @override
  String get mandatory => '(Pflichtfeld)';

  @override
  String get refreshing => 'Wird aktualisiert';

  @override
  String get release => 'Freigeben';

  @override
  String get insufficientBalance => 'Unzureichendes Guthaben';

  @override
  String get welcomeBack => 'Willkommen zurück';

  @override
  String get forgotPin2 => 'PIN vergessen?';

  @override
  String get biometricUnlock => 'Biometrisch entsperren';

  @override
  String get createAPin => 'PIN erstellen';

  @override
  String get confirmYourPin => 'PIN bestätigen';

  @override
  String get depositAddress => 'Einzahlungsadresse';

  @override
  String get rate => 'Kurs';

  @override
  String get marketData => 'Marktdaten';

  @override
  String get swapInitiated => 'Swap gestartet';

  @override
  String get reverse => 'Umkehren';

  @override
  String get refunded => 'Erstattet';

  @override
  String get comment => 'Kommentar';

  @override
  String get pleaseEnterAValidAmount => 'Bitte gib einen gültigen Betrag ein';

  @override
  String get usernameUpdatedSuccessfully => 'Benutzername aktualisiert!';

  @override
  String get editUsername => 'Benutzername bearbeiten';

  @override
  String get editLightningAddress => 'Lightning-Adresse bearbeiten';

  @override
  String get pleaseEnterAUsername => 'Bitte gib einen Benutzernamen ein.';

  @override
  String get saveChanges => 'Änderungen speichern';

  @override
  String get usernameAlreadyExists => 'Benutzername existiert bereits';

  @override
  String get anErrorOccurredPleaseTryAgain =>
      'Ein Fehler ist aufgetreten. Bitte versuche es erneut.';

  @override
  String get paymentPending => 'Zahlung ausstehend';

  @override
  String get expires => 'Läuft ab';

  @override
  String get description => 'Beschreibung';

  @override
  String get onChainTxid => 'On-Chain-TXID';

  @override
  String get paymentHash => 'Payment-Hash';

  @override
  String get sendTx => 'TX senden';

  @override
  String get verifyBackup => 'Sicherung prüfen';

  @override
  String get slow => 'Langsam';

  @override
  String get fast => 'Schnell';

  @override
  String get edit => 'Bearbeiten';

  @override
  String get transactionIdCopied => 'Transaktions-ID kopiert';

  @override
  String get quoting => 'Kursabfrage';

  @override
  String get valuation => 'Bewertung';

  @override
  String get allocation => 'Aufteilung';

  @override
  String get checking => 'Wird geprüft...';

  @override
  String get comingSoon2 => 'Demnächst';

  @override
  String get sendTo => 'Senden an';

  @override
  String get quoteExpired => 'Angebot abgelaufen';

  @override
  String get account => 'Konto';

  @override
  String get actionRequired => 'Aktion erforderlich';

  @override
  String get activeWallet => 'Aktives Wallet';

  @override
  String get activity => 'Aktivität';

  @override
  String get addressCopied => 'Adresse kopiert';

  @override
  String get addressMismatchTheAddressOnYourJadeDoesNotMatch =>
      'Adressen stimmen nicht überein! Die Adresse auf deinem Jade passt nicht.';

  @override
  String get addressMismatchTheAddressOnYourLedgerDoesNotMatch =>
      'Adressen stimmen nicht überein! Die Adresse auf deinem Ledger passt nicht.';

  @override
  String get addressVerifiedOnJade => 'Adresse auf Jade bestätigt';

  @override
  String get addressVerifiedOnLedger => 'Adresse auf Ledger bestätigt';

  @override
  String get afterYourDeviceSignsTheTransactionScanTheSignedQrCodeItDisplays =>
      'Sobald dein Gerät die Transaktion signiert hat, scanne den angezeigten signierten QR-Code.';

  @override
  String get appPin => 'App-PIN';

  @override
  String get appearance => 'Darstellung';

  @override
  String get available => 'Verfügbar';

  @override
  String get avg => 'Ø';

  @override
  String get btc => 'BTC';

  @override
  String get back => 'Zurück';

  @override
  String get bitcoinAddress => 'Bitcoin-Adresse';

  @override
  String get bitcoinNetwork => 'Bitcoin-Netzwerk';

  @override
  String get bitcoinLightningSpark => 'Bitcoin, Lightning & Spark';

  @override
  String get blockHeight => 'Blockhöhe';

  @override
  String get buys => 'Käufe';

  @override
  String get changeUnlockCode => 'Entsperrcode ändern';

  @override
  String get chooseWhichWalletsToIncludeInTheReport =>
      'Wähle, welche Wallets in den Bericht aufgenommen werden.';

  @override
  String get claimDeposit => 'Einzahlung abholen';

  @override
  String get clear => 'Löschen';

  @override
  String get confirmClaim => 'Abholung bestätigen';

  @override
  String get connectSign => 'Verbinden & signieren';

  @override
  String get continueLabel => 'Weiter';

  @override
  String get createdAt => 'Erstellt am';

  @override
  String get creatingWallet => 'Wallet wird erstellt...';

  @override
  String get currentWallet => 'Aktuelles Wallet';

  @override
  String get darkMode => 'Dunkelmodus';

  @override
  String get deselectAll => 'Alle abwählen';

  @override
  String get destinationNetwork => 'Zielnetzwerk';

  @override
  String get displayCurrency => 'Anzeigewährung';

  @override
  String get electrumNode => 'Bitcoin-Server';

  @override
  String get encrypted => 'Verschlüsselt';

  @override
  String get ensureTheNodeIsActiveIncorrectNodesMayShowIncorrectBalances =>
      'Stelle sicher, dass der Node aktiv ist. Falsche Nodes können falsche Guthaben anzeigen.';

  @override
  String get enterAmount => 'Gib einen Betrag ein.';

  @override
  String enterAAssetCodeAddress(String assetCode) {
    return 'Gib eine $assetCode-Adresse ein';
  }

  @override
  String get enterYourPinOnTheJadeDevice => 'Gib deine PIN auf dem Jade ein...';

  @override
  String get errorLoadingUtxos => 'Coins konnten nicht geladen werden';

  @override
  String get errorLoadingData => 'Fehler beim Laden der Daten';

  @override
  String get errorLoadingPriceData => 'Fehler beim Laden der Kursdaten';

  @override
  String get export => 'Exportieren';

  @override
  String get exportPeriod => 'Zeitraum';

  @override
  String get exportPeriodAllTime => 'Gesamter Zeitraum';

  @override
  String get exportPeriodThisYear => 'Dieses Jahr';

  @override
  String get exportPeriodLastYear => 'Letztes Jahr';

  @override
  String get exportPeriodLast90Days => 'Letzte 90 Tage';

  @override
  String get exportOrientationOnly =>
      'Dieser Bericht dient nur deiner persönlichen Orientierung. Er ist kein Steuerdokument und kann unvollständig oder ungenau sein.';

  @override
  String get exportActivitySubtitle =>
      'PDF-Bericht oder CSV-Tabelle deiner Wallet-, Investieren- und Prognosen-Aktivität';

  @override
  String get exportTransactionsSheetTitle => 'Transaktionen exportieren';

  @override
  String get exported => 'Exportiert';

  @override
  String get failedToGetAddress => 'Adresse konnte nicht abgerufen werden';

  @override
  String get failedToLoadUtxos => 'Coins konnten nicht geladen werden';

  @override
  String get fasterIsMoreExpensiveSlowerIsCheaperButTakesLonger =>
      'Schneller ist teurer. Langsamer ist günstiger, dauert aber länger.';

  @override
  String get feeRate2 => 'Gebührensatz';

  @override
  String get hlMarketInvestCta => 'Investieren';

  @override
  String get financials => 'Finanzen';

  @override
  String get createAccount => 'Konto erstellen';

  @override
  String get startTaglineLead => 'Veränderung beginnt mit ';

  @override
  String get startTaglineAccent => 'dir.';

  @override
  String get goBack => 'Zurück';

  @override
  String get gotIt => 'Verstanden';

  @override
  String get howItWorks2 => 'So funktioniert\'s';

  @override
  String get importSignedFile => 'Signierte Datei importieren';

  @override
  String get importTheSignedFileBackFromYourSdCard =>
      'Importiere die signierte Datei von deiner SD-Karte.';

  @override
  String get incorrectPin => 'Falsche PIN';

  @override
  String get inputsOutputs => 'Inputs / Outputs';

  @override
  String get insufficientBalanceForFees =>
      'Guthaben reicht nicht für die Gebühren';

  @override
  String get invalidAddressOrAmount =>
      'Ungültige Adresse oder ungültiger Betrag';

  @override
  String get liquidity => 'LIQUIDITÄT';

  @override
  String get lastUpdated => 'Zuletzt aktualisiert';

  @override
  String get lastAttemptWalletWillBeErased =>
      'Letzter Versuch. Das Wallet wird gelöscht.';

  @override
  String get lightMode => 'Heller Modus';

  @override
  String get lightningBitcoin => 'Lightning Bitcoin';

  @override
  String get loadTheFileOnYourSigningDeviceAndApproveTheTransaction =>
      'Lade die Datei auf dein Signiergerät und bestätige die Transaktion.';

  @override
  String get mustBe6Digits => 'Muss 6 Ziffern haben';

  @override
  String get netFlow => 'Nettofluss';

  @override
  String get networkSpeed => 'Netzwerkgeschwindigkeit';

  @override
  String get feeEstimateUnavailable =>
      'Gebührenschätzung nicht verfügbar. Versuche es erneut oder lege eine eigene Gebühr fest.';

  @override
  String get feeRatesStale =>
      'Aktuelle Gebührensätze sind gerade nicht verfügbar. Das sind aktuelle Schätzungen.';

  @override
  String feeSpeedTimeRate(String time, String rate) {
    return '$time  ·  $rate sat/vB';
  }

  @override
  String get advanced => 'Erweitert';

  @override
  String customFeeActive(String rate) {
    return 'Eigene Gebühr: $rate sat/vB';
  }

  @override
  String coinSelectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Coins ausgewählt',
      one: '1 Coin ausgewählt',
    );
    return '$_temp0';
  }

  @override
  String get coinSelectionToSend => 'Zu senden';

  @override
  String get coinSelectionEstimatedFee => 'Geschätzte Gebühr';

  @override
  String get coinSelectionEnough =>
      'Genug für die Zahlung und die Netzwerkgebühr.';

  @override
  String get coinSelectionNotEnough =>
      'Noch nicht genug. Wähle mehr Coins aus.';

  @override
  String get coinSelectionAutomaticHint =>
      'Die automatische Auswahl wählt die Coins für dich.';

  @override
  String get coinSelectionDrainHint =>
      'Jeder ausgewählte Coin wird vollständig gesendet.';

  @override
  String get noUtxosAvailable => 'Keine Coins verfügbar';

  @override
  String get noActiveWalletFound => 'Kein aktives Wallet gefunden.';

  @override
  String get noPriceDataForThisRange => 'Keine Kursdaten für diesen Zeitraum';

  @override
  String get noResults => 'Keine Ergebnisse';

  @override
  String get noTransactionSelected => 'Keine Transaktion ausgewählt';

  @override
  String get noTransactionsToExport => 'Keine Transaktionen zum Exportieren';

  @override
  String get noWalletSelected => 'Kein Wallet ausgewählt';

  @override
  String get nodeId => 'Node-ID';

  @override
  String get notAvailable => 'Nicht verfügbar';

  @override
  String get onlyLowercaseLettersNumbersAndAreAllowed2 =>
      'Nur Kleinbuchstaben, Zahlen und „._-“ sind erlaubt.';

  @override
  String get out => 'Aus';

  @override
  String get overview => 'Übersicht';

  @override
  String get pasteSignedTransactionHere =>
      'Signierte Transaktion hier einfügen...';

  @override
  String get pasteTheSignedTransactionBelowAndSubmit =>
      'Füge die signierte Transaktion unten ein und sende sie ab.';

  @override
  String get pleaseEnterAWalletName => 'Bitte gib einen Wallet-Namen ein';

  @override
  String get pleaseEnterAnAddress => 'Bitte gib eine Adresse ein.';

  @override
  String get pleaseSetUpYourPinFirst => 'Bitte richte zuerst deine PIN ein';

  @override
  String get popular => 'Beliebt';

  @override
  String get preferences => 'Präferenzen';

  @override
  String get preimage => 'Preimage';

  @override
  String get private => 'Privat';

  @override
  String get receiveBitcoin => 'Bitcoin empfangen';

  @override
  String get refunding => 'Wird erstattet';

  @override
  String get refundingDeposit => 'Einzahlung wird erstattet';

  @override
  String get rename => 'Umbenennen';

  @override
  String get renameWallet => 'Wallet umbenennen';

  @override
  String get requirements => 'Anforderungen:';

  @override
  String get scan => 'Scannen';

  @override
  String get scanSignedQr => 'Signierten QR scannen';

  @override
  String get seeAll => 'Alle anzeigen';

  @override
  String get selectAll => 'Alle auswählen';

  @override
  String get selectADateRange => 'Wähle einen Zeitraum.';

  @override
  String get selectTheCorrectWordForEachPosition2 =>
      'Wähle das richtige Wort für jede Position';

  @override
  String get sells => 'Verkäufe';

  @override
  String get signedTransactionDoesNotMatchOriginalBroadcastAborted =>
      'Die signierte Transaktion stimmt nicht mit dem Original überein. Senden aus Sicherheitsgründen abgebrochen.';

  @override
  String get showThisQrCodeToYourSigningDeviceAndLetItScanAllFrames =>
      'Zeige diesen QR-Code deinem Signiergerät und lass es alle Frames scannen.';

  @override
  String get signTheTransactionWithYourExternalToolOrDevice =>
      'Signiere die Transaktion mit deinem externen Tool oder Gerät.';

  @override
  String get sparkTransfer => 'Spark-Überweisung';

  @override
  String get split => 'Aufteilen';

  @override
  String get tapBelowToConnectYouLlBePromptedToOpenTheBitcoinAppIfNeeded =>
      'Tippe unten, um dich zu verbinden. Falls nötig, wirst du aufgefordert, die Bitcoin-App zu öffnen.';

  @override
  String get technicalDetails => 'Technische Details';

  @override
  String get timestamp => 'Zeitstempel';

  @override
  String get total => 'Gesamt';

  @override
  String get totalFee => 'Gesamtgebühr';

  @override
  String hlYieldAvailableLine(String amount) {
    return '$amount verfügbar';
  }

  @override
  String get trackAddress => 'Adresse beobachten';

  @override
  String get trading => 'Investieren';

  @override
  String get turnOnYourJadeAndEnableBluetooth =>
      'Schalte dein Jade ein und aktiviere Bluetooth.';

  @override
  String get txId => 'Tx-ID';

  @override
  String get unclaimedDeposit => 'Nicht abgeholte Einzahlung';

  @override
  String get verifyYourBackup => 'Sicherung prüfen';

  @override
  String get verifyOnJade => 'Auf Jade prüfen';

  @override
  String get verifyOnLedger => 'Auf Ledger prüfen';

  @override
  String get verifying => 'Wird geprüft...';

  @override
  String get viewInMempool => 'In Mempool ansehen';

  @override
  String get viewOnSparkScan => 'Auf Spark Scan ansehen';

  @override
  String get volume => 'Volumen';

  @override
  String get vout => 'Vout';

  @override
  String get walletCreated => 'Wallet erstellt';

  @override
  String get walletName => 'Wallet-Name';

  @override
  String get watchOnly => 'Nur ansehen';

  @override
  String get withdraw => 'Abheben';

  @override
  String get youReceive => 'Du erhältst';

  @override
  String get youSend => 'Du sendest';

  @override
  String get k10Min => '~10 Min.';

  @override
  String get k30Min => '~30 Min.';

  @override
  String get k60Min => '~60 Min.';

  @override
  String get predictions => 'Prognosen';

  @override
  String get enterPinToContinue => 'PIN eingeben, um fortzufahren';

  @override
  String get verifyYourIdentity => 'Bestätige deine Identität';

  @override
  String get restoreSecretsTitle =>
      'Stelle deine Wallets auf diesem Telefon wieder her';

  @override
  String get restoreSecretsBody =>
      'Dein Wallet-Schlüssel bleibt zu deiner Sicherheit auf deinem alten Telefon und wurde nicht mit deinen Daten übertragen. Stelle jedes Wallet wieder her, um hier weiterzumachen.';

  @override
  String get restoreNeedsRecovery => 'Wiederherstellung nötig';

  @override
  String get restoreWalletRestored => 'Wiederhergestellt';

  @override
  String get restoreEnterPhrase => 'Wiederherstellungsphrase eingeben';

  @override
  String restorePhraseMatch(String walletName) {
    return 'Diese Wörter passen zu $walletName.';
  }

  @override
  String get restorePhraseMismatch =>
      'Diese Wörter gehören zu einem anderen Wallet. Prüfe sie und versuche es erneut.';

  @override
  String restorePhraseUnverified(String walletName, String amount) {
    return 'Für $walletName ist keine Prüfung gespeichert. Diese Wörter halten $amount im Bitcoin-Netzwerk. Für dieses Wallet verwenden?';
  }

  @override
  String get restoreBalanceUnknown => 'einen unbekannten Betrag';

  @override
  String get restoreAddAsNewWallet => 'Als neues Wallet hinzufügen';

  @override
  String get restoreUseLegacyCopy =>
      'Gespeicherte Wiederherstellungskopie verwenden';

  @override
  String restoreUsePasskey(String account) {
    return 'Dein $account verwenden';
  }

  @override
  String restorePasskeyFailed(String account) {
    return 'Kute konnte dieses Wallet mit deinem $account nicht wiederherstellen. Versuche es erneut.';
  }

  @override
  String get restoreUsePhraseInstead => 'Stattdessen deine 12 Wörter verwenden';

  @override
  String get restoreStartFresh => 'Neu beginnen';

  @override
  String restoreStartFreshConfirm(String word) {
    return 'Gib $word ein, um alle Wallets von diesem Telefon zu entfernen.';
  }

  @override
  String get restoreStartFreshWord => 'LÖSCHEN';

  @override
  String get restoreWalletsAction => 'Wallets wiederherstellen';

  @override
  String get seedUnavailableBanner =>
      'Dieses Wallet muss auf diesem Telefon wiederhergestellt werden.';

  @override
  String get seedUnavailableAction => 'Wiederherstellen';

  @override
  String get storageUnavailableTitle =>
      'Kute kann gerade nicht auf den sicheren Speicher deines Telefons zugreifen.';

  @override
  String get storageUnavailableBody =>
      'Deine Wallets sind sicher. Versuche es gleich noch einmal.';

  @override
  String get storageUnavailableRetry => 'Erneut versuchen';

  @override
  String get pinSheetLocked =>
      'Zu viele falsche PINs. Kute ist vorerst gesperrt.';

  @override
  String get changePinBlocked =>
      'Kute kann deine PIN nicht ändern, solange ein Wallet nicht gelesen werden kann. Versuche es später erneut.';

  @override
  String get backupDoneDeviceBound =>
      'Mit deinen 12 Wörtern stellst du dieses Wallet auf einem neuen Telefon wieder her. Telefon-Backups und Übertragungen enthalten deinen Wallet-Schlüssel nicht.';

  @override
  String get walletsShowQr => 'QR-Code anzeigen';

  @override
  String get seedHiddenWhileRecording =>
      'Deine Wiederherstellungsphrase ist ausgeblendet, während dein Bildschirm aufgezeichnet wird.';

  @override
  String get seedScreenshotWarning =>
      'Du hast einen Screenshot deiner Wiederherstellungsphrase gemacht. Lösche ihn aus deinen Fotos, um dein Wallet zu schützen.';

  @override
  String lockedForTime(String time) {
    return 'Gesperrt für $time';
  }

  @override
  String get customFee => 'Eigene Gebühr';

  @override
  String get setLabel => 'Festlegen';

  @override
  String get standard => 'Standard';

  @override
  String get sendRouteDetails => 'Routendetails';

  @override
  String get sendRouteDetailsSubtitle =>
      'Wer das Geld bewegt und wohin es geht';

  @override
  String sendAssetOnNetwork(String asset, String network) {
    return '$asset auf $network';
  }

  @override
  String get sendWhichNetworkIsThisAddressOn =>
      'In welchem Netzwerk ist diese Adresse?';

  @override
  String get sendTapToChoose => 'Tippe zum Auswählen';

  @override
  String get sendThisWalletCanOnlySendBitcoin =>
      'Dieses Wallet kann nur Bitcoin senden.';

  @override
  String get sendWhereTo => 'Wohin?';

  @override
  String sendNetworkFeeFor(String speed) {
    return 'Netzwerkgebühr $speed';
  }

  @override
  String get scanOnlyFromSpendingWallet =>
      'Dieser Code kann nur aus deinem Ausgaben-Wallet bezahlt werden.';

  @override
  String get scanAddressOnAnotherNetwork =>
      'Diese Adresse ist in einem anderen Netzwerk. Wähle als Nächstes, in welchem.';

  @override
  String get hwUnsignedTransactionCopied => 'Unsignierte Transaktion kopiert';

  @override
  String get hwApproveOnLedger => 'Auf deinem Ledger bestätigen';

  @override
  String get hwApproveOnJade => 'Auf deinem Jade bestätigen';

  @override
  String get hwOtherWaysToSign => 'Andere Wege zum Signieren';

  @override
  String get hwExportUnsignedTransactionStep =>
      'Speichere die unsignierte Transaktionsdatei auf deiner SD-Karte oder im Gerätespeicher.';

  @override
  String get hwSaveUnsignedTransaction => 'Unsignierte Transaktion speichern';

  @override
  String get hwCopyUnsignedTransactionStep =>
      'Kopiere die unsignierte Transaktion und füge sie in dein Signier-Tool ein.';

  @override
  String get hwCopyUnsignedTransaction => 'Unsignierte Transaktion kopieren';

  @override
  String get hwNerdFormat => 'Format';

  @override
  String get hwNerdSize => 'Größe';

  @override
  String hwNerdBytes(String count) {
    return '$count Bytes';
  }

  @override
  String get hwNerdFingerprint => 'Wallet-Fingerprint';

  @override
  String get hwNerdUnsignedTransaction => 'Unsignierte Transaktion';

  @override
  String get qrHavingTroubleScanning => 'Probleme beim Scannen?';

  @override
  String get qrCouldNotBuild =>
      'Der QR-Code für diese Transaktion konnte nicht erstellt werden.';

  @override
  String qrTooLargeSwitchAnimated(String count) {
    return 'Diese Transaktion ist zu groß für einen einzelnen QR-Code. Wechsle zu Animiert, dann scannt dein Signiergerät alle $count Frames selbst.';
  }

  @override
  String get qrTooLargeUseAnimated =>
      'Diese Transaktion ist zu groß für einen einzelnen QR-Code. Verwende stattdessen Animiert.';

  @override
  String get sendApproveOnYourDeviceNext =>
      'Als Nächstes bestätigst du sie auf deinem Gerät';

  @override
  String get sendPreparingTransaction => 'Transaktion wird vorbereitet…';

  @override
  String get sendDetectedLightningPayment => 'Lightning-Zahlung';

  @override
  String get sendDetectedLightningAddress => 'Lightning-Adresse';

  @override
  String get sendVerifiedByBranta => 'Von Branta bestätigt';

  @override
  String get sendBrantaTampered =>
      'Branta meldet, dass diese Adresse ausgetauscht wurde. Prüfe sie mit dem Empfänger, bevor du sendest.';

  @override
  String get sendDetectedBitcoinAddress => 'Bitcoin-Adresse';

  @override
  String get sendDetectedSpendingWalletAddress =>
      'Adresse des Ausgaben-Wallets';

  @override
  String get sendDetectedEthereumStyleAddress => 'Adresse im Ethereum-Format';

  @override
  String get sendDetectedSolanaAddress => 'Solana-Adresse';

  @override
  String walletImportedWithOthers(String wallet) {
    return '$wallet erscheint jetzt bei deinen anderen Wallets.';
  }

  @override
  String get sendCouldNotSend =>
      'Senden fehlgeschlagen. Es hat nichts dein Wallet verlassen.';

  @override
  String get sendCouldNotComplete =>
      'Dieser Versand konnte nicht abgeschlossen werden. Prüfe deine Aktivität, bevor du es erneut versuchst.';

  @override
  String get sendCouldNotEstimateFee =>
      'Die Gebühr konnte nicht geschätzt werden. Versuche es erneut.';

  @override
  String get sendCouldNotPrepare =>
      'Diese Zahlung konnte nicht vorbereitet werden. Prüfe Betrag und Adresse und versuche es dann erneut.';

  @override
  String get scanCouldNotRead =>
      'Der Code konnte nicht gelesen werden. Versuche es erneut.';

  @override
  String get scanSecretRefused =>
      'Dieser Code sieht aus wie eine Wiederherstellungsphrase oder ein privater Schlüssel, nicht wie eine Adresse. Halte ihn geheim.';

  @override
  String get walletImportCouldNotImport =>
      'Dieses Wallet konnte nicht importiert werden. Versuche es erneut.';

  @override
  String get receiveWithdrawalCouldNotClaim =>
      'Diese Auszahlung konnte nicht abgeholt werden. Versuche es erneut.';

  @override
  String get hwCouldNotReadSignedFile =>
      'Die Datei konnte nicht gelesen werden. Wähle die signierte Transaktionsdatei und versuche es erneut.';

  @override
  String get hwCouldNotSignWithJade =>
      'Signieren mit deinem Jade fehlgeschlagen. Prüfe das Gerät und versuche es erneut.';

  @override
  String get jadeErrorWrongDevice =>
      'Dieses Jade ist nicht das mit diesem Wallet gekoppelte. Es wurde nichts signiert. Verbinde das gekoppelte Jade oder kopple dieses neu, indem du den Master-Fingerprint des Wallets aktualisierst.';

  @override
  String get medium => 'Mittel';

  @override
  String get claimFeeWarning =>
      'Die Gebühr beträgt mehr als die Hälfte des Einzahlungswerts';

  @override
  String get claimFeeExceedsDeposit =>
      'Die Gebühr übersteigt den Einzahlungswert';

  @override
  String get btcUsd => 'BTC/USD';

  @override
  String get longLabel => 'Long';

  @override
  String get shortLabel => 'Short';

  @override
  String get upLabel => 'Hoch';

  @override
  String get downLabel => 'Runter';

  @override
  String get backUpBannerTitle => 'Sichere dein Wallet';

  @override
  String get backUpBannerSubtitle => 'Falls du dein Telefon verlierst';

  @override
  String get backUpBannerAction => 'Sichern';

  @override
  String get cancelOrder => 'Auftrag stornieren';

  @override
  String get requestRefund => 'Rückerstattung anfordern';

  @override
  String get unspent => 'UNAUSGEGEBEN';

  @override
  String get scanQrCode => 'QR-Code scannen';

  @override
  String get importFile => 'Datei importieren';

  @override
  String get confirmImport => 'Import bestätigen';

  @override
  String get openBitcoinApp => 'Bitcoin-App öffnen';

  @override
  String get addWallet => 'Konto hinzufügen';

  @override
  String get recoveryPhrase => 'Wiederherstellungsphrase';

  @override
  String get qrError => 'QR-Fehler';

  @override
  String get satVb => 'sat/vB';

  @override
  String get method => 'Methode';

  @override
  String get payout => 'Auszahlung';

  @override
  String get maxSlippage => 'Max. Slippage';

  @override
  String get tapToRetry => 'Tippe, um es erneut zu versuchen';

  @override
  String get resolved => 'Entschieden';

  @override
  String get bid => 'Geld';

  @override
  String get ask => 'Brief';

  @override
  String feeAmountSats(String fee) {
    return '$fee sats';
  }

  @override
  String errorMessage(String err) {
    return 'Fehler: $err';
  }

  @override
  String get ledgerBitcoinAppNotOpenMessage =>
      'Dein Ledger ist verbunden, aber die Bitcoin-App ist noch nicht geöffnet.\\n\\nBitte öffne die Bitcoin-App auf deinem Ledger und tippe dann auf Erneut versuchen.';

  @override
  String get selectWalletType => 'Wallet-Typ wählen';

  @override
  String get chooseDeviceForXpub =>
      'Wähle das Gerät, das diesen xpub erzeugt hat';

  @override
  String connectViaBluetooth(String device) {
    return 'Per Bluetooth mit $device verbinden';
  }

  @override
  String get scanBitcoinAddressQr => 'QR-Code einer Bitcoin-Adresse scannen';

  @override
  String get findBitcoinAddressToTrack =>
      'Suche die Bitcoin-Adresse, die du beobachten willst.';

  @override
  String get tapToScanQrCode => 'Tippe unten, um den QR-Code zu scannen.';

  @override
  String get pasteBitcoinAddressFromClipboard =>
      'Bitcoin-Adresse aus der Zwischenablage einfügen';

  @override
  String get searchPredictions => 'Prognosen suchen...';

  @override
  String get labelOptional => 'Bezeichnung (optional)';

  @override
  String get bluetooth => 'Bluetooth';

  @override
  String get connectJade => 'Jade verbinden';

  @override
  String get connectLedger => 'Ledger verbinden';

  @override
  String get target => 'Ziel';

  @override
  String get attention => 'Achtung';

  @override
  String get sdCard => 'SD-Karte';

  @override
  String get utxoDust => 'Dust';

  @override
  String get coinMapAgeTitle => 'Alter';

  @override
  String get coinMapAgeDay => 'Unter einem Tag';

  @override
  String get coinMapAgeMonth => 'Unter einem Monat';

  @override
  String get coinMapAgeYear => 'Unter einem Jahr';

  @override
  String get coinMapAgeOlder => 'Über ein Jahr';

  @override
  String coinMapDustLegend(String sats) {
    return 'Dust unter $sats sats';
  }

  @override
  String get coinMapDustCoins => 'Dust-Coins';

  @override
  String get coinMapSmallCoins => 'Kleinere Coins';

  @override
  String coinMapAgeShortHours(int count) {
    return '$count Std.';
  }

  @override
  String coinMapAgeShortDays(int count) {
    return '$count T.';
  }

  @override
  String coinMapAgeShortMonths(int count) {
    return '$count Mon.';
  }

  @override
  String coinMapAgeShortYears(int count) {
    return '$count J.';
  }

  @override
  String get pinsDoNotMatchRetry =>
      'Das hat nicht gepasst. Gib sie erneut ein.';

  @override
  String get referrerFriendInvitedYou => 'Ein Freund hat dich eingeladen';

  @override
  String accountInviteMoreForRate(int count, String rate) {
    return 'Lade $count weitere Freunde ein, um $rate % zu verdienen';
  }

  @override
  String get restoreReconnectDeviceRow => 'Verbinde dein Gerät erneut';

  @override
  String get restoreAddAddressAgainRow => 'Füge die Adresse erneut hinzu';

  @override
  String get restoreImportWalletAgainRow => 'Importiere das Wallet erneut';

  @override
  String removeWalletTitle(String name) {
    return '$name von diesem Telefon entfernen?';
  }

  @override
  String get removeWalletHardwareBody =>
      'Deine Bitcoin bleiben auf deinem Gerät. Du kannst es jederzeit wieder hinzufügen.';

  @override
  String get removeWalletViewOnlyBody =>
      'Kute zeigt dieses Wallet nicht mehr an. Es wird nichts ausgegeben oder bewegt.';

  @override
  String get removeWalletTrackedBody =>
      'Kute beobachtet diese Adresse nicht mehr. Es wird nichts ausgegeben oder bewegt.';

  @override
  String get removeWalletHotBody =>
      'Du bekommst es nur mit seiner Wiederherstellungsphrase zurück. Stelle sicher, dass du sie aufgeschrieben hast.';

  @override
  String get removeWalletPasskeyBody =>
      'Du kannst es später mit dem Konto wieder hinzufügen, mit dem du es erstellt hast.';

  @override
  String get removeWalletAction => 'Entfernen';

  @override
  String get forgotPinTitle => 'PIN vergessen?';

  @override
  String get forgotPinBody =>
      'Füge es mit deinem Passkey oder deinen 12 Wörtern wieder hinzu.';

  @override
  String get forgotPinAction => 'Entfernen und neu beginnen';

  @override
  String get walletTypeHardware => 'Hardware-Wallet';

  @override
  String get walletTypeViewOnly => 'Nur ansehen';

  @override
  String get walletTypeTracked => 'Beobachtete Adresse';

  @override
  String get walletTypeBitcoin => 'Bitcoin-Wallet';

  @override
  String get walletTypeKute => 'Kute-Wallet';

  @override
  String get walletPublicKey => 'Öffentlicher Wallet-Schlüssel';

  @override
  String get walletPublicKeyShowFull => 'Ganzen Schlüssel anzeigen';

  @override
  String get sparkRecoveryNote =>
      'Spark ist eine schnelle Ebene auf Bitcoin, auf der Kute dein Guthaben hält. Nur du kontrollierst es. Eine normale Bitcoin-Wallet zeigt dieses Guthaben mit diesen Wörtern nicht. Stelle sie zur Wiederherstellung in einer Wallet mit Spark-Unterstützung wieder her, zum Beispiel Kute, Wallet of Satoshi oder Glow von Breez.';

  @override
  String get walletsNeverShareWordsPlain =>
      'Teile diese Wörter niemals. Wer sie hat, kann alles aus diesem Wallet nehmen.';

  @override
  String get viewOnlyWalletTitle => 'Wallet nur zum Ansehen';

  @override
  String get seedWordsViewOnlyNote =>
      'Dieses Wallet ist nur zum Ansehen. Seine Schlüssel sind nicht auf diesem Telefon, daher gibt es keine Wiederherstellungsphrase.';

  @override
  String get exportCollectingActivity => 'Deine Aktivität wird gesammelt';

  @override
  String get exportBuildingReport => 'Dein Bericht wird erstellt';

  @override
  String get exportFormatPdf => 'PDF';

  @override
  String get exportFormatCsv => 'CSV';

  @override
  String get settingsAdvancedSubtitle =>
      'Support-Infos und technische Optionen';

  @override
  String get settingsServerDefault => 'Standard';

  @override
  String get settingsServerCustom => 'Eigener';

  @override
  String get settingsServerCustomSubtitle => 'Dein eigener Server';

  @override
  String get settingsMoreServers => 'Weitere Server';

  @override
  String get settingsServerAddress => 'Serveradresse';

  @override
  String get settingsServerAddressExample =>
      'Zum Beispiel electrum.example.com:50002';

  @override
  String get settingsServerFormatError =>
      'Gib eine Serveradresse wie electrum.example.com:50002 oder eine https-Adresse ein.';

  @override
  String get importScanQrDescription => 'Scanne den QR-Code auf deinem Gerät';

  @override
  String get importFileDescription =>
      'Lade die Datei, die dein Gerät exportiert hat';

  @override
  String get importPasteDescription => 'Füge den Schlüssel hier ein';

  @override
  String get importPasteHint =>
      'Füge den öffentlichen Schlüssel deines Geräts ein';

  @override
  String get importKeyLooksGood => 'Sieht gut aus';

  @override
  String get importCustomPath => 'Eigener';

  @override
  String get importWhereIsQr => 'Wo finde ich den QR-Code?';

  @override
  String get scannerKeepInFrame => 'Halte den Code im Rahmen';

  @override
  String get trackAddressPasteHint => 'Bitcoin-Adresse einfügen';

  @override
  String get trackAddressWatchOnlyNote =>
      'Du kannst diese Adresse beobachten, aber nicht von ihr senden.';

  @override
  String get trackAddressHeroTitle => 'Bitcoin-Adresse beobachten';

  @override
  String get trackAddressHeroSubtitle =>
      'Sieh ihr Guthaben und ihre Aktivität in Kute.';

  @override
  String get settingsBackupAndRecovery => 'Sicherung und Wiederherstellung';

  @override
  String get settingsBackupAndRecoverySubtitle =>
      'Wiederherstellungsphrase ansehen';

  @override
  String get recoveryPhraseCopied =>
      'Wiederherstellungsphrase kopiert. Die Zwischenablage wird in 60 Sekunden geleert.';

  @override
  String recoveryPhraseLoadFailed(String walletName) {
    return 'Die Wiederherstellungsphrase für $walletName konnte nicht angezeigt werden. Bitte versuche es erneut.';
  }

  @override
  String get recoveryPhraseLoadFailedGeneric =>
      'Deine Wiederherstellungsphrase konnte nicht geladen werden. Bitte versuche es erneut.';

  @override
  String get enterPinToViewRecoveryPhrase =>
      'Gib deine PIN ein, um die Wiederherstellungsphrase zu sehen';

  @override
  String get recoveryPhraseInvalid =>
      'Diese Wörter ergeben keine gültige Wiederherstellungsphrase. Prüfe jedes Wort und versuche es erneut.';

  @override
  String get recoverWithRecoveryPhrase =>
      'Gib deine Wiederherstellungsphrase ein, um dein Wallet zurückzuholen.';

  @override
  String get recoveryPhraseSectionLabel => 'Wiederherstellungsphrase';

  @override
  String get recoverChoicePasskeyLookupFailed =>
      'Dein Wallet wurde nicht gefunden. Versuche es erneut oder melde dich mit deinen 12 Wörtern an.';

  @override
  String get recoverChoicePasskeyRestoreFailed =>
      'Dieses Wallet konnte nicht geöffnet werden. Versuche es erneut oder melde dich mit deinen 12 Wörtern an.';

  @override
  String get recoverChoiceNoPasskeyWallet =>
      'Es wurde kein Wallet gefunden. Melde dich stattdessen mit deinen 12 Wörtern an.';

  @override
  String passkeyChoiceTitle(String method) {
    return 'Mit $method entsperren';
  }

  @override
  String get passkeyChoiceTitleNoBiometrics => 'Richte dein Wallet ein';

  @override
  String passkeyChoiceSubtitle(String method) {
    return 'Kute schützt dein Wallet mit $method. Du musst nichts aufschreiben.';
  }

  @override
  String passkeyChoiceToggle(String method) {
    return '$method verwenden';
  }

  @override
  String passkeyChoiceFooter(String account) {
    return 'Dein Login wird mit deinem $account gespeichert. Behalte dieses Konto, dann kommst du auch auf einem neuen Telefon wieder rein.';
  }

  @override
  String get passkeyChoiceAppleAccount => 'Apple-Konto';

  @override
  String get passkeyChoiceGoogleAccount => 'Google-Konto';

  @override
  String get passkeyChoiceCancelled =>
      'Einrichtung abgebrochen. Es wurde nichts erstellt.';

  @override
  String get passkeyBackupSyncing => 'Backup wird synchronisiert…';

  @override
  String get passkeyFinishBackupTitle =>
      'Schließe das Speichern dieses Wallets ab';

  @override
  String get passkeyFinishBackupSubtitle =>
      'Speichert den Namen, nie deine Schlüssel';

  @override
  String get passkeyFinishBackupBody =>
      'Bestätige mit deinem Passkey, um den Namen dieses Wallets zu speichern, damit ein neues Telefon es findet. Deine Schlüssel werden nie geteilt.';

  @override
  String get passkeyFinishBackupFailed =>
      'Der Name dieses Wallets konnte nicht gespeichert werden. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get passkeyCreateNewTitle => 'Kein Passkey gefunden';

  @override
  String passkeyCreateNewBody(String method) {
    return 'Es wurde nichts erstellt. Stattdessen einen neuen Passkey für dieses Wallet mit $method erstellen?';
  }

  @override
  String get passkeyCreateNewAction => 'Neuen Passkey erstellen';

  @override
  String passkeyChoiceFallbackWords(String method) {
    return '$method konnte nicht eingerichtet werden. Dein Wallet wurde stattdessen mit Wiederherstellungswörtern erstellt.';
  }

  @override
  String get biometricFaceId => 'Face ID';

  @override
  String get biometricTouchId => 'Touch ID';

  @override
  String get biometricFingerprint => 'Fingerabdruck';

  @override
  String get biometricFaceUnlock => 'Gesichtsentsperrung';

  @override
  String get confirmationAddressTracked => 'Adresse hinzugefügt';

  @override
  String get errorCopyCreateWallet =>
      'Dein Wallet konnte nicht erstellt werden. Bitte versuche es erneut.';

  @override
  String get errorCopySetPin =>
      'Deine PIN konnte nicht gespeichert werden. Bitte versuche es erneut.';

  @override
  String get errorCopyUnlock =>
      'Kute konnte nicht entsperrt werden. Bitte versuche es erneut.';

  @override
  String get errorCopyRecoverWallet =>
      'Dieses Wallet konnte nicht wiederhergestellt werden. Prüfe die Wörter und versuche es erneut.';

  @override
  String get errorCopyImportWallet =>
      'Dieses Wallet konnte nicht hinzugefügt werden. Bitte versuche es erneut.';

  @override
  String get errorCopyTrackAddress =>
      'Diese Adresse konnte nicht hinzugefügt werden. Bitte versuche es erneut.';

  @override
  String get errorCopyReadFile =>
      'Die Datei konnte nicht gelesen werden. Bitte versuche es erneut.';

  @override
  String get errorCopyExport =>
      'Dein Bericht konnte nicht erstellt werden. Bitte versuche es erneut.';

  @override
  String get errorCopyChangePin =>
      'Deine PIN konnte nicht geändert werden. Bitte versuche es erneut.';

  @override
  String get restoreWriteFailedPlain =>
      'Kute konnte dieses Wallet nicht auf diesem Telefon speichern. Es wurde nichts gelöscht. Versuche es erneut.';

  @override
  String get swapRouteTemporarilyUnavailable =>
      'Diese Route ist vorübergehend nicht verfügbar. Bitte versuche es später erneut.';

  @override
  String get pleaseSetUpPINFirst => 'Bitte richte zuerst deine PIN ein';

  @override
  String connectingToDevice(String device) {
    return 'Verbinde mit $device...';
  }

  @override
  String get failedToRetrieveWalletData =>
      'Wallet-Daten konnten nicht abgerufen werden.';

  @override
  String get enterPINOnJadeDevice => 'Gib deine PIN auf dem Jade ein...';

  @override
  String get orderCancelled => 'Auftrag storniert';

  @override
  String get cannotSellTokenUnavailable =>
      'Verkauf nicht möglich: Token-ID nicht verfügbar';

  @override
  String soldShares(String shares, String outcome) {
    return '$shares Anteile von $outcome verkauft';
  }

  @override
  String get loadingAccount => 'Dein Konto wird geladen...';

  @override
  String get outcomeNotAvailable => 'Dieses Ergebnis ist noch nicht handelbar.';

  @override
  String orderPlaced(String shares, String outcome) {
    return 'Auftrag platziert: $shares Anteile von $outcome';
  }

  @override
  String get tradingUnavailableRegion =>
      'Der Handel ist in der Region eingeschränkt, in der sich deine Internetverbindung zu befinden scheint. Wenn du nicht dort bist, prüfe deine VPN-Einstellungen.';

  @override
  String get ohlcOpen => 'Eröffnung: ';

  @override
  String get ohlcHigh => 'Hoch: ';

  @override
  String get ohlcLow => 'Tief: ';

  @override
  String get ohlcClose => 'Schluss: ';

  @override
  String get ok => 'OK';

  @override
  String get betaSurveyTitle => 'Erzähl uns etwas über dich';

  @override
  String get betaSurveySubtitle =>
      'So können wir Kute auf Menschen wie dich zuschneiden. Ganz freiwillig.';

  @override
  String get betaSurveyGender => 'GESCHLECHT';

  @override
  String get betaSurveyMale => 'Männlich';

  @override
  String get betaSurveyFemale => 'Weiblich';

  @override
  String get betaSurveyAge => 'ALTERSGRUPPE';

  @override
  String get betaSurveyContinue => 'Weiter';

  @override
  String get betaSurveySkip => 'Diesen Schritt überspringen';

  @override
  String cashAppMinPerOrder(String amount) {
    return 'Das Minimum ist $amount pro Auftrag.';
  }

  @override
  String cashAppMaxPerOrder(String amount) {
    return 'Das Maximum ist $amount pro Auftrag.';
  }

  @override
  String get cashAppWaitingPayment => 'Warte auf deine Zahlung';

  @override
  String get cashAppScanInvoice =>
      'Oder scanne die Rechnung mit einem beliebigen Lightning-Wallet.';

  @override
  String get cashAppCopyInvoice => 'Rechnung kopieren';

  @override
  String get cashAppInvoiceCopied => 'Rechnung kopiert';

  @override
  String get cashAppWaitingForApp => 'Warte auf Cash App';

  @override
  String get cashAppOpenAgain => 'Cash App erneut öffnen';

  @override
  String get cashAppRefundNote =>
      'Falls du bereits bezahlt hast, wird der Betrag erstattet.';

  @override
  String get cashAppPaymentWindowEnded => 'Zahlungsfenster beendet';

  @override
  String get cashAppPaymentWindowEndedChecking =>
      'Zahlungsfenster beendet. Endgültiger Status wird geprüft.';

  @override
  String get cashAppCheckStatus => 'Status prüfen';

  @override
  String get cashAppCreateNewPurchase => 'Neuen Kauf erstellen';

  @override
  String get cashAppPreviousPurchaseTracked =>
      'Der vorherige Kauf bleibt in der Aktivität. Bereits gesendete Zahlungen werden weiter verfolgt.';

  @override
  String get cashAppCancelPurchase => 'Kauf abbrechen';

  @override
  String get cashAppCancelPurchaseTitle => 'Diesen Kauf abbrechen?';

  @override
  String get cashAppCancelPurchaseBody =>
      'Die Rechnung wird aus der Aktivität entfernt und es wird keine Zahlung mehr dafür erwartet. Brich nur ab, wenn du die Zahlung in Cash App nicht gesendet hast. Eine bereits gesendete Zahlung kommt trotzdem an.';

  @override
  String get cashAppKeepPurchase => 'Behalten';

  @override
  String get cashAppPurchaseCancelled => 'Kauf abgebrochen';

  @override
  String get cashAppInvoice => 'Cash App-Rechnung';

  @override
  String get cashAppBitcoinPurchased => 'Bitcoin gekauft';

  @override
  String get cashAppDollarsPurchased => 'Dollar gekauft';

  @override
  String coldWalletAddressUnavailable(String name) {
    return 'Für $name konnte keine Empfangsadresse abgerufen werden. Versuche es erneut.';
  }

  @override
  String get openCashApp => 'Cash App öffnen';

  @override
  String get purchaseProcessing => 'Dein Kauf wird verarbeitet...';

  @override
  String get purchaseFailed => 'Kauf fehlgeschlagen';

  @override
  String get tryAgain => 'Erneut versuchen';

  @override
  String get shareLink => 'Teilen';

  @override
  String get deletePayLink => 'Löschen';

  @override
  String get receiveInto => 'Empfangen auf';

  @override
  String get receiveScanOrShareSubtitle =>
      'Scanne oder teile diesen Code, um bezahlt zu werden.';

  @override
  String get receiveSyncingWalletCaption =>
      'Dein Wallet wird synchronisiert. Die Adresse erscheint gleich.';

  @override
  String get receiveBeneficiary => 'Begünstigter';

  @override
  String get receiveFailedToGetRate => 'Kurs konnte nicht abgerufen werden';

  @override
  String get receiveNetworkErrorTapToRetry =>
      'Netzwerkfehler. Tippe, um es erneut zu versuchen.';

  @override
  String get receiveUsdcWalletNotReady =>
      'Dein Prognosen-Konto wird noch eingerichtet. Versuche es gleich noch einmal.';

  @override
  String get receiveConnectionFailed => 'Verbindung fehlgeschlagen.';

  @override
  String get receiveAuthenticationFailed => 'Authentifizierung fehlgeschlagen.';

  @override
  String get receiveFailedToVerifyAddressOnJade =>
      'Adresse konnte auf dem Jade nicht geprüft werden.';

  @override
  String get receivePickANewHandle =>
      'Wähle einen neuen Namen, über den man dich bezahlt.';

  @override
  String get receiveQrFormatUnified => 'Einheitlich';

  @override
  String get receiveQrFormatBitcoinOnly => 'Nur Bitcoin';

  @override
  String get receiveQrFormatLightningOnly => 'Nur Lightning';

  @override
  String get receiveQrCodeLabel => 'QR-Code';

  @override
  String get receiveCopyAndPaste => 'Kopieren & Einfügen';

  @override
  String get receiveSigningCancelledOrFailed =>
      'Signieren wurde abgebrochen oder ist fehlgeschlagen.';

  @override
  String get receiveVerifyDetailsMatchDevice =>
      'Prüfe, ob diese Details mit der Anzeige deines Geräts übereinstimmen.';

  @override
  String receiveSendingBitcoinTo(String amount, String unit, String address) {
    return 'Sende $amount $unit Bitcoin an $address';
  }

  @override
  String get receiveUsingQrPinUnlockJade =>
      'Nutzt du QR-PIN? Entsperre dein Jade zuerst hier';

  @override
  String get receiveConnecting => 'Verbinde...';

  @override
  String get receiveVerifyOnJadeScreenBeforeConfirming =>
      'Prüfe Adresse und Betrag auf dem Jade-Bildschirm, bevor du bestätigst.';

  @override
  String get receiveVerifyOnLedgerScreenBeforeConfirming =>
      'Prüfe Adresse und Betrag auf dem Ledger-Bildschirm, bevor du bestätigst.';

  @override
  String get receiveWithdrawalNoBalance =>
      'Für diese Auszahlungsanfrage ist kein Guthaben verfügbar.';

  @override
  String get receiveLightningWithdrawal => 'Lightning-Auszahlung';

  @override
  String get receiveWithdrawalLinkAlreadyUsed =>
      'Dieser Auszahlungslink wurde bereits verwendet.';

  @override
  String get receiveWithdrawalLinkExpired =>
      'Dieser Auszahlungslink ist abgelaufen.';

  @override
  String get receiveWithdrawalServiceUnreachable =>
      'Der Auszahlungsdienst ist nicht erreichbar. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get receiveNoQrCodeFoundInImage =>
      'Kein QR-Code in diesem Bild gefunden.';

  @override
  String get receiveCameraUnavailable => 'Kamera nicht verfügbar';

  @override
  String get receiveProcessing => 'Wird verarbeitet...';

  @override
  String get receiveGallery => 'Galerie';

  @override
  String get walletsSpendingAccountSection => 'Ausgabenkonto';

  @override
  String get walletsHardwareWalletsSection => 'Hardware-Wallets';

  @override
  String get walletsWatchAnAddressSection => 'Adresse beobachten';

  @override
  String get walletsBank => 'Bank';

  @override
  String get walletsBankConnectionsComingSoon => 'Bankverbindungen. Demnächst.';

  @override
  String get walletsExchange => 'Exchange';

  @override
  String get walletsExchangeImportComingSoon => 'Exchange-Import. Demnächst.';

  @override
  String get walletsWalletConnect => 'WalletConnect';

  @override
  String get walletsWalletConnectComingSoon => 'WalletConnect. Demnächst.';

  @override
  String get walletsNostrWalletConnect => 'Nostr Wallet Connect';

  @override
  String get walletsNostrWalletConnectComingSoon =>
      'Nostr Wallet Connect. Demnächst.';

  @override
  String get walletsSoon => 'Bald';

  @override
  String walletsCouldntConnectToDevice(String device) {
    return 'Wir konnten keine Verbindung zu deinem $device herstellen.';
  }

  @override
  String get walletsConnectionFailed => 'Verbindung fehlgeschlagen';

  @override
  String get walletsAuthenticationFailed => 'Authentifizierung fehlgeschlagen';

  @override
  String get walletsJadeUnlockExportXpub =>
      'Entsperre dein Jade und gehe zu Options > Wallet > Export Xpub.';

  @override
  String get walletsUsingQrPinUnlockJade =>
      'Nutzt du QR-PIN? Entsperre dein Jade zuerst hier';

  @override
  String get walletsJadeQrAppearScan =>
      'Auf dem Jade-Bildschirm erscheint ein QR-Code. Tippe unten, um ihn zu scannen.';

  @override
  String walletsNavigateExportXpubQr(String device) {
    return 'Gehe auf deinem $device zu Export Xpub und zeige den QR-Code an.';
  }

  @override
  String get walletsTapToScanQrFromDevice =>
      'Tippe unten, um den QR-Code von deinem Gerät zu scannen.';

  @override
  String get walletsTurnOnJadeBluetoothEnabled =>
      'Schalte dein Jade ein und stelle sicher, dass Bluetooth aktiviert ist.';

  @override
  String get walletsTapConnectEnterPinJade =>
      'Tippe unten zum Verbinden. Gib deine PIN ein, wenn das Jade danach fragt.';

  @override
  String get walletsCloseLedgerLiveCompletely =>
      'Schließe Ledger Live vollständig auf deinem Computer und Telefon.';

  @override
  String get walletsTurnOnUnlockLedger =>
      'Schalte deinen Ledger ein und entsperre ihn.';

  @override
  String get walletsAdvanced => 'Erweitert';

  @override
  String get walletsAddressType => 'Adresstyp';

  @override
  String get walletsAddressTypeHelper =>
      'Die meisten modernen Wallets nutzen Native SegWit. Ändere das nur, wenn dein Gerät es verlangt.';

  @override
  String get walletsDerivationPath => 'Ableitungspfad';

  @override
  String get walletsUsingCustomPathWarning =>
      'Eigener Pfad aktiv. Stelle sicher, dass er zu deinem Hardware-Wallet passt.';

  @override
  String get walletsConnect => 'Verbinden';

  @override
  String get walletsImportXpubExplainer =>
      'Verbinde dein Gerät, um seinen öffentlichen Schlüssel zu importieren. Kute kann Guthaben anzeigen und Geld empfangen, während deine Schlüssel auf dem Gerät bleiben.';

  @override
  String get walletsInvalidKeyHint =>
      'Das sieht noch nicht nach einem gültigen öffentlichen Schlüssel aus';

  @override
  String get walletsInvalidAddressHint =>
      'Das sieht noch nicht nach einer gültigen Bitcoin-Adresse aus';

  @override
  String get walletsOtherWaysToImport => 'Andere Importwege';

  @override
  String get walletsFixTurnOnJadeUnlockPin =>
      'Schalte dein Jade ein und entsperre es mit deiner PIN.';

  @override
  String get walletsFixBluetoothOnBothDevices =>
      'Stelle sicher, dass Bluetooth auf beiden Geräten an ist.';

  @override
  String get walletsFixKeepJadeClose => 'Halte das Jade nah an deinem Telefon.';

  @override
  String get walletsFixCloseLedgerLive =>
      'Schließe Ledger Live auf deinem Computer und Telefon.';

  @override
  String get walletsFixUnlockLedgerOpenBitcoinApp =>
      'Entsperre deinen Ledger und öffne die Bitcoin-App.';

  @override
  String get walletsTryAgain => 'Erneut versuchen';

  @override
  String get walletsSupportedModels => 'Unterstützte Modelle';

  @override
  String walletsExportWalletToFile(String device) {
    return 'Exportiere dein Wallet auf deinem $device in eine Datei (SD-Karte oder Speicher).';
  }

  @override
  String get walletsTapToImportFile =>
      'Tippe unten, um die Datei zu importieren.';

  @override
  String get walletsTrackedAddress => 'Beobachtete Adresse';

  @override
  String get walletsNoRecoveryPhraseStored =>
      'Für dieses Wallet ist keine Wiederherstellungsphrase gespeichert.';

  @override
  String get walletsNoAddressStored =>
      'Für dieses Wallet ist keine Adresse gespeichert.';

  @override
  String get walletsSafeToShareViewOnly =>
      'Sicher zu teilen. Wer das hat, kann Guthaben und Verlauf dieses Wallets sehen, aber nichts ausgeben.';

  @override
  String get walletsNoXpubStored =>
      'Für dieses Wallet ist kein xpub gespeichert.';

  @override
  String get walletsXpubSafeToShare =>
      'Sicher zum Teilen mit Watch-only-Apps. Gibt keinen Zugriff zum Ausgeben.';

  @override
  String get accountName => 'Kontoname';

  @override
  String get walletsCheckingYourDevice => 'Dein Gerät wird geprüft…';

  @override
  String get walletsNotAvailableOnDevice => 'Auf diesem Gerät nicht verfügbar.';

  @override
  String get walletsNoRecoveryPhraseToManage =>
      'Keine Wiederherstellungsphrase zu verwalten.';

  @override
  String get walletsWriteDown12WordsInstead =>
      'Du schreibst stattdessen eine Wiederherstellungsphrase aus 12 Wörtern auf.';

  @override
  String get walletsShown12WordsWarning =>
      'Dir wird eine Wiederherstellungsphrase aus 12 Wörtern angezeigt. Wer sie hat, kann auf dein Wallet zugreifen. Schreib sie auf und bewahre sie sicher auf.';

  @override
  String walletsShareCodeEarnDescription(String rate) {
    return 'Teile deinen Code und verdiene bis zu $rate von dem, was Kute mit eingeladenen Freunden einnimmt.';
  }

  @override
  String get walletsShareCodeEarnDescriptionNoRate =>
      'Teile deinen Code und verdiene einen Anteil von dem, was Kute mit eingeladenen Freunden einnimmt.';

  @override
  String walletsShareTextWithLink(String link, String discount) {
    return 'Ich nutze Kute. Melde dich über meinen Link an und erhalte $discount Rabatt auf Kute-Gebühren: $link';
  }

  @override
  String walletsShareTextWithLinkNoDiscount(String link) {
    return 'Ich nutze Kute. Melde dich über meinen Link an: $link';
  }

  @override
  String walletsShareTextWithCodeNoDiscount(String code) {
    return 'Ich nutze Kute. Melde dich mit meinem Code $code an.';
  }

  @override
  String walletsShareTextWithCode(String code, String discount) {
    return 'Ich nutze Kute. Melde dich mit meinem Code $code an und erhalte $discount Rabatt auf Kute-Gebühren.';
  }

  @override
  String walletsConfirmFriendInvite(String discount) {
    return 'Bestätige die Einladung deines Freundes, um $discount Rabatt auf Kute-Gebühren zu erhalten.';
  }

  @override
  String get walletsConfirmFriendInviteNoDiscount =>
      'Bestätige die Einladung deines Freundes.';

  @override
  String walletsEnterFriendCodeDescription(String discount) {
    return 'Wenn dich ein Freund eingeladen hat, gib seinen Code ein, um $discount Rabatt auf Kute-Gebühren zu erhalten.';
  }

  @override
  String get walletsEnterFriendCodeDescriptionNoDiscount =>
      'Wenn dich ein Freund eingeladen hat, gib seinen Code ein.';

  @override
  String get accountInviteFriendsEarnShare =>
      'Lade Freunde ein und verdiene einen Anteil an dem, was Kute mit ihnen einnimmt.';

  @override
  String get accountCouldntLoadEarnData =>
      'Deine Verdienen-Daten konnten nicht geladen werden';

  @override
  String get accountTryAgain => 'Erneut versuchen';

  @override
  String get accountCopyLink => 'Link kopieren';

  @override
  String get accountLinkCopied => 'Link kopiert';

  @override
  String get accountCodeCopied => 'Code kopiert';

  @override
  String accountShareTextWithLink(String link, String discount) {
    return 'Ich nutze Kute. Melde dich über meinen Link an und erhalte $discount Rabatt auf Kute-Gebühren: $link';
  }

  @override
  String accountShareTextWithCode(String code, String discount) {
    return 'Ich nutze Kute. Melde dich mit meinem Code $code an und erhalte $discount Rabatt auf Kute-Gebühren.';
  }

  @override
  String get accountPendingPayout => 'Ausstehende Auszahlung';

  @override
  String get accountPaidToDate => 'Bisher ausgezahlt';

  @override
  String get accountEarnings => 'Einnahmen';

  @override
  String get accountNotEnoughDataYet => 'Noch nicht genug Daten';

  @override
  String accountDaysAbbrev(int days) {
    return '$days T.';
  }

  @override
  String accountRuleEarningsStep(String rate, int count) {
    return '$rate ab $count Freunden';
  }

  @override
  String accountRuleFriendDiscount(String discount) {
    return 'Freunde erhalten $discount Rabatt auf Kute-Gebühren, solange sie bei dir sind.';
  }

  @override
  String referralHeroTitle(String rate) {
    return 'Verdiene $rate der Gebühren deiner Freunde';
  }

  @override
  String referralHeroLine(String discount) {
    return 'Sie erhalten $discount Rabatt auf Kute-Gebühren';
  }

  @override
  String get referralShareInvite => 'Einladung teilen';

  @override
  String get referralFriendsJoined => 'Geworbene Freunde';

  @override
  String get referralYourRate => 'Dein Anteil';

  @override
  String get referralTopRate => 'Du hast den höchsten Anteil erreicht';

  @override
  String referralTierFriends(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Freunde',
      one: '1 Freund',
    );
    return '$_temp0';
  }

  @override
  String get referralStepShare => 'Teile deinen Link';

  @override
  String get referralStepShareLine => 'Schick Freunden deinen Link oder Code.';

  @override
  String get referralStepJoin => 'Sie treten bei und handeln';

  @override
  String referralStepEarn(String rate) {
    return 'Du verdienst $rate ihrer Gebühren';
  }

  @override
  String get accountPayments => 'Zahlungen';

  @override
  String get accountYourFriends => 'Deine Freunde';

  @override
  String accountUserNumber(int number) {
    return 'Nutzer #$number';
  }

  @override
  String get accountGotAFriendsCode => 'Hast du den Code eines Freundes?';

  @override
  String accountEnterFriendCode(String discount) {
    return 'Gib ihn ein, damit dein Freund angerechnet wird, und erhalte $discount Rabatt auf Kute-Gebühren.';
  }

  @override
  String get accountEnterFriendCodeNoDiscount =>
      'Gib ihn ein, damit dein Freund angerechnet wird.';

  @override
  String get accountCodeHint => 'CODE';

  @override
  String get accountApplyCode => 'Code anwenden';

  @override
  String accountCodeApplied(String discount) {
    return 'Code angewendet. Du erhältst jetzt $discount Rabatt auf Kute-Gebühren.';
  }

  @override
  String get accountCodeAppliedNoDiscount => 'Code angewendet.';

  @override
  String get accountCodeDoesntExist => 'Diesen Code gibt es nicht.';

  @override
  String get accountFriendCodeAlreadySet =>
      'Du hast bereits einen Freundescode festgelegt.';

  @override
  String get accountCodeEntryClosed =>
      'Die Code-Eingabe ist nach 7 Tagen geschlossen.';

  @override
  String get accountCantUseOwnCode =>
      'Du kannst deinen eigenen Code nicht verwenden.';

  @override
  String get accountSomethingWentWrong =>
      'Etwas ist schiefgelaufen. Versuche es erneut.';

  @override
  String get accountFollowSystemTheme => 'Systemdesign verwenden';

  @override
  String get accountThemeMatchesDevice => 'Design passt sich deinem Gerät an';

  @override
  String get accountPreparingExport => 'Export wird vorbereitet...';

  @override
  String accountLoadingWallet(String walletName) {
    return '$walletName wird geladen...';
  }

  @override
  String accountWalletNumber(int number) {
    return 'Wallet $number';
  }

  @override
  String get accountSats => 'Sats';

  @override
  String accountCouldntReachNode(String input) {
    return '$input ist nicht erreichbar. Prüfe Host und Port oder wähle einen voreingestellten Server.';
  }

  @override
  String get accountWallet => 'Wallet';

  @override
  String get accountHardwareWallets => 'Hardware-Wallets';

  @override
  String get accountWatchOnly => 'Nur ansehen';

  @override
  String get accountOpenPositions => 'Offene Positionen';

  @override
  String get accountSpendableBalance => 'Verfügbares Guthaben';

  @override
  String get betCouldNotLoadTopic =>
      'Dieses Thema konnte nicht geladen werden. Zum Aktualisieren nach unten ziehen.';

  @override
  String get betNoOpenMarketsInTopic =>
      'Gerade keine offenen Märkte in diesem Thema.';

  @override
  String betMinimumBetIs(String amount) {
    return 'Das Minimum ist $amount.';
  }

  @override
  String get betOrderTypeSpot => 'Spot';

  @override
  String get betOrderTypeLimit => 'Limit';

  @override
  String get betLimitPrice => 'Limitpreis';

  @override
  String betMarketPrice(String price) {
    return 'Markt $price';
  }

  @override
  String get betLimitRestsOnBook =>
      'Kann sofort zu deinem Preis oder besser ausgeführt werden. Nicht ausgeführte Anteile bleiben in Offene Aufträge, bis sie ausgeführt oder storniert werden.';

  @override
  String betPlaceLimitCta(String price, String amount) {
    return '$amount Limit zu $price platzieren';
  }

  @override
  String betPredictSide(String side, String amount) {
    return '$amount für $side platzieren';
  }

  @override
  String betPredictAmount(String amount) {
    return '$amount platzieren';
  }

  @override
  String get betPredictionPlaced => 'Prognose platziert';

  @override
  String get betCouldNotPlacePrediction =>
      'Prognose konnte nicht platziert werden';

  @override
  String get betFundsSafeRetryOrClose =>
      'Dein Geld ist sicher. Versuche es erneut oder schließe. Nichts hängt fest.';

  @override
  String get betPlacingOrder => 'Auftrag wird platziert';

  @override
  String get betSendingBitcoin => 'Bitcoin wird gesendet';

  @override
  String get betContactingPolymarket => 'Polymarket wird kontaktiert';

  @override
  String get betSwitchToSpendingWallet => 'Wechsle zu deinem Ausgaben-Wallet';

  @override
  String get betAddSpendingWallet => 'Ausgaben-Wallet hinzufügen';

  @override
  String get betSigningOnlyCantPlaceOrders =>
      'Prognosen werden aus deinem Ausgaben-Wallet platziert. Dein aktuelles Konto kann nur signieren und keine Aufträge platzieren.';

  @override
  String get betNeedSpendingWallet =>
      'Du brauchst ein Ausgaben-Wallet, um Prognosen zu platzieren. Hardware-, Watch-only- und beobachtete Konten können keine Aufträge signieren.';

  @override
  String get betSwitchWallet => 'Wallet wechseln';

  @override
  String get betCreateSpendingWallet => 'Ausgaben-Wallet erstellen';

  @override
  String betYesPrice(String price) {
    return 'Ja $price';
  }

  @override
  String betNoPrice(String price) {
    return 'Nein $price';
  }

  @override
  String get betPlacingOrderEllipsis => 'Auftrag wird platziert...';

  @override
  String get betCurrentValue => 'Aktueller Wert';

  @override
  String betPercentChance(String percent) {
    return '$percent % Chance';
  }

  @override
  String get betShares => 'Anteile';

  @override
  String get betInvested => 'Investiert';

  @override
  String betEndsDate(String date) {
    return 'Endet $date';
  }

  @override
  String get betNoHistoryYet => 'Noch kein Verlauf';

  @override
  String get betClosingConditions => 'Abschlussbedingungen';

  @override
  String get betMarketCategory => 'Markt';

  @override
  String get betLiveUpper => 'LIVE';

  @override
  String get betVersus => 'vs';

  @override
  String get betEndsIn => 'Endet in';

  @override
  String get betYesChance => 'Ja-Chance';

  @override
  String get betAwaitingLiquidity => 'Noch nicht offen';

  @override
  String get betNoPricesYet => 'Noch keine Preise';

  @override
  String get betTapMarketToPredict => 'Tippe auf einen Markt für eine Prognose';

  @override
  String get betMarketsSuffix => 'Märkte';

  @override
  String get betNo => 'Nein';

  @override
  String get betDraw => 'Unentschieden';

  @override
  String get bet24hVolume => '24h-Volumen';

  @override
  String get betTotalVolume => 'Gesamtvolumen';

  @override
  String get betLiquidity => 'Liquidität';

  @override
  String get betMarketInfo => 'Marktinfo';

  @override
  String get betLivestream => 'Livestream';

  @override
  String get betAbout => 'Über';

  @override
  String get betResolution => 'Entscheidung';

  @override
  String get betMarketCreated => 'Markt erstellt';

  @override
  String get betTradingIsOpen => 'Handel ist offen';

  @override
  String get betTradingActive => 'Handel aktiv';

  @override
  String get betBuyAndSellShares => 'Anteile kaufen und verkaufen';

  @override
  String get betMarketCloses => 'Markt schließt';

  @override
  String get betDateTbd => 'Datum offen';

  @override
  String get betWinnersPaid => 'Gewinner erhalten 1,00 \$ pro Anteil';

  @override
  String get betGroupMoneyline => 'Sieger';

  @override
  String get betGroupSpread => 'Handicap';

  @override
  String get betGroupTotals => 'Über/Unter';

  @override
  String get betGroupProps => 'Weitere Prognosen';

  @override
  String get betGroupOther => 'Sonstiges';

  @override
  String betLimitSellPlaced(String price) {
    return 'Limit-Verkauf zu $price übermittelt. Nicht ausgeführte Anteile siehst du in Offene Aufträge.';
  }

  @override
  String get betPositionSold => 'Position verkauft';

  @override
  String get betCouldNotSell => 'Verkauf fehlgeschlagen';

  @override
  String get betSharesSafeRetryOrClose =>
      'Deine Anteile sind sicher. Versuche es erneut oder schließe. Nichts hängt fest.';

  @override
  String get betSellAt => 'Verkaufen zu';

  @override
  String betSharesCount(String count) {
    return '$count Anteile';
  }

  @override
  String betAvgNowPrice(String avg, String now) {
    return 'Ø $avg  ·  Jetzt $now';
  }

  @override
  String get betSellingEllipsis => 'Wird verkauft...';

  @override
  String betPlaceLimitAtPrice(String price) {
    return 'Verkaufen zu $price · Limit';
  }

  @override
  String get betPlaceLimit => 'Limitpreis festlegen';

  @override
  String get sellNow => 'Jetzt verkaufen';

  @override
  String get betPositionCleared => 'Position entfernt';

  @override
  String get predictDustSellError =>
      'Niemand kauft dieses Ergebnis mehr. Es wird praktisch bei 0 \$ gehandelt, daher können diese Anteile nicht verkauft werden. Sobald der Markt entschieden ist, kannst du die Position entfernen.';

  @override
  String get betAlreadyClaimedRefreshing =>
      'Bereits abgeholt. Wird aktualisiert…';

  @override
  String get betClaimNothingHeld =>
      'Bereits verkauft oder abgeholt. Bei dieser Prognose gibt es nichts mehr abzuholen.';

  @override
  String betClaimResultRecording(String amount) {
    return 'Polymarket trägt dieses Ergebnis noch ein. Deine $amount sind in wenigen Minuten abholbereit.';
  }

  @override
  String get betNoPayout => 'Keine Auszahlung';

  @override
  String betClaimAmount(String amount) {
    return '$amount abholen';
  }

  @override
  String get betClearPosition => 'Position entfernen';

  @override
  String get betOpenOrders => 'Offene Aufträge';

  @override
  String get betLoadingEllipsis => 'Wird geladen…';

  @override
  String get betNoRestingOrders =>
      'Keine offenen Aufträge.\nDeine Limit-Aufträge erscheinen hier.';

  @override
  String get betCouldNotCancel =>
      'Stornieren fehlgeschlagen. Versuche es erneut.';

  @override
  String get betBuyUpper => 'KAUF';

  @override
  String get betSellUpper => 'VERKAUF';

  @override
  String get betOrder => 'Auftrag';

  @override
  String get betLimitPending => 'Limit · ausstehend';

  @override
  String betExecutesAt(String price) {
    return 'Wird zu $price ausgeführt';
  }

  @override
  String betBuysWhenPriceDrops(String price) {
    return 'Kauft, wenn der Preis auf $price fällt';
  }

  @override
  String betBuysWhenPriceReaches(String price) {
    return 'Kauft, wenn der Preis $price erreicht';
  }

  @override
  String betSellsWhenPriceRises(String price) {
    return 'Verkauft, wenn der Preis auf $price steigt';
  }

  @override
  String betSellsWhenPriceReaches(String price) {
    return 'Verkauft, wenn der Preis $price erreicht';
  }

  @override
  String betBuySharesCost(String count, String cost) {
    return '$count Anteile kaufen · $cost';
  }

  @override
  String betSellSharesCost(String count, String cost) {
    return '$count Anteile verkaufen · $cost';
  }

  @override
  String betPercentFilled(String percent) {
    return '$percent % ausgeführt, teilweise zugeordnet';
  }

  @override
  String get betRestingBuyNote =>
      'Liegt im Orderbuch. Erscheint erst in deinen Positionen, wenn er ausgeführt wird.';

  @override
  String get betRestingSellNote =>
      'Liegt im Orderbuch. Deine Anteile bleiben reserviert, bis er ausgeführt wird.';

  @override
  String get betRoutingToBitcoinWallet =>
      'Wird an dein Bitcoin-Wallet geleitet…';

  @override
  String betEndsCountdown(String time) {
    return 'ENDET $time';
  }

  @override
  String get depositToPickerTitle => 'Einzahlen auf';

  @override
  String get depositPickHowYouWantToPay => 'Wähle, wie du bezahlen möchtest.';

  @override
  String get homeNavConversionStarted => 'Umwandlung gestartet';

  @override
  String get sendBitcoinLightningOrSparkAddressHint =>
      'Bitcoin-, Lightning- oder Spark-Adresse';

  @override
  String get sendAutoSwapFromBitcoin => 'Aus deinem Bitcoin';

  @override
  String get sendAddressNotIdentified => 'Adresse nicht erkannt';

  @override
  String get sendChooseANetworkFromTheSheetToContinue =>
      'Wähle ein Netzwerk aus der Liste, um fortzufahren';

  @override
  String get sendOtherCrypto => 'Andere Kryptos';

  @override
  String sendFeeTimeTotal(String time, String total) {
    return '$time  ·  ₿$total';
  }

  @override
  String get sendWhereShouldTheMoneyLand => 'Wo soll das Geld ankommen?';

  @override
  String get sendWalletChangedMidPrepare =>
      'Das Wallet hat sich während der Vorbereitung geändert. Tippe auf Erneut versuchen, um mit dem aktuellen Wallet neu zu erstellen.';

  @override
  String get sendAmountBelowNetworkMinimumOnChain =>
      'Dieser Betrag liegt unter dem Netzwerkminimum für eine On-Chain-Transaktion. Versuche einen höheren Betrag oder wähle eine niedrigere Gebühr.';

  @override
  String get sendNotEnoughBalanceCoverFee =>
      'Das Guthaben reicht nicht für Betrag und Netzwerkgebühr. Senke den Betrag oder tippe auf 100 %, um alles zu senden.';

  @override
  String get sendFeeChangedTryAgain =>
      'Die Netzwerkgebühr hat sich seit deiner Prüfung geändert. Es hat nichts dein Wallet verlassen. Versuche es erneut, um den neuen Betrag zu sehen.';

  @override
  String get sendTheDestinationAddressIsInvalid =>
      'Die Zieladresse ist ungültig.';

  @override
  String get sendWalletCantSignLightningDestinationPicker =>
      'Dieses Wallet sendet On-Chain-Bitcoin. Wechsle zu deinem Ausgaben-Wallet, um mit Lightning zu bezahlen.';

  @override
  String get sendFromPickerTitle => 'Senden von';

  @override
  String get sendHowMuchBitcoin => 'Wie viel Bitcoin?';

  @override
  String get sendHowMuch => 'Wie viel?';

  @override
  String get sendWhereShouldItLand => 'Wo soll es ankommen?';

  @override
  String get sendReview => 'Prüfen';

  @override
  String get sendConfirmTheDetails => 'Bestätige die Details.';

  @override
  String get sendSign => 'Signieren';

  @override
  String get sendSignTheTransactionOnYourDevice =>
      'Signiere die Transaktion auf deinem Gerät.';

  @override
  String get sendCalculatingEllipsis => 'Wird berechnet…';

  @override
  String sendLiveQuoteProvider(String provider) {
    return 'Live-Kurs · $provider';
  }

  @override
  String sendLiveQuoteProviderWithFee(String provider, String fee) {
    return 'Live-Kurs · $provider · $fee Gebühr';
  }

  @override
  String sendAvailableBalanceSubtitle(String balance) {
    return 'Verfügbar · $balance';
  }

  @override
  String get sendEstimatedTime => 'Geschätzte Dauer';

  @override
  String get sendNetworkSpeed => 'Netzwerkgeschwindigkeit';

  @override
  String sendNeedHaveBalance(String needed, String available) {
    return 'Benötigt ₿$needed · vorhanden ₿$available';
  }

  @override
  String get sendAmountTooSmallForOnChainSend =>
      'Betrag zu klein für einen On-Chain-Versand. Erhöhe den Betrag.';

  @override
  String get sendAmountBelowNetworkMinimum =>
      'Der Betrag liegt unter dem Netzwerkminimum. Erhöhe den Betrag.';

  @override
  String get sendDestinationAddressIsInvalid => 'Zieladresse ist ungültig.';

  @override
  String sendFeeSatsWithFiat(String sats, String fiat) {
    return '$sats sats · $fiat';
  }

  @override
  String get sendRoutingFee => 'Routing-Gebühr';

  @override
  String get sendPaymentRequestOnlySupportsLightning =>
      'Diese Zahlungsanforderung unterstützt nur Lightning. Wechsle zu einem Lightning-fähigen Wallet, um zu bezahlen.';

  @override
  String get sendPasteBitcoinAddress => 'Bitcoin-Adresse einfügen';

  @override
  String get sendPasteAddressOrLightning => 'Adresse oder @lightning einfügen';

  @override
  String get sendWalletCantSignLightningOtherNetwork =>
      'Dieses Wallet sendet On-Chain-Bitcoin. Wechsle zu deinem Ausgaben-Wallet, um mit Lightning zu bezahlen.';

  @override
  String get sendSendingEllipsis => 'Wird gesendet…';

  @override
  String get sendFundsLeaveYourWalletImmediately =>
      'Das Geld verlässt dein Wallet sofort';

  @override
  String get sendBuildingUnsignedTransaction =>
      'Unsignierte Transaktion wird erstellt…';

  @override
  String get sendCouldntPrepareTheTransaction =>
      'Die Transaktion konnte nicht vorbereitet werden';

  @override
  String get sendUnknownError => 'Unbekannter Fehler';

  @override
  String get sendSendFailed => 'Senden fehlgeschlagen';

  @override
  String get sendReadyToSend => 'Bereit zum Senden';

  @override
  String get sendSteps => 'Schritte';

  @override
  String get sendProgress => 'Fortschritt';

  @override
  String get sendDontCloseTheAppWhileThisFinishes =>
      'Schließe die App nicht, bis das abgeschlossen ist.';

  @override
  String get activityTracked => 'Beobachtet';

  @override
  String get activitySignerDevices => 'Signiergeräte';

  @override
  String get activityNoAccountsMatchAction =>
      'Keine Konten passen zu dieser Aktion.';

  @override
  String get activityUtxos => 'Coins';

  @override
  String get activityBitcoinWaiting => 'Bitcoin wartet';

  @override
  String get activityTapToAddToWallet => 'Tippe, um es zum Wallet hinzuzufügen';

  @override
  String get activityDepositWaiting => 'Einzahlung wartet';

  @override
  String get activityTapToAddToBalance =>
      'Tippe, um sie deinem Guthaben hinzuzufügen';

  @override
  String get activityAddingToBalance => 'Wird deinem Guthaben hinzugefügt…';

  @override
  String depositStatusConfirming(String current) {
    return 'Wird bestätigt · $current von 3';
  }

  @override
  String get depositStatusWaitingFee => 'Wartet auf eine niedrigere Gebühr';

  @override
  String get depositStatusFailed => 'Noch nicht hinzugefügt';

  @override
  String get depositAutoAfterConfirmations =>
      'Wird automatisch gutgeschrieben, oft innerhalb weniger Minuten und spätestens nach 3 Bestätigungen. Ab der ersten Bestätigung kannst du es eventuell früher abholen, gegen eine Gebühr.';

  @override
  String get activityClaimNowAvailable => 'Jetzt abholbar';

  @override
  String get depositReasonFeeHigh =>
      'Die Gebühr, um sie jetzt hinzuzufügen, ist ungewöhnlich hoch. Sie wird automatisch hinzugefügt, sobald die Gebühr sinkt, oder du holst sie jetzt ab.';

  @override
  String get depositReasonFailed =>
      'Sie konnte noch nicht hinzugefügt werden. Versuche es erneut.';

  @override
  String depositClaimNowFee(String fee) {
    return 'Jetzt abholen · $fee Gebühr';
  }

  @override
  String get depositFeeToClaimNow => 'Gebühr für sofortiges Abholen';

  @override
  String get depositWaitForLowerFee => 'Auf niedrigere Gebühr warten';

  @override
  String depositHomeWaiting(String amount) {
    return '$amount wartet darauf, deinem Guthaben hinzugefügt zu werden';
  }

  @override
  String stepUpReasonClaimDeposit(String fee) {
    return 'Gebühr von bis zu $fee bestätigen';
  }

  @override
  String get depositClaimFailedTitle =>
      'Deine Bitcoin konnten nicht hinzugefügt werden';

  @override
  String get activityAddToWallet => 'Zum Wallet hinzufügen';

  @override
  String get activityArriving => 'Kommt an';

  @override
  String activityConfirmationsOfThree(String current) {
    return '$current von 3 Bestätigungen';
  }

  @override
  String activityReadyAfterConfirmations(String current) {
    return '$current von 3 Bestätigungen. Deine Bitcoin sind spätestens ab der dritten nutzbar, oft früher.';
  }

  @override
  String get activityFeeLimit => 'Gebührenlimit';

  @override
  String activityUpToAmount(String amount) {
    return 'Bis zu $amount';
  }

  @override
  String get activityFeeQuotedWhenAdded => 'Wird beim Hinzufügen berechnet';

  @override
  String get activityBitcoinAdded => 'Bitcoin zu deinem Wallet hinzugefügt';

  @override
  String get activityBitcoinAddedPending =>
      'Es kann ein paar Minuten dauern, bis es in deinem Guthaben erscheint.';

  @override
  String depositAddFeeAboveLimit(String amount) {
    return 'Für das Hinzufügen dieser Bitcoin ist eine Netzwerkgebühr von $amount nötig, über deinem Limit. Erhöhe das Limit unter Erweitert und versuche es erneut.';
  }

  @override
  String get receiveMoreOptions => 'Weitere Optionen';

  @override
  String get investingTrailingStop => 'Trailing Stop';

  @override
  String get receiveCreateRequest => 'Anforderung erstellen';

  @override
  String get receiveSendUsdcOnPolygonAutoConvert =>
      'Sende USDC auf Polygon. Es wird nach dem Eingang in Bitcoin umgewandelt.';

  @override
  String get receiveSendUsdcOnPolygon => 'Sende USDC auf Polygon.';

  @override
  String get receiveBridgedUsdcAccepted =>
      'Gebridgte USDC (USDC.e) werden auch akzeptiert.';

  @override
  String get activityChangeOutput => 'Wechselgeld';

  @override
  String get activityNetworkFee => 'Netzwerkgebühr';

  @override
  String get activityOtherOutputs => 'Andere';

  @override
  String get activityNeedsAttention => 'Braucht Aufmerksamkeit';

  @override
  String get activityStatusCode => 'Statuscode';

  @override
  String get activityNoLongerTracked => 'Nicht mehr verfolgt';

  @override
  String get activityLegacyOrderNote =>
      'Kute unterstützt diesen Anbieter nicht mehr, daher wird dieser Auftrag nicht aktualisiert. Die Details zeigen den letzten Status, den Kute gesehen hat.';

  @override
  String get activityTrackExchange => 'Diesen Tausch verfolgen';

  @override
  String get activityViewOnBlockchain => 'In der Blockchain ansehen';

  @override
  String get searchIdlePrompt =>
      'Suche Transaktionen, Prognosen und Investieren';

  @override
  String get searchInvestingMarket => 'Investieren-Markt';

  @override
  String get searchCryptoMarkets => 'Krypto-Märkte';

  @override
  String get activitySender => 'Absender';

  @override
  String get depositAddFailed =>
      'Diese Bitcoin konnten nicht zu deinem Wallet hinzugefügt werden. Versuche es erneut.';

  @override
  String get receiveRequestFailed =>
      'Die Zahlungsanforderung konnte nicht erstellt werden. Versuche es erneut.';

  @override
  String get receiveDepositAddressFailed =>
      'Es konnte keine Einzahlungsadresse erstellt werden. Versuche es erneut.';

  @override
  String get receiveOtherCoinsSpendingOnly =>
      'Andere Coins können nur in deinem Ausgaben-Wallet ankommen. Wechsle dorthin und versuche es erneut.';

  @override
  String get receiveCoinNetworkUnavailable =>
      'Dieser Coin und dieses Netzwerk sind für Einzahlungen noch nicht verfügbar. Wähle etwas anderes.';

  @override
  String get activityStables => 'Stablecoins';

  @override
  String get activityBitcoinWallet => 'Bitcoin-Wallet';

  @override
  String get activityNoBalancesYet => 'Noch keine Guthaben';

  @override
  String activityUtxoCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Coins',
      one: '1 Coin',
    );
    return '$_temp0';
  }

  @override
  String get activityLiveLine => 'Live-Linie';

  @override
  String get activityToday => 'Heute';

  @override
  String get activityYesterday => 'Gestern';

  @override
  String activityRowBought(String name) {
    return 'Gekauft · $name';
  }

  @override
  String activityRowSold(String name) {
    return 'Verkauft · $name';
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
    return 'Prognose · $name';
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
    return 'Reduziert · $coin';
  }

  @override
  String activityRowLiquidated(String coin) {
    return 'Liquidiert · $coin';
  }

  @override
  String activityRowTo(String name) {
    return 'nach $name';
  }

  @override
  String activityRowFrom(String name) {
    return 'von $name';
  }

  @override
  String get activityRowDeposit => 'Einzahlung';

  @override
  String get activityRowWithdraw => 'Auszahlung';

  @override
  String get activityNoTransactionsYet => 'Noch keine Transaktionen';

  @override
  String get activityDollar => 'Dollar';

  @override
  String get activityBlock => 'Block';

  @override
  String get activityTxHash => 'Tx-Hash';

  @override
  String get activityOnChain => 'On-Chain';

  @override
  String get activityAwaitingDeposit => 'Warte auf Einzahlung';

  @override
  String get activityDepositReceived => 'Einzahlung erhalten';

  @override
  String get activityApproved => 'Genehmigt';

  @override
  String get activityProcessingEllipsis => 'Wird verarbeitet…';

  @override
  String get usdAccountTab => 'Dollar';

  @override
  String activityFromAmount(String amount) {
    return 'von $amount';
  }

  @override
  String get activityUnclaimed => 'Nicht abgeholt';

  @override
  String activitySwapLegs(String from, String to) {
    return '$from → $to';
  }

  @override
  String get activityYourWallet => 'Dein Wallet';

  @override
  String get activityReference => 'Referenz';

  @override
  String get activityDepositNetwork => 'Einzahlungsnetzwerk';

  @override
  String get activityReceiveNetwork => 'Empfangsnetzwerk';

  @override
  String get activityWithdrawalAddress => 'Auszahlungsadresse';

  @override
  String get activityExchangeId => 'Tausch-ID';

  @override
  String get activityInvoicePaidByCashApp => 'Rechnung von Cash App bezahlt';

  @override
  String get activityDeliveredTo => 'Geliefert an';

  @override
  String get activityRefundAddress => 'Rückerstattungsadresse';

  @override
  String get predictionsCryptoMarkets => 'Krypto-Märkte';

  @override
  String get activitySettling => 'Wird abgerechnet';

  @override
  String get activitySettled => 'Abgerechnet';

  @override
  String activityAmountProfit(String amount) {
    return '$amount Gewinn';
  }

  @override
  String activityAmountLoss(String amount) {
    return '$amount Verlust';
  }

  @override
  String get activitySharesLowercase => 'Anteile';

  @override
  String get activityTrade => 'Trade';

  @override
  String get activityOutcome => 'Ergebnis';

  @override
  String get activityBacked => 'Prognostiziert';

  @override
  String get activityProfit => 'Gewinn';

  @override
  String get activityLoss => 'Verlust';

  @override
  String get activityValueThen => 'Wert damals';

  @override
  String get activityChangeSince => 'Veränderung seitdem';

  @override
  String get activityNerdData => 'Technische Daten';

  @override
  String activityInputIndex(String index) {
    return 'Input #$index';
  }

  @override
  String activityOutputIndex(String index) {
    return 'Output #$index';
  }

  @override
  String get activityOnChainDeposit => 'On-Chain-Einzahlung';

  @override
  String get predictOrderBookUnavailable => 'Orderbuch nicht verfügbar';

  @override
  String predictTradeYes(String price) {
    return 'Ja handeln $price';
  }

  @override
  String predictTradeNo(String price) {
    return 'Nein handeln $price';
  }

  @override
  String get predictInfoTab => 'Info';

  @override
  String get predictNewsTab => 'News';

  @override
  String get predictEndDate => 'Enddatum';

  @override
  String get predictTbd => 'Offen';

  @override
  String get predictPayoutPerShare => '1,00 \$ / Anteil';

  @override
  String get predictJustNow => 'gerade eben';

  @override
  String predictMinutesAgoShort(String minutes) {
    return 'vor $minutes Min.';
  }

  @override
  String predictHoursAgoShort(String hours) {
    return 'vor $hours Std.';
  }

  @override
  String predictDaysAgoShort(String days) {
    return 'vor $days T.';
  }

  @override
  String get predictNoCommentsYet => 'Noch keine Kommentare';

  @override
  String get predictAnonymousUser => 'Anonym';

  @override
  String get betPlacedJustNow => 'gerade platziert';

  @override
  String betPlacedMinutesAgo(int minutes) {
    return 'vor $minutes Min. platziert';
  }

  @override
  String betPlacedHoursAgo(int hours) {
    return 'vor $hours Std. platziert';
  }

  @override
  String betPlacedDaysAgo(int days) {
    return 'vor $days T. platziert';
  }

  @override
  String get polyChartBought => 'Gekauft';

  @override
  String polyChartChangePast(String change, String span) {
    return '$change in $span';
  }

  @override
  String get betTbd => 'Offen';

  @override
  String get betClosed => 'Geschlossen';

  @override
  String get betNow => 'Jetzt';

  @override
  String get homeNavPredictionsWalletNotReadyYet =>
      'Prognosen-Wallet noch nicht bereit. Versuche es gleich noch einmal.';

  @override
  String get homeNavPredictionsBalance => 'Prognosen-Guthaben';

  @override
  String get homeNavMasterFingerprint => 'Master-Fingerprint';

  @override
  String get homeNavPasteYourHardwareWalletFingerprint =>
      'Füge den 8-stelligen Fingerprint deines Hardware-Wallets ein. Du findest ihn in den Einstellungen oder im Identitätsmenü deines Geräts.';

  @override
  String get homeNavDerivationPath => 'Ableitungspfad';

  @override
  String get homeNavEnter8HexCharacters => '8 Hex-Zeichen eingeben';

  @override
  String get homeNavMustBeExactly8HexCharacters =>
      'Muss genau 8 Hex-Zeichen haben (0-9, a-f)';

  @override
  String get homeNavBankAccount => 'Bankkonto';

  @override
  String get homeNavPredictionsUnavailableHere =>
      'Prognosen hier nicht verfügbar';

  @override
  String get hwScanningForDevices => 'Suche nach Geräten...';

  @override
  String get hwNoDevicesFound => 'Keine Geräte gefunden';

  @override
  String hwDevicesFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Geräte gefunden',
      one: '1 Gerät gefunden',
    );
    return '$_temp0';
  }

  @override
  String hwLookingForDevices(String brand) {
    return 'Suche nach $brand-Geräten...';
  }

  @override
  String hwNoBrandDevicesFound(String brand) {
    return 'Keine $brand-Geräte gefunden';
  }

  @override
  String get hwMakeSureJadeOn =>
      'Stelle sicher, dass dein Jade eingeschaltet und Bluetooth aktiviert ist.';

  @override
  String get hwMakeSureLedgerUnlocked =>
      'Stelle sicher, dass dein Ledger entsperrt und Bluetooth aktiviert ist.';

  @override
  String get hwJadeDevice => 'Jade-Gerät';

  @override
  String get hwLedgerDevice => 'Ledger-Gerät';

  @override
  String get hwUsb => 'USB';

  @override
  String get qrModeAnimated => 'Animiert';

  @override
  String get qrModeStatic => 'Statisch';

  @override
  String get qrSingleCode => 'Einzelner QR-Code';

  @override
  String qrDensityBytes(int bytes) {
    return 'Dichte: $bytes Bytes';
  }

  @override
  String qrFrameCount(int count) {
    return '$count QR-Codes';
  }

  @override
  String get milestones => 'Meilensteine';

  @override
  String get milestoneFirstSatTitle => 'Dein erster Sat';

  @override
  String get milestoneFirstSatSubtitle =>
      'Du hast deine ersten Bitcoin erhalten.';

  @override
  String get milestoneHundredKSatsTitle => '100k sats';

  @override
  String get milestoneHundredKSatsSubtitle =>
      'Dein Guthaben hat 100.000 sats überschritten.';

  @override
  String get milestoneOneMSatsTitle => '1 Mio. sats';

  @override
  String get milestoneOneMSatsSubtitle =>
      'Dein Guthaben hat 1.000.000 sats überschritten.';

  @override
  String get milestoneFirstLightningTitle => 'Erste Lightning-Zahlung';

  @override
  String get milestoneFirstLightningSubtitle =>
      'Du hast zum ersten Mal über Lightning bezahlt.';

  @override
  String get milestoneFirstSavingsDepositTitle => 'Erste Spareinzahlung';

  @override
  String get milestoneFirstSavingsDepositSubtitle =>
      'Du hast deine erste Spareinzahlung gemacht.';

  @override
  String get milestoneFirstPredictionTitle => 'Erste Prognose';

  @override
  String get milestoneFirstPredictionSubtitle =>
      'Du hast deine erste Prognose abgegeben.';

  @override
  String get milestoneFirstWinTitle => 'Erste gewonnene Prognose';

  @override
  String get milestoneFirstWinSubtitle =>
      'Deine erste Prognose hat ausgezahlt.';

  @override
  String get accountYourCode => 'Dein Code';

  @override
  String get revealYourRecoveryPhrase => 'Wiederherstellungsphrase anzeigen';

  @override
  String get recoveryPhraseTitle => 'Wiederherstellungsphrase';

  @override
  String get writeTheseDown => 'Schreib sie auf';

  @override
  String wordsInOrderWarning(int count) {
    return '$count Wörter in dieser Reihenfolge. Wer sie hat, kontrolliert dein Wallet.';
  }

  @override
  String get iHaveWrittenDownMyRecoveryPhrase =>
      'Ich habe meine Wiederherstellungsphrase aufgeschrieben.';

  @override
  String get selectWallet => 'Wallet wählen';

  @override
  String get couldNotLoadRecoveryPhrase =>
      'Deine Wiederherstellungsphrase konnte nicht geladen werden.';

  @override
  String get settingsSupportAndFeedback => 'Support und Feedback';

  @override
  String get settingsRateTheApp => 'App bewerten';

  @override
  String get settingsLeaveAReview => 'Bewertung schreiben';

  @override
  String get getHelpFromKuteTeam => 'Hilfe vom Kute-Team';

  @override
  String get settingsUnlockWithFaceIdOrTouchId =>
      'Mit Face ID oder Touch ID entsperren';

  @override
  String get settingsShareUsageAnalytics => 'Nutzungsanalysen teilen';

  @override
  String get settingsShareUsageAnalyticsSubtitle =>
      'Hilf, Kute mit Daten zu deiner App-Nutzung zu verbessern';

  @override
  String get settingsPickLightOrDarkBelow => 'Wähle unten hell oder dunkel';

  @override
  String get settingsReferralProgram => 'Empfehlungsprogramm';

  @override
  String get hubReferrals => 'Empfehlungen';

  @override
  String get hubReferralsSubtitle => 'Lade Freunde ein';

  @override
  String get hubSupportSubtitle => 'Hilfe erhalten';

  @override
  String get hubSettingsSubtitle => 'Sicherheit und mehr';

  @override
  String get settingsEarnAShareOfFees =>
      'Verdiene einen Anteil an dem, was Kute mit deinen Freunden einnimmt';

  @override
  String get settingsExportTransactions => 'Transaktionen exportieren';

  @override
  String get settingsGeneratingReport => 'Bericht wird erstellt';

  @override
  String get settingsDone => 'Fertig';

  @override
  String get autoLock => 'Automatische Sperre';

  @override
  String get autoLockImmediately => 'Sofort';

  @override
  String get autoLockAfterOneMinute => 'Nach 1 Minute';

  @override
  String get autoLockAfterFiveMinutes => 'Nach 5 Minuten';

  @override
  String get changePinEnterCurrent => 'Gib deine aktuelle PIN ein';

  @override
  String get changePinCreateNew => 'Erstelle eine 6-stellige PIN';

  @override
  String get changePinConfirmNew => 'Bestätige deine 6-stellige PIN';

  @override
  String get settingsCustomElectrumNode => 'Eigener Bitcoin-Server';

  @override
  String get maximumClaimFee => 'Maximale Abholgebühr';

  @override
  String get maximumClaimFeeExplanation =>
      'Lege fest, wie viel diese Abholung höchstens kosten darf, in sats. Das ist ein Gebührenlimit, keine Bestätigungsgeschwindigkeit. Ist die nötige Gebühr höher, wird die Abholung gestoppt.';

  @override
  String get depositActionWalletChanged =>
      'Das Wallet hat sich geändert. Öffne die Einzahlung erneut, um fortzufahren.';

  @override
  String get depositActionBusy =>
      'Für diese Einzahlung läuft bereits eine Aktion.';

  @override
  String get depositActionWalletUnavailable =>
      'Das Wallet ist nicht bereit. Entsperre die App, warte kurz und versuche es erneut.';

  @override
  String get depositActionInvalidDeposit =>
      'Diese Einzahlung konnte nicht gelesen werden. Aktualisiere und versuche es erneut.';

  @override
  String get depositActionImmature =>
      'Diese Einzahlung wartet noch auf Bestätigungen.';

  @override
  String get depositActionRefundInProgress =>
      'Für diese Einzahlung läuft bereits eine Rückerstattung.';

  @override
  String get depositActionInvalidFee =>
      'Die maximale Abholgebühr muss über null und unter dem Einzahlungsbetrag liegen.';

  @override
  String get depositAlreadyReceived =>
      'Diese Einzahlung wurde bereits empfangen. Dein Guthaben wird aktualisiert.';

  @override
  String get depositNoLongerPending =>
      'Diese Einzahlung ist nicht mehr ausstehend. Ihr Status wird aktualisiert.';

  @override
  String claimFeeLastQuote(String sats) {
    return 'Vorschlag basierend auf dem letzten Angebot von $sats sats, plus etwas Puffer.';
  }

  @override
  String claimFeeQuoteExceedsDeposit(String sats) {
    return 'Das letzte Abholangebot lag bei $sats sats und würde diese Einzahlung aufbrauchen. Du kannst auf niedrigere Gebühren warten oder sie erstatten lassen.';
  }

  @override
  String get depositClaimStatusUnknown =>
      'Deine Abholung wurde eventuell übermittelt. Der Einzahlungsstatus wird geprüft.';

  @override
  String get confirmationBitcoinSent => 'Bitcoin gesendet';

  @override
  String confirmationSentToRecipient(String recipient) {
    return 'An $recipient';
  }

  @override
  String get confirmationWalletBackedUp => 'Wallet gesichert';

  @override
  String get confirmationPinUpdated => 'PIN geändert';

  @override
  String get confirmationWalletRecovered => 'Wallet wiederhergestellt';

  @override
  String confirmationSentToWallet(String walletName) {
    return 'An $walletName gesendet';
  }

  @override
  String confirmationMovedToWallet(String walletName) {
    return 'Zu $walletName verschoben';
  }

  @override
  String confirmationSwappedToWallet(String walletName) {
    return 'Gegen $walletName getauscht';
  }

  @override
  String get confirmationOrderFilled => 'Auftrag ausgeführt';

  @override
  String get confirmationWinningsClaimed => 'Gewinn abgeholt';

  @override
  String get guardQuoteRejected =>
      'Wir konnten diese Überweisung nicht prüfen, daher wurde nichts gesendet. Bitte versuche es erneut.';

  @override
  String get guardAmountTooSmall =>
      'Bei dieser Überweisung ginge zu viel an Gebühren verloren, daher wurde nichts gesendet. Versuche einen höheren Betrag.';

  @override
  String get guardQuoteExpired =>
      'Dieser Preis ist abgelaufen. Prüfe den aktualisierten Betrag und bestätige erneut.';

  @override
  String get guardDepositTermsRejected =>
      'Einzahlungen für Investieren sind gerade nicht verfügbar. Es wurde nichts gesendet.';

  @override
  String get guardWithdrawDestinationRejected =>
      'Diese Auszahlungsadresse konnte nicht geprüft werden, daher wurde nichts ausgezahlt.';

  @override
  String get investingAccountNotReady =>
      'Dein Investieren-Konto ist noch nicht bereit. Öffne Investieren einmal und versuche es dann erneut.';

  @override
  String get invalidRecipientNothingSent =>
      'Ungültige Empfängeradresse. Es wurde nichts gesendet.';

  @override
  String get walletSessionUnavailable =>
      'Wir konnten dein Wallet gerade nicht prüfen, daher wurde nichts gesendet. Bitte versuche es gleich noch einmal.';

  @override
  String get ledgerErrorLocked =>
      'Dein Ledger ist gesperrt. Entsperre ihn und versuche es erneut.';

  @override
  String ledgerErrorOpenApp(String app) {
    return 'Öffne die $app-App auf deinem Ledger und versuche es erneut.';
  }

  @override
  String ledgerErrorInstallApp(String app) {
    return 'Installiere die $app-App mit Ledger Live auf deinem Ledger.';
  }

  @override
  String ledgerErrorUpdateApp(String app) {
    return 'Aktualisiere die $app-App mit Ledger Live auf deinem Ledger.';
  }

  @override
  String get ledgerErrorRejected =>
      'Du hast die Anfrage auf deinem Ledger abgelehnt. Es wurde nichts gesendet.';

  @override
  String get ledgerErrorDataRejected =>
      'Dein Ledger hat diese Daten abgelehnt. Prüfe den Adresstyp des Wallets oder die App-Einstellungen auf deinem Ledger.';

  @override
  String get ledgerErrorPayloadTooLarge =>
      'Diese Anfrage ist zu groß für deinen Ledger.';

  @override
  String get ledgerErrorDisconnected =>
      'Dein Ledger wurde vor der Bestätigung getrennt. Es wurde nichts gesendet.';

  @override
  String get ledgerErrorWrongDevice =>
      'Dieser Ledger passt nicht zu diesem Konto.';

  @override
  String get ledgerErrorWrongSigner =>
      'Die Signatur deines Ledgers passt nicht zu diesem Konto. Es wurde nichts gesendet.';

  @override
  String get ledgerErrorTimeout =>
      'Dein Ledger hat nicht rechtzeitig geantwortet. Versuche es erneut.';

  @override
  String get ledgerErrorBusy =>
      'Dein Ledger bearbeitet noch eine andere Anfrage. Schließe sie zuerst ab.';

  @override
  String get ledgerErrorPermission =>
      'Erlaube Kute in den Einstellungen den Bluetooth-Zugriff, um deinen Ledger zu verbinden.';

  @override
  String get ledgerErrorUnknown =>
      'Mit deinem Ledger ist etwas schiefgelaufen. Versuche es erneut.';

  @override
  String ledgerErrorUnknownCode(String code) {
    return 'Mit deinem Ledger ist etwas schiefgelaufen (Code $code). Versuche es erneut.';
  }

  @override
  String get ledgerTransportLabel => 'Verbinden mit';

  @override
  String get ledgerMakeSureUnlockedUsb =>
      'Stelle sicher, dass dein Ledger entsperrt und per USB-Kabel verbunden ist.';

  @override
  String get ledgerVenueIconsLabel =>
      'Funktioniert mit Hyperliquid und Polymarket';

  @override
  String get ledgerConnectTitle => 'Ledger verbinden';

  @override
  String get ledgerTabBitcoin => 'Bitcoin';

  @override
  String get ledgerTabInvesting => 'Investieren';

  @override
  String get ledgerTabInvestingSemantics => 'Investieren, Hyperliquid';

  @override
  String get ledgerTabPredictions => 'Prognosen';

  @override
  String get ledgerTabPredictionsSemantics => 'Prognosen, Polymarket';

  @override
  String get ledgerEnableInvestingTitle =>
      'Diesen Ledger zum Investieren nutzen';

  @override
  String get ledgerPartialLoad =>
      'Einige Guthaben konnten nicht geladen werden';

  @override
  String get ledgerRetry => 'Erneut versuchen';

  @override
  String get ledgerBalanceUnavailable => 'Nicht verfügbar';

  @override
  String get ledgerInvestCta => 'Ledger verbinden zum Investieren';

  @override
  String get ledgerSetupTurnOnCta => 'Investieren aktivieren';

  @override
  String get ledgerSetupTurnedOnTitle => 'Investieren aktiviert';

  @override
  String get ledgerSetupBodyPlain =>
      'Dein Ledger kann auch deine Investieren- und Prognosen-Konten halten. Bestätige es einmal auf dem Gerät. Danach braucht jede Investition und jede Prognose dort deine Freigabe.';

  @override
  String get ledgerSetupStepCheck => 'Diesen Ledger prüfen';

  @override
  String get ledgerSetupStepConfirm => 'Auf Ledger bestätigen';

  @override
  String get ledgerEnableInvestingBodyPlain =>
      'Bestätige einmal auf deinem Ledger, um Investieren und Prognosen hier zu sehen. Jede Aktion braucht weiterhin deine Freigabe auf dem Gerät.';

  @override
  String get ledgerTurnOnInvestingFirst =>
      'Aktiviere zuerst Investieren für diesen Ledger.';

  @override
  String get ledgerTransferSubtitlePlain =>
      'Verschiebe Geld zwischen Cash und deinem Investitionsguthaben.';

  @override
  String get ledgerTransferToInvesting => 'Zum Investitionsguthaben';

  @override
  String get ledgerTransferToCash => 'Zu Cash';

  @override
  String get ledgerHlCash => 'Cash';

  @override
  String get ledgerHlInvestingBalance => 'Investitionsguthaben';

  @override
  String get ledgerActivityMergedShares => 'Anteile zusammengeführt';

  @override
  String get ledgerActivitySplitShares => 'Anteile aufgeteilt';

  @override
  String get ledgerFeeFree => 'Kostenlos';

  @override
  String get ledgerFeeRelayerNote =>
      'Der Relayer von Kute zahlt die Polygon-Netzwerkgebühr. Von diesem Betrag wird nichts abgezogen.';

  @override
  String get ledgerHowThisWorks => 'So funktioniert\'s';

  @override
  String get ledgerFundIntroLine =>
      'Du bestätigst zweimal auf deinem Ledger. Das Geld ist bereit, sobald das Netzwerk bestätigt, meist innerhalb einer Stunde.';

  @override
  String get ledgerPmFundIntroLine =>
      'Du bestätigst jetzt zweimal auf deinem Ledger und noch einmal, wenn die Bitcoin ankommen.';

  @override
  String get ledgerWithdrawIntroLine =>
      'Du bestätigst die Empfangsadresse und die Auszahlung auf deinem Ledger. Die Bitcoin kommen an, sobald das Netzwerk bestätigt.';

  @override
  String get ledgerWithdrawExplainSteps =>
      'Bestätige deine Bitcoin-Empfangsadresse und die Auszahlung auf deinem Ledger. Das Abziehen von Geld aus deinem Investitionsguthaben braucht eventuell eine weitere Bestätigung.';

  @override
  String get ledgerFundArrivalPlain =>
      'Die Bitcoin kommen auf deinem Ledger an, sobald das Netzwerk bestätigt.';

  @override
  String get ledgerFundExplainCashSeparate =>
      'Das Geld kommt als Cash in deinem Investieren-Konto an. Die Verschiebung in dein Investitionsguthaben ist ein separater Schritt.';

  @override
  String get ledgerArrivesAfterNetwork =>
      'Kommt an, sobald das Netzwerk bestätigt.';

  @override
  String get ledgerSubmitPendingPlain => 'Gesendet. Wir bestätigen es noch.';

  @override
  String get ledgerFundReviewProvider => 'Anbieter';

  @override
  String get ledgerPmFundGasTitlePlain => 'Netzwerkgebühren sind abgedeckt';

  @override
  String get ledgerPmFundGasBodyPlain =>
      'Kute zahlt die Netzwerkgebühr für diesen Schritt. Die Umwandlungsgebühr wird im Angebot angezeigt, bevor du bestätigst.';

  @override
  String get ledgerPmFundSheetGasPlain =>
      'Kute zahlt die Netzwerkgebühr für diesen Schritt.';

  @override
  String get ledgerPmWithdrawArrivalBodyPlain =>
      'Die Bitcoin kommen an, sobald das Netzwerk bestätigt. Das kann bis zu einer Stunde dauern.';

  @override
  String get ledgerWithdrawSentPlain =>
      'Gesendet. Kommt an, sobald das Netzwerk bestätigt.';

  @override
  String ledgerFailureCodeDetail(String code) {
    return 'Ledger-Code $code';
  }

  @override
  String get ledgerAdvancedTitle => 'Erweitert';

  @override
  String get ledgerActivityEmpty => 'Noch keine Aktivität';

  @override
  String get ledgerSetupStepSave => 'Konto speichern';

  @override
  String get ledgerSetupCompareAddress =>
      'Vergleiche diese Adresse mit der auf deinem Ledger-Bildschirm. Bestätige auf dem Gerät nur, wenn sie übereinstimmen.';

  @override
  String get ledgerSetupWhyBothApps =>
      'Die Bitcoin-Prüfungen davor und danach bestätigen, dass derselbe Ledger und dieselbe Passphrase beide Konten halten.';

  @override
  String get ledgerFundBalanceLabel => 'Guthaben';

  @override
  String get ledgerPositionsTitle => 'Positionen';

  @override
  String get ledgerInvestingEmpty => 'Noch keine Investitionen';

  @override
  String get ledgerSideBuy => 'Kaufen';

  @override
  String get ledgerSideSell => 'Verkaufen';

  @override
  String ledgerOrderSummary(String side, String size, String price) {
    return '$side $size zu $price';
  }

  @override
  String get ledgerClaimCta => 'Ledger verbinden zum Abholen';

  @override
  String get ledgerSellCta => 'Ledger verbinden zum Verkaufen';

  @override
  String get ledgerPmLegacyReadOnly =>
      'Dieses Prognosen-Konto wird in Kute noch nicht unterstützt. Du kannst es hier sehen, aber nichts damit tun.';

  @override
  String get ledgerPmClaimable => 'Bereit zum Abholen';

  @override
  String get polyAwaitingResult => 'Beendet · Ergebnis in wenigen Minuten';

  @override
  String get polyAwaitingWon => 'Du hast gewonnen';

  @override
  String get polyAwaitingLost => 'Beendet · Verloren';

  @override
  String get polyAwaitingResultSoon => 'Beendet · Ergebnis steht noch aus';

  @override
  String get polyAwaitingWonSoon => 'Du hast gewonnen';

  @override
  String polyAwaitingResultInMinutes(int minutes) {
    return 'Beendet · Ergebnis in etwa $minutes Min.';
  }

  @override
  String polyAwaitingResultInHours(int hours) {
    return 'Beendet · Ergebnis in etwa $hours Std.';
  }

  @override
  String get polyAwaitingResultUnderMinute =>
      'Beendet · Ergebnis in unter einer Minute';

  @override
  String polyAwaitingWonInMinutes(int minutes) {
    return 'Du hast gewonnen · In etwa $minutes Min. abholbereit';
  }

  @override
  String polyAwaitingWonInHours(int hours) {
    return 'Du hast gewonnen · In etwa $hours Std. abholbereit';
  }

  @override
  String get polyAwaitingWonUnderMinute =>
      'Du hast gewonnen · In unter einer Minute abholbereit';

  @override
  String get ledgerSetupTitle => 'Mit deinem Ledger investieren';

  @override
  String get ledgerSetupTryAgainCta => 'Erneut versuchen';

  @override
  String get ledgerSetupBitcoinOnlyCta => 'Nur Bitcoin behalten';

  @override
  String get ledgerSetupStepConnecting => 'Verbinde mit deinem Ledger';

  @override
  String get ledgerSetupStepOpenBitcoinApp =>
      'Öffne die Bitcoin-App auf deinem Ledger';

  @override
  String get ledgerSetupStepCheckingAccount => 'Konto wird geprüft';

  @override
  String get ledgerSetupStepOpenEthereumApp =>
      'Öffne die Ethereum-App auf deinem Ledger';

  @override
  String get ledgerSetupStepApproveAddress =>
      'Prüfe die Adresse auf deinem Ledger und bestätige';

  @override
  String get ledgerSetupStepSaving => 'Wird gespeichert';

  @override
  String get ledgerAppAuthReason =>
      'Bestätige, dass du es bist, um mit deinem Ledger freizugeben';

  @override
  String get ledgerApprovalConnectTitle => 'Verbinde deinen Ledger';

  @override
  String get ledgerApprovalConnectBody =>
      'Wähle, wie sich dein Ledger mit diesem Telefon verbindet.';

  @override
  String get ledgerApprovalBluetooth => 'Bluetooth';

  @override
  String get ledgerApprovalUsb => 'USB-Kabel';

  @override
  String get ledgerApprovalScanningTitle => 'Suche nach deinem Ledger';

  @override
  String get ledgerApprovalScanningBody =>
      'Schalte deinen Ledger ein, entsperre ihn und halte ihn nah an dein Telefon.';

  @override
  String get ledgerApprovalNoDevices => 'Noch kein Ledger gefunden';

  @override
  String get ledgerApprovalScanAgain => 'Erneut suchen';

  @override
  String get ledgerApprovalConnectingTitle => 'Verbinde';

  @override
  String get ledgerApprovalConnectingBody =>
      'Halte deinen Ledger entsperrt und in der Nähe.';

  @override
  String get ledgerUnlockStep => 'Entsperre deinen Ledger';

  @override
  String get ledgerUnlockStepBody =>
      'Gib deine PIN auf dem Ledger ein und tippe dann auf Erneut versuchen.';

  @override
  String get ledgerOpenAppStep => 'Öffne die Ethereum-App auf deinem Ledger';

  @override
  String get ledgerOpenAppStepBody =>
      'Bestätige auf deinem Ledger, falls er fragt, ob die App geöffnet werden soll.';

  @override
  String get ledgerOpenAppRetryBody =>
      'Öffne die Ethereum-App auf deinem Ledger und tippe dann auf Erneut versuchen.';

  @override
  String get ledgerInstallAppStep =>
      'Installiere die Ethereum-App mit Ledger Live auf deinem Ledger';

  @override
  String get ledgerUpdateAppStep =>
      'Aktualisiere die Ethereum-App mit Ledger Live auf deinem Ledger';

  @override
  String get ledgerAppStoreRetryBody =>
      'Wenn das erledigt ist, tippe auf Erneut versuchen.';

  @override
  String get ledgerCheckingAccountStep => 'Konto wird geprüft';

  @override
  String get ledgerCheckingAccountBody =>
      'Es wird geprüft, ob dieser Ledger zu diesem Konto passt.';

  @override
  String get ledgerReviewTitle => 'Prüfen';

  @override
  String get ledgerReviewBody =>
      'Prüfe die Details. Es passiert nichts, bevor du auf deinem Ledger bestätigst.';

  @override
  String get ledgerReadableNote =>
      'Dein Ledger zeigt diese Details an. Prüfe, ob sie übereinstimmen, bevor du bestätigst.';

  @override
  String get ledgerOpaqueNote =>
      'Dein Ledger zeigt einen Code, nicht die Details. Prüfe die Details hier, bevor du bestätigst.';

  @override
  String get ledgerApproveStep => 'Auf Ledger bestätigen';

  @override
  String get ledgerApproveStepBody =>
      'Prüfe die Anfrage auf deinem Ledger und bestätige sie dort.';

  @override
  String get ledgerSubmittingStep => 'Wird übermittelt';

  @override
  String get ledgerSubmittingBody =>
      'Dein Ledger hat bestätigt. Die Anfrage wird jetzt gesendet.';

  @override
  String get ledgerPendingStatus => 'Übermittelt. Warte auf Bestätigung.';

  @override
  String get ledgerPendingBody =>
      'Du kannst das schließen. Wir prüfen weiter und senden es nie zweimal.';

  @override
  String get ledgerCheckStatus => 'Status prüfen';

  @override
  String get ledgerApprovalFailedTitle => 'Nicht abgeschlossen';

  @override
  String get ledgerApproveAgain => 'Erneut bestätigen';

  @override
  String get ledgerApprovalClose => 'Schließen';

  @override
  String get ledgerRejectedAfterSignature =>
      'Du hast eine Anfrage auf deinem Ledger abgelehnt. Prüfe deine Aktivität, bevor du es erneut versuchst.';

  @override
  String get ledgerDisconnectedAfterSignature =>
      'Dein Ledger wurde nach der Bestätigung getrennt. Prüfe deine Aktivität, bevor du es erneut versuchst.';

  @override
  String get ledgerErrorCheckActivity =>
      'Nach der Bestätigung durch deinen Ledger ist etwas schiefgelaufen. Prüfe deine Aktivität, bevor du es erneut versuchst.';

  @override
  String get ledgerErrorAppAuthDeclined =>
      'Bestätige, dass du es bist, um fortzufahren.';

  @override
  String get ledgerErrorActionBlocked =>
      'Diese Aktion ist für Ledger-Konten noch nicht verfügbar.';

  @override
  String get ledgerErrorGeoBlocked =>
      'Investieren ist in der Region eingeschränkt, in der sich deine Internetverbindung zu befinden scheint. Wenn du nicht dort bist, prüfe deine VPN-Einstellungen.';

  @override
  String get ledgerErrorTradingDisabled =>
      'Investieren ist vorübergehend nicht verfügbar. Versuche es später erneut.';

  @override
  String get ledgerErrorAccountUnsupported =>
      'Dieses Prognosen-Konto wird in Kute noch nicht unterstützt.';

  @override
  String get ledgerErrorDetailsChanged =>
      'Die Details haben sich geändert. Prüfe sie erneut, bevor du bestätigst.';

  @override
  String get ledgerErrorNonceRejected =>
      'Die Anfrage ist abgelaufen, bevor sie angenommen wurde. Bestätige erneut, um es noch einmal zu versuchen.';

  @override
  String get ledgerErrorVenueRejected =>
      'Die Anfrage wurde nicht angenommen. In deinem Konto hat sich nichts geändert.';

  @override
  String get ledgerPriceUnavailable => 'Preis nicht verfügbar';

  @override
  String ledgerAvailableAmount(String amount) {
    return 'Verfügbar: $amount';
  }

  @override
  String get ledgerSummaryAction => 'Aktion';

  @override
  String get ledgerSummaryAmount => 'Betrag';

  @override
  String get ledgerSummaryMarket => 'Markt';

  @override
  String get ledgerSummaryOutcome => 'Ergebnis';

  @override
  String get ledgerSummaryShares => 'Anteile';

  @override
  String get ledgerSummaryMinProceeds => 'Du erhältst mindestens';

  @override
  String get ledgerSummaryDestination => 'Ziel';

  @override
  String get ledgerSummaryFrom => 'Von';

  @override
  String get ledgerSummaryTo => 'An';

  @override
  String get ledgerSummarySide => 'Seite';

  @override
  String get ledgerSummarySize => 'Größe';

  @override
  String get ledgerSummaryLeverage => 'Hebel';

  @override
  String get ledgerSummaryPriceType => 'Preis';

  @override
  String get ledgerSummaryLimitPrice => 'Schlechtester Preis';

  @override
  String get ledgerSummaryFeeRate => 'Gebührensatz';

  @override
  String get ledgerSummaryBuilder => 'Gebührenempfänger';

  @override
  String get ledgerSellSlippageNote =>
      'Verkauft jetzt zum besten verfügbaren Preis, höchstens 5 % unter dem aktuellen Geldkurs.';

  @override
  String get ledgerSellTooSmall => 'Dieser Betrag ist zu klein zum Verkaufen.';

  @override
  String get ledgerSold => 'Verkauft';

  @override
  String get ledgerClaimTitle => 'Gewinne abholen';

  @override
  String get ledgerClaimSubtitle =>
      'Jede Abholung wird auf deinem Ledger bestätigt.';

  @override
  String get ledgerClaimOneAtATime =>
      'Abholungen werden Markt für Markt bestätigt.';

  @override
  String get ledgerClaimNotReady =>
      'Dieses Ergebnis ist noch nicht endgültig. Versuche es später erneut.';

  @override
  String get ledgerClaimRowSubmitted => 'Übermittelt';

  @override
  String get ledgerClaimRowPending => 'Wartet';

  @override
  String get ledgerClaimSubmitted =>
      'Abholung übermittelt. Das Geld kommt an, sobald das Netzwerk bestätigt.';

  @override
  String get ledgerWithdrawTitle => 'Auszahlen in Bitcoin';

  @override
  String get ledgerWithdrawSubtitle =>
      'Sendet dein Prognosen-Cash an dein Ledger-Bitcoin-Konto.';

  @override
  String get ledgerWithdrawDestination => 'Dein Ledger-Bitcoin-Konto';

  @override
  String get ledgerWithdrawCta => 'Ledger verbinden zum Auszahlen';

  @override
  String get ledgerWithdrawUnwrapFirst =>
      'Mach dieses Geld zuerst auszahlbar. Das ist eine separate Bestätigung auf deinem Ledger.';

  @override
  String get ledgerWithdrawUnwrapCta => 'Geld auszahlbar machen';

  @override
  String get ledgerWithdrawNotEnough =>
      'In diesem Konto ist nicht genug Cash für diesen Betrag.';

  @override
  String get ledgerUnwrapSummary => 'Geld auszahlbar machen';

  @override
  String get ledgerUnwrapDone => 'Das Geld ist bereit zur Auszahlung';

  @override
  String get ledgerTransferTitle => 'Geld verschieben';

  @override
  String get ledgerMoveCta => 'Ledger verbinden zum Verschieben';

  @override
  String get ledgerTransferDone => 'Geld verschoben';

  @override
  String get ledgerOpaqueActionsUnavailable =>
      'Investieren mit einem Ledger ist noch nicht verfügbar. Dein Ledger würde einen Code statt der Details zeigen, daher lassen wir das vorerst deaktiviert.';

  @override
  String get depositToTrade => 'Einzahlen zum Investieren';

  @override
  String get depositToPredict => 'Einzahlen für Prognosen';

  @override
  String slipDepositIncoming(String amount) {
    return 'Einzahlung unterwegs · $amount';
  }

  @override
  String get slipDepositIncomingNote =>
      'Dein Geld ist unterwegs. Der Button wird aktiv, sobald es da ist.';

  @override
  String get slipOtherOrderPlacingNote =>
      'Deine andere Order wird noch platziert. Du kannst diese platzieren, sobald sie fertig ist.';

  @override
  String get betOtherPredictionPlacingNote =>
      'Deine andere Prognose wird noch platziert. Du kannst diese platzieren, sobald sie fertig ist.';

  @override
  String get slipDepositAddMore => 'Mehr hinzufügen';

  @override
  String get slipDepositFailedNote =>
      'Deine Einzahlung ist nicht durchgegangen. Du kannst erneut einzahlen.';

  @override
  String get ledgerOrderStepsNote =>
      'Dein Ledger fragt eventuell bis zu dreimal nach Bestätigung: einmalige Gebührenfreigabe, Hebel und Auftrag.';

  @override
  String get ledgerOrderMarketPrice => 'Markt';

  @override
  String get ledgerOrderTooSmall =>
      'Dieser Betrag liegt unter der Mindestauftragsgröße.';

  @override
  String get ledgerOrderFilled => 'Ausgeführt';

  @override
  String get ledgerOrderPlaced => 'Auftrag platziert';

  @override
  String get ledgerOrderCancelled => 'Auftrag storniert';

  @override
  String get ledgerCancelOrderSummary => 'Auftrag stornieren';

  @override
  String get ledgerCancelOrderCta => 'Ledger verbinden zum Stornieren';

  @override
  String get ledgerVerifyAddressTitle => 'Prüfe die Adresse auf deinem Ledger';

  @override
  String ledgerVerifyAddressSubtitle(String name) {
    return 'Deine Bitcoin gehen an diese Adresse auf $name. Bestätige auf deinem Ledger nur, wenn er dieselbe Adresse anzeigt.';
  }

  @override
  String get ledgerVerifyAddressLabel => 'Lieferadresse';

  @override
  String get ledgerVerifyAddressButton => 'Auf Ledger prüfen';

  @override
  String get ledgerVerifyAddressWaiting =>
      'Prüfe deinen Ledger. Bestätige nur, wenn die Adresse übereinstimmt.';

  @override
  String get ledgerVerifyAddressMismatch =>
      'Die Adresse auf deinem Ledger stimmt nicht überein. Es wurde nichts gekauft.';

  @override
  String get ledgerVerifyAddressUnavailable =>
      'Dieses Ledger-Konto kann seine Adresse nicht anzeigen. Es wurde nichts gekauft.';

  @override
  String get ledgerCashAppAddressNotVerified =>
      'Bestätige die Adresse auf deinem Ledger, um mit Cash App zu kaufen.';

  @override
  String get routeUnavailableNothingSent =>
      'Diese Überweisung ist gerade nicht verfügbar. Es wurde nichts gesendet.';

  @override
  String routeAmountTooSmall(String minimum) {
    return 'Das Minimum für diese Überweisung ist $minimum.';
  }

  @override
  String routeAmountTooLarge(String maximum) {
    return 'Das Maximum für diese Überweisung ist $maximum.';
  }

  @override
  String get routeAmountTooSmallGeneric =>
      'Dieser Betrag liegt unter dem Minimum für diese Überweisung.';

  @override
  String get routeAmountTooLargeGeneric =>
      'Dieser Betrag liegt über dem Maximum für diese Überweisung.';

  @override
  String get routeAmountLiquidity =>
      'Dieser Betrag ist mehr, als die Route gerade aufnehmen kann. Versuche einen kleineren Betrag.';

  @override
  String get settlementExpiredNothingSent =>
      'Dieser Preis ist abgelaufen, bevor etwas gesendet wurde. Es hat nichts dein Konto verlassen.';

  @override
  String get settlementLedgerExpiredDuringApproval =>
      'Der Preis ist abgelaufen, während du auf deinem Ledger bestätigt hast. Es wurde nichts gesendet. Prüfe den neuen Preis und bestätige erneut.';

  @override
  String get settlementRegistering =>
      'Gesendet. Deine Überweisung wird registriert.';

  @override
  String get settlementFundingUnknownBody =>
      'Wir konnten nicht bestätigen, ob deine Überweisung rausgegangen ist. Wir prüfen das und senden sie nicht erneut.';

  @override
  String get withdrawalStillSettlingBody =>
      'Deine Auszahlung wurde gesendet und wird noch abgewickelt. Wir verfolgen sie und senden sie nicht erneut.';

  @override
  String get withdrawalEarlierStillSettlingBody =>
      'Eine frühere Auszahlung wird noch abgewickelt, daher wurde nichts Neues gesendet. Versuche es erneut, sobald sie abgeschlossen ist.';

  @override
  String get settlementBlockedPending =>
      'Eine frühere Überweisung auf dieser Route wird noch geprüft. Versuche es erneut, sobald sie geklärt ist.';

  @override
  String get settlementQuoteChangedConfirmAgain =>
      'Der Preis hat sich geändert, bevor etwas gesendet wurde. Es hat nichts dein Konto verlassen. Bestätige erneut, um fortzufahren.';

  @override
  String get ledgerFundInvestingTitle => 'Bitcoin zu Investieren hinzufügen';

  @override
  String get ledgerFundInvestingSubtitle => 'Von deinem Ledger';

  @override
  String ledgerFundExplainConfirmations(int count) {
    return 'Dein Ledger fragt $count-mal nach Bestätigung: zuerst die Rückerstattungsadresse, dann die Bitcoin-Transaktion.';
  }

  @override
  String get ledgerFundExplainUnavailable =>
      'Das Geld kann erst genutzt werden, wenn das Bitcoin-Netzwerk die Transaktion bestätigt. Das kann eine Stunde oder länger dauern.';

  @override
  String get ledgerFundAmountLabel => 'Zu sendender Betrag';

  @override
  String get ledgerFundConnectCta => 'Ledger verbinden zum Investieren';

  @override
  String get ledgerFundApproveCta => 'Auf Ledger bestätigen';

  @override
  String get ledgerFundStepConnect =>
      'Verbinde deinen Ledger und öffne die Bitcoin-App';

  @override
  String get ledgerFundStepConfirmRefund =>
      'Prüfe die Rückerstattungsadresse auf deinem Ledger und bestätige sie';

  @override
  String get ledgerFundStepQuote => 'Preis wird abgerufen';

  @override
  String get ledgerFundStepPrepare => 'Transaktion wird vorbereitet';

  @override
  String get ledgerFundStepSign =>
      'Prüfe Betrag und Adresse auf deinem Ledger und bestätige';

  @override
  String get ledgerFundStepBroadcast => 'Wird an das Bitcoin-Netzwerk gesendet';

  @override
  String get ledgerFundReviewRefund => 'Rückerstattungsadresse';

  @override
  String get ledgerFundReviewExpires => 'Preis gültig für';

  @override
  String ledgerFundReviewSecondsLeft(int seconds) {
    return '$seconds s';
  }

  @override
  String get ledgerFundReviewDeviceNote =>
      'Prüfe, ob Adresse und Betrag auf deinem Ledger mit diesem Bildschirm übereinstimmen, bevor du bestätigst.';

  @override
  String get ledgerFundSentMessage => 'Bitcoin gesendet';

  @override
  String get ledgerFundSentDetail => 'Warte auf Bestätigungen.';

  @override
  String get ledgerFundInvalidAmount => 'Gib einen gültigen Betrag ein.';

  @override
  String get ledgerFundGenericError =>
      'Etwas ist schiefgelaufen. Es wurde nichts gesendet. Versuche es erneut.';

  @override
  String get ledgerFundQuoteFailed =>
      'Wir konnten keinen Preis abrufen. Es wurde nichts gesendet. Versuche es erneut.';

  @override
  String get ledgerFundBuildFailed =>
      'Wir konnten diese Transaktion nicht vorbereiten. Es wurde nichts gesendet.';

  @override
  String get ledgerFundSignedTxMismatch =>
      'Die signierte Transaktion stimmt nicht mit dem überein, was du geprüft hast. Es wurde nichts gesendet.';

  @override
  String get ledgerFundAddressMismatch =>
      'Die Adresse auf deinem Ledger passt nicht zu diesem Konto. Es wurde nichts gesendet.';

  @override
  String get ledgerFundFingerprintMissing =>
      'Importiere diesen Ledger erneut, bevor du damit Geld verschiebst.';

  @override
  String get ledgerFundRouteUnavailable =>
      'Diese Überweisung ist gerade nicht verfügbar. Es wurde nichts gesendet.';

  @override
  String get ledgerFundOutcomeUnknown =>
      'Wir konnten nicht bestätigen, ob das gesendet wurde. Prüfe dein Ledger-Konto, bevor du es erneut versuchst.';

  @override
  String get ledgerWithdrawInvestingTitle => 'Auszahlen auf Ledger-Bitcoin';

  @override
  String get ledgerWithdrawNotAvailableYet =>
      'Auszahlungen auf deinen Ledger sind noch nicht verfügbar.';

  @override
  String get ledgerWithdrawAmountLabel => 'Auszuzahlender Betrag';

  @override
  String get ledgerWithdrawBalanceUnavailable =>
      'Dein Guthaben konnte nicht geladen werden.';

  @override
  String get ledgerWithdrawExceedsAvailable =>
      'Das ist mehr, als du verfügbar hast.';

  @override
  String get ledgerWithdrawConnectCta => 'Ledger verbinden zum Auszahlen';

  @override
  String get ledgerWithdrawStepConfirmRecipient =>
      'Prüfe die Empfangsadresse auf deinem Ledger und bestätige sie';

  @override
  String get ledgerWithdrawStepSend =>
      'Bestätige die Überweisung auf deinem Ledger';

  @override
  String get ledgerWithdrawReviewSend => 'Du zahlst aus';

  @override
  String get ledgerWithdrawReviewReceive => 'Du erhältst etwa';

  @override
  String get ledgerWithdrawReviewTo => 'Auf deinen Ledger';

  @override
  String get ledgerWithdrawSentMessage => 'Auszahlung gesendet';

  @override
  String get ledgerPmFundExplainerTitle => 'Bitcoin zu Prognosen hinzufügen';

  @override
  String get ledgerPmFundExplainerSubtitle =>
      'Bevor du startest, so funktioniert das mit deinem Ledger.';

  @override
  String ledgerPmFundApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Bestätigungen auf deinem Ledger',
      one: '1 Bestätigung auf deinem Ledger',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmFundApprovalsBody =>
      'Zuerst bestätigst du die Bitcoin-Transaktion. Wenn sie angekommen ist, bestätigst du noch einmal, um das Geld verfügbar zu machen.';

  @override
  String get ledgerPmFundConfirmationsTitle => 'Bitcoin braucht Bestätigungen';

  @override
  String get ledgerPmFundConfirmationsBody =>
      'Deine Bitcoin kommen an, sobald das Netzwerk sie bestätigt. Das dauert meist 10 bis 60 Minuten.';

  @override
  String get ledgerPmFundUnavailableTitle =>
      'Das Geld ist nicht sofort nutzbar';

  @override
  String get ledgerPmFundUnavailableBody =>
      'Bis du es auf deinem Ledger verfügbar machst, kann das Geld nicht für Prognosen genutzt werden.';

  @override
  String get ledgerPmDeployConfirmLabel => 'Mein Prognosen-Konto erstellen';

  @override
  String get ledgerPmDeployConfirmBody =>
      'Dieser Ledger hat noch kein Prognosen-Konto. Kute erstellt eines, das mit deinem Ledger verknüpft ist. Es ist keine Bestätigung und keine Gebühr nötig.';

  @override
  String get ledgerPmDeployConfirmHint =>
      'Hake das Kästchen oben an, um fortzufahren.';

  @override
  String get ledgerPmExplainerContinue => 'Weiter';

  @override
  String get ledgerPmWithdrawExplainerTitle => 'Auszahlen auf deinen Ledger';

  @override
  String get ledgerPmWithdrawExplainerSubtitle =>
      'Dein verfügbares Cash wird in Bitcoin umgewandelt und an eine Ledger-Adresse gesendet, die du auf dem Gerät bestätigst.';

  @override
  String get ledgerPmWithdrawUnavailable =>
      'Auszahlungen auf deinen Ledger sind noch nicht verfügbar.';

  @override
  String get ledgerPmWithdrawPositionsTitle =>
      'Offene Prognosen bleiben bestehen';

  @override
  String get ledgerPmWithdrawPositionsBody =>
      'Nur verfügbares Cash kann ausgezahlt werden. Verkaufe oder hole eine Prognose zuerst ab, um sie einzubeziehen.';

  @override
  String ledgerPmWithdrawPositionsOpenBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Du hast $count offene Prognosen. Sie können nicht ausgezahlt werden. Verkaufe sie oder hole sie zuerst ab.',
      one:
          'Du hast 1 offene Prognose. Sie kann nicht ausgezahlt werden. Verkaufe sie oder hole sie zuerst ab.',
    );
    return '$_temp0';
  }

  @override
  String ledgerPmWithdrawApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Bestätigungen auf deinem Ledger',
      one: '1 Bestätigung auf deinem Ledger',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmWithdrawApprovalsBody =>
      'Wenn ein Teil deines Cash für Prognosen gebunden ist, bestätigst du zuerst die Freigabe. Dann bestätigst du die Überweisung.';

  @override
  String get ledgerPmWithdrawOpaqueTitle => 'Dein Ledger zeigt einen Code';

  @override
  String get ledgerPmWithdrawArrivalTitle => 'Kommt nach Bestätigungen an';

  @override
  String get ledgerPmFundSentHeadline => 'Bitcoin gesendet';

  @override
  String get ledgerPmFundSentDetail => 'Warte auf Bestätigungen.';

  @override
  String get ledgerPmFundsAvailableHeadline => 'Umwandlung übermittelt';

  @override
  String get ledgerPmFundsAvailableDetail =>
      'Dein Geld ist verfügbar, sobald das Netzwerk bestätigt.';

  @override
  String get ledgerPmWithdrawSentHeadline => 'Auszahlung gesendet';

  @override
  String get ledgerPmWithdrawSentDetail =>
      'Kommt an, sobald Orchestra und das Netzwerk bestätigen.';

  @override
  String get ledgerPmFundSheetConfirmations =>
      'Dein Ledger fragt jetzt zweimal nach Bestätigung: die Rückerstattungsadresse, dann die Bitcoin-Transaktion. Wenn die Bitcoin angekommen sind, bestätigst du noch einmal, um das Geld verfügbar zu machen.';

  @override
  String get ledgerPmFundSheetUnavailable =>
      'Das Geld kann erst für Prognosen genutzt werden, wenn die Bitcoin bestätigt sind und du es verfügbar machst.';

  @override
  String get ledgerPmFundSheetDeploy =>
      'Zuerst wird dein Prognosen-Konto erstellt. Es ist keine Bestätigung und keine Gebühr nötig.';

  @override
  String get ledgerPmFundConnectCta => 'Ledger verbinden zum Fortfahren';

  @override
  String get ledgerPmFundStepPlan => 'Dein Prognosen-Konto wird geprüft';

  @override
  String get ledgerPmFundStepQuote =>
      'Prüfe die Rückerstattungsadresse auf deinem Ledger und bestätige sie. Dann rufen wir einen Preis ab.';

  @override
  String get ledgerPmFundReviewAccount => 'Prognosen-Konto';

  @override
  String get ledgerPmFundReviewNextStep =>
      'Wenn die Bitcoin angekommen sind, mach das Geld in Prognosen mit einer weiteren Ledger-Bestätigung verfügbar.';

  @override
  String get ledgerPmFundErrorAccountUnsupported =>
      'Dieses Prognosen-Konto kann kein Geld von deinem Ledger empfangen. Es wurde nichts gesendet.';

  @override
  String get ledgerPmFundErrorDeployNotConfirmed =>
      'Bestätige zuerst die Erstellung deines Prognosen-Kontos. Es wurde nichts gesendet.';

  @override
  String get ledgerPmFundErrorAccountPending =>
      'Dein Prognosen-Konto wird noch erstellt. Versuche es in einer Minute erneut. Es wurde nichts gesendet.';

  @override
  String get ledgerPmFundErrorAddressNotOwned =>
      'Eine Adresse passte nicht zu diesem Ledger. Es wurde nichts gesendet.';

  @override
  String get ledgerPmFundErrorBalanceUnknown =>
      'Wir konnten dein Prognosen-Konto nicht lesen. Es wurde nichts gesendet. Versuche es erneut.';

  @override
  String get ledgerPmMakeAvailableCta => 'Geld verfügbar machen';

  @override
  String get ledgerPmMakeAvailableTitle => 'Geld verfügbar machen';

  @override
  String get ledgerPmMakeAvailableSubtitle =>
      'Nutze das angekommene Geld für Prognosen';

  @override
  String get ledgerPmMakeAvailableTabNote =>
      'Ein Teil des Geldes ist angekommen, aber noch nicht für Prognosen nutzbar.';

  @override
  String get ledgerPmMakeAvailableBody =>
      'Deine Bitcoin sind in deinem Prognosen-Konto angekommen. Ein weiterer Schritt wandelt sie in das Cash um, das Prognosen nutzen.';

  @override
  String get ledgerPmMakeAvailableApproval =>
      'Dein Ledger fragt einmal nach Bestätigung. Er zeigt einen Code, nicht die Details, also prüfe den Betrag zuerst hier.';

  @override
  String get ledgerPmMakeAvailableAmountLabel =>
      'Verfügbar zu machender Betrag';

  @override
  String get ledgerPmMakeAvailableNothing =>
      'Es wartet kein angekommenes Geld darauf, verfügbar gemacht zu werden.';

  @override
  String get ledgerPmMakeAvailablePending =>
      'Wir prüfen diese Umwandlung noch. Du musst sie nicht erneut bestätigen.';

  @override
  String get settlementOpenLedgerAccount => 'Ledger-Konto öffnen';

  @override
  String get routePausedBody =>
      'Diese Aktion ist vorerst pausiert. Deine Guthaben und ausstehenden Überweisungen sind nicht betroffen.';

  @override
  String get stepUpBiometricUnavailable =>
      'Face ID ist gerade nicht verfügbar. Gib deine Kute-PIN ein, um fortzufahren.';

  @override
  String get stepUpBiometricUnavailableAndroid =>
      'Dein Fingerabdruck ist gerade nicht verfügbar. Gib deine Kute-PIN ein, um fortzufahren.';

  @override
  String get stepUpBiometricChanged =>
      'Face ID wurde auf diesem Telefon geändert. Gib deine Kute-PIN ein, um fortzufahren.';

  @override
  String get stepUpDetailsChanged =>
      'Betrag, Preis oder Ziel haben sich nach deiner Bestätigung geändert. Prüfe die Details und bestätige erneut.';

  @override
  String get stepUpReviewAgain => 'Erneut prüfen';

  @override
  String stepUpReasonSend(String amount) {
    return 'Senden von $amount bestätigen';
  }

  @override
  String stepUpReasonBet(String amount) {
    return 'Prognose über $amount bestätigen';
  }

  @override
  String get stepUpReasonSell => 'Verkauf deiner Position bestätigen';

  @override
  String stepUpReasonOrder(String market) {
    return 'Deinen $market-Auftrag bestätigen';
  }

  @override
  String stepUpReasonDeposit(String amount) {
    return 'Deine Einzahlung von $amount bestätigen';
  }

  @override
  String stepUpReasonWithdraw(String amount) {
    return 'Deine Auszahlung von $amount bestätigen';
  }

  @override
  String get stepUpReasonRevealSeed => 'Wiederherstellungsphrase anzeigen';

  @override
  String stepUpReasonSwitchWallet(String name) {
    return 'Zu $name wechseln';
  }

  @override
  String get stepUpReasonRemoveWallet => 'Dieses Wallet entfernen';

  @override
  String get stepUpReasonBiometrics => 'Biometrisches Entsperren ändern';

  @override
  String get removeWalletNotBackedUpTitle =>
      'Dieses Wallet ist nicht gesichert';

  @override
  String get removeWalletNotBackedUpBody =>
      'Wenn du es ohne deine 12 Wörter entfernst, bekommst du es nicht zurück.';

  @override
  String get removeWalletBackUpFirst => 'Zuerst sichern';

  @override
  String get removeWalletAnyway => 'Trotzdem entfernen';

  @override
  String get pendingIntentExpired =>
      'Dein vorgemerkter Auftrag ist abgelaufen. Bestätige ihn erneut, um ihn zu platzieren.';

  @override
  String stepUpReasonBuilderOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Deine $count Portfolio-Aufträge bestätigen',
      one: 'Deinen Portfolio-Auftrag bestätigen',
    );
    return '$_temp0';
  }

  @override
  String get builderLegApprovalExpired =>
      'Deine Bestätigung ist abgelaufen. Platziere diesen Auftrag erneut.';

  @override
  String get stepUpApprovalExpired =>
      'Deine Bestätigung ist abgelaufen. Bestätige erneut, um fortzufahren.';

  @override
  String get feeUiEstimatedFee => 'Geschätzte Gebühr';

  @override
  String get feeUiYouReceiveAtLeast => 'Du erhältst mindestens';

  @override
  String get feeUiShownBeforeYouConfirm =>
      'Wird vor deiner Bestätigung angezeigt';

  @override
  String get feeUiIncludedInTheAmountYouReceive =>
      'Im Betrag enthalten, den du erhältst';

  @override
  String get feeUiEstimateExactFeesShownBeforeYouConfirm =>
      'Schätzung. Die genauen Gebühren werden vor deiner Bestätigung angezeigt.';

  @override
  String get feeUiTakenFromTheAmountYouSend =>
      'Wird vom gesendeten Betrag abgezogen.';

  @override
  String feeUiKuteFeeWithRate(String rate) {
    return 'Kute-Gebühr ($rate)';
  }

  @override
  String feeUiFriendDiscountIncluded(String discount) {
    return 'Inklusive deines Freundesrabatts von $discount.';
  }

  @override
  String get feeUiUnavailable => 'Nicht verfügbar';

  @override
  String get feeUiEnterAnAmount => 'Betrag eingeben';

  @override
  String get feeUiCalculating => 'Wird berechnet…';

  @override
  String get feeUiUnavailableRetry => 'Nicht verfügbar · Erneut';

  @override
  String get feeUiTotalUnavailable => 'Summe nicht verfügbar';

  @override
  String get feeUiExchangeFeeEstimate => 'Geschätzte Tauschgebühr';

  @override
  String get feeUiKuteFee => 'Kute-Gebühr';

  @override
  String get feeUiPolymarketFee => 'Polymarket-Gebühr';

  @override
  String get feeUiEstimatedProceedsAfterFees =>
      'Geschätzter Erlös nach Gebühren';

  @override
  String get feeUiConversionFeeEstimate => 'Geschätzte Umwandlungsgebühr';

  @override
  String get feeUiBridgeWithdrawalFee => 'Bridge-Auszahlungsgebühr';

  @override
  String get feeUiNetworkFee => 'Netzwerkgebühr';

  @override
  String get feeUiBitcoinNetworkFee => 'Bitcoin-Netzwerkgebühr';

  @override
  String get feeUiShownOnLedgerBeforeSigning =>
      'Wird vor dem Signieren auf dem Ledger angezeigt';

  @override
  String get feeUiCoveredByRelayer => 'Vom Relayer übernommen';

  @override
  String get feeUiPaidFee => 'Gezahlte Gebühr';

  @override
  String get feeUiFeeRebate => 'Gebührenrückvergütung';

  @override
  String get feeUiPaidTradingFee => 'Gezahlte Handelsgebühr';

  @override
  String get feeUiNotReportedInActivity => 'Nicht in der Aktivität ausgewiesen';

  @override
  String get feeUiProviderQuote => 'Anbieterangebot';

  @override
  String get feeUiEntryHistoryUnavailable => 'Einstiegsverlauf nicht verfügbar';

  @override
  String get feeUiEntryCapitalUnavailable => 'Einstiegskapital nicht verfügbar';

  @override
  String get feeUiAvailableAfterSelling => 'Nach dem Verkauf verfügbar';

  @override
  String get feeUiVsHoldingBitcoin => 'vs. Bitcoin halten';

  @override
  String get feeUiPositionVsHoldingBitcoin => 'Position vs. Bitcoin halten';

  @override
  String get feeUiEstimatedDailyBitcoinPricesBeforeFees =>
      'Geschätzt · tägliche Bitcoin-Preise · vor Gebühren';

  @override
  String get feeUiCurrentPositionDailyEntryBitcoinPricesBeforeFees =>
      'Aktuelle Position · tägliche Bitcoin-Einstiegspreise · vor Gebühren';

  @override
  String get feeUiAheadOfHoldingBitcoin => 'Besser als Bitcoin halten.';

  @override
  String get feeUiBehindHoldingBitcoin => 'Schlechter als Bitcoin halten.';

  @override
  String get feeUiIncludedInTheConversionNetworkFeesAndExchangeRateSpreadMayAlsoApply =>
      'In der Umwandlung enthalten. Zusätzlich können Netzwerkgebühren und ein Wechselkurs-Spread anfallen.';

  @override
  String get feeUiIfFilledAsATakerMakerFeesMayBeLower =>
      'Bei Ausführung als Taker. Maker-Gebühren können niedriger sein.';

  @override
  String get feeUiFinalFeeDependsOnTheFillPrice =>
      'Die endgültige Gebühr hängt vom Ausführungspreis ab.';

  @override
  String get feeUiOnFilledTradeValueFinalFeesMayVaryRebatesAreNotDeducted =>
      'Auf den ausgeführten Handelswert. Endgültige Gebühren können abweichen. Rückvergütungen sind nicht abgezogen.';

  @override
  String get feeUiVenueFeeVariesByMarketKuteFeeShownBelow =>
      'Die Plattformgebühr variiert je nach Markt. Die Kute-Gebühr steht unten.';

  @override
  String get feeUiIncludesAnyKuteBuilderFee =>
      'Enthält eine eventuelle Kute-Builder-Gebühr.';

  @override
  String get feeUiTransferFee => 'Überweisungsgebühr';

  @override
  String get feeUiNotQuotedByVenue => 'Von der Plattform nicht angegeben';

  @override
  String get coinLabelHint => 'Gib dem einen Namen';

  @override
  String get coinBlockHeight => 'Blockhöhe';

  @override
  String get coinsEmptyHint =>
      'Coins erscheinen hier, sobald dieses Wallet synchronisiert ist.';

  @override
  String get coinLabelsLocal =>
      'Bezeichnungen bleiben auf diesem Gerät. Deine Wiederherstellungsphrase stellt sie nicht wieder her.';

  @override
  String get coinLabelInheritedHint =>
      'Leer lassen, um die Transaktionsbezeichnung zu verwenden.';

  @override
  String get coinLabelSaveFailed =>
      'Die Bezeichnung konnte nicht gespeichert werden. Bitte versuche es erneut.';

  @override
  String get coinAddTransactionLabel => 'Transaktion bezeichnen';

  @override
  String get coinTransactionLabel => 'Transaktionsbezeichnung';

  @override
  String get coinDetails => 'Coin-Details';

  @override
  String get coinAddLabel => 'Coin bezeichnen';

  @override
  String get coinLabel => 'Coin-Bezeichnung';

  @override
  String get coinOutput => 'Output';

  @override
  String get coinSelection => 'Coin-Auswahl';

  @override
  String get coinSelectionAutomatic => 'Automatisch';

  @override
  String get coinSelectionHelp =>
      'Wähle die Coins zum Ausgeben. Lass alle abgewählt für die automatische Auswahl.';

  @override
  String get coinSelectionInsufficient =>
      'Die ausgewählten Coins müssen Zahlung und Netzwerkgebühr abdecken.';

  @override
  String get feeUiAddFundsToContinue => 'Guthaben hinzufügen, um fortzufahren';

  @override
  String get feeUiPriceUnavailable => 'Preis nicht verfügbar';

  @override
  String get feeUiEstimateUnavailable => 'Schätzung nicht verfügbar';

  @override
  String get feeUiVariesByMarket => 'Variiert je nach Markt';

  @override
  String get feeUiAvailableAfterAccountSetup =>
      'Nach der Kontoeinrichtung verfügbar';

  @override
  String get feeUiChooseALargerAmount => 'Wähle einen höheren Betrag';

  @override
  String get feeUiShownInCashApp => 'Wird in Cash App angezeigt';

  @override
  String get feeUiInsufficientBalance => 'Unzureichendes Guthaben';

  @override
  String get feeUiUpdatingBalance => 'Guthaben wird aktualisiert';

  @override
  String get feeUiBalanceUnavailable => 'Guthaben nicht verfügbar';

  @override
  String get walletImportedConfirmation => 'Wallet importiert';

  @override
  String get errorCopyGeneric =>
      'Etwas ist schiefgelaufen. Bitte versuche es erneut.';

  @override
  String get errorCopyOffline =>
      'Du scheinst offline zu sein. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get errorCopyTimeout =>
      'Das hat zu lange gedauert. Bitte versuche es erneut.';

  @override
  String get errorCopyLocked =>
      'Entsperre zuerst Kute und versuche es dann erneut.';

  @override
  String get errorCopyBusy =>
      'Dein Wallet synchronisiert noch. Versuche es gleich noch einmal.';

  @override
  String get errorCopyInsufficientFunds =>
      'Nicht genug Guthaben für diesen Betrag und die Netzwerkgebühr.';

  @override
  String get errorCopyInvalidInput =>
      'Prüfe deine Eingabe und versuche es erneut.';

  @override
  String get sendAmountUnitTitle => 'Betrag in';

  @override
  String get sendAmountUnitSubtitle =>
      'Wähle die Einheit, in der du den Betrag eingeben willst.';

  @override
  String get sendUnitSats => 'Bitcoin, in sats';

  @override
  String get sendUnitBtc => 'Bitcoin';

  @override
  String get currencyNameUsd => 'US-Dollar';

  @override
  String get currencyNameEur => 'Euro';

  @override
  String get currencyNameBrl => 'Brasilianischer Real';

  @override
  String get currencyNameGbp => 'Britisches Pfund';

  @override
  String get currencyNameChf => 'Schweizer Franken';

  @override
  String get chartToolTrendLine => 'Trendlinie';

  @override
  String get chartToolLevel => 'Horizontale Linie';

  @override
  String get chartToolRay => 'Strahl';

  @override
  String get chartToolRectangle => 'Rechteck';

  @override
  String get chartToolFibonacci => 'Fibonacci-Retracement';

  @override
  String get chartToolText => 'Textnotiz';

  @override
  String get chartToolHorizontalRay => 'Horizontaler Strahl';

  @override
  String get chartToolVerticalLine => 'Vertikale Linie';

  @override
  String get chartToolExtendedLine => 'Verlängerte Linie';

  @override
  String get chartToolParallelChannel => 'Paralleler Kanal';

  @override
  String get chartToolLongPosition => 'Long-Position';

  @override
  String get chartToolShortPosition => 'Short-Position';

  @override
  String get chartToolPriceRange => 'Preisspanne';

  @override
  String get chartToolDateRange => 'Zeitspanne';

  @override
  String get chartToolDateAndPriceRange => 'Zeit- und Preisspanne';

  @override
  String get chartToolsButton => 'Werkzeuge';

  @override
  String get chartStyleTitle => 'Chart-Stil';

  @override
  String get hlAdvancedChart => 'Erweiterter Chart';

  @override
  String get optionAdvancedChartSub => 'Zeichnungen und Indikatoren';

  @override
  String get optionAboutMarketSub => 'Statistiken und Orderbuch';

  @override
  String get optionAddMarginSub => 'Weiter weg von der Liquidation';

  @override
  String get optionPositionDetailsSub => 'Größe, Einstieg und Funding';

  @override
  String optionEndsOn(String date) {
    return 'Endet am $date';
  }

  @override
  String optionEndedOn(String date) {
    return 'Beendet am $date';
  }

  @override
  String get optionHowItResolves => 'Wie entschieden wird';

  @override
  String get optionViewMarketSub => 'Chart und Quoten';

  @override
  String get optionPredictionDetailsSub => 'Anteile und bezahlter Preis';

  @override
  String get optionProtectSellSub => 'Zu deinem Preis verkaufen';

  @override
  String get chartStyleCandles => 'Kerzen';

  @override
  String get chartStyleHollow => 'Hohle Kerzen';

  @override
  String get chartStyleBars => 'Balken';

  @override
  String get chartStyleHeikinAshi => 'Heikin Ashi';

  @override
  String get chartStyleLine => 'Linie';

  @override
  String get chartStyleArea => 'Fläche';

  @override
  String get chartStyleBaseline => 'Basislinie';

  @override
  String get chartToolGroupLines => 'Linien';

  @override
  String get chartToolGroupShapes => 'Formen';

  @override
  String get chartToolGroupPositions => 'Positionen';

  @override
  String get chartToolGroupMeasure => 'Messen';

  @override
  String get chartToolGroupNotes => 'Notizen';

  @override
  String chartHintTapToPlace(String tool) {
    return 'Tippe auf den Chart zum Platzieren: $tool';
  }

  @override
  String chartHintDragToPlace(String tool) {
    return 'Ziehe auf dem Chart zum Zeichnen: $tool';
  }

  @override
  String get chartHintAdjust =>
      'Ziehe einen Griff zum Anpassen, ziehe die Linie zum Verschieben.';

  @override
  String get chartHintPickTool =>
      'Wähle ein Werkzeug oder tippe auf eine Zeichnung, um sie zu bearbeiten.';

  @override
  String get chartMoveOrderTitle => 'Auftrag verschieben';

  @override
  String get chartMoveOrderCta => 'Auftrag verschieben';

  @override
  String chartOrderMoved(String price) {
    return 'Auftrag auf $price verschoben';
  }

  @override
  String get chartOrderMoveFailed =>
      'Der Auftrag konnte nicht verschoben werden. Er ist noch an der alten Stelle.';

  @override
  String get chartUndo => 'Rückgängig';

  @override
  String get chartRedo => 'Wiederholen';

  @override
  String get chartDelete => 'Zeichnung löschen';

  @override
  String get chartMagnet => 'An Kerzenpreisen ausrichten';

  @override
  String get chartNoteHint => 'Notiz zu diesem Chart hinzufügen';

  @override
  String get chartEditNote => 'Notiz bearbeiten';

  @override
  String get chartNeutralColor => 'Neutrale Farbe';

  @override
  String get chartUpColor => 'Grün';

  @override
  String get chartDownColor => 'Rot';

  @override
  String get chartHighlightColor => 'Bernstein';

  @override
  String get chartVolume => 'Volumen';

  @override
  String get chartLogScale => 'Log-Skala';

  @override
  String get chartVwapWindow => 'VWAP über die angezeigten Kerzen';

  @override
  String get chartIndicators => 'Indikatoren';

  @override
  String get chartInterval => 'Intervall';

  @override
  String get chartIntervalMinute => '1 Minute';

  @override
  String get chartIntervalMinuteHint => 'Jede Bewegung';

  @override
  String get chartIntervalFiveMinutes => '5 Minuten';

  @override
  String get chartIntervalFiveMinutesHint => 'Den Tag verfolgen';

  @override
  String get chartIntervalFifteenMinutes => '15 Minuten';

  @override
  String get chartIntervalFifteenMinutesHint => 'Der letzte Tag';

  @override
  String get chartIntervalHour => '1 Stunde';

  @override
  String get chartIntervalHourHint => 'Die letzten Tage';

  @override
  String get chartIntervalFourHours => '4 Stunden';

  @override
  String get chartIntervalFourHoursHint => 'Die letzten Wochen';

  @override
  String get chartIntervalDay => '1 Tag';

  @override
  String get chartIntervalDayHint => 'Die letzten Monate';

  @override
  String get chartIntervalWeek => '1 Woche';

  @override
  String get chartIntervalWeekHint => 'Langfristig';

  @override
  String get chartSelectTool => 'Zeichnungen auswählen und bearbeiten';

  @override
  String get chartStopDrawing => 'Zeichnen beenden';

  @override
  String get chartRemoveAllTitle => 'Alle Zeichnungen entfernen';

  @override
  String get chartRemoveAllBody =>
      'Alle Zeichnungen auf diesem Chart werden entfernt. Solange der Chart offen bleibt, holt Rückgängig sie zurück.';

  @override
  String get chartRemoveAllCta => 'Alle entfernen';

  @override
  String get portfolioPerformanceUnavailable => 'Performance nicht verfügbar';

  @override
  String get portfolioStatRealized => 'Realisierte Gewinne';

  @override
  String get portfolioStatAmountPredicted => 'Betrag in Prognosen';

  @override
  String get portfolioStatCount => 'Prognosen';

  @override
  String portfolioPredictionEntry(String shares, String price) {
    return '$shares Anteile zu $price';
  }

  @override
  String get ledgerBetReviewTitle => 'Prognose prüfen';

  @override
  String get ledgerBetMaxSpend => 'Maximaler Betrag';

  @override
  String get ledgerBetMinShares => 'Mindestanteile vor Gebühren';

  @override
  String get ledgerBetWorstPrice => 'Maximaler Preis';

  @override
  String get ledgerBetVerifyCash =>
      'Verbinde deinen Ledger, um dein Prognosen-Guthaben und offene Aufträge zu prüfen.';

  @override
  String get ledgerBetCashUnavailable =>
      'Dein Prognosen-Guthaben und offene Aufträge konnten nicht geprüft werden. Versuche es erneut.';

  @override
  String get ledgerBetInsufficientCash =>
      'Diese Prognose übersteigt dein verfügbares Cash. Zahle ein oder mach angekommenes Geld zuerst verfügbar.';

  @override
  String get ledgerBetPending =>
      'Eine frühere Prognose wird noch bestätigt. Prüfe ihren Status, bevor du eine weitere platzierst.';

  @override
  String get ledgerBetSubmitted => 'Prognose übermittelt';

  @override
  String get ledgerBetDetailsChanged =>
      'Die Markt- oder Kontodetails haben sich geändert. Prüfe die Prognose erneut.';

  @override
  String get ledgerBetUnavailable =>
      'Dieses Ledger-Konto kann noch keine Prognosen platzieren.';

  @override
  String get ledgerBetCheckStatus => 'Prognosestatus prüfen';

  @override
  String get chartPriceDelayed => 'Preis verzögert';

  @override
  String get chartMaxLeverage => 'Maximaler Hebel';

  @override
  String get chartInstrument => 'Instrument';

  @override
  String get chartYourInvestment => 'Deine Investition';

  @override
  String get chartBoughtAt => 'Gekauft zu';

  @override
  String get chartSoldAt => 'Verkauft zu';

  @override
  String get chartManage => 'Verwalten';

  @override
  String get chartPositionSize => 'Positionsgröße';

  @override
  String get chartLeverage => 'Hebel';

  @override
  String get chartLiquidationPrice => 'Liquidationspreis';

  @override
  String get chartYouHold => 'Du hältst';

  @override
  String polyPosIfReaches(String side) {
    return 'Steht $side bei';
  }

  @override
  String get polyPosWorthNow => 'Wert jetzt';

  @override
  String get polyPosWorthThen => 'Wert dann';

  @override
  String get polyPosNow => 'Jetzt';

  @override
  String polyPosIfWins(String side) {
    return 'Wenn $side gewinnt';
  }

  @override
  String polyPosSetSellAt(String percent) {
    return 'Verkauf bei $percent % setzen';
  }

  @override
  String polyPosSinceBoughtAt(String price) {
    return 'seit dem Kauf zu $price';
  }

  @override
  String get polyPosDragHint => 'Zieh die Nadel, um zu sehen, was es wert wäre';

  @override
  String polyPosChangeSince(String percent, String price) {
    return '$percent seit $price';
  }

  @override
  String polyPosYourAvg(String price) {
    return 'Dein Ø $price';
  }

  @override
  String get chartNoData => 'Keine Chartdaten';

  @override
  String get ledgerBetPrepared =>
      'Ausgaben aktiviert. Prüfe deine Prognose, um fortzufahren.';

  @override
  String get moveAddPredictions => 'Zu Prognosen hinzufügen';

  @override
  String get moveAddInvesting => 'Zu Investieren hinzufügen';

  @override
  String get moveWithdrawPredictions => 'Aus Prognosen auszahlen';

  @override
  String get moveWithdrawInvesting => 'Aus Investieren auszahlen';

  @override
  String get moveBuyBitcoin => 'Bitcoin kaufen';

  @override
  String get dollarDeposit => 'Einzahlung in Dollar';

  @override
  String get dollarWithdrawal => 'Dollar-Auszahlung';

  @override
  String get moveSellBitcoin => 'Bitcoin verkaufen';

  @override
  String get moveTransfer => 'Geld verschieben';

  @override
  String get moveVerb => 'Verschieben';

  @override
  String get moveToBitcoin => 'Zu Bitcoin verschieben';

  @override
  String get moveAdd => 'Hinzufügen';

  @override
  String get moveWithdraw => 'Auszahlen';

  @override
  String get moveBuy => 'Kaufen';

  @override
  String get moveSell => 'Verkaufen';

  @override
  String get moveFailure =>
      'Die Verschiebung konnte nicht abgeschlossen werden. Prüfe ihren Status, bevor du es erneut versuchst.';

  @override
  String get moveInvestingBalance => 'Dein Investieren-Guthaben';

  @override
  String moveAmountArrived(String amount) {
    return '$amount ist in deinem Ausgabenkonto angekommen';
  }

  @override
  String moveAmountSentWallet(String amount, String name) {
    return '$amount an $name gesendet. Warte auf Bestätigung.';
  }

  @override
  String recoveryCandidateBalance(String amount, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Transaktionen',
      one: '1 Transaktion',
    );
    return '$amount · $_temp0';
  }

  @override
  String get ledgerBetEnableSpending => 'Ausgaben für Prognosen erlauben';

  @override
  String get ledgerSummaryContracts => 'Freigegebene Contracts';

  @override
  String get ledgerPmEnableShareTrading => 'Verkaufen und Einlösen erlauben';

  @override
  String get feeBitcoinNetwork => 'Bitcoin-Netzwerk';

  @override
  String get feeLightningNetwork => 'Lightning-Zahlung';

  @override
  String get feePredictions => 'Prognosen-Handel';

  @override
  String get feeConversion => 'Währungsumrechnung';

  @override
  String get feeApp => 'App-Gebühr';

  @override
  String get feeNoHistory => 'Keine Gebühren in diesem Zeitraum';

  @override
  String get feeTotalPaid => 'Gebühren gesamt';

  @override
  String feeShareOfTotal(String share) {
    return '$share % der Gesamtsumme';
  }

  @override
  String feeTransactionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Transaktionen',
      one: '1 Transaktion',
    );
    return '$_temp0';
  }

  @override
  String chartLastMinutes(int count) {
    return 'Letzte $count Minuten';
  }

  @override
  String get investingMinimumOrderUnknown => 'Unter der Mindestauftragsgröße.';

  @override
  String investingMinimumOrder(String amount) {
    return 'Das Minimum ist $amount.';
  }

  @override
  String investingMinimumScaleOrder(String amount) {
    return 'Jeder Auftrag muss mindestens $amount betragen.';
  }

  @override
  String investingFundingFromBalance(String amount) {
    return '$amount wird von deinem Investieren-Guthaben abgezogen.';
  }

  @override
  String get investingThinMarket =>
      'Dieser Markt ist gerade dünn. Du bekommst eventuell einen schlechteren Preis als angezeigt.';

  @override
  String get investingFeeApprovalFailed =>
      'Die Gebührenfreigabe wurde nicht abgeschlossen. Bitte versuche es erneut.';

  @override
  String get investingFeeSettingsUnavailable =>
      'Die Gebühreneinstellungen für Investieren konnten nicht geprüft werden. Versuche es erneut.';

  @override
  String get investingViewOrders => 'Aufträge ansehen';

  @override
  String get investingViewPositions => 'Positionen ansehen';

  @override
  String get investingBought => 'Gekauft';

  @override
  String get investingSold => 'Verkauft';

  @override
  String get investingBalanceUpdating =>
      'Dein Guthaben wird gleich aktualisiert.';

  @override
  String get investingNoFillConfirmed => 'Keine Ausführung bestätigt';

  @override
  String get investingPartiallyClosed => 'Teilweise geschlossen';

  @override
  String get investingPositionClosed => 'Position geschlossen';

  @override
  String get investingAmountClosed => 'Geschlossener Betrag';

  @override
  String get investingExitPrice => 'Ausstiegspreis';

  @override
  String get investingProfitBeforeCosts =>
      'Gewinn / Verlust (vor Gebühren und Funding)';

  @override
  String get investingStillOpen => 'Noch offen';

  @override
  String get investingOrderAccepted => 'Auftrag platziert';

  @override
  String get investingCloseOrderAccepted => 'Schließauftrag platziert';

  @override
  String get investingOrderPendingFill =>
      'Dein Auftrag wurde angenommen. Er kann nach und nach ausgeführt werden. Du kannst ihn in Investieren prüfen oder stornieren.';

  @override
  String get investingCurrentPrice => 'Aktueller Preis';

  @override
  String get investingInsufficientBalance =>
      'Nicht genug Guthaben für diesen Auftrag.';

  @override
  String get investingTradeRejected =>
      'Die Börse hat diese Anfrage abgelehnt. Prüfe deine Aufträge, bevor du es erneut versuchst.';

  @override
  String get investingSubmissionUnknown =>
      'Die Börse hat das Ergebnis nicht bestätigt. Prüfe deine Aufträge und dein Guthaben, bevor du es erneut versuchst.';

  @override
  String get betConfirmingWithVenue => 'Wird mit Polymarket bestätigt…';

  @override
  String get investingConfirmingWithExchange => 'Wird mit der Börse bestätigt…';

  @override
  String get investingOrderNotPlaced =>
      'Dieser Auftrag wurde nicht ausgeführt. Es wurde nichts platziert.';

  @override
  String get investingApprovalExpired =>
      'Die Freigabe ist abgelaufen. Prüfe den Auftrag und gib ihn erneut frei.';

  @override
  String investingLeverageCapped(int max) {
    return 'Kute begrenzt den Hebel in deiner Region auf ${max}x.';
  }

  @override
  String get investingMarginMode => 'Margin-Modus';

  @override
  String get investingCrossMargin => 'Gemeinsames Guthaben';

  @override
  String get investingIsolatedMargin => 'Separates Guthaben';

  @override
  String get investingReturnOnInvestment => 'Rendite';

  @override
  String get investingCollateral => 'Sicherheit';

  @override
  String get investingFundingPaid => 'Funding gezahlt';

  @override
  String get investingFundingReceived => 'Funding erhalten';

  @override
  String get investingDepositsUnavailable =>
      'Einzahlungen für Investieren sind vorübergehend nicht verfügbar';

  @override
  String get investingWithdrawalsUnavailable =>
      'Auszahlungen aus Investieren sind vorübergehend nicht verfügbar';

  @override
  String get betReceiptCost => 'Kosten';

  @override
  String get betReceiptPayout => 'Auszahlung bei Gewinn';

  @override
  String get betReceiptUpdating =>
      'Die endgültigen Beträge werden aktualisiert.';

  @override
  String get betViewPrediction => 'Prognose ansehen';

  @override
  String get betSaleProceeds => 'Erlös vor Gebühren';

  @override
  String get betSaleReturn => 'Geschätzter Gewinn / Verlust vor Gebühren';

  @override
  String get betAddFundsToPredict => 'Guthaben für Prognosen hinzufügen';

  @override
  String get betMarketNotReady =>
      'Dieser Markt ist noch nicht offen. Versuche es gleich noch einmal.';

  @override
  String get betSaleNoBuyers =>
      'Gerade kauft niemand dieses Ergebnis. Du kannst warten oder deine Anteile behalten.';

  @override
  String get betSaleTooThin =>
      'Zu diesem Preis gibt es nicht genug Käufer. Versuche einen kleineren Betrag oder warte.';

  @override
  String get betSaleBalanceChanged =>
      'Deine verfügbaren Anteile haben sich geändert. Aktualisiere deine Position und prüfe erneut.';

  @override
  String get betMarketEndedReview =>
      'Dieser Markt ist beendet. Aktualisiere deine Position, um die verfügbaren Aktionen zu sehen.';

  @override
  String get betApprovalRefresh =>
      'Deine Freigabe konnte nicht geprüft werden. Prüfe die Aktion erneut.';

  @override
  String get betActionNotCompleted =>
      'Diese Aktion wurde nicht abgeschlossen. Prüfe dein Guthaben und deine Aktivität, bevor du es erneut versuchst.';

  @override
  String get investingPerps => 'Perps';

  @override
  String get investingCrypto => 'Krypto';

  @override
  String get investingSpot => 'Spot';

  @override
  String get investingStocks => 'Aktien';

  @override
  String get investingCommodities => 'Rohstoffe';

  @override
  String get investingIndices => 'Indizes';

  @override
  String get investingPrelaunch => 'Pre-Launch';

  @override
  String get investingHip3 => 'HIP-3';

  @override
  String get investingKindOwn => 'Spot';

  @override
  String get investingLowLiquidity => 'Geringe Liquidität';

  @override
  String get investingStats => 'Statistiken';

  @override
  String investingAboutMarket(String name) {
    return 'Über $name';
  }

  @override
  String get investingKindLeveraged => 'Perp';

  @override
  String investingSlipHoldingCost(String amount) {
    return 'Das Halten kostet beim aktuellen Satz etwa $amount pro Tag.';
  }

  @override
  String investingSlipHoldingPaid(String amount) {
    return 'Beim aktuellen Satz erhält diese Position etwa $amount pro Tag. Das kann sich in Kosten umkehren.';
  }

  @override
  String get investingCancelled => 'Auftrag storniert';

  @override
  String get investingAllCancelled => 'Aufträge storniert';

  @override
  String get investingRecurringStopped => 'Auftrag gestoppt';

  @override
  String get investingCancelUnconfirmed =>
      'Die Stornierung ist nicht bestätigt. Prüfe deine offenen Aufträge, bevor du es erneut versuchst.';

  @override
  String get investingOrderType => 'Auftragsart';

  @override
  String get investingReference => 'Auftragsreferenz';

  @override
  String get investingCloseRemainderNote =>
      'Dein Guthaben wird gleich aktualisiert. Prüfe die offenen Aufträge auf einen verbleibenden Schließauftrag.';

  @override
  String get betSalePending => 'Verkaufsstatus ausstehend';

  @override
  String get betSalePendingDetail =>
      'Noch keine Ausführung bestätigt. Prüfe deine Positionen und offenen Aufträge, bevor du es erneut versuchst.';

  @override
  String get betClaimUpdating =>
      'Abholung bestätigt. Der gutgeschriebene Betrag wird aktualisiert.';

  @override
  String get betClaimAdded => 'Zu deinem Prognosen-Guthaben hinzugefügt.';

  @override
  String get investingCancellationIncomplete =>
      'Einige Aufträge konnten nicht zugeordnet werden. Es wurde nichts storniert. Aktualisiere deine Aufträge und versuche es erneut.';

  @override
  String get investingOrderCount => 'Aufträge';

  @override
  String get investingCancellationDetails =>
      'Bereits ausgeführte Beträge bleiben in deinem Konto.';

  @override
  String get betPreviousOrderChecked =>
      'Vorheriger Auftrag geprüft. Prüfe deine Aufträge und dein Guthaben, bevor du fortfährst.';

  @override
  String get walletPortfolioAction => 'Portfolio';

  @override
  String get seeFullPortfolioAndActivity =>
      'Ganzes Portfolio und Aktivität anzeigen';

  @override
  String get walletActionsWalletChanged =>
      'Das Wallet hat sich geändert. Öffne das Aktionsmenü erneut, um fortzufahren.';

  @override
  String get ledgerBuilderReviewEach =>
      'Prüfe jede Prognose auf deinem Ledger. Eine Einrichtung oder eine unsichere Übermittlung pausiert das Portfolio.';

  @override
  String get ledgerBuilderCashUnknown =>
      'Verbinde deinen Ledger, um das verfügbare Guthaben zu prüfen.';

  @override
  String get builderRunPaused =>
      'Portfolio pausiert. Prüfe den Status oben, bevor du fortfährst.';

  @override
  String get builderRunReviewRemaining => 'Verbleibende Prognosen prüfen';

  @override
  String get builderRunSummary => 'Portfolio-Übermittlungen';

  @override
  String get builderOrderStatusPending =>
      'Auftragsstatus ausstehend. Prüfe den Status, bevor du fortfährst.';

  @override
  String get investingTwapPending =>
      'Dein vorheriger zeitgesteuerter Auftrag läuft eventuell schon. Neue zeitgesteuerte Aufträge sind gesperrt, bis sein Status bekannt ist. Prüfe dein Hyperliquid-Konto, bevor du fortfährst.';

  @override
  String get investingTwapPreviouslyAccepted =>
      'Der vorherige zeitgesteuerte Auftrag wurde angenommen. Es wurde kein neuer Auftrag gesendet. Prüfe dein Konto, bevor du einen weiteren platzierst.';

  @override
  String get investingTwapPreviouslyRejected =>
      'Der vorherige zeitgesteuerte Auftrag wurde nicht angenommen. Es wurde kein neuer Auftrag gesendet. Prüfe den Auftrag, bevor du es erneut versuchst.';

  @override
  String get investingTwapPreviouslyExpired =>
      'Das Zeitfenster des vorherigen zeitgesteuerten Auftrags ist abgelaufen und sein Ergebnis wurde nie bestätigt. Es wurde kein neuer Auftrag gesendet. Prüfe dein Hyperliquid-Konto auf Ausführungen, bevor du einen weiteren platzierst.';

  @override
  String get investingTotal => 'Investieren gesamt';

  @override
  String get predictionsTotal => 'Prognosen gesamt';

  @override
  String investingInOpenOrders(String amount) {
    return '$amount in offenen Aufträgen';
  }

  @override
  String get portfolioTabOpen => 'Offen';

  @override
  String get portfolioTabOrders => 'Aufträge';

  @override
  String get portfolioTabStatistics => 'Statistiken';

  @override
  String get portfolioBalanceDollars => 'Dollar';

  @override
  String get portfolioRebalance => 'Ausgleichen';

  @override
  String get portfolioRebalanceMoving => 'Wird zu USDB verschoben…';

  @override
  String get portfolioRebalanceMovingMinutes =>
      'Wird zu USDB verschoben… dauert ein paar Minuten';

  @override
  String get portfolioRebalanceHeldOrders => 'Durch offene Orders gebunden';

  @override
  String get portfolioRebalanceHeldMargin =>
      'Als Margin für offene Positionen behalten';

  @override
  String get portfolioRebalanceBelowMinimum =>
      'Unter dem Mindestbetrag zum Verschieben';

  @override
  String get portfolioRebalanceNotNow =>
      'Gerade nicht möglich. Tippe auf Ausgleichen, um es erneut zu versuchen.';

  @override
  String get sendMoreThanAvailable => 'Das ist mehr, als du verfügbar hast.';

  @override
  String get receiveRequestAmount => 'Betrag anfordern';

  @override
  String get sendRecentRecipients => 'Zuletzt';

  @override
  String get sendClipboardAddressFound =>
      'Adresse in der Zwischenablage gefunden. Verwenden?';

  @override
  String get useIt => 'Verwenden';

  @override
  String get sendFailedTitle => 'Zahlung nicht gesendet';

  @override
  String get scannerCameraAccessOff =>
      'Der Kamerazugriff ist aus. Öffne die Einstellungen, um ihn zu erlauben.';

  @override
  String get openSettings => 'Einstellungen öffnen';

  @override
  String get sendChooseAccountFirst =>
      'Wähle vor dem Senden ein verfügbares Konto.';

  @override
  String get sendWaitForFee =>
      'Warte auf die Netzwerkgebühr und prüfe dann die Zahlung.';

  @override
  String get sendFeeEstimateFailed =>
      'Die Netzwerkgebühr konnte nicht geschätzt werden.';

  @override
  String get lightningInvoiceMemo => 'Zahlung an einen Kute-Nutzer';

  @override
  String get sendEstimatedNetworkFee => 'Geschätzte Netzwerkgebühr';

  @override
  String get searchInvestmentsHint => 'Investitionen suchen';

  @override
  String get searchPredictionsHint => 'Prognosen suchen';

  @override
  String get assetDollars => 'Dollar';

  @override
  String get moveSourceDollarsSubtitle => 'Mit deinem Dollar-Guthaben bezahlen';

  @override
  String hwSignKeepDeviceNearby(String device) {
    return 'Halte $device in der Nähe und entsperrt.';
  }

  @override
  String get hwSignUnlockJadeTitle => 'Entsperre dein Jade';

  @override
  String get hwSignUnlockJadeBody => 'Gib deine PIN auf dem Gerät ein.';

  @override
  String get hwSignReadyTitle => 'Bereit zum Senden';

  @override
  String get hwSignReadyBody =>
      'Dein Gerät hat signiert. Nichts verlässt dein Wallet, bevor du sendest.';

  @override
  String get hwSignSendingTitle => 'Deine Zahlung wird gesendet';

  @override
  String get hwSignSendingBody =>
      'Das dauert ein paar Sekunden. Lass die App geöffnet.';

  @override
  String get usdSendTitle => 'Dollar senden';

  @override
  String get usdSendPickCoin =>
      'Wähle, was der Empfänger erhält. Deine Dollar werden beim Senden umgewandelt.';

  @override
  String get usdSendAddressHint => 'Empfängeradresse einfügen';

  @override
  String usdSendAddressWrongNetwork(String network) {
    return 'Das ist keine $network-Adresse.';
  }

  @override
  String get usdSendRoutesUnavailable =>
      'Ziele werden noch geladen. Versuche es gleich noch einmal.';

  @override
  String get usdSendDestinationsUnavailable =>
      'Gerade sind keine Ziele verfügbar. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String usdSendMinimum(String amount) {
    return 'Der kleinste Betrag, den du senden kannst, ist $amount.';
  }

  @override
  String get usdSendNotEnough => 'So viele Dollar hast du nicht.';

  @override
  String get usdSendFailed =>
      'Senden fehlgeschlagen. Deine Dollar wurden nicht bewegt.';

  @override
  String get receiveOneOffTag => 'eine Zahlung';

  @override
  String receiveOneOffExpiresIn(String time) {
    return 'Läuft ab in $time';
  }

  @override
  String get receiveOneOffLateDepositRepriced =>
      'Späte Einzahlungen können einen anderen Preis erhalten.';

  @override
  String get quotedReceiveWrongCoinWarning =>
      'Falscher Coin oder falsches Netzwerk? Dein Geld kann verloren gehen.';

  @override
  String get receiveOneOffNewAddress => 'Neue Adresse erzeugen';

  @override
  String get usdFlowStepCoin => 'Coin wählen';

  @override
  String get usdSendAmountSubtitle => 'Wie viele Dollar sendest du?';

  @override
  String get usdReceiveTitle => 'Dollar empfangen';

  @override
  String get usdReceivePickCoin =>
      'Wähle, was an dich gesendet wird. Es landet in deinen Dollar.';

  @override
  String get usdReceiveRoutesUnavailable =>
      'Coins werden noch geladen. Versuche es gleich noch einmal.';

  @override
  String get usdReceiveCoinsUnavailable =>
      'Gerade sind keine Coins verfügbar. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get usdReceiveShareStep => 'Teile das';

  @override
  String usdReceiveShareSubtitle(String asset, String network) {
    return 'Sende nur $asset auf $network an diese Adresse.';
  }

  @override
  String get usdReceiveCreating => 'Deine Adresse wird eingerichtet.';

  @override
  String get receiveAlsoAccepts => 'Akzeptiert auch';

  @override
  String receiveAlsoAcceptsMore(int count) {
    return '+$count';
  }

  @override
  String get receiveCoinsLoading =>
      'Coins werden noch geladen. Versuche es gleich noch einmal.';

  @override
  String get receiveAlsoAcceptsSubtitle =>
      'Wähle, was an dich gesendet wird. Es kommt als Bitcoin an.';

  @override
  String get receivePickNetwork => 'Welches Netzwerk?';

  @override
  String get betAdvancedSale => 'Erweiterter Verkauf';

  @override
  String get betSaleStatusChecked => 'Verkaufsstatus geprüft';

  @override
  String get betSaleStatusCheckedDetail =>
      'Prüfe deine Positionen und offenen Aufträge, um zu sehen, was aus dem Verkauf geworden ist.';

  @override
  String get betSoldConfirming => 'Verkauft · wird bestätigt';

  @override
  String get betSaleNotMatched =>
      'Zu deinem Preis gab es keine Käufer mehr, daher wurde nichts verkauft. Deine Anteile sind sicher.';

  @override
  String get betSaleFailedOnChain =>
      'Der Verkauf wurde zugeordnet, ging aber im Netzwerk nicht durch. Deine Anteile gehören weiterhin dir.';

  @override
  String betLimitSellPartial(
      String sold, String total, String price, String remaining) {
    return '$sold von $total Anteilen zu $price verkauft. $remaining Anteile stehen weiter zu deinem Preis zum Verkauf.';
  }

  @override
  String get betSaleSettlingNote =>
      'Wird im Netzwerk abgewickelt. Dein Guthaben aktualisiert sich gleich.';

  @override
  String get betPlacingPrediction => 'Prognose wird platziert…';

  @override
  String get betMatchedConfirming => 'Zugeordnet · wird bestätigt';

  @override
  String get betSettingUpWallet => 'Deine Prognosen-Wallet wird eingerichtet…';

  @override
  String get betSetupSlow =>
      'Dein Prognosen-Konto wird noch eingerichtet. Das kann eine Minute dauern. Versuche es gleich noch einmal.';

  @override
  String get betSetupFailed =>
      'Dein Prognosen-Konto konnte nicht fertig eingerichtet werden. Dein Geld ist sicher. Versuche es noch einmal.';

  @override
  String get betVenueBalanceRefused =>
      'Nicht genug Guthaben oder Freigabe für diesen Markt. Dein Geld ist sicher. Versuche einen kleineren Betrag.';

  @override
  String get betVenueSettling =>
      'Polymarket rechnet noch einen früheren Handel auf deinem Guthaben ab. Dein Geld ist sicher. Versuche es gleich noch einmal.';

  @override
  String get betDepositStillConverting =>
      'Deine Einzahlung wird noch einsatzbereit gemacht. Versuche es gleich noch einmal.';

  @override
  String get betPreviousStillPlacing =>
      'Deine letzte Prognose wird noch platziert. Prüfe ihren Status gleich.';

  @override
  String get betApprovingSpend => 'Wird freigegeben…';

  @override
  String betBuyPartialMarket(String bought, String total, String price) {
    return '$bought von $total Anteilen zu $price gekauft. Zu deinem Preis gab es keine weiteren Verkäufer, daher wurde der Rest nicht gekauft.';
  }

  @override
  String betSellPartialMarket(String sold, String total, String price) {
    return '$sold von $total Anteilen zu $price verkauft. Zu deinem Preis gab es keine weiteren Käufer, daher wurde der Rest nicht verkauft.';
  }

  @override
  String betBuyPartialLimit(String bought, String total, String price) {
    return '$bought von $total Anteilen zu $price gekauft. Der Rest wartet zu deinem Preis in Offene Aufträge.';
  }

  @override
  String get betBuyNotMatched =>
      'Zu deinem Preis gab es keine Verkäufer mehr, daher wurde nichts gekauft. Dein Geld wurde nicht ausgegeben.';

  @override
  String get betBuyFailedOnChain =>
      'Die Prognose wurde zugeordnet, ging aber im Netzwerk nicht durch. Dein Geld wurde nicht ausgegeben.';

  @override
  String get sendAlsoSendsTo => 'Sendet auch an';

  @override
  String get ledgerSellOrderType => 'Auftragsart';

  @override
  String get ledgerSellAdvancedFixedNote =>
      'Diese Bedingungen sind fest. Dein Ledger prüft und signiert genau diesen Auftrag.';

  @override
  String get betSharesToSell => 'Zu verkaufende Anteile';

  @override
  String get betPricePerShare => 'Preis pro Anteil';

  @override
  String get betOrderDuration => 'Laufzeit';

  @override
  String get betUntilCanceled => 'Bis zur Stornierung';

  @override
  String get advancedFillsNow => 'Sofort ausgeführt';

  @override
  String get advancedRests => 'Wartet im Orderbuch';

  @override
  String get betLimitOrderFilled => 'Limit-Order ausgeführt';

  @override
  String betLimitBoughtShares(String shares, String outcome, String price) {
    return '$shares Anteile $outcome zu $price gekauft';
  }

  @override
  String betLimitPriceSteps(String step) {
    return 'Wähle einen Preis in Schritten von $step.';
  }

  @override
  String betLimitPriceRange(String low, String high) {
    return 'Wähle einen Preis von $low bis $high.';
  }

  @override
  String betLimitMinimumShares(String count) {
    return 'Die kleinste Order hier sind $count Anteile.';
  }

  @override
  String betSharesInOpenOrders(String count) {
    return '$count Anteile in offenen Orders';
  }

  @override
  String betSellFreeShares(String count) {
    return 'Nur $count Anteile sind frei verkaufbar. Der Rest liegt in deinen offenen Orders.';
  }

  @override
  String get ordersCancelAllTitle => 'Alle Orders stornieren?';

  @override
  String ordersCancelAllBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Damit werden $count offene Orders entfernt:',
      one: 'Damit wird 1 offene Order entfernt:',
    );
    return '$_temp0';
  }

  @override
  String get ordersKeep => 'Orders behalten';

  @override
  String get betOrderTypeRow => 'Ordertyp';

  @override
  String get betReservedRow => 'Reserviert';

  @override
  String get betProceedsToPredictions => 'An Prognosen';

  @override
  String get betYourPosition => 'Deine Position';

  @override
  String get betAdvancedSaleSellingAll =>
      'Deine gesamte Position wird verkauft';

  @override
  String get moveWithdrawDestinationHint =>
      'Wähle, was in deinem Ausgabenkonto ankommt.';

  @override
  String get moveDestDollarsSubtitle => 'Auf dein Dollar-Guthaben';

  @override
  String get moveConversionOngoing => 'Umwandlung läuft';

  @override
  String get quotedReceiveExpired =>
      'Diese Adresse ist abgelaufen. Sende keine weitere Zahlung. Prüfe die Aktivität, falls du bereits bezahlt hast.';

  @override
  String quotedReceiveExpectedOutput(String amount) {
    return 'Erwarteter Eingang: $amount';
  }

  @override
  String get quotedReceiveWalletChanged =>
      'Dein Konto hat sich geändert. Schließe dies und beginne neu.';

  @override
  String get onetimeRefundAddressTitle => 'Rücksendeadresse';

  @override
  String get optionalLabel => 'Optional';

  @override
  String get quotedReceiveReturnsTo => 'Zurück an';

  @override
  String activityReturnedTo(String address, String network) {
    return 'Zurückgesendet an $address auf $network';
  }

  @override
  String stepUpReasonWithdrawWithSourceFee(
      String amount, String fee, String total) {
    return 'Auszahlung von $amount bestätigen, mit bis zu $fee Netzwerkgebühr. Maximale Belastung: $total.';
  }

  @override
  String get errorCopyActivationFeeUnavailable =>
      'Die Netzwerk-Aktivierungsgebühr konnte nicht geprüft werden. Versuche es erneut.';

  @override
  String get errorCopyActivationFeeChanged =>
      'Die Netzwerk-Aktivierungsgebühr hat sich geändert. Prüfe diese Auszahlung erneut.';

  @override
  String get errorCopyActivationFeeBalanceRequired =>
      'Lass 1 USDC für die Netzwerk-Aktivierungsgebühr verfügbar und versuche es dann erneut.';

  @override
  String get salProgressPreparing => 'Deine Antwort wird vorbereitet…';

  @override
  String get salProgressReading => 'Deine Frage wird gelesen…';

  @override
  String get salProgressConnecting => 'Details werden verknüpft…';

  @override
  String get salProgressWriting => 'Wird in Worte gefasst…';

  @override
  String get salProgressChecking => 'Details werden geprüft…';

  @override
  String get receiveOwnRefundAddress =>
      'Verwende für Rückerstattungen eine eigene Wallet-Adresse, die kein Memo oder Tag braucht.';

  @override
  String get standingDepositsRefund => 'Rückerstattung anfordern';

  @override
  String get standingDepositsRefundRequested =>
      'Rückerstattung angefordert. Sie wurde noch nicht gesendet.';

  @override
  String get standingDepositsRefundNote =>
      'Sende diese Einzahlung an eine Adresse zurück, die du im Quellnetzwerk kontrollierst. Es können Netzwerkgebühren anfallen.';

  @override
  String get standingDepositsOperatorRefund =>
      'Für die Rückgabe dieser Einzahlung ist Unterstützung durch den Anbieter nötig.';

  @override
  String get standingDepositsUnknownRefund =>
      'Der Rückerstattungsstatus wird geprüft. Sende keine weitere Anfrage.';

  @override
  String get activityNeedsReturn => 'Rückgabe nötig';

  @override
  String get activityReturnRequested => 'Rückgabe angefordert';

  @override
  String get betOrderAcceptedPendingFill =>
      'Auftrag angenommen. Prüfe deine Positionen und offenen Aufträge auf die Ausführung.';

  @override
  String get betAccountUnavailable =>
      'Dein Prognosen-Konto konnte nicht geprüft werden. Aktualisiere Prognosen und versuche es erneut.';

  @override
  String get betConnectionUnavailable =>
      'Polymarket ist nicht erreichbar. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get betConnectionSlowNotSent =>
      'Deine Verbindung ist langsam und dieser Auftrag ist nicht durchgegangen.';

  @override
  String get betFeesUnavailable =>
      'Die Handelsgebühren konnten nicht geprüft werden. Aktualisiere die Schätzung und versuche es erneut.';

  @override
  String get betMarketUnavailable =>
      'Dieser Markt kann diesen Auftrag gerade nicht annehmen. Aktualisiere den Markt und versuche es erneut.';

  @override
  String get betOrderFormatRejected =>
      'Polymarket hat das Auftragsformat abgelehnt. Es wurde kein Auftrag platziert.';

  @override
  String get betBuyLiquidityUnavailable =>
      'Zu diesem Preis sind nicht genug Anteile verfügbar. Versuche einen kleineren Betrag oder warte.';

  @override
  String get betSideMismatchStopped =>
      'Die Order passte nicht zu der gewählten Seite, daher wurde nichts platziert. Prüfe deine Auswahl und versuche es erneut.';

  @override
  String betBuyFillsUpTo(String amount) {
    return 'Zu diesem Preis lassen sich gerade bis zu $amount ausführen. Es wurde nichts gekauft. Versuche diesen Betrag oder weniger.';
  }

  @override
  String betBuyPriceMoved(String price, String limit) {
    return 'Der Preis ist auf $price gestiegen, über dein Limit von $limit, daher wurde nichts gekauft. Versuche es zum neuen Preis erneut.';
  }

  @override
  String betSlipMaxAt(String price) {
    return 'Bis $price pro Anteil';
  }

  @override
  String betRetryAtPrice(String price) {
    return 'Erneut zu $price';
  }

  @override
  String betSellPriceMoved(String price, String limit) {
    return 'Der Preis ist auf $price gefallen, unter dein Limit von $limit, daher wurde nichts verkauft. Versuche es zum neuen Preis erneut.';
  }

  @override
  String get walletsInvestingAndPredictions => 'Investieren und Prognosen';

  @override
  String get walletsEvmKey => 'Schlüssel für Investieren & Prognosen';

  @override
  String get walletsInvestingAccount => 'Investieren-Konto';

  @override
  String get walletsInvestingAccountNote =>
      'Dein Geld für Investieren auf Hyperliquid liegt an dieser Adresse. Es ist die Adresse deines Schlüssels für Investieren & Prognosen. Sicher zu teilen. Sie gibt keinen Zugriff auf dein Geld.';

  @override
  String get walletsPredictionsWallet => 'Prognosen-Wallet';

  @override
  String get walletsPredictionsWalletNote =>
      'Dein Geld für Prognosen liegt in diesem Smart Wallet auf Polymarket, gesteuert von deinem Schlüssel für Investieren & Prognosen. Sicher zu teilen. Es gibt keinen Zugriff auf dein Geld.';

  @override
  String get walletsEvmNotSetUp => 'Noch nicht eingerichtet';

  @override
  String get walletsEvmFormatStandard => 'Standardformat';

  @override
  String get walletsEvmFormatLegacy => 'Älteres Format';

  @override
  String get walletsPrivateKey => 'Privater Schlüssel';

  @override
  String get walletsPrivateKeyWarning =>
      'Wer diesen Schlüssel hat, kontrolliert dein Geld in Investieren und Prognosen. Teile ihn niemals.';

  @override
  String get walletsShowPrivateKey => 'Schlüssel anzeigen';

  @override
  String get walletsPrivateKeyCopied =>
      'Schlüssel kopiert. Die Zwischenablage wird in 60 Sekunden geleert.';

  @override
  String get walletsPrivateKeyUnavailable =>
      'Dieser Schlüssel konnte nicht gelesen werden. Versuche es erneut.';

  @override
  String get settingsNotifications => 'Mitteilungen';

  @override
  String get settingsNotificationsOn => 'An';

  @override
  String get settingsNotificationsOffTapToTurnOn =>
      'Aus · Tippe zum Aktivieren';

  @override
  String get settingsNotificationsOffOpenSystemSettings =>
      'Aus · In den Geräteeinstellungen aktivieren';

  @override
  String get settingsNotificationsSystemSettingsHint =>
      'Aktiviere Mitteilungen für Kute in der Einstellungen-App deines Geräts.';

  @override
  String get buyUnavailableTitle => 'Kauf nicht verfügbar';

  @override
  String get buyUnavailableBody => 'Gerade sind keine Kaufanbieter verfügbar.';

  @override
  String get capabilityComingSoon => 'Demnächst.';

  @override
  String get capabilityRegionRestricted =>
      'Diese Funktion ist in der Region eingeschränkt, in der sich deine Internetverbindung zu befinden scheint. Wenn du nicht dort bist, prüfe deine VPN-Einstellungen.';

  @override
  String get capabilityUpdateRequired =>
      'Aktualisiere Kute auf die neueste Version, um diese Funktion zu nutzen.';

  @override
  String get capabilityDeviceRestricted =>
      'Diese Funktion ist auf diesem Gerät nicht verfügbar.';

  @override
  String get capabilityAccountRestricted =>
      'Diese Funktion ist für dein Konto noch nicht verfügbar.';

  @override
  String get capabilityCountryUnknown =>
      'Deine Region konnte bei Kute nicht geprüft werden. Bitte versuche es erneut.';

  @override
  String get capabilityPolicyUnavailable =>
      'Die Verfügbarkeit konnte bei Kute nicht geprüft werden. Bitte versuche es erneut.';

  @override
  String get capabilityOfflineGrace =>
      'Kute ist gerade nicht erreichbar. Das ist laut deiner letzten Prüfung weiterhin verfügbar.';

  @override
  String get capabilityUnavailable =>
      'Diese Funktion ist in Kute derzeit nicht verfügbar.';

  @override
  String leverageCapExceeded(int maxLeverage) {
    return 'Ein Hebel über ${maxLeverage}x ist in deiner Region nicht verfügbar.';
  }

  @override
  String providerRegionRestricted(String provider) {
    return '$provider ist in der Region eingeschränkt, in der sich deine Internetverbindung zu befinden scheint. Wenn du nicht dort bist, prüfe deine VPN-Einstellungen.';
  }

  @override
  String providerAvailabilityUnknown(String provider) {
    return 'Die Verfügbarkeit bei $provider konnte nicht geprüft werden. Bitte versuche es erneut.';
  }

  @override
  String get tradingNotAvailableInRegion =>
      'Handel ist in deiner Region nicht verfügbar.';

  @override
  String get gateNotAvailableFromConnection =>
      'Über diese Verbindung nicht verfügbar';

  @override
  String get gatePredictionsUnavailable => 'Prognosen nicht verfügbar';

  @override
  String get gateInvestingUnavailable => 'Investieren nicht verfügbar';

  @override
  String get capabilityRegionTitle => 'In deiner Region nicht verfügbar';

  @override
  String get capabilityNotAvailableNow => 'Derzeit nicht verfügbar';

  @override
  String capabilityRegionTitleNamed(String regions) {
    return 'Nicht verfügbar in $regions';
  }

  @override
  String get capabilityRegionCheckVpn =>
      'Wenn du nicht dort bist, prüfe deine VPN-Einstellungen.';

  @override
  String get checkConnection => 'Verbindung prüfen';

  @override
  String get gateUnavailableTitle => 'Nicht verfügbar';

  @override
  String get ledgerInvestingUnavailable =>
      'Investieren mit Ledger ist derzeit nicht verfügbar.';

  @override
  String get ledgerPredictionsUnavailable =>
      'Prognosen mit Ledger sind derzeit nicht verfügbar.';

  @override
  String get salActionUnavailable => 'Diese Aktion ist nicht verfügbar.';

  @override
  String get salPredictionMarketUnavailable =>
      'Dieser Prognosemarkt ist nicht verfügbar.';

  @override
  String get salMarketUnavailable => 'Dieser Markt ist nicht verfügbar.';

  @override
  String get salOpenFromOrder =>
      'Öffne Sal aus dem Auftrag, um diese Steuerung zu nutzen.';

  @override
  String get salCouldNotOpenMarket =>
      'Dieser Markt konnte nicht geöffnet werden. Bitte versuche es erneut.';

  @override
  String get sendUnsupportedAddressFormat =>
      'Nicht unterstütztes oder ungültiges Adressformat';

  @override
  String get errorCopyDepositTermsChanged =>
      'Die Einzahlungsbedingungen haben sich geändert. Bitte versuche es erneut.';

  @override
  String get errorCopyReusableDepositTermsChanged =>
      'Die Bedingungen für wiederverwendbare Einzahlungen haben sich geändert. Verwende eine Einmal-Einzahlungsadresse.';

  @override
  String get errorCopyFeesUnavailable =>
      'Gebühren konnten nicht geladen werden. Versuche es erneut.';

  @override
  String get errorCopyWalletNameLength =>
      'Gib einen Wallet-Namen mit bis zu 60 Zeichen ein.';

  @override
  String get errorCopyUnsupportedAddressType =>
      'Wähle einen unterstützten Bitcoin-Adresstyp.';

  @override
  String get errorCopyInvalidTwelveWords =>
      'Gib eine gültige Wiederherstellungsphrase aus 12 Wörtern ein.';

  @override
  String get feeUiEstimatedFees => 'Geschätzte Gebühren';

  @override
  String get feeUiNetworkActivation => 'Netzwerkaktivierung';

  @override
  String get feeUiNetworkActivationUpTo => 'Netzwerkaktivierung (bis zu)';

  @override
  String get feeUiFeeSettingsUnavailable =>
      'Gebühreneinstellungen nicht verfügbar';

  @override
  String get fillExecutionPrice => 'Ausführungspreis';

  @override
  String get fillDirection => 'Richtung';

  @override
  String get fillId => 'Ausführungs-ID';

  @override
  String get ledgerTotalWithdrawal => 'Gesamtauszahlung';

  @override
  String get hlFillLiquidated => 'Position liquidiert';

  @override
  String get hlFillBoughtAsset => 'Asset gekauft';

  @override
  String get hlFillSoldAsset => 'Asset verkauft';

  @override
  String get hlFillOpened => 'Position eröffnet';

  @override
  String get hlFillClosed => 'Position geschlossen';

  @override
  String get hlFillReversed => 'Position gedreht';

  @override
  String get hlFillAdded => 'Position aufgestockt';

  @override
  String get hlFillReduced => 'Position reduziert';

  @override
  String get hlFillTradeFilled => 'Auftrag ausgeführt';

  @override
  String notificationsNewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count neue Mitteilungen',
      one: '1 neue Mitteilung',
    );
    return '$_temp0';
  }

  @override
  String get notificationsSheetTitle => 'Deine Mitteilungen';

  @override
  String get notificationsLoadFailedRetry =>
      'Mitteilungen konnten nicht geladen werden. Erneut versuchen';

  @override
  String get notificationsEmpty =>
      'Abgerechnete Prognosen und geschlossene Trades erscheinen hier.';

  @override
  String get hlActivityRefreshFailedRetry =>
      'Trades konnten nicht aktualisiert werden. Erneut versuchen';

  @override
  String poweredByProvider(String provider) {
    return 'Bereitgestellt von $provider';
  }

  @override
  String comingSoonWorkingOn(String title) {
    return 'Wir arbeiten hart daran, $title zu Kute zu bringen. Bleib dran!';
  }

  @override
  String pendingDepositArriving(String amount) {
    return '≈ $amount kommt an · Einzahlung in Bearbeitung';
  }

  @override
  String pendingWithdrawalLeaving(String amount) {
    return '≈ $amount geht raus · Auszahlung in Bearbeitung';
  }

  @override
  String get btcPredictPriceToBeat => 'Zu schlagender Preis';

  @override
  String get liveBadge => 'Live';

  @override
  String get addWalletCreateNew => 'Neues Wallet erstellen';

  @override
  String get addWalletCreateNewSubtitle =>
      'Sofort eingerichtet für tägliche Ausgaben.';

  @override
  String get addWalletRecover => 'Wallet wiederherstellen';

  @override
  String get addWalletRecoverSubtitle =>
      'Mit 12/24 Seed-Wörtern wiederherstellen.';

  @override
  String get addWalletSeedSignerSubtitle => 'Air-gapped DIY-Signer';

  @override
  String get addWalletKruxSubtitle => 'Air-gapped Open-Source-Signer';

  @override
  String get addWalletOther => 'Anderes Wallet';

  @override
  String get addWalletOtherSubtitle => 'QR-Code, Datei oder Einfügen';

  @override
  String get addWalletTrackSubtitle =>
      'Beliebige Bitcoin-Adresse beobachten (nur ansehen).';

  @override
  String addWalletImportDevice(String device) {
    return '$device importieren';
  }

  @override
  String get addWalletImportWallet => 'Wallet importieren';

  @override
  String get btcSetupSubtitle =>
      'Erstelle ein neues Wallet oder stelle ein vorhandenes wieder her.';

  @override
  String get btcSetupCreateSubtitle =>
      'Ein separates Wallet mit einer neuen Wiederherstellungsphrase aus 12 Wörtern.';

  @override
  String get btcSetupRecoverTitle => 'Mit 12 Wörtern wiederherstellen';

  @override
  String get btcSetupRecoverSubtitle =>
      'Stelle dein Bitcoin-Wallet mit seiner Wiederherstellungsphrase wieder her.';

  @override
  String get btcSetupUnlockFirst =>
      'Entsperre Kute, bevor du ein Wallet hinzufügst.';

  @override
  String get btcSetupCreateFailed =>
      'Das Bitcoin-Wallet konnte nicht erstellt werden. Prüfe den Namen und versuche es erneut.';

  @override
  String get btcSetupCreateTitle => 'Bitcoin-Wallet erstellen';

  @override
  String get btcSetupCreateBody =>
      'Sende und empfange Bitcoin mit einer separaten Wiederherstellungsphrase aus 12 Wörtern.';

  @override
  String get btcSetupBackupTitle => 'Sichere deine 12 Wörter';

  @override
  String get btcSetupBackupBody =>
      'Schreib sie auf und bewahre sie sicher auf. Du brauchst sie, um dieses Wallet wiederherzustellen.';

  @override
  String get btcSetupCreateOrRecover =>
      'Erstellen oder mit 12 Wörtern wiederherstellen';

  @override
  String get kuteTagline01 =>
      'Das alte System wurde nicht für dich gebaut. Also haben wir ein neues gebaut.';

  @override
  String get kuteTagline02 =>
      'Sie haben Geld kompliziert gemacht. Wir machen es einfach.';

  @override
  String get kuteTagline03 =>
      'Du brauchst keine Erlaubnis, um Vermögen aufzubauen.';

  @override
  String get kuteTagline04 => 'Dein Geld. Deine Zukunft. Deine Regeln.';

  @override
  String get kuteTagline05 =>
      'Besitze heute ein bisschen. Besitze morgen deine Zukunft.';

  @override
  String get kuteTagline06 =>
      'Hör auf, deine Zukunft zu mieten. Fang an, sie zu besitzen.';

  @override
  String get kuteTagline07 => 'Die Zukunft gehört denen, die sie bauen.';

  @override
  String get kuteTagline08 =>
      'Du bist nicht spät dran. Du fängst gerade erst an.';

  @override
  String get kuteTagline09 => 'Große Dinge fangen klein an.';

  @override
  String get kuteTagline10 =>
      'Das Schwerste ist der Anfang. Den hast du schon geschafft.';

  @override
  String get kuteTagline11 =>
      'Bessere Tage kommen nicht von allein. Du baust sie.';

  @override
  String get kuteTagline12 =>
      'Der beste Zeitpunkt zum Starten war gestern. Der zweitbeste ist jetzt.';

  @override
  String get splashTagline => 'Veränderung beginnt mit dir';

  @override
  String get shareCodeTitle => 'Lade Freunde ein, verdient gemeinsam';

  @override
  String get shareCodeStartUsing => 'Kute nutzen';

  @override
  String get shareCodeSettingUp => 'Dein Code wird eingerichtet…';

  @override
  String get shareCodeTimedOut =>
      'Dein Code wird erstellt. Du findest ihn jederzeit unter Einstellungen → Empfehlungsprogramm.';

  @override
  String get referrerCaptureInvalid =>
      'Wir konnten deinen Einladungscode nicht prüfen. Gib ihn manuell ein, falls du einen hast.';

  @override
  String get referrerCodeNotFound =>
      'Wir konnten diesen Code nicht finden. Frag deinen Freund noch einmal.';

  @override
  String get referrerCodeNetwork =>
      'Der Code konnte nicht geprüft werden. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String referrerPartnerInvite(String tier) {
    return '$tier-Partnereinladung';
  }

  @override
  String get referrerGotCode => 'Hast du den Code eines Freundes?';

  @override
  String get referrerCodeAdded => 'Code hinzugefügt';

  @override
  String get referrerAddLater =>
      'Du kannst ihn auch später unter Einstellungen → Empfehlungsprogramm hinzufügen (innerhalb von 7 Tagen).';

  @override
  String get referrerSkip => 'Überspringen, ich habe keinen Code';

  @override
  String get recoverBtcFailed =>
      'Das Bitcoin-Wallet konnte nicht wiederhergestellt werden. Prüfe die 12 Wörter und versuche es erneut.';

  @override
  String get recoverOriginalAddressType => 'Ursprünglicher Adresstyp';

  @override
  String get recoverOriginalAddressTypeSubtitle =>
      'Wähle den Typ, den das wiederherzustellende Wallet verwendet.';

  @override
  String recoverAddressesStartWith(String prefix) {
    return 'Adressen beginnen mit $prefix';
  }

  @override
  String recoverPasskeyCreated(String date) {
    return 'Erstellt am $date';
  }

  @override
  String get recoverFoundOnDevice =>
      'Auf diesem Gerät gefunden. Prüfe vor dem Wiederherstellen, ob das Guthaben stimmt.';

  @override
  String get recoverOlderVersionSection =>
      'Aus einer älteren Version auf diesem Telefon';

  @override
  String get recoverOlderVersionWallet => 'Wallet aus einer älteren Version';

  @override
  String get recoverOlderVersionNeedsPin =>
      'Öffnet sich mit der PIN dieser Version';

  @override
  String get recoverOlderVersionIcloud =>
      'In der iCloud-Schlüsselbund gesichert';

  @override
  String get recoverOlderVersionEnterPin =>
      'Gib die PIN ein, die diese Version benutzt hat';

  @override
  String get recoverOlderVersionFailed =>
      'Diese Kopie konnte nicht wiederhergestellt werden.';

  @override
  String get restoreRescueOfferBody =>
      'Kopien deiner Wallets aus einer älteren Kute-Version sind noch auf diesem Telefon. Sie verwenden, statt neu anzufangen?';

  @override
  String get restoreRescueOfferConfirm => 'Gesicherte Kopien verwenden';

  @override
  String recoverConfirmWallet(String wallet) {
    return 'Bestätige, um $wallet zu öffnen.';
  }

  @override
  String get btcSetupCreateTitleShort => 'Neues Wallet erstellen';

  @override
  String get btcSetupWalletNameHint => 'Wallet-Name';

  @override
  String get salControlUnavailable =>
      'Diese Steuerung ist auf diesem Bildschirm nicht verfügbar.';

  @override
  String get salChatWith => 'Mit Sal chatten';

  @override
  String get salUnavailable => 'Sal ist gerade nicht verfügbar.';

  @override
  String get salDisclaimer =>
      'Sachliche KI-Informationen. Keine Anlageberatung.';

  @override
  String get salAskQuestionHint => 'Stell eine Frage';

  @override
  String get salStopResponse => 'Antwort stoppen';

  @override
  String get salSendQuestion => 'Frage senden';

  @override
  String get salPrivateDetailsRemoved => 'Private Details entfernt';

  @override
  String get salPrivateInputBlocked =>
      'Bitte entferne private Details wie Wallet-Adressen, Wiederherstellungsphrasen, E-Mail-Adressen oder persönliche Kontobeträge und stelle dann eine allgemeine Frage.';

  @override
  String get salAlreadyAccepted =>
      'Diese Frage wurde bereits angenommen. Sie hat keine weitere Frage aus deinem Tageskontingent verbraucht.';

  @override
  String get salResponseStopped => 'Antwort gestoppt.';

  @override
  String get salResponseStoppedEarly => 'Antwort vor dem Ende gestoppt.';

  @override
  String get salResetNextDaily => 'beim nächsten täglichen Reset';

  @override
  String salResetAt(String time, String day, String month) {
    return 'um $time am $day.$month.';
  }

  @override
  String salDailyLimit(String reset) {
    return 'Du hast die heutigen Fragen aufgebraucht. Dein Kontingent wird $reset zurückgesetzt. Märkte durchsuchen kannst du weiterhin.';
  }

  @override
  String salRetryInMinutes(int minutes) {
    return 'in etwa $minutes Minuten';
  }

  @override
  String get salRetryInAMinute => 'in etwa einer Minute';

  @override
  String get salRetryInAMoment => 'gleich';

  @override
  String salRateLimited(String when) {
    return 'Du hast dein Fragenlimit vorerst erreicht. Bitte frag $when noch einmal.';
  }

  @override
  String get salCouldNotCompose =>
      'Sorry, das konnte ich gerade nicht zusammenstellen. Magst du es anders formulieren?';

  @override
  String get salStubReceiveLightning =>
      'Tippe in Kute auf Empfangen und wähle das Ausgaben-Wallet. Du kannst seine Lightning-Adresse oder seinen QR-Code teilen. Um einen bestimmten Betrag anzufordern, öffne „Weitere Optionen“, wähle „Bestimmten Betrag anfordern“, gib den Betrag ein und tippe auf „Anforderung erstellen“. Teile die Anforderung oder den QR-Code mit dem Absender. Ein normales Bitcoin-, Hardware- oder Watch-only-Konto empfängt on-chain. Wähle das Ausgaben-Wallet, um über Lightning zu empfangen.';

  @override
  String get salStubReceiveBitcoin =>
      'Tippe in Kute auf Empfangen und wähle das Konto, das die Bitcoin empfangen soll. Teile seine Bitcoin-Adresse oder seinen QR-Code mit dem Absender. Das Ausgaben-Wallet unterstützt auch Lightning. Ein normales Bitcoin-Konto empfängt direkt on-chain.';

  @override
  String get salStubSendBuy =>
      'Tippe in Kute auf Empfangen, um Bitcoin von einem anderen Wallet zu erhalten. Zum Kaufen tippe auf Start auf Kauf und folge dem Kaufablauf mit Cash App. Zum Senden tippe auf Senden, wähle das Quellkonto, gib den Betrag ein und scanne oder füge den Empfänger bei „Senden an“ ein. Prüfe Ziel und Gebühr und bestätige dann die Zahlung. Normale Bitcoin-Konten senden on-chain. Das Ausgaben-Wallet unterstützt auch Lightning. Eine Investieren-Position auf Bitcoin legt keine Bitcoin in ein Wallet.';

  @override
  String get salStubWallets =>
      'Kute hat ein Ausgaben-Wallet für Bitcoin und Lightning. Unter Konto hinzufügen erstellt „Bitcoin-Wallet“ ein separates On-Chain-Konto mit einer neuen Wiederherstellungsphrase aus 12 Wörtern oder stellt eine vorhandene Phrase wieder her. Seine Sicherung erscheint separat unter Seeds. Watch-only-Konten beobachten Bitcoin, ohne Signierschlüssel zu speichern. Halte alle Wiederherstellungswörter privat und gib sie nur im Wiederherstellungsbildschirm des Wallets ein, niemals bei Sal.';

  @override
  String get salStubLimitOrder =>
      'Ein Limit-Auftrag legt den höchsten Preis fest, den du beim Kauf zahlst, oder den niedrigsten Preis, den du beim Verkauf akzeptierst. Er kann teilweise oder gar nicht ausgeführt werden, wenn der Markt diesen Preis nicht erreicht.';

  @override
  String get salStubLeverage =>
      'Ein Hebel erzeugt ein Engagement, das größer ist als die Margin, die eine Position stützt. Er vergrößert Gewinne und Verluste. Eine Liquidation kann eintreten, wenn die Margin die Erhaltungsanforderung des Marktes nicht mehr erfüllt.';

  @override
  String get salStubFunding =>
      'Perpetual-Kontrakte haben kein Ablaufdatum. Funding-Zahlungen zwischen Long- und Short-Positionen helfen, den Kontraktpreis nahe am Referenzpreis zu halten. Der Satz und wer zahlt, können sich ändern.';

  @override
  String get salStubRecoveryPhrase =>
      'Mit einer Wiederherstellungsphrase lässt sich der Zugang zu einem Wallet wiederherstellen. Wer sie hat, kann das Wallet eventuell kontrollieren. Halte sie privat und füge sie niemals bei Sal oder in einen Support-Chat ein.';

  @override
  String get salStubApy =>
      'APY beschreibt eine annualisierte Rendite inklusive Zinseszins. Ein angezeigter Satz kann sich ändern und garantiert keine künftigen Renditen.';

  @override
  String get salStubPredictionMarket =>
      'Auf einem Prognosemarkt werden Kontrakte gehandelt, die an ein bestimmtes Ereignis geknüpft sind. Die veröffentlichten Entscheidungsregeln des Marktes bestimmen das Ergebnis. Preise spiegeln die Handelsaktivität wider und sind keine Garantie für das Ergebnis.';

  @override
  String get salStubStocksPerps =>
      'Eine Aktie steht für Eigentum an einem Unternehmen. Ein Perpetual-Kontrakt ist ein Derivat ohne Ablaufdatum und kann Funding- und Liquidationsrisiken mit sich bringen. Ein an eine Aktie gekoppelter Perpetual verschafft kein Eigentum an den Aktien des Unternehmens.';

  @override
  String get salStubOffline =>
      'Sal kann gerade keine aktuellen öffentlichen Informationen abrufen. Bitte versuche es gleich noch einmal. Du kannst trotzdem eine allgemeine Frage zu Auftragsarten, Hebel oder Prognosemärkten stellen.';

  @override
  String get salStubLiveUnavailable =>
      'Live-Informationen sind nicht verfügbar.';

  @override
  String searchNoResultsFor(String query) {
    return 'Keine Ergebnisse für „$query“';
  }

  @override
  String get searchTypeToSearchMarkets => 'Tippe, um Märkte zu suchen';

  @override
  String get searchMarketsHint => 'Märkte suchen';

  @override
  String get searchYourWallet => 'Dein Wallet durchsuchen';

  @override
  String get searchNoMatchingActivity => 'Keine passende Aktivität';

  @override
  String searchYourPosition(String outcome) {
    return 'Deine Position · $outcome';
  }

  @override
  String searchMoreWaysToTrade(int count, String ticker) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weitere Möglichkeiten, $ticker zu handeln',
      one: '1 weitere Möglichkeit, $ticker zu handeln',
    );
    return '$_temp0';
  }

  @override
  String get searchSearchingMarkets => 'Märkte werden durchsucht…';

  @override
  String get searchFilterAll => 'Alle';

  @override
  String get searchSearching => 'Suche läuft…';

  @override
  String get salViewMarket => 'Markt ansehen';

  @override
  String get salPredictionsMarket => 'Prognosemarkt';

  @override
  String get salMarket => 'Markt';

  @override
  String get salStockLinkedInvestingMarket =>
      'Aktiengekoppelter Investieren-Markt';

  @override
  String get salCryptoInvestingMarket => 'Krypto-Investieren-Markt';

  @override
  String get salSpotMarket => 'Spot-Markt';

  @override
  String get salStockLinkedSpotMarket => 'Aktiengekoppelter Spot-Markt';

  @override
  String get salInvestingMarket => 'Investieren-Markt';

  @override
  String salSemanticsLabel(String label) {
    return 'Sal. $label';
  }

  @override
  String get salSectionPublicActivity => 'Öffentliche Aktivität';

  @override
  String get salMarkPrice => 'Mark-Preis';

  @override
  String get salResolutionRules => 'Entscheidungsregeln';

  @override
  String get salStockLinkedDisclaimer =>
      'Aktiengekoppeltes Produkt, kein Eigentum an den zugrunde liegenden Aktien.';

  @override
  String salAsOf(String date) {
    return 'Stand: $date';
  }

  @override
  String get salShowLess => 'Weniger anzeigen';

  @override
  String salShowMore(int count) {
    return '$count weitere anzeigen';
  }

  @override
  String salTransactionDate(String date) {
    return 'Transaktion: $date';
  }

  @override
  String salDisclosedDate(String date) {
    return 'Offengelegt: $date';
  }

  @override
  String get salCouldNotOpenSource =>
      'Diese Quelle konnte nicht geöffnet werden.';

  @override
  String get tnPredictionWon => 'Prognose gewonnen';

  @override
  String get tnPredictionLost => 'Prognose verloren';

  @override
  String get tnPredictionSettled => 'Prognose abgerechnet';

  @override
  String get tnPredictionBought => 'Prognose gekauft';

  @override
  String get tnPredictionSold => 'Prognose verkauft';

  @override
  String get tnTradeClosedProfit => 'Trade mit Gewinn geschlossen';

  @override
  String get tnTradeClosed => 'Trade geschlossen';

  @override
  String get tnClosingFill => 'Schließende Ausführung';

  @override
  String get tnSettlementPayout => 'Abrechnungsauszahlung';

  @override
  String get tnPositionCostBasis => 'Einstandswert der Position';

  @override
  String get tnReturnLessCost => 'Ertrag abzüglich Einstandswert';

  @override
  String get tnProfitDetails => 'Gewinndetails';

  @override
  String get tnFeesMayAffect =>
      'Zusätzliche Gebühren können den Nettogewinn beeinflussen';

  @override
  String get tnResult => 'Ergebnis';

  @override
  String get tnCheckClaimStatus =>
      'Öffne Positionen, um den Abholstatus zu prüfen';

  @override
  String get tnNetProfit => 'Nettogewinn';

  @override
  String get tnTradingPnl => 'Handelsgewinne';

  @override
  String get tnAllTradingFees => 'Alle Handelsgebühren';

  @override
  String get tnFunding => 'Funding erhalten / gezahlt';

  @override
  String get tnIncludes => 'Enthält';

  @override
  String get tnIncludesAllCloses =>
      'Eröffnung, Teilschließungen und Schlussschließung';

  @override
  String get tnClosedPnlExchange => 'Realisierte Gewinne (Börse)';

  @override
  String get tnFillFee => 'Ausführungsgebühr';

  @override
  String get tnFilledSize => 'Ausgeführte Größe';

  @override
  String get tnFillPrice => 'Ausführungspreis';

  @override
  String get tnAccounting => 'Abrechnung';

  @override
  String get tnSeeTradeHistory =>
      'Alle Gebühren und Funding im Handelsverlauf ansehen';

  @override
  String get tnClaimCredited => 'Abholung gutgeschrieben';

  @override
  String get tnAverageFillPrice => 'Durchschnittlicher Ausführungspreis';

  @override
  String get tnTransaction => 'Transaktion';

  @override
  String get tnFullPosition => 'Gesamte Position';

  @override
  String get tnPrediction => 'Prognose';

  @override
  String txValueAtTx(String value, String change) {
    return 'Wert bei Tx: $value  ($change %)';
  }

  @override
  String get txTypeToken => 'Token';

  @override
  String get txTypeOnChainWithdrawal => 'On-Chain-Auszahlung';

  @override
  String get txTypeOnChain => 'On-Chain';

  @override
  String get txTypeUnknown => 'Unbekannt';

  @override
  String get openInvestPlacementFailed => 'Platzierung fehlgeschlagen';

  @override
  String get openInvestUpdatingPosition => 'Position wird aktualisiert…';

  @override
  String get openInvestOpenPredictions => 'Offene Prognosen';

  @override
  String get openInvestPositionsUnavailable => 'Positionen nicht verfügbar';

  @override
  String get openInvestNoOpenPredictions => 'Keine offenen Prognosen';

  @override
  String get openInvestNoOpenInvestments => 'Keine offenen Investitionen';

  @override
  String openInvestHeld(String amount) {
    return '$amount gehalten';
  }

  @override
  String get walletNotFound => 'Wallet nicht gefunden';

  @override
  String get settingsSupportInfo => 'Support-Infos';

  @override
  String get settingsAppVersion => 'App-Version';

  @override
  String get settingsAffiliateId => 'Nutzernummer';

  @override
  String get settingsAffiliateIdNotRegistered => 'Noch nicht registriert';

  @override
  String get feeVendorLightningRouting => 'Lightning-Routing';

  @override
  String liveSince(String time) {
    return 'seit $time';
  }

  @override
  String get jadeBluetoothPermission =>
      'Bluetooth-Berechtigung verweigert. Bitte aktiviere sie in den Einstellungen.';

  @override
  String get jadeBluetoothOff =>
      'Bluetooth ist nicht verfügbar. Bitte schalte Bluetooth ein und versuche es erneut.';

  @override
  String get jadeScanFailed =>
      'Bluetooth-Suche fehlgeschlagen. Bitte versuche es erneut.';

  @override
  String get jadeDisconnected =>
      'Jade getrennt. Bitte verbinde es erneut und versuche es noch einmal.';

  @override
  String get jadePinAuthFailed =>
      'PIN-Authentifizierung fehlgeschlagen. Bitte versuche es erneut.';

  @override
  String get jadeNotConnected =>
      'Jade nicht verbunden oder nicht authentifiziert';

  @override
  String get jadeCancelledOnDevice =>
      'Der Vorgang wurde auf dem Jade abgebrochen.';

  @override
  String get jadeBadParams =>
      'Ungültige Parameter an Jade gesendet. Bitte versuche es erneut.';

  @override
  String get jadeCommunicationError =>
      'Kommunikationsfehler mit Jade. Bitte verbinde es erneut.';

  @override
  String get jadeLocked => 'Jade ist nicht entsperrt. Bitte gib deine PIN ein.';

  @override
  String get jadeWrongPin =>
      'Falsche PIN eingegeben. Hinweis: Nach 3 Fehlversuchen wird das Gerät zurückgesetzt.';

  @override
  String get jadeNotAJade =>
      'Das Gerät ist kein Blockstream Jade. Bitte prüfe dein Gerät.';

  @override
  String get jadeNotFound =>
      'Kein Jade gefunden. Bitte prüfe:\n1. Jade ist eingeschaltet\n2. Bluetooth ist auf Jade und deinem Telefon aktiviert\n\nTipp: Du kannst auch den QR-Modus nutzen, um deinen xpub zu scannen.';

  @override
  String get jadePinServerUnreachable =>
      'PIN-Server nicht erreichbar. Prüfe deine Internetverbindung oder nutze den QR-Modus.';

  @override
  String get jadePinServerEmpty =>
      'Der PIN-Server hat eine leere Antwort gesendet. Prüfe deine Internetverbindung oder versuche den QR-Modus.';

  @override
  String get jadePinServerBlockstream =>
      'Der Blockstream-PIN-Server ist nicht erreichbar. Prüfe deine Internetverbindung oder nutze stattdessen den QR-Modus.';

  @override
  String get betConfirmedAppearing =>
      'Bestätigt. Erscheint gleich bei deinen Prognosen…';

  @override
  String get hlDepositArrivedPricesMoved =>
      'Deine Einzahlung ist angekommen. Die Preise haben sich seit deiner Bestätigung bewegt. Öffne den Auftrag erneut, um ihn zu platzieren.';

  @override
  String get hlFundsTimeout =>
      'Das Geld ist nicht rechtzeitig angekommen. Versuche es erneut.';

  @override
  String get betAutofireFundsTimeout =>
      'Dein Geld ist sicher in deinem Polymarket-Guthaben, aber die Prognose konnte nicht automatisch platziert werden. Öffne Prognosen und tippe, um sie erneut zu platzieren. Das sollte sofort gehen.';

  @override
  String get betAutofireBookUnavailable =>
      'Polymarket war nicht erreichbar, um die Prognose zu platzieren. Dein Geld ist sicher in deinem Polymarket-Guthaben. Versuche es erneut.';

  @override
  String get moveInvestingDepositsUnavailable =>
      'Einzahlungen für Investieren sind vorübergehend nicht verfügbar.';

  @override
  String get movePredictionsWalletNotReady =>
      'Das Prognosen-Wallet ist noch nicht bereit.';

  @override
  String get predictionsUnreachableNothingSent =>
      'Prognosen sind gerade nicht erreichbar. Es wurde nichts gesendet. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get moveDepositRouteUnavailable =>
      'Diese Einzahlungsroute ist vorübergehend nicht verfügbar. Versuche es später erneut.';

  @override
  String get moveWalletNotReady =>
      'Wallet noch nicht bereit. Versuche es gleich noch einmal.';

  @override
  String get moveSelectCurrency => 'Währung wählen';

  @override
  String get moveLedgerMakeFundsAvailable =>
      'Öffne Prognosen und wähle Geld verfügbar machen, um auf deinem Ledger zu bestätigen.';

  @override
  String get moveEstimatedConversionCost => 'Geschätzte Umwandlungskosten';

  @override
  String get moveNotQuoted => 'Nicht angegeben';

  @override
  String get moveCashAppMayCharge =>
      'Cash App kann zusätzliche Gebühren erheben.';

  @override
  String get moveAvailableCaption => 'verfügbar';

  @override
  String moveFeeAbout(String amount) {
    return 'Gebühr etwa $amount';
  }

  @override
  String moveActionWithAmount(String action, String amount) {
    return '$action $amount';
  }

  @override
  String moveAmountFrom(String amount, String source) {
    return '$amount von $source';
  }

  @override
  String moveAmountTo(String amount, String destination) {
    return '$amount an $destination';
  }

  @override
  String get moveBankComingSoon => 'Banküberweisungen kommen bald.';

  @override
  String get moveShownBeforeSigning => 'Wird vor dem Signieren angezeigt';

  @override
  String get movePurchaseFee => 'Kaufgebühr';

  @override
  String get moveAddFunds => 'Guthaben hinzufügen';

  @override
  String get moveHintAWallet => 'ein Wallet';

  @override
  String moveHintTwo(String first, String second) {
    return '$first oder $second';
  }

  @override
  String moveHintFrom(String list) {
    return 'Wähle, woher das Geld kommt: $list.';
  }

  @override
  String get moveBuyFrom => 'Kaufen mit';

  @override
  String get moveMoveFrom => 'Verschieben von';

  @override
  String get moveMoveTo => 'Verschieben nach';

  @override
  String get moveSelectedBadge => 'AUSGEWÄHLT';

  @override
  String durationShortMinutes(int count) {
    return '$count Min.';
  }

  @override
  String get predictLiveRound => 'Live-Runde';

  @override
  String predictUpOrDown(String asset, int minutes) {
    return '$asset hoch oder runter $minutes Min.';
  }

  @override
  String predictTargetPrice(String price) {
    return 'Ziel $price';
  }

  @override
  String get predictPastRounds => 'Vergangene Runden';

  @override
  String get predictNoOpenMarketsCategory =>
      'Gerade keine offenen Märkte in dieser Kategorie';

  @override
  String predictSharesCount(String count) {
    return '$count Anteile';
  }

  @override
  String predictStartsIn(String time) {
    return 'Beginnt in $time';
  }

  @override
  String predictLiveEndsIn(String time) {
    return 'Live · Endet in $time';
  }

  @override
  String predictEndsIn(String time) {
    return 'Endet in $time';
  }

  @override
  String get predictYesChance => 'Ja-Chance';

  @override
  String predictOutcomeLeading(String outcome) {
    return '$outcome führt';
  }

  @override
  String get betSlipBalanceUpdating => 'Guthaben wird aktualisiert…';

  @override
  String betSlipAvailableAmount(String amount) {
    return 'Verfügbar $amount';
  }

  @override
  String get betSlipAdvancedTitle => 'Erweiterte Prognose';

  @override
  String betSlipLimitAt(String price) {
    return 'Limit · $price';
  }

  @override
  String get betSlipLimitExplainer =>
      'Bleibt zu deinem Preis stehen, bis er ausgeführt wird oder du ihn stornierst. Er wird eventuell nie ausgeführt.';

  @override
  String betSlipMarketExplainer(String slippage) {
    return 'Wird sofort zum aktuellen Marktpreis ausgeführt. Bewegt sich der Preis vorher, zahlst du bis zu $slippage % mehr.';
  }

  @override
  String get slipExpertSettings => 'Experteneinstellungen';

  @override
  String get betSlipEstimatedShares => 'Geschätzte Anteile';

  @override
  String get betSlipFromPredictions => 'Aus Prognosen';

  @override
  String marketCardStartsIn(String time) {
    return 'Beginnt in $time';
  }

  @override
  String marketCardStartsOn(String date) {
    return 'Beginnt $date';
  }

  @override
  String get marketCardSoon => 'bald';

  @override
  String get pmOrdersConnectLedger =>
      'Verbinde den Prognosen-Handel für diesen Ledger, um Aufträge zu laden.';

  @override
  String get pmOrdersCancelAllFailed =>
      'Nicht alle Aufträge konnten storniert werden. Versuche es erneut.';

  @override
  String get ordersCancelAll => 'Alle stornieren';

  @override
  String get betHistoryTitle => 'Prognoseverlauf';

  @override
  String get betHistoryEmpty => 'Noch keine Prognosen';

  @override
  String get betHistoryEmptyBody =>
      'Deine platzierten, gewonnenen und verlorenen Prognosen erscheinen hier.';

  @override
  String groupNoMatchesIn(String title) {
    return 'Keine Treffer in $title';
  }

  @override
  String groupSearchIn(String title) {
    return '$title durchsuchen';
  }

  @override
  String get clearRulesTitle => 'Marktregeln';

  @override
  String get clearRulesUnavailable =>
      'Die vollständigen Entscheidungsregeln konnten gerade nicht geladen werden. Du kannst diese Position trotzdem entfernen.';

  @override
  String get marketResolved => 'Markt entschieden';

  @override
  String get slipDependsOnPosition => 'Hängt von deiner offenen Position ab';

  @override
  String get slipEnterLimitPrice => 'Gib einen Limitpreis ein.';

  @override
  String get slipEnterStartEndPrices => 'Gib Start- und Endpreis ein.';

  @override
  String get slipScaleMinOrders =>
      'Ein gestaffelter Auftrag braucht mindestens 2 Aufträge.';

  @override
  String get slipTwapDurationRange =>
      'Die Dauer muss zwischen 5 Minuten und 7 Tagen liegen.';

  @override
  String get slipEnterTriggerPrice => 'Gib einen Auslösepreis ein.';

  @override
  String get slipTpAboveEntry => 'Take-Profit muss über dem Einstieg liegen.';

  @override
  String get slipTpBelowEntry => 'Take-Profit muss unter dem Einstieg liegen.';

  @override
  String get slipSlBelowEntry => 'Stop-Loss muss unter dem Einstieg liegen.';

  @override
  String get slipSlAboveEntry => 'Stop-Loss muss über dem Einstieg liegen.';

  @override
  String get slipTrailingBelow100 =>
      'Gib einen Trailing-Abstand unter 100 % ein.';

  @override
  String get slipEnterTrailingDistance => 'Gib einen Trailing-Abstand ein.';

  @override
  String get slipEnterActivationPrice => 'Gib einen Aktivierungspreis ein.';

  @override
  String slipYouHold(String size, String coin, String value) {
    return 'Du hältst $size $coin ($value).';
  }

  @override
  String slipYouHoldNone(String coin) {
    return 'Du hältst keine $coin zum Verkaufen.';
  }

  @override
  String get slipWaitingForPrice => 'Warte auf einen Preis…';

  @override
  String slipAdvancedTitle(String side, String coin) {
    return '$side $coin · Erweitert';
  }

  @override
  String get slipMarketOrder => 'Market-Auftrag';

  @override
  String get slipLimitOrder => 'Limit-Auftrag';

  @override
  String get slipReduceOnly => 'Nur reduzieren';

  @override
  String get slipTakeProfitStopLoss => 'Take-Profit / Stop-Loss';

  @override
  String get slipPostOnly => 'Post-only';

  @override
  String slipMaxSlippageSummary(String percent) {
    return '$percent % max. Slippage';
  }

  @override
  String get slipScaleOrder => 'Gestaffelter Auftrag';

  @override
  String get slipStopLimit => 'Stop-Limit';

  @override
  String get slipStopMarket => 'Stop-Market';

  @override
  String get slipTakeLimit => 'Take-Limit';

  @override
  String get slipTakeMarket => 'Take-Market';

  @override
  String get slipTwapOrder => 'TWAP-Auftrag';

  @override
  String get slipScale => 'Staffeln';

  @override
  String get slipProtectPosition => 'Diese Position absichern';

  @override
  String get slipAttachTrailing => 'Trailing Stop anhängen';

  @override
  String get slipTrailingExplainLong =>
      'Folgt dem Hoch und verkauft die Position, wenn der Preis um deinen Abstand fällt. Wird platziert, sobald der Auftrag ausgeführt ist.';

  @override
  String get slipTrailingExplainShort =>
      'Folgt dem Tief und kauft die Position zurück, wenn der Preis um deinen Abstand steigt. Wird platziert, sobald der Auftrag ausgeführt ist.';

  @override
  String get slipPercent => 'Prozent';

  @override
  String get slipDistancePercent => 'Abstand (%)';

  @override
  String get slipDistance => 'Abstand';

  @override
  String get slipActivationPrice => 'Aktivierungspreis';

  @override
  String get slipStartFollowingAtPrice => 'Ab einem Preis folgen';

  @override
  String slipTrailingNotPlaced(String reason) {
    return 'Der Auftrag wurde ausgeführt, aber der Trailing Stop wurde nicht platziert: $reason';
  }

  @override
  String get slipCross => 'Cross';

  @override
  String get slipIsolated => 'Isoliert';

  @override
  String slipMaxLeverage(String leverage) {
    return 'Max. ${leverage}x';
  }

  @override
  String get slipIsolatedOnly =>
      'Nur isolierte Margin. Dieser Markt unterstützt keine Cross-Margin.';

  @override
  String slipHeld(String amount) {
    return 'Gehalten: $amount';
  }

  @override
  String get slipTotalMargin => 'Gesamte Margin';

  @override
  String get slipStartPrice => 'Startpreis';

  @override
  String get slipEndPrice => 'Endpreis';

  @override
  String get slipNumberOfOrders => 'Anzahl der Aufträge';

  @override
  String get slipTwapMinutes => 'Dauer (Minuten, min. 5)';

  @override
  String get slipRandomizeTiming =>
      'Zeitpunkt der Teilaufträge zufällig wählen';

  @override
  String get slipTriggerPrice => 'Auslösepreis';

  @override
  String get slipPostOnlyOption => 'Post-only (Maker, ALO)';

  @override
  String get slipReduceOnlyOption =>
      'Nur reduzieren (eröffnet nie eine neue Position)';

  @override
  String get slipTimeInForce => 'Gültigkeit';

  @override
  String get slipAttachTpSl => 'Take-Profit / Stop-Loss anhängen';

  @override
  String get slipTakeProfitPrice => 'Take-Profit-Preis';

  @override
  String get slipStopLossPrice => 'Stop-Loss-Preis';

  @override
  String get slipVerbBuys => 'kauft';

  @override
  String get slipVerbSells => 'verkauft';

  @override
  String get slipVerbGoesLong => 'geht long auf';

  @override
  String get slipVerbGoesShort => 'geht short auf';

  @override
  String get slipMarginCross => 'Cross';

  @override
  String get slipMarginIsolated => 'isoliert';

  @override
  String slipLeverageSuffix(String leverage, String mode) {
    return ' mit ${leverage}x Hebel (Margin: $mode)';
  }

  @override
  String get slipReduceSentence =>
      ' Er kann deine Position nur reduzieren, nie eine eröffnen.';

  @override
  String get slipTpSlSentence =>
      ' Take-Profit und Stop-Loss sind angehängt und schließen die Position, wenn sie erreicht werden.';

  @override
  String slipAction(String verb, String coin, String leverage) {
    return '$verb $coin$leverage';
  }

  @override
  String slipSliceAction(String verb, String coin, String leverage) {
    return '$verb eine Tranche $coin$leverage';
  }

  @override
  String slipExplainMarket(String slippage, String action, String extra) {
    return 'Wird jetzt zum besten verfügbaren Preis ausgeführt, höchstens $slippage % vom aktuellen Preis entfernt. Er $action.$extra';
  }

  @override
  String get slipTifIoc => ' Was nicht sofort ausgeführt wird, wird storniert.';

  @override
  String get slipTifAlo =>
      ' Er liegt immer nur im Orderbuch (Post-only) und zahlt daher die Maker-Gebühr.';

  @override
  String get slipTifGtc =>
      ' Er liegt im Orderbuch, bis er ausgeführt oder storniert wird.';

  @override
  String slipExplainLimit(String price, String action, String extra) {
    return 'Liegt bei $price und wird nur zu diesem Preis oder besser ausgeführt. Er $action.$extra';
  }

  @override
  String slipExplainScale(
      int count, String start, String end, String action, String extra) {
    return 'Platziert $count Limit-Aufträge, verteilt zwischen $start und $end. Jeder $action.$extra';
  }

  @override
  String slipExplainTwap(int minutes, String action, String extra) {
    return 'Teilt den Auftrag über $minutes Minuten in kleine Market-Aufträge auf, um dem Durchschnittspreis zu folgen. Er $action.$extra';
  }

  @override
  String slipExplainStopMarket(
      String coin, String trigger, String action, String extra) {
    return 'Wartet, bis $coin bei $trigger gehandelt wird, und sendet dann einen Market-Auftrag. Dieser $action.$extra';
  }

  @override
  String slipExplainStopLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return 'Wartet, bis $coin bei $trigger gehandelt wird, und platziert dann einen Limit-Auftrag zu $limit. Dieser $action.$extra';
  }

  @override
  String slipExplainTakeMarket(
      String coin, String trigger, String action, String extra) {
    return 'Gewinnmitnahme: Sobald $coin $trigger erreicht, wird ein Market-Auftrag ausgelöst. Er $action.$extra';
  }

  @override
  String slipExplainTakeLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return 'Gewinnmitnahme: Sobald $coin $trigger erreicht, wird ein Limit-Auftrag zu $limit ausgelöst. Er $action.$extra';
  }

  @override
  String get slipPositionValue => 'Positionswert';

  @override
  String get slipEstLiquidation => 'Gesch. Liquidation';

  @override
  String get slipNotional => 'Nominalwert';

  @override
  String get slipEstEntry => 'Gesch. Einstieg';

  @override
  String get slipRange => 'Spanne';

  @override
  String slipLegsCount(int count) {
    return '$count Teile';
  }

  @override
  String get slipOver => 'Über';

  @override
  String slipMinutesValue(int minutes) {
    return '$minutes Min.';
  }

  @override
  String get slipTrigger => 'Auslöser';

  @override
  String get slipLiqNoteCross =>
      'Geschätzt aus deinem Kontowert, deinem Hebel und der Erhaltungsmargin von Hyperliquid (die Hälfte der Anfangsmargin beim maximalen Hebel). Andere Positionen, Gebühren und Funding verändern ihn. Den endgültigen Wert legt die Plattform nach der Ausführung fest.';

  @override
  String get slipLiqNoteIsolated =>
      'Geschätzt aus deiner Margin, deinem Hebel und der Erhaltungsmargin von Hyperliquid (die Hälfte der Anfangsmargin beim maximalen Hebel). Gebühren, Funding und Stufen für große Positionen verändern ihn. Den endgültigen Wert legt die Plattform nach der Ausführung fest.';

  @override
  String slipWideSpread(String percent) {
    return 'Großer Spread: $percent %. Market-Aufträge können hier deutlich vom Mittelkurs entfernt ausgeführt werden.';
  }

  @override
  String slipCtaLimit(String side, String coin) {
    return '$coin-Limit platzieren ($side)';
  }

  @override
  String slipCtaScale(int count, String side) {
    return '$count gestaffelte Aufträge platzieren ($side)';
  }

  @override
  String slipCtaTwap(int minutes) {
    return 'TWAP starten · $minutes Min.';
  }

  @override
  String get slipCtaStop => 'Stop-Auftrag platzieren';

  @override
  String get slipCtaTakeProfit => 'Take-Profit platzieren';

  @override
  String get closeMarketUnavailable =>
      'Markt nicht verfügbar. Versuche es später erneut.';

  @override
  String get closeOrderDetailsUnavailable =>
      'Auftragsdetails für diesen Markt nicht verfügbar.';

  @override
  String closeTitle(String coin) {
    return '$coin schließen';
  }

  @override
  String closeNowPercent(int percent) {
    return '$percent % jetzt schließen';
  }

  @override
  String get closeMarketCta => 'Market-Schließung platzieren';

  @override
  String get closeLimitCta => 'Limit-Schließung platzieren';

  @override
  String get closeStopMarketCta => 'Stop-Market-Schließung platzieren';

  @override
  String get closeStopLimitCta => 'Stop-Limit-Schließung platzieren';

  @override
  String get closeTakeMarketCta => 'Take-Market-Schließung platzieren';

  @override
  String get closeTakeLimitCta => 'Take-Limit-Schließung platzieren';

  @override
  String get closeTwapCta => 'TWAP-Schließung platzieren';

  @override
  String get closeTwapMinutes => 'Dauer (Minuten, 5–10080)';

  @override
  String get trailingClose => 'Schließen';

  @override
  String get trailingFollowsLowBuys =>
      'Folgt dem Tief und kauft, wenn der Preis um deinen Trailing-Abstand steigt.';

  @override
  String get trailingFollowsHighSells =>
      'Folgt dem Hoch und verkauft, wenn der Preis um deinen Trailing-Abstand fällt.';

  @override
  String get trailingDistance => 'Trailing-Abstand';

  @override
  String get trailingDistanceUsd => 'Abstand (USD)';

  @override
  String get trailingActivationPriceUsd => 'Aktivierungspreis (USD)';

  @override
  String get trailingPlace => 'Trailing Stop platzieren';

  @override
  String get hlOrdersEmpty =>
      'Keine offenen Aufträge.\nAufträge, die nicht sofort ausgeführt werden, erscheinen hier.';

  @override
  String get hlOrdersStop => 'Stop';

  @override
  String get hlOrdersReduceOnly => 'Nur reduzieren';

  @override
  String get hlOrdersTrailingStopMarket => 'Trailing-Stop-Market';

  @override
  String get hlNoHistoryYet => 'Noch kein Verlauf';

  @override
  String get hlClosePosition => 'Position schließen';

  @override
  String get hlLongsPayShorts => 'Longs zahlen Shorts';

  @override
  String get hlShortsPayLongs => 'Shorts zahlen Longs';

  @override
  String get hlChartEntry => 'Einstieg';

  @override
  String get hlChartLiq => 'Liq.';

  @override
  String hlChartYourEntry(String price) {
    return 'Dein Einstieg $price';
  }

  @override
  String hlChartLiquidationCaption(String price) {
    return 'Liquidation $price';
  }

  @override
  String get hlPositionYouPutIn => 'Dein Einsatz';

  @override
  String hlPositionLeverage(String leverage) {
    return '${leverage}x Hebel';
  }

  @override
  String get hlPositionNoLeverage => 'Kein Hebel';

  @override
  String hlPositionWorthNow(String amount) {
    return 'Jetzt $amount wert';
  }

  @override
  String hlPositionProfit(String amount, String percent) {
    return 'Gewinn $amount ($percent)';
  }

  @override
  String hlPositionLoss(String amount, String percent) {
    return 'Verlust $amount ($percent)';
  }

  @override
  String get hlChartTrail => 'Trail';

  @override
  String get hlChartStop => 'Stop';

  @override
  String get hlTakeProfit => 'Take-Profit';

  @override
  String get hlStopLoss => 'Stop-Loss';

  @override
  String get hlBuyLimit => 'Kauflimit';

  @override
  String get hlSellLimit => 'Verkaufslimit';

  @override
  String get hlOrderBookUnavailable => 'Orderbuch nicht verfügbar';

  @override
  String get hlOrderBook => 'Orderbuch';

  @override
  String get hlEmptyBook => 'Leeres Orderbuch';

  @override
  String get hlSpread => 'Spread';

  @override
  String get hlRecentTrades => 'Letzte Trades';

  @override
  String get hlWaitingNextTrade => 'Warte auf den nächsten Trade';

  @override
  String get hlMark => 'Mark';

  @override
  String get hlOpenInterest => 'Open Interest';

  @override
  String get hlFunding => 'Funding';

  @override
  String hlChartBoughtSize(String size) {
    return 'Gekauft $size';
  }

  @override
  String hlChartSoldSize(String size) {
    return 'Verkauft $size';
  }

  @override
  String get hlChartYouTraded => 'Hier gehandelt';

  @override
  String get hlChartYouBought => 'Hier gekauft';

  @override
  String get hlChartYouSold => 'Hier verkauft';

  @override
  String hlChartOpenedLong(String size) {
    return 'Long eröffnet $size';
  }

  @override
  String hlChartOpenedShort(String size) {
    return 'Short eröffnet $size';
  }

  @override
  String hlChartAddedLong(String size) {
    return 'Long aufgestockt $size';
  }

  @override
  String hlChartAddedShort(String size) {
    return 'Short aufgestockt $size';
  }

  @override
  String hlChartReducedLong(String size) {
    return 'Long reduziert $size';
  }

  @override
  String hlChartReducedShort(String size) {
    return 'Short reduziert $size';
  }

  @override
  String hlChartClosedLong(String size) {
    return 'Long geschlossen $size';
  }

  @override
  String hlChartClosedShort(String size) {
    return 'Short geschlossen $size';
  }

  @override
  String hlChartFlippedLong(String size) {
    return 'Auf Long gedreht $size';
  }

  @override
  String hlChartFlippedShort(String size) {
    return 'Auf Short gedreht $size';
  }

  @override
  String hlChartLiquidatedSize(String size) {
    return 'Liquidiert $size';
  }

  @override
  String get hlChartYouWentLong => 'Hier bist du long gegangen';

  @override
  String get hlChartYouWentShort => 'Hier bist du short gegangen';

  @override
  String get hlChartYouClosedHere => 'Hier geschlossen';

  @override
  String get hlWithdrawalsUnavailable =>
      'Auszahlungen sind vorübergehend nicht verfügbar. Versuche es später erneut.';

  @override
  String get hlNoMarketsNow => 'Gerade keine Märkte verfügbar';

  @override
  String hlChartFillTitle(String action, String coin, String price) {
    return '$action$coin zu $price';
  }

  @override
  String get ledgerSummaryOrder => 'Auftrag';

  @override
  String get ledgerSummaryReduceOnly => 'Nur reduzieren';

  @override
  String get ledgerSummaryTrailingDistance => 'Trailing-Abstand';

  @override
  String get ledgerSummaryActivation => 'Aktivierung';

  @override
  String get ledgerSummaryImmediately => 'Sofort';

  @override
  String get ledgerSummaryActivationFeeMax =>
      'Netzwerk-Aktivierungsgebühr (maximal)';

  @override
  String get ledgerActionMakeFundsAvailable =>
      'Geld zur Auszahlung verfügbar machen';

  @override
  String get ledgerActionWithdrawToBitcoin =>
      'Auf dein Ledger-Bitcoin-Wallet auszahlen';

  @override
  String ledgerTrailingStopSubtitle(String side, String size) {
    return '$side · Trailing Stop · $size';
  }

  @override
  String get ledgerFiveMinuteMarkets => '5-Minuten-Märkte';

  @override
  String get builderSetAmount => 'Betrag festlegen';

  @override
  String get builderOrderNotPlaced =>
      'Der Auftrag konnte nicht platziert werden.';

  @override
  String get builderBetNotPlaced =>
      'Die Prognose konnte nicht platziert werden.';

  @override
  String get builderMarketGone => 'Dieser Markt ist nicht mehr verfügbar.';

  @override
  String get builderStepBuild => 'Portfolio erstellen';

  @override
  String get builderStepAmounts => 'Beträge festlegen';

  @override
  String get builderStepReview => 'Prüfen und platzieren';

  @override
  String get builderClearSearch => 'Suche löschen';

  @override
  String get builderSearchCoinsStocks => 'Coins und Aktien suchen';

  @override
  String get builderNoMarketsNow => 'Gerade keine Märkte.';

  @override
  String get builderNoMarketsFound => 'Keine Märkte gefunden.';

  @override
  String get builderMarketsLoadFailed =>
      'Märkte konnten nicht geladen werden. Versuche es später erneut.';

  @override
  String get builderSelectMarkets => 'Märkte auswählen';

  @override
  String builderContinueSelected(int count) {
    return 'Weiter · $count ausgewählt';
  }

  @override
  String get builderChooseMarkets => 'Wähle Märkte für dein Portfolio.';

  @override
  String get builderReviewPortfolio => 'Portfolio prüfen';

  @override
  String builderEditAmountSemantics(String amount) {
    return 'Betrag bearbeiten, $amount';
  }

  @override
  String builderBuySpot(String coin) {
    return '$coin kaufen · Spot';
  }

  @override
  String get builderRemoveMarket => 'Markt entfernen';

  @override
  String builderFailedCount(int count) {
    return '$count fehlgeschlagen. Details siehe oben.';
  }

  @override
  String get builderAllPlaced => 'Alles wurde platziert.';

  @override
  String builderAddToContinue(String amount) {
    return 'Füge $amount hinzu, um fortzufahren.';
  }

  @override
  String builderPlacingProgress(int done, int total) {
    return 'Platziere $done von $total';
  }

  @override
  String builderDoneOfTotal(int done, int total) {
    return '$done von $total';
  }

  @override
  String builderDepositTo(String pool) {
    return 'Einzahlen auf $pool';
  }

  @override
  String builderPlacePredictions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Prognosen platzieren',
      one: '1 Prognose platzieren',
    );
    return '$_temp0';
  }

  @override
  String builderPlaceOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufträge platzieren',
      one: '1 Auftrag platzieren',
    );
    return '$_temp0';
  }

  @override
  String builderAvailableIn(String amount, String pool) {
    return '$amount verfügbar in $pool';
  }

  @override
  String get importEnterXpub => 'Bitte gib einen xPub ein';

  @override
  String get importInvalidXpub => 'Ungültiges Format für Extended Public Key';

  @override
  String importAlreadyImported(String name) {
    return 'Dieses Wallet ist bereits als „$name“ importiert';
  }

  @override
  String get importEnterAddress => 'Bitte gib eine Bitcoin-Adresse ein';

  @override
  String get importInvalidAddress => 'Ungültiges Bitcoin-Adressformat';

  @override
  String get pdfNotTaxShort =>
      'Kein Steuerdokument. Nur zur persönlichen Orientierung.';

  @override
  String pdfPage(String number) {
    return 'Seite $number';
  }

  @override
  String pdfPageOf(String number, String count) {
    return 'Seite $number von $count';
  }

  @override
  String get pdfTotalReceived => 'Insgesamt empfangen';

  @override
  String get pdfTotalSent => 'Insgesamt gesendet';

  @override
  String get pdfNetFlow => 'Nettofluss';

  @override
  String get pdfOpeningBalance => 'Anfangsbestand';

  @override
  String pdfBefore(String date) {
    return 'Vor $date';
  }

  @override
  String get pdfStartOfHistory => 'Beginn des Verlaufs';

  @override
  String get pdfClosingBalance => 'Endbestand';

  @override
  String get pdfOpeningPlusNet => 'Anfangsbestand plus Nettofluss';

  @override
  String get pdfFeesPaid => 'Gezahlte Gebühren';

  @override
  String pdfPlusVenueFees(String amount) {
    return 'Plus $amount Plattformgebühren';
  }

  @override
  String get pdfInvestingRealizedPnl => 'Realisierte G&V Investieren';

  @override
  String get pdfPredictionsNet => 'Prognosen netto';

  @override
  String get pdfSellsClaimsMinusBets =>
      'Verkäufe und Abholungen minus Prognosebeträge';

  @override
  String get pdfPredictionsClaimed => 'Abgeholte Prognosen';

  @override
  String pdfPlacedInBets(String amount) {
    return '$amount in Prognosen platziert';
  }

  @override
  String get pdfLargestTransaction => 'Größte Transaktion';

  @override
  String get pdfSummary => 'Zusammenfassung';

  @override
  String get pdfSummaryDesc =>
      'Summen des Zeitraums, Bestände, Gebühren und realisierte Ergebnisse';

  @override
  String get pdfYearlyBreakdown => 'Jahresübersicht';

  @override
  String get pdfYearlyDesc => 'Jahres- und Quartalssummen nach Kategorie';

  @override
  String get pdfPortfolioOverview => 'Portfolio-Übersicht';

  @override
  String get pdfPortfolioDesc =>
      'Wallet-Aufteilung und Verteilung der Transaktionsarten';

  @override
  String get pdfActivityAnalysis => 'Aktivitätsanalyse';

  @override
  String get pdfActivityDesc => 'Volumenmuster und Kennzahlen';

  @override
  String get pdfActivityLedger => 'Aktivitätsjournal';

  @override
  String get pdfLedgerDesc =>
      'Tabellen pro Plattform mit jedem Eintrag im Zeitraum';

  @override
  String get pdfActivityReport => 'Aktivitätsbericht';

  @override
  String pdfPeriodRange(String from, String to) {
    return '$from bis $to';
  }

  @override
  String get pdfGenerated => 'Erstellt';

  @override
  String get pdfWallets => 'Wallets';

  @override
  String get pdfTransactions => 'Transaktionen';

  @override
  String get pdfDays => 'Tage';

  @override
  String get pdfBtcPrice => 'BTC-Preis';

  @override
  String get pdfExecutiveSummary => 'Kurzfassung';

  @override
  String get pdfContents => 'Inhalt';

  @override
  String pdfCoversOne(String venue) {
    return 'Umfasst $venue.';
  }

  @override
  String pdfCoversMany(String list, String last) {
    return 'Umfasst $list und $last.';
  }

  @override
  String get pdfYear => 'Jahr';

  @override
  String get pdfReceived => 'Empfangen';

  @override
  String get pdfReceivedUsd => 'Empfangen (USD)';

  @override
  String get pdfSent => 'Gesendet';

  @override
  String get pdfSentUsd => 'Gesendet (USD)';

  @override
  String get pdfTxs => 'Txs';

  @override
  String get pdfCategory => 'Kategorie';

  @override
  String get pdfValueUsd => 'Wert (USD)';

  @override
  String get pdfShare => 'Anteil';

  @override
  String get pdfAnnualSummary => 'Jahreszusammenfassung';

  @override
  String pdfQuarterlyBreakdown(String year) {
    return 'Quartalsübersicht ($year)';
  }

  @override
  String get pdfCategoryBreakdown => 'Übersicht nach Kategorie';

  @override
  String get pdfNotTaxTitle => 'Kein Steuerdokument';

  @override
  String get pdfTaxAdvice =>
      'Wende dich an eine qualifizierte Steuerberatung, um die Meldepflichten in deinem Land zu klären. Die angezeigten Transaktionswerte entsprechen eventuell nicht dem exakten Fiat-Wert zum Zeitpunkt der jeweiligen Transaktion.';

  @override
  String get pdfNoActivity => 'Keine Aktivität';

  @override
  String get pdfNet => 'Netto';

  @override
  String get pdfWallet => 'Wallet';

  @override
  String pdfAsOf(String date) {
    return 'Stand: $date';
  }

  @override
  String get pdfWalletAllocation => 'Wallet-Aufteilung';

  @override
  String get pdfTransactionTypes => 'Transaktionsarten';

  @override
  String get pdfWalletBreakdown => 'Übersicht nach Wallet';

  @override
  String get pdfType => 'Typ';

  @override
  String get pdfBalance => 'Bestand';

  @override
  String get pdfAllocation => 'Aufteilung';

  @override
  String get pdfWalletTracked => 'Beobachtet';

  @override
  String get pdfWalletHardware => 'Hardware';

  @override
  String get pdfWalletWatchOnly => 'Watch-only';

  @override
  String get pdfWalletStandard => 'Standard';

  @override
  String get pdfKeyMetrics => 'Kennzahlen';

  @override
  String get pdfMostActiveWallet => 'Aktivstes Wallet';

  @override
  String get pdfMostActiveMonth => 'Aktivster Monat';

  @override
  String get pdfLargestReceive => 'Größter Empfang';

  @override
  String get pdfLargestSend => 'Größter Versand';

  @override
  String get pdfMedianTx => 'Median-Tx-Größe';

  @override
  String get pdfActiveMonths => 'Aktive Monate';

  @override
  String get pdfActivityByDay => 'Aktivität nach Wochentag';

  @override
  String pdfLedgerIntro(String from, String to) {
    return '$from bis $to. Swap- und Bankaufträge zeigen beide Assets. Ihre Abwicklungsüberweisungen erscheinen separat.';
  }

  @override
  String get pdfLedgerContinued => 'Aktivitätsjournal (Fortsetzung)';

  @override
  String get pdfDate => 'Datum';

  @override
  String get pdfMarket => 'Markt';

  @override
  String get pdfDetails => 'Details';

  @override
  String get pdfAmountUsd => 'Betrag (USD)';

  @override
  String get pdfAmount => 'Betrag';

  @override
  String get pdfRealizedPnl => 'Realisierte G&V';

  @override
  String get pdfFiatUsd => 'Fiat (USD)';

  @override
  String get pdfFee => 'Gebühr';

  @override
  String get pdfStatus => 'Status';

  @override
  String get pdfNoBalanceData => 'Keine Bestandsdaten';

  @override
  String get pdfWeekdaysShort => 'Mo,Di,Mi,Do,Fr,Sa,So';

  @override
  String get pdfVenueInvesting => 'Investieren (Hyperliquid)';

  @override
  String get pdfVenuePredictions => 'Prognosen (Polymarket)';

  @override
  String get pdfOther => 'Sonstiges';

  @override
  String pdfRowSent(String rail) {
    return '$rail gesendet';
  }

  @override
  String pdfRowReceived(String rail) {
    return '$rail empfangen';
  }

  @override
  String pdfRowPurchase(String provider) {
    return '$provider-Kauf';
  }

  @override
  String pdfRowSwap(String provider) {
    return '$provider-Swap';
  }

  @override
  String get pdfRowUnclaimedDeposit => 'Nicht abgeholte Einzahlung';

  @override
  String get pdfRowBankPurchase => 'Bankkauf';

  @override
  String get pdfRowBankWithdrawal => 'Bankauszahlung';

  @override
  String get pdfRowBitcoinDeposit => 'Bitcoin-Einzahlung';

  @override
  String get pdfRowPredictionsReceived => 'Prognosen empfangen';

  @override
  String get pdfRowPredictionsDeposit => 'Prognosen-Einzahlung';

  @override
  String get pdfRowPredictionsWithdrawal => 'Prognosen-Auszahlung';

  @override
  String get pdfRowPredictionsBuy => 'Prognosen-Kauf';

  @override
  String get pdfRowPredictionsSell => 'Prognosen-Verkauf';

  @override
  String get pdfRowPredictionsClaim => 'Prognosen-Abholung';

  @override
  String get pdfCatExchange => 'Tausch';

  @override
  String get pdfStatusConfirmed => 'Bestätigt';

  @override
  String get pdfStatusPending => 'Ausstehend';

  @override
  String get pdfStatusUnclaimed => 'Nicht abgeholt';

  @override
  String get pdfStatusCompleted => 'Abgeschlossen';

  @override
  String get pdfStatusFilled => 'Ausgeführt';

  @override
  String get pdfStatusFailed => 'Fehlgeschlagen';

  @override
  String pdfFillsFees(int count, String fees) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Ausführungen',
      one: '1 Ausführung',
    );
    return '$_temp0, $fees Gebühren';
  }

  @override
  String pdfEntriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge',
      one: '1 Eintrag',
    );
    return '$_temp0';
  }

  @override
  String pdfBtcPriceSuffix(String price) {
    return '. BTC-Preis $price';
  }

  @override
  String pdfTxCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Txs',
      one: '1 Tx',
    );
    return '$_temp0';
  }

  @override
  String pdfEntriesNet(String entries, String net) {
    return '$entries, netto $net';
  }

  @override
  String get pdfDisclaimer =>
      'Dieser Bericht dient nur der persönlichen Orientierung. Er ist kein Steuerdokument und kann unvollständig oder ungenau sein.';

  @override
  String pdfShareSubject(String disclaimer) {
    return 'kute Aktivitätsbericht. $disclaimer';
  }

  @override
  String get hlChartRangeMax => 'Max';

  @override
  String get hlBookPrice => 'Preis';

  @override
  String get hlBookSize => 'Größe';

  @override
  String get hl24hHigh => '24h-Hoch';

  @override
  String get hl24hLow => '24h-Tief';

  @override
  String get hl24hVolume => '24h-Volumen';

  @override
  String hlFundingIn(int minutes) {
    return 'in $minutes Min.';
  }

  @override
  String hlFundingRateLine(String payer, String hourly, String annual) {
    return '$payer $hourly/Std. (≈ $annual annualisiert)';
  }

  @override
  String get chartIndFundingNote => 'Zahlungen zwischen Long und Short';

  @override
  String chartFundingNow(String hourly, String annual, String countdown) {
    return '$hourly/Std. (≈ $annual annualisiert) · $countdown';
  }

  @override
  String chartFundingCumulative(String value) {
    return 'Kumuliert $value';
  }

  @override
  String get chartFundingEmpty => 'Kein Funding für diese Tage';

  @override
  String get chartFundingError => 'Funding konnte nicht geladen werden';

  @override
  String get hlWideSpreadAck =>
      'Mir ist bewusst, dass dieser Markt gerade einen sehr großen Spread hat.';

  @override
  String hlTwapOver(String size, int minutes) {
    return 'TWAP · $size über $minutes Min.';
  }

  @override
  String get ledgerNoPositionsYet => 'Noch keine Positionen';

  @override
  String get pdfFooterTagline => 'kute. Bitcoin-Wallet in Selbstverwahrung.';

  @override
  String get psbtShareText => 'Signiere diese Transaktion';

  @override
  String get usdSendAddressUnsupported =>
      'An diese Adresse können keine Dollar gesendet werden.';

  @override
  String get usdSendConvertedFromDollars => 'Aus deinen Dollar umgewandelt';

  @override
  String get polyPillTrending => 'Im Trend';

  @override
  String get polyPillBreaking => 'Aktuell';

  @override
  String get polyPillNew => 'Neu';

  @override
  String get polyPillLive => 'Live';

  @override
  String get polyPillPolitics => 'Politik';

  @override
  String get polyPillSports => 'Sport';

  @override
  String get polyPillCrypto => 'Krypto';

  @override
  String get polyPillEconomy => 'Wirtschaft';

  @override
  String get polyPillWorld => 'Welt';

  @override
  String get polyPillMore => 'Mehr';

  @override
  String get polySubAll => 'Alle';

  @override
  String get polySub5m => '5 Min.';

  @override
  String get polySub15m => '15 Min.';

  @override
  String get polySub1h => '1 Stunde';

  @override
  String get polySub4h => '4 Stunden';

  @override
  String get polySubDaily => 'Täglich';

  @override
  String get polySubWeekly => 'Wöchentlich';

  @override
  String get polySubMonthly => 'Monatlich';

  @override
  String get polySubYearly => 'Jährlich';

  @override
  String get polySubPreMarket => 'Vorbörse';

  @override
  String get polySubFutures => 'Futures';

  @override
  String get polySubFinance => 'Finanzen';

  @override
  String get polyPillEsports => 'E-Sport';

  @override
  String get polyPillGeopolitics => 'Geopolitik';

  @override
  String get polyPillTech => 'Tech';

  @override
  String get polyPillCulture => 'Kultur';

  @override
  String get polyPillWeather => 'Wetter';

  @override
  String get polyPillMentions => 'Erwähnungen';

  @override
  String get polyPillElections => 'Wahlen';

  @override
  String get polyPillArt => 'Kunst';

  @override
  String get polySubTargets => 'Ziele';

  @override
  String get polySubInstitutions => 'Institutionen';

  @override
  String get polySubIndustry => 'Branche';

  @override
  String get polySubProtocolMetrics => 'Protokoll-Kennzahlen';

  @override
  String get polySubStocks => 'Aktien';

  @override
  String get polySubEarnings => 'Quartalszahlen';

  @override
  String get polySubIndices => 'Indizes';

  @override
  String get polySubCommodities => 'Rohstoffe';

  @override
  String get polySubForex => 'Devisen';

  @override
  String get polySubPrivates => 'Private Unternehmen';

  @override
  String get polySubAcquisitions => 'Übernahmen';

  @override
  String get polySubIpos => 'Börsengänge';

  @override
  String get polySubFedRates => 'Fed-Zinsen';

  @override
  String get polySubPredictionMarkets => 'Prognosemärkte';

  @override
  String get polySubTreasuries => 'Staatsanleihen';

  @override
  String get polySubKpis => 'KPIs';

  @override
  String get polySubTemperature => 'Temperatur';

  @override
  String get polySubPrecipitation => 'Niederschlag';

  @override
  String get polySubDrought => 'Dürre';

  @override
  String get polySubGlobal => 'Global';

  @override
  String get polySubTornadoes => 'Tornados';

  @override
  String get polySubHurricanes => 'Hurrikans';

  @override
  String get polySubEarthquakes => 'Erdbeben';

  @override
  String get polySubVolcanoes => 'Vulkane';

  @override
  String get polySubPandemics => 'Pandemien';

  @override
  String get polySportSoccer => 'Fußball';

  @override
  String get polySportTennis => 'Tennis';

  @override
  String get polySportCricket => 'Cricket';

  @override
  String get polySportBasketball => 'Basketball';

  @override
  String get polySportBaseball => 'Baseball';

  @override
  String get polySportFootball => 'American Football';

  @override
  String get polySportHockey => 'Eishockey';

  @override
  String get polySportRugby => 'Rugby';

  @override
  String get polySportTableTennis => 'Tischtennis';

  @override
  String get polySportDarts => 'Darts';

  @override
  String get polySportVolleyball => 'Volleyball';

  @override
  String get polySportHandball => 'Handball';

  @override
  String get polySportGolf => 'Golf';

  @override
  String get polySportCombat => 'Kampfsport';

  @override
  String get polySportMotorsports => 'Motorsport';

  @override
  String get polySportCycling => 'Radsport';

  @override
  String get polySportChess => 'Schach';

  @override
  String get polyDayTomorrow => 'Morgen';

  @override
  String get polyMoreTitle => 'Alle Kategorien';

  @override
  String get polyStatsTitle => 'Statistiken';

  @override
  String get polyStatEnds => 'Endet';

  @override
  String get polyStatEnded => 'Beendet';

  @override
  String get polyRulesAndResolution => 'Regeln und Entscheidung';

  @override
  String polyCardMoveToday(String move) {
    return '$move heute';
  }

  @override
  String polyCardMoreOutcomes(int count) {
    return '+$count weitere';
  }

  @override
  String polyCardMarkets(int count) {
    return '$count Märkte';
  }

  @override
  String polyCardVolume(String amount) {
    return '$amount Vol.';
  }

  @override
  String get polyCountSoFar => 'Bisheriger Stand';

  @override
  String get polyCountNow => 'Jetzt';

  @override
  String get polyMapRepublican => 'Republikanisch';

  @override
  String get polyMapDemocratic => 'Demokratisch';

  @override
  String get polyMapIndependent => 'Unabhängig';

  @override
  String get polyMapNotRepublican => 'Nicht republikanisch';

  @override
  String get polyMapNotDemocratic => 'Nicht demokratisch';

  @override
  String polyMapRepublicansFavoured(int count, int total) {
    return 'Republikaner vorn in $count von $total Staaten';
  }

  @override
  String polyMapDemocratsFavoured(int count, int total) {
    return 'Demokraten vorn in $count von $total Staaten';
  }

  @override
  String polyMapYesLeads(int count, int total) {
    return 'Ja vorn in $count von $total Staaten';
  }

  @override
  String get polyMapNoMarket => 'Kein offener Markt';

  @override
  String get polyMapChanceOfYes => 'Chance auf Ja';

  @override
  String get polyMapTapToBuild =>
      'Tippe auf die Staaten, um deine Karte zu bauen';

  @override
  String get polyMapMostLikely => 'Wahrscheinlichste Karte';

  @override
  String get polyMapYourMap => 'Deine Karte';

  @override
  String get polyMapNoSuchMap => 'Kein Markt für diese Karte';

  @override
  String get polyMapBackToMostLikely => 'Zurück zur wahrscheinlichsten Karte';

  @override
  String polyMapStatePick(String state, String side) {
    return '$state: $side auf deiner Karte';
  }

  @override
  String get polyPillWatchlist => 'Watchlist';

  @override
  String get polyWatchlistAdd => 'Zur Watchlist hinzufügen';

  @override
  String get polyWatchlistRemove => 'Von der Watchlist entfernen';

  @override
  String get hlWatchlistCreate => 'Watchlist erstellen';

  @override
  String get hlWatchlistCreateHint =>
      'Wähle die Märkte, denen du folgst. Investieren öffnet mit ihnen.';

  @override
  String get livestreamInMiniPlayer => 'Läuft im Mini-Player';

  @override
  String polyLivePossession(String team) {
    return '$team hat den Ball';
  }

  @override
  String get polyMomentumTitle => 'Momentum';

  @override
  String polyPressureLabel(String team) {
    return 'Druck: $team';
  }

  @override
  String polyPressureCaption(String points, String minutes) {
    return 'Nur aus den Marktpreisen abgeleitet: Siegchance um $points Punkte in $minutes Min. gestiegen, ohne Änderung des Spielstands.';
  }

  @override
  String polyPressureCaptionTotals(String points, String minutes) {
    return 'Nur aus den Marktpreisen abgeleitet: Siegchance um $points Punkte in $minutes Min. gestiegen, ohne Änderung des Spielstands. Auch der Über-Preis steigt.';
  }

  @override
  String polyMapsEarlier(String score) {
    return 'Frühere Maps $score';
  }

  @override
  String get polyGameMoneyline => 'Sieger';

  @override
  String get polyGameSpread => 'Spread';

  @override
  String get polyGameTotal => 'Gesamt';

  @override
  String get polyMoreMarkets => 'Weitere Märkte';

  @override
  String get polyGroupHalves => 'Halbzeiten';

  @override
  String get polyGroupQuarters => 'Viertel';

  @override
  String get polySubStreams => 'Streams';

  @override
  String polyGameInPlayDelay(String seconds) {
    return 'Während das Spiel live ist, warten Aufträge $seconds s, bevor sie ins Orderbuch gelangen.';
  }

  @override
  String get polyMarkerGoal => 'Tor';

  @override
  String get polyMarkerTouchdown => 'TD';

  @override
  String get polyMarkerFieldGoal => 'FG';

  @override
  String get polyMarkerScore => 'Punkte';

  @override
  String get polyMarkerCorrection => 'Spielstand korrigiert';

  @override
  String get polyMarkerFinal => 'Endstand';

  @override
  String polyMarkerFinalOn(String date) {
    return 'Endstand · $date';
  }

  @override
  String polyKickoffToday(String time) {
    return 'Heute $time';
  }

  @override
  String polyKickoffTomorrow(String time) {
    return 'Morgen $time';
  }

  @override
  String polyPosEndsTodayAt(String time) {
    return 'Endet heute um $time';
  }

  @override
  String polyPosEndsTomorrowAt(String time) {
    return 'Endet morgen um $time';
  }

  @override
  String polyKickoffStartsInMinutes(int minutes) {
    return 'Beginnt in $minutes Min.';
  }

  @override
  String get polyMarkerHalfTime => 'Halbzeit';

  @override
  String get polyMarkerSecondHalf => '2. Halbzeit';

  @override
  String get polyMarkerFullTime => 'Spielende';

  @override
  String polyMarkerSet(String number) {
    return 'Satz $number';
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
    return 'Map $number an $team';
  }

  @override
  String polyMarkerApprox(String label) {
    return '$label (Zeit ungefähr)';
  }

  @override
  String get livestreamMiniPlayer => 'Mini-Player';

  @override
  String livestreamOnHost(String host) {
    return 'Live auf $host';
  }

  @override
  String livestreamNowPlaying(String title) {
    return 'Läuft gerade: $title';
  }

  @override
  String get hlPillTrending => 'Im Trend';

  @override
  String get hlKindAll => 'Alle';

  @override
  String get comboCombineTitle => 'Zu einer Prognose kombinieren';

  @override
  String get comboCombineSubtitle =>
      'Ein Betrag. Jeder Teil muss gewinnen, dafür gibt es eine höhere Auszahlung.';

  @override
  String get comboStake => 'Betrag';

  @override
  String get comboGettingPrice => 'Preis wird abgerufen';

  @override
  String get comboPaysIfAllWin => 'Zahlt aus, wenn jeder Teil gewinnt';

  @override
  String get comboMultiplier => 'Multiplikator';

  @override
  String comboPriceValidFor(int seconds) {
    return 'Preis gültig für $seconds s';
  }

  @override
  String get comboRefreshingPrice => 'Preis wird aktualisiert';

  @override
  String get comboGetNewPrice => 'Neuen Preis abrufen';

  @override
  String get comboNoPrice =>
      'Gerade kein Preis für diese Kombi. Versuche einen anderen Betrag oder andere Teile.';

  @override
  String get comboPriceFailed =>
      'Es konnte kein Preis abgerufen werden. Versuche es erneut.';

  @override
  String get comboTooManyPrices =>
      'Zu viele Preisanfragen. Warte eine Minute und versuche es erneut.';

  @override
  String get comboPlace => 'Kombi platzieren';

  @override
  String get comboPlaced => 'Kombi platziert';

  @override
  String comboPlacedBody(String amount) {
    return 'Zahlt $amount aus, wenn jeder Teil gewinnt.';
  }

  @override
  String get comboSettling =>
      'Deine Kombi wird abgerechnet. Wir prüfen weiter.';

  @override
  String get comboDeclined =>
      'Der Preis wurde zurückgezogen, bevor deine Kombi ausgeführt wurde. Es wurde nichts ausgegeben.';

  @override
  String get comboPriceChanged =>
      'Der Preis hat sich geändert. Prüfe den neuen Preis und bestätige erneut.';

  @override
  String get comboStillSettling =>
      'Eine frühere Kombi wird noch abgerechnet. Versuche es gleich noch einmal.';

  @override
  String comboLegsLabel(int count) {
    return 'Kombi · $count Teile';
  }

  @override
  String stepUpReasonCombo(int count) {
    return 'Deine Kombi mit $count Teilen bestätigen';
  }

  @override
  String get stepUpReasonComboClose => 'Schließen deiner Kombi bestätigen';

  @override
  String get combosTitle => 'Kombis';

  @override
  String get comboPotentialPayout => 'Mögliche Auszahlung';

  @override
  String get comboEstimatedValue => 'Gesch. Wert';

  @override
  String get comboEstimateNote =>
      'Schätzung aus den Preisen der Teile. Der genaue Preis wird beim Schließen angezeigt.';

  @override
  String comboLegsSettled(int settled, int total) {
    return '$settled von $total Teilen abgerechnet';
  }

  @override
  String get comboLegWon => 'Gewonnen';

  @override
  String get comboLegLost => 'Verloren';

  @override
  String get comboLegOpen => 'Offen';

  @override
  String get comboLegVoid => 'Ungültig';

  @override
  String get comboLegs => 'Teile';

  @override
  String get comboChartEstimate => 'Geschätzter Wert im Zeitverlauf';

  @override
  String get comboChartUnavailable => 'Noch kein Chart für diese Kombi';

  @override
  String get comboClose => 'Kombi schließen';

  @override
  String comboCloseFor(String amount) {
    return 'Du erhältst $amount';
  }

  @override
  String get comboCloseExact => 'Genauer Betrag nach Gebühren';

  @override
  String comboClosed(String amount) {
    return 'Kombi für $amount geschlossen';
  }

  @override
  String get comboNoBuyers =>
      'Gerade kauft niemand diese Kombi. Versuche es später erneut.';

  @override
  String comboClaim(String amount) {
    return '$amount abholen';
  }

  @override
  String get comboLost => 'Diese Kombi hat verloren';

  @override
  String get hlOrdersEndedTitle => 'Von Hyperliquid beendet';

  @override
  String get hlOrderEndedMargin =>
      'Storniert: Es gab nicht genug Margin, um ihn offen zu halten.';

  @override
  String get hlOrderEndedReduceOnly =>
      'Storniert: Er konnte nur eine Position verkleinern, die es nicht mehr gibt.';

  @override
  String get hlOrderEndedSibling =>
      'Storniert: Sein Take-Profit- oder Stop-Loss-Gegenstück wurde ausgeführt.';

  @override
  String get hlOrderEndedOiCap =>
      'Storniert: Dieser Markt hat sein Open-Interest-Limit erreicht.';

  @override
  String get hlOrderEndedDelisted => 'Storniert: Dieser Markt wurde delistet.';

  @override
  String get hlOrderEndedLiquidated =>
      'Storniert: Die Position wurde liquidiert.';

  @override
  String get hlOrderEndedSelfTrade =>
      'Storniert: Er hätte gegen einen anderen deiner Aufträge gehandelt.';

  @override
  String get hlOrderEndedScheduled =>
      'Durch eine geplante Stornierung storniert.';

  @override
  String get hlOrderEndedTriggered =>
      'Ausgelöst: Der Preis wurde erreicht und der Auftrag gesendet.';

  @override
  String get hlOrderEndedRejected => 'Von Hyperliquid abgelehnt.';

  @override
  String get hlOrderEndedOther => 'Von Hyperliquid beendet.';

  @override
  String hlBannerFilled(String coin) {
    return '$coin-Auftrag ausgeführt';
  }

  @override
  String hlBannerTakeProfit(String coin) {
    return '$coin-Take-Profit ausgelöst';
  }

  @override
  String hlBannerStopLoss(String coin) {
    return '$coin-Stop-Loss ausgelöst';
  }

  @override
  String hlBannerTriggered(String coin) {
    return '$coin-Trigger-Auftrag gesendet';
  }

  @override
  String hlBannerLiquidated(String coin) {
    return 'Deine $coin-Position wurde liquidiert';
  }

  @override
  String hlBannerLiquidationRisk(String coin, String distance, String price) {
    return '$coin ist $distance von seinem Liquidationspreis ($price) entfernt. Füge Margin hinzu oder reduziere die Position.';
  }

  @override
  String hlBannerFunding(String coin, String amount) {
    return '$coin-Funding ist hoch: Deine Position zahlt etwa $amount pro Tag.';
  }

  @override
  String hlBannerOrderCancelled(String coin, String reason) {
    return '$coin-Auftrag: $reason';
  }

  @override
  String hlNextFundingPay(String time, String amount) {
    return 'Nächstes Funding in $time: Du zahlst etwa $amount';
  }

  @override
  String hlNextFundingReceive(String time, String amount) {
    return 'Nächstes Funding in $time: Du erhältst etwa $amount';
  }

  @override
  String hlMinutesShort(int count) {
    return '$count Min.';
  }

  @override
  String hlBannerTakeProfitNear(String coin, String distance, String price) {
    return '$coin ist $distance von deinem Take-Profit-Preis ($price) entfernt.';
  }

  @override
  String hlBannerStopLossNear(String coin, String distance, String price) {
    return '$coin ist $distance von deinem Stop-Loss-Preis ($price) entfernt.';
  }

  @override
  String get hlLayerPressure => 'Kauf-/Verkaufsdruck';

  @override
  String get hlLayerPressureNote =>
      'Anteil gekauft und verkauft in den letzten 5 Minuten';

  @override
  String get hlLayerBigTrades => 'Große Trades';

  @override
  String get hlLayerBigTradesNote =>
      'Ungewöhnlich große Trades seit dem Öffnen des Charts';

  @override
  String get hlLayerOi => 'Open-Interest-Signal';

  @override
  String get hlLayerOiNote =>
      'Wird nach 10 Minuten im Chart angezeigt, wenn es sich stark bewegt';

  @override
  String get hlLayerCrowd => 'Prognosen-Level';

  @override
  String get hlLayerCrowdNote =>
      'Wahrscheinlichkeit, einen Preis zu erreichen, aus Prognosen';

  @override
  String get hlLayerMacro => 'Fed- und Inflationstermine';

  @override
  String get hlLayerMacroNote =>
      'Nächste Fed-Entscheidung und US-Inflationsbericht';

  @override
  String hlChartCrowdLevel(String percent, String date) {
    return '$percent bis $date';
  }

  @override
  String get hlChartFedDecision => 'Fed-Entscheidung';

  @override
  String get hlChartUsInflation => 'US-Inflation';

  @override
  String hlChartOiRising(String percent, int minutes) {
    return 'Open Interest steigt: $percent in $minutes Min.';
  }

  @override
  String hlChartOiFalling(String percent, int minutes) {
    return 'Open Interest fällt: $percent in $minutes Min.';
  }

  @override
  String get hlMarginAdd => 'Margin hinzufügen';

  @override
  String get hlMarginRemove => 'Margin entfernen';

  @override
  String get hlMarginAddExplain =>
      'Mehr Margin schiebt den Liquidationspreis weiter weg. Sie kommt aus deinem verfügbaren Cash.';

  @override
  String get hlMarginRemoveExplain =>
      'Weniger Margin rückt den Liquidationspreis näher. Sie geht zurück in dein verfügbares Cash.';

  @override
  String hlMarginCanAdd(String amount) {
    return 'Verfügbar: $amount';
  }

  @override
  String hlMarginCanRemove(String amount) {
    return 'Entfernbar: $amount';
  }

  @override
  String get hlMarginLeverageAfter => 'Hebel danach';

  @override
  String get hlMarginTooMuch => 'Das ist mehr, als du verschieben kannst.';

  @override
  String get hlMarginAdded => 'Margin hinzugefügt';

  @override
  String get hlMarginRemoved => 'Margin entfernt';

  @override
  String hlMarginStepUp(String coin) {
    return 'Margin für $coin ändern';
  }

  @override
  String get hlPositionMoney => 'Dein Geld in der Position';

  @override
  String get hlIfYouCloseNow => 'Wenn du jetzt schließt';

  @override
  String get hlMargin => 'Margin';

  @override
  String get hlPositionSizeExplain =>
      'Die Positionsgröße ist der Betrag, den dein Hebel bewegt, nicht dein Geld. Beim Schließen bekommst du deine Margin plus Gewinn oder Verlust zurück.';

  @override
  String get hlLiquidation => 'Liquidation';

  @override
  String hlLiqAway(String percent) {
    return '$percent entfernt';
  }

  @override
  String get hlNoLiquidationPrice => 'Kein Liquidationspreis';

  @override
  String get hlMarginModeAdd => 'Hinzufügen';

  @override
  String get hlMarginModeRemove => 'Entfernen';

  @override
  String hlMarginAddTitle(String coin) {
    return 'Margin zu $coin hinzufügen';
  }

  @override
  String hlMarginRemoveTitle(String coin) {
    return 'Margin von $coin entfernen';
  }

  @override
  String hlMarginAddSummary(String amount) {
    return 'Fügt dieser Position $amount aus deinem Investieren-Guthaben hinzu.';
  }

  @override
  String hlMarginRemoveSummary(String amount) {
    return 'Nimmt $amount aus dieser Position zurück in dein Investieren-Guthaben.';
  }

  @override
  String hlMarginLiqMoves(String from, String to) {
    return 'Der Liquidationspreis geht von $from auf $to.';
  }

  @override
  String hlMarginCashMoves(String from, String to) {
    return 'Dein Investieren-Guthaben geht von $from auf $to.';
  }

  @override
  String hlSlipChangesPosition(String coin) {
    return 'Das ändert auch den Hebel und den Margin-Modus deiner offenen $coin-Position.';
  }

  @override
  String hlSlipOiCapWarning(String coin) {
    return '$coin ist an seinem Open-Interest-Limit. Aufträge, die eine Position vergrößern, werden eventuell abgelehnt. Reduzieren oder Schließen funktioniert weiterhin.';
  }

  @override
  String get hlRejectTick =>
      'Der Preis passt nicht zu den Preisschritten dieses Marktes. Versuche einen runderen Preis.';

  @override
  String get hlRejectMinNotional =>
      'Aufträge müssen mindestens 10 \$ wert sein.';

  @override
  String get hlRejectReduceOnly =>
      'Dieser Auftrag kann deine Position nur verkleinern, hätte sie aber vergrößert. Die Position ist eventuell schon geschlossen.';

  @override
  String get hlRejectPostOnly =>
      'Ein Post-only-Auftrag kann nicht sofort handeln. Setze den Preis weiter vom Markt weg.';

  @override
  String get hlRejectNoLiquidity =>
      'Zu diesem Preis gab es niemanden zum Handeln. Versuche es erneut oder erlaube mehr Slippage.';

  @override
  String get hlRejectTpsl =>
      'Der Take-Profit- oder Stop-Loss-Preis liegt auf der falschen Seite des aktuellen Preises.';

  @override
  String get hlRejectOiCap =>
      'Dieser Markt ist an seinem Open-Interest-Limit, daher ist das Vergrößern von Positionen pausiert. Reduzieren oder Schließen ist weiterhin möglich.';

  @override
  String get hlRejectOracle =>
      'Dieser Preis ist zu weit vom Marktpreis entfernt.';

  @override
  String amountMinimumInline(String amount) {
    return 'Minimum $amount';
  }

  @override
  String get salSource => 'Quelle';

  @override
  String get portfolioStatVolume => 'Gehandeltes Volumen';

  @override
  String get portfolioStatTrades => 'Trades';

  @override
  String get investingDeposit => 'Einzahlung für Investieren';

  @override
  String get predictionsDeposit => 'Einzahlung für Prognosen';

  @override
  String get walletActionsTitle => 'Finanz-Hub';

  @override
  String portfolioCategoryShare(String percent) {
    return '$percent vom Gesamtbetrag';
  }

  @override
  String get shareHeaderLabel => 'An einen Freund senden';

  @override
  String get bragPositionAction => 'Mit dieser Position angeben';

  @override
  String get bragPositionActionSub => 'Eine Karte mit deinem Ergebnis';

  @override
  String get bragPortfolioAction => 'Mit deinem Portfolio angeben';

  @override
  String get bragBarLabel => 'Teilen und angeben';

  @override
  String get bragPortfolioBarLabel => 'Portfolio teilen';

  @override
  String get bragPnlBarLabel => 'Gewinne teilen';

  @override
  String get bragMyPnl => 'Meine Gewinne';

  @override
  String bragShareText(String title, String link) {
    return '$title auf Kute $link';
  }

  @override
  String get bragMyPortfolio => 'Mein Portfolio';

  @override
  String bragHoldingsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count weitere',
      one: '+$count weitere',
    );
    return '$_temp0';
  }

  @override
  String get bragCodeLabel => 'Code';

  @override
  String get bragSinceYouBought => 'Seit dem Kauf';

  @override
  String get bragAboutIt => 'Damit angeben';

  @override
  String get positionShareCardSub => 'Sende den Markt oder zeig dein Ergebnis';

  @override
  String get recoverYourAccountTitle => 'Konto wiederherstellen';

  @override
  String get barNeedAmount => 'Betrag eingeben';

  @override
  String get barNeedLowerAmount => 'Betrag verringern';

  @override
  String get barNeedRaiseAmount => 'Betrag erhöhen';

  @override
  String get barNeedRecipient => 'Empfänger hinzufügen';

  @override
  String get barNeedNetwork => 'Netzwerk wählen';

  @override
  String get barNeedCoin => 'Coin wählen';

  @override
  String get barNeedAddress => 'Adresse einfügen';

  @override
  String get barNeedValidAddress => 'Adresse prüfen';

  @override
  String get barNeedTick => 'Kästchen ankreuzen, um fortzufahren';

  @override
  String get barNeedPin => 'Gib deine 6-stellige PIN ein';

  @override
  String get barNeedPinAgain => 'PIN erneut eingeben';

  @override
  String get barNeedPinCreate => 'Erstellen';

  @override
  String get barNeedName => 'Namen eingeben';

  @override
  String get barNeedCode => 'Code eingeben';

  @override
  String get barNeedPhrase => 'Gib deine 12 Wörter ein';

  @override
  String get passkeyChoiceHaveWallet => 'Ich habe schon ein Wallet';

  @override
  String get startLogIn => 'Anmelden';

  @override
  String get logInChoiceDescription => 'Wähle, wie du dein Wallet öffnest.';

  @override
  String get logInWithWords => 'Deine 12 Wörter verwenden';

  @override
  String get barNeedPublicKey => 'Öffentlichen Schlüssel einfügen';

  @override
  String get barNeedNote => 'Notiz schreiben';

  @override
  String get barNeedFee => 'Gebühr wählen';

  @override
  String get barNeedPrice => 'Preis wird abgerufen…';

  @override
  String get barNeedOption => 'Option wählen';

  @override
  String get barNeedWallet => 'Wallet wählen';

  @override
  String get barNeedCheckAmount => 'Betrag prüfen';

  @override
  String get barNeedWait => 'Einen Moment…';

  @override
  String get searchPredictionsOrManageAi =>
      'Prognosen suchen oder mit KI verwalten';

  @override
  String get searchInvestmentsOrManageAi =>
      'Investitionen suchen, mit KI verwalten';

  @override
  String get searchOrManageAi => 'Suche oder verwalte mit KI';

  @override
  String get connectOwnAiTitle => 'Eigene KI verbinden';

  @override
  String get connectOwnAiSubtitle =>
      'Lass Claude, ChatGPT oder Grok dein Wallet verwalten';

  @override
  String get financialHubAndSettings => 'Finanz-Hub und Einstellungen';

  @override
  String get portfolioStatsActive => 'Aktiv';

  @override
  String get portfolioStatsHistoric => 'Verlauf';

  @override
  String get portfolioStatAtStake => 'Eingesetzter Betrag';

  @override
  String get portfolioProfitLoss => 'Gewinne';

  @override
  String slipCtaAddTo(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Long aufstocken · $amount',
        'other': 'Short aufstocken · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaReduce(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Long reduzieren · $amount',
        'other': 'Short reduzieren · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaClose(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Long schließen',
        'other': 'Short schließen',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaFlip(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Zu Long drehen · $amount',
        'other': 'Zu Short drehen · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionAdds(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Du hältst einen Long von $size $coin — das stockt ihn auf',
        'other': 'Du hältst einen Short von $size $coin — das stockt ihn auf',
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
            'Du hältst einen Long von $size $coin — das reduziert ihn auf $remaining $coin',
        'other':
            'Du hältst einen Short von $size $coin — das reduziert ihn auf $remaining $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionCloses(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Du hältst einen Long von $size $coin — das schließt ihn',
        'other': 'Du hältst einen Short von $size $coin — das schließt ihn',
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
            'Du hältst einen Long von $size $coin — das schließt ihn und eröffnet einen Short von $remainder $coin',
        'other':
            'Du hältst einen Short von $size $coin — das schließt ihn und eröffnet einen Long von $remainder $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptAddedTo(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Long aufgestockt',
        'other': 'Short aufgestockt',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptReduced(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Long reduziert · $size $coin',
        'other': 'Short reduziert · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptClosed(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Long geschlossen',
        'other': 'Short geschlossen',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptFlipped(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Zu Long gedreht · $size $coin',
        'other': 'Zu Short gedreht · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String get investmentsTotal => 'Investitionen gesamt';

  @override
  String oneBalanceMovingTo(String amount, String venue) {
    return '$amount wird zu $venue verschoben';
  }

  @override
  String oneBalanceComingBack(String amount, String venue) {
    return '$amount kommen von $venue zurück';
  }

  @override
  String oneBalanceWaitingToWithdraw(String amount) {
    return '$amount nicht verfügbar, bis der Ausgleich fertig ist';
  }

  @override
  String oneBalanceIncoming(String amount) {
    return 'Eingehend $amount';
  }

  @override
  String slipAddToInvestments(String amount) {
    return '$amount zu Dollar hinzufügen';
  }

  @override
  String slipCtaSideCoin(String side, String coin) {
    return '$side $coin';
  }

  @override
  String slipCtaSideMinimum(String side, String coin) {
    return '$side Minimum auf $coin';
  }

  @override
  String slipCtaSideAmount(String side, String amount) {
    return '$side $amount';
  }

  @override
  String betPlaceOnSide(String side) {
    return 'Minimum für $side platzieren';
  }

  @override
  String betAmountOnSide(String amount, String side) {
    return '$amount für $side';
  }

  @override
  String slipAddThenOrder(String amount, String order) {
    return '$amount hinzufügen · $order';
  }

  @override
  String slipShortOfMinimum(String amount) {
    return '$amount unter dem Minimum';
  }

  @override
  String slipAddsToYourPosition(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Stockt deinen Long auf',
        'other': 'Stockt deinen Short auf',
      },
    );
    return '$_temp0';
  }

  @override
  String betSlipPaysIfYouWin(String side, String amount) {
    return '$side · zahlt $amount bei Gewinn';
  }

  @override
  String get slipMoveFee => 'Umbuchungsgebühr';

  @override
  String get slipMoveFromDollars => 'Übertrag aus Dollar';

  @override
  String get slipMoveFromBitcoin => 'Übertrag aus Bitcoin';

  @override
  String get slipMoveFromInvesting => 'Übertrag aus Investieren';

  @override
  String get slipMoveFromPredictions => 'Übertrag aus Prognosen';

  @override
  String get addMoneyToInvestments => 'Geld zu Dollar hinzufügen';

  @override
  String get depositFromSpendingWallet => 'Deine Ausgaben-Wallet';

  @override
  String depositFromSpendingWalletWithBalance(String amount) {
    return 'Deine Ausgaben-Wallet · $amount';
  }

  @override
  String get depositFromAnotherWalletSubtitle =>
      'Erhalte eine Adresse, an die du Dollar sendest';

  @override
  String get portfolioStatOpenPnl => 'Offene Gewinne';

  @override
  String multiMoveSendTitle(String amount) {
    return '$amount senden';
  }

  @override
  String multiMoveTitle(String amount, String destination) {
    return '$amount nach $destination verschieben';
  }

  @override
  String multiMoveDeliveredRemaining(String delivered, String remaining) {
    return '$delivered angekommen · $remaining offen';
  }

  @override
  String get activityPartlyDone => 'Teilweise erledigt';

  @override
  String multiMoveStillIn(String amount, String place) {
    return '$amount sind noch in $place';
  }

  @override
  String multiMovePurchaseWaiting(String amount, String balance) {
    return 'Deine $amount sind in $balance. Tippe, um sie zu Bitcoin zu verschieben';
  }

  @override
  String multiMoveSendWaiting(String amount, String balance) {
    return 'Deine $amount sind in $balance. Die Zahlung wurde nicht gesendet';
  }

  @override
  String get usdReceiveDepositNow => 'Jetzt einzahlen';

  @override
  String get usdReceiveFromYourWallet => 'Aus deinem Wallet';

  @override
  String get usdReceiveFromAnotherWallet =>
      'Aus einem anderen Wallet oder einer Börse';

  @override
  String get receiveAnotherCrypto => 'Andere Kryptos';

  @override
  String anotherCryptoCoinsAndMore(String coins) {
    return '$coins und mehr';
  }

  @override
  String anotherCryptoCoinsPair(String first, String second) {
    return '$first und $second';
  }

  @override
  String get usdWithdrawToYourWallet => 'In dein Wallet';

  @override
  String get usdWithdrawToAnotherWallet =>
      'In ein anderes Wallet oder an eine Börse';

  @override
  String get usdWithdrawNow => 'Jetzt abheben';

  @override
  String slipStepAddingToInvestments(String amount) {
    return '$amount kommen zu Dollar';
  }

  @override
  String get slipStepPreparingPrediction => 'Deine Prognose wird vorbereitet';

  @override
  String get slipStepPreparingOrder => 'Deine Order wird vorbereitet';

  @override
  String slipStepPlacingBet(String amount, String side) {
    return '$amount auf $side werden platziert';
  }

  @override
  String slipStepOpeningOrder(String amount, String side, String market) {
    return '$amount $side $market wird eröffnet';
  }

  @override
  String get slipStepTakingLonger =>
      'Dauert länger als erwartet. Einen Moment noch, fast geschafft.';

  @override
  String slipFundingReadyToPlace(String amount) {
    return 'Deine $amount sind in Dollar. Tippe zum Platzieren.';
  }

  @override
  String get slipFundingBitcoinBack =>
      'Das Hinzufügen zu Dollar hat nicht geklappt. Deine Bitcoin kommen zurück.';

  @override
  String get slipFundingPriceMoved => 'Der Preis hat sich zu schnell bewegt.';

  @override
  String get slipFundingRoundClosed =>
      'Diese Runde ist geschlossen, bevor dein Geld ankam.';

  @override
  String slipFundingRoundPriceMoved(String price) {
    return 'Der Preis hat sich auf $price geändert, während dein Geld unterwegs war.';
  }

  @override
  String slipFundingRoundEnded(String amount) {
    return 'Diese Runde ist zu Ende gegangen, während dein Geld unterwegs war. Deine $amount sind in Prognosen.';
  }

  @override
  String slipFundingInPredictions(String amount) {
    return 'Deine $amount sind in Prognosen. Tippe, um es erneut zu versuchen.';
  }

  @override
  String slipFundingInInvesting(String amount) {
    return 'Deine $amount sind in Investieren. Tippe, um es erneut zu versuchen.';
  }

  @override
  String hlMarginStepAdding(String amount, String coin) {
    return '$amount Margin kommen zu $coin';
  }

  @override
  String hlMarginFundingReady(String amount) {
    return 'Deine $amount sind in Dollar. Tippe, um Margin hinzuzufügen.';
  }

  @override
  String get positionProtectIt => 'Absichern';

  @override
  String hlRiskLiquidationLong(String market, String price, String amount) {
    return 'Fällt $market auf $price, wird diese Position geschlossen und du verlierst $amount.';
  }

  @override
  String hlRiskLiquidationShort(String market, String price, String amount) {
    return 'Steigt $market auf $price, wird diese Position geschlossen und du verlierst $amount.';
  }

  @override
  String polyRiskOutcome(String outcome, String cost, String payout) {
    return 'Verliert $outcome, verlierst du $cost; gewinnt es, bekommst du $payout.';
  }

  @override
  String moneyStepMovingFrom(String amount, String source) {
    return '$amount von $source werden verschoben';
  }

  @override
  String moneyStepMovedFrom(String amount, String source) {
    return '$amount von $source verschoben';
  }

  @override
  String moneyStepMovingFromTo(
      String amount, String source, String destination) {
    return '$amount werden verschoben: $source → $destination';
  }

  @override
  String moneyStepMovedFromTo(
      String amount, String source, String destination) {
    return '$amount verschoben: $source → $destination';
  }

  @override
  String moneyStepMoveFailed(String amount, String source) {
    return '$amount von $source wurden nicht verschoben';
  }

  @override
  String moneyStepFellBack(String source, String via) {
    return 'Route über $source ausgelastet, es geht über $via';
  }

  @override
  String moneyStepViaDollars(String source, String via) {
    return '$source geht über $via';
  }

  @override
  String moneyStepRouteUnavailable(String source, String via) {
    return 'Route über $source nicht verfügbar, es geht über $via';
  }

  @override
  String moneyStepTooSmallDirect(String source, String via) {
    return 'Zu wenig für den direkten Weg von $source, es geht über $via';
  }

  @override
  String multiMoveOrderWaiting(String amount, String balance) {
    return 'Deine $amount sind in $balance. Die Order wurde nicht ausgeführt';
  }

  @override
  String get moneyStepConverting => 'Umwandlung in pUSD';

  @override
  String get moneyStepConverted => 'In pUSD umgewandelt';

  @override
  String moneyStepGathering(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Warten, bis alles angekommen ist',
      two: 'Warten, bis beides angekommen ist',
    );
    return '$_temp0';
  }

  @override
  String moneyStepGathered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alles angekommen',
      two: 'Beides angekommen',
    );
    return '$_temp0';
  }

  @override
  String moneyStepMovingTwo(
      String amount1, String source1, String amount2, String source2) {
    return '$amount1 von $source1 und $amount2 von $source2 werden verschoben';
  }

  @override
  String moneyStepMovingMany(String amount, int count) {
    return '$amount von $count Guthaben werden verschoben';
  }

  @override
  String get moneyStepApproving => 'Ausgabe wird freigegeben';

  @override
  String get moneyStepApproved => 'Ausgabe freigegeben';

  @override
  String get moneyStepConfirming => 'Guthaben wird bestätigt';

  @override
  String get moneyStepConfirmed => 'Guthaben bestätigt';

  @override
  String get moneyStepCrediting => 'Gutschrift aufs Handelsguthaben';

  @override
  String get moneyStepCredited => 'Dem Handelsguthaben gutgeschrieben';

  @override
  String moneyStepBuying(String amount) {
    return '$amount werden zu Bitcoin verschoben';
  }

  @override
  String moneyStepBought(String amount) {
    return '$amount zu Bitcoin verschoben';
  }

  @override
  String get moneyStepArriving => 'Kommt in Bitcoin an';

  @override
  String get moneyStepArrived => 'In Bitcoin angekommen';

  @override
  String moneyStepSending(String amount) {
    return '$amount werden gesendet';
  }

  @override
  String moneyStepSent(String amount) {
    return '$amount gesendet';
  }

  @override
  String moneyStepCompact(String source, String destination, String amount) {
    return '$source → $destination · $amount';
  }

  @override
  String moneyJourneyAt(String place) {
    return 'Bei $place';
  }

  @override
  String moneyJourneyArrived(int count, int total) {
    return '$count von $total angekommen';
  }

  @override
  String get moneyJourneyPlaced => 'Platziert!';

  @override
  String cctpRefundReturnedTo(String network, String address) {
    return 'Erstattet an deine $network-Adresse $address.';
  }

  @override
  String get cctpRefundMoveWithWallet =>
      'Um es zu bewegen, nutze eine Wallet wie MetaMask mit derselben Wiederherstellungsphrase.';

  @override
  String get cctpRefundContactSupport =>
      'Um es zu bewegen, kontaktiere den Support.';

  @override
  String get portfolioSectionPnlCharts => 'Gewinne';

  @override
  String get portfolioSectionBalances => 'Positionen';

  @override
  String balanceChangePastWeek(String change) {
    return '$change in der letzten Woche';
  }

  @override
  String balanceChangePastMonth(String change) {
    return '$change im letzten Monat';
  }

  @override
  String balanceChangePast3Months(String change) {
    return '$change in den letzten 3 Monaten';
  }

  @override
  String balanceChangePastYear(String change) {
    return '$change im letzten Jahr';
  }

  @override
  String balanceChangeAllTime(String change) {
    return '$change insgesamt';
  }

  @override
  String balanceChangeSince(String change, String date) {
    return '$change seit $date';
  }

  @override
  String balanceChangeBetween(String change, String start, String end) {
    return '$change, $start – $end';
  }

  @override
  String get balanceNoChangePastWeek =>
      'Keine Veränderung in der letzten Woche';

  @override
  String get balanceNoChangePastMonth => 'Keine Veränderung im letzten Monat';

  @override
  String get balanceNoChangePast3Months =>
      'Keine Veränderung in den letzten 3 Monaten';

  @override
  String get balanceNoChangePastYear => 'Keine Veränderung im letzten Jahr';

  @override
  String balanceNoChangeSince(String date) {
    return 'Keine Veränderung seit $date';
  }

  @override
  String balanceNoChangeBetween(String start, String end) {
    return 'Keine Veränderung, $start – $end';
  }

  @override
  String get balanceChartEmptyBitcoin =>
      'Sobald du Bitcoin hast, siehst du hier dein Guthaben im Zeitverlauf';

  @override
  String get balanceChartEmptyDollars =>
      'Sobald du Dollar hast, siehst du hier dein Guthaben im Zeitverlauf';

  @override
  String get chartPeriodPastDay => 'Letzter Tag';

  @override
  String get chartPeriodPastWeek => 'Letzte Woche';

  @override
  String get chartPeriodPastMonth => 'Letzter Monat';

  @override
  String get chartPeriodPast3Months => 'Letzte 3 Monate';

  @override
  String get chartPeriodPastYear => 'Letztes Jahr';

  @override
  String get chartPeriodAllTime => 'Gesamter Zeitraum';

  @override
  String get chartNoChange => 'Keine Veränderung';

  @override
  String get pnlChartNoHistory =>
      'Deine Gewinne erscheinen nach deiner ersten Position.';

  @override
  String get balanceChartNoHistory =>
      'Dein Saldoverlauf beginnt mit deiner ersten Transaktion.';

  @override
  String get pnlChartEmpty =>
      'Sobald du investierst oder eine Prognose abgibst, siehst du hier deine Gewinne';

  @override
  String portfolioPositionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Positionen',
      one: '1 Position',
    );
    return '$_temp0';
  }

  @override
  String get portfolioBuyingPower => 'Verfügbar zum Investieren';

  @override
  String get portfolioNoOpenPositions => 'Keine offenen Positionen';

  @override
  String portfolioRowShares(String shares, String price) {
    return '$shares Anteile · Ø $price';
  }

  @override
  String portfolioRowEntry(String price) {
    return 'Einstieg $price';
  }

  @override
  String get activityOnItsWay => 'Unterwegs';

  @override
  String get investingTradfi => 'Traditionell';

  @override
  String get purchaseShort => 'Kaufen';

  @override
  String get categoryGroupDiscover => 'Entdecken';

  @override
  String get categoryGroupMarkets => 'Märkte';

  @override
  String get categoryGroupTopics => 'Themen';

  @override
  String get categoryGroupTrendingNow => 'Gerade im Trend';

  @override
  String categoryStatMarkets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Märkte',
      one: '1 Markt',
    );
    return '$_temp0';
  }

  @override
  String get categoryStatMostActive => 'Am aktivsten';

  @override
  String get categoryStatToday => 'heute';

  @override
  String categoryStatVolToday(String amount) {
    return '$amount Vol. heute';
  }

  @override
  String categoryAllOf(String group) {
    return 'Alles in $group';
  }

  @override
  String get searchHomeMovingNow => 'Gerade in Bewegung';

  @override
  String get searchHomeTrendingPredictions => 'Prognosen im Trend';

  @override
  String get barPickMarketGroup => 'Wähle eine Marktgruppe';

  @override
  String get barPickMarketGroupSub => 'oder lass Sal eine finden';

  @override
  String get barShareWithFriends => 'An einen Freund senden';

  @override
  String get barShareMarketSub => 'Sende den Markt oder eine Prognose';

  @override
  String get barSharePositionSub => 'Sende den Markt oder deine Position';

  @override
  String get shareTheMarket => 'Den Markt senden';

  @override
  String get shareTheMarketSub => 'Sie bekommen einen Link zum Ansehen';

  @override
  String get shareThisPosition => 'Diese Position senden';

  @override
  String get shareThisPositionSub => 'Der Markt und wie es für dich läuft';

  @override
  String get sendThisPrediction => 'Diese Prognose senden';

  @override
  String get sendThisInvestment => 'Diese Investition senden';

  @override
  String get sendThisPickSub => 'Dein Tipp kommt bereit zum Platzieren an';

  @override
  String sharePickOn(String outcome, String title) {
    return '$outcome bei $title';
  }

  @override
  String get portfolioInvestedLabel => 'Investiert';

  @override
  String get portfolioAvailableLabel => 'Verfügbar';

  @override
  String get balanceNoHistoryTitle => 'Noch kein Saldoverlauf';

  @override
  String get balanceNoHistorySub => 'Er beginnt mit deiner ersten Transaktion.';

  @override
  String balanceGoalLevel(int level) {
    return 'Level $level';
  }

  @override
  String get balanceLevelName0 => 'Kute Nickerchen';

  @override
  String get balanceLevelName1 => 'Kute Münze';

  @override
  String get balanceLevelName2 => 'Kute Stapel';

  @override
  String get balanceLevelName3 => 'Kute Podest';

  @override
  String get balanceLevelName4 => 'Kute Aktenkoffer';

  @override
  String get balanceLevelName5 => 'Kute Tresor';

  @override
  String get balanceLevelName6 => 'Kute Turm';

  @override
  String get balanceLevelName7 => 'Kute Barren';

  @override
  String get balanceLevelName8 => 'Kute Haufen';

  @override
  String get balanceLevelName9 => 'Kute Krone';

  @override
  String get balanceLevelName10 => 'Kute Legende';

  @override
  String get balanceLevelName11 => 'Jenseits der Kute-Charts';

  @override
  String balanceGoalProgress(int percent, String goal) {
    return '$percent % bis $goal';
  }

  @override
  String get balanceGoalsHeading => 'Ziele';

  @override
  String get balanceGoalsTab => 'Ziele';

  @override
  String get balanceLadderTitle => 'Stufen';

  @override
  String balanceLadderFrom(String amount) {
    return 'Ab $amount';
  }

  @override
  String balanceLadderUnder(String amount) {
    return 'Unter $amount';
  }

  @override
  String get balanceGoalNext => 'Nächstes Ziel';

  @override
  String balanceGoalToGo(String amount) {
    return 'Noch $amount';
  }

  @override
  String balanceGoalChartLabel(String goal) {
    return 'Nächstes: $goal';
  }

  @override
  String balanceGoalMove(String amount) {
    return '$amount in Dollar verschieben';
  }

  @override
  String get balanceGoalMovePlain => 'In Dollar verschieben';

  @override
  String balanceMilestonePassed(String amount) {
    return 'Du hast $amount überschritten';
  }

  @override
  String get balanceMilestonePassedLine =>
      'Bitcoin und Dollar zusammen. Sal tut so, als wäre nichts.';

  @override
  String get pnlNoHistoryTitle => 'Noch keine Gewinne';

  @override
  String get pnlByVenue => 'Nach Plattform';

  @override
  String get portfolioPnlAllVenues => 'Alle';

  @override
  String portfolioOpenPnlNotCharted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Positionen nicht im Chart (kein Verlauf verfügbar)',
      one: '1 Position nicht im Chart (kein Verlauf verfügbar)',
    );
    return '$_temp0';
  }

  @override
  String portfolioHeroUp(String amount) {
    return 'Plus $amount';
  }

  @override
  String portfolioHeroDown(String amount) {
    return 'Minus $amount';
  }

  @override
  String portfolioPnlYoureUp(String amount) {
    return '$amount im Plus';
  }

  @override
  String portfolioPnlYoureDown(String amount) {
    return '$amount im Minus';
  }

  @override
  String get portfolioPnlFromClosed => 'Aus geschlossenen Positionen';

  @override
  String get portfolioPnlOnOpen => 'Bei offenen Positionen';

  @override
  String get portfolioPnlByProduct => 'Nach Produkt';

  @override
  String get portfolioClosedPositions => 'Geschlossene Positionen';

  @override
  String get portfolioBrowseInvesting => 'Investieren entdecken';

  @override
  String get dollarsStartInvesting => 'Investieren starten';

  @override
  String get activityFilterTrades => 'Trades';

  @override
  String get activityFilterPayouts => 'Auszahlungen';

  @override
  String get activityFilterTransfers => 'Überträge';

  @override
  String activityRowClosedLong(String coin) {
    return 'Geschlossen · $coin Long';
  }

  @override
  String activityRowClosedShort(String coin) {
    return 'Geschlossen · $coin Short';
  }

  @override
  String get pnlStatRealisedAllTime => 'Realisiert gesamt';

  @override
  String get pnlStatUnrealisedAllTime => 'Unrealisiert gesamt';

  @override
  String portfolioInvestedInVenue(String venue) {
    return 'Investiert in $venue';
  }

  @override
  String get pnlStatWinRate => 'Trefferquote';

  @override
  String get portfolioAllTime => 'Gesamter Zeitraum';

  @override
  String get barWhatIsThis => 'Was ist das?';

  @override
  String get barReceiveExplainSub => 'Sal erklärt, wie Empfangen funktioniert';

  @override
  String get barReceiveQuestion =>
      'Erkläre mir diesen Empfangsbildschirm: den QR-Code, die Lightning-Adresse, Einheitlich vs. Nur Bitcoin vs. Nur Lightning und was „Akzeptiert auch“ bedeutet';

  @override
  String get barScannerLabel => 'Was kann ich scannen?';

  @override
  String get barScannerQuestion =>
      'Was kann ich mit dem Scanner von Kute scannen: Adressen, Rechnungen, QR-Codes, und was passiert nach einem Scan?';

  @override
  String get barBackupLabel => 'Warum sichern?';

  @override
  String get barBackupQuestion =>
      'Warum sollte ich mein Wallet sichern, was ist die Wiederherstellungsphrase und wie bewahre ich sie sicher auf?';

  @override
  String get barReceiptLabel => 'Was ist hier passiert?';

  @override
  String get barReceiptQuestion =>
      'Erkläre mir diesen Transaktionsbeleg: was bewegt wurde, die Gebühren, den Status und was jede Zeile bedeutet';

  @override
  String get barAskSalSub => 'Frag Sal zu diesem Bildschirm';

  @override
  String get barMoveMoney => 'Geld verschieben';

  @override
  String get barMoveMoneySub => 'frag Sal, wohin es gehen soll';

  @override
  String get barAskWhatNext => 'Frag Sal, wie es weitergeht';

  @override
  String get barAskAboutKute => 'Frag Sal zu Kute';

  @override
  String get searchHomeRecent => 'Zuletzt';

  @override
  String get searchHomeClear => 'Löschen';

  @override
  String get searchScopeTitle => 'Suchen in';

  @override
  String get searchShowMore => 'Mehr anzeigen';

  @override
  String get shareSendToAnyone => 'An jeden senden';

  @override
  String get shareSendToAnyoneSubtitle => 'Ein Link zum Abholen mit Kute';

  @override
  String get shareWhoIsItFor => 'Für wen ist es?';

  @override
  String get shareFirstNameHint => 'Vorname (optional)';

  @override
  String get shareCreateLink => 'Link erstellen';

  @override
  String get shareCreatingLink => 'Link wird erstellt';

  @override
  String get shareCreateFailed =>
      'Der Link konnte nicht erstellt werden. Versuche es erneut.';

  @override
  String shareAmountInBitcoin(String amount) {
    return '$amount in Bitcoin';
  }

  @override
  String shareMessageNamed(String name, String amount, String url) {
    return '$name, ich habe dir $amount mit Kute geschickt. Hol es dir hier ab: $url';
  }

  @override
  String shareMessageUnnamed(String amount, String url) {
    return 'Ich habe dir $amount mit Kute geschickt. Hol es dir hier ab: $url';
  }

  @override
  String shareMessagePredictionNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, ich habe dir auf Kute eine Prognose geschickt: $outcome bei $title, $amount. Hol sie dir ab: $url';
  }

  @override
  String shareMessagePredictionUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Ich habe dir auf Kute eine Prognose geschickt: $outcome bei $title, $amount. Hol sie dir ab: $url';
  }

  @override
  String shareMessageInvestmentNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, ich habe dir auf Kute eine Investition geschickt: $outcome bei $title, $amount. Hol sie dir ab: $url';
  }

  @override
  String shareMessageInvestmentUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Ich habe dir auf Kute eine Investition geschickt: $outcome bei $title, $amount. Hol sie dir ab: $url';
  }

  @override
  String shareLinkSentWaiting(String name) {
    return 'Link gesendet · wartet darauf, dass $name abholt';
  }

  @override
  String get shareLinkSentWaitingUnnamed =>
      'Link gesendet · wartet auf Abholung';

  @override
  String get shareLinkClaimedReady => 'Abgeholt · bereit zum Senden';

  @override
  String get shareLinkPaid => 'Gesendet';

  @override
  String get shareLinkCancelled => 'Storniert';

  @override
  String get shareLinkExpired => 'Abgelaufen';

  @override
  String get shareLinkCancel => 'Link stornieren';

  @override
  String get shareLinkCancelFailed =>
      'Der Link konnte nicht storniert werden. Versuche es erneut.';

  @override
  String get shareLinkShareAgain => 'Erneut teilen';

  @override
  String get sharePendingLinksTitle => 'Deine gesendeten Links';

  @override
  String shareClaimedPromptTitle(String name, String amount) {
    return '$name hat deine $amount abgeholt';
  }

  @override
  String shareClaimedPromptTitleUnnamed(String amount) {
    return 'Deine $amount wurden abgeholt';
  }

  @override
  String get shareClaimedPromptBody =>
      'Sende es jetzt, um abzuschließen. Es verlässt dein Wallet erst, wenn du bestätigst.';

  @override
  String get shareSendNow => 'Jetzt senden';

  @override
  String get shareLater => 'Später';

  @override
  String get storageWarningBackupTitle => 'Schreib deine 12 Wörter auf';

  @override
  String get storageWarningBackupBody =>
      'Dieses Wallet liegt in diesem Browser. Der Browser kann die Daten einer Website löschen, wenn du sie 7 Tage nicht öffnest. Deine 12 Wörter sind der einzige Weg, es zurückzuholen.';

  @override
  String get storageWarningHomeScreenTitle =>
      'Füge Kute zum Home-Bildschirm hinzu';

  @override
  String get storageWarningHomeScreenBody =>
      'Auf dem Home-Bildschirm behält Kute seine Daten, auch wenn du es eine Weile nicht öffnest. Öffne das Teilen-Menü und wähle Zum Home-Bildschirm. Dort startet Kute leer: Tippe auf Anmelden und gib deine 12 Wörter ein.';

  @override
  String get storageWarningDockTitle => 'Füge Kute zum Dock hinzu';

  @override
  String get storageWarningDockBody =>
      'Wähle in Safari Ablage und dann Zum Dock hinzufügen. Kute öffnet sich dann aus dem Dock als eigene App, getrennt von Safari. Es startet leer: Wähle Anmelden und gib deine 12 Wörter ein.';

  @override
  String get shareSendFailed =>
      'Senden fehlgeschlagen. Kute fragt beim nächsten Öffnen erneut.';

  @override
  String claimTitle(String sender, String amount) {
    return '$sender hat dir $amount geschickt';
  }

  @override
  String get claimSomeone => 'Jemand';

  @override
  String claimMarketLine(String market) {
    return 'für eine Prognose zu $market';
  }

  @override
  String get claimButton => 'Abholen';

  @override
  String get claimClaiming => 'Wird abgeholt';

  @override
  String get claimOnItsWay => 'Unterwegs';

  @override
  String claimArrivesWhenOpens(String sender) {
    return 'Es kommt an, sobald $sender Kute öffnet.';
  }

  @override
  String claimSentPrediction(String sender) {
    return '$sender hat dir eine Prognose geschickt';
  }

  @override
  String claimSentInvestment(String sender) {
    return '$sender hat dir eine Investition geschickt';
  }

  @override
  String claimPickAmount(String outcome, String amount) {
    return '$outcome · $amount';
  }

  @override
  String claimWaitingForSender(String sender) {
    return 'Warten, bis $sender es sendet';
  }

  @override
  String claimArrivedInDollars(String amount) {
    return '$amount sind in deinen Dollar';
  }

  @override
  String get claimPlacePrediction => 'Prognose platzieren';

  @override
  String get claimPlaceInvestment => 'Investition platzieren';

  @override
  String get claimOpenMarket => 'Markt öffnen';

  @override
  String get claimAlreadyClaimed => 'Dieser Link wurde bereits abgeholt.';

  @override
  String get claimExpired => 'Dieser Link ist abgelaufen.';

  @override
  String get claimUnavailable => 'Dieser Link ist nicht verfügbar.';

  @override
  String get claimFailed => 'Abholen fehlgeschlagen. Versuche es erneut.';

  @override
  String get claimNeedsWallet =>
      'Dein Wallet wird noch vorbereitet. Versuche es gleich noch einmal.';

  @override
  String get shareMarketShareLink => 'Link senden';

  @override
  String shareMarketLookAt(String title, String link) {
    return 'Schau dir das auf Kute an: $title $link';
  }

  @override
  String shareMarketChance(String chance) {
    return '$chance % Chance';
  }

  @override
  String get sendRecipientSearchHint => 'Name, Telefon oder Krypto-Adresse';

  @override
  String get sendRecipientSearchHintNoPhone => 'Name oder Krypto-Adresse';

  @override
  String get sendMoveToYourDollars => 'Zu deinen Dollar verschieben';

  @override
  String get sendMoveToYourBitcoin => 'Zu deinem Bitcoin verschieben';

  @override
  String sendWhatTitle(String name) {
    return 'An $name senden';
  }

  @override
  String get sendWhatSubtitle => 'Was sendest du?';

  @override
  String get sendWhatGift => 'Eine Prognose oder Investition';

  @override
  String get sendDollarsTitle => 'Dollar senden';

  @override
  String sendCoinTitle(String coin) {
    return '$coin senden';
  }

  @override
  String get sendContacts => 'Kontakte';

  @override
  String get sendToAFriend => 'An einen Freund senden';

  @override
  String get sendToAFriendSub => 'Abholung mit Kute, kein Wallet nötig';

  @override
  String get sendDollarsToAFriend => 'Dollar an Freunde senden';

  @override
  String get sendSomeoneElse => 'Jemand anderes';

  @override
  String get sendAllowContactsInSettings =>
      'Kontakte in den Einstellungen erlauben';

  @override
  String get sendAllowContactsInSettingsSub =>
      'Kute zeigt nur Kontakte, die du erlaubst';

  @override
  String get sendNoContactsMatch => 'Keine passenden Kontakte';

  @override
  String get sendContactsSearchHint => 'Kontakte suchen';

  @override
  String get sendContactsSeeYours => 'Deine Kontakte anzeigen';

  @override
  String get sendContactsSeeYoursSub =>
      'Sende an Freunde aus deinem Adressbuch';

  @override
  String sendLinkToPhone(String phone) {
    return 'Link an $phone senden';
  }

  @override
  String get sendBadgeKute => 'Auf Kute';

  @override
  String get sendBadgeLightning => 'Lightning-Adresse';

  @override
  String get usdReceiveFromYourBitcoin => 'Aus deinem Bitcoin';

  @override
  String get receiveFromYourDollars => 'Aus deinen Dollar';

  @override
  String usdDollarsBalanceLine(String amount) {
    return '$amount in Dollar';
  }

  @override
  String get receiveBitcoinAndLightning => 'Bitcoin und Lightning';

  @override
  String get sendRailBitcoinOnchain => 'Bitcoin · On-Chain';

  @override
  String get sendRailLightning => 'Lightning';

  @override
  String get sendRailSpark => 'Spark';

  @override
  String usdSendNotNetworkAddress(String network) {
    return 'Keine $network-Adresse';
  }

  @override
  String usdSendResolvedRail(String network, String asset) {
    return '$network · $asset';
  }

  @override
  String get sendPickMarket => 'Prognose oder Investition senden';

  @override
  String get sendPickMarketSub => 'Suche einen Markt und wähle dann die Seite';

  @override
  String get sendPickMarketSearchHint =>
      'Prognosen und Investieren durchsuchen';

  @override
  String get sendPickMarketNoResults => 'Keine Treffer';

  @override
  String get sendPickSideSub => 'Wähle die Seite, die sie bekommen';

  @override
  String get shareSendAgainWhatsApp => 'Erneut per WhatsApp senden';

  @override
  String get shareSendAgainSms => 'Erneut per SMS senden';

  @override
  String get sendToLabel => 'Senden an';

  @override
  String get predictionsChance => 'Chance';

  @override
  String get actionSoon => 'Bald';

  @override
  String get sendDollarsCaption => '\$ · stocks · ₿';

  @override
  String get buyDollarsAction => 'Dollar kaufen';

  @override
  String get passkeyPrfUnsupportedTitle =>
      'Dieser Passwortmanager kann dein Kute-Wallet nicht aufnehmen';

  @override
  String get passkeyPrfUnsupportedBody =>
      'Er unterstützt den Schlüssel nicht, den Kute braucht, daher wurde nichts erstellt.';

  @override
  String get passkeyPrfUseApplePasswords => 'Apple Passwörter verwenden';

  @override
  String get passkeyPrfUseGooglePasswordManager =>
      'Google Passwortmanager verwenden';

  @override
  String get passkeyPrfPickApplePasswords =>
      'Wähle Passwörter, wenn du gefragt wirst';

  @override
  String get passkeyPrfPickGooglePasswordManager =>
      'Wähle Google Passwortmanager, wenn du gefragt wirst';

  @override
  String get passkeyPrfUsePhraseInstead =>
      'Stattdessen eine Wiederherstellungsphrase verwenden';

  @override
  String get passkeyPrfTryAgain => 'Erneut versuchen';

  @override
  String get passkeyPrfSignInTitle =>
      'Dieser Passwortmanager hat deinen Kute-Schlüssel nicht zurückgegeben';

  @override
  String get passkeyPrfSignInBody =>
      'Es wurde nichts geändert. Versuche es erneut und wähle den Passwortmanager, in dem dein Kute-Passkey liegt.';

  @override
  String get passkeyPrfRestoreBody =>
      'Er unterstützt den Schlüssel nicht, den Kute zum Öffnen deines Wallets braucht. Stelle es stattdessen mit deiner Wiederherstellungsphrase wieder her.';

  @override
  String get passkeyPrfRestoreWithPhrase =>
      'Mit Wiederherstellungsphrase wiederherstellen';

  @override
  String get passkeyChoiceWorksWithApple => 'Funktioniert mit Apple Passwörter';

  @override
  String get passkeyChoiceWorksWithGoogle =>
      'Funktioniert mit dem Google Passwortmanager';

  @override
  String get sendRecipientSendingTo => 'Senden an';

  @override
  String get sendRecipientChange => 'Ändern';

  @override
  String get sendOtherContacts => 'Weitere Kontakte';

  @override
  String get chartSheetTitle => 'Chart';

  @override
  String get chartIndEmaNote => 'Kurzfristiger Trend, dreht schnell';

  @override
  String get chartIndBb => 'Bollinger-Bänder';

  @override
  String get chartIndBbNote => 'Wie weit der Preis üblicherweise schwankt';

  @override
  String get chartIndRsiNote => 'Ob Kauf oder Verkauf überdehnt ist';

  @override
  String get chartIndMacdNote => 'Momentum dreht nach oben oder unten';

  @override
  String get chartIndVwapNote =>
      'Durchschnittlich gezahlter Preis, nach Volumen gewichtet';

  @override
  String get chartIndVolumeNote => 'Wie viel in jeder Periode gehandelt wurde';

  @override
  String get chartReset => 'Zurücksetzen';

  @override
  String chartPaneLimit(String name) {
    return '$name ist aus: Unter dem Chart haben zwei Platz';
  }

  @override
  String get chartToolCursor => 'Cursor';

  @override
  String get chartToolHorizontalLine => 'Horizontale Linie';

  @override
  String get chartToolPriceLine => 'Preislinie';

  @override
  String get chartPriceLines => 'Preislinien';

  @override
  String get chartPriceLineNew => 'Neue Linie';

  @override
  String get chartPriceLineNewNote => 'Nur geprüft, solange Kute offen ist';

  @override
  String get chartPriceLineAbove => 'Über dem Preis';

  @override
  String get chartPriceLineBelow => 'Unter dem Preis';

  @override
  String chartPriceLineReachedOn(String when) {
    return 'Erreicht am $when';
  }

  @override
  String chartPriceLineReachedToast(String coin, String price) {
    return '$coin hat $price erreicht';
  }

  @override
  String chartPriceLineLimit(int count) {
    return 'Du hast $count Preislinien. Entferne eine, um eine neue hinzuzufügen.';
  }

  @override
  String get chartPriceLineAtPrice =>
      'Das ist der aktuelle Preis. Wähle ein Niveau darüber oder darunter.';

  @override
  String get chartPriceLineTooFar =>
      'Das ist zu weit vom Preis entfernt. Wähle ein näheres Niveau.';

  @override
  String get chartPriceLineRemoveTitle => 'Diese Preislinie entfernen?';

  @override
  String chartPriceLineRemoveBody(String coin, String price) {
    return '$coin bei $price';
  }

  @override
  String get chartPriceLineRemoveCta => 'Entfernen';

  @override
  String get chartMoreTools => 'Mehr';

  @override
  String get chartColor => 'Farbe';

  @override
  String get chartBlueColor => 'Blau';

  @override
  String get chartLineSolid => 'Durchgezogene Linie';

  @override
  String get chartLineDashed => 'Gestrichelte Linie';

  @override
  String get chartExtendLine => 'Nach rechts verlängern';

  @override
  String get chartLock => 'Sperren';

  @override
  String get chartUnlock => 'Entsperren';

  @override
  String get chartDuplicate => 'Duplizieren';

  @override
  String chartHintTapFirstPoint(String tool) {
    return 'Tippe auf den ersten Punkt: $tool';
  }

  @override
  String get chartHintTapSecondPoint => 'Tippe jetzt auf den zweiten Punkt.';

  @override
  String chartHintToolKept(String tool) {
    return '$tool bleibt aktiv. Tippe darauf, um aufzuhören.';
  }

  @override
  String get chartHintLocked => 'Gesperrt. Entsperre es, um es zu verschieben.';

  @override
  String get chartHintPickToolKeep =>
      'Wähle ein Werkzeug. Doppeltippe, damit es aktiv bleibt.';

  @override
  String hlAboutTradedOn(String venue, String kind) {
    return 'Gehandelt auf $venue · $kind';
  }

  @override
  String hlAboutMarketLabel(String name, String ticker) {
    return '$name ($ticker)';
  }

  @override
  String hlAboutFallbackBuilder(String market, String kind, String venue) {
    return '$market · $kind, gehandelt auf $venue über Hyperliquid.';
  }

  @override
  String hlAboutFallbackMain(String market, String kind) {
    return '$market · $kind, gehandelt auf Hyperliquid.';
  }

  @override
  String get hlAboutKindCryptoPerp => 'ein Perpetual auf einen Krypto-Token';

  @override
  String get hlAboutKindStockPerp => 'ein aktiengekoppeltes Perpetual';

  @override
  String get hlAboutKindCommodityPerp => 'ein rohstoffgekoppeltes Perpetual';

  @override
  String get hlAboutKindIndexPerp => 'ein indexgekoppeltes Perpetual';

  @override
  String get hlAboutKindFxPerp => 'ein Perpetual auf ein Währungspaar';

  @override
  String get hlAboutKindPreIpoPerp =>
      'ein Perpetual auf ein privates Unternehmen vor seinem IPO';

  @override
  String get hlAboutKindRatesPerp => 'ein Zins-Perpetual';

  @override
  String get hlAboutKindPerp => 'ein Perpetual';

  @override
  String get hlAboutKindSpot => 'ein Spot-Token';

  @override
  String get hlAboutKindStockSpot => 'ein Spot-Token, das eine Aktie abbildet';

  @override
  String get hlAboutKindCommoditySpot =>
      'ein Spot-Token, das einen Rohstoff abbildet';

  @override
  String get hlAboutKindIndexSpot => 'ein Spot-Token, das einen Index abbildet';

  @override
  String get receiptAskWhatHappened => 'Was ist hier passiert?';

  @override
  String receiptCardOnSide(String side) {
    return 'Ich bin für $side';
  }

  @override
  String get receiptCardEntryChance => 'Chance beim Einstieg';

  @override
  String get receiptCardCashedOut => 'Ausgestiegen';

  @override
  String receiptCardSoldFor(String amount) {
    return 'Verkauft für $amount';
  }

  @override
  String get receiptCardNotThisTime => 'Diesmal nicht';

  @override
  String get receiptCardPaidOut => 'Ausgezahlt';

  @override
  String get receiptCardMoved => 'Verschoben';

  @override
  String get receiptEdgeNoBank =>
      'Bei dieser Zahlung kam keine Bank zu Schaden.';

  @override
  String get receiptEdgeSentNext => 'Gesendet. Nächstes.';

  @override
  String get receiptEdgeLanded => 'Angekommen. Kein Formular ausgefüllt.';

  @override
  String get receiptEdgeIncoming => 'Unterwegs. Geduld ist ein Feature.';

  @override
  String get receiptEdgeMoved => 'Gleiches Geld. Besserer Platz.';

  @override
  String get receiptEdgeStacked => 'Ein bisschen mehr gestapelt.';

  @override
  String get receiptEdgeTookSome => 'Etwas vom Tisch genommen.';

  @override
  String get receiptEdgeLockedIn => 'Festgelegt. Jetzt warten wir.';

  @override
  String get receiptEdgeOnRecord => 'Meine Ansage. Offiziell.';

  @override
  String get receiptEdgeTookWin => 'Gewinn mitgenommen und weg.';

  @override
  String get receiptEdgeCutIt => 'Abgehakt. Weiter geht\'s.';

  @override
  String get receiptEdgeInAndOut => 'Rein und raus.';

  @override
  String get receiptEdgeWrongToday => 'Heute daneben. Morgen wieder.';

  @override
  String get receiptEdgeLesson => 'Lehrgeld voll bezahlt.';

  @override
  String get receiptEdgeCollected => 'Vorhergesagt. Kassiert.';

  @override
  String get receiptEdgeOpened => 'Drin. Jetzt ist der Markt dran.';

  @override
  String get receiptResult => 'Ergebnis';

  @override
  String get categoryFilterPrompt => 'Filter';

  @override
  String activityPaidFrom(String source) {
    return 'Bezahlt aus $source';
  }

  @override
  String activityPaidFromBoth(String first, String second) {
    return 'Bezahlt aus $first und $second';
  }

  @override
  String predictNextWindow(String time) {
    return 'Nächste · $time';
  }

  @override
  String predictRoundWindow(String asset, String start, String end) {
    return '$asset hoch oder runter · $start–$end';
  }

  @override
  String predictUpOrDownCompact(String asset, int minutes) {
    return '$asset hoch oder runter · $minutes Min.';
  }

  @override
  String get sendFrequent => 'Häufig';

  @override
  String get sendAllContacts => 'Alle Kontakte';

  @override
  String get shareCardReadyTitle => 'Deine Karte ist fertig';

  @override
  String shareCardToday(String change) {
    return '$change heute';
  }

  @override
  String shareCardForNamed(String name) {
    return 'Für $name';
  }

  @override
  String get shareCardForYou => 'Für dich';

  @override
  String shareCardPickForNamed(String name) {
    return '$name, ein Tipp für dich';
  }

  @override
  String get shareCardPickForYou => 'Ein Tipp für dich';

  @override
  String get shareCardInvestmentForYou => 'Ein Investment für dich';

  @override
  String shareCardInvestmentForNamed(String name) {
    return '$name, ein Investment für dich';
  }

  @override
  String shareCardPositionInvest(String side, String asset) {
    return '$side $asset';
  }

  @override
  String shareCardOutcomeToWin(String outcome) {
    return '$outcome gewinnt';
  }

  @override
  String shareCardInBitcoin(String amount) {
    return 'in Bitcoin · $amount';
  }

  @override
  String get shareCardClaimOnKute => 'Auf Kute einlösen';

  @override
  String get shareEdgeStockEarly => 'Manche kaufen vor den Schlagzeilen.';

  @override
  String shareEdgeStockWelcome(String change) {
    return '$change im Plus. Gern geschehen.';
  }

  @override
  String shareEdgeStockToldYou(String name) {
    return '$name. Hab ich doch gesagt.';
  }

  @override
  String get shareEdgeStockDiscount => 'Rabatt, keine Katastrophe.';

  @override
  String get shareEdgeStockPanic => 'Ich kaufe, während du panisch wirst.';

  @override
  String shareEdgePredictionEarly(String chance) {
    return '$chance sagen: früh dran, nicht falsch.';
  }

  @override
  String shareEdgePredictionCrowd(String chance) {
    return '$chance der Masse liegen falsch.';
  }

  @override
  String get shareEdgePredictionDare => 'Nimm die andere Seite. Trau dich.';

  @override
  String get shareEdgePredictionPolitics =>
      'Umfragen sind Meinungen. Das hier ist Geld.';

  @override
  String shareEdgePredictionSports(String outcome) {
    return '$outcome oder nichts.';
  }

  @override
  String get shareEdgeMoneyWisely => 'Gib es klug aus. Oder nicht.';

  @override
  String get shareEdgeMoneyFlex => 'Betrachte das als Flex.';

  @override
  String get shareEdgeMoneyBitcoin => 'Gratis Bitcoin. Sieht man selten.';

  @override
  String get shareEdgeBragPattern => 'Kein Glück. Mustererkennung.';

  @override
  String shareEdgeBragScrolling(String amount) {
    return '$amount, während du gescrollt hast.';
  }

  @override
  String get shareEdgeBragStillTrading =>
      'Tief im Minus, trade trotzdem weiter.';

  @override
  String shareEdgeBragCharacter(String amount) {
    return 'Charakterbildung in Raten von $amount.';
  }

  @override
  String get shareEdgePatience => 'Geduld ist auch eine Position.';

  @override
  String shareCardChanceOf(String outcome) {
    return 'Chance auf $outcome';
  }

  @override
  String shareCardAmountOn(String amount, String outcome) {
    return '$amount auf $outcome';
  }

  @override
  String get bragMyPosition => 'Meine Position';

  @override
  String get shareCardOutcomeYes => 'Ja';

  @override
  String get shareCardOutcomeNo => 'Nein';

  @override
  String shareCardHeadlineUp(String name, String price, String change) {
    return '$name steht bei $price, heute $change im Plus';
  }

  @override
  String shareCardHeadlineDown(String name, String price, String change) {
    return '$name steht bei $price, heute $change im Minus';
  }

  @override
  String shareCardHeadlineIs(String name, String price) {
    return '$name steht bei $price';
  }

  @override
  String shareCardHeadlinePreIpo(String name, String price) {
    return '$name wird implizit bei $price gehandelt';
  }

  @override
  String shareCardHeadlineBarrel(String name, String price) {
    return '$name bei $price pro Barrel';
  }

  @override
  String shareCardHeadlineOunce(String name, String price) {
    return '$name bei $price pro Unze';
  }

  @override
  String shareCardHeadlineAt(String name, String price) {
    return '$name bei $price';
  }

  @override
  String shareCardHeadlinePoliticsNamed(String outcome, String chance) {
    return 'Märkte: $chance Chance für $outcome';
  }

  @override
  String shareCardHeadlinePoliticsBinary(String chance) {
    return 'Märkte: $chance Chance dafür';
  }

  @override
  String shareCardHeadlineSportsVs(
      String outcome, String chance, String opponent) {
    return 'Favorit: $outcome mit $chance gegen $opponent';
  }

  @override
  String shareCardHeadlineSportsFav(String outcome, String chance) {
    return 'Favorit: $outcome mit $chance';
  }

  @override
  String shareCardHeadlineSportsToWin(String outcome, String chance) {
    return '$outcome: $chance Siegchance';
  }

  @override
  String shareCardHeadlineCryptoBinary(String chance) {
    return '$chance Chance, dass es passiert';
  }

  @override
  String shareCardHeadlineCryptoNamed(String chance, String outcome) {
    return '$chance Chance auf $outcome';
  }

  @override
  String shareCardHeadlineEconomyBinary(String chance) {
    return '$chance Wahrscheinlichkeit, dass es eintritt';
  }

  @override
  String shareCardHeadlineEconomyNamed(String chance, String outcome) {
    return '$chance Wahrscheinlichkeit für $outcome';
  }

  @override
  String shareCardHeadlineSayYes(String chance) {
    return '$chance sagen Ja';
  }

  @override
  String shareCardHeadlineSayNo(String chance) {
    return '$chance sagen Nein';
  }

  @override
  String shareCardHeadlineFallback(String outcome, String chance) {
    return '$outcome: $chance Chance';
  }

  @override
  String claimCardFromFriendNamed(String name) {
    return '$name, ein Freund schickt dir';
  }

  @override
  String get claimCardFromFriend => 'Ein Freund schickt dir';

  @override
  String claimCardPickNamed(String name) {
    return '$name, ein Freund schickt dir einen Tipp';
  }

  @override
  String get claimCardPick => 'Ein Freund schickt dir einen Tipp';

  @override
  String get claimCardTapClaim => 'Gehört dir. Tippe auf Abholen.';

  @override
  String get bragWonCaps => 'Hab ich doch gesagt';

  @override
  String bragWonFrom(String entry) {
    return 'Gewonnen, Einstieg $entry';
  }

  @override
  String bragWonPaidPayout(String paid, String payout) {
    return 'Bezahlt $paid · Ausgezahlt $payout';
  }

  @override
  String get bragWonAction => 'Mit diesem Gewinn angeben';

  @override
  String get bragEdgeWonReceipts => 'Entschieden. Beleg anbei.';

  @override
  String bragEdgeWonAgedWell(String entry) {
    return 'Rein bei $entry. Gut gealtert.';
  }

  @override
  String bragEdgeWonRight(String amount) {
    return '$amount fürs Rechthaben.';
  }

  @override
  String get challengeToggle => 'Herausfordern';

  @override
  String get challengeToggleSub =>
      'Fordere sie heraus, die andere Seite zu nehmen';

  @override
  String get challengeCaps => 'Ich fordere dich heraus';

  @override
  String challengeCapsNamed(String name) {
    return '$name, trau dich';
  }

  @override
  String get challengeCapsRecipient => 'Ein Freund fordert dich heraus';

  @override
  String challengeCapsRecipientNamed(String name) {
    return '$name, Kampfansage';
  }

  @override
  String get challengeMySide => 'Meine Seite';

  @override
  String get challengeFriendSide => 'Dein Freund';

  @override
  String get challengeYourSide => 'Deine Seite?';

  @override
  String challengeStake(String amount) {
    return '$amount zum Spielen, geht auf mich';
  }

  @override
  String challengeEdgeWrong(String side) {
    return 'Ich sage $side. Falsch? Nimm die andere Seite.';
  }

  @override
  String challengeEdgeFight(String side) {
    return 'Ich sage $side. Traust du dich dagegen?';
  }

  @override
  String challengeEdgeProve(String side) {
    return '$side. Beweis mir das Gegenteil.';
  }

  @override
  String challengeEdgeMove(String side) {
    return 'Ich habe $side gewählt. Du bist dran.';
  }

  @override
  String get shareEdgeMoneyNoStrings => 'Ohne Haken. Ich hab nachgeschaut.';

  @override
  String get shareEdgeMoneyMakeItText => 'Geld, aber als Nachricht.';

  @override
  String get shareEdgeMoneyLowBar => 'Schneller als die Bank. Keine Kunst.';

  @override
  String get shareEdgeMoneyNoForms => 'Keine Formulare. Kein Smalltalk.';

  @override
  String get shareEdgeMoneyActNatural => 'Überraschung. Tu ganz normal.';

  @override
  String get shareEdgeMoneyInAdvance => 'Gern geschehen. Schon mal vorab.';

  @override
  String shareEdgeMoneyNoQuestions(String amount) {
    return '$amount, ohne Wenn und Aber.';
  }

  @override
  String get shareEdgeMoneyNotALoan => 'Geschenk, kein Kredit. Vermutlich.';

  @override
  String get shareEdgeMoneyAllAtOnce => 'Gib nicht alles auf einmal aus.';

  @override
  String get shareEdgeMoneyGetUsed => 'Gewöhn dich nicht dran.';

  @override
  String get shareEdgeMoneyLittleEgo => 'Mit Liebe gesendet. Und etwas Ego.';

  @override
  String get shareEdgeMoneyNoBank => 'Keine Bank wurde gefragt.';

  @override
  String get shareEdgeMoneyHandlePatience =>
      'Bitcoin. Bitte mit Geduld behandeln.';

  @override
  String get shareEdgeMoneyStackResponsibly => 'Verantwortungsvoll stapeln.';

  @override
  String get shareEdgeMoneyNoLecture => 'Bitcoin. Predigt nicht inklusive.';

  @override
  String get shareEdgeMoneyTinySats => 'Kleine Sats. Große Verantwortung.';

  @override
  String get shareEdgeMoneySameDollars => 'Digitale Dollar. Gleiche Dollar.';

  @override
  String get shareEdgeMoneyNoEnvelope => 'Bargeld, nur ohne Umschlag.';

  @override
  String get shareEdgeMoneyNoExchange => 'Dollar. Ohne Flughafen-Wechselkurs.';

  @override
  String get shareEdgePickScreenshot => 'Meine Ansage. Mach \'nen Screenshot.';

  @override
  String get shareEdgePickSaidFirst => 'Kategorie: Hab ich zuerst gesagt.';

  @override
  String shareEdgePickFinalAnswer(String side) {
    return '$side. Ich logge ein.';
  }

  @override
  String get shareEdgePickStrongOpinion => 'Kein Rat. Nur eine starke Meinung.';

  @override
  String get shareEdgePickDidReading => 'Hab mich eingelesen. Größtenteils.';

  @override
  String get shareEdgePickToldYouSo => 'Gespeichert fürs Hab-ich-doch-gesagt.';

  @override
  String get shareEdgePickConviction => 'Überzeugung steht mir.';

  @override
  String get shareEdgePickNotFree => 'Meinungen sind gratis. Diese nicht.';

  @override
  String shareEdgePickAmountSays(String amount, String side) {
    return '$amount sprechen für $side.';
  }

  @override
  String get shareEdgePickLowDrama => 'Wenig Drama. Viel Überzeugung.';

  @override
  String get shareEdgePickInsufferable =>
      'Trifft das ein, bin ich unerträglich.';

  @override
  String get shareEdgePickRevolutionary => 'Für den Favoriten. Revolutionär.';

  @override
  String shareEdgePickSmartCrowd(String chance) {
    return '$chance stimmen zu. Kluge Runde.';
  }

  @override
  String get shareEdgePickSafePick => 'Sichere Wahl. Trotzdem eine Wahl.';

  @override
  String get shareEdgePickWithOdds => 'Den Chancen gefolgt. Schockierend.';

  @override
  String get shareEdgePickOnPurpose => 'Außenseiter. Mit Absicht.';

  @override
  String shareEdgePickOnlySee(String chance) {
    return 'Nur $chance sehen es so. Passt mir.';
  }

  @override
  String get shareEdgePickLongShot => 'Weitschuss. Kurze Erklärung.';

  @override
  String get shareEdgePickContrarian => 'Gegen den Strom, nicht verwirrt.';

  @override
  String get shareEdgeTopicDebates => 'Debatten sind Lärm. Chancen nicht.';

  @override
  String get shareEdgeTopicCoach => 'Heute ist jeder Bundestrainer.';

  @override
  String get shareEdgeTopicVolatility =>
      'Volatilität inklusive. Ohne Aufpreis.';

  @override
  String get shareEdgeTopicMinutes => 'Hab die Protokolle gelesen. Alle.';

  @override
  String get shareEdgeMarketPickOrWatch =>
      'Wähl eine Seite. Oder schau nur zu.';

  @override
  String get shareEdgeMarketHasOdds => 'Meinung ist gratis. Diese hat Zahlen.';

  @override
  String get shareEdgeMarketUntilResolves =>
      'Alle sind Experten. Bis zum Ergebnis.';

  @override
  String get shareEdgeMarketGroupChat => 'Gruppenchat, hier sind die Chancen.';

  @override
  String get shareEdgeMarketHotTakes => 'Steile Thesen gern. Chancen anbei.';

  @override
  String get shareEdgeMarketJustMarket => 'Kein Rat. Nur der Markt.';

  @override
  String get shareEdgeMarketOddsMove => 'Chancen schwanken. Die Frage bleibt.';

  @override
  String get shareEdgeMarketYourCall => 'Deine Entscheidung. Kein Druck.';

  @override
  String get shareEdgeMarketDiscuss => 'Diskutieren. Aber ruhig.';

  @override
  String get shareEdgeMarketWhereLand => 'Wo stehst du?';

  @override
  String shareEdgeMarketSayDiscuss(String chance, String side) {
    return '$chance sagen $side. Diskutieren.';
  }

  @override
  String get shareEdgeMarketHarder => 'Ja oder Nein. Schwerer als gedacht.';

  @override
  String get shareEdgeMarketTwoAnswers => 'Eine Frage. Zwei Antworten.';

  @override
  String shareEdgeMarketNotGuarantee(String chance) {
    return '$chance sind keine Garantie.';
  }

  @override
  String get shareEdgeMarketFeelings => 'Einfache Frage. Gemischte Gefühle.';

  @override
  String get shareEdgeMarketLikely => 'Wahrscheinlich ist nicht sicher.';

  @override
  String shareEdgeMarketLeads(String leader) {
    return '$leader führt. Nichts ist entschieden.';
  }

  @override
  String shareEdgeMarketCoronation(String chance) {
    return '$chance sind noch keine Krönung.';
  }

  @override
  String shareEdgeMarketHistoryWait(String leader) {
    return 'Chart: $leader. Geschichte: abwarten.';
  }

  @override
  String get shareEdgeMarketAskTomorrow => 'Heute vorne. Frag morgen nochmal.';

  @override
  String get shareEdgeMarketCrowdedField => 'Großes Feld. Eine Antwort.';

  @override
  String shareEdgeMarketStayTuned(String leader, String chance) {
    return '$leader bei $chance. Dranbleiben.';
  }

  @override
  String get shareEdgeMarketLeadingNotWinning => 'Führen ist nicht gewinnen.';

  @override
  String get shareEdgeMarketNotSureThing => 'Favorit, kein Selbstläufer.';

  @override
  String get shareEdgeMarketUpsets => 'Sensationen gibt\'s. Favoriten auch.';

  @override
  String get shareEdgeMarketGameDecides => 'Entscheidend ist auf\'m Platz.';

  @override
  String get shareEdgeMarketOddsDontPlay => 'Prozente spielen nicht mit.';

  @override
  String get shareEdgeMarketScoreboard => 'Jetzt Sprüche. Später Ergebnisse.';

  @override
  String challengeEdgeComeAtMe(String side) {
    return '$side. Na komm doch.';
  }

  @override
  String challengeEdgeOnNotice(String side) {
    return 'Ich sage $side. Du bist gewarnt.';
  }

  @override
  String challengeEdgeTalkCheap(String side) {
    return '$side. Reden kann jeder. Und du?';
  }

  @override
  String challengeEdgeScared(String side) {
    return '$side. Angst? Verständlich.';
  }

  @override
  String challengeEdgeKnowBetter(String side) {
    return '$side. Außer du weißt es besser.';
  }

  @override
  String challengeEdgeTurnWrong(String side) {
    return '$side. Jetzt darfst du falschliegen.';
  }

  @override
  String challengeEdgeNotSorry(String side) {
    return '$side, und es tut mir nicht leid.';
  }

  @override
  String challengeEdgeAllYours(String side) {
    return 'Ich nehme $side. Der Rest gehört dir.';
  }

  @override
  String challengeEdgeConvince(String side) {
    return '$side. Überzeug mich vom Gegenteil.';
  }

  @override
  String challengeEdgeSeeYou(String side) {
    return '$side. Man sieht sich beim Ergebnis.';
  }

  @override
  String challengeEdgeReceipts(String side) {
    return 'Ich sage $side. Bring Beweise.';
  }

  @override
  String get shareEdgeStockJustChart => 'Keine Anlageberatung. Nur ein Chart.';

  @override
  String get shareEdgeStockFeelings => 'Charts sind Gefühle egal.';

  @override
  String shareEdgeStockHeardOfIt(String name) {
    return '$name. Vielleicht schon mal gehört.';
  }

  @override
  String get shareEdgeStockActNormal => 'Grüner Tag. Ganz normal bleiben.';

  @override
  String shareEdgeStockJustChange(String change) {
    return 'Ruhig bleiben. Sind nur $change.';
  }

  @override
  String get shareEdgeStockIKnew => 'Ich sag nichts. Aber ich wusste es.';

  @override
  String get shareEdgeStockTomorrow => 'Heute im Plus. Morgen ist morgen.';

  @override
  String shareEdgeStockGreenLooks(String name) {
    return 'Grün steht $name.';
  }

  @override
  String get shareEdgeStockEgoSteady => 'Chart oben. Ego stabil.';

  @override
  String get shareEdgeStockDontClap => 'Nicht klatschen. Nur gucken.';

  @override
  String get shareEdgeStockDoubleDigits => 'Zweistellig. Lass ich gelten.';

  @override
  String shareEdgeStockCheckShorts(String change) {
    return 'Plus $change. Kopf hoch, Leerverkäufer.';
  }

  @override
  String get shareEdgeStockCalmAsEver => 'Roter Tag. Ruhig wie immer.';

  @override
  String shareEdgeStockZoomOut(String change) {
    return '$change im Minus. Rauszoomen.';
  }

  @override
  String get shareEdgeStockPanicOptional =>
      'Dips passieren. Panik ist optional.';

  @override
  String shareEdgeStockCharacterArc(String change) {
    return '$change im Minus. Charakterbildung.';
  }

  @override
  String get shareEdgeStockPlotTwist => 'Ein Dip, kein Plot-Twist.';

  @override
  String get shareEdgeStockStillHere => 'Heute im Minus. Noch da.';

  @override
  String get shareEdgeStockAsIntended => 'Volatilität: läuft wie vorgesehen.';

  @override
  String get shareEdgeStockBadDay => 'Auch Charts haben schlechte Tage.';

  @override
  String shareEdgeStockDeepBreaths(String change) {
    return '$change im Minus. Tief durchatmen.';
  }

  @override
  String get shareEdgeStockRiveting => 'Nichts passiert. Fesselnd.';

  @override
  String get shareEdgeStockBoringUnderrated =>
      'Flach. Langeweile wird unterschätzt.';

  @override
  String get shareEdgeStockSideways => 'Seitwärts ist auch eine Richtung.';

  @override
  String get shareEdgeStockSuspicious => 'Heute kein Drama. Verdächtig.';

  @override
  String get shareEdgeStockNap => 'Der Chart macht ein Nickerchen.';

  @override
  String get shareEdgeStockPaintDry => 'Gras beim Wachsen zusehen. Beruflich.';

  @override
  String get shareEdgeStockUnchanged => 'Unverändert. Unbeeindruckt.';

  @override
  String get shareEdgeStockShortUnbothered => 'Short und schmerzlos.';

  @override
  String get shareEdgeStockNotEverythingUp => 'Nicht alles geht nach oben.';

  @override
  String get shareEdgeStockGravity => 'Schwerkraft ist auch eine Strategie.';

  @override
  String get shareEdgeStockShortHype => 'Ich shorte den Hype. Höflich.';

  @override
  String get shareEdgeStockShortContrarian => 'Gegen den Strom, mit Chart.';

  @override
  String get shareEdgeStockFlipSide => 'Einer muss ja dagegenhalten.';

  @override
  String shareEdgeStockAsPlanned(String change) {
    return '$change im Minus. Wie geplant.';
  }

  @override
  String get shareEdgeStockICanWait => 'Heute im Plus. Ich kann warten.';

  @override
  String get shareEdgeBragQuietlyGreen => 'Still und heimlich im Plus.';

  @override
  String get shareEdgeBragGreenSuits => 'Grün steht mir.';

  @override
  String get shareEdgeBragCopyMe => 'Erklären? Dann kopierst du mich.';

  @override
  String get shareEdgeBragHumbleWorking => 'Bescheiden? Ich arbeite dran.';

  @override
  String get shareEdgeBragNotVibes => 'Ergebnisse, keine Vibes.';

  @override
  String get shareEdgeBragMildlyPleased => 'Nicht überrascht. Leicht erfreut.';

  @override
  String get shareEdgeBragNotAPromise => 'Rückblick, kein Versprechen.';

  @override
  String get shareEdgeBragBeforeItChanges =>
      'Screenshot, bevor es sich ändert.';

  @override
  String get shareEdgeBragMainCharacter => 'Hauptfigur-Energie.';

  @override
  String shareEdgeBragUnbearable(String amount) {
    return '$amount. Ab jetzt unerträglich.';
  }

  @override
  String get shareEdgeBragBeingCalm => 'So sehe ich aus, wenn ich ruhig bin.';

  @override
  String get shareEdgeBragAllegedly => 'Große Zahl. Kleines Ego. Angeblich.';

  @override
  String get shareEdgeBragStillAWin => 'Kleiner Gewinn. Trotzdem Gewinn.';

  @override
  String shareEdgeBragRome(String amount) {
    return '$amount. Kleinvieh macht auch Mist.';
  }

  @override
  String get shareEdgeBragModest => 'Bescheiden. Wie ich.';

  @override
  String get shareEdgeBragHumbled => 'Vorübergehend geerdet.';

  @override
  String get shareEdgeBragRedPhase => 'Rot ist nur eine Phase.';

  @override
  String shareEdgeBragLessons(String amount) {
    return '$amount ärmer. Lektion inklusive.';
  }

  @override
  String get shareEdgeBragNotOut => 'Angezählt, nicht k.o.';

  @override
  String get shareEdgeBragGrowth => 'Ich poste meine Verluste. Wachstum.';

  @override
  String get shareEdgeBragHumbleEra => 'Meine Bescheidenheits-Ära.';

  @override
  String get shareEdgeBragOnTheChin => 'Eingesteckt. Mit Stil.';

  @override
  String get shareEdgeBragNotMyBest => 'Nicht mein Bestes. Nicht mein Letztes.';

  @override
  String get shareEdgeBragDignified => 'Rot, aber mit Würde.';

  @override
  String get shareEdgeBragTuition => 'Verluste sind Lehrgeld.';

  @override
  String get shareEdgeBragNetCalm => 'Netto null. Netto ruhig.';

  @override
  String get shareEdgeBragBalanced => 'Flach. Perfekt ausbalanciert.';

  @override
  String get shareEdgeBragDidntPanic =>
      'Kein Gewinn. Kein Verlust. Keine Panik.';

  @override
  String get shareEdgeBragUndefeated => 'Plusminus null. Ungeschlagen.';

  @override
  String get shareEdgeBragWithStyle => 'Seitwärts, mit Stil.';

  @override
  String get shareEdgeBragSharedAnyway => 'Nichts zu sehen. Trotzdem geteilt.';

  @override
  String get shareEdgeBragSteadyHands => 'Flache Linie. Ruhige Hand.';

  @override
  String get shareEdgeBragBlinked => 'Der Markt hat gezuckt. Ich nicht.';

  @override
  String get shareEdgeBragEvenTemper => 'Ausgeglichen. Wie ich.';

  @override
  String get shareEdgeBragNoDrama => 'Null Drama. Null Änderung.';

  @override
  String get bragEdgeWonToldPolitely => 'Hab\'s ja gesagt. Höflich.';

  @override
  String get bragEdgeWonNormal => 'Recht gehabt. Ich bleib ganz normal.';

  @override
  String get bragEdgeWonMyFavour => 'Zu meinen Gunsten entschieden.';

  @override
  String get bragEdgeWonPaysSometimes => 'Rechthaben zahlt sich aus. Manchmal.';

  @override
  String get bragEdgeWonAgreed => 'Der Markt gab mir recht. Irgendwann.';

  @override
  String get bragEdgeWonMySide => 'Meine Seite hat geliefert.';

  @override
  String get bragEdgeWonThenPayout => 'Erst Geduld, dann Auszahlung.';

  @override
  String get bragEdgeWonNoNotes => 'Keine Anmerkungen.';

  @override
  String get bragEdgeWonFutureSelf => 'Screenshot für mein zukünftiges Ich.';

  @override
  String get bragEdgeWonEarlyThenRight => 'Erst früh, dann richtig.';

  @override
  String get bragEdgeWonCollecting => 'Kassiere ganz leise.';

  @override
  String get bragEdgeWonNotSurprised => 'Überrascht tun? Bin ich nicht.';

  @override
  String get receiptEdgeSentNoHold => 'Gesendet. Ohne Warteschleife.';

  @override
  String get receiptEdgeSentBeforeBank => 'Erledigt, bevor die Bank aufmacht.';

  @override
  String get receiptEdgeSentDrama => 'Geld bewegt. Kein Drama.';

  @override
  String get receiptEdgeSentBusinessDays => 'Sekunden, keine Werktage.';

  @override
  String get receiptEdgeSentThankLater => 'Gesendet. Danke mir später.';

  @override
  String get receiptEdgeSentEfficient => 'Großzügig und effizient.';

  @override
  String get receiptEdgeSentOneTap => 'Einmal tippen. Keine Formulare.';

  @override
  String get receiptEdgeSentPaidUp => 'Bezahlt. Weiter geht\'s.';

  @override
  String get receiptEdgeSentAdult => 'Beglichen. Ganz erwachsen.';

  @override
  String receiptEdgeSentGone(String amount) {
    return '$amount, in Sekunden weg.';
  }

  @override
  String get receiptEdgeSentSaga => 'Geld senden ist keine Odyssee.';

  @override
  String get receiptEdgeReceivedCasual => 'Geld bekommen. Ganz lässig.';

  @override
  String get receiptEdgeReceivedNoted => 'Erhalten. Notiert. Geschätzt.';

  @override
  String receiptEdgeReceivedRicher(String amount) {
    return '$amount reicher. Unbeeindruckt.';
  }

  @override
  String get receiptEdgeReceivedThankYou =>
      'Schneller da als die Danke-Nachricht.';

  @override
  String get receiptEdgeReceivedMoodUp => 'Geld rein. Laune rauf.';

  @override
  String get receiptEdgeReceivedGrace => 'Mit Würde empfangen.';

  @override
  String get receiptEdgeReceivedAskTwice => 'Musste nicht mal zweimal fragen.';

  @override
  String get receiptEdgeReceivedUnscheduled => 'Zahltag, außer der Reihe.';

  @override
  String get receiptEdgeReceivedNoMiddle => 'Angekommen. Ohne Bank dazwischen.';

  @override
  String get receiptEdgeReceivedCompliments =>
      'Nehme Lob und Überweisungen an.';

  @override
  String get receiptEdgeIncomingAlmost => 'Fast da. Nicht drängeln.';

  @override
  String get receiptEdgeIncomingLoading => 'Lädt. Ruhig bleiben.';

  @override
  String get receiptEdgeIncomingRefreshing =>
      'Unterwegs. Neu laden hilft nicht.';

  @override
  String get receiptEdgeIncomingNotChecking =>
      'Ist unterwegs. Ich schau nicht nach.';

  @override
  String get receiptEdgeIncomingPending => 'Ausstehend. Wie alles Gute.';

  @override
  String get receiptEdgeIncomingPatienceMode => 'Im Anflug. Geduldsmodus an.';

  @override
  String get receiptEdgeIncomingSnacks => 'Unterwegs. Snacks nicht inklusive.';

  @override
  String get receiptEdgeIncomingMinute => 'Gut Ding will Weile haben.';

  @override
  String get receiptEdgeIncomingMotion => 'Geld in Bewegung.';

  @override
  String get receiptEdgeIncomingWatched => 'Wer zuschaut, wartet länger.';

  @override
  String get receiptEdgeMovedFurniture => 'Nur die Möbel umgestellt.';

  @override
  String get receiptEdgeMovedDidntLose => 'Umgeschichtet. Nicht verloren.';

  @override
  String get receiptEdgeMovedPockets => 'Linke Tasche, rechte Tasche.';

  @override
  String get receiptEdgeMovedRelocated => 'Geld, umgezogen.';

  @override
  String get receiptEdgeMovedNewRoom => 'Gleicher Besitzer. Neues Zimmer.';

  @override
  String get receiptEdgeMovedHousekeeping => 'Frühjahrsputz, aber fürs Geld.';

  @override
  String get receiptEdgeMovedShuffle => 'Strategisch umsortiert.';

  @override
  String get receiptEdgeMovedGrownUp => 'Geld umschichten wie Erwachsene.';

  @override
  String get receiptEdgeMovedOrganised => 'Organisiert. Für den Moment.';

  @override
  String get receiptEdgeMovedTidying => 'Nur ein bisschen aufräumen.';

  @override
  String get receiptEdgeMovedAllocating => 'Umverteilt. Sehr gelassen.';

  @override
  String get receiptEdgeBoughtOverthink => 'Nicht lange überlegt.';

  @override
  String get receiptEdgeBoughtPile => 'Auf den Stapel gelegt.';

  @override
  String get receiptEdgeBoughtAccumulation => 'Stilles Stapeln.';

  @override
  String get receiptEdgeBoughtToldNoOne => 'Keinem erzählt. Bis jetzt.';

  @override
  String get receiptEdgeBoughtNotTiming => 'Kaufen, nicht timen.';

  @override
  String receiptEdgeBoughtConviction(String amount) {
    return '$amount Überzeugung.';
  }

  @override
  String get receiptEdgeBoughtPatience => 'Erstens kaufen. Zweitens Geduld.';

  @override
  String get receiptEdgeBoughtNoise => 'Kaufen. Das Rauschen ignorieren.';

  @override
  String get receiptEdgeBoughtBackToDay => 'Gekauft. Weiter im Tagesgeschäft.';

  @override
  String get receiptEdgeBoughtShoes => 'Andere kaufen Schuhe.';

  @override
  String get receiptEdgeSoldKeptCool => 'Etwas verkauft. Cool geblieben.';

  @override
  String get receiptEdgeSoldNoRegrets => 'Getauscht. Keine Reue. Bisher.';

  @override
  String get receiptEdgeSoldDidntCheck =>
      'Verkauft. Kurs? Schau ich nicht mehr.';

  @override
  String get receiptEdgeSoldLiquidity => 'Liquidität, beschafft.';

  @override
  String get receiptEdgeSoldLeftDrama => 'Geld genommen. Drama dagelassen.';

  @override
  String get receiptEdgeSoldSleeping => 'Verkauft. Schlafe gut.';

  @override
  String get receiptEdgeSoldCashPosition => 'Cash ist auch eine Position.';

  @override
  String get receiptEdgeSoldDeliberately => 'In Cash gewechselt. Bewusst.';

  @override
  String get receiptEdgeSoldPressed => 'Verkaufen-Knopf: gedrückt. Ruhig.';

  @override
  String get receiptEdgeSoldLittleCash => 'Ein bisschen Cash schadet nie.';

  @override
  String get receiptEdgePredictedCommitted => 'Festgelegt. Weitgehend.';

  @override
  String get receiptEdgePredictedHardPart => 'Warten ist das Schwierigste.';

  @override
  String get receiptEdgePredictedSkin => 'Meinung, jetzt mit eigenem Geld.';

  @override
  String get receiptEdgePredictedNails => 'Platziert. Nägel unversehrt.';

  @override
  String get receiptEdgePredictedTookSide => 'Seite gewählt. Ruhig geblieben.';

  @override
  String get receiptEdgePredictedJustMySide => 'Kein Rat. Nur meine Seite.';

  @override
  String get receiptEdgePredictedResolution => 'Man sieht sich beim Ergebnis.';

  @override
  String receiptEdgePredictedThatsThePost(String amount, String side) {
    return '$amount für $side. Das ist der Post.';
  }

  @override
  String get receiptEdgeUpInUpOut => 'Rein. Rauf. Raus.';

  @override
  String get receiptEdgeUpEgo => 'Gewinn mitgenommen. Ego dagelassen.';

  @override
  String get receiptEdgeUpWhileGreen => 'Gegangen, solange es grün war.';

  @override
  String get receiptEdgeUpWhenToLeave => 'Rechtzeitig gehen ist eine Kunst.';

  @override
  String receiptEdgeUpDoneHere(String amount) {
    return '$amount. Hier bin ich fertig.';
  }

  @override
  String get receiptEdgeUpBooked => 'Verbucht.';

  @override
  String get receiptEdgeUpNoEncore => 'Grüner Ausstieg. Keine Zugabe.';

  @override
  String get receiptEdgeUpGreed => 'Gier ist keine Strategie.';

  @override
  String get receiptEdgeUpDiscipline => 'Im Plus gegangen. Seltene Disziplin.';

  @override
  String get receiptEdgeUpWinIsWin => 'Gewinn ist Gewinn.';

  @override
  String get receiptEdgeDownDignity => 'Verlust begrenzt. Würde behalten.';

  @override
  String get receiptEdgeDownExits => 'Aussteigen will auch gelernt sein.';

  @override
  String get receiptEdgeDownQuick => 'Daneben, aber dafür schnell.';

  @override
  String get receiptEdgeDownLessonKept => 'Früh raus. Lektion behalten.';

  @override
  String get receiptEdgeDownStubborn => 'Lieber raus als stur.';

  @override
  String get receiptEdgeDownTookL => 'L kassiert. Beleg behalten.';

  @override
  String get receiptEdgeDownNotMyDay => 'Geschlossen. Nicht mein Tag.';

  @override
  String get receiptEdgeDownZeroTears => 'Roter Ausstieg. Null Tränen.';

  @override
  String get receiptEdgeDownHalfSkill => 'Einsicht ist die halbe Kunst.';

  @override
  String receiptEdgeDownTuition(String amount) {
    return '$amount. Lehrgeld bezahlt.';
  }

  @override
  String get receiptEdgeFlatRoundTrip => 'Hin und zurück. Keine Souvenirs.';

  @override
  String get receiptEdgeFlatWiser => 'Zurück auf Los. Aber klüger.';

  @override
  String get receiptEdgeFlatZeroStress => 'Nullsumme. Null Stress.';

  @override
  String get receiptEdgeFlatNoHarm => 'Außer Spesen nichts gewesen.';

  @override
  String get receiptEdgeFlatShrugged => 'Markt: Schulterzucken. Ich: auch.';

  @override
  String get receiptEdgeFlatStory => 'Unterm Strich: eine Geschichte.';

  @override
  String get receiptEdgeLostNextQuestion => 'Nächste Frage.';

  @override
  String get receiptEdgeLostRudely => 'Der Markt sah das anders. Unhöflich.';

  @override
  String get receiptEdgeLostHumour => 'Eine verloren. Humor behalten.';

  @override
  String get receiptEdgeLostCompany => 'Falsch, aber in guter Gesellschaft.';

  @override
  String get receiptEdgeLostOnMe => 'Die geht auf mich.';

  @override
  String get receiptEdgeLostConfidence => 'Wallet leichter. Ego unverändert.';

  @override
  String get receiptEdgeLostWrongly => 'Vorhergesagt. Falsch.';

  @override
  String get receiptEdgeLostGraceful => 'Mit Stil verlieren ist ein Flex.';

  @override
  String get receiptEdgeLostOddsWereOdds => 'Chancen sind halt Chancen.';

  @override
  String get receiptEdgeLostAlreadyMoved => 'Abgehakt. Schon weitergezogen.';

  @override
  String get receiptEdgeLostUpLesson => 'Prognose verloren. Lektion gewonnen.';

  @override
  String get receiptEdgePaidResolved => 'Entschieden. Erhalten.';

  @override
  String get receiptEdgePaidNormal => 'Auszahlung da. Ich bleib normal.';

  @override
  String receiptEdgePaidInFull(String amount) {
    return '$amount, voll ausgezahlt.';
  }

  @override
  String get receiptEdgePaidCourtesy => 'Zahltag, dank Rechthaben.';

  @override
  String get receiptEdgeOpenedPulse => 'Position offen. Puls normal.';

  @override
  String get receiptEdgeOpenedCalmly => 'Ruhig rein. Ruhig raus.';

  @override
  String receiptEdgeOpenedInAt(String price) {
    return 'Rein bei $price. Notiert.';
  }

  @override
  String get receiptEdgeOpenedNotRefreshing =>
      'Drin. Lade nicht jede Minute neu.';

  @override
  String get receiptEdgeOpenedSized => 'Überzeugung, vernünftig dosiert.';

  @override
  String get receiptEdgeOpenedJustMine =>
      'Keine Anlageberatung. Nur mein Trade.';

  @override
  String get receiptEdgeOpenedUnderstanding =>
      'Der Chart und ich verstehen uns.';

  @override
  String get receiptEdgeOpenedMyProblem => 'Mein Einstieg. Mein Problem.';

  @override
  String get receiptEdgeOpenedEither => 'Bereit für beide Richtungen.';

  @override
  String shareMessageChallengeNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, mein Tipp: $outcome bei $title. Nimm die andere Seite oder mach mit. $amount gehen auf mich: $url';
  }

  @override
  String shareMessageChallengeUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Mein Tipp: $outcome bei $title. Nimm die andere Seite oder mach mit. $amount gehen auf mich: $url';
  }

  @override
  String get claimChallengeOtherSide => 'Die andere Seite nehmen';

  @override
  String get claimChallengeSameSide => 'Gleiche Seite wie dein Freund';

  @override
  String claimChallengeFriendOn(String outcome) {
    return 'Dein Freund ist für $outcome';
  }

  @override
  String get activityLatest => 'Neueste';

  @override
  String get activityEarlier => 'Früher';

  @override
  String polyRowLeads(String leader, String chance) {
    return '$leader führt · $chance';
  }

  @override
  String get predictAboveTarget => 'über dem Ziel';

  @override
  String get predictBelowTarget => 'unter dem Ziel';

  @override
  String get sendAPrediction => 'Eine Prognose senden';

  @override
  String get sendAnInvestment => 'Eine Investition senden';

  @override
  String get sendAPredictionSub => 'Sie bekommen die Prognose, die du wählst';

  @override
  String get sendAnInvestmentSub =>
      'Sie bekommen die Investition, die du wählst';

  @override
  String get sendPickOutcomeSub => 'Wähle das Ergebnis, das sie bekommen';

  @override
  String get sendPickAmountSub => 'Wie viel bekommen sie?';

  @override
  String get sendToAFriendLabel => 'An einen Freund';

  @override
  String get sendPickRowSub =>
      'Oder eine Investition. Markt suchen, Seite wählen';

  @override
  String get chartSheetChartType => 'Chart-Typ';

  @override
  String get chartGroupTrend => 'Trend';

  @override
  String get chartGroupMomentum => 'Momentum';

  @override
  String get chartGroupVolatility => 'Volatilität';

  @override
  String get chartGroupDisplay => 'Anzeige';

  @override
  String get chartLogScaleNote => 'Gleiche %-Bewegung, gleiche Höhe';

  @override
  String get chartYourTrades => 'Deine Trades';

  @override
  String get chartYourTradesNote => 'Deine Käufe und Verkäufe hier';

  @override
  String get chartIndSmaNote => 'Langfristiger Trend, dreht langsam';

  @override
  String get chartIndStNote => 'Ein Trailing-Stop, der mit dem Trend dreht';

  @override
  String get chartIndSrsiNote =>
      'Schnelle Wechsel zwischen überkauft und überverkauft';

  @override
  String get chartIndAtrNote =>
      'Wie weit sich eine Periode üblicherweise bewegt';

  @override
  String get chartIndIchimokuNote => 'Trend und Marken in einer Wolke';

  @override
  String get chartIndPivotNote => 'Heutige Marken aus der Spanne von gestern';

  @override
  String get chartIndAdxNote => 'Wie stark der Trend ist';

  @override
  String get chartIndObvNote => 'Ob das Volumen die Bewegung trägt';

  @override
  String get chartIndVp => 'Volumenprofil';

  @override
  String get chartIndVpNote => 'Preise mit dem meisten Handel';

  @override
  String chartPriceLimit(String name) {
    return '$name ist aus: Auf dem Preis haben vier Platz';
  }

  @override
  String chartIndSettingsTitle(String name) {
    return '$name-Einstellungen';
  }

  @override
  String get chartParamLength => 'Länge';

  @override
  String get chartParamFast => 'Schnell';

  @override
  String get chartParamSlow => 'Langsam';

  @override
  String get chartParamSignal => 'Signal';

  @override
  String get chartParamMultiplier => 'Multiplikator';

  @override
  String get chartParamRsiLength => 'RSI-Länge';

  @override
  String get chartParamStochLength => 'Stochastik-Länge';

  @override
  String get chartParamSmoothK => '%K-Glättung';

  @override
  String get chartParamSmoothD => '%D-Glättung';

  @override
  String get chartParamRows => 'Zeilen';

  @override
  String get chartParamSmoothing => 'Glättung';

  @override
  String get chartParamConversion => 'Umkehrlinie';

  @override
  String get chartParamBase => 'Basislinie';

  @override
  String get chartParamSpanB => 'Span B';

  @override
  String get chartParamDisplacement => 'Verschiebung';

  @override
  String get polyPeriodMatch => 'Match';

  @override
  String get polyPeriodFullGame => 'Gesamtes Spiel';

  @override
  String polyPeriodGame(int number) {
    return 'Spiel $number';
  }

  @override
  String polyPeriodMap(int number) {
    return 'Map $number';
  }

  @override
  String polyPeriodSet(int number) {
    return 'Satz $number';
  }

  @override
  String get polyPeriodFirstHalf => '1. Halbzeit';

  @override
  String get polyPeriodSecondHalf => '2. Halbzeit';

  @override
  String polyPeriodQuarter(int number) {
    return 'Q$number';
  }

  @override
  String polyPeriodPeriod(int number) {
    return '$number. Drittel';
  }

  @override
  String get polyPeriodFirstFive => 'Erste 5 Innings';

  @override
  String get polyPeriodFirstInning => '1. Inning';

  @override
  String get polyLineSetHandicap => 'Satz-Handicap';

  @override
  String get polyLineTotalGames => 'Spiele gesamt';

  @override
  String get polyLineTotalSets => 'Sätze gesamt';

  @override
  String get polyLineTotalKills => 'Kills gesamt';

  @override
  String get polyLineTotalRounds => 'Runden gesamt';

  @override
  String get polyLineDuration => 'Dauer';

  @override
  String get polyLineTeamTotals => 'Team-Gesamtwerte';

  @override
  String get polyLinePlayers => 'Spieler';

  @override
  String polyLinesNotTrading(int count) {
    return 'Noch kein Handel · $count';
  }

  @override
  String polyLinesSettled(int count) {
    return 'Entschieden · $count';
  }

  @override
  String get polySideOver => 'Über';

  @override
  String get polySideUnder => 'Unter';

  @override
  String get sendPickCardSub => 'Wähle Markt, Seite und Betrag';

  @override
  String get sendPredictionCta => 'Prognose senden';

  @override
  String get sendInvestmentCta => 'Investition senden';

  @override
  String get sendPickYourFriend => 'Dein Freund';

  @override
  String sendPickGets(String who, String amount, String market, String side) {
    return '$who bekommt $amount auf $market — $side';
  }

  @override
  String sendPickSideAtChance(String side, String chance) {
    return '$side bei $chance';
  }

  @override
  String get sendPickHowItWorks => 'Abholen und mit einem Tippen platzieren';

  @override
  String get shareCardPredictionForYou => 'Eine Prognose für dich';

  @override
  String shareCardPredictionForNamed(String name) {
    return '$name, eine Prognose für dich';
  }

  @override
  String get slipShareEnterAmount => 'Gib einen Betrag zum Senden ein';

  @override
  String slipShareMinimum(String amount) {
    return 'Gib mindestens $amount zum Senden ein';
  }

  @override
  String slipShareYesOnly(String outcome) {
    return 'Nur Ja auf $outcome kann gesendet werden. Wechsle zu Ja, um es zu senden.';
  }

  @override
  String get sendPickMarketHow =>
      'Finde einen Markt, wähle Seite und Betrag und tippe dann auf Sal, um zu senden';

  @override
  String slipSendCta(String amount, String side) {
    return '$amount senden · $side';
  }

  @override
  String slipSendYesOnly(String outcome) {
    return 'Nur Ja auf $outcome kann gesendet werden';
  }

  @override
  String get sendPickChipFriend => 'An eine Freundin oder einen Freund';

  @override
  String get sendPickSearchHint => 'Prognosen und Investitionen suchen';

  @override
  String get sendPickSheetTitle => 'Wähle ein Geschenk';

  @override
  String sendPickSheetTitleNamed(String name) {
    return 'Wähle ein Geschenk für $name';
  }

  @override
  String sendPickChipForNamed(String name) {
    return 'Für $name';
  }

  @override
  String sendPickTradeSide(String side) {
    return '$side senden';
  }

  @override
  String get sendPickBarPickOutcome => 'Wähle ein Ergebnis';

  @override
  String sendPickBarBuyingFor(String name) {
    return 'Du kaufst es für $name';
  }

  @override
  String get sendPickBarBuyingForFriend => 'Du kaufst es als Geschenk';

  @override
  String get inviteCardCaps => 'Du bist eingeladen';

  @override
  String inviteCardDiscount(String discount) {
    return '$discount Rabatt';
  }

  @override
  String get inviteCardFees => 'auf Kute-Gebühren';

  @override
  String get inviteCardJoin => 'Komm zu mir auf Kute';

  @override
  String get inviteCardUseCode => 'Nutze meinen Code bei der Anmeldung';

  @override
  String get shareEdgeInviteWelcome =>
      'Ich hab dich hergebracht. Gern geschehen.';

  @override
  String get shareEdgeInviteGroupChat => 'Dein Gruppenchat hat das gebraucht.';

  @override
  String get shareEdgeInviteSurprised => 'Du wurdest empfohlen. Tu überrascht.';

  @override
  String get shareEdgeInviteTwice => 'Lass mich nicht zweimal fragen.';

  @override
  String get shareEdgeInviteChainLetter => 'Kein Kettenbrief. Etwas besser.';

  @override
  String get shareEdgeInviteCut =>
      'Ich kriege einen Anteil. Du Rabatt. Alle sind zufrieden.';

  @override
  String get shareEdgeInviteFees =>
      'Niedrigere Gebühren. Gleich viele Meinungen.';

  @override
  String get shareEdgeInviteDog =>
      'Der Rabatt ist echt. Der Hund bleibt ungerührt.';

  @override
  String get balanceGoalShareMyLevel => 'Mein Level teilen';

  @override
  String get goalCardCaps => 'Mein Level';

  @override
  String get shareEdgeGoalNotFlex => 'Kein Angeben. Nur ein Level.';

  @override
  String get shareEdgeGoalUnimpressed =>
      'Sal hat\'s geprüft. Weiter unbeeindruckt.';

  @override
  String get shareEdgeGoalNoRush => 'Ein Level nach dem anderen. Keine Eile.';

  @override
  String get shareEdgeGoalNobodyAsked =>
      'Keiner hat gefragt. Ich teile trotzdem.';

  @override
  String get shareEdgeGoalSaysNothing =>
      'Sal sagt, das ist nichts. Sagt Sal oft.';

  @override
  String get shareEdgeGoalOnPurpose => 'Langsamer Aufstieg. Mit Absicht.';

  @override
  String get shareEdgeGoalNoTrophy => 'Kein Pokal. Nur ein Hund und ein Level.';

  @override
  String get shareEdgeGoalYourTurn => 'Du bist dran. Sal wartet.';

  @override
  String get receiveArrivesAsBitcoin => 'Kommt als Bitcoin an';

  @override
  String get sendEmailNoLightning => 'E-Mail, keine Lightning-Adresse';

  @override
  String get barNeedLightningAddress => 'Keine Lightning-Adresse';

  @override
  String get orderNoticePlacingPrediction => 'Deine Prognose wird platziert';

  @override
  String get orderNoticePlacingOrder => 'Dein Auftrag wird platziert';

  @override
  String get orderNoticeWaitingMoney => 'Warten, bis dein Geld ankommt';

  @override
  String get orderNoticeConverting => 'Deine Dollar werden umgetauscht';

  @override
  String get orderNoticeSettingUp => 'Dein Konto wird eingerichtet';

  @override
  String get orderNoticeSending => 'Dein Auftrag wird gesendet';

  @override
  String get orderNoticeConfirming => 'Wird mit der Plattform bestätigt';

  @override
  String get orderNoticePredictionPlaced => 'Prognose platziert';

  @override
  String get orderNoticeOrderPlaced => 'Auftrag platziert';

  @override
  String get orderNoticePredictionNotPlaced => 'Prognose nicht platziert';

  @override
  String get orderNoticeOrderNotPlaced => 'Auftrag nicht platziert';

  @override
  String get orderNoticeNotConfirmed => 'Noch nicht bestätigt';

  @override
  String get orderNoticeOpenToSee =>
      'Öffne Kute, um zu sehen, was passiert ist.';

  @override
  String get orderNoticeProgressChannel => 'Aufträge in Bearbeitung';

  @override
  String get orderNoticeProgressChannelDescription =>
      'Der Fortschritt einer Prognose oder eines Auftrags, während Kute im Hintergrund ist.';

  @override
  String get orderNoticeResultChannel => 'Auftragsergebnisse';

  @override
  String get orderNoticeResultChannelDescription =>
      'Ob eine Prognose oder ein Auftrag, der platziert wurde, während Kute im Hintergrund war, durchgegangen ist.';

  @override
  String get predictionsInstant => 'Sofort';

  @override
  String get categoryInstantLengths =>
      '5 Min. · 15 Min. · 1 Stunde · 4 Stunden';

  @override
  String get categoryFiveMinuteMarkets => '5-Minuten-Märkte';

  @override
  String predictRoundNow(String time) {
    return 'Jetzt · $time';
  }

  @override
  String get predictRoundNoPricesYet => 'Noch keine Kurse';

  @override
  String predictQuickWin(String amount, String payout) {
    return '$amount · Gewinn $payout';
  }

  @override
  String predictUpOrDownLength(String asset, String length) {
    return '$asset hoch oder runter · $length';
  }

  @override
  String get standingPlacingPrediction => 'Deine Prognose wird platziert';

  @override
  String get standingPlacingOrder => 'Deine Order wird platziert';

  @override
  String get standingPlacingInvestment => 'Deine Investition wird platziert';

  @override
  String get standingPredictionPlaced => 'Prognose platziert';

  @override
  String get standingOrderPlaced => 'Order platziert';

  @override
  String get standingPredictionFailed =>
      'Deine Prognose wurde nicht platziert. Das Geld liegt in Prognosen, verfügbar.';

  @override
  String get standingOrderFailed =>
      'Deine Order wurde nicht platziert. Das Geld liegt in Investieren, verfügbar.';

  @override
  String get standingPredictionCancelled =>
      'Abgebrochen. Das Geld bleibt in Prognosen, verfügbar.';

  @override
  String get standingOrderCancelled =>
      'Abgebrochen. Das Geld bleibt in Investieren, verfügbar.';

  @override
  String standingPriceMoved(String price) {
    return 'Der Preis ist auf $price gegangen. Tippe, um zum neuen Preis zu platzieren.';
  }

  @override
  String get standingStagePlacing => 'Wird platziert';

  @override
  String get standingStageApproval => 'Braucht deine Zustimmung';

  @override
  String get activityDollarsYield => 'Dollar-Rendite';

  @override
  String chartHintPointOf(int current, int total) {
    return 'Punkt $current von $total: Tippe auf den Chart.';
  }

  @override
  String get chartHintFinishShape =>
      'Tippe erneut auf den letzten Punkt, um abzuschließen.';

  @override
  String get chartToolGroupChannels => 'Kanäle';

  @override
  String get chartToolGroupFibonacci => 'Fibonacci';

  @override
  String get chartToolGroupPositionsMeasure => 'Positionen und Messen';

  @override
  String chartToolGroupShowAll(String group) {
    return 'Alle Werkzeuge: $group';
  }

  @override
  String get chartLineWidth => 'Linienstärke';

  @override
  String get chartFillOpacity => 'Füllung';

  @override
  String get chartDrawingLabels => 'Beschriftungen';

  @override
  String get chartTextSize => 'Textgröße';

  @override
  String get chartFibLevels => 'Niveaus';

  @override
  String chartPositionTarget(String price, String change) {
    return 'Ziel $price  $change';
  }

  @override
  String chartPositionStop(String price, String change) {
    return 'Stop $price  $change';
  }

  @override
  String chartPositionLong(String price, String ratio) {
    return 'Long $price · CRV $ratio';
  }

  @override
  String chartPositionShort(String price, String ratio) {
    return 'Short $price · CRV $ratio';
  }

  @override
  String chartRangeBars(int count, String duration) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Kerzen',
      one: '1 Kerze',
    );
    return '$_temp0 · $duration';
  }

  @override
  String get hlAdvTpNotPlaced => 'Der Take-Profit wurde nicht platziert.';

  @override
  String get hlAdvSlNotPlaced => 'Der Stop-Loss wurde nicht platziert.';

  @override
  String get hlAdvTpSlNotPlaced =>
      'Take-Profit und Stop-Loss wurden nicht platziert.';

  @override
  String hlAdvScaleLegsPlaced(int placed, int total) {
    return 'Nur $placed von $total Orders wurden platziert.';
  }

  @override
  String get hlAdvPartlyFilled => 'Order teilweise ausgeführt';

  @override
  String get hlAdvStillOpen => 'Noch offen';

  @override
  String get hlAdvRestStillOpen => 'Der Rest der Order ist noch offen.';

  @override
  String hlAdvTwapMinimum(String amount) {
    return 'Eine TWAP-Order braucht mindestens $amount.';
  }

  @override
  String hlAdvTwapRunning(int minutes) {
    return 'Deine TWAP-Order läuft $minutes Min.';
  }

  @override
  String hlAdvScaleCountRange(int min, int max) {
    return 'Skalierung nimmt $min bis $max Orders.';
  }

  @override
  String get hlAdvScaleSamePrice =>
      'Start- und Endpreis müssen sich unterscheiden.';

  @override
  String get hlAdvScaleBelowPrice =>
      'Beide Preise müssen unter dem aktuellen Preis liegen.';

  @override
  String get hlAdvScaleAbovePrice =>
      'Beide Preise müssen über dem aktuellen Preis liegen.';

  @override
  String get hlAdvSlPastLiquidation =>
      'Dieser Stop-Loss liegt jenseits des geschätzten Liquidationspreises, die Position könnte also zuerst liquidiert werden.';

  @override
  String get hlAdvTrailingNotApproved =>
      'Die Order wurde ausgeführt, aber der Trailing Stop wurde nicht platziert, weil er nicht bestätigt wurde.';

  @override
  String get getAppBannerTitle => 'Hol dir die Kute-App';

  @override
  String get getAppBannerSubtitle => 'Für iPhone und Android';

  @override
  String get chartPriceScale => 'Preisskala';

  @override
  String get shareOpenInBrowserSafari =>
      'Diese Seite ist in einer anderen App geöffnet. Für Face ID und damit deine Wallet erhalten bleibt, öffne sie in Safari.';

  @override
  String get shareOpenInBrowserChrome =>
      'Diese Seite ist in einer anderen App geöffnet. Um einen Passkey zu nutzen und deine Wallet zu behalten, öffne sie in Chrome.';

  @override
  String get shareOpenInAppBody => 'Du hast die Kute-App? Öffne es dort.';

  @override
  String get shareOpenInApp => 'In der App öffnen';

  @override
  String get hlLeftLedgerStopsOpen =>
      'Das Schließen mit einem Ledger storniert die Stop- und Take-Profit-Aufträge der Position nicht: Jede Stornierung braucht deinen Ledger. Storniere sie unter Aufträge, damit sie keine neue Position schließen.';

  @override
  String get maxChoiceDollars => 'Dollar';

  @override
  String get maxChoiceWallet => 'Dollar und Bitcoin';

  @override
  String get maxChoiceWalletNote =>
      'Dein Bitcoin wird für diesen Auftrag in Dollar getauscht.';

  @override
  String get passkeyFoundTitleOne => 'Wir haben dein Wallet gefunden';

  @override
  String get passkeyFoundTitleMany => 'Wir haben deine Wallets gefunden';

  @override
  String passkeyFoundBodyOne(String method) {
    return 'Es ist mit $method gesichert. Stell es wieder her oder erstelle ein neues Wallet.';
  }

  @override
  String passkeyFoundBodyMany(String method) {
    return 'Sie sind mit $method gesichert. Stell eins wieder her oder erstelle ein neues Wallet.';
  }

  @override
  String get passkeyFoundRestore => 'Wiederherstellen';

  @override
  String get passkeyFoundCreateNew => 'Neues Wallet erstellen';

  @override
  String get passkeyFoundFindOlder => 'Ältere Wallets suchen';

  @override
  String get passkeyFoundFindNewer => 'Neuere Wallets suchen';

  @override
  String get passkeyReadyTitle => 'Wallet erstellen';

  @override
  String passkeyReadyBody(String method) {
    return '$method ist bereit. Dein Wallet damit erstellen?';
  }

  @override
  String get orderWaiting => 'Offen';

  @override
  String positionCardStopChip(String price) {
    return 'Stop $price';
  }

  @override
  String positionCardTakeProfitChip(String price) {
    return 'Take-Profit $price';
  }

  @override
  String waitingPolyBuyLine(String outcome, String price) {
    return '$outcome kaufen · zu $price oder weniger';
  }

  @override
  String waitingPolySellLine(String outcome, String price) {
    return '$outcome verkaufen · zu $price oder mehr';
  }

  @override
  String waitingNowFillsAt(String now, String price) {
    return 'Jetzt $now · ausgeführt bei $price';
  }

  @override
  String waitingFillsAt(String price) {
    return 'Ausgeführt bei $price';
  }

  @override
  String waitingBuyAt(String price) {
    return 'kaufen zu $price';
  }

  @override
  String waitingSellAt(String price) {
    return 'verkaufen zu $price';
  }

  @override
  String waitingNowAbove(String now, String percent) {
    return 'Jetzt $now · $percent über deinem Preis';
  }

  @override
  String waitingNowBelow(String now, String percent) {
    return 'Jetzt $now · $percent unter deinem Preis';
  }

  @override
  String waitingNowAtPrice(String now) {
    return 'Jetzt $now · bei deinem Preis';
  }

  @override
  String waitingTwapElapsed(String percent) {
    return '$percent % vergangen';
  }

  @override
  String get orderScreenYourPrice => 'Dein Preis';

  @override
  String get orderScreenNow => 'Jetzt';

  @override
  String orderScreenAbove(String percent) {
    return '$percent darüber';
  }

  @override
  String orderScreenBelow(String percent) {
    return '$percent darunter';
  }

  @override
  String get orderScreenFilledSoFar => 'Bisher ausgeführt';

  @override
  String get orderScreenChangePrice => 'Preis ändern';

  @override
  String get orderScreenChangePriceSub => 'Zieh deine Preislinie im Chart';

  @override
  String get orderScreenCancel => 'Auftrag stornieren';

  @override
  String get orderScreenEnded => 'Nicht mehr offen';

  @override
  String get webMovedTitle => 'Kute Money ist umgezogen';

  @override
  String webMovedBodyPasskey(String address, String method) {
    return 'Kute Money ist jetzt unter $address. Melde dich dort mit $method an.';
  }

  @override
  String webMovedBodyPhrase(String address) {
    return 'Kute Money ist jetzt unter $address. Schreib deine 12 Wörter auf und melde dich dann dort mit ihnen an.';
  }

  @override
  String webMovedOpen(String address) {
    return '$address öffnen';
  }

  @override
  String get passkeyChoiceFooterWeb =>
      'Dein Login wird von deinem Browser oder Passwortmanager als Passkey gespeichert. Behalte diesen Passkey, dann kommst du jederzeit wieder rein.';

  @override
  String get restoreUsePasskeyWeb => 'Deinen Passkey verwenden';

  @override
  String get restorePasskeyFailedWeb =>
      'Kute konnte dieses Wallet mit deinem Passkey nicht wiederherstellen. Versuche es erneut.';
}
