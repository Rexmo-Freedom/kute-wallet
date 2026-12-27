// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Modern Greek (`el`).
class AppLocalizationsEl extends AppLocalizations {
  AppLocalizationsEl([String locale = 'el']) : super(locale);

  @override
  String slipFundingInInvestingNormalTicket(String amount) {
    return 'Τα $amount σου είναι στις Επενδύσεις. Η φόρμα επανήλθε σε κανονική εντολή 1x.';
  }

  @override
  String slipFundingInDollarsNormalTicket(String amount) {
    return 'Τα $amount σου είναι στα Δολάρια. Η φόρμα επανήλθε σε κανονική εντολή 1x.';
  }

  @override
  String get slipAdvancedOrderOnItsWay =>
      'Η εντολή σας από τις Προηγμένες είναι ακόμη καθ\' οδόν. Μπορείτε να τοποθετήσετε νέα μόλις ολοκληρωθεί.';

  @override
  String get hlNoOrderMoneyInInvesting =>
      'Δεν τοποθετήθηκε καμία εντολή. Τα χρήματα βρίσκονται στο υπόλοιπο επενδύσεών σας.';

  @override
  String get hlExpoMoveNotReduceOnly =>
      'Αυτή η εντολή δεν είναι μόνο για μείωση, οπότε δεν μπορεί να μετακινηθεί όσο η θέση σας εδώ χρησιμοποιεί μόχλευση ή κοινό υπόλοιπο. Ακυρώστε τη και τοποθετήστε εντολή μόνο για μείωση.';

  @override
  String get slipLiqDependsOnShared =>
      'Εξαρτάται από τις άλλες θέσεις που μοιράζονται αυτό το υπόλοιπο';

  @override
  String get slipLiqNoteTiers =>
      'Οι μεγάλες θέσεις ρευστοποιούνται νωρίτερα (τα κλιμάκια περιθωρίου της πλατφόρμας).';

  @override
  String get hlExpoReductionNoBracket =>
      'Μια εντολή που μειώνει αυτή τη θέση αποστέλλεται μόνο για μείωση, οπότε δεν μπορεί να έχει take profit ή stop loss. Αφαιρέστε τα για να την τοποθετήσετε.';

  @override
  String get hlLeverageNotAvailable =>
      'Η μόχλευση δεν είναι διαθέσιμη αυτή τη στιγμή.';

  @override
  String get hlExpoAboveOffer =>
      'Αυτή η θέση χρησιμοποιεί περισσότερη μόχλευση από όση προσφέρεται εδώ, οπότε μπορείτε μόνο να τη μειώσετε ή να την κλείσετε.';

  @override
  String get hlExpoCloseFirst =>
      'Αυτή η θέση χρησιμοποιεί μόχλευση ή κοινό υπόλοιπο. Κλείστε τη πριν ανοίξετε την αντίθετη πλευρά.';

  @override
  String get hlLeverageSettingGone =>
      'Η θέση ή οι εντολές για τις οποίες υπολογίστηκε αυτή η εντολή δεν υπάρχουν πια. Ελέγξτε ξανά την εντολή.';

  @override
  String hlSimpleTicketPosition(String setting) {
    return 'Η θέση σας σε αυτή την αγορά χρησιμοποιεί $setting. Η αύξησή της γίνεται από τις Προηγμένες.';
  }

  @override
  String hlSimpleTicketOrders(String setting) {
    return 'Οι ανοιχτές εντολές σας σε αυτή την αγορά χρησιμοποιούν $setting. Νέες εντολές εδώ τοποθετούνται από τις Προηγμένες.';
  }

  @override
  String get slipLiqNotEstimated => 'Χωρίς εκτίμηση';

  @override
  String get hlExpoCrossPosition =>
      'Αυτή η θέση χρησιμοποιεί κοινό υπόλοιπο, οπότε εδώ μπορείτε μόνο να τη μειώσετε ή να την κλείσετε.';

  @override
  String hlLeverageAboveMarketMax(int max) {
    return 'Αυτή η αγορά επιτρέπει μόχλευση έως $max×.';
  }

  @override
  String get hlCrossMarginUnavailable =>
      'Το κοινό υπόλοιπο δεν είναι διαθέσιμο για αυτή την εντολή.';

  @override
  String hlLeverageSetByPosition(String setting) {
    return 'Η θέση σας σε αυτή την αγορά χρησιμοποιεί $setting. Μια εντολή εδώ πρέπει να χρησιμοποιεί το ίδιο.';
  }

  @override
  String hlLeverageSetByOrders(String setting) {
    return 'Οι ανοιχτές εντολές σας σε αυτή την αγορά χρησιμοποιούν $setting. Μια εντολή εδώ πρέπει να χρησιμοποιεί το ίδιο.';
  }

  @override
  String get hlLeverageSettingUnreadable =>
      'Δεν ήταν δυνατός ο έλεγχος της μόχλευσης αυτής της αγοράς. Δοκιμάστε ξανά σε λίγο.';

  @override
  String get hlLeverageSettingChecking =>
      'Έλεγχος της μόχλευσης αυτής της αγοράς.';

  @override
  String hlLeverageLossLine(String leverage, String pct) {
    return 'Με $leverage×, μια κίνηση περίπου $pct% εναντίον σας χάνει ολόκληρο το ποσό.';
  }

  @override
  String get hlLeverageSharedLine =>
      'Με κοινό υπόλοιπο, μια ζημιά σε αυτή τη θέση μπορεί να πάρει και τα υπόλοιπα χρήματά σας στις Επενδύσεις, όχι μόνο αυτό το ποσό.';

  @override
  String get hlLeverageLockedPosition =>
      'Ορίζεται από την ανοιχτή θέση σας σε αυτή την αγορά.';

  @override
  String get hlLeverageLockedOrders =>
      'Ορίζεται από τις ανοιχτές εντολές σας σε αυτή την αγορά.';

  @override
  String get hlExpoLeveragedPosition =>
      'Αυτή η θέση χρησιμοποιεί μόχλευση, οπότε εδώ μπορείτε μόνο να τη μειώσετε ή να την κλείσετε.';

  @override
  String get webBiometricOfferBody =>
      'Την επόμενη φορά, ανοίξτε το Kute χωρίς να πληκτρολογήσετε το PIN. Το PIN σας εξακολουθεί να λειτουργεί.';

  @override
  String get webBiometricOfferFailed =>
      'Δεν ήταν δυνατή η ενεργοποίηση σε αυτό το πρόγραμμα περιήγησης. Το PIN σας εξακολουθεί να ανοίγει το Kute.';

  @override
  String webBiometricOfferWalletTitle(String method) {
    return 'Ανοίξτε το Kute με $method';
  }

  @override
  String webBiometricOfferWalletBody(String method) {
    return 'Χρησιμοποιήστε το ίδιο $method με το πορτοφόλι σας αντί για το PIN. Δεν δημιουργείται νέο passkey.';
  }

  @override
  String get webBiometricBrowserPasskeyTitle =>
      'Αποθήκευση passkey για αυτό το πρόγραμμα περιήγησης;';

  @override
  String get webBiometricBrowserPasskeyBody =>
      'Αν το ενεργοποιήσετε, αποθηκεύεται ένα passkey για αυτό το πρόγραμμα περιήγησης στη διαχείριση κωδικών σας. Ανοίγει το Kute μόνο εδώ και το PIN σας εξακολουθεί να λειτουργεί.';

  @override
  String get hlExpoNothingToReduce =>
      'Δεν υπάρχει εδώ θέση που να μπορεί να μειώσει αυτή η εντολή.';

  @override
  String get hlRejectNoAccount =>
      'Δεν υπάρχουν ακόμη χρήματα για συναλλαγές. Προσθέστε χρήματα πριν υποβάλετε αυτή την εντολή.';

  @override
  String get hlExpoPositionUnknown =>
      'Δεν ήταν δυνατός ο έλεγχος της θέσης σας σε αυτή την αγορά. Δοκιμάστε ξανά σε λίγο.';

  @override
  String get hlProtectStopBelowPrice =>
      'Ορίστε το stop loss κάτω από την τρέχουσα τιμή, αλλιώς κλείνει αμέσως τη θέση.';

  @override
  String get hlProtectStopAbovePrice =>
      'Ορίστε το stop loss πάνω από την τρέχουσα τιμή, αλλιώς κλείνει αμέσως τη θέση.';

  @override
  String get hlProtectTakeAbovePrice =>
      'Ορίστε το take profit πάνω από την τρέχουσα τιμή, αλλιώς κλείνει αμέσως τη θέση.';

  @override
  String get hlProtectTakeBelowPrice =>
      'Ορίστε το take profit κάτω από την τρέχουσα τιμή, αλλιώς κλείνει αμέσως τη θέση.';

  @override
  String get hlProtectLimitAtOrBelowTrigger =>
      'Ορίστε την τιμή ορίου ίση ή κάτω από την τιμή ενεργοποίησης.';

  @override
  String get hlProtectLimitAtOrAboveTrigger =>
      'Ορίστε την τιμή ορίου ίση ή πάνω από την τιμή ενεργοποίησης.';

  @override
  String get hlProtectStopPastLiquidation =>
      'Αυτό το stop είναι πέρα από την τιμή ρευστοποίησης: η θέση θα ρευστοποιούνταν πριν ενεργοποιηθεί.';

  @override
  String get hlProtectLimitFillsNow =>
      'Αυτή η τιμή είναι πέρα από την τιμή αγοράς: εκτελείται τώρα, με την υψηλότερη χρέωση taker.';

  @override
  String hlProtectCloseCancelsOrders(int count) {
    return 'Το κλείσιμο ολόκληρης της θέσης ακυρώνει και τις εντολές stop και take profit ($count).';
  }

  @override
  String get hlProtectOrdersCancelledRow => 'Ακυρωμένες εντολές προστασίας';

  @override
  String get hlProtectOrdersNotCancelledRow =>
      'Εντολές προστασίας ακόμη ανοιχτές';

  @override
  String get hlProtectCancelAfterCloseFailed =>
      'Οι εντολές stop και take profit δεν ακυρώθηκαν. Ακυρώστε τις στις Εντολές, ώστε να μην κλείσουν νέα θέση.';

  @override
  String get hlProtectReplaceCancelFailed =>
      'Το νέο stop loss τοποθετήθηκε, αλλά το παλιό δεν ακυρώθηκε. Ακυρώστε το στις Εντολές.';

  @override
  String hlProtectExistingStop(String price) {
    return 'Αυτή η θέση έχει ήδη stop loss στα $price. Με την αντικατάσταση, το παλιό ακυρώνεται μόνο αφού τοποθετηθεί το νέο.';
  }

  @override
  String hlProtectExistingStops(int count) {
    return 'Αυτή η θέση έχει ήδη stop loss: $count. Με την αντικατάσταση, τα παλιά ακυρώνονται μόνο αφού τοποθετηθεί το νέο.';
  }

  @override
  String get hlProtectReplaceStop => 'Αντικατάσταση';

  @override
  String get hlProtectAddStop => 'Προσθήκη άλλου';

  @override
  String get hlProtectCancelAllTitle => 'Ακύρωση όλων των εντολών;';

  @override
  String hlProtectCancelAllCount(int count) {
    return 'Έτσι ακυρώνετε όλες τις ανοιχτές εντολές ($count).';
  }

  @override
  String hlProtectCancelAllWithStops(int count, int stops) {
    return 'Έτσι ακυρώνετε όλες τις ανοιχτές εντολές ($count), μαζί με όσες προστατεύουν θέση: $stops.';
  }

  @override
  String get hlProtectCancelAllPredictionsToo =>
      'Ακυρώνονται και οι εντολές σας στο Predictions.';

  @override
  String hlProtectSizeLeft(String left, String total) {
    return 'Απομένουν $left από $total';
  }

  @override
  String hlProtectPercentFilled(String percent) {
    return 'Εκτελέστηκε $percent%';
  }

  @override
  String get hlProtectTrailPending =>
      'Το τελευταίο σας trailing stop σε αυτή την αγορά δεν έχει επιβεβαιωθεί ακόμη. Ελέγξτε τις ανοιχτές εντολές σας. Δεν στάλθηκε δεύτερη εντολή.';

  @override
  String hlProtectStopAt(String price) {
    return 'Stop στα $price';
  }

  @override
  String get hlProtectCancelOrderTitle => 'Ακύρωση αυτής της εντολής;';

  @override
  String get totalBalance => 'Συνολικό υπόλοιπο';

  @override
  String get or => 'ή';

  @override
  String get recoverAccount => 'Ανάκτηση λογαριασμού';

  @override
  String get recoverPickWalletOne => 'Επαναφορά αυτού του πορτοφολιού;';

  @override
  String get recoverPickWalletMany => 'Διάλεξε πορτοφόλι για επαναφορά';

  @override
  String get setPin => 'Ορισμός PIN';

  @override
  String get unlock => 'Ξεκλείδωμα';

  @override
  String get exchange => 'Ανταλλακτήριο';

  @override
  String get pay => 'Πληρωμή';

  @override
  String get home => 'Αρχική';

  @override
  String get analytics => 'Αναλύσεις';

  @override
  String get currency => 'Νόμισμα';

  @override
  String get language => 'Γλώσσα';

  @override
  String get bitcoinUnit => 'Μονάδα Bitcoin';

  @override
  String get deleteWallet => 'Διαγραφή πορτοφολιού';

  @override
  String get receiving => 'Λήψη';

  @override
  String get sending => 'Αποστολή';

  @override
  String get portuguese => 'Πορτογαλικά';

  @override
  String get english => 'Αγγλικά';

  @override
  String get assets => 'Στοιχεία';

  @override
  String get comingSoon => 'Έρχεται σύντομα';

  @override
  String get swap => 'Ανταλλαγή';

  @override
  String get receive => 'Λήψη';

  @override
  String get fastest => 'Ταχύτατη';

  @override
  String get paste => 'Επικόλληση';

  @override
  String get flash => 'Φλας';

  @override
  String get sent => 'Στάλθηκε';

  @override
  String get received => 'Ελήφθη';

  @override
  String get fee => 'Χρέωση';

  @override
  String get allTransactions => 'Όλες οι συναλλαγές';

  @override
  String get confirm => 'Επιβεβαίωση';

  @override
  String get cancel => 'Ακύρωση';

  @override
  String get yes => 'Ναι';

  @override
  String get outgoing => 'Εξερχόμενη';

  @override
  String get incoming => 'Εισερχόμενη';

  @override
  String get multiple => 'Πολλαπλά';

  @override
  String get amount => 'Ποσό';

  @override
  String get type => 'Τύπος';

  @override
  String get invoice => 'Τιμολόγιο';

  @override
  String get pleaseAuthenticateToOpenTheApp =>
      'Ταυτοποιήσου για να ανοίξεις την εφαρμογή';

  @override
  String get invalidAddress => 'Μη έγκυρη διεύθυνση';

  @override
  String get transactionSent => 'Η συναλλαγή στάλθηκε';

  @override
  String get transactionReceived => 'Η συναλλαγή ελήφθη';

  @override
  String get unconfirmed => 'Μη επιβεβαιωμένη';

  @override
  String get confirmed => 'Επιβεβαιωμένη';

  @override
  String get unknown => 'Άγνωστο';

  @override
  String get burn => 'Καύση';

  @override
  String get settings => 'Ρυθμίσεις';

  @override
  String get swaps => 'Ανταλλαγές';

  @override
  String get orderId => 'ID εντολής';

  @override
  String get receivedAt => 'Ελήφθη στις';

  @override
  String get sendTransaction => 'Αποστολή συναλλαγής';

  @override
  String get status => 'Κατάσταση';

  @override
  String get confirmations => 'Επιβεβαιώσεις';

  @override
  String get needed => 'Απαιτούνται';

  @override
  String get processing => 'Σε επεξεργασία';

  @override
  String get done => 'Τέλος';

  @override
  String get error => 'Σφάλμα';

  @override
  String get details => 'Λεπτομέρειες';

  @override
  String get days => 'Ημέρες';

  @override
  String get weeks => 'Εβδομάδες';

  @override
  String get amountIsTooSmall => 'Το ποσό είναι πολύ μικρό';

  @override
  String get deleted => 'Διαγράφηκε';

  @override
  String get delete => 'Διαγραφή';

  @override
  String get claimed => 'Εισπράχθηκε';

  @override
  String get claim => 'Είσπραξη';

  @override
  String get currentBalance => 'Τρέχον υπόλοιπο';

  @override
  String get addressCopiedToClipboard => 'Η διεύθυνση αντιγράφηκε στο πρόχειρο';

  @override
  String get refund => 'Επιστροφή χρημάτων';

  @override
  String get custom => 'Προσαρμογή';

  @override
  String get spending => 'Δαπάνες';

  @override
  String get income => 'Έσοδα';

  @override
  String get words => 'λέξεις';

  @override
  String get word => 'Λέξη';

  @override
  String get backupWallet => 'Αντίγραφο ασφαλείας πορτοφολιού';

  @override
  String get verify => 'Επαλήθευση';

  @override
  String get incorrectSelectionsPleaseTryAgain =>
      'Λάθος επιλογές. Δοκίμασε ξανά.';

  @override
  String get balance => 'Υπόλοιπο';

  @override
  String get today => ' σήμερα';

  @override
  String get skip => 'Παράλειψη';

  @override
  String get send => 'Αποστολή';

  @override
  String get change => 'ρέστα';

  @override
  String get services => 'Υπηρεσίες';

  @override
  String get wallets => 'Πορτοφόλια';

  @override
  String get security => 'Ασφάλεια';

  @override
  String get logout => 'Αποσύνδεση';

  @override
  String get networkFee => 'Χρέωση δικτύου';

  @override
  String get failed => 'Απέτυχε';

  @override
  String get retry => 'Επανάληψη';

  @override
  String get createWallet => 'Δημιουργία πορτοφολιού';

  @override
  String get dashboards => 'Πίνακες';

  @override
  String get charts => 'Γραφήματα';

  @override
  String get history => 'ιστορικό';

  @override
  String get transactionDetails => 'Λεπτομέρειες συναλλαγής';

  @override
  String get date => 'Ημερομηνία';

  @override
  String get pending => 'Σε εκκρεμότητα';

  @override
  String get origin => 'Προέλευση';

  @override
  String get name => 'Όνομα';

  @override
  String get completed => 'Ολοκληρώθηκε';

  @override
  String get instant => 'Άμεση';

  @override
  String get openSupportChat => 'Άνοιγμα συνομιλίας υποστήριξης';

  @override
  String get paymentId => 'ID πληρωμής';

  @override
  String get welcome => 'Καλώς ήρθες,';

  @override
  String get dailyLimit => 'Ημερήσιο όριο';

  @override
  String get recover => 'Ανάκτηση';

  @override
  String get affiliate => 'Συνεργάτης';

  @override
  String get share => 'Κοινοποίηση';

  @override
  String get copy => 'Αντιγραφή';

  @override
  String get silver => 'Silver';

  @override
  String get gold => 'Gold';

  @override
  String get registered => 'Εγγεγραμμένοι:';

  @override
  String get submit => 'Υποβολή';

  @override
  String get affiliateCode => 'Κωδικός συνεργάτη';

  @override
  String get close => 'Κλείσιμο';

  @override
  String get insufficientFunds => 'Ανεπαρκή κεφάλαια';

  @override
  String get waiting => 'Σε αναμονή';

  @override
  String get amounts => 'Ποσά';

  @override
  String get fees => 'Χρεώσεις';

  @override
  String get awaitingPayment => 'Αναμονή πληρωμής';

  @override
  String get about => 'Σχετικά με ';

  @override
  String get paymentReceived => 'Η πληρωμή ελήφθη';

  @override
  String get totalFees => 'Συνολικές χρεώσεις';

  @override
  String get confirmPin => 'Επιβεβαίωση PIN';

  @override
  String get pinsDoNotMatch => 'Τα PIN δεν ταιριάζουν';

  @override
  String get attemptsRemaining => 'απομένουν προσπάθειες';

  @override
  String get support => 'Υποστήριξη';

  @override
  String get price => 'Τιμή: ';

  @override
  String get register => 'Εγγραφή';

  @override
  String get bitcoin => 'Bitcoin';

  @override
  String get username => 'Όνομα χρήστη';

  @override
  String get payments => 'πληρωμές';

  @override
  String get migrate => 'Μεταφορά';

  @override
  String get invalidInput => 'Μη έγκυρη εισαγωγή';

  @override
  String get warning => 'Προειδοποίηση';

  @override
  String get information => 'Πληροφορίες';

  @override
  String get fromAsset => 'Από στοιχείο';

  @override
  String get toAsset => 'Σε στοιχείο';

  @override
  String get providerFee => 'Χρέωση παρόχου';

  @override
  String get networkFee2 => 'Χρέωση δικτύου';

  @override
  String get minAmount => 'Ελάχιστο ποσό';

  @override
  String get price2 => 'Τιμή';

  @override
  String get feeRate => 'Ρυθμός χρέωσης';

  @override
  String get loading => 'Φόρτωση...';

  @override
  String get buy => 'Αγορά';

  @override
  String get sell => 'Πώληση';

  @override
  String get deposit => 'Κατάθεση';

  @override
  String get serviceFee => 'Χρέωση υπηρεσίας';

  @override
  String get store => 'Κατάστημα';

  @override
  String get paymentStatus => 'Κατάσταση πληρωμής';

  @override
  String get paid => 'Πληρώθηκε';

  @override
  String get asset => 'Στοιχείο';

  @override
  String get recipient => 'Παραλήπτης';

  @override
  String get confirmation => 'Επιβεβαίωση';

  @override
  String get transactionId => 'ID συναλλαγής';

  @override
  String get copied => 'Αντιγράφηκε';

  @override
  String get blocks => 'μπλοκ';

  @override
  String get purchase => 'Αγορά';

  @override
  String get purchaseBitcoin => 'Αγορά Bitcoin';

  @override
  String get next => 'Επόμενο';

  @override
  String get accounts => 'Λογαριασμοί';

  @override
  String get searchAction => 'Αναζήτηση';

  @override
  String get all => 'ΟΛΑ';

  @override
  String get confirmTransaction => 'Επιβεβαίωση συναλλαγής';

  @override
  String get syncing => 'Συγχρονισμός';

  @override
  String get online => 'Σε σύνδεση';

  @override
  String get offline => 'Εκτός σύνδεσης';

  @override
  String get transactions => 'Συναλλαγές';

  @override
  String get optional => '(Προαιρετικό)';

  @override
  String get recipientAddress => 'Διεύθυνση παραλήπτη';

  @override
  String get variation => 'Μεταβολή';

  @override
  String get chatWithSupport => 'Συνομιλία με υποστήριξη';

  @override
  String get id => 'ID';

  @override
  String get from => 'Από';

  @override
  String get to => 'Προς';

  @override
  String get paymentMethod => 'Τρόπος πληρωμής';

  @override
  String get provider => 'Πάροχος';

  @override
  String get sync => 'Συγχρονισμός';

  @override
  String get min => 'Ελάχ.';

  @override
  String get max => 'Μέγ.';

  @override
  String get amountUseMaximum => 'Χρήση μέγιστου';

  @override
  String get serviceFee2 => 'Χρέωση υπηρεσίας';

  @override
  String get backupCompleted => 'Το αντίγραφο ασφαλείας ολοκληρώθηκε';

  @override
  String get waitingForDeposit => 'Αναμονή κατάθεσης';

  @override
  String get refundInProgress => 'Επιστροφή χρημάτων σε εξέλιξη';

  @override
  String get shift => 'Shift';

  @override
  String get expiresAt => 'Λήγει στις';

  @override
  String get coin => 'Νόμισμα';

  @override
  String get network => 'Δίκτυο';

  @override
  String get address => 'Διεύθυνση';

  @override
  String get memo => 'Σημείωμα';

  @override
  String get networkFeeUsd => 'Χρέωση δικτύου σε USD';

  @override
  String get save => 'Αποθήκευση';

  @override
  String get copiedToClipboard => 'Αντιγράφηκε στο πρόχειρο';

  @override
  String get expired => 'Έληξε';

  @override
  String get receiveAddress => 'Διεύθυνση λήψης';

  @override
  String get mandatory => '(Υποχρεωτικό)';

  @override
  String get refreshing => 'Ανανέωση';

  @override
  String get release => 'Αποδέσμευση';

  @override
  String get insufficientBalance => 'Ανεπαρκές υπόλοιπο';

  @override
  String get welcomeBack => 'Καλώς ήρθες ξανά';

  @override
  String get forgotPin2 => 'Ξέχασες το PIN;';

  @override
  String get biometricUnlock => 'Βιομετρικό ξεκλείδωμα';

  @override
  String get createAPin => 'Δημιούργησε ένα PIN';

  @override
  String get confirmYourPin => 'Επιβεβαίωσε το PIN σου';

  @override
  String get depositAddress => 'Διεύθυνση κατάθεσης';

  @override
  String get rate => 'Ισοτιμία';

  @override
  String get marketData => 'Δεδομένα αγοράς';

  @override
  String get swapInitiated => 'Η ανταλλαγή ξεκίνησε';

  @override
  String get reverse => 'Αντιστροφή';

  @override
  String get refunded => 'Επιστράφηκε';

  @override
  String get comment => 'Σχόλιο';

  @override
  String get pleaseEnterAValidAmount => 'Βάλε ένα έγκυρο ποσό';

  @override
  String get usernameUpdatedSuccessfully => 'Το όνομα χρήστη ενημερώθηκε!';

  @override
  String get editUsername => 'Επεξεργασία ονόματος χρήστη';

  @override
  String get editLightningAddress => 'Επεξεργασία διεύθυνσης Lightning';

  @override
  String get pleaseEnterAUsername => 'Βάλε ένα όνομα χρήστη.';

  @override
  String get saveChanges => 'Αποθήκευση αλλαγών';

  @override
  String get usernameAlreadyExists => 'Το όνομα χρήστη υπάρχει ήδη';

  @override
  String get anErrorOccurredPleaseTryAgain =>
      'Παρουσιάστηκε σφάλμα. Δοκίμασε ξανά.';

  @override
  String get paymentPending => 'Πληρωμή σε εκκρεμότητα';

  @override
  String get expires => 'Λήγει';

  @override
  String get description => 'Περιγραφή';

  @override
  String get onChainTxid => 'TXID on-chain';

  @override
  String get paymentHash => 'Hash πληρωμής';

  @override
  String get sendTx => 'Αποστολή TX';

  @override
  String get verifyBackup => 'Επαλήθευση αντιγράφου ασφαλείας';

  @override
  String get slow => 'Αργή';

  @override
  String get fast => 'Γρήγορη';

  @override
  String get edit => 'Επεξεργασία';

  @override
  String get transactionIdCopied => 'Το ID συναλλαγής αντιγράφηκε';

  @override
  String get quoting => 'Λήψη τιμής';

  @override
  String get valuation => 'Αποτίμηση';

  @override
  String get allocation => 'Κατανομή';

  @override
  String get checking => 'Έλεγχος...';

  @override
  String get comingSoon2 => 'Έρχεται σύντομα';

  @override
  String get sendTo => 'Αποστολή σε';

  @override
  String get quoteExpired => 'Η προσφορά τιμής έληξε';

  @override
  String get account => 'Λογαριασμός';

  @override
  String get actionRequired => 'Απαιτείται ενέργεια';

  @override
  String get activeWallet => 'Ενεργό πορτοφόλι';

  @override
  String get activity => 'Δραστηριότητα';

  @override
  String get addressCopied => 'Η διεύθυνση αντιγράφηκε';

  @override
  String get addressMismatchTheAddressOnYourJadeDoesNotMatch =>
      'Ασυμφωνία διεύθυνσης! Η διεύθυνση στο Jade σου δεν ταιριάζει.';

  @override
  String get addressMismatchTheAddressOnYourLedgerDoesNotMatch =>
      'Ασυμφωνία διεύθυνσης! Η διεύθυνση στο Ledger σου δεν ταιριάζει.';

  @override
  String get addressVerifiedOnJade => 'Η διεύθυνση επαληθεύτηκε στο Jade';

  @override
  String get addressVerifiedOnLedger => 'Η διεύθυνση επαληθεύτηκε στο Ledger';

  @override
  String get afterYourDeviceSignsTheTransactionScanTheSignedQrCodeItDisplays =>
      'Αφού η συσκευή σου υπογράψει τη συναλλαγή, σάρωσε τον υπογεγραμμένο κωδικό QR που εμφανίζει.';

  @override
  String get appPin => 'PIN εφαρμογής';

  @override
  String get appearance => 'Εμφάνιση';

  @override
  String get available => 'Διαθέσιμο';

  @override
  String get avg => 'Μ.Ο.';

  @override
  String get btc => 'BTC';

  @override
  String get back => 'Πίσω';

  @override
  String get bitcoinAddress => 'Διεύθυνση Bitcoin';

  @override
  String get bitcoinNetwork => 'Δίκτυο Bitcoin';

  @override
  String get bitcoinLightningSpark => 'Bitcoin, Lightning & Spark';

  @override
  String get blockHeight => 'Ύψος μπλοκ';

  @override
  String get buys => 'Αγορές';

  @override
  String get changeUnlockCode => 'Αλλαγή κωδικού ξεκλειδώματος';

  @override
  String get chooseWhichWalletsToIncludeInTheReport =>
      'Διάλεξε ποια πορτοφόλια θα συμπεριληφθούν στην αναφορά.';

  @override
  String get claimDeposit => 'Είσπραξη κατάθεσης';

  @override
  String get clear => 'Εκκαθάριση';

  @override
  String get confirmClaim => 'Επιβεβαίωση είσπραξης';

  @override
  String get connectSign => 'Σύνδεση & υπογραφή';

  @override
  String get continueLabel => 'Συνέχεια';

  @override
  String get createdAt => 'Δημιουργήθηκε στις';

  @override
  String get creatingWallet => 'Δημιουργία πορτοφολιού...';

  @override
  String get currentWallet => 'Τρέχον πορτοφόλι';

  @override
  String get darkMode => 'Σκοτεινή λειτουργία';

  @override
  String get deselectAll => 'Αποεπιλογή όλων';

  @override
  String get destinationNetwork => 'Δίκτυο προορισμού';

  @override
  String get displayCurrency => 'Νόμισμα εμφάνισης';

  @override
  String get electrumNode => 'Διακομιστής Bitcoin';

  @override
  String get encrypted => 'Κρυπτογραφημένο';

  @override
  String get ensureTheNodeIsActiveIncorrectNodesMayShowIncorrectBalances =>
      'Βεβαιώσου ότι ο κόμβος είναι ενεργός. Λάθος κόμβοι μπορεί να δείχνουν λάθος υπόλοιπα.';

  @override
  String get enterAmount => 'Βάλε ένα ποσό.';

  @override
  String enterAAssetCodeAddress(String assetCode) {
    return 'Βάλε μια διεύθυνση $assetCode';
  }

  @override
  String get enterYourPinOnTheJadeDevice =>
      'Βάλε το PIN σου στη συσκευή Jade...';

  @override
  String get errorLoadingUtxos => 'Δεν ήταν δυνατή η φόρτωση των νομισμάτων';

  @override
  String get errorLoadingData => 'Σφάλμα φόρτωσης δεδομένων';

  @override
  String get errorLoadingPriceData => 'Σφάλμα φόρτωσης τιμών';

  @override
  String get export => 'Εξαγωγή';

  @override
  String get exportPeriod => 'Περίοδος';

  @override
  String get exportPeriodAllTime => 'Όλο το διάστημα';

  @override
  String get exportPeriodThisYear => 'Φέτος';

  @override
  String get exportPeriodLastYear => 'Πέρσι';

  @override
  String get exportPeriodLast90Days => 'Τελευταίες 90 ημέρες';

  @override
  String get exportOrientationOnly =>
      'Αυτή η αναφορά είναι μόνο για προσωπικό προσανατολισμό. Δεν είναι φορολογικό έγγραφο και μπορεί να είναι ελλιπής ή ανακριβής.';

  @override
  String get exportActivitySubtitle =>
      'Αναφορά PDF ή υπολογιστικό φύλλο CSV με τη δραστηριότητα του πορτοφολιού, των επενδύσεων και των προβλέψεών σου';

  @override
  String get exportTransactionsSheetTitle => 'Εξαγωγή συναλλαγών';

  @override
  String get exported => 'Εξήχθη';

  @override
  String get failedToGetAddress => 'Αποτυχία λήψης διεύθυνσης';

  @override
  String get failedToLoadUtxos => 'Δεν ήταν δυνατή η φόρτωση των νομισμάτων';

  @override
  String get fasterIsMoreExpensiveSlowerIsCheaperButTakesLonger =>
      'Η πιο γρήγορη κοστίζει περισσότερο. Η πιο αργή είναι φθηνότερη αλλά καθυστερεί.';

  @override
  String get feeRate2 => 'Ρυθμός χρέωσης';

  @override
  String get hlMarketInvestCta => 'Επένδυση';

  @override
  String get financials => 'Οικονομικά';

  @override
  String get createAccount => 'Δημιουργία λογαριασμού';

  @override
  String get startTaglineLead => 'Η αλλαγή ξεκινά από ';

  @override
  String get startTaglineAccent => 'εσένα.';

  @override
  String get goBack => 'Επιστροφή';

  @override
  String get gotIt => 'Εντάξει';

  @override
  String get howItWorks2 => 'Πώς λειτουργεί';

  @override
  String get importSignedFile => 'Εισαγωγή υπογεγραμμένου αρχείου';

  @override
  String get importTheSignedFileBackFromYourSdCard =>
      'Εισήγαγε ξανά το υπογεγραμμένο αρχείο από την κάρτα SD σου.';

  @override
  String get incorrectPin => 'Λάθος PIN';

  @override
  String get inputsOutputs => 'Είσοδοι / Έξοδοι';

  @override
  String get insufficientBalanceForFees =>
      'Ανεπαρκές υπόλοιπο για τις χρεώσεις';

  @override
  String get invalidAddressOrAmount => 'Μη έγκυρη διεύθυνση ή ποσό';

  @override
  String get liquidity => 'ΡΕΥΣΤΟΤΗΤΑ';

  @override
  String get lastUpdated => 'Τελευταία ενημέρωση';

  @override
  String get lastAttemptWalletWillBeErased =>
      'Τελευταία προσπάθεια. Το πορτοφόλι θα διαγραφεί.';

  @override
  String get lightMode => 'Φωτεινή λειτουργία';

  @override
  String get lightningBitcoin => 'Lightning Bitcoin';

  @override
  String get loadTheFileOnYourSigningDeviceAndApproveTheTransaction =>
      'Φόρτωσε το αρχείο στη συσκευή υπογραφής σου και έγκρινε τη συναλλαγή.';

  @override
  String get mustBe6Digits => 'Πρέπει να έχει 6 ψηφία';

  @override
  String get netFlow => 'Καθαρή ροή';

  @override
  String get networkSpeed => 'Ταχύτητα δικτύου';

  @override
  String get feeEstimateUnavailable =>
      'Η εκτίμηση χρέωσης δεν είναι διαθέσιμη. Δοκίμασε ξανά ή όρισε δική σου χρέωση.';

  @override
  String get feeRatesStale =>
      'Οι τρέχουσες χρεώσεις δεν είναι διαθέσιμες αυτή τη στιγμή. Αυτές είναι πρόσφατες εκτιμήσεις.';

  @override
  String feeSpeedTimeRate(String time, String rate) {
    return '$time  ·  $rate sat/vB';
  }

  @override
  String get advanced => 'Για προχωρημένους';

  @override
  String customFeeActive(String rate) {
    return 'Προσαρμοσμένη χρέωση: $rate sat/vB';
  }

  @override
  String coinSelectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Επιλέχθηκαν $count νομίσματα',
      one: 'Επιλέχθηκε 1 νόμισμα',
    );
    return '$_temp0';
  }

  @override
  String get coinSelectionToSend => 'Προς αποστολή';

  @override
  String get coinSelectionEstimatedFee => 'Εκτιμώμενη χρέωση';

  @override
  String get coinSelectionEnough =>
      'Αρκετά για την πληρωμή και τη χρέωση δικτύου.';

  @override
  String get coinSelectionNotEnough =>
      'Δεν αρκούν ακόμα. Επίλεξε περισσότερα νομίσματα.';

  @override
  String get coinSelectionAutomaticHint =>
      'Η αυτόματη επιλογή διαλέγει τα νομίσματα για σένα.';

  @override
  String get coinSelectionDrainHint =>
      'Κάθε επιλεγμένο νόμισμα θα σταλεί ολόκληρο.';

  @override
  String get noUtxosAvailable => 'Δεν υπάρχουν διαθέσιμα νομίσματα';

  @override
  String get noActiveWalletFound => 'Δεν βρέθηκε ενεργό πορτοφόλι.';

  @override
  String get noPriceDataForThisRange =>
      'Δεν υπάρχουν τιμές για αυτό το διάστημα';

  @override
  String get noResults => 'Κανένα αποτέλεσμα';

  @override
  String get noTransactionSelected => 'Δεν επιλέχθηκε συναλλαγή';

  @override
  String get noTransactionsToExport => 'Δεν υπάρχουν συναλλαγές για εξαγωγή';

  @override
  String get noWalletSelected => 'Δεν επιλέχθηκε πορτοφόλι';

  @override
  String get nodeId => 'ID κόμβου';

  @override
  String get notAvailable => 'Μη διαθέσιμο';

  @override
  String get onlyLowercaseLettersNumbersAndAreAllowed2 =>
      'Επιτρέπονται μόνο πεζά γράμματα, αριθμοί και \"._-\".';

  @override
  String get out => 'Έξοδος';

  @override
  String get overview => 'Επισκόπηση';

  @override
  String get pasteSignedTransactionHere =>
      'Επικόλλησε εδώ την υπογεγραμμένη συναλλαγή...';

  @override
  String get pasteTheSignedTransactionBelowAndSubmit =>
      'Επικόλλησε παρακάτω την υπογεγραμμένη συναλλαγή και υπόβαλέ την.';

  @override
  String get pleaseEnterAWalletName => 'Βάλε ένα όνομα πορτοφολιού';

  @override
  String get pleaseEnterAnAddress => 'Βάλε μια διεύθυνση.';

  @override
  String get pleaseSetUpYourPinFirst => 'Όρισε πρώτα το PIN σου';

  @override
  String get popular => 'Δημοφιλή';

  @override
  String get preferences => 'Προτιμήσεις';

  @override
  String get preimage => 'Preimage';

  @override
  String get private => 'Ιδιωτικό';

  @override
  String get receiveBitcoin => 'Λήψη Bitcoin';

  @override
  String get refunding => 'Επιστροφή σε εξέλιξη';

  @override
  String get refundingDeposit => 'Επιστροφή κατάθεσης σε εξέλιξη';

  @override
  String get rename => 'Μετονομασία';

  @override
  String get renameWallet => 'Μετονομασία πορτοφολιού';

  @override
  String get requirements => 'Απαιτήσεις:';

  @override
  String get scan => 'Σάρωση';

  @override
  String get scanSignedQr => 'Σάρωση υπογεγραμμένου QR';

  @override
  String get seeAll => 'Όλα';

  @override
  String get selectAll => 'Επιλογή όλων';

  @override
  String get selectADateRange => 'Επίλεξε εύρος ημερομηνιών.';

  @override
  String get selectTheCorrectWordForEachPosition2 =>
      'Επίλεξε τη σωστή λέξη για κάθε θέση';

  @override
  String get sells => 'Πωλήσεις';

  @override
  String get signedTransactionDoesNotMatchOriginalBroadcastAborted =>
      'Η υπογεγραμμένη συναλλαγή δεν ταιριάζει με την αρχική. Η μετάδοση ακυρώθηκε για ασφάλεια.';

  @override
  String get showThisQrCodeToYourSigningDeviceAndLetItScanAllFrames =>
      'Δείξε αυτόν τον κωδικό QR στη συσκευή υπογραφής σου και άφησέ τη να σαρώσει όλα τα καρέ.';

  @override
  String get signTheTransactionWithYourExternalToolOrDevice =>
      'Υπόγραψε τη συναλλαγή με το εξωτερικό σου εργαλείο ή συσκευή.';

  @override
  String get sparkTransfer => 'Μεταφορά Spark';

  @override
  String get split => 'Διαχωρισμός';

  @override
  String get tapBelowToConnectYouLlBePromptedToOpenTheBitcoinAppIfNeeded =>
      'Πάτησε παρακάτω για σύνδεση. Αν χρειαστεί, θα σου ζητηθεί να ανοίξεις την εφαρμογή Bitcoin.';

  @override
  String get technicalDetails => 'Τεχνικές λεπτομέρειες';

  @override
  String get timestamp => 'Χρονοσφραγίδα';

  @override
  String get total => 'Σύνολο';

  @override
  String get totalFee => 'Συνολική χρέωση';

  @override
  String hlYieldAvailableLine(String amount) {
    return '$amount διαθέσιμα';
  }

  @override
  String get trackAddress => 'Παρακολούθηση διεύθυνσης';

  @override
  String get trading => 'Επενδύσεις';

  @override
  String get turnOnYourJadeAndEnableBluetooth =>
      'Άνοιξε το Jade σου και ενεργοποίησε το Bluetooth.';

  @override
  String get txId => 'Tx ID';

  @override
  String get unclaimedDeposit => 'Μη εισπραγμένη κατάθεση';

  @override
  String get verifyYourBackup => 'Επαλήθευσε το αντίγραφο ασφαλείας σου';

  @override
  String get verifyOnJade => 'Επαλήθευση στο Jade';

  @override
  String get verifyOnLedger => 'Επαλήθευση στο Ledger';

  @override
  String get verifying => 'Επαλήθευση...';

  @override
  String get viewInMempool => 'Προβολή στο Mempool';

  @override
  String get viewOnSparkScan => 'Προβολή στο Spark Scan';

  @override
  String get volume => 'Όγκος';

  @override
  String get vout => 'Vout';

  @override
  String get walletCreated => 'Το πορτοφόλι δημιουργήθηκε';

  @override
  String get walletName => 'Όνομα πορτοφολιού';

  @override
  String get watchOnly => 'Μόνο παρακολούθηση';

  @override
  String get withdraw => 'Ανάληψη';

  @override
  String get youReceive => 'Λαμβάνεις';

  @override
  String get youSend => 'Στέλνεις';

  @override
  String get k10Min => '~10 λεπτά';

  @override
  String get k30Min => '~30 λεπτά';

  @override
  String get k60Min => '~60 λεπτά';

  @override
  String get predictions => 'Προβλέψεις';

  @override
  String get enterPinToContinue => 'Βάλε το PIN για να συνεχίσεις';

  @override
  String get verifyYourIdentity => 'Επαλήθευσε την ταυτότητά σου';

  @override
  String get restoreSecretsTitle =>
      'Επανάφερε τα πορτοφόλια σου σε αυτό το τηλέφωνο';

  @override
  String get restoreSecretsBody =>
      'Για την ασφάλειά σου, το κλειδί του πορτοφολιού μένει στο παλιό σου τηλέφωνο, οπότε δεν μεταφέρθηκε μαζί με τα δεδομένα σου. Επανάφερε κάθε πορτοφόλι για να συνεχίσεις εδώ.';

  @override
  String get restoreNeedsRecovery => 'Χρειάζεται ανάκτηση';

  @override
  String get restoreWalletRestored => 'Επαναφέρθηκε';

  @override
  String get restoreEnterPhrase => 'Βάλε τη φράση ανάκτησης';

  @override
  String restorePhraseMatch(String walletName) {
    return 'Αυτές οι λέξεις ταιριάζουν με το $walletName.';
  }

  @override
  String get restorePhraseMismatch =>
      'Αυτές οι λέξεις ανήκουν σε άλλο πορτοφόλι. Έλεγξέ τες και δοκίμασε ξανά.';

  @override
  String restorePhraseUnverified(String walletName, String amount) {
    return 'Το $walletName δεν έχει αποθηκευμένο έλεγχο. Αυτές οι λέξεις κρατούν $amount στο δίκτυο Bitcoin. Να χρησιμοποιηθούν για αυτό το πορτοφόλι;';
  }

  @override
  String get restoreBalanceUnknown => 'άγνωστο ποσό';

  @override
  String get restoreAddAsNewWallet => 'Προσθήκη ως νέο πορτοφόλι';

  @override
  String get restoreUseLegacyCopy => 'Χρήση αποθηκευμένου αντιγράφου ανάκτησης';

  @override
  String restoreUsePasskey(String account) {
    return 'Χρήση του $account';
  }

  @override
  String restorePasskeyFailed(String account) {
    return 'Το Kute δεν μπόρεσε να επαναφέρει αυτό το πορτοφόλι με το $account. Δοκίμασε ξανά.';
  }

  @override
  String get restoreUsePhraseInstead => 'Χρήση των 12 λέξεων';

  @override
  String get restoreStartFresh => 'Νέα αρχή';

  @override
  String restoreStartFreshConfirm(String word) {
    return 'Πληκτρολόγησε $word για να αφαιρεθούν όλα τα πορτοφόλια από αυτό το τηλέφωνο.';
  }

  @override
  String get restoreStartFreshWord => 'ΔΙΑΓΡΑΦΗ';

  @override
  String get restoreWalletsAction => 'Επαναφορά πορτοφολιών';

  @override
  String get seedUnavailableBanner =>
      'Αυτό το πορτοφόλι πρέπει να επαναφερθεί σε αυτό το τηλέφωνο.';

  @override
  String get seedUnavailableAction => 'Επαναφορά';

  @override
  String get storageUnavailableTitle =>
      'Το Kute δεν έχει πρόσβαση στον ασφαλή χώρο αποθήκευσης του τηλεφώνου σου αυτή τη στιγμή.';

  @override
  String get storageUnavailableBody =>
      'Τα πορτοφόλια σου είναι ασφαλή. Δοκίμασε ξανά σε λίγο.';

  @override
  String get storageUnavailableRetry => 'Δοκίμασε ξανά';

  @override
  String get pinSheetLocked =>
      'Πάρα πολλά λάθος PIN. Το Kute είναι κλειδωμένο προς το παρόν.';

  @override
  String get changePinBlocked =>
      'Το Kute δεν μπορεί να αλλάξει το PIN σου όσο ένα πορτοφόλι δεν διαβάζεται. Δοκίμασε αργότερα.';

  @override
  String get backupDoneDeviceBound =>
      'Με τις 12 λέξεις σου επαναφέρεις αυτό το πορτοφόλι σε νέο τηλέφωνο. Τα αντίγραφα ασφαλείας και οι μεταφορές του τηλεφώνου δεν περιέχουν το κλειδί του πορτοφολιού σου.';

  @override
  String get walletsShowQr => 'Εμφάνιση κωδικού QR';

  @override
  String get seedHiddenWhileRecording =>
      'Η φράση ανάκτησης κρύβεται όσο γίνεται εγγραφή της οθόνης σου.';

  @override
  String get seedScreenshotWarning =>
      'Τράβηξες στιγμιότυπο οθόνης της φράσης ανάκτησης. Διάγραψέ το από τις φωτογραφίες σου για να μείνει ασφαλές το πορτοφόλι σου.';

  @override
  String lockedForTime(String time) {
    return 'Κλειδωμένο για $time';
  }

  @override
  String get customFee => 'Προσαρμοσμένη χρέωση';

  @override
  String get setLabel => 'Ορισμός';

  @override
  String get standard => 'Κανονική';

  @override
  String get sendRouteDetails => 'Λεπτομέρειες διαδρομής';

  @override
  String get sendRouteDetailsSubtitle =>
      'Ποιος μεταφέρει τα χρήματα και πού πηγαίνουν';

  @override
  String sendAssetOnNetwork(String asset, String network) {
    return '$asset στο $network';
  }

  @override
  String get sendWhichNetworkIsThisAddressOn =>
      'Σε ποιο δίκτυο είναι αυτή η διεύθυνση;';

  @override
  String get sendTapToChoose => 'Πάτησε για επιλογή';

  @override
  String get sendThisWalletCanOnlySendBitcoin =>
      'Αυτό το πορτοφόλι μπορεί να στείλει μόνο Bitcoin.';

  @override
  String get sendWhereTo => 'Πού;';

  @override
  String sendNetworkFeeFor(String speed) {
    return 'Χρέωση δικτύου: $speed';
  }

  @override
  String get scanOnlyFromSpendingWallet =>
      'Αυτός ο κωδικός μπορεί να πληρωθεί μόνο από το πορτοφόλι εξόδων σου.';

  @override
  String get scanAddressOnAnotherNetwork =>
      'Αυτή η διεύθυνση είναι σε άλλο δίκτυο. Διάλεξε ποιο στη συνέχεια.';

  @override
  String get hwUnsignedTransactionCopied =>
      'Η ανυπόγραφη συναλλαγή αντιγράφηκε';

  @override
  String get hwApproveOnLedger => 'Έγκρινε στο Ledger σου';

  @override
  String get hwApproveOnJade => 'Έγκρινε στο Jade σου';

  @override
  String get hwOtherWaysToSign => 'Άλλοι τρόποι υπογραφής';

  @override
  String get hwExportUnsignedTransactionStep =>
      'Αποθήκευσε το αρχείο της ανυπόγραφης συναλλαγής στην κάρτα SD ή στον χώρο αποθήκευσης της συσκευής.';

  @override
  String get hwSaveUnsignedTransaction => 'Αποθήκευση ανυπόγραφης συναλλαγής';

  @override
  String get hwCopyUnsignedTransactionStep =>
      'Αντίγραψε την ανυπόγραφη συναλλαγή και επικόλλησέ τη στο εργαλείο υπογραφής σου.';

  @override
  String get hwCopyUnsignedTransaction => 'Αντιγραφή ανυπόγραφης συναλλαγής';

  @override
  String get hwNerdFormat => 'Μορφή';

  @override
  String get hwNerdSize => 'Μέγεθος';

  @override
  String hwNerdBytes(String count) {
    return '$count bytes';
  }

  @override
  String get hwNerdFingerprint => 'Αποτύπωμα πορτοφολιού';

  @override
  String get hwNerdUnsignedTransaction => 'Ανυπόγραφη συναλλαγή';

  @override
  String get qrHavingTroubleScanning => 'Πρόβλημα με τη σάρωση;';

  @override
  String get qrCouldNotBuild =>
      'Δεν ήταν δυνατή η δημιουργία του κωδικού QR για αυτή τη συναλλαγή.';

  @override
  String qrTooLargeSwitchAnimated(String count) {
    return 'Αυτή η συναλλαγή είναι πολύ μεγάλη για έναν κωδικό QR. Άλλαξε σε Κινούμενο και η συσκευή υπογραφής σου θα σαρώσει μόνη της και τα $count καρέ.';
  }

  @override
  String get qrTooLargeUseAnimated =>
      'Αυτή η συναλλαγή είναι πολύ μεγάλη για έναν κωδικό QR. Χρησιμοποίησε το Κινούμενο.';

  @override
  String get sendApproveOnYourDeviceNext =>
      'Στη συνέχεια την εγκρίνεις στη συσκευή σου';

  @override
  String get sendPreparingTransaction => 'Προετοιμασία συναλλαγής…';

  @override
  String get sendDetectedLightningPayment => 'Πληρωμή Lightning';

  @override
  String get sendDetectedLightningAddress => 'Διεύθυνση Lightning';

  @override
  String get sendVerifiedByBranta => 'Επαληθεύτηκε από το Branta';

  @override
  String get sendBrantaTampered =>
      'Το Branta αναφέρει ότι αυτή η διεύθυνση αντικαταστάθηκε. Επιβεβαίωσέ τη με τον παραλήπτη πριν στείλεις.';

  @override
  String get sendDetectedBitcoinAddress => 'Διεύθυνση Bitcoin';

  @override
  String get sendDetectedSpendingWalletAddress =>
      'Διεύθυνση πορτοφολιού εξόδων';

  @override
  String get sendDetectedEthereumStyleAddress => 'Διεύθυνση τύπου Ethereum';

  @override
  String get sendDetectedSolanaAddress => 'Διεύθυνση Solana';

  @override
  String walletImportedWithOthers(String wallet) {
    return 'Το $wallet εμφανίζεται πλέον μαζί με τα άλλα πορτοφόλια σου.';
  }

  @override
  String get sendCouldNotSend =>
      'Η αποστολή απέτυχε. Τίποτα δεν έφυγε από το πορτοφόλι σου.';

  @override
  String get sendCouldNotComplete =>
      'Δεν ήταν δυνατή η ολοκλήρωση της αποστολής. Έλεγξε τη δραστηριότητά σου πριν δοκιμάσεις ξανά.';

  @override
  String get sendCouldNotEstimateFee =>
      'Δεν ήταν δυνατή η εκτίμηση της χρέωσης. Δοκίμασε ξανά.';

  @override
  String get sendCouldNotPrepare =>
      'Δεν ήταν δυνατή η προετοιμασία της πληρωμής. Έλεγξε το ποσό και τη διεύθυνση και δοκίμασε ξανά.';

  @override
  String get scanCouldNotRead =>
      'Δεν ήταν δυνατή η ανάγνωση του κωδικού. Δοκίμασε ξανά.';

  @override
  String get scanSecretRefused =>
      'Αυτός ο κωδικός μοιάζει με φράση ανάκτησης ή ιδιωτικό κλειδί, όχι με διεύθυνση. Κράτησέ τον ιδιωτικό.';

  @override
  String get walletImportCouldNotImport =>
      'Δεν ήταν δυνατή η εισαγωγή του πορτοφολιού. Δοκίμασε ξανά.';

  @override
  String get receiveWithdrawalCouldNotClaim =>
      'Δεν ήταν δυνατή η είσπραξη αυτής της ανάληψης. Δοκίμασε ξανά.';

  @override
  String get hwCouldNotReadSignedFile =>
      'Δεν ήταν δυνατή η ανάγνωση του αρχείου. Διάλεξε το αρχείο της υπογεγραμμένης συναλλαγής και δοκίμασε ξανά.';

  @override
  String get hwCouldNotSignWithJade =>
      'Δεν ήταν δυνατή η υπογραφή με το Jade σου. Έλεγξε τη συσκευή και δοκίμασε ξανά.';

  @override
  String get jadeErrorWrongDevice =>
      'Αυτό το Jade δεν είναι αυτό που έχει συζευχθεί με το πορτοφόλι. Δεν υπογράφηκε τίποτα. Σύνδεσε το συζευγμένο Jade ή κάνε ξανά σύζευξη με αυτό ενημερώνοντας το κύριο αποτύπωμα του πορτοφολιού.';

  @override
  String get medium => 'Μεσαία';

  @override
  String get claimFeeWarning =>
      'Η χρέωση ξεπερνά το μισό της αξίας της κατάθεσης';

  @override
  String get claimFeeExceedsDeposit =>
      'Η χρέωση ξεπερνά την αξία της κατάθεσης';

  @override
  String get btcUsd => 'BTC/USD';

  @override
  String get longLabel => 'Long';

  @override
  String get shortLabel => 'Short';

  @override
  String get upLabel => 'Πάνω';

  @override
  String get downLabel => 'Κάτω';

  @override
  String get backUpBannerTitle =>
      'Κράτα αντίγραφο ασφαλείας του πορτοφολιού σου';

  @override
  String get backUpBannerSubtitle => 'Σε περίπτωση που χάσεις το τηλέφωνό σου';

  @override
  String get backUpBannerAction => 'Αντίγραφο';

  @override
  String get cancelOrder => 'Ακύρωση εντολής';

  @override
  String get requestRefund => 'Αίτημα επιστροφής χρημάτων';

  @override
  String get unspent => 'ΑΞΟΔΕΥΤΑ';

  @override
  String get scanQrCode => 'Σάρωση κωδικού QR';

  @override
  String get importFile => 'Εισαγωγή αρχείου';

  @override
  String get confirmImport => 'Επιβεβαίωση εισαγωγής';

  @override
  String get openBitcoinApp => 'Άνοιγμα εφαρμογής Bitcoin';

  @override
  String get addWallet => 'Προσθήκη λογαριασμού';

  @override
  String get recoveryPhrase => 'Φράση ανάκτησης';

  @override
  String get qrError => 'Σφάλμα QR';

  @override
  String get satVb => 'sat/vB';

  @override
  String get method => 'Μέθοδος';

  @override
  String get payout => 'Πληρωμή';

  @override
  String get maxSlippage => 'Μέγ. ολίσθηση';

  @override
  String get tapToRetry => 'Πάτησε για επανάληψη';

  @override
  String get resolved => 'Επιλύθηκε';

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
    return 'Σφάλμα: $err';
  }

  @override
  String get ledgerBitcoinAppNotOpenMessage =>
      'Το Ledger σου είναι συνδεδεμένο, αλλά η εφαρμογή Bitcoin δεν είναι ακόμα ανοιχτή.\\n\\nΆνοιξε την εφαρμογή Bitcoin στη συσκευή Ledger και πάτησε Επανάληψη.';

  @override
  String get selectWalletType => 'Επιλογή τύπου πορτοφολιού';

  @override
  String get chooseDeviceForXpub =>
      'Διάλεξε τη συσκευή που δημιούργησε αυτό το xpub';

  @override
  String connectViaBluetooth(String device) {
    return 'Σύνδεση με $device μέσω Bluetooth';
  }

  @override
  String get scanBitcoinAddressQr =>
      'Σάρωσε τον κωδικό QR μιας διεύθυνσης Bitcoin';

  @override
  String get findBitcoinAddressToTrack =>
      'Βρες τη διεύθυνση Bitcoin που θέλεις να παρακολουθείς.';

  @override
  String get tapToScanQrCode =>
      'Πάτησε παρακάτω για να σαρώσεις τον κωδικό QR.';

  @override
  String get pasteBitcoinAddressFromClipboard =>
      'Επικόλληση διεύθυνσης Bitcoin από το πρόχειρο';

  @override
  String get searchPredictions => 'Αναζήτηση προβλέψεων...';

  @override
  String get labelOptional => 'Ετικέτα (προαιρετικό)';

  @override
  String get bluetooth => 'Bluetooth';

  @override
  String get connectJade => 'Σύνδεση Jade';

  @override
  String get connectLedger => 'Σύνδεση Ledger';

  @override
  String get target => 'Στόχος';

  @override
  String get attention => 'Προσοχή';

  @override
  String get sdCard => 'Κάρτα SD';

  @override
  String get utxoDust => 'Σκόνη';

  @override
  String get coinMapAgeTitle => 'Ηλικία';

  @override
  String get coinMapAgeDay => 'Κάτω από μία ημέρα';

  @override
  String get coinMapAgeMonth => 'Κάτω από έναν μήνα';

  @override
  String get coinMapAgeYear => 'Κάτω από έναν χρόνο';

  @override
  String get coinMapAgeOlder => 'Πάνω από έναν χρόνο';

  @override
  String coinMapDustLegend(String sats) {
    return 'Σκόνη κάτω από $sats sats';
  }

  @override
  String get coinMapDustCoins => 'Νομίσματα σκόνης';

  @override
  String get coinMapSmallCoins => 'Μικρότερα νομίσματα';

  @override
  String coinMapAgeShortHours(int count) {
    return '$countω';
  }

  @override
  String coinMapAgeShortDays(int count) {
    return '$countη';
  }

  @override
  String coinMapAgeShortMonths(int count) {
    return '$countμ';
  }

  @override
  String coinMapAgeShortYears(int count) {
    return '$countχ';
  }

  @override
  String get pinsDoNotMatchRetry => 'Δεν ταίριαξε. Βάλε το ξανά.';

  @override
  String get referrerFriendInvitedYou => 'Σε προσκάλεσε ένας φίλος';

  @override
  String accountInviteMoreForRate(int count, String rate) {
    return 'Προσκάλεσε $count ακόμα φίλους για να κερδίζεις $rate%';
  }

  @override
  String get restoreReconnectDeviceRow => 'Σύνδεσε ξανά τη συσκευή σου';

  @override
  String get restoreAddAddressAgainRow => 'Πρόσθεσε ξανά τη διεύθυνση';

  @override
  String get restoreImportWalletAgainRow => 'Εισήγαγε ξανά το πορτοφόλι';

  @override
  String removeWalletTitle(String name) {
    return 'Αφαίρεση του $name από αυτό το τηλέφωνο;';
  }

  @override
  String get removeWalletHardwareBody =>
      'Τα bitcoin σου μένουν στη συσκευή σου. Μπορείς να την προσθέσεις ξανά όποτε θέλεις.';

  @override
  String get removeWalletViewOnlyBody =>
      'Το Kute σταματά να εμφανίζει αυτό το πορτοφόλι. Τίποτα δεν ξοδεύεται ή μετακινείται.';

  @override
  String get removeWalletTrackedBody =>
      'Το Kute σταματά να παρακολουθεί αυτή τη διεύθυνση. Τίποτα δεν ξοδεύεται ή μετακινείται.';

  @override
  String get removeWalletHotBody =>
      'Μπορείς να το ανακτήσεις μόνο με τη φράση ανάκτησής του. Βεβαιώσου ότι την έχεις γράψει.';

  @override
  String get removeWalletPasskeyBody =>
      'Μπορείς να το προσθέσεις ξανά αργότερα με τον λογαριασμό με τον οποίο το δημιούργησες.';

  @override
  String get removeWalletAction => 'Αφαίρεση';

  @override
  String get forgotPinTitle => 'Ξέχασες το PIN σου;';

  @override
  String get forgotPinBody =>
      'Πρόσθεσέ το ξανά με το κλειδί πρόσβασης ή τις 12 λέξεις σου.';

  @override
  String get forgotPinAction => 'Αφαίρεση και νέα αρχή';

  @override
  String get walletTypeHardware => 'Πορτοφόλι υλικού';

  @override
  String get walletTypeViewOnly => 'Μόνο προβολή';

  @override
  String get walletTypeTracked => 'Διεύθυνση σε παρακολούθηση';

  @override
  String get walletTypeBitcoin => 'Πορτοφόλι Bitcoin';

  @override
  String get walletTypeKute => 'Πορτοφόλι Kute';

  @override
  String get walletPublicKey => 'Δημόσιο κλειδί πορτοφολιού';

  @override
  String get walletPublicKeyShowFull => 'Εμφάνιση όλου του κλειδιού';

  @override
  String get sparkRecoveryNote =>
      'Το Spark είναι ένα γρήγορο επίπεδο πάνω από το Bitcoin όπου το Kute κρατά το υπόλοιπό σας. Μόνο εσείς το ελέγχετε. Ένα κανονικό πορτοφόλι Bitcoin δεν θα δείξει αυτό το υπόλοιπο με αυτές τις λέξεις. Επαναφέρετέ τες σε πορτοφόλι που υποστηρίζει Spark, όπως το Kute, το Wallet of Satoshi ή το Glow της Breez.';

  @override
  String get walletsNeverShareWordsPlain =>
      'Μην μοιραστείς ποτέ αυτές τις λέξεις. Όποιος τις έχει μπορεί να πάρει τα πάντα από αυτό το πορτοφόλι.';

  @override
  String get viewOnlyWalletTitle => 'Πορτοφόλι μόνο προβολής';

  @override
  String get seedWordsViewOnlyNote =>
      'Αυτό το πορτοφόλι είναι μόνο προβολής. Τα κλειδιά του δεν είναι σε αυτό το τηλέφωνο, οπότε δεν υπάρχει φράση ανάκτησης για εμφάνιση.';

  @override
  String get exportCollectingActivity => 'Συλλογή της δραστηριότητάς σου';

  @override
  String get exportBuildingReport => 'Δημιουργία της αναφοράς σου';

  @override
  String get exportFormatPdf => 'PDF';

  @override
  String get exportFormatCsv => 'CSV';

  @override
  String get settingsAdvancedSubtitle =>
      'Πληροφορίες υποστήριξης και τεχνικές επιλογές';

  @override
  String get settingsServerDefault => 'Προεπιλογή';

  @override
  String get settingsServerCustom => 'Προσαρμογή';

  @override
  String get settingsServerCustomSubtitle => 'Ο δικός σου διακομιστής';

  @override
  String get settingsMoreServers => 'Περισσότεροι διακομιστές';

  @override
  String get settingsServerAddress => 'Διεύθυνση διακομιστή';

  @override
  String get settingsServerAddressExample =>
      'Για παράδειγμα electrum.example.com:50002';

  @override
  String get settingsServerFormatError =>
      'Βάλε μια διεύθυνση διακομιστή όπως electrum.example.com:50002 ή μια διεύθυνση https.';

  @override
  String get importScanQrDescription =>
      'Σάρωσε τον κωδικό QR που εμφανίζεται στη συσκευή σου';

  @override
  String get importFileDescription =>
      'Φόρτωσε το αρχείο που εξήγαγε η συσκευή σου';

  @override
  String get importPasteDescription => 'Επικόλλησε το κλειδί εδώ';

  @override
  String get importPasteHint =>
      'Επικόλλησε το δημόσιο κλειδί από τη συσκευή σου';

  @override
  String get importKeyLooksGood => 'Φαίνεται σωστό';

  @override
  String get importCustomPath => 'Προσαρμογή';

  @override
  String get importWhereIsQr => 'Πού βρίσκω τον κωδικό QR;';

  @override
  String get scannerKeepInFrame => 'Κράτα τον κωδικό μέσα στο πλαίσιο';

  @override
  String get trackAddressPasteHint => 'Επικόλλησε μια διεύθυνση Bitcoin';

  @override
  String get trackAddressWatchOnlyNote =>
      'Μπορείς να παρακολουθείς αυτή τη διεύθυνση, αλλά δεν μπορείς να στείλεις από αυτήν.';

  @override
  String get trackAddressHeroTitle => 'Παρακολούθησε μια διεύθυνση Bitcoin';

  @override
  String get trackAddressHeroSubtitle =>
      'Δες το υπόλοιπο και τη δραστηριότητά της στο Kute.';

  @override
  String get settingsBackupAndRecovery => 'Αντίγραφο ασφαλείας και ανάκτηση';

  @override
  String get settingsBackupAndRecoverySubtitle => 'Δες τη φράση ανάκτησής σου';

  @override
  String get recoveryPhraseCopied =>
      'Η φράση ανάκτησης αντιγράφηκε. Το πρόχειρο καθαρίζει σε 60 δευτερόλεπτα.';

  @override
  String recoveryPhraseLoadFailed(String walletName) {
    return 'Δεν ήταν δυνατή η εμφάνιση της φράσης ανάκτησης για το $walletName. Δοκίμασε ξανά.';
  }

  @override
  String get recoveryPhraseLoadFailedGeneric =>
      'Δεν ήταν δυνατή η φόρτωση της φράσης ανάκτησης. Δοκίμασε ξανά.';

  @override
  String get enterPinToViewRecoveryPhrase =>
      'Βάλε το PIN σου για να δεις τη φράση ανάκτησης';

  @override
  String get recoveryPhraseInvalid =>
      'Αυτές οι λέξεις δεν σχηματίζουν έγκυρη φράση ανάκτησης. Έλεγξε κάθε λέξη και δοκίμασε ξανά.';

  @override
  String get recoverWithRecoveryPhrase =>
      'Βάλε τη φράση ανάκτησης για να επαναφέρεις το πορτοφόλι σου.';

  @override
  String get recoveryPhraseSectionLabel => 'Φράση ανάκτησης';

  @override
  String get recoverChoicePasskeyLookupFailed =>
      'Δεν βρέθηκε το πορτοφόλι σου. Δοκίμασε ξανά ή συνδέσου με τις 12 λέξεις σου.';

  @override
  String get recoverChoicePasskeyRestoreFailed =>
      'Δεν ήταν δυνατό να ανοίξει αυτό το πορτοφόλι. Δοκίμασε ξανά ή συνδέσου με τις 12 λέξεις σου.';

  @override
  String get recoverChoiceNoPasskeyWallet =>
      'Δεν βρέθηκε πορτοφόλι. Συνδέσου με τις 12 λέξεις σου.';

  @override
  String passkeyChoiceTitle(String method) {
    return 'Ξεκλείδωμα με $method';
  }

  @override
  String get passkeyChoiceTitleNoBiometrics => 'Ρύθμισε το πορτοφόλι σου';

  @override
  String passkeyChoiceSubtitle(String method) {
    return 'Το Kute χρησιμοποιεί $method για να προστατεύει το πορτοφόλι σου. Δεν χρειάζεται να γράψεις τίποτα.';
  }

  @override
  String passkeyChoiceToggle(String method) {
    return 'Χρήση $method';
  }

  @override
  String passkeyChoiceFooter(String account) {
    return 'Η σύνδεσή σου αποθηκεύεται στον $account. Κράτα αυτόν τον λογαριασμό και θα μπορείς να μπεις ξανά από νέο τηλέφωνο.';
  }

  @override
  String get passkeyChoiceAppleAccount => 'λογαριασμό Apple';

  @override
  String get passkeyChoiceGoogleAccount => 'λογαριασμό Google';

  @override
  String get passkeyChoiceCancelled =>
      'Η ρύθμιση ακυρώθηκε. Δεν δημιουργήθηκε τίποτα.';

  @override
  String get passkeyBackupSyncing => 'Συγχρονισμός του αντιγράφου ασφαλείας…';

  @override
  String get passkeyFinishBackupTitle =>
      'Ολοκλήρωσε την αποθήκευση αυτού του πορτοφολιού';

  @override
  String get passkeyFinishBackupSubtitle =>
      'Αποθηκεύεται το όνομα, ποτέ τα κλειδιά σου';

  @override
  String get passkeyFinishBackupBody =>
      'Επιβεβαίωσε με το passkey σου για να αποθηκευτεί το όνομα αυτού του πορτοφολιού, ώστε να το βρει ένα νέο τηλέφωνο. Τα κλειδιά σου δεν κοινοποιούνται ποτέ.';

  @override
  String get passkeyFinishBackupFailed =>
      'Το όνομα αυτού του πορτοφολιού δεν αποθηκεύτηκε. Έλεγξε τη σύνδεσή σου και δοκίμασε ξανά.';

  @override
  String get passkeyCreateNewTitle => 'Δεν βρέθηκε passkey';

  @override
  String passkeyCreateNewBody(String method) {
    return 'Δεν δημιουργήθηκε τίποτα. Να δημιουργηθεί νέο passkey για αυτό το πορτοφόλι με $method;';
  }

  @override
  String get passkeyCreateNewAction => 'Δημιουργία νέου passkey';

  @override
  String passkeyChoiceFallbackWords(String method) {
    return 'Δεν ήταν δυνατή η ρύθμιση του $method. Το πορτοφόλι σου δημιουργήθηκε με λέξεις ανάκτησης.';
  }

  @override
  String get biometricFaceId => 'Face ID';

  @override
  String get biometricTouchId => 'Touch ID';

  @override
  String get biometricFingerprint => 'δακτυλικό αποτύπωμα';

  @override
  String get biometricFaceUnlock => 'ξεκλείδωμα με πρόσωπο';

  @override
  String get confirmationAddressTracked => 'Η διεύθυνση προστέθηκε';

  @override
  String get errorCopyCreateWallet =>
      'Δεν ήταν δυνατή η δημιουργία του πορτοφολιού σου. Δοκίμασε ξανά.';

  @override
  String get errorCopySetPin =>
      'Δεν ήταν δυνατή η αποθήκευση του PIN σου. Δοκίμασε ξανά.';

  @override
  String get errorCopyUnlock =>
      'Δεν ήταν δυνατό το ξεκλείδωμα του Kute. Δοκίμασε ξανά.';

  @override
  String get errorCopyRecoverWallet =>
      'Δεν ήταν δυνατή η ανάκτηση του πορτοφολιού. Έλεγξε τις λέξεις και δοκίμασε ξανά.';

  @override
  String get errorCopyImportWallet =>
      'Δεν ήταν δυνατή η προσθήκη του πορτοφολιού. Δοκίμασε ξανά.';

  @override
  String get errorCopyTrackAddress =>
      'Δεν ήταν δυνατή η προσθήκη της διεύθυνσης. Δοκίμασε ξανά.';

  @override
  String get errorCopyReadFile =>
      'Δεν ήταν δυνατή η ανάγνωση του αρχείου. Δοκίμασε ξανά.';

  @override
  String get errorCopyExport =>
      'Δεν ήταν δυνατή η δημιουργία της αναφοράς σου. Δοκίμασε ξανά.';

  @override
  String get errorCopyChangePin =>
      'Δεν ήταν δυνατή η ενημέρωση του PIN σου. Δοκίμασε ξανά.';

  @override
  String get restoreWriteFailedPlain =>
      'Το Kute δεν μπόρεσε να αποθηκεύσει αυτό το πορτοφόλι σε αυτό το τηλέφωνο. Δεν διαγράφηκε τίποτα. Δοκίμασε ξανά.';

  @override
  String get swapRouteTemporarilyUnavailable =>
      'Αυτή η διαδρομή δεν είναι προσωρινά διαθέσιμη. Δοκίμασε αργότερα.';

  @override
  String get pleaseSetUpPINFirst => 'Όρισε πρώτα το PIN σου';

  @override
  String connectingToDevice(String device) {
    return 'Σύνδεση με $device...';
  }

  @override
  String get failedToRetrieveWalletData =>
      'Αποτυχία λήψης δεδομένων πορτοφολιού.';

  @override
  String get enterPINOnJadeDevice => 'Βάλε το PIN σου στη συσκευή Jade...';

  @override
  String get orderCancelled => 'Η εντολή ακυρώθηκε';

  @override
  String get cannotSellTokenUnavailable =>
      'Δεν είναι δυνατή η πώληση: το ID του token δεν είναι διαθέσιμο';

  @override
  String soldShares(String shares, String outcome) {
    return 'Πουλήθηκαν $shares μερίδια του $outcome';
  }

  @override
  String get loadingAccount => 'Φόρτωση του λογαριασμού σου...';

  @override
  String get outcomeNotAvailable =>
      'Αυτό το αποτέλεσμα δεν είναι ακόμα διαθέσιμο για συναλλαγές.';

  @override
  String orderPlaced(String shares, String outcome) {
    return 'Η εντολή καταχωρήθηκε: $shares μερίδια του $outcome';
  }

  @override
  String get tradingUnavailableRegion =>
      'Οι συναλλαγές περιορίζονται στην περιοχή όπου φαίνεται να βρίσκεται η σύνδεσή σου στο internet. Αν δεν είσαι εκεί, έλεγξε τις ρυθμίσεις VPN.';

  @override
  String get ohlcOpen => 'Άνοιγμα: ';

  @override
  String get ohlcHigh => 'Υψηλό: ';

  @override
  String get ohlcLow => 'Χαμηλό: ';

  @override
  String get ohlcClose => 'Κλείσιμο: ';

  @override
  String get ok => 'OK';

  @override
  String get betaSurveyTitle => 'Πες μας λίγα πράγματα για σένα';

  @override
  String get betaSurveySubtitle =>
      'Μας βοηθά να προσαρμόσουμε το Kute σε ανθρώπους σαν εσένα. Εντελώς προαιρετικό.';

  @override
  String get betaSurveyGender => 'ΦΥΛΟ';

  @override
  String get betaSurveyMale => 'Άνδρας';

  @override
  String get betaSurveyFemale => 'Γυναίκα';

  @override
  String get betaSurveyAge => 'ΗΛΙΚΙΑ';

  @override
  String get betaSurveyContinue => 'Συνέχεια';

  @override
  String get betaSurveySkip => 'Παράλειψη';

  @override
  String cashAppMinPerOrder(String amount) {
    return 'Το ελάχιστο είναι $amount ανά παραγγελία.';
  }

  @override
  String cashAppMaxPerOrder(String amount) {
    return 'Το μέγιστο είναι $amount ανά παραγγελία.';
  }

  @override
  String get cashAppWaitingPayment => 'Αναμονή για την πληρωμή σου';

  @override
  String get cashAppScanInvoice =>
      'Ή σάρωσε το τιμολόγιο με οποιοδήποτε πορτοφόλι Lightning.';

  @override
  String get cashAppCopyInvoice => 'Αντιγραφή τιμολογίου';

  @override
  String get cashAppInvoiceCopied => 'Το τιμολόγιο αντιγράφηκε';

  @override
  String get cashAppWaitingForApp => 'Αναμονή για το Cash App';

  @override
  String get cashAppOpenAgain => 'Άνοιξε ξανά το Cash App';

  @override
  String get cashAppRefundNote =>
      'Αν έχεις ήδη πληρώσει, το ποσό θα επιστραφεί.';

  @override
  String get cashAppPaymentWindowEnded => 'Το χρονικό περιθώριο πληρωμής έληξε';

  @override
  String get cashAppPaymentWindowEndedChecking =>
      'Το χρονικό περιθώριο πληρωμής έληξε. Έλεγχος τελικής κατάστασης.';

  @override
  String get cashAppCheckStatus => 'Έλεγχος κατάστασης';

  @override
  String get cashAppCreateNewPurchase => 'Νέα αγορά';

  @override
  String get cashAppPreviousPurchaseTracked =>
      'Η προηγούμενη αγορά μένει στη Δραστηριότητα. Όποια πληρωμή έχει ήδη σταλεί θα συνεχίσει να παρακολουθείται.';

  @override
  String get cashAppCancelPurchase => 'Ακύρωση αγοράς';

  @override
  String get cashAppCancelPurchaseTitle => 'Ακύρωση αυτής της αγοράς;';

  @override
  String get cashAppCancelPurchaseBody =>
      'Το τιμολόγιο αφαιρείται από τη Δραστηριότητα και δεν αναμένεται τίποτα άλλο από αυτό. Ακύρωσε μόνο αν δεν έχεις στείλει την πληρωμή στο Cash App. Μια πληρωμή που έχει ήδη σταλεί θα φτάσει κανονικά.';

  @override
  String get cashAppKeepPurchase => 'Διατήρηση';

  @override
  String get cashAppPurchaseCancelled => 'Η αγορά ακυρώθηκε';

  @override
  String get cashAppInvoice => 'Τιμολόγιο Cash App';

  @override
  String get cashAppBitcoinPurchased => 'Αγοράστηκε Bitcoin';

  @override
  String get cashAppDollarsPurchased => 'Αγοράστηκαν Δολάρια';

  @override
  String coldWalletAddressUnavailable(String name) {
    return 'Δεν ήταν δυνατή η λήψη διεύθυνσης λήψης για το $name. Δοκίμασε ξανά.';
  }

  @override
  String get openCashApp => 'Άνοιγμα Cash App';

  @override
  String get purchaseProcessing => 'Επεξεργασία της αγοράς σου...';

  @override
  String get purchaseFailed => 'Η αγορά απέτυχε';

  @override
  String get tryAgain => 'Δοκίμασε ξανά';

  @override
  String get shareLink => 'Κοινοποίηση';

  @override
  String get deletePayLink => 'Διαγραφή';

  @override
  String get receiveInto => 'Λήψη σε';

  @override
  String get receiveScanOrShareSubtitle =>
      'Σάρωσε ή μοιράσου αυτόν τον κωδικό για να πληρωθείς.';

  @override
  String get receiveSyncingWalletCaption =>
      'Συγχρονισμός πορτοφολιού. Η διεύθυνση θα εμφανιστεί σε λίγο.';

  @override
  String get receiveBeneficiary => 'Δικαιούχος';

  @override
  String get receiveFailedToGetRate => 'Αποτυχία λήψης ισοτιμίας';

  @override
  String get receiveNetworkErrorTapToRetry =>
      'Σφάλμα δικτύου. Πάτησε για επανάληψη.';

  @override
  String get receiveUsdcWalletNotReady =>
      'Ο λογαριασμός Προβλέψεων ρυθμίζεται ακόμα. Δοκίμασε ξανά σε λίγο.';

  @override
  String get receiveConnectionFailed => 'Η σύνδεση απέτυχε.';

  @override
  String get receiveAuthenticationFailed => 'Η ταυτοποίηση απέτυχε.';

  @override
  String get receiveFailedToVerifyAddressOnJade =>
      'Αποτυχία επαλήθευσης διεύθυνσης στο Jade.';

  @override
  String get receivePickANewHandle =>
      'Διάλεξε ένα νέο όνομα που θα χρησιμοποιούν για να σε πληρώνουν.';

  @override
  String get receiveQrFormatUnified => 'Ενιαίο';

  @override
  String get receiveQrFormatBitcoinOnly => 'Μόνο Bitcoin';

  @override
  String get receiveQrFormatLightningOnly => 'Μόνο Lightning';

  @override
  String get receiveQrCodeLabel => 'Κωδικός QR';

  @override
  String get receiveCopyAndPaste => 'Αντιγραφή & επικόλληση';

  @override
  String get receiveSigningCancelledOrFailed =>
      'Η υπογραφή ακυρώθηκε ή απέτυχε.';

  @override
  String get receiveVerifyDetailsMatchDevice =>
      'Επαλήθευσε ότι αυτά τα στοιχεία ταιριάζουν με όσα δείχνει η συσκευή σου.';

  @override
  String receiveSendingBitcoinTo(String amount, String unit, String address) {
    return 'Αποστολή $amount $unit Bitcoin σε $address';
  }

  @override
  String get receiveUsingQrPinUnlockJade =>
      'Χρησιμοποιείς QR PIN; Ξεκλείδωσε πρώτα το Jade σου εδώ';

  @override
  String get receiveConnecting => 'Σύνδεση...';

  @override
  String get receiveVerifyOnJadeScreenBeforeConfirming =>
      'Επαλήθευσε τη διεύθυνση και το ποσό στην οθόνη του Jade πριν επιβεβαιώσεις.';

  @override
  String get receiveVerifyOnLedgerScreenBeforeConfirming =>
      'Επαλήθευσε τη διεύθυνση και το ποσό στην οθόνη του Ledger πριν επιβεβαιώσεις.';

  @override
  String get receiveWithdrawalNoBalance =>
      'Αυτό το αίτημα ανάληψης δεν έχει διαθέσιμο υπόλοιπο.';

  @override
  String get receiveLightningWithdrawal => 'Ανάληψη Lightning';

  @override
  String get receiveWithdrawalLinkAlreadyUsed =>
      'Αυτός ο σύνδεσμος ανάληψης έχει ήδη χρησιμοποιηθεί.';

  @override
  String get receiveWithdrawalLinkExpired =>
      'Αυτός ο σύνδεσμος ανάληψης έχει λήξει.';

  @override
  String get receiveWithdrawalServiceUnreachable =>
      'Δεν ήταν δυνατή η σύνδεση με την υπηρεσία ανάληψης. Έλεγξε τη σύνδεσή σου και δοκίμασε ξανά.';

  @override
  String get receiveNoQrCodeFoundInImage =>
      'Δεν βρέθηκε κωδικός QR σε αυτή την εικόνα.';

  @override
  String get receiveCameraUnavailable => 'Η κάμερα δεν είναι διαθέσιμη';

  @override
  String get receiveProcessing => 'Επεξεργασία...';

  @override
  String get receiveGallery => 'Συλλογή';

  @override
  String get walletsSpendingAccountSection => 'Λογαριασμός εξόδων';

  @override
  String get walletsHardwareWalletsSection => 'Πορτοφόλια υλικού';

  @override
  String get walletsWatchAnAddressSection => 'Παρακολούθηση διεύθυνσης';

  @override
  String get walletsBank => 'Τράπεζα';

  @override
  String get walletsBankConnectionsComingSoon =>
      'Συνδέσεις τραπεζών. Έρχονται σύντομα.';

  @override
  String get walletsExchange => 'Ανταλλακτήριο';

  @override
  String get walletsExchangeImportComingSoon =>
      'Εισαγωγή από ανταλλακτήριο. Έρχεται σύντομα.';

  @override
  String get walletsWalletConnect => 'WalletConnect';

  @override
  String get walletsWalletConnectComingSoon =>
      'WalletConnect. Έρχεται σύντομα.';

  @override
  String get walletsNostrWalletConnect => 'Nostr Wallet Connect';

  @override
  String get walletsNostrWalletConnectComingSoon =>
      'Nostr Wallet Connect. Έρχεται σύντομα.';

  @override
  String get walletsSoon => 'Σύντομα';

  @override
  String walletsCouldntConnectToDevice(String device) {
    return 'Δεν μπορέσαμε να συνδεθούμε με το $device σου.';
  }

  @override
  String get walletsConnectionFailed => 'Η σύνδεση απέτυχε';

  @override
  String get walletsAuthenticationFailed => 'Η ταυτοποίηση απέτυχε';

  @override
  String get walletsJadeUnlockExportXpub =>
      'Ξεκλείδωσε το Jade σου και πήγαινε στο Options > Wallet > Export Xpub.';

  @override
  String get walletsUsingQrPinUnlockJade =>
      'Χρησιμοποιείς QR PIN; Ξεκλείδωσε πρώτα το Jade σου εδώ';

  @override
  String get walletsJadeQrAppearScan =>
      'Θα εμφανιστεί ένας κωδικός QR στην οθόνη του Jade. Πάτησε παρακάτω για να τον σαρώσεις.';

  @override
  String walletsNavigateExportXpubQr(String device) {
    return 'Στο $device σου, πήγαινε στο Export Xpub και εμφάνισε τον κωδικό QR.';
  }

  @override
  String get walletsTapToScanQrFromDevice =>
      'Πάτησε παρακάτω για να σαρώσεις τον κωδικό QR από τη συσκευή σου.';

  @override
  String get walletsTurnOnJadeBluetoothEnabled =>
      'Άνοιξε το Jade σου και βεβαιώσου ότι το Bluetooth είναι ενεργό.';

  @override
  String get walletsTapConnectEnterPinJade =>
      'Πάτησε παρακάτω για σύνδεση. Βάλε το PIN σου όταν σου ζητηθεί στο Jade.';

  @override
  String get walletsCloseLedgerLiveCompletely =>
      'Κλείσε εντελώς το Ledger Live στον υπολογιστή και στο τηλέφωνό σου.';

  @override
  String get walletsTurnOnUnlockLedger =>
      'Άνοιξε και ξεκλείδωσε τη συσκευή Ledger.';

  @override
  String get walletsAdvanced => 'Για προχωρημένους';

  @override
  String get walletsAddressType => 'Τύπος διεύθυνσης';

  @override
  String get walletsAddressTypeHelper =>
      'Τα περισσότερα σύγχρονα πορτοφόλια χρησιμοποιούν Native SegWit. Άλλαξέ το μόνο αν σου το ζητά η συσκευή σου.';

  @override
  String get walletsDerivationPath => 'Διαδρομή παραγωγής';

  @override
  String get walletsUsingCustomPathWarning =>
      'Χρησιμοποιείς προσαρμοσμένη διαδρομή. Βεβαιώσου ότι ταιριάζει με το πορτοφόλι υλικού σου.';

  @override
  String get walletsConnect => 'Σύνδεση';

  @override
  String get walletsImportXpubExplainer =>
      'Σύνδεσε τη συσκευή σου για να εισαγάγεις το δημόσιο κλειδί της. Το Kute μπορεί να δείχνει υπόλοιπα και να λαμβάνει κεφάλαια, ενώ τα κλειδιά σου μένουν στη συσκευή.';

  @override
  String get walletsInvalidKeyHint =>
      'Αυτό δεν μοιάζει ακόμα με έγκυρο δημόσιο κλειδί';

  @override
  String get walletsInvalidAddressHint =>
      'Αυτό δεν μοιάζει ακόμα με έγκυρη διεύθυνση Bitcoin';

  @override
  String get walletsOtherWaysToImport => 'Άλλοι τρόποι εισαγωγής';

  @override
  String get walletsFixTurnOnJadeUnlockPin =>
      'Άνοιξε το Jade σου και ξεκλείδωσέ το με το PIN σου.';

  @override
  String get walletsFixBluetoothOnBothDevices =>
      'Βεβαιώσου ότι το Bluetooth είναι ενεργό και στις δύο συσκευές.';

  @override
  String get walletsFixKeepJadeClose => 'Κράτα το Jade κοντά στο τηλέφωνό σου.';

  @override
  String get walletsFixCloseLedgerLive =>
      'Κλείσε το Ledger Live στον υπολογιστή και στο τηλέφωνό σου.';

  @override
  String get walletsFixUnlockLedgerOpenBitcoinApp =>
      'Ξεκλείδωσε το Ledger σου και άνοιξε την εφαρμογή Bitcoin.';

  @override
  String get walletsTryAgain => 'Δοκίμασε ξανά';

  @override
  String get walletsSupportedModels => 'Υποστηριζόμενα μοντέλα';

  @override
  String walletsExportWalletToFile(String device) {
    return 'Στο $device σου, εξήγαγε το πορτοφόλι σε αρχείο (κάρτα SD ή αποθηκευτικό χώρο).';
  }

  @override
  String get walletsTapToImportFile =>
      'Πάτησε παρακάτω για να εισαγάγεις το αρχείο.';

  @override
  String get walletsTrackedAddress => 'Διεύθυνση σε παρακολούθηση';

  @override
  String get walletsNoRecoveryPhraseStored =>
      'Δεν υπάρχει αποθηκευμένη φράση ανάκτησης για αυτό το πορτοφόλι.';

  @override
  String get walletsNoAddressStored =>
      'Δεν υπάρχει αποθηκευμένη διεύθυνση για αυτό το πορτοφόλι.';

  @override
  String get walletsSafeToShareViewOnly =>
      'Μπορείς να το μοιραστείς με ασφάλεια. Όποιος το έχει βλέπει το υπόλοιπο και το ιστορικό αυτού του πορτοφολιού, αλλά δεν μπορεί να ξοδέψει.';

  @override
  String get walletsNoXpubStored =>
      'Δεν υπάρχει αποθηκευμένο xpub για αυτό το πορτοφόλι.';

  @override
  String get walletsXpubSafeToShare =>
      'Μπορείς να το μοιραστείς με ασφάλεια σε εφαρμογές μόνο παρακολούθησης. Δεν δίνει δικαίωμα να ξοδέψει κανείς.';

  @override
  String get accountName => 'Όνομα λογαριασμού';

  @override
  String get walletsCheckingYourDevice => 'Έλεγχος της συσκευής σου…';

  @override
  String get walletsNotAvailableOnDevice =>
      'Δεν είναι διαθέσιμο σε αυτή τη συσκευή.';

  @override
  String get walletsNoRecoveryPhraseToManage =>
      'Δεν υπάρχει φράση ανάκτησης για διαχείριση.';

  @override
  String get walletsWriteDown12WordsInstead =>
      'Αντί για αυτό, θα γράψεις μια φράση ανάκτησης 12 λέξεων.';

  @override
  String get walletsShown12WordsWarning =>
      'Θα σου εμφανιστεί μια φράση ανάκτησης 12 λέξεων. Όποιος την έχει μπορεί να μπει στο πορτοφόλι σου. Γράψε την κάπου ασφαλές.';

  @override
  String walletsShareCodeEarnDescription(String rate) {
    return 'Μοιράσου τον κωδικό σου και κέρδισε έως $rate από όσα βγάζει το Kute από τους φίλους που προσκαλείς.';
  }

  @override
  String get walletsShareCodeEarnDescriptionNoRate =>
      'Μοιράσου τον κωδικό σου και κέρδισε ένα μέρος από όσα βγάζει το Kute από τους φίλους που προσκαλείς.';

  @override
  String walletsShareTextWithLink(String link, String discount) {
    return 'Χρησιμοποιώ το Kute. Γράψου με τον σύνδεσμό μου και πάρε έκπτωση $discount στις χρεώσεις του Kute: $link';
  }

  @override
  String walletsShareTextWithLinkNoDiscount(String link) {
    return 'Χρησιμοποιώ το Kute. Γράψου με τον σύνδεσμό μου: $link';
  }

  @override
  String walletsShareTextWithCodeNoDiscount(String code) {
    return 'Χρησιμοποιώ το Kute. Γράψου με τον κωδικό μου $code.';
  }

  @override
  String walletsShareTextWithCode(String code, String discount) {
    return 'Χρησιμοποιώ το Kute. Γράψου με τον κωδικό μου $code και πάρε έκπτωση $discount στις χρεώσεις του Kute.';
  }

  @override
  String walletsConfirmFriendInvite(String discount) {
    return 'Επιβεβαίωσε την πρόσκληση του φίλου σου για να πάρεις έκπτωση $discount στις χρεώσεις του Kute.';
  }

  @override
  String get walletsConfirmFriendInviteNoDiscount =>
      'Επιβεβαίωσε την πρόσκληση του φίλου σου.';

  @override
  String walletsEnterFriendCodeDescription(String discount) {
    return 'Αν σε προσκάλεσε ένας φίλος, βάλε τον κωδικό του για να πάρεις έκπτωση $discount στις χρεώσεις του Kute.';
  }

  @override
  String get walletsEnterFriendCodeDescriptionNoDiscount =>
      'Αν σε προσκάλεσε ένας φίλος, βάλε τον κωδικό του.';

  @override
  String get accountInviteFriendsEarnShare =>
      'Προσκάλεσε φίλους και κέρδισε ένα μέρος από όσα βγάζει το Kute από αυτούς.';

  @override
  String get accountCouldntLoadEarnData =>
      'Δεν ήταν δυνατή η φόρτωση των δεδομένων Απόδοσης';

  @override
  String get accountTryAgain => 'Δοκίμασε ξανά';

  @override
  String get accountCopyLink => 'Αντιγραφή συνδέσμου';

  @override
  String get accountLinkCopied => 'Ο σύνδεσμος αντιγράφηκε';

  @override
  String get accountCodeCopied => 'Ο κωδικός αντιγράφηκε';

  @override
  String accountShareTextWithLink(String link, String discount) {
    return 'Χρησιμοποιώ το Kute. Γράψου με τον σύνδεσμό μου και πάρε έκπτωση $discount στις χρεώσεις του Kute: $link';
  }

  @override
  String accountShareTextWithCode(String code, String discount) {
    return 'Χρησιμοποιώ το Kute. Γράψου με τον κωδικό μου $code και πάρε έκπτωση $discount στις χρεώσεις του Kute.';
  }

  @override
  String get accountPendingPayout => 'Πληρωμή σε εκκρεμότητα';

  @override
  String get accountPaidToDate => 'Πληρωμένα μέχρι σήμερα';

  @override
  String get accountEarnings => 'Κέρδη';

  @override
  String get accountNotEnoughDataYet => 'Δεν υπάρχουν ακόμα αρκετά δεδομένα';

  @override
  String accountDaysAbbrev(int days) {
    return '$daysη';
  }

  @override
  String accountRuleEarningsStep(String rate, int count) {
    return '$rate με $count φίλους';
  }

  @override
  String accountRuleFriendDiscount(String discount) {
    return 'Οι φίλοι σου παίρνουν έκπτωση $discount στις χρεώσεις του Kute όσο είναι μαζί σου.';
  }

  @override
  String referralHeroTitle(String rate) {
    return 'Κέρδισε $rate από τις χρεώσεις των φίλων σου';
  }

  @override
  String referralHeroLine(String discount) {
    return 'Εκείνοι παίρνουν έκπτωση $discount στις χρεώσεις του Kute';
  }

  @override
  String get referralShareInvite => 'Κοινοποίηση πρόσκλησης';

  @override
  String get referralFriendsJoined => 'Φίλοι που μπήκαν';

  @override
  String get referralYourRate => 'Το ποσοστό σου';

  @override
  String get referralTopRate => 'Έχεις το ανώτατο ποσοστό';

  @override
  String referralTierFriends(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count φίλοι',
      one: '1 φίλος',
    );
    return '$_temp0';
  }

  @override
  String get referralStepShare => 'Μοιράσου τον σύνδεσμό σου';

  @override
  String get referralStepShareLine =>
      'Στείλε τον σύνδεσμο ή τον κωδικό σου σε φίλους.';

  @override
  String get referralStepJoin => 'Εγγράφονται και κάνουν συναλλαγές';

  @override
  String referralStepEarn(String rate) {
    return 'Κερδίζεις $rate από τις χρεώσεις τους';
  }

  @override
  String get accountPayments => 'Πληρωμές';

  @override
  String get accountYourFriends => 'Οι φίλοι σου';

  @override
  String accountUserNumber(int number) {
    return 'Χρήστης #$number';
  }

  @override
  String get accountGotAFriendsCode => 'Έχεις κωδικό φίλου;';

  @override
  String accountEnterFriendCode(String discount) {
    return 'Βάλε τον για να πιστωθεί ο φίλος σου και να πάρεις έκπτωση $discount στις χρεώσεις του Kute.';
  }

  @override
  String get accountEnterFriendCodeNoDiscount =>
      'Βάλε τον για να πιστωθεί ο φίλος σου.';

  @override
  String get accountCodeHint => 'ΚΩΔΙΚΟΣ';

  @override
  String get accountApplyCode => 'Εφαρμογή κωδικού';

  @override
  String accountCodeApplied(String discount) {
    return 'Ο κωδικός εφαρμόστηκε. Τώρα παίρνεις έκπτωση $discount στις χρεώσεις του Kute.';
  }

  @override
  String get accountCodeAppliedNoDiscount => 'Ο κωδικός εφαρμόστηκε.';

  @override
  String get accountCodeDoesntExist => 'Αυτός ο κωδικός δεν υπάρχει.';

  @override
  String get accountFriendCodeAlreadySet => 'Έχεις ήδη ορίσει κωδικό φίλου.';

  @override
  String get accountCodeEntryClosed =>
      'Η καταχώριση κωδικού κλείνει μετά από 7 ημέρες.';

  @override
  String get accountCantUseOwnCode =>
      'Δεν μπορείς να χρησιμοποιήσεις τον δικό σου κωδικό.';

  @override
  String get accountSomethingWentWrong => 'Κάτι πήγε στραβά. Δοκίμασε ξανά.';

  @override
  String get accountFollowSystemTheme => 'Θέμα συστήματος';

  @override
  String get accountThemeMatchesDevice => 'Το θέμα ακολουθεί τη συσκευή σου';

  @override
  String get accountPreparingExport => 'Προετοιμασία εξαγωγής...';

  @override
  String accountLoadingWallet(String walletName) {
    return 'Φόρτωση $walletName...';
  }

  @override
  String accountWalletNumber(int number) {
    return 'Πορτοφόλι $number';
  }

  @override
  String get accountSats => 'Sats';

  @override
  String accountCouldntReachNode(String input) {
    return 'Δεν ήταν δυνατή η σύνδεση με $input. Έλεγξε τον host και τη θύρα ή διάλεξε έναν προκαθορισμένο διακομιστή.';
  }

  @override
  String get accountWallet => 'Πορτοφόλι';

  @override
  String get accountHardwareWallets => 'Πορτοφόλια υλικού';

  @override
  String get accountWatchOnly => 'Μόνο παρακολούθηση';

  @override
  String get accountOpenPositions => 'Ανοιχτές θέσεις';

  @override
  String get accountSpendableBalance => 'Διαθέσιμο υπόλοιπο';

  @override
  String get betCouldNotLoadTopic =>
      'Δεν ήταν δυνατή η φόρτωση αυτού του θέματος. Σύρε προς τα κάτω για επανάληψη.';

  @override
  String get betNoOpenMarketsInTopic =>
      'Δεν υπάρχουν ανοιχτές αγορές σε αυτό το θέμα αυτή τη στιγμή.';

  @override
  String betMinimumBetIs(String amount) {
    return 'Το ελάχιστο είναι $amount.';
  }

  @override
  String get betOrderTypeSpot => 'Spot';

  @override
  String get betOrderTypeLimit => 'Όριο';

  @override
  String get betLimitPrice => 'Τιμή ορίου';

  @override
  String betMarketPrice(String price) {
    return 'Τρέχουσα $price';
  }

  @override
  String get betLimitRestsOnBook =>
      'Μπορεί να εκτελεστεί αμέσως στην τιμή σου ή καλύτερη. Τα μερίδια που δεν εκτελούνται μένουν στις Ανοιχτές εντολές μέχρι να εκτελεστούν ή να ακυρωθούν.';

  @override
  String betPlaceLimitCta(String price, String amount) {
    return 'Εντολή ορίου $amount στα $price';
  }

  @override
  String betPredictSide(String side, String amount) {
    return '$amount στο $side';
  }

  @override
  String betPredictAmount(String amount) {
    return 'Πρόβλεψη $amount';
  }

  @override
  String get betPredictionPlaced => 'Η πρόβλεψη καταχωρήθηκε';

  @override
  String get betCouldNotPlacePrediction =>
      'Δεν ήταν δυνατή η καταχώριση της πρόβλεψης';

  @override
  String get betFundsSafeRetryOrClose =>
      'Τα κεφάλαιά σου είναι ασφαλή. Δοκίμασε ξανά ή κλείσε. Τίποτα δεν έχει κολλήσει.';

  @override
  String get betPlacingOrder => 'Καταχώριση εντολής';

  @override
  String get betSendingBitcoin => 'Αποστολή bitcoin';

  @override
  String get betContactingPolymarket => 'Επικοινωνία με Polymarket';

  @override
  String get betSwitchToSpendingWallet => 'Άλλαξε στο πορτοφόλι εξόδων σου';

  @override
  String get betAddSpendingWallet => 'Πρόσθεσε πορτοφόλι εξόδων';

  @override
  String get betSigningOnlyCantPlaceOrders =>
      'Οι προβλέψεις γίνονται από το πορτοφόλι εξόδων σου. Ο τρέχων λογαριασμός σου είναι μόνο για υπογραφή και δεν μπορεί να καταχωρεί εντολές.';

  @override
  String get betNeedSpendingWallet =>
      'Χρειάζεσαι πορτοφόλι εξόδων για να κάνεις προβλέψεις. Οι λογαριασμοί υλικού, μόνο παρακολούθησης και παρακολουθούμενων διευθύνσεων δεν μπορούν να υπογράφουν εντολές.';

  @override
  String get betSwitchWallet => 'Αλλαγή πορτοφολιού';

  @override
  String get betCreateSpendingWallet => 'Δημιουργία πορτοφολιού εξόδων';

  @override
  String betYesPrice(String price) {
    return 'Ναι $price';
  }

  @override
  String betNoPrice(String price) {
    return 'Όχι $price';
  }

  @override
  String get betPlacingOrderEllipsis => 'Καταχώριση εντολής...';

  @override
  String get betCurrentValue => 'Τρέχουσα αξία';

  @override
  String betPercentChance(String percent) {
    return 'Πιθανότητα $percent%';
  }

  @override
  String get betShares => 'Μερίδια';

  @override
  String get betInvested => 'Επενδεδυμένα';

  @override
  String betEndsDate(String date) {
    return 'Λήγει $date';
  }

  @override
  String get betNoHistoryYet => 'Δεν υπάρχει ιστορικό ακόμα';

  @override
  String get betClosingConditions => 'Όροι κλεισίματος';

  @override
  String get betMarketCategory => 'Αγορά';

  @override
  String get betLiveUpper => 'LIVE';

  @override
  String get betVersus => 'vs';

  @override
  String get betEndsIn => 'Λήγει σε';

  @override
  String get betYesChance => 'Πιθανότητα Ναι';

  @override
  String get betAwaitingLiquidity => 'Δεν άνοιξε ακόμα';

  @override
  String get betNoPricesYet => 'Δεν υπάρχουν τιμές ακόμα';

  @override
  String get betTapMarketToPredict => 'Πάτησε μια αγορά για πρόβλεψη';

  @override
  String get betMarketsSuffix => 'αγορές';

  @override
  String get betNo => 'Όχι';

  @override
  String get betDraw => 'Ισοπαλία';

  @override
  String get bet24hVolume => 'Όγκος 24ω';

  @override
  String get betTotalVolume => 'Συνολικός όγκος';

  @override
  String get betLiquidity => 'Ρευστότητα';

  @override
  String get betMarketInfo => 'Πληροφορίες αγοράς';

  @override
  String get betLivestream => 'Ζωντανή μετάδοση';

  @override
  String get betAbout => 'Σχετικά';

  @override
  String get betResolution => 'Επίλυση';

  @override
  String get betMarketCreated => 'Δημιουργία αγοράς';

  @override
  String get betTradingIsOpen => 'Οι συναλλαγές είναι ανοιχτές';

  @override
  String get betTradingActive => 'Ενεργές συναλλαγές';

  @override
  String get betBuyAndSellShares => 'Αγόρασε και πούλησε μερίδια';

  @override
  String get betMarketCloses => 'Η αγορά κλείνει';

  @override
  String get betDateTbd => 'Ημερομηνία προς ανακοίνωση';

  @override
  String get betWinnersPaid => 'Οι νικητές πληρώνονται \$1.00 ανά μερίδιο';

  @override
  String get betGroupMoneyline => 'Νικητής';

  @override
  String get betGroupSpread => 'Χάντικαπ';

  @override
  String get betGroupTotals => 'Over-Under';

  @override
  String get betGroupProps => 'Άλλες προβλέψεις';

  @override
  String get betGroupOther => 'Άλλα';

  @override
  String betLimitSellPlaced(String price) {
    return 'Η πώληση με όριο υποβλήθηκε στα $price. Δες τα μερίδια που δεν εκτελέστηκαν στις Ανοιχτές εντολές.';
  }

  @override
  String get betPositionSold => 'Η θέση πουλήθηκε';

  @override
  String get betCouldNotSell => 'Η πώληση απέτυχε';

  @override
  String get betSharesSafeRetryOrClose =>
      'Τα μερίδιά σου είναι ασφαλή. Δοκίμασε ξανά ή κλείσε. Τίποτα δεν έχει κολλήσει.';

  @override
  String get betSellAt => 'Πώληση στα';

  @override
  String betSharesCount(String count) {
    return '$count μερίδια';
  }

  @override
  String betAvgNowPrice(String avg, String now) {
    return 'Μ.Ο. $avg  ·  Τώρα $now';
  }

  @override
  String get betSellingEllipsis => 'Πώληση...';

  @override
  String betPlaceLimitAtPrice(String price) {
    return 'Πώληση στα $price · όριο';
  }

  @override
  String get betPlaceLimit => 'Όρισε τιμή ορίου';

  @override
  String get sellNow => 'Πώληση τώρα';

  @override
  String get betPositionCleared => 'Η θέση εκκαθαρίστηκε';

  @override
  String get predictDustSellError =>
      'Κανείς δεν αγοράζει πια αυτό το αποτέλεσμα. Η τιμή του είναι ουσιαστικά \$0, οπότε αυτά τα μερίδια δεν μπορούν να πουληθούν. Μόλις επιλυθεί η αγορά, μπορείς να εκκαθαρίσεις τη θέση.';

  @override
  String get betAlreadyClaimedRefreshing => 'Έχει ήδη εισπραχθεί. Ανανέωση…';

  @override
  String get betClaimNothingHeld =>
      'Έχει ήδη πουληθεί ή εισπραχθεί. Δεν έμεινε τίποτα για είσπραξη σε αυτή την πρόβλεψη.';

  @override
  String betClaimResultRecording(String amount) {
    return 'Το Polymarket καταγράφει ακόμα αυτό το αποτέλεσμα. Τα $amount σου θα είναι έτοιμα για είσπραξη σε λίγα λεπτά.';
  }

  @override
  String get betNoPayout => 'Χωρίς πληρωμή';

  @override
  String betClaimAmount(String amount) {
    return 'Είσπραξη $amount';
  }

  @override
  String get betClearPosition => 'Εκκαθάριση θέσης';

  @override
  String get betOpenOrders => 'Ανοιχτές εντολές';

  @override
  String get betLoadingEllipsis => 'Φόρτωση…';

  @override
  String get betNoRestingOrders =>
      'Δεν υπάρχουν εκκρεμείς εντολές.\nΟι εντολές ορίου που καταχωρείς εμφανίζονται εδώ.';

  @override
  String get betCouldNotCancel => 'Η ακύρωση απέτυχε. Δοκίμασε ξανά.';

  @override
  String get betBuyUpper => 'ΑΓΟΡΑ';

  @override
  String get betSellUpper => 'ΠΩΛΗΣΗ';

  @override
  String get betOrder => 'Εντολή';

  @override
  String get betLimitPending => 'Όριο · σε εκκρεμότητα';

  @override
  String betExecutesAt(String price) {
    return 'Εκτελείται στα $price';
  }

  @override
  String betBuysWhenPriceDrops(String price) {
    return 'Αγοράζει όταν η τιμή πέσει στα $price';
  }

  @override
  String betBuysWhenPriceReaches(String price) {
    return 'Αγοράζει όταν η τιμή φτάσει τα $price';
  }

  @override
  String betSellsWhenPriceRises(String price) {
    return 'Πουλάει όταν η τιμή ανέβει στα $price';
  }

  @override
  String betSellsWhenPriceReaches(String price) {
    return 'Πουλάει όταν η τιμή φτάσει τα $price';
  }

  @override
  String betBuySharesCost(String count, String cost) {
    return 'Αγορά $count μεριδίων · $cost';
  }

  @override
  String betSellSharesCost(String count, String cost) {
    return 'Πώληση $count μεριδίων · $cost';
  }

  @override
  String betPercentFilled(String percent) {
    return '$percent% εκτελέστηκε, μερική αντιστοίχιση';
  }

  @override
  String get betRestingBuyNote =>
      'Σε αναμονή στο βιβλίο εντολών. Δεν θα εμφανιστεί στις θέσεις σου μέχρι να εκτελεστεί.';

  @override
  String get betRestingSellNote =>
      'Σε αναμονή στο βιβλίο εντολών. Τα μερίδιά σου παραμένουν δεσμευμένα μέχρι να εκτελεστεί.';

  @override
  String get betRoutingToBitcoinWallet =>
      'Δρομολόγηση στο πορτοφόλι Bitcoin σου…';

  @override
  String betEndsCountdown(String time) {
    return 'ΛΗΓΕΙ $time';
  }

  @override
  String get depositToPickerTitle => 'Κατάθεση σε';

  @override
  String get depositPickHowYouWantToPay => 'Διάλεξε πώς θέλεις να πληρώσεις.';

  @override
  String get homeNavConversionStarted => 'Η μετατροπή ξεκίνησε';

  @override
  String get sendBitcoinLightningOrSparkAddressHint =>
      'Διεύθυνση Bitcoin, Lightning ή Spark';

  @override
  String get sendAutoSwapFromBitcoin => 'Από το Bitcoin σου';

  @override
  String get sendAddressNotIdentified => 'Η διεύθυνση δεν αναγνωρίστηκε';

  @override
  String get sendChooseANetworkFromTheSheetToContinue =>
      'Διάλεξε δίκτυο από τη λίστα για να συνεχίσεις';

  @override
  String get sendOtherCrypto => 'Άλλα crypto';

  @override
  String sendFeeTimeTotal(String time, String total) {
    return '$time  ·  ₿$total';
  }

  @override
  String get sendWhereShouldTheMoneyLand => 'Πού να πάνε τα χρήματα;';

  @override
  String get sendWalletChangedMidPrepare =>
      'Το πορτοφόλι άλλαξε κατά την προετοιμασία. Πάτησε Δοκίμασε ξανά για νέα προετοιμασία με το τρέχον πορτοφόλι.';

  @override
  String get sendAmountBelowNetworkMinimumOnChain =>
      'Αυτό το ποσό είναι κάτω από το ελάχιστο του δικτύου για συναλλαγή on-chain. Δοκίμασε μεγαλύτερο ποσό ή διάλεξε χαμηλότερη χρέωση.';

  @override
  String get sendNotEnoughBalanceCoverFee =>
      'Το υπόλοιπο δεν αρκεί για το ποσό συν τη χρέωση δικτύου. Μείωσε το ποσό ή πάτησε 100% για να τα στείλεις όλα.';

  @override
  String get sendFeeChangedTryAgain =>
      'Η χρέωση δικτύου άλλαξε από τη στιγμή του ελέγχου. Τίποτα δεν έφυγε από το πορτοφόλι σου. Δοκίμασε ξανά για να δεις το νέο ποσό.';

  @override
  String get sendTheDestinationAddressIsInvalid =>
      'Η διεύθυνση προορισμού δεν είναι έγκυρη.';

  @override
  String get sendWalletCantSignLightningDestinationPicker =>
      'Αυτό το πορτοφόλι στέλνει Bitcoin on-chain. Άλλαξε στο πορτοφόλι εξόδων σου για να πληρώσεις μέσω Lightning.';

  @override
  String get sendFromPickerTitle => 'Αποστολή από';

  @override
  String get sendHowMuchBitcoin => 'Πόσο Bitcoin;';

  @override
  String get sendHowMuch => 'Πόσο;';

  @override
  String get sendWhereShouldItLand => 'Πού να πάει;';

  @override
  String get sendReview => 'Έλεγχος';

  @override
  String get sendConfirmTheDetails => 'Επιβεβαίωσε τα στοιχεία.';

  @override
  String get sendSign => 'Υπογραφή';

  @override
  String get sendSignTheTransactionOnYourDevice =>
      'Υπόγραψε τη συναλλαγή στη συσκευή σου.';

  @override
  String get sendCalculatingEllipsis => 'Υπολογισμός…';

  @override
  String sendLiveQuoteProvider(String provider) {
    return 'Τρέχουσα τιμή · $provider';
  }

  @override
  String sendLiveQuoteProviderWithFee(String provider, String fee) {
    return 'Τρέχουσα τιμή · $provider · χρέωση $fee';
  }

  @override
  String sendAvailableBalanceSubtitle(String balance) {
    return 'Διαθέσιμα · $balance';
  }

  @override
  String get sendEstimatedTime => 'Εκτιμώμενος χρόνος';

  @override
  String get sendNetworkSpeed => 'Ταχύτητα δικτύου';

  @override
  String sendNeedHaveBalance(String needed, String available) {
    return 'Χρειάζεσαι ₿$needed · έχεις ₿$available';
  }

  @override
  String get sendAmountTooSmallForOnChainSend =>
      'Το ποσό είναι πολύ μικρό για αποστολή on-chain. Αύξησε το ποσό.';

  @override
  String get sendAmountBelowNetworkMinimum =>
      'Το ποσό είναι κάτω από το ελάχιστο του δικτύου. Αύξησε το ποσό.';

  @override
  String get sendDestinationAddressIsInvalid =>
      'Η διεύθυνση προορισμού δεν είναι έγκυρη.';

  @override
  String sendFeeSatsWithFiat(String sats, String fiat) {
    return '$sats sats · $fiat';
  }

  @override
  String get sendRoutingFee => 'Χρέωση δρομολόγησης';

  @override
  String get sendPaymentRequestOnlySupportsLightning =>
      'Αυτό το αίτημα πληρωμής υποστηρίζει μόνο Lightning. Άλλαξε σε πορτοφόλι με Lightning για να πληρώσεις.';

  @override
  String get sendPasteBitcoinAddress => 'Επικόλληση διεύθυνσης Bitcoin';

  @override
  String get sendPasteAddressOrLightning =>
      'Επικόλληση διεύθυνσης ή @lightning';

  @override
  String get sendWalletCantSignLightningOtherNetwork =>
      'Αυτό το πορτοφόλι στέλνει Bitcoin on-chain. Άλλαξε στο πορτοφόλι εξόδων σου για να πληρώσεις μέσω Lightning.';

  @override
  String get sendSendingEllipsis => 'Αποστολή…';

  @override
  String get sendFundsLeaveYourWalletImmediately =>
      'Τα κεφάλαια φεύγουν αμέσως από το πορτοφόλι σου';

  @override
  String get sendBuildingUnsignedTransaction =>
      'Δημιουργία ανυπόγραφης συναλλαγής…';

  @override
  String get sendCouldntPrepareTheTransaction =>
      'Δεν ήταν δυνατή η προετοιμασία της συναλλαγής';

  @override
  String get sendUnknownError => 'Άγνωστο σφάλμα';

  @override
  String get sendSendFailed => 'Η αποστολή απέτυχε';

  @override
  String get sendReadyToSend => 'Έτοιμο για αποστολή';

  @override
  String get sendSteps => 'Βήματα';

  @override
  String get sendProgress => 'Πρόοδος';

  @override
  String get sendDontCloseTheAppWhileThisFinishes =>
      'Μην κλείσεις την εφαρμογή μέχρι να ολοκληρωθεί.';

  @override
  String get activityTracked => 'Σε παρακολούθηση';

  @override
  String get activitySignerDevices => 'Συσκευές υπογραφής';

  @override
  String get activityNoAccountsMatchAction =>
      'Κανένας λογαριασμός δεν ταιριάζει με αυτή την ενέργεια.';

  @override
  String get activityUtxos => 'Νομίσματα';

  @override
  String get activityBitcoinWaiting => 'Bitcoin σε αναμονή';

  @override
  String get activityTapToAddToWallet => 'Πάτησε για προσθήκη στο πορτοφόλι';

  @override
  String get activityDepositWaiting => 'Κατάθεση σε αναμονή';

  @override
  String get activityTapToAddToBalance =>
      'Πάτησε για να την προσθέσεις στο υπόλοιπό σου';

  @override
  String get activityAddingToBalance => 'Προστίθεται στο υπόλοιπό σου…';

  @override
  String depositStatusConfirming(String current) {
    return 'Επιβεβαιώνεται · $current από 3';
  }

  @override
  String get depositStatusWaitingFee => 'Αναμονή για χαμηλότερη χρέωση';

  @override
  String get depositStatusFailed => 'Δεν προστέθηκε ακόμη';

  @override
  String get depositAutoAfterConfirmations =>
      'Προστίθεται αυτόματα, συχνά μέσα σε λίγα λεπτά και το αργότερο μετά από 3 επιβεβαιώσεις. Από την πρώτη επιβεβαίωση ίσως μπορείς να το παραλάβεις νωρίτερα, με χρέωση.';

  @override
  String get activityClaimNowAvailable => 'Διαθέσιμο για παραλαβή τώρα';

  @override
  String get depositReasonFeeHigh =>
      'Η χρέωση για να προστεθεί αυτή τη στιγμή είναι ασυνήθιστα υψηλή. Προστίθεται αυτόματα μόλις πέσει, ή μπορείς να την εισπράξεις τώρα.';

  @override
  String get depositReasonFailed =>
      'Δεν μπόρεσε να προστεθεί ακόμη. Δοκίμασε ξανά.';

  @override
  String depositClaimNowFee(String fee) {
    return 'Είσπραξη τώρα · χρέωση $fee';
  }

  @override
  String get depositFeeToClaimNow => 'Χρέωση για είσπραξη τώρα';

  @override
  String get depositWaitForLowerFee => 'Αναμονή για χαμηλότερη χρέωση';

  @override
  String depositHomeWaiting(String amount) {
    return '$amount περιμένει να προστεθεί στο υπόλοιπό σου';
  }

  @override
  String stepUpReasonClaimDeposit(String fee) {
    return 'Επιβεβαίωσε χρέωση έως $fee';
  }

  @override
  String get depositClaimFailedTitle =>
      'Δεν ήταν δυνατή η προσθήκη του bitcoin σου';

  @override
  String get activityAddToWallet => 'Προσθήκη στο πορτοφόλι';

  @override
  String get activityArriving => 'Σε άφιξη';

  @override
  String activityConfirmationsOfThree(String current) {
    return '$current από 3 επιβεβαιώσεις';
  }

  @override
  String activityReadyAfterConfirmations(String current) {
    return '$current από 3 επιβεβαιώσεις. Τα bitcoin σου είναι έτοιμα για χρήση από την τρίτη, συχνά νωρίτερα.';
  }

  @override
  String get activityFeeLimit => 'Όριο χρέωσης';

  @override
  String activityUpToAmount(String amount) {
    return 'Έως $amount';
  }

  @override
  String get activityFeeQuotedWhenAdded => 'Υπολογίζεται κατά την προσθήκη';

  @override
  String get activityBitcoinAdded => 'Τα bitcoin προστέθηκαν στο πορτοφόλι σου';

  @override
  String get activityBitcoinAddedPending =>
      'Μπορεί να χρειαστούν λίγα λεπτά για να εμφανιστούν στο υπόλοιπό σου.';

  @override
  String depositAddFeeAboveLimit(String amount) {
    return 'Η προσθήκη αυτών των bitcoin απαιτεί χρέωση δικτύου $amount, πάνω από το όριό σου. Αύξησε το όριο στο Για προχωρημένους και δοκίμασε ξανά.';
  }

  @override
  String get receiveMoreOptions => 'Περισσότερες επιλογές';

  @override
  String get investingTrailingStop => 'Trailing stop';

  @override
  String get receiveCreateRequest => 'Δημιουργία αιτήματος';

  @override
  String get receiveSendUsdcOnPolygonAutoConvert =>
      'Στείλε USDC στο Polygon. Μετατρέπεται σε bitcoin μόλις φτάσει.';

  @override
  String get receiveSendUsdcOnPolygon => 'Στείλε USDC στο Polygon.';

  @override
  String get receiveBridgedUsdcAccepted =>
      'Γίνεται δεκτό και το bridged USDC (USDC.e).';

  @override
  String get activityChangeOutput => 'Ρέστα';

  @override
  String get activityNetworkFee => 'Χρέωση δικτύου';

  @override
  String get activityOtherOutputs => 'Άλλα';

  @override
  String get activityNeedsAttention => 'Χρειάζεται προσοχή';

  @override
  String get activityStatusCode => 'Κωδικός κατάστασης';

  @override
  String get activityNoLongerTracked => 'Δεν παρακολουθείται πια';

  @override
  String get activityLegacyOrderNote =>
      'Το Kute δεν υποστηρίζει πια αυτόν τον πάροχο, οπότε αυτή η εντολή δεν ενημερώνεται. Τα στοιχεία δείχνουν την τελευταία κατάσταση που είδε το Kute.';

  @override
  String get activityTrackExchange => 'Παρακολούθηση ανταλλαγής';

  @override
  String get activityViewOnBlockchain => 'Προβολή στο blockchain';

  @override
  String get searchIdlePrompt =>
      'Αναζήτηση συναλλαγών, Προβλέψεων και Επενδύσεων';

  @override
  String get searchInvestingMarket => 'Αγορά Επενδύσεων';

  @override
  String get searchCryptoMarkets => 'Αγορές crypto';

  @override
  String get activitySender => 'Αποστολέας';

  @override
  String get depositAddFailed =>
      'Δεν ήταν δυνατή η προσθήκη αυτών των bitcoin στο πορτοφόλι σου. Δοκίμασε ξανά.';

  @override
  String get receiveRequestFailed =>
      'Δεν ήταν δυνατή η δημιουργία του αιτήματος πληρωμής. Δοκίμασε ξανά.';

  @override
  String get receiveDepositAddressFailed =>
      'Δεν ήταν δυνατή η δημιουργία διεύθυνσης κατάθεσης. Δοκίμασε ξανά.';

  @override
  String get receiveOtherCoinsSpendingOnly =>
      'Άλλα νομίσματα μπορούν να φτάσουν μόνο στο πορτοφόλι εξόδων σου. Άλλαξε σε αυτό και δοκίμασε ξανά.';

  @override
  String get receiveCoinNetworkUnavailable =>
      'Αυτό το νόμισμα και δίκτυο δεν είναι ακόμα διαθέσιμα για καταθέσεις. Διάλεξε κάτι άλλο.';

  @override
  String get activityStables => 'Stablecoins';

  @override
  String get activityBitcoinWallet => 'Πορτοφόλι Bitcoin';

  @override
  String get activityNoBalancesYet => 'Δεν υπάρχουν υπόλοιπα ακόμα';

  @override
  String activityUtxoCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count νομίσματα',
      one: '1 νόμισμα',
    );
    return '$_temp0';
  }

  @override
  String get activityLiveLine => 'ζωντανή γραμμή';

  @override
  String get activityToday => 'Σήμερα';

  @override
  String get activityYesterday => 'Χθες';

  @override
  String activityRowBought(String name) {
    return 'Αγορά · $name';
  }

  @override
  String activityRowSold(String name) {
    return 'Πώληση · $name';
  }

  @override
  String activityRowWon(String name) {
    return 'Κέρδος · $name';
  }

  @override
  String activityRowLost(String name) {
    return 'Απώλεια · $name';
  }

  @override
  String activityRowPrediction(String name) {
    return 'Πρόβλεψη · $name';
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
    return 'Μείωση · $coin';
  }

  @override
  String activityRowLiquidated(String coin) {
    return 'Ρευστοποίηση · $coin';
  }

  @override
  String activityRowTo(String name) {
    return 'προς $name';
  }

  @override
  String activityRowFrom(String name) {
    return 'από $name';
  }

  @override
  String get activityRowDeposit => 'Κατάθεση';

  @override
  String get activityRowWithdraw => 'Ανάληψη';

  @override
  String get activityNoTransactionsYet => 'Δεν υπάρχουν συναλλαγές ακόμα';

  @override
  String get activityDollar => 'Δολάριο';

  @override
  String get activityBlock => 'Μπλοκ';

  @override
  String get activityTxHash => 'Tx Hash';

  @override
  String get activityOnChain => 'On-chain';

  @override
  String get activityAwaitingDeposit => 'Αναμονή κατάθεσης';

  @override
  String get activityDepositReceived => 'Η κατάθεση ελήφθη';

  @override
  String get activityApproved => 'Εγκρίθηκε';

  @override
  String get activityProcessingEllipsis => 'Επεξεργασία…';

  @override
  String get usdAccountTab => 'Δολάρια';

  @override
  String activityFromAmount(String amount) {
    return 'από $amount';
  }

  @override
  String get activityUnclaimed => 'Μη εισπραγμένο';

  @override
  String activitySwapLegs(String from, String to) {
    return '$from → $to';
  }

  @override
  String get activityYourWallet => 'Το πορτοφόλι σου';

  @override
  String get activityReference => 'Αναφορά';

  @override
  String get activityDepositNetwork => 'Δίκτυο κατάθεσης';

  @override
  String get activityReceiveNetwork => 'Δίκτυο λήψης';

  @override
  String get activityWithdrawalAddress => 'Διεύθυνση ανάληψης';

  @override
  String get activityExchangeId => 'ID ανταλλαγής';

  @override
  String get activityInvoicePaidByCashApp =>
      'Το τιμολόγιο πληρώθηκε μέσω Cash App';

  @override
  String get activityDeliveredTo => 'Παραδόθηκε σε';

  @override
  String get activityRefundAddress => 'Διεύθυνση επιστροφής χρημάτων';

  @override
  String get predictionsCryptoMarkets => 'Αγορές crypto';

  @override
  String get activitySettling => 'Σε διακανονισμό';

  @override
  String get activitySettled => 'Διακανονίστηκε';

  @override
  String activityAmountProfit(String amount) {
    return 'Κέρδος $amount';
  }

  @override
  String activityAmountLoss(String amount) {
    return 'Ζημιά $amount';
  }

  @override
  String get activitySharesLowercase => 'μερίδια';

  @override
  String get activityTrade => 'Συναλλαγή';

  @override
  String get activityOutcome => 'Αποτέλεσμα';

  @override
  String get activityBacked => 'Επιλογή';

  @override
  String get activityProfit => 'Κέρδος';

  @override
  String get activityLoss => 'Ζημιά';

  @override
  String get activityValueThen => 'Αξία τότε';

  @override
  String get activityChangeSince => 'Μεταβολή από τότε';

  @override
  String get activityNerdData => 'Τεχνικά δεδομένα';

  @override
  String activityInputIndex(String index) {
    return 'Είσοδος #$index';
  }

  @override
  String activityOutputIndex(String index) {
    return 'Έξοδος #$index';
  }

  @override
  String get activityOnChainDeposit => 'Κατάθεση on-chain';

  @override
  String get predictOrderBookUnavailable =>
      'Το βιβλίο εντολών δεν είναι διαθέσιμο';

  @override
  String predictTradeYes(String price) {
    return 'Ναι $price';
  }

  @override
  String predictTradeNo(String price) {
    return 'Όχι $price';
  }

  @override
  String get predictInfoTab => 'Πληροφορίες';

  @override
  String get predictNewsTab => 'Ειδήσεις';

  @override
  String get predictEndDate => 'Ημερομηνία λήξης';

  @override
  String get predictTbd => 'Προς ανακοίνωση';

  @override
  String get predictPayoutPerShare => '\$1.00 / μερίδιο';

  @override
  String get predictJustNow => 'μόλις τώρα';

  @override
  String predictMinutesAgoShort(String minutes) {
    return 'πριν $minutesλ';
  }

  @override
  String predictHoursAgoShort(String hours) {
    return 'πριν $hoursω';
  }

  @override
  String predictDaysAgoShort(String days) {
    return 'πριν $daysη';
  }

  @override
  String get predictNoCommentsYet => 'Δεν υπάρχουν σχόλια ακόμα';

  @override
  String get predictAnonymousUser => 'Ανώνυμος';

  @override
  String get betPlacedJustNow => 'καταχωρήθηκε μόλις τώρα';

  @override
  String betPlacedMinutesAgo(int minutes) {
    return 'καταχωρήθηκε πριν $minutesλ';
  }

  @override
  String betPlacedHoursAgo(int hours) {
    return 'καταχωρήθηκε πριν $hoursω';
  }

  @override
  String betPlacedDaysAgo(int days) {
    return 'καταχωρήθηκε πριν $daysη';
  }

  @override
  String get polyChartBought => 'Αγορά';

  @override
  String polyChartChangePast(String change, String span) {
    return '$change σε $span';
  }

  @override
  String get betTbd => 'Προς ανακοίνωση';

  @override
  String get betClosed => 'Έκλεισε';

  @override
  String get betNow => 'Τώρα';

  @override
  String get homeNavPredictionsWalletNotReadyYet =>
      'Το πορτοφόλι Προβλέψεων δεν είναι ακόμα έτοιμο. Δοκίμασε ξανά σε λίγο.';

  @override
  String get homeNavPredictionsBalance => 'Υπόλοιπο Προβλέψεων';

  @override
  String get homeNavMasterFingerprint => 'Κύριο αποτύπωμα';

  @override
  String get homeNavPasteYourHardwareWalletFingerprint =>
      'Επικόλλησε το αποτύπωμα 8 χαρακτήρων του πορτοφολιού υλικού σου. Θα το βρεις στις ρυθμίσεις ή στο μενού ταυτότητας της συσκευής.';

  @override
  String get homeNavDerivationPath => 'Διαδρομή παραγωγής';

  @override
  String get homeNavEnter8HexCharacters => 'Βάλε 8 δεκαεξαδικούς χαρακτήρες';

  @override
  String get homeNavMustBeExactly8HexCharacters =>
      'Πρέπει να είναι ακριβώς 8 δεκαεξαδικοί χαρακτήρες (0-9, a-f)';

  @override
  String get homeNavBankAccount => 'Τραπεζικός λογαριασμός';

  @override
  String get homeNavPredictionsUnavailableHere =>
      'Οι Προβλέψεις δεν είναι διαθέσιμες εδώ';

  @override
  String get hwScanningForDevices => 'Αναζήτηση συσκευών...';

  @override
  String get hwNoDevicesFound => 'Δεν βρέθηκαν συσκευές';

  @override
  String hwDevicesFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Βρέθηκαν $count συσκευές',
      one: 'Βρέθηκε 1 συσκευή',
    );
    return '$_temp0';
  }

  @override
  String hwLookingForDevices(String brand) {
    return 'Αναζήτηση συσκευών $brand...';
  }

  @override
  String hwNoBrandDevicesFound(String brand) {
    return 'Δεν βρέθηκαν συσκευές $brand';
  }

  @override
  String get hwMakeSureJadeOn =>
      'Βεβαιώσου ότι το Jade σου είναι αναμμένο με ενεργό Bluetooth.';

  @override
  String get hwMakeSureLedgerUnlocked =>
      'Βεβαιώσου ότι το Ledger σου είναι ξεκλείδωτο με ενεργό Bluetooth.';

  @override
  String get hwJadeDevice => 'Συσκευή Jade';

  @override
  String get hwLedgerDevice => 'Συσκευή Ledger';

  @override
  String get hwUsb => 'USB';

  @override
  String get qrModeAnimated => 'Κινούμενο';

  @override
  String get qrModeStatic => 'Στατικό';

  @override
  String get qrSingleCode => 'Ένας κωδικός QR';

  @override
  String qrDensityBytes(int bytes) {
    return 'Πυκνότητα: $bytes bytes';
  }

  @override
  String qrFrameCount(int count) {
    return '$count κωδικοί QR';
  }

  @override
  String get milestones => 'Ορόσημα';

  @override
  String get milestoneFirstSatTitle => 'Το πρώτο σου sat';

  @override
  String get milestoneFirstSatSubtitle => 'Έλαβες τα πρώτα σου bitcoin.';

  @override
  String get milestoneHundredKSatsTitle => '100k sats';

  @override
  String get milestoneHundredKSatsSubtitle =>
      'Το υπόλοιπό σου ξεπέρασε τα 100.000 sats.';

  @override
  String get milestoneOneMSatsTitle => '1M sats';

  @override
  String get milestoneOneMSatsSubtitle =>
      'Το υπόλοιπό σου ξεπέρασε τα 1.000.000 sats.';

  @override
  String get milestoneFirstLightningTitle => 'Πρώτη πληρωμή Lightning';

  @override
  String get milestoneFirstLightningSubtitle =>
      'Πλήρωσες μέσω Lightning για πρώτη φορά.';

  @override
  String get milestoneFirstSavingsDepositTitle => 'Πρώτη κατάθεση αποταμίευσης';

  @override
  String get milestoneFirstSavingsDepositSubtitle =>
      'Έκανες την πρώτη σου κατάθεση αποταμίευσης.';

  @override
  String get milestoneFirstPredictionTitle => 'Πρώτη πρόβλεψη';

  @override
  String get milestoneFirstPredictionSubtitle =>
      'Έκανες την πρώτη σου πρόβλεψη.';

  @override
  String get milestoneFirstWinTitle => 'Πρώτη κερδισμένη πρόβλεψη';

  @override
  String get milestoneFirstWinSubtitle => 'Η πρώτη σου πρόβλεψη πλήρωσε.';

  @override
  String get accountYourCode => 'Ο κωδικός σου';

  @override
  String get revealYourRecoveryPhrase => 'Εμφάνισε τη φράση ανάκτησής σου';

  @override
  String get recoveryPhraseTitle => 'Φράση ανάκτησης';

  @override
  String get writeTheseDown => 'Γράψε τες';

  @override
  String wordsInOrderWarning(int count) {
    return '$count λέξεις με τη σειρά. Όποιος τις έχει ελέγχει το πορτοφόλι σου.';
  }

  @override
  String get iHaveWrittenDownMyRecoveryPhrase =>
      'Έχω γράψει τη φράση ανάκτησής μου.';

  @override
  String get selectWallet => 'Επιλογή πορτοφολιού';

  @override
  String get couldNotLoadRecoveryPhrase =>
      'Δεν ήταν δυνατή η φόρτωση της φράσης ανάκτησης.';

  @override
  String get settingsSupportAndFeedback => 'Υποστήριξη και σχόλια';

  @override
  String get settingsRateTheApp => 'Βαθμολόγησε την εφαρμογή';

  @override
  String get settingsLeaveAReview => 'Γράψε μια κριτική';

  @override
  String get getHelpFromKuteTeam => 'Βοήθεια από την ομάδα του Kute';

  @override
  String get settingsUnlockWithFaceIdOrTouchId =>
      'Ξεκλείδωμα με Face ID ή Touch ID';

  @override
  String get settingsShareUsageAnalytics => 'Κοινοποίηση στατιστικών χρήσης';

  @override
  String get settingsShareUsageAnalyticsSubtitle =>
      'Βοήθησε να βελτιωθεί το Kute με δεδομένα για το πώς χρησιμοποιείς την εφαρμογή';

  @override
  String get settingsPickLightOrDarkBelow =>
      'Διάλεξε φωτεινό ή σκοτεινό παρακάτω';

  @override
  String get settingsReferralProgram => 'Πρόγραμμα παραπομπών';

  @override
  String get hubReferrals => 'Παραπομπές';

  @override
  String get hubReferralsSubtitle => 'Προσκάλεσε φίλους';

  @override
  String get hubSupportSubtitle => 'Λάβε βοήθεια';

  @override
  String get hubSettingsSubtitle => 'Ασφάλεια και άλλα';

  @override
  String get settingsEarnAShareOfFees =>
      'Κέρδισε ένα μέρος από όσα βγάζει το Kute από τους φίλους σου';

  @override
  String get settingsExportTransactions => 'Εξαγωγή συναλλαγών';

  @override
  String get settingsGeneratingReport => 'Δημιουργία αναφοράς';

  @override
  String get settingsDone => 'Τέλος';

  @override
  String get autoLock => 'Αυτόματο κλείδωμα';

  @override
  String get autoLockImmediately => 'Αμέσως';

  @override
  String get autoLockAfterOneMinute => 'Μετά από 1 λεπτό';

  @override
  String get autoLockAfterFiveMinutes => 'Μετά από 5 λεπτά';

  @override
  String get changePinEnterCurrent => 'Βάλε το τρέχον PIN σου';

  @override
  String get changePinCreateNew => 'Δημιούργησε ένα PIN 6 ψηφίων';

  @override
  String get changePinConfirmNew => 'Επιβεβαίωσε το PIN 6 ψηφίων';

  @override
  String get settingsCustomElectrumNode => 'Προσαρμοσμένος διακομιστής Bitcoin';

  @override
  String get maximumClaimFee => 'Μέγιστη χρέωση είσπραξης';

  @override
  String get maximumClaimFeeExplanation =>
      'Όρισε το μέγιστο κόστος που επιτρέπεις για αυτή την είσπραξη, σε sats. Είναι όριο χρέωσης, όχι ταχύτητα επιβεβαίωσης. Αν η απαιτούμενη χρέωση είναι υψηλότερη, η είσπραξη θα σταματήσει.';

  @override
  String get depositActionWalletChanged =>
      'Το πορτοφόλι άλλαξε. Άνοιξε ξανά την κατάθεση για να συνεχίσεις.';

  @override
  String get depositActionBusy =>
      'Αυτή η κατάθεση έχει ήδη μια ενέργεια σε εξέλιξη.';

  @override
  String get depositActionWalletUnavailable =>
      'Το πορτοφόλι δεν είναι έτοιμο. Ξεκλείδωσε την εφαρμογή, περίμενε λίγο και δοκίμασε ξανά.';

  @override
  String get depositActionInvalidDeposit =>
      'Δεν ήταν δυνατή η ανάγνωση αυτής της κατάθεσης. Ανανέωσε και δοκίμασε ξανά.';

  @override
  String get depositActionImmature =>
      'Αυτή η κατάθεση περιμένει ακόμα επιβεβαιώσεις.';

  @override
  String get depositActionRefundInProgress =>
      'Αυτή η κατάθεση έχει ήδη επιστροφή χρημάτων σε εξέλιξη.';

  @override
  String get depositActionInvalidFee =>
      'Η μέγιστη χρέωση είσπραξης πρέπει να είναι πάνω από μηδέν και μικρότερη από την κατάθεση.';

  @override
  String get depositAlreadyReceived =>
      'Αυτή η κατάθεση έχει ήδη ληφθεί. Ενημέρωση του υπολοίπου σου.';

  @override
  String get depositNoLongerPending =>
      'Αυτή η κατάθεση δεν εκκρεμεί πια. Ανανέωση της κατάστασής της.';

  @override
  String claimFeeLastQuote(String sats) {
    return 'Προτείνεται με βάση την τελευταία τιμή των $sats sats, συν ένα περιθώριο.';
  }

  @override
  String claimFeeQuoteExceedsDeposit(String sats) {
    return 'Η τελευταία τιμή είσπραξης ήταν $sats sats, που θα εξαντλούσε αυτή την κατάθεση. Μπορείς να περιμένεις χαμηλότερες χρεώσεις ή να ζητήσεις επιστροφή.';
  }

  @override
  String get depositClaimStatusUnknown =>
      'Η είσπραξή σου μπορεί να έχει υποβληθεί. Έλεγχος της κατάστασης της κατάθεσης.';

  @override
  String get confirmationBitcoinSent => 'Τα bitcoin στάλθηκαν';

  @override
  String confirmationSentToRecipient(String recipient) {
    return 'Προς $recipient';
  }

  @override
  String get confirmationWalletBackedUp =>
      'Το αντίγραφο ασφαλείας του πορτοφολιού δημιουργήθηκε';

  @override
  String get confirmationPinUpdated => 'Το PIN ενημερώθηκε';

  @override
  String get confirmationWalletRecovered => 'Το πορτοφόλι ανακτήθηκε';

  @override
  String confirmationSentToWallet(String walletName) {
    return 'Στάλθηκε στο $walletName';
  }

  @override
  String confirmationMovedToWallet(String walletName) {
    return 'Μεταφέρθηκε στο $walletName';
  }

  @override
  String confirmationSwappedToWallet(String walletName) {
    return 'Ανταλλάχθηκε με $walletName';
  }

  @override
  String get confirmationOrderFilled => 'Η εντολή εκτελέστηκε';

  @override
  String get confirmationWinningsClaimed => 'Τα κέρδη εισπράχθηκαν';

  @override
  String get guardQuoteRejected =>
      'Δεν μπορέσαμε να επαληθεύσουμε αυτή τη μεταφορά, οπότε δεν στάλθηκε τίποτα. Δοκίμασε ξανά.';

  @override
  String get guardAmountTooSmall =>
      'Αυτή η μεταφορά θα έχανε πάρα πολλά σε χρεώσεις, οπότε δεν στάλθηκε τίποτα. Δοκίμασε μεγαλύτερο ποσό.';

  @override
  String get guardQuoteExpired =>
      'Αυτή η τιμή έληξε. Έλεγξε το νέο ποσό και επιβεβαίωσε ξανά.';

  @override
  String get guardDepositTermsRejected =>
      'Οι καταθέσεις στις Επενδύσεις δεν είναι διαθέσιμες αυτή τη στιγμή. Δεν στάλθηκε τίποτα.';

  @override
  String get guardWithdrawDestinationRejected =>
      'Δεν ήταν δυνατή η επαλήθευση αυτής της διεύθυνσης ανάληψης, οπότε δεν έγινε ανάληψη.';

  @override
  String get investingAccountNotReady =>
      'Ο λογαριασμός Επενδύσεων δεν είναι ακόμα έτοιμος. Άνοιξε μία φορά τις Επενδύσεις και δοκίμασε ξανά.';

  @override
  String get invalidRecipientNothingSent =>
      'Μη έγκυρη διεύθυνση παραλήπτη. Δεν στάλθηκε τίποτα.';

  @override
  String get walletSessionUnavailable =>
      'Δεν μπορέσαμε να επαληθεύσουμε το πορτοφόλι σου αυτή τη στιγμή, οπότε δεν στάλθηκε τίποτα. Δοκίμασε ξανά σε λίγο.';

  @override
  String get ledgerErrorLocked =>
      'Το Ledger σου είναι κλειδωμένο. Ξεκλείδωσέ το και δοκίμασε ξανά.';

  @override
  String ledgerErrorOpenApp(String app) {
    return 'Άνοιξε την εφαρμογή $app στο Ledger σου και δοκίμασε ξανά.';
  }

  @override
  String ledgerErrorInstallApp(String app) {
    return 'Εγκατάστησε την εφαρμογή $app στο Ledger σου μέσω Ledger Live.';
  }

  @override
  String ledgerErrorUpdateApp(String app) {
    return 'Ενημέρωσε την εφαρμογή $app στο Ledger σου μέσω Ledger Live.';
  }

  @override
  String get ledgerErrorRejected =>
      'Απέρριψες το αίτημα στο Ledger σου. Δεν στάλθηκε τίποτα.';

  @override
  String get ledgerErrorDataRejected =>
      'Το Ledger σου απέρριψε αυτά τα δεδομένα. Έλεγξε τον τύπο διεύθυνσης του πορτοφολιού ή τις ρυθμίσεις της εφαρμογής στο Ledger σου.';

  @override
  String get ledgerErrorPayloadTooLarge =>
      'Αυτό το αίτημα είναι πολύ μεγάλο για το Ledger σου.';

  @override
  String get ledgerErrorDisconnected =>
      'Το Ledger σου αποσυνδέθηκε πριν την έγκριση. Δεν στάλθηκε τίποτα.';

  @override
  String get ledgerErrorWrongDevice =>
      'Αυτό το Ledger δεν ταιριάζει με αυτόν τον λογαριασμό.';

  @override
  String get ledgerErrorWrongSigner =>
      'Η υπογραφή από το Ledger σου δεν ταιριάζει με αυτόν τον λογαριασμό. Δεν στάλθηκε τίποτα.';

  @override
  String get ledgerErrorTimeout =>
      'Το Ledger σου δεν απάντησε εγκαίρως. Δοκίμασε ξανά.';

  @override
  String get ledgerErrorBusy =>
      'Το Ledger σου επεξεργάζεται ακόμα άλλο αίτημα. Ολοκλήρωσέ το πρώτα.';

  @override
  String get ledgerErrorPermission =>
      'Επίτρεψε την πρόσβαση Bluetooth για το Kute στις Ρυθμίσεις για να συνδέσεις το Ledger σου.';

  @override
  String get ledgerErrorUnknown =>
      'Κάτι πήγε στραβά με το Ledger σου. Δοκίμασε ξανά.';

  @override
  String ledgerErrorUnknownCode(String code) {
    return 'Κάτι πήγε στραβά με το Ledger σου (κωδικός $code). Δοκίμασε ξανά.';
  }

  @override
  String get ledgerTransportLabel => 'Σύνδεση με';

  @override
  String get ledgerMakeSureUnlockedUsb =>
      'Βεβαιώσου ότι το Ledger σου είναι ξεκλείδωτο και συνδεδεμένο με καλώδιο USB.';

  @override
  String get ledgerVenueIconsLabel =>
      'Λειτουργεί με Hyperliquid και Polymarket';

  @override
  String get ledgerConnectTitle => 'Σύνδεση Ledger';

  @override
  String get ledgerTabBitcoin => 'Bitcoin';

  @override
  String get ledgerTabInvesting => 'Επενδύσεις';

  @override
  String get ledgerTabInvestingSemantics => 'Επενδύσεις, Hyperliquid';

  @override
  String get ledgerTabPredictions => 'Προβλέψεις';

  @override
  String get ledgerTabPredictionsSemantics => 'Προβλέψεις, Polymarket';

  @override
  String get ledgerEnableInvestingTitle =>
      'Χρήση αυτού του Ledger για επενδύσεις';

  @override
  String get ledgerPartialLoad => 'Ορισμένα υπόλοιπα δεν φορτώθηκαν';

  @override
  String get ledgerRetry => 'Επανάληψη';

  @override
  String get ledgerBalanceUnavailable => 'Μη διαθέσιμο';

  @override
  String get ledgerInvestCta => 'Σύνδεσε το Ledger για επενδύσεις';

  @override
  String get ledgerSetupTurnOnCta => 'Ενεργοποίηση Επενδύσεων';

  @override
  String get ledgerSetupTurnedOnTitle => 'Οι Επενδύσεις ενεργοποιήθηκαν';

  @override
  String get ledgerSetupBodyPlain =>
      'Το Ledger σου μπορεί να κρατά και τους λογαριασμούς Επενδύσεων και Προβλέψεων. Επιβεβαίωσε μία φορά στη συσκευή. Μετά, κάθε επένδυση και πρόβλεψη χρειάζεται την έγκρισή σου εκεί.';

  @override
  String get ledgerSetupStepCheck => 'Έλεγχος αυτού του Ledger';

  @override
  String get ledgerSetupStepConfirm => 'Επιβεβαίωση στο Ledger';

  @override
  String get ledgerEnableInvestingBodyPlain =>
      'Επιβεβαίωσε μία φορά στο Ledger σου για να βλέπεις εδώ τις Επενδύσεις και τις Προβλέψεις. Κάθε ενέργεια χρειάζεται πάντα την έγκρισή σου στη συσκευή.';

  @override
  String get ledgerTurnOnInvestingFirst =>
      'Ενεργοποίησε πρώτα τις Επενδύσεις για αυτό το Ledger.';

  @override
  String get ledgerTransferSubtitlePlain =>
      'Μετακίνησε χρήματα ανάμεσα στα μετρητά και στο υπόλοιπο επενδύσεων.';

  @override
  String get ledgerTransferToInvesting => 'Στο υπόλοιπο επενδύσεων';

  @override
  String get ledgerTransferToCash => 'Στα μετρητά';

  @override
  String get ledgerHlCash => 'Μετρητά';

  @override
  String get ledgerHlInvestingBalance => 'Υπόλοιπο επενδύσεων';

  @override
  String get ledgerActivityMergedShares => 'Συγχωνευμένα μερίδια';

  @override
  String get ledgerActivitySplitShares => 'Διαχωρισμένα μερίδια';

  @override
  String get ledgerFeeFree => 'Δωρεάν';

  @override
  String get ledgerFeeRelayerNote =>
      'Ο relayer του Kute πληρώνει τη χρέωση δικτύου του Polygon. Δεν αφαιρείται τίποτα από αυτό το ποσό.';

  @override
  String get ledgerHowThisWorks => 'Πώς λειτουργεί';

  @override
  String get ledgerFundIntroLine =>
      'Εγκρίνεις δύο φορές στο Ledger σου. Τα κεφάλαια είναι έτοιμα αφού επιβεβαιώσει το δίκτυο, συνήθως μέσα σε μία ώρα.';

  @override
  String get ledgerPmFundIntroLine =>
      'Εγκρίνεις δύο φορές στο Ledger σου τώρα και μία ακόμα όταν φτάσουν τα bitcoin.';

  @override
  String get ledgerWithdrawIntroLine =>
      'Επιβεβαιώνεις τη διεύθυνση λήψης και την ανάληψη στο Ledger σου. Τα bitcoin φτάνουν αφού επιβεβαιώσει το δίκτυο.';

  @override
  String get ledgerWithdrawExplainSteps =>
      'Επιβεβαίωσε τη διεύθυνση Bitcoin λήψης και την ανάληψη στο Ledger σου. Η μετακίνηση χρημάτων από το υπόλοιπο επενδύσεων μπορεί να χρειαστεί μία ακόμα επιβεβαίωση.';

  @override
  String get ledgerFundArrivalPlain =>
      'Τα bitcoin φτάνουν στο Ledger σου αφού επιβεβαιώσει το δίκτυο.';

  @override
  String get ledgerFundExplainCashSeparate =>
      'Τα χρήματα φτάνουν ως μετρητά στον λογαριασμό Επενδύσεων. Η μετακίνησή τους στο υπόλοιπο επενδύσεων είναι ξεχωριστό βήμα.';

  @override
  String get ledgerArrivesAfterNetwork => 'Φτάνει αφού επιβεβαιώσει το δίκτυο.';

  @override
  String get ledgerSubmitPendingPlain => 'Στάλθηκε. Το επιβεβαιώνουμε ακόμα.';

  @override
  String get ledgerFundReviewProvider => 'Πάροχος';

  @override
  String get ledgerPmFundGasTitlePlain => 'Οι χρεώσεις δικτύου καλύπτονται';

  @override
  String get ledgerPmFundGasBodyPlain =>
      'Το Kute πληρώνει τη χρέωση δικτύου για αυτό το βήμα. Η χρέωση μετατροπής εμφανίζεται στην τιμή πριν εγκρίνεις.';

  @override
  String get ledgerPmFundSheetGasPlain =>
      'Το Kute πληρώνει τη χρέωση δικτύου για αυτό το βήμα.';

  @override
  String get ledgerPmWithdrawArrivalBodyPlain =>
      'Τα bitcoin φτάνουν αφού επιβεβαιώσει το δίκτυο. Αυτό μπορεί να πάρει έως μία ώρα.';

  @override
  String get ledgerWithdrawSentPlain =>
      'Στάλθηκε. Φτάνει αφού επιβεβαιώσει το δίκτυο.';

  @override
  String ledgerFailureCodeDetail(String code) {
    return 'Κωδικός Ledger $code';
  }

  @override
  String get ledgerAdvancedTitle => 'Για προχωρημένους';

  @override
  String get ledgerActivityEmpty => 'Δεν υπάρχει δραστηριότητα ακόμα';

  @override
  String get ledgerSetupStepSave => 'Αποθήκευση λογαριασμού';

  @override
  String get ledgerSetupCompareAddress =>
      'Σύγκρινε αυτή τη διεύθυνση με αυτήν στην οθόνη του Ledger σου. Έγκρινε στη συσκευή μόνο αν ταιριάζουν.';

  @override
  String get ledgerSetupWhyBothApps =>
      'Οι έλεγχοι Bitcoin πριν και μετά επιβεβαιώνουν ότι το ίδιο Ledger και το ίδιο passphrase κρατούν και τους δύο λογαριασμούς.';

  @override
  String get ledgerFundBalanceLabel => 'Υπόλοιπο';

  @override
  String get ledgerPositionsTitle => 'Θέσεις';

  @override
  String get ledgerInvestingEmpty => 'Δεν υπάρχουν επενδύσεις ακόμα';

  @override
  String get ledgerSideBuy => 'Αγορά';

  @override
  String get ledgerSideSell => 'Πώληση';

  @override
  String ledgerOrderSummary(String side, String size, String price) {
    return '$side $size στα $price';
  }

  @override
  String get ledgerClaimCta => 'Σύνδεσε το Ledger για είσπραξη';

  @override
  String get ledgerSellCta => 'Σύνδεσε το Ledger για πώληση';

  @override
  String get ledgerPmLegacyReadOnly =>
      'Αυτός ο λογαριασμός Προβλέψεων δεν υποστηρίζεται ακόμα στο Kute. Μπορείς να τον βλέπεις εδώ αλλά όχι να κάνεις ενέργειες.';

  @override
  String get ledgerPmClaimable => 'Έτοιμο για είσπραξη';

  @override
  String get polyAwaitingResult => 'Έληξε · Αποτέλεσμα σε λίγα λεπτά';

  @override
  String get polyAwaitingWon => 'Κέρδισες';

  @override
  String get polyAwaitingLost => 'Έληξε · Έχασε';

  @override
  String get polyAwaitingResultSoon => 'Έληξε · Αναμένεται το αποτέλεσμα';

  @override
  String get polyAwaitingWonSoon => 'Κέρδισες';

  @override
  String polyAwaitingResultInMinutes(int minutes) {
    return 'Έληξε · Αποτέλεσμα σε περίπου $minutes λεπτά';
  }

  @override
  String polyAwaitingResultInHours(int hours) {
    return 'Έληξε · Αποτέλεσμα σε περίπου $hours ώρες';
  }

  @override
  String get polyAwaitingResultUnderMinute =>
      'Έληξε · Αποτέλεσμα σε λιγότερο από ένα λεπτό';

  @override
  String polyAwaitingWonInMinutes(int minutes) {
    return 'Κέρδισες · Έτοιμο για είσπραξη σε περίπου $minutes λεπτά';
  }

  @override
  String polyAwaitingWonInHours(int hours) {
    return 'Κέρδισες · Έτοιμο για είσπραξη σε περίπου $hours ώρες';
  }

  @override
  String get polyAwaitingWonUnderMinute =>
      'Κέρδισες · Έτοιμο για είσπραξη σε λιγότερο από ένα λεπτό';

  @override
  String get ledgerSetupTitle => 'Επένδυσε με το Ledger σου';

  @override
  String get ledgerSetupTryAgainCta => 'Δοκίμασε ξανά';

  @override
  String get ledgerSetupBitcoinOnlyCta => 'Μόνο Bitcoin';

  @override
  String get ledgerSetupStepConnecting => 'Σύνδεση με το Ledger σου';

  @override
  String get ledgerSetupStepOpenBitcoinApp =>
      'Άνοιξε την εφαρμογή Bitcoin στο Ledger σου';

  @override
  String get ledgerSetupStepCheckingAccount => 'Έλεγχος λογαριασμού';

  @override
  String get ledgerSetupStepOpenEthereumApp =>
      'Άνοιξε την εφαρμογή Ethereum στο Ledger σου';

  @override
  String get ledgerSetupStepApproveAddress =>
      'Έλεγξε τη διεύθυνση στο Ledger σου και έγκρινε';

  @override
  String get ledgerSetupStepSaving => 'Αποθήκευση';

  @override
  String get ledgerAppAuthReason =>
      'Επιβεβαίωσε ότι είσαι εσύ για να εγκρίνεις με το Ledger σου';

  @override
  String get ledgerApprovalConnectTitle => 'Σύνδεσε το Ledger σου';

  @override
  String get ledgerApprovalConnectBody =>
      'Διάλεξε πώς συνδέεται το Ledger σου με αυτό το τηλέφωνο.';

  @override
  String get ledgerApprovalBluetooth => 'Bluetooth';

  @override
  String get ledgerApprovalUsb => 'Καλώδιο USB';

  @override
  String get ledgerApprovalScanningTitle => 'Αναζήτηση του Ledger σου';

  @override
  String get ledgerApprovalScanningBody =>
      'Άνοιξε το Ledger σου, ξεκλείδωσέ το και κράτα το κοντά στο τηλέφωνό σου.';

  @override
  String get ledgerApprovalNoDevices => 'Δεν βρέθηκε ακόμα Ledger';

  @override
  String get ledgerApprovalScanAgain => 'Νέα αναζήτηση';

  @override
  String get ledgerApprovalConnectingTitle => 'Σύνδεση';

  @override
  String get ledgerApprovalConnectingBody =>
      'Κράτα το Ledger σου ξεκλείδωτο και κοντά.';

  @override
  String get ledgerUnlockStep => 'Ξεκλείδωσε το Ledger σου';

  @override
  String get ledgerUnlockStepBody =>
      'Βάλε το PIN σου στο Ledger και πάτησε Δοκίμασε ξανά.';

  @override
  String get ledgerOpenAppStep => 'Άνοιξε την εφαρμογή Ethereum στο Ledger σου';

  @override
  String get ledgerOpenAppStepBody =>
      'Επιβεβαίωσε στο Ledger σου αν ζητήσει να ανοίξει την εφαρμογή.';

  @override
  String get ledgerOpenAppRetryBody =>
      'Άνοιξε την εφαρμογή Ethereum στο Ledger σου και πάτησε Δοκίμασε ξανά.';

  @override
  String get ledgerInstallAppStep =>
      'Εγκατάστησε την εφαρμογή Ethereum στο Ledger σου μέσω Ledger Live';

  @override
  String get ledgerUpdateAppStep =>
      'Ενημέρωσε την εφαρμογή Ethereum στο Ledger σου μέσω Ledger Live';

  @override
  String get ledgerAppStoreRetryBody => 'Όταν τελειώσει, πάτησε Δοκίμασε ξανά.';

  @override
  String get ledgerCheckingAccountStep => 'Έλεγχος λογαριασμού';

  @override
  String get ledgerCheckingAccountBody =>
      'Επιβεβαιώνουμε ότι αυτό το Ledger ταιριάζει με αυτόν τον λογαριασμό.';

  @override
  String get ledgerReviewTitle => 'Έλεγχος';

  @override
  String get ledgerReviewBody =>
      'Έλεγξε τα στοιχεία. Τίποτα δεν γίνεται μέχρι να εγκρίνεις στο Ledger σου.';

  @override
  String get ledgerReadableNote =>
      'Το Ledger σου δείχνει αυτά τα στοιχεία. Έλεγξε ότι ταιριάζουν πριν εγκρίνεις.';

  @override
  String get ledgerOpaqueNote =>
      'Το Ledger σου δείχνει έναν κωδικό, όχι τα στοιχεία. Έλεγξε τα στοιχεία εδώ πριν εγκρίνεις.';

  @override
  String get ledgerApproveStep => 'Έγκριση στο Ledger';

  @override
  String get ledgerApproveStepBody =>
      'Έλεγξε το αίτημα στο Ledger σου και έγκρινέ το εκεί.';

  @override
  String get ledgerSubmittingStep => 'Υποβολή';

  @override
  String get ledgerSubmittingBody =>
      'Το Ledger σου ενέκρινε. Αποστολή του αιτήματος τώρα.';

  @override
  String get ledgerPendingStatus => 'Υποβλήθηκε. Αναμονή επιβεβαίωσης.';

  @override
  String get ledgerPendingBody =>
      'Μπορείς να το κλείσεις. Συνεχίζουμε να ελέγχουμε και δεν το στέλνουμε ποτέ δύο φορές.';

  @override
  String get ledgerCheckStatus => 'Έλεγχος κατάστασης';

  @override
  String get ledgerApprovalFailedTitle => 'Δεν ολοκληρώθηκε';

  @override
  String get ledgerApproveAgain => 'Νέα έγκριση';

  @override
  String get ledgerApprovalClose => 'Κλείσιμο';

  @override
  String get ledgerRejectedAfterSignature =>
      'Απέρριψες ένα αίτημα στο Ledger σου. Έλεγξε τη δραστηριότητά σου πριν δοκιμάσεις ξανά.';

  @override
  String get ledgerDisconnectedAfterSignature =>
      'Το Ledger σου αποσυνδέθηκε μετά την έγκριση. Έλεγξε τη δραστηριότητά σου πριν δοκιμάσεις ξανά.';

  @override
  String get ledgerErrorCheckActivity =>
      'Κάτι πήγε στραβά αφού ενέκρινε το Ledger σου. Έλεγξε τη δραστηριότητά σου πριν δοκιμάσεις ξανά.';

  @override
  String get ledgerErrorAppAuthDeclined =>
      'Επιβεβαίωσε ότι είσαι εσύ για να συνεχίσεις.';

  @override
  String get ledgerErrorActionBlocked =>
      'Αυτή η ενέργεια δεν είναι ακόμα διαθέσιμη για λογαριασμούς Ledger.';

  @override
  String get ledgerErrorGeoBlocked =>
      'Οι Επενδύσεις περιορίζονται στην περιοχή όπου φαίνεται να βρίσκεται η σύνδεσή σου στο internet. Αν δεν είσαι εκεί, έλεγξε τις ρυθμίσεις VPN.';

  @override
  String get ledgerErrorTradingDisabled =>
      'Οι Επενδύσεις δεν είναι προσωρινά διαθέσιμες. Δοκίμασε αργότερα.';

  @override
  String get ledgerErrorAccountUnsupported =>
      'Αυτός ο λογαριασμός προβλέψεων δεν υποστηρίζεται ακόμα στο Kute.';

  @override
  String get ledgerErrorDetailsChanged =>
      'Τα στοιχεία άλλαξαν. Έλεγξέ τα ξανά πριν εγκρίνεις.';

  @override
  String get ledgerErrorNonceRejected =>
      'Το αίτημα έληξε πριν γίνει δεκτό. Έγκρινε ξανά για επανάληψη.';

  @override
  String get ledgerErrorVenueRejected =>
      'Το αίτημα δεν έγινε δεκτό. Τίποτα δεν άλλαξε στον λογαριασμό σου.';

  @override
  String get ledgerPriceUnavailable => 'Η τιμή δεν είναι διαθέσιμη';

  @override
  String ledgerAvailableAmount(String amount) {
    return 'Διαθέσιμα: $amount';
  }

  @override
  String get ledgerSummaryAction => 'Ενέργεια';

  @override
  String get ledgerSummaryAmount => 'Ποσό';

  @override
  String get ledgerSummaryMarket => 'Αγορά';

  @override
  String get ledgerSummaryOutcome => 'Αποτέλεσμα';

  @override
  String get ledgerSummaryShares => 'Μερίδια';

  @override
  String get ledgerSummaryMinProceeds => 'Λαμβάνεις τουλάχιστον';

  @override
  String get ledgerSummaryDestination => 'Προορισμός';

  @override
  String get ledgerSummaryFrom => 'Από';

  @override
  String get ledgerSummaryTo => 'Προς';

  @override
  String get ledgerSummarySide => 'Πλευρά';

  @override
  String get ledgerSummarySize => 'Μέγεθος';

  @override
  String get ledgerSummaryLeverage => 'Μόχλευση';

  @override
  String get ledgerSummaryPriceType => 'Τιμή';

  @override
  String get ledgerSummaryLimitPrice => 'Χειρότερη τιμή';

  @override
  String get ledgerSummaryFeeRate => 'Ποσοστό χρέωσης';

  @override
  String get ledgerSummaryBuilder => 'Αποδέκτης χρέωσης';

  @override
  String get ledgerSellSlippageNote =>
      'Πουλάει τώρα στην καλύτερη διαθέσιμη τιμή, έως 5% κάτω από την τρέχουσα τιμή αγοράς (bid).';

  @override
  String get ledgerSellTooSmall => 'Αυτό το ποσό είναι πολύ μικρό για πώληση.';

  @override
  String get ledgerSold => 'Πουλήθηκε';

  @override
  String get ledgerClaimTitle => 'Είσπραξη κερδών';

  @override
  String get ledgerClaimSubtitle => 'Κάθε είσπραξη εγκρίνεται στο Ledger σου.';

  @override
  String get ledgerClaimOneAtATime =>
      'Οι εισπράξεις εγκρίνονται μία αγορά τη φορά.';

  @override
  String get ledgerClaimNotReady =>
      'Αυτό το αποτέλεσμα δεν είναι ακόμα οριστικό. Δοκίμασε αργότερα.';

  @override
  String get ledgerClaimRowSubmitted => 'Υποβλήθηκε';

  @override
  String get ledgerClaimRowPending => 'Σε αναμονή';

  @override
  String get ledgerClaimSubmitted =>
      'Η είσπραξη υποβλήθηκε. Τα κεφάλαια φτάνουν αφού επιβεβαιώσει το δίκτυο.';

  @override
  String get ledgerWithdrawTitle => 'Ανάληψη σε Bitcoin';

  @override
  String get ledgerWithdrawSubtitle =>
      'Στέλνει τα μετρητά των προβλέψεών σου στον λογαριασμό Bitcoin του Ledger σου.';

  @override
  String get ledgerWithdrawDestination =>
      'Ο λογαριασμός Bitcoin του Ledger σου';

  @override
  String get ledgerWithdrawCta => 'Σύνδεσε το Ledger για ανάληψη';

  @override
  String get ledgerWithdrawUnwrapFirst =>
      'Κάνε πρώτα αυτά τα κεφάλαια διαθέσιμα για ανάληψη. Αυτό είναι ξεχωριστή έγκριση στο Ledger σου.';

  @override
  String get ledgerWithdrawUnwrapCta => 'Διάθεση κεφαλαίων για ανάληψη';

  @override
  String get ledgerWithdrawNotEnough =>
      'Δεν υπάρχουν αρκετά μετρητά σε αυτόν τον λογαριασμό για αυτό το ποσό.';

  @override
  String get ledgerUnwrapSummary => 'Διάθεση κεφαλαίων για ανάληψη';

  @override
  String get ledgerUnwrapDone => 'Τα κεφάλαια είναι έτοιμα για ανάληψη';

  @override
  String get ledgerTransferTitle => 'Μετακίνηση κεφαλαίων';

  @override
  String get ledgerMoveCta => 'Σύνδεσε το Ledger για μετακίνηση';

  @override
  String get ledgerTransferDone => 'Τα κεφάλαια μετακινήθηκαν';

  @override
  String get ledgerOpaqueActionsUnavailable =>
      'Οι Επενδύσεις με Ledger δεν είναι ακόμα διαθέσιμες. Το Ledger σου θα έδειχνε έναν κωδικό αντί για τα στοιχεία, οπότε το κρατάμε απενεργοποιημένο προς το παρόν.';

  @override
  String get depositToTrade => 'Κατάθεση για επένδυση';

  @override
  String get depositToPredict => 'Κατάθεση για πρόβλεψη';

  @override
  String slipDepositIncoming(String amount) {
    return 'Κατάθεση καθ\' οδόν · $amount';
  }

  @override
  String get slipDepositIncomingNote =>
      'Τα χρήματά σου είναι καθ\' οδόν. Το κουμπί ξεκλειδώνει μόλις φτάσουν.';

  @override
  String get slipOtherOrderPlacingNote =>
      'Η άλλη εντολή σου τοποθετείται ακόμα. Μπορείς να τοποθετήσεις αυτήν μόλις ολοκληρωθεί.';

  @override
  String get betOtherPredictionPlacingNote =>
      'Η άλλη πρόβλεψή σου τοποθετείται ακόμα. Μπορείς να τοποθετήσεις αυτήν μόλις ολοκληρωθεί.';

  @override
  String get slipDepositAddMore => 'Πρόσθεσε κι άλλα';

  @override
  String get slipDepositFailedNote =>
      'Η κατάθεσή σου δεν ολοκληρώθηκε. Μπορείς να καταθέσεις ξανά.';

  @override
  String get ledgerOrderStepsNote =>
      'Το Ledger σου μπορεί να ζητήσει έως τρεις εγκρίσεις: μια εφάπαξ έγκριση χρέωσης, τη μόχλευση και την εντολή.';

  @override
  String get ledgerOrderMarketPrice => 'Τρέχουσα τιμή';

  @override
  String get ledgerOrderTooSmall =>
      'Αυτό το ποσό είναι κάτω από το ελάχιστο μέγεθος εντολής.';

  @override
  String get ledgerOrderFilled => 'Εκτελέστηκε';

  @override
  String get ledgerOrderPlaced => 'Η εντολή καταχωρήθηκε';

  @override
  String get ledgerOrderCancelled => 'Η εντολή ακυρώθηκε';

  @override
  String get ledgerCancelOrderSummary => 'Ακύρωση εντολής';

  @override
  String get ledgerCancelOrderCta => 'Σύνδεσε το Ledger για ακύρωση';

  @override
  String get ledgerVerifyAddressTitle => 'Έλεγξε τη διεύθυνση στο Ledger σου';

  @override
  String ledgerVerifyAddressSubtitle(String name) {
    return 'Τα bitcoin σου πηγαίνουν σε αυτή τη διεύθυνση στο $name. Έγκρινε στο Ledger σου μόνο αν δείχνει την ίδια διεύθυνση.';
  }

  @override
  String get ledgerVerifyAddressLabel => 'Διεύθυνση παράδοσης';

  @override
  String get ledgerVerifyAddressButton => 'Επαλήθευση στο Ledger';

  @override
  String get ledgerVerifyAddressWaiting =>
      'Έλεγξε το Ledger σου. Έγκρινε μόνο αν η διεύθυνση ταιριάζει.';

  @override
  String get ledgerVerifyAddressMismatch =>
      'Η διεύθυνση στο Ledger σου δεν ταιριάζει. Δεν έγινε αγορά.';

  @override
  String get ledgerVerifyAddressUnavailable =>
      'Αυτός ο λογαριασμός Ledger δεν μπορεί να δείξει τη διεύθυνσή του. Δεν έγινε αγορά.';

  @override
  String get ledgerCashAppAddressNotVerified =>
      'Επιβεβαίωσε τη διεύθυνση στο Ledger σου για να αγοράσεις με Cash App.';

  @override
  String get routeUnavailableNothingSent =>
      'Αυτή η μεταφορά δεν είναι διαθέσιμη αυτή τη στιγμή. Δεν στάλθηκε τίποτα.';

  @override
  String routeAmountTooSmall(String minimum) {
    return 'Το ελάχιστο για αυτή τη μεταφορά είναι $minimum.';
  }

  @override
  String routeAmountTooLarge(String maximum) {
    return 'Το μέγιστο για αυτή τη μεταφορά είναι $maximum.';
  }

  @override
  String get routeAmountTooSmallGeneric =>
      'Αυτό το ποσό είναι κάτω από το ελάχιστο για αυτή τη μεταφορά.';

  @override
  String get routeAmountTooLargeGeneric =>
      'Αυτό το ποσό είναι πάνω από το μέγιστο για αυτή τη μεταφορά.';

  @override
  String get routeAmountLiquidity =>
      'Αυτό το ποσό είναι περισσότερο από όσο αντέχει η διαδρομή αυτή τη στιγμή. Δοκίμασε μικρότερο ποσό.';

  @override
  String get settlementExpiredNothingSent =>
      'Αυτή η τιμή έληξε πριν σταλεί οτιδήποτε. Τίποτα δεν έφυγε από τον λογαριασμό σου.';

  @override
  String get settlementLedgerExpiredDuringApproval =>
      'Η τιμή έληξε ενώ ενέκρινες στο Ledger σου. Δεν στάλθηκε τίποτα. Έλεγξε τη νέα τιμή και έγκρινε ξανά.';

  @override
  String get settlementRegistering => 'Στάλθηκε. Καταχώριση της μεταφοράς σου.';

  @override
  String get settlementFundingUnknownBody =>
      'Δεν μπορέσαμε να επιβεβαιώσουμε αν η μεταφορά σου έφυγε. Το ελέγχουμε και δεν θα τη στείλουμε ξανά.';

  @override
  String get withdrawalStillSettlingBody =>
      'Η ανάληψή σου στάλθηκε και ακόμα διακανονίζεται. Την παρακολουθούμε και δεν θα τη στείλουμε ξανά.';

  @override
  String get withdrawalEarlierStillSettlingBody =>
      'Μια προηγούμενη ανάληψη ακόμα διακανονίζεται, οπότε δεν στάλθηκε τίποτα νέο. Δοκίμασε ξανά μόλις ολοκληρωθεί.';

  @override
  String get settlementBlockedPending =>
      'Μια προηγούμενη μεταφορά σε αυτή τη διαδρομή ελέγχεται ακόμα. Δοκίμασε ξανά μόλις επιλυθεί.';

  @override
  String get settlementQuoteChangedConfirmAgain =>
      'Η τιμή άλλαξε πριν σταλεί οτιδήποτε. Τίποτα δεν έφυγε από τον λογαριασμό σου. Επιβεβαίωσε ξανά για να συνεχίσεις.';

  @override
  String get ledgerFundInvestingTitle => 'Προσθήκη Bitcoin στις Επενδύσεις';

  @override
  String get ledgerFundInvestingSubtitle => 'Από το Ledger σου';

  @override
  String ledgerFundExplainConfirmations(int count) {
    return 'Το Ledger σου θα σου ζητήσει να επιβεβαιώσεις $count φορές: πρώτα τη διεύθυνση επιστροφής χρημάτων και μετά τη συναλλαγή Bitcoin.';
  }

  @override
  String get ledgerFundExplainUnavailable =>
      'Τα κεφάλαια δεν μπορούν να χρησιμοποιηθούν μέχρι το δίκτυο Bitcoin να επιβεβαιώσει τη συναλλαγή. Αυτό μπορεί να πάρει μία ώρα ή περισσότερο.';

  @override
  String get ledgerFundAmountLabel => 'Ποσό προς αποστολή';

  @override
  String get ledgerFundConnectCta => 'Σύνδεσε το Ledger για επενδύσεις';

  @override
  String get ledgerFundApproveCta => 'Έγκριση στο Ledger';

  @override
  String get ledgerFundStepConnect =>
      'Σύνδεσε το Ledger σου και άνοιξε την εφαρμογή Bitcoin';

  @override
  String get ledgerFundStepConfirmRefund =>
      'Έλεγξε τη διεύθυνση επιστροφής χρημάτων στο Ledger σου και έγκρινέ τη';

  @override
  String get ledgerFundStepQuote => 'Λήψη τιμής';

  @override
  String get ledgerFundStepPrepare => 'Προετοιμασία συναλλαγής';

  @override
  String get ledgerFundStepSign =>
      'Έλεγξε το ποσό και τη διεύθυνση στο Ledger σου και έγκρινε';

  @override
  String get ledgerFundStepBroadcast => 'Αποστολή στο δίκτυο Bitcoin';

  @override
  String get ledgerFundReviewRefund => 'Διεύθυνση επιστροφής χρημάτων';

  @override
  String get ledgerFundReviewExpires => 'Η τιμή ισχύει για';

  @override
  String ledgerFundReviewSecondsLeft(int seconds) {
    return '$seconds δ';
  }

  @override
  String get ledgerFundReviewDeviceNote =>
      'Έλεγξε ότι η διεύθυνση και το ποσό στο Ledger σου ταιριάζουν με αυτή την οθόνη πριν εγκρίνεις.';

  @override
  String get ledgerFundSentMessage => 'Τα bitcoin στάλθηκαν';

  @override
  String get ledgerFundSentDetail => 'Αναμονή επιβεβαιώσεων.';

  @override
  String get ledgerFundInvalidAmount => 'Βάλε ένα έγκυρο ποσό.';

  @override
  String get ledgerFundGenericError =>
      'Κάτι πήγε στραβά. Δεν στάλθηκε τίποτα. Δοκίμασε ξανά.';

  @override
  String get ledgerFundQuoteFailed =>
      'Δεν μπορέσαμε να πάρουμε τιμή. Δεν στάλθηκε τίποτα. Δοκίμασε ξανά.';

  @override
  String get ledgerFundBuildFailed =>
      'Δεν μπορέσαμε να προετοιμάσουμε αυτή τη συναλλαγή. Δεν στάλθηκε τίποτα.';

  @override
  String get ledgerFundSignedTxMismatch =>
      'Η υπογεγραμμένη συναλλαγή δεν ταιριάζει με αυτή που έλεγξες. Δεν στάλθηκε τίποτα.';

  @override
  String get ledgerFundAddressMismatch =>
      'Η διεύθυνση στο Ledger σου δεν ταιριάζει με αυτόν τον λογαριασμό. Δεν στάλθηκε τίποτα.';

  @override
  String get ledgerFundFingerprintMissing =>
      'Εισήγαγε ξανά αυτό το Ledger πριν μετακινήσεις κεφάλαια με αυτό.';

  @override
  String get ledgerFundRouteUnavailable =>
      'Αυτή η μεταφορά δεν είναι διαθέσιμη αυτή τη στιγμή. Δεν στάλθηκε τίποτα.';

  @override
  String get ledgerFundOutcomeUnknown =>
      'Δεν μπορέσαμε να επιβεβαιώσουμε αν στάλθηκε. Έλεγξε τον λογαριασμό σου στο Ledger πριν δοκιμάσεις ξανά.';

  @override
  String get ledgerWithdrawInvestingTitle => 'Ανάληψη σε Bitcoin του Ledger';

  @override
  String get ledgerWithdrawNotAvailableYet =>
      'Οι αναλήψεις στο Ledger σου δεν είναι ακόμα διαθέσιμες.';

  @override
  String get ledgerWithdrawAmountLabel => 'Ποσό ανάληψης';

  @override
  String get ledgerWithdrawBalanceUnavailable =>
      'Το υπόλοιπό σου δεν φορτώθηκε.';

  @override
  String get ledgerWithdrawExceedsAvailable =>
      'Αυτό είναι περισσότερο από όσα έχεις διαθέσιμα.';

  @override
  String get ledgerWithdrawConnectCta => 'Σύνδεσε το Ledger για ανάληψη';

  @override
  String get ledgerWithdrawStepConfirmRecipient =>
      'Έλεγξε τη διεύθυνση λήψης στο Ledger σου και έγκρινέ τη';

  @override
  String get ledgerWithdrawStepSend => 'Έγκρινε τη μεταφορά στο Ledger σου';

  @override
  String get ledgerWithdrawReviewSend => 'Κάνεις ανάληψη';

  @override
  String get ledgerWithdrawReviewReceive => 'Λαμβάνεις περίπου';

  @override
  String get ledgerWithdrawReviewTo => 'Στο Ledger σου';

  @override
  String get ledgerWithdrawSentMessage => 'Η ανάληψη στάλθηκε';

  @override
  String get ledgerPmFundExplainerTitle => 'Προσθήκη bitcoin στις Προβλέψεις';

  @override
  String get ledgerPmFundExplainerSubtitle =>
      'Πριν ξεκινήσεις, δες πώς λειτουργεί αυτό με το Ledger σου.';

  @override
  String ledgerPmFundApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count εγκρίσεις στο Ledger σου',
      one: '1 έγκριση στο Ledger σου',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmFundApprovalsBody =>
      'Πρώτα εγκρίνεις τη συναλλαγή bitcoin. Αφού φτάσει, εγκρίνεις μία ακόμα φορά για να γίνουν διαθέσιμα τα κεφάλαια.';

  @override
  String get ledgerPmFundConfirmationsTitle =>
      'Το Bitcoin χρειάζεται επιβεβαιώσεις';

  @override
  String get ledgerPmFundConfirmationsBody =>
      'Τα bitcoin σου φτάνουν αφού τα επιβεβαιώσει το δίκτυο. Αυτό συνήθως παίρνει 10 έως 60 λεπτά.';

  @override
  String get ledgerPmFundUnavailableTitle =>
      'Τα κεφάλαια δεν είναι άμεσα διαθέσιμα';

  @override
  String get ledgerPmFundUnavailableBody =>
      'Μέχρι να τα κάνεις διαθέσιμα στο Ledger σου, τα κεφάλαια δεν μπορούν να χρησιμοποιηθούν για προβλέψεις.';

  @override
  String get ledgerPmDeployConfirmLabel => 'Δημιουργία λογαριασμού προβλέψεων';

  @override
  String get ledgerPmDeployConfirmBody =>
      'Αυτό το Ledger δεν έχει ακόμα λογαριασμό προβλέψεων. Το Kute δημιουργεί έναν συνδεδεμένο με το Ledger σου. Δεν χρειάζεται έγκριση ούτε χρέωση.';

  @override
  String get ledgerPmDeployConfirmHint =>
      'Τσέκαρε το πλαίσιο παραπάνω για να συνεχίσεις.';

  @override
  String get ledgerPmExplainerContinue => 'Συνέχεια';

  @override
  String get ledgerPmWithdrawExplainerTitle => 'Ανάληψη στο Ledger σου';

  @override
  String get ledgerPmWithdrawExplainerSubtitle =>
      'Τα διαθέσιμα μετρητά σου μετατρέπονται σε bitcoin και στέλνονται σε μια διεύθυνση Ledger που επιβεβαιώνεις στη συσκευή.';

  @override
  String get ledgerPmWithdrawUnavailable =>
      'Οι αναλήψεις στο Ledger σου δεν είναι ακόμα διαθέσιμες.';

  @override
  String get ledgerPmWithdrawPositionsTitle =>
      'Οι ανοιχτές προβλέψεις μένουν ως έχουν';

  @override
  String get ledgerPmWithdrawPositionsBody =>
      'Μόνο τα διαθέσιμα μετρητά μπορούν να αναληφθούν. Πούλησε ή εισέπραξε πρώτα μια πρόβλεψη για να τη συμπεριλάβεις.';

  @override
  String ledgerPmWithdrawPositionsOpenBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Έχεις $count ανοιχτές προβλέψεις. Δεν μπορούν να αναληφθούν. Πούλησέ τες ή εισέπραξέ τες πρώτα.',
      one:
          'Έχεις 1 ανοιχτή πρόβλεψη. Δεν μπορεί να αναληφθεί. Πούλησέ την ή εισέπραξέ την πρώτα.',
    );
    return '$_temp0';
  }

  @override
  String ledgerPmWithdrawApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count εγκρίσεις στο Ledger σου',
      one: '1 έγκριση στο Ledger σου',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmWithdrawApprovalsBody =>
      'Αν μέρος των μετρητών σου χρησιμοποιείται για προβλέψεις, πρώτα εγκρίνεις την αποδέσμευσή του. Μετά εγκρίνεις τη μεταφορά.';

  @override
  String get ledgerPmWithdrawOpaqueTitle => 'Το Ledger σου δείχνει έναν κωδικό';

  @override
  String get ledgerPmWithdrawArrivalTitle => 'Φτάνει μετά τις επιβεβαιώσεις';

  @override
  String get ledgerPmFundSentHeadline => 'Τα bitcoin στάλθηκαν';

  @override
  String get ledgerPmFundSentDetail => 'Αναμονή επιβεβαιώσεων.';

  @override
  String get ledgerPmFundsAvailableHeadline => 'Η μετατροπή υποβλήθηκε';

  @override
  String get ledgerPmFundsAvailableDetail =>
      'Τα κεφάλαιά σου είναι διαθέσιμα αφού επιβεβαιώσει το δίκτυο.';

  @override
  String get ledgerPmWithdrawSentHeadline => 'Η ανάληψη στάλθηκε';

  @override
  String get ledgerPmWithdrawSentDetail =>
      'Φτάνει αφού επιβεβαιώσουν το Orchestra και το δίκτυο.';

  @override
  String get ledgerPmFundSheetConfirmations =>
      'Το Ledger σου σου ζητά να εγκρίνεις δύο φορές τώρα: τη διεύθυνση επιστροφής χρημάτων και μετά τη συναλλαγή bitcoin. Αφού φτάσουν τα bitcoin, εγκρίνεις μία ακόμα φορά για να γίνουν διαθέσιμα τα κεφάλαια.';

  @override
  String get ledgerPmFundSheetUnavailable =>
      'Τα κεφάλαια δεν μπορούν να χρησιμοποιηθούν για προβλέψεις μέχρι να επιβεβαιωθούν τα bitcoin και να τα κάνεις διαθέσιμα.';

  @override
  String get ledgerPmFundSheetDeploy =>
      'Πρώτα δημιουργείται ο λογαριασμός προβλέψεών σου. Δεν χρειάζεται έγκριση ούτε χρέωση.';

  @override
  String get ledgerPmFundConnectCta => 'Σύνδεσε το Ledger για να συνεχίσεις';

  @override
  String get ledgerPmFundStepPlan => 'Έλεγχος του λογαριασμού προβλέψεών σου';

  @override
  String get ledgerPmFundStepQuote =>
      'Έλεγξε τη διεύθυνση επιστροφής χρημάτων στο Ledger σου και έγκρινέ τη. Μετά παίρνουμε τιμή.';

  @override
  String get ledgerPmFundReviewAccount => 'Λογαριασμός προβλέψεων';

  @override
  String get ledgerPmFundReviewNextStep =>
      'Αφού φτάσουν τα bitcoin, κάνε τα κεφάλαια διαθέσιμα στις Προβλέψεις με μία ακόμα έγκριση στο Ledger.';

  @override
  String get ledgerPmFundErrorAccountUnsupported =>
      'Αυτός ο λογαριασμός προβλέψεων δεν μπορεί να λάβει κεφάλαια από το Ledger σου. Δεν στάλθηκε τίποτα.';

  @override
  String get ledgerPmFundErrorDeployNotConfirmed =>
      'Επιβεβαίωσε πρώτα τη δημιουργία του λογαριασμού προβλέψεων. Δεν στάλθηκε τίποτα.';

  @override
  String get ledgerPmFundErrorAccountPending =>
      'Ο λογαριασμός προβλέψεών σου δημιουργείται ακόμα. Δοκίμασε ξανά σε ένα λεπτό. Δεν στάλθηκε τίποτα.';

  @override
  String get ledgerPmFundErrorAddressNotOwned =>
      'Μια διεύθυνση δεν ταίριαξε με αυτό το Ledger. Δεν στάλθηκε τίποτα.';

  @override
  String get ledgerPmFundErrorBalanceUnknown =>
      'Δεν μπορέσαμε να διαβάσουμε τον λογαριασμό προβλέψεών σου. Δεν στάλθηκε τίποτα. Δοκίμασε ξανά.';

  @override
  String get ledgerPmMakeAvailableCta => 'Διάθεση κεφαλαίων';

  @override
  String get ledgerPmMakeAvailableTitle => 'Διάθεση κεφαλαίων';

  @override
  String get ledgerPmMakeAvailableSubtitle =>
      'Χρησιμοποίησε για προβλέψεις τα κεφάλαια που έφτασαν';

  @override
  String get ledgerPmMakeAvailableTabNote =>
      'Κάποια κεφάλαια έφτασαν και δεν μπορούν ακόμα να χρησιμοποιηθούν για προβλέψεις.';

  @override
  String get ledgerPmMakeAvailableBody =>
      'Τα bitcoin σου έφτασαν στον λογαριασμό προβλέψεων. Ένα ακόμα βήμα τα μετατρέπει στα μετρητά που χρησιμοποιούν οι προβλέψεις.';

  @override
  String get ledgerPmMakeAvailableApproval =>
      'Το Ledger σου σου ζητά να εγκρίνεις μία φορά. Δείχνει έναν κωδικό, όχι τα στοιχεία, οπότε έλεγξε πρώτα το ποσό εδώ.';

  @override
  String get ledgerPmMakeAvailableAmountLabel => 'Ποσό προς διάθεση';

  @override
  String get ledgerPmMakeAvailableNothing =>
      'Δεν υπάρχουν κεφάλαια που έφτασαν και περιμένουν να γίνουν διαθέσιμα.';

  @override
  String get ledgerPmMakeAvailablePending =>
      'Ελέγχουμε ακόμα αυτή τη μετατροπή. Δεν χρειάζεται να την εγκρίνεις ξανά.';

  @override
  String get settlementOpenLedgerAccount => 'Άνοιγμα λογαριασμού Ledger';

  @override
  String get routePausedBody =>
      'Αυτή η ενέργεια έχει παυθεί προς το παρόν. Τα υπόλοιπα και οι εκκρεμείς μεταφορές σου δεν επηρεάζονται.';

  @override
  String get stepUpBiometricUnavailable =>
      'Το Face ID δεν είναι διαθέσιμο αυτή τη στιγμή. Βάλε το PIN του Kute για να συνεχίσεις.';

  @override
  String get stepUpBiometricUnavailableAndroid =>
      'Το δακτυλικό σου αποτύπωμα δεν είναι διαθέσιμο αυτή τη στιγμή. Βάλε το PIN του Kute για να συνεχίσεις.';

  @override
  String get stepUpBiometricChanged =>
      'Το Face ID άλλαξε σε αυτό το τηλέφωνο. Βάλε το PIN του Kute για να συνεχίσεις.';

  @override
  String get stepUpDetailsChanged =>
      'Το ποσό, η τιμή ή ο προορισμός άλλαξαν μετά την επιβεβαίωσή σου. Έλεγξε τα στοιχεία και επιβεβαίωσε ξανά.';

  @override
  String get stepUpReviewAgain => 'Νέος έλεγχος';

  @override
  String stepUpReasonSend(String amount) {
    return 'Επιβεβαίωσε την αποστολή $amount';
  }

  @override
  String stepUpReasonBet(String amount) {
    return 'Επιβεβαίωσε πρόβλεψη $amount';
  }

  @override
  String get stepUpReasonSell => 'Επιβεβαίωσε την πώληση της θέσης σου';

  @override
  String stepUpReasonOrder(String market) {
    return 'Επιβεβαίωσε την εντολή σου για $market';
  }

  @override
  String stepUpReasonDeposit(String amount) {
    return 'Επιβεβαίωσε την κατάθεση $amount';
  }

  @override
  String stepUpReasonWithdraw(String amount) {
    return 'Επιβεβαίωσε την ανάληψη $amount';
  }

  @override
  String get stepUpReasonRevealSeed => 'Εμφάνισε τη φράση ανάκτησής σου';

  @override
  String stepUpReasonSwitchWallet(String name) {
    return 'Αλλαγή σε $name';
  }

  @override
  String get stepUpReasonRemoveWallet => 'Αφαίρεση αυτού του πορτοφολιού';

  @override
  String get stepUpReasonBiometrics => 'Αλλαγή βιομετρικού ξεκλειδώματος';

  @override
  String get removeWalletNotBackedUpTitle =>
      'Αυτό το πορτοφόλι δεν έχει αντίγραφο ασφαλείας';

  @override
  String get removeWalletNotBackedUpBody =>
      'Αν το αφαιρέσεις χωρίς τις 12 λέξεις σου, δεν θα μπορείς να το ανακτήσεις.';

  @override
  String get removeWalletBackUpFirst => 'Πρώτα αντίγραφο ασφαλείας';

  @override
  String get removeWalletAnyway => 'Αφαίρεση ούτως ή άλλως';

  @override
  String get pendingIntentExpired =>
      'Η εντολή σου σε αναμονή έληξε. Επιβεβαίωσέ την ξανά για να καταχωρηθεί.';

  @override
  String stepUpReasonBuilderOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Επιβεβαίωσε τις $count εντολές χαρτοφυλακίου σου',
      one: 'Επιβεβαίωσε την εντολή χαρτοφυλακίου σου',
    );
    return '$_temp0';
  }

  @override
  String get builderLegApprovalExpired =>
      'Η έγκρισή σου έληξε. Καταχώρισε ξανά αυτή την εντολή.';

  @override
  String get stepUpApprovalExpired =>
      'Η έγκρισή σου έληξε. Επιβεβαίωσε ξανά για να συνεχίσεις.';

  @override
  String get feeUiEstimatedFee => 'Εκτιμώμενη χρέωση';

  @override
  String get feeUiYouReceiveAtLeast => 'Λαμβάνεις τουλάχιστον';

  @override
  String get feeUiShownBeforeYouConfirm => 'Εμφανίζεται πριν επιβεβαιώσεις';

  @override
  String get feeUiIncludedInTheAmountYouReceive =>
      'Περιλαμβάνεται στο ποσό που λαμβάνεις';

  @override
  String get feeUiEstimateExactFeesShownBeforeYouConfirm =>
      'Εκτίμηση. Οι ακριβείς χρεώσεις εμφανίζονται πριν επιβεβαιώσεις.';

  @override
  String get feeUiTakenFromTheAmountYouSend =>
      'Αφαιρείται από το ποσό που στέλνεις.';

  @override
  String feeUiKuteFeeWithRate(String rate) {
    return 'Χρέωση Kute ($rate)';
  }

  @override
  String feeUiFriendDiscountIncluded(String discount) {
    return 'Περιλαμβάνει την έκπτωση φίλου $discount.';
  }

  @override
  String get feeUiUnavailable => 'Μη διαθέσιμο';

  @override
  String get feeUiEnterAnAmount => 'Βάλε ένα ποσό';

  @override
  String get feeUiCalculating => 'Υπολογισμός…';

  @override
  String get feeUiUnavailableRetry => 'Μη διαθέσιμο · Επανάληψη';

  @override
  String get feeUiTotalUnavailable => 'Το σύνολο δεν είναι διαθέσιμο';

  @override
  String get feeUiExchangeFeeEstimate => 'Εκτίμηση χρέωσης ανταλλαγής';

  @override
  String get feeUiKuteFee => 'Χρέωση Kute';

  @override
  String get feeUiPolymarketFee => 'Χρέωση Polymarket';

  @override
  String get feeUiEstimatedProceedsAfterFees =>
      'Εκτιμώμενα έσοδα μετά τις χρεώσεις';

  @override
  String get feeUiConversionFeeEstimate => 'Εκτίμηση χρέωσης μετατροπής';

  @override
  String get feeUiBridgeWithdrawalFee => 'Χρέωση ανάληψης bridge';

  @override
  String get feeUiNetworkFee => 'Χρέωση δικτύου';

  @override
  String get feeUiBitcoinNetworkFee => 'Χρέωση δικτύου Bitcoin';

  @override
  String get feeUiShownOnLedgerBeforeSigning =>
      'Εμφανίζεται στο Ledger πριν την υπογραφή';

  @override
  String get feeUiCoveredByRelayer => 'Καλύπτεται από τον relayer';

  @override
  String get feeUiPaidFee => 'Χρέωση που πληρώθηκε';

  @override
  String get feeUiFeeRebate => 'Επιστροφή χρέωσης';

  @override
  String get feeUiPaidTradingFee => 'Χρέωση συναλλαγής που πληρώθηκε';

  @override
  String get feeUiNotReportedInActivity => 'Δεν αναφέρεται στη δραστηριότητα';

  @override
  String get feeUiProviderQuote => 'Τιμή παρόχου';

  @override
  String get feeUiEntryHistoryUnavailable =>
      'Το ιστορικό εισόδου δεν είναι διαθέσιμο';

  @override
  String get feeUiEntryCapitalUnavailable =>
      'Το κεφάλαιο εισόδου δεν είναι διαθέσιμο';

  @override
  String get feeUiAvailableAfterSelling => 'Διαθέσιμο μετά την πώληση';

  @override
  String get feeUiVsHoldingBitcoin => 'έναντι διακράτησης Bitcoin';

  @override
  String get feeUiPositionVsHoldingBitcoin => 'Θέση έναντι διακράτησης Bitcoin';

  @override
  String get feeUiEstimatedDailyBitcoinPricesBeforeFees =>
      'Εκτίμηση · ημερήσιες τιμές Bitcoin · πριν τις χρεώσεις';

  @override
  String get feeUiCurrentPositionDailyEntryBitcoinPricesBeforeFees =>
      'Τρέχουσα θέση · ημερήσιες τιμές Bitcoin εισόδου · πριν τις χρεώσεις';

  @override
  String get feeUiAheadOfHoldingBitcoin =>
      'Καλύτερα από τη διακράτηση Bitcoin.';

  @override
  String get feeUiBehindHoldingBitcoin =>
      'Χειρότερα από τη διακράτηση Bitcoin.';

  @override
  String get feeUiIncludedInTheConversionNetworkFeesAndExchangeRateSpreadMayAlsoApply =>
      'Περιλαμβάνεται στη μετατροπή. Μπορεί να ισχύουν επίσης χρεώσεις δικτύου και spread συναλλαγματικής ισοτιμίας.';

  @override
  String get feeUiIfFilledAsATakerMakerFeesMayBeLower =>
      'Αν εκτελεστεί ως taker. Οι χρεώσεις maker μπορεί να είναι χαμηλότερες.';

  @override
  String get feeUiFinalFeeDependsOnTheFillPrice =>
      'Η τελική χρέωση εξαρτάται από την τιμή εκτέλεσης.';

  @override
  String get feeUiOnFilledTradeValueFinalFeesMayVaryRebatesAreNotDeducted =>
      'Επί της αξίας της εκτελεσμένης συναλλαγής. Οι τελικές χρεώσεις μπορεί να διαφέρουν. Οι επιστροφές χρεώσεων δεν αφαιρούνται.';

  @override
  String get feeUiVenueFeeVariesByMarketKuteFeeShownBelow =>
      'Η χρέωση της πλατφόρμας διαφέρει ανά αγορά. Η χρέωση Kute εμφανίζεται παρακάτω.';

  @override
  String get feeUiIncludesAnyKuteBuilderFee =>
      'Περιλαμβάνει τυχόν χρέωση builder του Kute.';

  @override
  String get feeUiTransferFee => 'Χρέωση μεταφοράς';

  @override
  String get feeUiNotQuotedByVenue => 'Δεν δίνεται τιμή από την πλατφόρμα';

  @override
  String get coinLabelHint => 'Δώσε του ένα όνομα';

  @override
  String get coinBlockHeight => 'Ύψος μπλοκ';

  @override
  String get coinsEmptyHint =>
      'Τα νομίσματα εμφανίζονται εδώ μόλις συγχρονιστεί αυτό το πορτοφόλι.';

  @override
  String get coinLabelsLocal =>
      'Οι ετικέτες μένουν σε αυτή τη συσκευή. Η φράση ανάκτησης δεν τις επαναφέρει.';

  @override
  String get coinLabelInheritedHint =>
      'Άφησέ το κενό για να χρησιμοποιηθεί η ετικέτα της συναλλαγής.';

  @override
  String get coinLabelSaveFailed =>
      'Δεν ήταν δυνατή η αποθήκευση της ετικέτας. Δοκίμασε ξανά.';

  @override
  String get coinAddTransactionLabel => 'Ετικέτα συναλλαγής';

  @override
  String get coinTransactionLabel => 'Ετικέτα συναλλαγής';

  @override
  String get coinDetails => 'Λεπτομέρειες νομίσματος';

  @override
  String get coinAddLabel => 'Ετικέτα νομίσματος';

  @override
  String get coinLabel => 'Ετικέτα νομίσματος';

  @override
  String get coinOutput => 'Έξοδος';

  @override
  String get coinSelection => 'Επιλογή νομισμάτων';

  @override
  String get coinSelectionAutomatic => 'Αυτόματη';

  @override
  String get coinSelectionHelp =>
      'Διάλεξε τα νομίσματα που θα ξοδέψεις. Άφησέ τα όλα αποεπιλεγμένα για αυτόματη επιλογή.';

  @override
  String get coinSelectionInsufficient =>
      'Τα επιλεγμένα νομίσματα πρέπει να καλύπτουν την πληρωμή και τη χρέωση δικτύου.';

  @override
  String get feeUiAddFundsToContinue => 'Πρόσθεσε κεφάλαια για να συνεχίσεις';

  @override
  String get feeUiPriceUnavailable => 'Η τιμή δεν είναι διαθέσιμη';

  @override
  String get feeUiEstimateUnavailable => 'Η εκτίμηση δεν είναι διαθέσιμη';

  @override
  String get feeUiVariesByMarket => 'Διαφέρει ανά αγορά';

  @override
  String get feeUiAvailableAfterAccountSetup =>
      'Διαθέσιμο μετά τη ρύθμιση λογαριασμού';

  @override
  String get feeUiChooseALargerAmount => 'Διάλεξε μεγαλύτερο ποσό';

  @override
  String get feeUiShownInCashApp => 'Εμφανίζεται στο Cash App';

  @override
  String get feeUiInsufficientBalance => 'Ανεπαρκές υπόλοιπο';

  @override
  String get feeUiUpdatingBalance => 'Ενημέρωση υπολοίπου';

  @override
  String get feeUiBalanceUnavailable => 'Το υπόλοιπο δεν είναι διαθέσιμο';

  @override
  String get walletImportedConfirmation => 'Το πορτοφόλι εισήχθη';

  @override
  String get errorCopyGeneric => 'Κάτι πήγε στραβά. Δοκίμασε ξανά.';

  @override
  String get errorCopyOffline =>
      'Φαίνεται ότι είσαι εκτός σύνδεσης. Έλεγξε τη σύνδεσή σου και δοκίμασε ξανά.';

  @override
  String get errorCopyTimeout => 'Άργησε πολύ. Δοκίμασε ξανά.';

  @override
  String get errorCopyLocked => 'Ξεκλείδωσε πρώτα το Kute και δοκίμασε ξανά.';

  @override
  String get errorCopyBusy =>
      'Το πορτοφόλι σου συγχρονίζεται ακόμα. Δοκίμασε ξανά σε λίγο.';

  @override
  String get errorCopyInsufficientFunds =>
      'Τα κεφάλαια δεν αρκούν για αυτό το ποσό και τη χρέωση δικτύου.';

  @override
  String get errorCopyInvalidInput => 'Έλεγξε τι έβαλες και δοκίμασε ξανά.';

  @override
  String get sendAmountUnitTitle => 'Ποσό σε';

  @override
  String get sendAmountUnitSubtitle =>
      'Διάλεξε τη μονάδα στην οποία θέλεις να γράφεις το ποσό.';

  @override
  String get sendUnitSats => 'Bitcoin, σε sats';

  @override
  String get sendUnitBtc => 'Bitcoin';

  @override
  String get currencyNameUsd => 'Δολάριο ΗΠΑ';

  @override
  String get currencyNameEur => 'Ευρώ';

  @override
  String get currencyNameBrl => 'Ρεάλ Βραζιλίας';

  @override
  String get currencyNameGbp => 'Λίρα Στερλίνα';

  @override
  String get currencyNameChf => 'Ελβετικό φράγκο';

  @override
  String get chartToolTrendLine => 'Γραμμή τάσης';

  @override
  String get chartToolLevel => 'Οριζόντιο επίπεδο';

  @override
  String get chartToolRay => 'Ημιευθεία';

  @override
  String get chartToolRectangle => 'Ορθογώνιο';

  @override
  String get chartToolFibonacci => 'Αναδρομή Fibonacci';

  @override
  String get chartToolText => 'Σημείωση κειμένου';

  @override
  String get chartToolHorizontalRay => 'Οριζόντια ημιευθεία';

  @override
  String get chartToolVerticalLine => 'Κάθετη γραμμή';

  @override
  String get chartToolExtendedLine => 'Εκτεταμένη γραμμή';

  @override
  String get chartToolParallelChannel => 'Παράλληλο κανάλι';

  @override
  String get chartToolLongPosition => 'Θέση Long';

  @override
  String get chartToolShortPosition => 'Θέση Short';

  @override
  String get chartToolPriceRange => 'Εύρος τιμής';

  @override
  String get chartToolDateRange => 'Εύρος ημερομηνιών';

  @override
  String get chartToolDateAndPriceRange => 'Εύρος ημερομηνιών και τιμής';

  @override
  String get chartToolsButton => 'Εργαλεία';

  @override
  String get chartStyleTitle => 'Στυλ γραφήματος';

  @override
  String get hlAdvancedChart => 'Προηγμένο γράφημα';

  @override
  String get optionAdvancedChartSub => 'Σχέδια και δείκτες';

  @override
  String get optionAboutMarketSub => 'Στατιστικά και βιβλίο εντολών';

  @override
  String get optionAddMarginSub => 'Πιο μακριά από τη ρευστοποίηση';

  @override
  String get optionPositionDetailsSub => 'Μέγεθος, είσοδος και funding';

  @override
  String optionEndsOn(String date) {
    return 'Λήγει $date';
  }

  @override
  String optionEndedOn(String date) {
    return 'Έληξε $date';
  }

  @override
  String get optionHowItResolves => 'Πώς επιλύεται';

  @override
  String get optionViewMarketSub => 'Γράφημα και πιθανότητες';

  @override
  String get optionPredictionDetailsSub => 'Μερίδια και τιμή αγοράς';

  @override
  String get optionProtectSellSub => 'Πώληση στην τιμή σου';

  @override
  String get chartStyleCandles => 'Κεριά';

  @override
  String get chartStyleHollow => 'Κούφια κεριά';

  @override
  String get chartStyleBars => 'Ράβδοι';

  @override
  String get chartStyleHeikinAshi => 'Heikin Ashi';

  @override
  String get chartStyleLine => 'Γραμμή';

  @override
  String get chartStyleArea => 'Περιοχή';

  @override
  String get chartStyleBaseline => 'Γραμμή βάσης';

  @override
  String get chartToolGroupLines => 'Γραμμές';

  @override
  String get chartToolGroupShapes => 'Σχήματα';

  @override
  String get chartToolGroupPositions => 'Θέσεις';

  @override
  String get chartToolGroupMeasure => 'Μέτρηση';

  @override
  String get chartToolGroupNotes => 'Σημειώσεις';

  @override
  String chartHintTapToPlace(String tool) {
    return 'Πάτησε στο γράφημα για τοποθέτηση: $tool';
  }

  @override
  String chartHintDragToPlace(String tool) {
    return 'Σύρε στο γράφημα για σχεδίαση: $tool';
  }

  @override
  String get chartHintAdjust =>
      'Σύρε μια λαβή για προσαρμογή ή σύρε τη γραμμή για μετακίνηση.';

  @override
  String get chartHintPickTool =>
      'Διάλεξε ένα εργαλείο ή πάτησε ένα σχέδιο για επεξεργασία.';

  @override
  String get chartMoveOrderTitle => 'Μετακίνηση εντολής';

  @override
  String get chartMoveOrderCta => 'Μετακίνηση εντολής';

  @override
  String chartOrderMoved(String price) {
    return 'Η εντολή μετακινήθηκε στα $price';
  }

  @override
  String get chartOrderMoveFailed =>
      'Η εντολή δεν μετακινήθηκε. Είναι ακόμα εκεί που ήταν.';

  @override
  String get chartUndo => 'Αναίρεση';

  @override
  String get chartRedo => 'Επανάληψη';

  @override
  String get chartDelete => 'Διαγραφή σχεδίου';

  @override
  String get chartMagnet => 'Κούμπωμα στις τιμές των κεριών';

  @override
  String get chartNoteHint => 'Πρόσθεσε μια σημείωση σε αυτό το γράφημα';

  @override
  String get chartEditNote => 'Επεξεργασία σημείωσης';

  @override
  String get chartNeutralColor => 'Ουδέτερο χρώμα';

  @override
  String get chartUpColor => 'Πράσινο';

  @override
  String get chartDownColor => 'Κόκκινο';

  @override
  String get chartHighlightColor => 'Κεχριμπαρί';

  @override
  String get chartVolume => 'Όγκος';

  @override
  String get chartLogScale => 'Λογαριθμική κλίμακα';

  @override
  String get chartVwapWindow => 'VWAP στα εμφανιζόμενα κεριά';

  @override
  String get chartIndicators => 'Δείκτες';

  @override
  String get chartInterval => 'Διάστημα';

  @override
  String get chartIntervalMinute => '1 λεπτό';

  @override
  String get chartIntervalMinuteHint => 'Ζωντανές κινήσεις';

  @override
  String get chartIntervalFiveMinutes => '5 λεπτά';

  @override
  String get chartIntervalFiveMinutesHint => 'Οι κινήσεις της ημέρας';

  @override
  String get chartIntervalFifteenMinutes => '15 λεπτά';

  @override
  String get chartIntervalFifteenMinutesHint => 'Η τελευταία μέρα';

  @override
  String get chartIntervalHour => '1 ώρα';

  @override
  String get chartIntervalHourHint => 'Οι τελευταίες μέρες';

  @override
  String get chartIntervalFourHours => '4 ώρες';

  @override
  String get chartIntervalFourHoursHint => 'Οι τελευταίες εβδομάδες';

  @override
  String get chartIntervalDay => '1 ημέρα';

  @override
  String get chartIntervalDayHint => 'Οι τελευταίοι μήνες';

  @override
  String get chartIntervalWeek => '1 εβδομάδα';

  @override
  String get chartIntervalWeekHint => 'Σε βάθος χρόνου';

  @override
  String get chartSelectTool => 'Επιλογή και επεξεργασία σχεδίων';

  @override
  String get chartStopDrawing => 'Τέλος σχεδίασης';

  @override
  String get chartRemoveAllTitle => 'Αφαίρεση όλων των σχεδίων';

  @override
  String get chartRemoveAllBody =>
      'Αφαιρείται κάθε σχέδιο από αυτό το γράφημα. Η Αναίρεση τα επαναφέρει όσο το γράφημα μένει ανοιχτό.';

  @override
  String get chartRemoveAllCta => 'Αφαίρεση όλων';

  @override
  String get portfolioPerformanceUnavailable => 'Η απόδοση δεν είναι διαθέσιμη';

  @override
  String get portfolioStatRealized => 'Πραγματοποιημένα κέρδη';

  @override
  String get portfolioStatAmountPredicted => 'Ποσό σε προβλέψεις';

  @override
  String get portfolioStatCount => 'Προβλέψεις';

  @override
  String portfolioPredictionEntry(String shares, String price) {
    return '$shares μερίδια στα $price';
  }

  @override
  String get ledgerBetReviewTitle => 'Έλεγχος πρόβλεψης';

  @override
  String get ledgerBetMaxSpend => 'Μέγιστη δαπάνη';

  @override
  String get ledgerBetMinShares => 'Ελάχιστα μερίδια πριν τις χρεώσεις';

  @override
  String get ledgerBetWorstPrice => 'Μέγιστη τιμή';

  @override
  String get ledgerBetVerifyCash =>
      'Σύνδεσε το Ledger για να επαληθεύσεις το υπόλοιπο Προβλέψεων και τις ανοιχτές εντολές.';

  @override
  String get ledgerBetCashUnavailable =>
      'Δεν ήταν δυνατή η επαλήθευση του υπολοίπου Προβλέψεων και των ανοιχτών εντολών σου. Δοκίμασε ξανά.';

  @override
  String get ledgerBetInsufficientCash =>
      'Αυτή η πρόβλεψη ξεπερνά τα διαθέσιμα μετρητά σου. Κάνε πρώτα κατάθεση ή διάθεσε τα κεφάλαια που έφτασαν.';

  @override
  String get ledgerBetPending =>
      'Μια προηγούμενη πρόβλεψη επιβεβαιώνεται ακόμα. Έλεγξε την κατάστασή της πριν κάνεις άλλη.';

  @override
  String get ledgerBetSubmitted => 'Η πρόβλεψη υποβλήθηκε';

  @override
  String get ledgerBetDetailsChanged =>
      'Τα στοιχεία της αγοράς ή του λογαριασμού άλλαξαν. Έλεγξε ξανά την πρόβλεψη.';

  @override
  String get ledgerBetUnavailable =>
      'Αυτός ο λογαριασμός Ledger δεν μπορεί ακόμα να κάνει προβλέψεις.';

  @override
  String get ledgerBetCheckStatus => 'Έλεγχος κατάστασης πρόβλεψης';

  @override
  String get chartPriceDelayed => 'Τιμή με καθυστέρηση';

  @override
  String get chartMaxLeverage => 'Μέγιστη μόχλευση';

  @override
  String get chartInstrument => 'Μέσο';

  @override
  String get chartYourInvestment => 'Η επένδυσή σου';

  @override
  String get chartBoughtAt => 'Αγορά στα';

  @override
  String get chartSoldAt => 'Πώληση στα';

  @override
  String get chartManage => 'Διαχείριση';

  @override
  String get chartPositionSize => 'Μέγεθος θέσης';

  @override
  String get chartLeverage => 'Μόχλευση';

  @override
  String get chartLiquidationPrice => 'Τιμή ρευστοποίησης';

  @override
  String get chartYouHold => 'Κατέχεις';

  @override
  String polyPosIfReaches(String side) {
    return 'Αν το $side φτάσει';
  }

  @override
  String get polyPosWorthNow => 'Αξία τώρα';

  @override
  String get polyPosWorthThen => 'Αξία τότε';

  @override
  String get polyPosNow => 'Τώρα';

  @override
  String polyPosIfWins(String side) {
    return 'Αν κερδίσει το $side';
  }

  @override
  String polyPosSetSellAt(String percent) {
    return 'Όρισε πώληση στο $percent%';
  }

  @override
  String polyPosSinceBoughtAt(String price) {
    return 'από την αγορά στα $price';
  }

  @override
  String get polyPosDragHint => 'Σύρε τη βελόνα για να δεις πόσο θα άξιζε';

  @override
  String polyPosChangeSince(String percent, String price) {
    return '$percent από τα $price';
  }

  @override
  String polyPosYourAvg(String price) {
    return 'Μ.Ο. σου $price';
  }

  @override
  String get chartNoData => 'Δεν υπάρχουν δεδομένα γραφήματος';

  @override
  String get ledgerBetPrepared =>
      'Η δαπάνη ενεργοποιήθηκε. Έλεγξε την πρόβλεψή σου για να συνεχίσεις.';

  @override
  String get moveAddPredictions => 'Προσθήκη στις Προβλέψεις';

  @override
  String get moveAddInvesting => 'Προσθήκη στις Επενδύσεις';

  @override
  String get moveWithdrawPredictions => 'Ανάληψη από Προβλέψεις';

  @override
  String get moveWithdrawInvesting => 'Ανάληψη από Επενδύσεις';

  @override
  String get moveBuyBitcoin => 'Αγορά bitcoin';

  @override
  String get dollarDeposit => 'Κατάθεση σε Δολάρια';

  @override
  String get dollarWithdrawal => 'Ανάληψη δολαρίων';

  @override
  String get moveSellBitcoin => 'Πώληση bitcoin';

  @override
  String get moveTransfer => 'Μετακίνηση χρημάτων';

  @override
  String get moveVerb => 'Μετακίνηση';

  @override
  String get moveToBitcoin => 'Μετακίνηση στο Bitcoin';

  @override
  String get moveAdd => 'Προσθήκη';

  @override
  String get moveWithdraw => 'Ανάληψη';

  @override
  String get moveBuy => 'Αγορά';

  @override
  String get moveSell => 'Πώληση';

  @override
  String get moveFailure =>
      'Η μετακίνηση δεν ολοκληρώθηκε. Έλεγξε την κατάστασή της πριν δοκιμάσεις ξανά.';

  @override
  String get moveInvestingBalance => 'Το υπόλοιπο Επενδύσεών σου';

  @override
  String moveAmountArrived(String amount) {
    return '$amount έφτασαν στον λογαριασμό εξόδων σου';
  }

  @override
  String moveAmountSentWallet(String amount, String name) {
    return '$amount στάλθηκαν στο $name. Αναμονή επιβεβαίωσης.';
  }

  @override
  String recoveryCandidateBalance(String amount, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count συναλλαγές',
      one: '1 συναλλαγή',
    );
    return '$amount · $_temp0';
  }

  @override
  String get ledgerBetEnableSpending => 'Να επιτρέπεται δαπάνη για προβλέψεις';

  @override
  String get ledgerSummaryContracts => 'Επιτρεπόμενα συμβόλαια';

  @override
  String get ledgerPmEnableShareTrading => 'Να επιτρέπεται πώληση και είσπραξη';

  @override
  String get feeBitcoinNetwork => 'Δίκτυο Bitcoin';

  @override
  String get feeLightningNetwork => 'Πληρωμή Lightning';

  @override
  String get feePredictions => 'Συναλλαγές προβλέψεων';

  @override
  String get feeConversion => 'Μετατροπή νομίσματος';

  @override
  String get feeApp => 'Χρέωση εφαρμογής';

  @override
  String get feeNoHistory => 'Καμία χρέωση σε αυτή την περίοδο';

  @override
  String get feeTotalPaid => 'Συνολικές χρεώσεις';

  @override
  String feeShareOfTotal(String share) {
    return '$share% του συνόλου';
  }

  @override
  String feeTransactionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count συναλλαγές',
      one: '1 συναλλαγή',
    );
    return '$_temp0';
  }

  @override
  String chartLastMinutes(int count) {
    return 'Τελευταία $count λεπτά';
  }

  @override
  String get investingMinimumOrderUnknown =>
      'Κάτω από το ελάχιστο μέγεθος εντολής.';

  @override
  String investingMinimumOrder(String amount) {
    return 'Το ελάχιστο είναι $amount.';
  }

  @override
  String investingMinimumScaleOrder(String amount) {
    return 'Κάθε εντολή πρέπει να είναι τουλάχιστον $amount.';
  }

  @override
  String investingFundingFromBalance(String amount) {
    return '$amount θα αφαιρεθούν από το υπόλοιπο Επενδύσεών σου.';
  }

  @override
  String get investingThinMarket =>
      'Αυτή η αγορά έχει χαμηλή ρευστότητα αυτή τη στιγμή. Μπορεί να πάρεις χειρότερη τιμή από αυτή που εμφανίζεται.';

  @override
  String get investingFeeApprovalFailed =>
      'Η έγκριση χρέωσης δεν ολοκληρώθηκε. Δοκίμασε ξανά.';

  @override
  String get investingFeeSettingsUnavailable =>
      'Δεν ήταν δυνατή η επαλήθευση των ρυθμίσεων χρεώσεων των Επενδύσεων. Δοκίμασε ξανά.';

  @override
  String get investingViewOrders => 'Προβολή εντολών';

  @override
  String get investingViewPositions => 'Προβολή θέσεων';

  @override
  String get investingBought => 'Αγοράστηκε';

  @override
  String get investingSold => 'Πουλήθηκε';

  @override
  String get investingBalanceUpdating =>
      'Το υπόλοιπό σου θα ενημερωθεί σε λίγο.';

  @override
  String get investingNoFillConfirmed => 'Δεν επιβεβαιώθηκε εκτέλεση';

  @override
  String get investingPartiallyClosed => 'Έκλεισε μερικώς';

  @override
  String get investingPositionClosed => 'Η θέση έκλεισε';

  @override
  String get investingAmountClosed => 'Ποσό που έκλεισε';

  @override
  String get investingExitPrice => 'Τιμή εξόδου';

  @override
  String get investingProfitBeforeCosts =>
      'Κέρδος / ζημιά (πριν τις χρεώσεις και το funding)';

  @override
  String get investingStillOpen => 'Ακόμα ανοιχτό';

  @override
  String get investingOrderAccepted => 'Η εντολή καταχωρήθηκε';

  @override
  String get investingCloseOrderAccepted => 'Η εντολή κλεισίματος καταχωρήθηκε';

  @override
  String get investingOrderPendingFill =>
      'Η εντολή σου έγινε δεκτή. Μπορεί να εκτελεστεί σταδιακά. Μπορείς να την ελέγξεις ή να την ακυρώσεις στις Επενδύσεις.';

  @override
  String get investingCurrentPrice => 'Τρέχουσα τιμή';

  @override
  String get investingInsufficientBalance =>
      'Το υπόλοιπο δεν αρκεί για αυτή τη συναλλαγή.';

  @override
  String get investingTradeRejected =>
      'Το ανταλλακτήριο απέρριψε αυτό το αίτημα. Έλεγξε τις εντολές σου πριν δοκιμάσεις ξανά.';

  @override
  String get investingSubmissionUnknown =>
      'Το ανταλλακτήριο δεν έχει επιβεβαιώσει το αποτέλεσμα. Έλεγξε τις εντολές και το υπόλοιπό σου πριν δοκιμάσεις ξανά.';

  @override
  String get betConfirmingWithVenue => 'Επιβεβαίωση με το Polymarket…';

  @override
  String get investingConfirmingWithExchange =>
      'Επιβεβαίωση με το ανταλλακτήριο…';

  @override
  String get investingOrderNotPlaced =>
      'Η εντολή δεν ολοκληρώθηκε. Δεν καταχωρίστηκε τίποτα.';

  @override
  String get investingApprovalExpired =>
      'Η έγκριση έληξε. Έλεγξε τη συναλλαγή και έγκρινέ τη ξανά.';

  @override
  String investingLeverageCapped(int max) {
    return 'Το Kute περιορίζει τη μόχλευση στο ${max}x στην περιοχή σου.';
  }

  @override
  String get investingMarginMode => 'Λειτουργία περιθωρίου';

  @override
  String get investingCrossMargin => 'Κοινό υπόλοιπο';

  @override
  String get investingIsolatedMargin => 'Ξεχωριστό υπόλοιπο';

  @override
  String get investingReturnOnInvestment => 'Απόδοση επένδυσης';

  @override
  String get investingCollateral => 'Εξασφάλιση';

  @override
  String get investingFundingPaid => 'Funding που πληρώθηκε';

  @override
  String get investingFundingReceived => 'Funding που ελήφθη';

  @override
  String get investingDepositsUnavailable =>
      'Οι καταθέσεις στις Επενδύσεις δεν είναι προσωρινά διαθέσιμες';

  @override
  String get investingWithdrawalsUnavailable =>
      'Οι αναλήψεις από τις Επενδύσεις δεν είναι προσωρινά διαθέσιμες';

  @override
  String get betReceiptCost => 'Κόστος';

  @override
  String get betReceiptPayout => 'Πληρωμή αν κερδίσεις';

  @override
  String get betReceiptUpdating => 'Τα τελικά ποσά ενημερώνονται.';

  @override
  String get betViewPrediction => 'Προβολή πρόβλεψης';

  @override
  String get betSaleProceeds => 'Έσοδα πριν τις χρεώσεις';

  @override
  String get betSaleReturn => 'Εκτιμώμενο κέρδος / ζημιά πριν τις χρεώσεις';

  @override
  String get betAddFundsToPredict => 'Πρόσθεσε κεφάλαια για πρόβλεψη';

  @override
  String get betMarketNotReady =>
      'Αυτή η αγορά δεν έχει ανοίξει ακόμα. Δοκίμασε ξανά σε λίγο.';

  @override
  String get betSaleNoBuyers =>
      'Κανείς δεν αγοράζει αυτό το αποτέλεσμα αυτή τη στιγμή. Μπορείς να περιμένεις ή να κρατήσεις τα μερίδιά σου.';

  @override
  String get betSaleTooThin =>
      'Δεν υπάρχουν αρκετοί αγοραστές σε αυτή την τιμή. Δοκίμασε μικρότερο ποσό ή περίμενε.';

  @override
  String get betSaleBalanceChanged =>
      'Τα διαθέσιμα μερίδιά σου άλλαξαν. Ανανέωσε τη θέση σου και έλεγξε ξανά.';

  @override
  String get betMarketEndedReview =>
      'Αυτή η αγορά έληξε. Ανανέωσε τη θέση σου για να δεις τις διαθέσιμες ενέργειες.';

  @override
  String get betApprovalRefresh =>
      'Δεν ήταν δυνατή η επαλήθευση της έγκρισής σου. Έλεγξε ξανά την ενέργεια.';

  @override
  String get betActionNotCompleted =>
      'Αυτή η ενέργεια δεν ολοκληρώθηκε. Έλεγξε το υπόλοιπο και τη δραστηριότητά σου πριν δοκιμάσεις ξανά.';

  @override
  String get investingPerps => 'Perps';

  @override
  String get investingCrypto => 'Crypto';

  @override
  String get investingSpot => 'Spot';

  @override
  String get investingStocks => 'Μετοχές';

  @override
  String get investingCommodities => 'Εμπορεύματα';

  @override
  String get investingIndices => 'Δείκτες';

  @override
  String get investingPrelaunch => 'Πριν την κυκλοφορία';

  @override
  String get investingHip3 => 'HIP-3';

  @override
  String get investingKindOwn => 'Spot';

  @override
  String get investingLowLiquidity => 'Χαμηλή ρευστότητα';

  @override
  String get investingStats => 'Στατιστικά';

  @override
  String investingAboutMarket(String name) {
    return 'Σχετικά με $name';
  }

  @override
  String get investingKindLeveraged => 'Perp';

  @override
  String investingSlipHoldingCost(String amount) {
    return 'Η διακράτηση κοστίζει περίπου $amount την ημέρα με το τρέχον επιτόκιο.';
  }

  @override
  String investingSlipHoldingPaid(String amount) {
    return 'Με το τρέχον επιτόκιο αυτή η θέση λαμβάνει περίπου $amount την ημέρα, και αυτό μπορεί να γίνει κόστος.';
  }

  @override
  String get investingCancelled => 'Η εντολή ακυρώθηκε';

  @override
  String get investingAllCancelled => 'Οι εντολές ακυρώθηκαν';

  @override
  String get investingRecurringStopped => 'Η εντολή σταμάτησε';

  @override
  String get investingCancelUnconfirmed =>
      'Η ακύρωση δεν έχει επιβεβαιωθεί. Έλεγξε τις ανοιχτές εντολές σου πριν δοκιμάσεις ξανά.';

  @override
  String get investingOrderType => 'Τύπος εντολής';

  @override
  String get investingReference => 'Αναφορά εντολής';

  @override
  String get investingCloseRemainderNote =>
      'Το υπόλοιπό σου θα ενημερωθεί σε λίγο. Έλεγξε τις ανοιχτές εντολές για τυχόν εντολή κλεισίματος που απομένει.';

  @override
  String get betSalePending => 'Η κατάσταση πώλησης εκκρεμεί';

  @override
  String get betSalePendingDetail =>
      'Δεν έχει επιβεβαιωθεί ακόμα εκτέλεση. Έλεγξε τις θέσεις και τις ανοιχτές εντολές σου πριν δοκιμάσεις ξανά.';

  @override
  String get betClaimUpdating =>
      'Η είσπραξη επιβεβαιώθηκε. Το ποσό που πιστώθηκε ενημερώνεται.';

  @override
  String get betClaimAdded => 'Προστέθηκε στο υπόλοιπο Προβλέψεών σου.';

  @override
  String get investingCancellationIncomplete =>
      'Κάποιες εντολές δεν αναγνωρίστηκαν. Δεν ακυρώθηκε τίποτα. Ανανέωσε τις εντολές σου και δοκίμασε ξανά.';

  @override
  String get investingOrderCount => 'Εντολές';

  @override
  String get investingCancellationDetails =>
      'Όσα ποσά έχουν ήδη εκτελεστεί μένουν στον λογαριασμό σου.';

  @override
  String get betPreviousOrderChecked =>
      'Η προηγούμενη εντολή ελέγχθηκε. Έλεγξε τις εντολές και το υπόλοιπό σου πριν συνεχίσεις.';

  @override
  String get walletPortfolioAction => 'Χαρτοφυλάκιο';

  @override
  String get seeFullPortfolioAndActivity =>
      'Όλο το χαρτοφυλάκιο και η δραστηριότητα';

  @override
  String get walletActionsWalletChanged =>
      'Το πορτοφόλι άλλαξε. Άνοιξε ξανά το μενού ενεργειών για να συνεχίσεις.';

  @override
  String get ledgerBuilderReviewEach =>
      'Έλεγξε κάθε πρόβλεψη στο Ledger σου. Μια ρύθμιση ή μια αβέβαιη υποβολή θέτει το χαρτοφυλάκιο σε παύση.';

  @override
  String get ledgerBuilderCashUnknown =>
      'Σύνδεσε το Ledger σου για να επαληθεύσεις τα διαθέσιμα κεφάλαια.';

  @override
  String get builderRunPaused =>
      'Το χαρτοφυλάκιο τέθηκε σε παύση. Έλεγξε την κατάσταση παραπάνω πριν συνεχίσεις.';

  @override
  String get builderRunReviewRemaining => 'Έλεγχος των υπόλοιπων προβλέψεων';

  @override
  String get builderRunSummary => 'Υποβολές χαρτοφυλακίου';

  @override
  String get builderOrderStatusPending =>
      'Η κατάσταση της εντολής εκκρεμεί. Έλεγξέ την πριν συνεχίσεις.';

  @override
  String get investingTwapPending =>
      'Η προηγούμενη χρονική εντολή σου μπορεί να εκτελείται ήδη. Οι νέες χρονικές εντολές μπλοκάρονται μέχρι να γίνει γνωστή η κατάστασή της. Έλεγξε τον λογαριασμό σου στο Hyperliquid πριν συνεχίσεις.';

  @override
  String get investingTwapPreviouslyAccepted =>
      'Η προηγούμενη χρονική εντολή έγινε δεκτή. Δεν στάλθηκε νέα εντολή. Έλεγξε τον λογαριασμό σου πριν καταχωρίσεις άλλη.';

  @override
  String get investingTwapPreviouslyRejected =>
      'Η προηγούμενη χρονική εντολή δεν έγινε δεκτή. Δεν στάλθηκε νέα εντολή. Έλεγξε την εντολή πριν δοκιμάσεις ξανά.';

  @override
  String get investingTwapPreviouslyExpired =>
      'Το χρονικό παράθυρο της προηγούμενης χρονικής εντολής έληξε και το αποτέλεσμά της δεν επιβεβαιώθηκε ποτέ. Δεν στάλθηκε νέα εντολή. Έλεγξε τον λογαριασμό σου στο Hyperliquid για εκτελέσεις πριν καταχωρίσεις άλλη.';

  @override
  String get investingTotal => 'Σύνολο Επενδύσεων';

  @override
  String get predictionsTotal => 'Σύνολο Προβλέψεων';

  @override
  String investingInOpenOrders(String amount) {
    return '$amount σε ανοιχτές εντολές';
  }

  @override
  String get portfolioTabOpen => 'Ανοιχτές';

  @override
  String get portfolioTabOrders => 'Εντολές';

  @override
  String get portfolioTabStatistics => 'Στατιστικά';

  @override
  String get portfolioBalanceDollars => 'Δολάρια';

  @override
  String get portfolioRebalance => 'Εξισορρόπηση';

  @override
  String get portfolioRebalanceMoving => 'Μεταφέρεται σε USDB…';

  @override
  String get portfolioRebalanceMovingMinutes =>
      'Μεταφέρεται σε USDB… διαρκεί λίγα λεπτά';

  @override
  String get portfolioRebalanceHeldOrders => 'Δεσμευμένο από ανοιχτές εντολές';

  @override
  String get portfolioRebalanceHeldMargin =>
      'Διατηρείται ως περιθώριο για ανοιχτές θέσεις';

  @override
  String get portfolioRebalanceBelowMinimum =>
      'Κάτω από το ελάχιστο για μεταφορά';

  @override
  String get portfolioRebalanceNotNow =>
      'Δεν μεταφέρθηκε τώρα. Πατήστε Εξισορρόπηση για να δοκιμάσετε ξανά.';

  @override
  String get sendMoreThanAvailable =>
      'Αυτό είναι περισσότερο από όσα έχεις διαθέσιμα.';

  @override
  String get receiveRequestAmount => 'Ποσό αιτήματος';

  @override
  String get sendRecentRecipients => 'Πρόσφατοι';

  @override
  String get sendClipboardAddressFound =>
      'Βρέθηκε διεύθυνση στο πρόχειρο. Να χρησιμοποιηθεί;';

  @override
  String get useIt => 'Χρήση';

  @override
  String get sendFailedTitle => 'Η πληρωμή δεν στάλθηκε';

  @override
  String get scannerCameraAccessOff =>
      'Η πρόσβαση στην κάμερα είναι απενεργοποιημένη. Άνοιξε τις Ρυθμίσεις για να την επιτρέψεις.';

  @override
  String get openSettings => 'Άνοιγμα Ρυθμίσεων';

  @override
  String get sendChooseAccountFirst =>
      'Διάλεξε έναν διαθέσιμο λογαριασμό πριν την αποστολή.';

  @override
  String get sendWaitForFee =>
      'Περίμενε τη χρέωση δικτύου και μετά έλεγξε την πληρωμή.';

  @override
  String get sendFeeEstimateFailed =>
      'Δεν ήταν δυνατή η εκτίμηση της χρέωσης δικτύου.';

  @override
  String get lightningInvoiceMemo => 'Πληρωμή σε χρήστη του Kute';

  @override
  String get sendEstimatedNetworkFee => 'Εκτιμώμενη χρέωση δικτύου';

  @override
  String get searchInvestmentsHint => 'Αναζήτηση επενδύσεων';

  @override
  String get searchPredictionsHint => 'Αναζήτηση προβλέψεων';

  @override
  String get assetDollars => 'Δολάρια';

  @override
  String get moveSourceDollarsSubtitle => 'Πλήρωσε με το υπόλοιπο σε Δολάρια';

  @override
  String hwSignKeepDeviceNearby(String device) {
    return 'Κράτα το $device κοντά και ξεκλείδωτο.';
  }

  @override
  String get hwSignUnlockJadeTitle => 'Ξεκλείδωσε το Jade σου';

  @override
  String get hwSignUnlockJadeBody => 'Βάλε το PIN σου στη συσκευή.';

  @override
  String get hwSignReadyTitle => 'Έτοιμο για αποστολή';

  @override
  String get hwSignReadyBody =>
      'Η συσκευή σου την υπέγραψε. Τίποτα δεν φεύγει από το πορτοφόλι σου μέχρι να τη στείλεις.';

  @override
  String get hwSignSendingTitle => 'Αποστολή της πληρωμής σου';

  @override
  String get hwSignSendingBody =>
      'Αυτό παίρνει λίγα δευτερόλεπτα. Κράτα την εφαρμογή ανοιχτή.';

  @override
  String get usdSendTitle => 'Αποστολή δολαρίων';

  @override
  String get usdSendPickCoin =>
      'Διάλεξε τι θα λάβει ο παραλήπτης. Τα δολάριά σου μετατρέπονται κατά την αποστολή.';

  @override
  String get usdSendAddressHint => 'Επικόλλησε τη διεύθυνση του παραλήπτη';

  @override
  String usdSendAddressWrongNetwork(String network) {
    return 'Αυτή δεν είναι διεύθυνση $network.';
  }

  @override
  String get usdSendRoutesUnavailable =>
      'Οι προορισμοί φορτώνουν ακόμα. Δοκίμασε ξανά σε λίγο.';

  @override
  String get usdSendDestinationsUnavailable =>
      'Δεν υπάρχουν διαθέσιμοι προορισμοί αυτή τη στιγμή. Έλεγξε τη σύνδεσή σου και δοκίμασε ξανά.';

  @override
  String usdSendMinimum(String amount) {
    return 'Το ελάχιστο που μπορείς να στείλεις είναι $amount.';
  }

  @override
  String get usdSendNotEnough => 'Δεν έχεις τόσα δολάρια.';

  @override
  String get usdSendFailed =>
      'Η αποστολή απέτυχε. Τα δολάριά σου δεν μετακινήθηκαν.';

  @override
  String get receiveOneOffTag => 'μία πληρωμή';

  @override
  String receiveOneOffExpiresIn(String time) {
    return 'Λήγει σε $time';
  }

  @override
  String get receiveOneOffLateDepositRepriced =>
      'Οι καθυστερημένες καταθέσεις μπορεί να πάρουν άλλη τιμή.';

  @override
  String get quotedReceiveWrongCoinWarning =>
      'Λάθος νόμισμα ή δίκτυο; Τα χρήματά σου μπορεί να χαθούν.';

  @override
  String get receiveOneOffNewAddress => 'Νέα διεύθυνση';

  @override
  String get usdFlowStepCoin => 'Διάλεξε νόμισμα';

  @override
  String get usdSendAmountSubtitle => 'Πόσα δολάρια στέλνεις;';

  @override
  String get usdReceiveTitle => 'Λήψη δολαρίων';

  @override
  String get usdReceivePickCoin =>
      'Διάλεξε τι σου στέλνουν. Καταλήγει στα δολάριά σου.';

  @override
  String get usdReceiveRoutesUnavailable =>
      'Τα νομίσματα φορτώνουν ακόμα. Δοκίμασε ξανά σε λίγο.';

  @override
  String get usdReceiveCoinsUnavailable =>
      'Δεν υπάρχουν διαθέσιμα νομίσματα αυτή τη στιγμή. Έλεγξε τη σύνδεσή σου και δοκίμασε ξανά.';

  @override
  String get usdReceiveShareStep => 'Κοινοποίησέ το';

  @override
  String usdReceiveShareSubtitle(String asset, String network) {
    return 'Στείλε μόνο $asset στο $network σε αυτή τη διεύθυνση.';
  }

  @override
  String get usdReceiveCreating => 'Ρύθμιση της διεύθυνσής σου.';

  @override
  String get receiveAlsoAccepts => 'Δέχεται επίσης';

  @override
  String receiveAlsoAcceptsMore(int count) {
    return '+$count';
  }

  @override
  String get receiveCoinsLoading =>
      'Τα νομίσματα φορτώνουν ακόμα. Δοκίμασε ξανά σε λίγο.';

  @override
  String get receiveAlsoAcceptsSubtitle =>
      'Διάλεξε τι σου στέλνουν. Φτάνει ως bitcoin.';

  @override
  String get receivePickNetwork => 'Ποιο δίκτυο;';

  @override
  String get betAdvancedSale => 'Προχωρημένη πώληση';

  @override
  String get betSaleStatusChecked => 'Η κατάσταση πώλησης ελέγχθηκε';

  @override
  String get betSaleStatusCheckedDetail =>
      'Έλεγξε τις θέσεις και τις ανοιχτές εντολές σου για να δεις πού κατέληξε η πώληση.';

  @override
  String get betSoldConfirming => 'Πουλήθηκε · επιβεβαιώνεται';

  @override
  String get betSaleNotMatched =>
      'Δεν έμειναν αγοραστές στην τιμή σου, οπότε δεν πουλήθηκε τίποτα. Τα μερίδιά σου είναι ασφαλή.';

  @override
  String get betSaleFailedOnChain =>
      'Η πώληση αντιστοιχίστηκε αλλά δεν ολοκληρώθηκε στο δίκτυο. Τα μερίδιά σου είναι ακόμα δικά σου.';

  @override
  String betLimitSellPartial(
      String sold, String total, String price, String remaining) {
    return 'Πουλήθηκαν $sold από $total μερίδια στα $price. $remaining μερίδια πωλούνται ακόμα στην τιμή σου.';
  }

  @override
  String get betSaleSettlingNote =>
      'Διακανονίζεται στο δίκτυο. Το υπόλοιπό σου θα ενημερωθεί σε λίγο.';

  @override
  String get betPlacingPrediction => 'Καταχώριση πρόβλεψης…';

  @override
  String get betMatchedConfirming => 'Αντιστοιχίστηκε · επιβεβαιώνεται';

  @override
  String get betSettingUpWallet => 'Ρύθμιση του πορτοφολιού προβλέψεων…';

  @override
  String get betSetupSlow =>
      'Ο λογαριασμός Προβλέψεων ρυθμίζεται ακόμα. Μπορεί να πάρει ένα λεπτό. Δοκίμασε ξανά σε λίγο.';

  @override
  String get betSetupFailed =>
      'Η ρύθμιση του λογαριασμού Προβλέψεων δεν ολοκληρώθηκε. Τα χρήματά σου είναι ασφαλή. Δοκίμασε ξανά.';

  @override
  String get betVenueBalanceRefused =>
      'Δεν υπάρχει αρκετό υπόλοιπο ή έγκριση για αυτή την αγορά. Τα χρήματά σου είναι ασφαλή. Δοκίμασε μικρότερο ποσό.';

  @override
  String get betVenueSettling =>
      'Το Polymarket διακανονίζει ακόμη μια προηγούμενη συναλλαγή στο υπόλοιπό σου. Τα χρήματά σου είναι ασφαλή. Δοκίμασε ξανά σε λίγο.';

  @override
  String get betDepositStillConverting =>
      'Η κατάθεσή σου ετοιμάζεται ακόμα για χρήση. Δοκίμασε ξανά σε λίγο.';

  @override
  String get betPreviousStillPlacing =>
      'Η τελευταία σου πρόβλεψη τοποθετείται ακόμα. Έλεγξε την κατάστασή της σε λίγο.';

  @override
  String get betApprovingSpend => 'Έγκριση…';

  @override
  String betBuyPartialMarket(String bought, String total, String price) {
    return 'Αγοράστηκαν $bought από $total μερίδια στα $price. Δεν υπήρχαν άλλοι πωλητές στην τιμή σου, οπότε το υπόλοιπο δεν αγοράστηκε.';
  }

  @override
  String betSellPartialMarket(String sold, String total, String price) {
    return 'Πουλήθηκαν $sold από $total μερίδια στα $price. Δεν υπήρχαν άλλοι αγοραστές στην τιμή σου, οπότε το υπόλοιπο δεν πουλήθηκε.';
  }

  @override
  String betBuyPartialLimit(String bought, String total, String price) {
    return 'Αγοράστηκαν $bought από $total μερίδια στα $price. Το υπόλοιπο περιμένει στην τιμή σου στις Ανοιχτές εντολές.';
  }

  @override
  String get betBuyNotMatched =>
      'Δεν έμειναν πωλητές στην τιμή σου, οπότε δεν αγοράστηκε τίποτα. Τα χρήματά σου δεν ξοδεύτηκαν.';

  @override
  String get betBuyFailedOnChain =>
      'Η πρόβλεψη αντιστοιχίστηκε αλλά δεν ολοκληρώθηκε στο δίκτυο. Τα χρήματά σου δεν ξοδεύτηκαν.';

  @override
  String get sendAlsoSendsTo => 'Στέλνει επίσης σε';

  @override
  String get ledgerSellOrderType => 'Τύπος εντολής';

  @override
  String get ledgerSellAdvancedFixedNote =>
      'Αυτοί οι όροι είναι σταθεροί. Το Ledger σου ελέγχει και υπογράφει ακριβώς αυτή την εντολή.';

  @override
  String get betSharesToSell => 'Μερίδια προς πώληση';

  @override
  String get betPricePerShare => 'Τιμή ανά μερίδιο';

  @override
  String get betOrderDuration => 'Διάρκεια';

  @override
  String get betUntilCanceled => 'Μέχρι ακύρωσης';

  @override
  String get advancedFillsNow => 'Εκτελείται τώρα';

  @override
  String get advancedRests => 'Περιμένει στο βιβλίο';

  @override
  String get betLimitOrderFilled => 'Η εντολή ορίου εκτελέστηκε';

  @override
  String betLimitBoughtShares(String shares, String outcome, String price) {
    return 'Αγοράστηκαν $shares μερίδια $outcome στα $price';
  }

  @override
  String betLimitPriceSteps(String step) {
    return 'Επιλέξτε τιμή σε βήματα των $step.';
  }

  @override
  String betLimitPriceRange(String low, String high) {
    return 'Επιλέξτε τιμή από $low έως $high.';
  }

  @override
  String betLimitMinimumShares(String count) {
    return 'Η μικρότερη εντολή εδώ είναι $count μερίδια.';
  }

  @override
  String betSharesInOpenOrders(String count) {
    return '$count μερίδια σε ανοιχτές εντολές';
  }

  @override
  String betSellFreeShares(String count) {
    return 'Μόνο $count μερίδια είναι ελεύθερα για πώληση. Τα υπόλοιπα είναι στις ανοιχτές εντολές σας.';
  }

  @override
  String get ordersCancelAllTitle => 'Ακύρωση όλων των εντολών;';

  @override
  String ordersCancelAllBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Αυτό αφαιρεί $count ανοιχτές εντολές:',
      one: 'Αυτό αφαιρεί 1 ανοιχτή εντολή:',
    );
    return '$_temp0';
  }

  @override
  String get ordersKeep => 'Διατήρηση εντολών';

  @override
  String get betOrderTypeRow => 'Τύπος εντολής';

  @override
  String get betReservedRow => 'Δεσμευμένα';

  @override
  String get betProceedsToPredictions => 'Στις Προβλέψεις';

  @override
  String get betYourPosition => 'Η θέση σου';

  @override
  String get betAdvancedSaleSellingAll => 'Πουλάς όλη τη θέση σου';

  @override
  String get moveWithdrawDestinationHint =>
      'Διάλεξε τι καταλήγει στον λογαριασμό εξόδων σου.';

  @override
  String get moveDestDollarsSubtitle => 'Στο υπόλοιπό σου σε Δολάρια';

  @override
  String get moveConversionOngoing => 'Μετατροπή σε εξέλιξη';

  @override
  String get quotedReceiveExpired =>
      'Αυτή η διεύθυνση έχει λήξει. Μην στείλεις άλλη πληρωμή. Έλεγξε τη Δραστηριότητα αν έχεις ήδη πληρώσει.';

  @override
  String quotedReceiveExpectedOutput(String amount) {
    return 'Αναμένεται να λάβεις $amount';
  }

  @override
  String get quotedReceiveWalletChanged =>
      'Ο λογαριασμός σου άλλαξε. Κλείσε αυτό και ξεκίνα από την αρχή.';

  @override
  String get onetimeRefundAddressTitle => 'Διεύθυνση επιστροφής';

  @override
  String get optionalLabel => 'Προαιρετικό';

  @override
  String get quotedReceiveReturnsTo => 'Επιστρέφει σε';

  @override
  String activityReturnedTo(String address, String network) {
    return 'Επιστράφηκε σε $address στο $network';
  }

  @override
  String stepUpReasonWithdrawWithSourceFee(
      String amount, String fee, String total) {
    return 'Επιβεβαίωσε την ανάληψη $amount, με χρέωση δικτύου έως $fee. Μέγιστη χρέωση λογαριασμού: $total.';
  }

  @override
  String get errorCopyActivationFeeUnavailable =>
      'Δεν ήταν δυνατός ο έλεγχος της χρέωσης ενεργοποίησης δικτύου. Δοκίμασε ξανά.';

  @override
  String get errorCopyActivationFeeChanged =>
      'Η χρέωση ενεργοποίησης δικτύου άλλαξε. Έλεγξε ξανά αυτή την ανάληψη.';

  @override
  String get errorCopyActivationFeeBalanceRequired =>
      'Άφησε 1 USDC διαθέσιμο για τη χρέωση ενεργοποίησης δικτύου και δοκίμασε ξανά.';

  @override
  String get salProgressPreparing => 'Προετοιμασία της απάντησής σου…';

  @override
  String get salProgressReading => 'Διαβάζω την ερώτησή σου…';

  @override
  String get salProgressConnecting => 'Συνδέω τις λεπτομέρειες…';

  @override
  String get salProgressWriting => 'Το διατυπώνω…';

  @override
  String get salProgressChecking => 'Ελέγχω τις λεπτομέρειες…';

  @override
  String get receiveOwnRefundAddress =>
      'Χρησιμοποίησε μια δική σου διεύθυνση πορτοφολιού που δεν απαιτεί memo ή tag για επιστροφές χρημάτων.';

  @override
  String get standingDepositsRefund => 'Αίτημα επιστροφής χρημάτων';

  @override
  String get standingDepositsRefundRequested =>
      'Ζητήθηκε επιστροφή χρημάτων. Δεν έχει σταλεί ακόμα.';

  @override
  String get standingDepositsRefundNote =>
      'Επίστρεψε αυτή την κατάθεση σε μια διεύθυνση που ελέγχεις στο δίκτυο προέλευσης. Μπορεί να ισχύουν χρεώσεις δικτύου.';

  @override
  String get standingDepositsOperatorRefund =>
      'Αυτή η κατάθεση χρειάζεται υποστήριξη από τον πάροχο για να επιστραφεί.';

  @override
  String get standingDepositsUnknownRefund =>
      'Η κατάσταση επιστροφής χρημάτων ελέγχεται. Μην υποβάλεις άλλο αίτημα.';

  @override
  String get activityNeedsReturn => 'Χρειάζεται επιστροφή';

  @override
  String get activityReturnRequested => 'Ζητήθηκε επιστροφή';

  @override
  String get betOrderAcceptedPendingFill =>
      'Η εντολή έγινε δεκτή. Έλεγξε τις θέσεις και τις ανοιχτές εντολές σου για την εκτέλεση.';

  @override
  String get betAccountUnavailable =>
      'Δεν ήταν δυνατή η επαλήθευση του λογαριασμού Προβλέψεων. Ανανέωσε τις Προβλέψεις και δοκίμασε ξανά.';

  @override
  String get betConnectionUnavailable =>
      'Δεν ήταν δυνατή η σύνδεση με το Polymarket. Έλεγξε τη σύνδεσή σου και δοκίμασε ξανά.';

  @override
  String get betConnectionSlowNotSent =>
      'Η σύνδεσή σου είναι αργή και αυτή η εντολή δεν ολοκληρώθηκε.';

  @override
  String get betFeesUnavailable =>
      'Δεν ήταν δυνατή η επαλήθευση των χρεώσεων συναλλαγής. Ανανέωσε την εκτίμηση και δοκίμασε ξανά.';

  @override
  String get betMarketUnavailable =>
      'Αυτή η αγορά δεν είναι έτοιμη να δεχτεί αυτή την εντολή. Ανανέωσε την αγορά και δοκίμασε ξανά.';

  @override
  String get betOrderFormatRejected =>
      'Το Polymarket απέρριψε τη μορφή της εντολής. Δεν καταχωρήθηκε εντολή.';

  @override
  String get betBuyLiquidityUnavailable =>
      'Δεν υπάρχουν αρκετά διαθέσιμα μερίδια σε αυτή την τιμή. Δοκίμασε μικρότερο ποσό ή περίμενε.';

  @override
  String get betSideMismatchStopped =>
      'Η εντολή δεν ταίριαζε με την πλευρά που επιλέξατε, οπότε δεν τοποθετήθηκε τίποτα. Ελέγξτε την επιλογή σας και δοκιμάστε ξανά.';

  @override
  String betBuyFillsUpTo(String amount) {
    return 'Σε αυτή την τιμή μπορούν να εκτελεστούν τώρα έως $amount. Δεν αγοράστηκε τίποτα. Δοκιμάστε αυτό το ποσό ή λιγότερο.';
  }

  @override
  String betBuyPriceMoved(String price, String limit) {
    return 'Η τιμή κινήθηκε στο $price, πάνω από το όριό σας των $limit, οπότε δεν αγοράστηκε τίποτα. Δοκιμάστε ξανά στη νέα τιμή.';
  }

  @override
  String betSlipMaxAt(String price) {
    return 'Έως $price ανά μερίδιο';
  }

  @override
  String betRetryAtPrice(String price) {
    return 'Επανάληψη στο $price';
  }

  @override
  String betSellPriceMoved(String price, String limit) {
    return 'Η τιμή κινήθηκε στο $price, κάτω από το όριό σας των $limit, οπότε δεν πουλήθηκε τίποτα. Δοκιμάστε ξανά στη νέα τιμή.';
  }

  @override
  String get walletsInvestingAndPredictions => 'Επενδύσεις και Προβλέψεις';

  @override
  String get walletsEvmKey => 'Κλειδί Επενδύσεων & Προβλέψεων';

  @override
  String get walletsInvestingAccount => 'Λογαριασμός Επενδύσεων';

  @override
  String get walletsInvestingAccountNote =>
      'Τα κεφάλαια των Επενδύσεών σου στο Hyperliquid βρίσκονται σε αυτή τη διεύθυνση. Είναι η διεύθυνση του κλειδιού Επενδύσεων & Προβλέψεων. Μπορείς να τη μοιραστείς με ασφάλεια. Δεν δίνει πρόσβαση στα κεφάλαιά σου.';

  @override
  String get walletsPredictionsWallet => 'Πορτοφόλι Προβλέψεων';

  @override
  String get walletsPredictionsWalletNote =>
      'Τα κεφάλαια των Προβλέψεών σου βρίσκονται σε αυτό το έξυπνο πορτοφόλι στο Polymarket, που ελέγχεται από το κλειδί Επενδύσεων & Προβλέψεων. Μπορείς να το μοιραστείς με ασφάλεια. Δεν δίνει πρόσβαση στα κεφάλαιά σου.';

  @override
  String get walletsEvmNotSetUp => 'Δεν έχει ρυθμιστεί ακόμα';

  @override
  String get walletsEvmFormatStandard => 'Τυπική μορφή';

  @override
  String get walletsEvmFormatLegacy => 'Παλαιότερη μορφή';

  @override
  String get walletsPrivateKey => 'Ιδιωτικό κλειδί';

  @override
  String get walletsPrivateKeyWarning =>
      'Όποιος έχει αυτό το κλειδί ελέγχει τα κεφάλαια των Επενδύσεων και Προβλέψεών σου. Μην το μοιραστείς ποτέ.';

  @override
  String get walletsShowPrivateKey => 'Εμφάνιση κλειδιού';

  @override
  String get walletsPrivateKeyCopied =>
      'Το κλειδί αντιγράφηκε. Το πρόχειρο καθαρίζει σε 60 δευτερόλεπτα.';

  @override
  String get walletsPrivateKeyUnavailable =>
      'Δεν ήταν δυνατή η ανάγνωση του κλειδιού. Δοκίμασε ξανά.';

  @override
  String get settingsNotifications => 'Ειδοποιήσεις';

  @override
  String get settingsNotificationsOn => 'Ενεργές';

  @override
  String get settingsNotificationsOffTapToTurnOn =>
      'Ανενεργές · Πάτησε για ενεργοποίηση';

  @override
  String get settingsNotificationsOffOpenSystemSettings =>
      'Ανενεργές · Ενεργοποίησέ τες στις Ρυθμίσεις της συσκευής';

  @override
  String get settingsNotificationsSystemSettingsHint =>
      'Ενεργοποίησε τις ειδοποιήσεις για το Kute στις Ρυθμίσεις της συσκευής σου.';

  @override
  String get buyUnavailableTitle => 'Η αγορά δεν είναι διαθέσιμη';

  @override
  String get buyUnavailableBody =>
      'Δεν υπάρχουν διαθέσιμοι πάροχοι αγοράς αυτή τη στιγμή.';

  @override
  String get capabilityComingSoon => 'Έρχεται σύντομα.';

  @override
  String get capabilityRegionRestricted =>
      'Αυτή η λειτουργία περιορίζεται στην περιοχή όπου φαίνεται να βρίσκεται η σύνδεσή σου στο internet. Αν δεν είσαι εκεί, έλεγξε τις ρυθμίσεις VPN.';

  @override
  String get capabilityUpdateRequired =>
      'Ενημέρωσε το Kute στην τελευταία έκδοση για να χρησιμοποιήσεις αυτή τη λειτουργία.';

  @override
  String get capabilityDeviceRestricted =>
      'Αυτή η λειτουργία δεν είναι διαθέσιμη σε αυτή τη συσκευή.';

  @override
  String get capabilityAccountRestricted =>
      'Αυτή η λειτουργία δεν είναι ακόμα διαθέσιμη για τον λογαριασμό σου.';

  @override
  String get capabilityCountryUnknown =>
      'Δεν ήταν δυνατή η επαλήθευση της περιοχής σου με το Kute. Δοκίμασε ξανά.';

  @override
  String get capabilityPolicyUnavailable =>
      'Δεν ήταν δυνατός ο έλεγχος διαθεσιμότητας με το Kute. Δοκίμασε ξανά.';

  @override
  String get capabilityOfflineGrace =>
      'Το Kute δεν είναι διαθέσιμο αυτή τη στιγμή. Αυτό εξακολουθεί να είναι διαθέσιμο βάσει του τελευταίου ελέγχου σας.';

  @override
  String get capabilityUnavailable =>
      'Αυτή η λειτουργία δεν είναι διαθέσιμη αυτή τη στιγμή στο Kute.';

  @override
  String leverageCapExceeded(int maxLeverage) {
    return 'Μόχλευση πάνω από ${maxLeverage}x δεν είναι διαθέσιμη στην περιοχή σου.';
  }

  @override
  String providerRegionRestricted(String provider) {
    return 'Το $provider περιορίζεται στην περιοχή όπου φαίνεται να βρίσκεται η σύνδεσή σου στο internet. Αν δεν είσαι εκεί, έλεγξε τις ρυθμίσεις VPN.';
  }

  @override
  String providerAvailabilityUnknown(String provider) {
    return 'Δεν ήταν δυνατή η επαλήθευση διαθεσιμότητας με το $provider. Δοκίμασε ξανά.';
  }

  @override
  String get tradingNotAvailableInRegion =>
      'Οι συναλλαγές δεν είναι διαθέσιμες στην περιοχή σου.';

  @override
  String get gateNotAvailableFromConnection =>
      'Μη διαθέσιμο από αυτή τη σύνδεση';

  @override
  String get gatePredictionsUnavailable => 'Οι Προβλέψεις δεν είναι διαθέσιμες';

  @override
  String get gateInvestingUnavailable => 'Οι Επενδύσεις δεν είναι διαθέσιμες';

  @override
  String get capabilityRegionTitle => 'Μη διαθέσιμο στην περιοχή σου';

  @override
  String get capabilityNotAvailableNow => 'Μη διαθέσιμο αυτή τη στιγμή';

  @override
  String capabilityRegionTitleNamed(String regions) {
    return 'Μη διαθέσιμο: $regions';
  }

  @override
  String get capabilityRegionCheckVpn =>
      'Αν δεν είσαι εκεί, έλεγξε τις ρυθμίσεις VPN.';

  @override
  String get checkConnection => 'Έλεγχος σύνδεσης';

  @override
  String get gateUnavailableTitle => 'Μη διαθέσιμο';

  @override
  String get ledgerInvestingUnavailable =>
      'Οι Επενδύσεις με Ledger δεν είναι διαθέσιμες αυτή τη στιγμή.';

  @override
  String get ledgerPredictionsUnavailable =>
      'Οι Προβλέψεις με Ledger δεν είναι διαθέσιμες αυτή τη στιγμή.';

  @override
  String get salActionUnavailable => 'Αυτή η ενέργεια δεν είναι διαθέσιμη.';

  @override
  String get salPredictionMarketUnavailable =>
      'Αυτή η αγορά προβλέψεων δεν είναι διαθέσιμη.';

  @override
  String get salMarketUnavailable => 'Αυτή η αγορά δεν είναι διαθέσιμη.';

  @override
  String get salOpenFromOrder =>
      'Άνοιξε το Ρώτα τον Sal από την εντολή για να χρησιμοποιήσεις αυτή τη ρύθμιση.';

  @override
  String get salCouldNotOpenMarket =>
      'Δεν ήταν δυνατό το άνοιγμα αυτής της αγοράς. Δοκίμασε ξανά.';

  @override
  String get sendUnsupportedAddressFormat =>
      'Μη υποστηριζόμενη ή μη έγκυρη μορφή διεύθυνσης';

  @override
  String get errorCopyDepositTermsChanged =>
      'Οι όροι κατάθεσης άλλαξαν. Δοκίμασε ξανά.';

  @override
  String get errorCopyReusableDepositTermsChanged =>
      'Οι όροι της επαναχρησιμοποιούμενης κατάθεσης άλλαξαν. Χρησιμοποίησε διεύθυνση κατάθεσης μίας χρήσης.';

  @override
  String get errorCopyFeesUnavailable =>
      'Δεν ήταν δυνατή η φόρτωση των χρεώσεων. Δοκίμασε ξανά.';

  @override
  String get errorCopyWalletNameLength =>
      'Βάλε όνομα πορτοφολιού έως 60 χαρακτήρες.';

  @override
  String get errorCopyUnsupportedAddressType =>
      'Διάλεξε έναν υποστηριζόμενο τύπο διεύθυνσης Bitcoin.';

  @override
  String get errorCopyInvalidTwelveWords =>
      'Βάλε μια έγκυρη φράση ανάκτησης 12 λέξεων.';

  @override
  String get feeUiEstimatedFees => 'Εκτιμώμενες χρεώσεις';

  @override
  String get feeUiNetworkActivation => 'Ενεργοποίηση δικτύου';

  @override
  String get feeUiNetworkActivationUpTo => 'Ενεργοποίηση δικτύου (έως)';

  @override
  String get feeUiFeeSettingsUnavailable =>
      'Οι ρυθμίσεις χρεώσεων δεν είναι διαθέσιμες';

  @override
  String get fillExecutionPrice => 'Τιμή εκτέλεσης';

  @override
  String get fillDirection => 'Κατεύθυνση';

  @override
  String get fillId => 'ID εκτέλεσης';

  @override
  String get ledgerTotalWithdrawal => 'Συνολική ανάληψη';

  @override
  String get hlFillLiquidated => 'Η θέση ρευστοποιήθηκε';

  @override
  String get hlFillBoughtAsset => 'Αγορά στοιχείου';

  @override
  String get hlFillSoldAsset => 'Πώληση στοιχείου';

  @override
  String get hlFillOpened => 'Άνοιγμα θέσης';

  @override
  String get hlFillClosed => 'Κλείσιμο θέσης';

  @override
  String get hlFillReversed => 'Αντιστροφή θέσης';

  @override
  String get hlFillAdded => 'Προσθήκη στη θέση';

  @override
  String get hlFillReduced => 'Μείωση θέσης';

  @override
  String get hlFillTradeFilled => 'Η συναλλαγή εκτελέστηκε';

  @override
  String notificationsNewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count νέες ειδοποιήσεις',
      one: '1 νέα ειδοποίηση',
    );
    return '$_temp0';
  }

  @override
  String get notificationsSheetTitle => 'Οι ειδοποιήσεις σου';

  @override
  String get notificationsLoadFailedRetry =>
      'Δεν ήταν δυνατή η φόρτωση των ειδοποιήσεων. Επανάληψη';

  @override
  String get notificationsEmpty =>
      'Οι προβλέψεις που διακανονίστηκαν και οι συναλλαγές που κλείνουν εμφανίζονται εδώ.';

  @override
  String get hlActivityRefreshFailedRetry =>
      'Δεν ήταν δυνατή η ανανέωση των συναλλαγών. Επανάληψη';

  @override
  String poweredByProvider(String provider) {
    return 'Με την υποστήριξη του $provider';
  }

  @override
  String comingSoonWorkingOn(String title) {
    return 'Δουλεύουμε σκληρά για να φέρουμε το $title στο Kute. Σύντομα κοντά σου!';
  }

  @override
  String pendingDepositArriving(String amount) {
    return '≈ $amount σε άφιξη · επεξεργασία κατάθεσης';
  }

  @override
  String pendingWithdrawalLeaving(String amount) {
    return '≈ $amount σε αναχώρηση · επεξεργασία ανάληψης';
  }

  @override
  String get btcPredictPriceToBeat => 'Τιμή προς υπέρβαση';

  @override
  String get liveBadge => 'Live';

  @override
  String get addWalletCreateNew => 'Δημιουργία νέου πορτοφολιού';

  @override
  String get addWalletCreateNewSubtitle =>
      'Άμεση ρύθμιση για καθημερινά έξοδα.';

  @override
  String get addWalletRecover => 'Ανάκτηση πορτοφολιού';

  @override
  String get addWalletRecoverSubtitle => 'Επαναφορά με 12/24 λέξεις ανάκτησης.';

  @override
  String get addWalletSeedSignerSubtitle => 'Air-gapped υπογραφέας DIY';

  @override
  String get addWalletKruxSubtitle => 'Air-gapped υπογραφέας ανοιχτού κώδικα';

  @override
  String get addWalletOther => 'Άλλο πορτοφόλι';

  @override
  String get addWalletOtherSubtitle => 'Κωδικός QR, αρχείο ή επικόλληση';

  @override
  String get addWalletTrackSubtitle =>
      'Παρακολούθηση οποιασδήποτε διεύθυνσης Bitcoin (μόνο προβολή).';

  @override
  String addWalletImportDevice(String device) {
    return 'Εισαγωγή $device';
  }

  @override
  String get addWalletImportWallet => 'Εισαγωγή πορτοφολιού';

  @override
  String get btcSetupSubtitle =>
      'Δημιούργησε νέο πορτοφόλι ή επανάφερε ένα που ήδη έχεις.';

  @override
  String get btcSetupCreateSubtitle =>
      'Ξεχωριστό πορτοφόλι με νέα φράση ανάκτησης 12 λέξεων.';

  @override
  String get btcSetupRecoverTitle => 'Ανάκτηση με 12 λέξεις';

  @override
  String get btcSetupRecoverSubtitle =>
      'Επανάφερε το πορτοφόλι Bitcoin σου με τη φράση ανάκτησής του.';

  @override
  String get btcSetupUnlockFirst =>
      'Ξεκλείδωσε το Kute πριν προσθέσεις πορτοφόλι.';

  @override
  String get btcSetupCreateFailed =>
      'Δεν ήταν δυνατή η δημιουργία του πορτοφολιού Bitcoin. Έλεγξε το όνομα και δοκίμασε ξανά.';

  @override
  String get btcSetupCreateTitle => 'Δημιουργία πορτοφολιού Bitcoin';

  @override
  String get btcSetupCreateBody =>
      'Στείλε και λάβε Bitcoin με ξεχωριστή φράση ανάκτησης 12 λέξεων.';

  @override
  String get btcSetupBackupTitle => 'Κράτα αντίγραφο των 12 λέξεών σου';

  @override
  String get btcSetupBackupBody =>
      'Γράψε τες κάπου ασφαλές. Τις χρειάζεσαι για να ανακτήσεις αυτό το πορτοφόλι.';

  @override
  String get btcSetupCreateOrRecover => 'Δημιουργία ή ανάκτηση με 12 λέξεις';

  @override
  String get kuteTagline01 =>
      'Το παλιό σύστημα δεν φτιάχτηκε για σένα. Γι’ αυτό φτιάξαμε ένα νέο.';

  @override
  String get kuteTagline02 =>
      'Έκαναν τα χρήματα περίπλοκα. Εμείς τα κάναμε απλά.';

  @override
  String get kuteTagline03 => 'Δεν χρειάζεσαι άδεια για να χτίσεις πλούτο.';

  @override
  String get kuteTagline04 => 'Τα χρήματά σου. Το μέλλον σου. Οι όροι σου.';

  @override
  String get kuteTagline05 =>
      'Απόκτησε λίγο σήμερα. Απόκτησε το μέλλον σου αύριο.';

  @override
  String get kuteTagline06 =>
      'Σταμάτα να νοικιάζεις το μέλλον σου. Γίνε ιδιοκτήτης του.';

  @override
  String get kuteTagline07 => 'Το μέλλον ανήκει σε όσους το χτίζουν.';

  @override
  String get kuteTagline08 => 'Δεν έχεις μείνει πίσω. Μόλις ξεκινάς.';

  @override
  String get kuteTagline09 => 'Τα μεγάλα πράγματα ξεκινούν μικρά.';

  @override
  String get kuteTagline10 =>
      'Το πιο δύσκολο είναι να ξεκινήσεις. Το έκανες ήδη.';

  @override
  String get kuteTagline11 =>
      'Οι καλύτερες μέρες δεν έρχονται μόνες τους. Τις χτίζεις εσύ.';

  @override
  String get kuteTagline12 =>
      'Η καλύτερη στιγμή για να ξεκινήσεις ήταν χθες. Η δεύτερη καλύτερη είναι τώρα.';

  @override
  String get splashTagline => 'Η αλλαγή ξεκινά από εσένα';

  @override
  String get shareCodeTitle => 'Προσκάλεσε φίλους, κερδίστε μαζί';

  @override
  String get shareCodeStartUsing => 'Ξεκίνα με το Kute';

  @override
  String get shareCodeSettingUp => 'Ρύθμιση του κωδικού σου…';

  @override
  String get shareCodeTimedOut =>
      'Ο κωδικός σου δημιουργείται. Θα τον βρίσκεις πάντα στις Ρυθμίσεις → Πρόγραμμα παραπομπών.';

  @override
  String get referrerCaptureInvalid =>
      'Δεν μπορέσαμε να επαληθεύσουμε τον κωδικό πρόσκλησης. Αν έχεις, βάλ’ τον χειροκίνητα.';

  @override
  String get referrerCodeNotFound =>
      'Δεν βρήκαμε αυτόν τον κωδικό. Επιβεβαίωσέ τον με τον φίλο σου.';

  @override
  String get referrerCodeNetwork =>
      'Δεν ήταν δυνατή η επαλήθευση του κωδικού. Έλεγξε τη σύνδεσή σου και δοκίμασε ξανά.';

  @override
  String referrerPartnerInvite(String tier) {
    return 'Πρόσκληση συνεργάτη $tier';
  }

  @override
  String get referrerGotCode => 'Έχεις κωδικό φίλου;';

  @override
  String get referrerCodeAdded => 'Ο κωδικός προστέθηκε';

  @override
  String get referrerAddLater =>
      'Μπορείς να τον προσθέσεις και αργότερα από τις Ρυθμίσεις → Πρόγραμμα παραπομπών (μέσα σε 7 ημέρες).';

  @override
  String get referrerSkip => 'Παράλειψη, δεν έχω κωδικό';

  @override
  String get recoverBtcFailed =>
      'Δεν ήταν δυνατή η ανάκτηση του πορτοφολιού Bitcoin. Έλεγξε τις 12 λέξεις και δοκίμασε ξανά.';

  @override
  String get recoverOriginalAddressType => 'Αρχικός τύπος διεύθυνσης';

  @override
  String get recoverOriginalAddressTypeSubtitle =>
      'Διάλεξε τον τύπο που χρησιμοποιεί το πορτοφόλι που επαναφέρεις.';

  @override
  String recoverAddressesStartWith(String prefix) {
    return 'Οι διευθύνσεις ξεκινούν με $prefix';
  }

  @override
  String recoverPasskeyCreated(String date) {
    return 'Δημιουργήθηκε $date';
  }

  @override
  String get recoverFoundOnDevice =>
      'Βρέθηκε σε αυτή τη συσκευή. Έλεγξε ότι το υπόλοιπο φαίνεται σωστό πριν την επαναφορά.';

  @override
  String get recoverOlderVersionSection =>
      'Από παλαιότερη έκδοση σε αυτό το τηλέφωνο';

  @override
  String get recoverOlderVersionWallet => 'Πορτοφόλι από παλαιότερη έκδοση';

  @override
  String get recoverOlderVersionNeedsPin =>
      'Ανοίγει με το PIN που χρησιμοποιούσε εκείνη η έκδοση';

  @override
  String get recoverOlderVersionIcloud => 'Αποθηκευμένο στο iCloud Keychain';

  @override
  String get recoverOlderVersionEnterPin =>
      'Εισαγάγετε το PIN που χρησιμοποιούσε εκείνη η έκδοση';

  @override
  String get recoverOlderVersionFailed =>
      'Αυτό το αντίγραφο δεν ήταν δυνατό να επαναφερθεί.';

  @override
  String get restoreRescueOfferBody =>
      'Αντίγραφα των πορτοφολιών σας από παλαιότερη έκδοση του Kute υπάρχουν ακόμη σε αυτό το τηλέφωνο. Να χρησιμοποιηθούν αντί να ξεκινήσετε από την αρχή;';

  @override
  String get restoreRescueOfferConfirm => 'Χρήση των αποθηκευμένων αντιγράφων';

  @override
  String recoverConfirmWallet(String wallet) {
    return 'Επιβεβαίωσε για να ανοίξεις το $wallet.';
  }

  @override
  String get btcSetupCreateTitleShort => 'Δημιουργία νέου πορτοφολιού';

  @override
  String get btcSetupWalletNameHint => 'Όνομα πορτοφολιού';

  @override
  String get salControlUnavailable =>
      'Αυτή η ρύθμιση δεν είναι διαθέσιμη σε αυτή την οθόνη.';

  @override
  String get salChatWith => 'Συνομιλία με τον Sal';

  @override
  String get salUnavailable => 'Ο Sal δεν είναι διαθέσιμος αυτή τη στιγμή.';

  @override
  String get salDisclaimer =>
      'Πραγματολογικές πληροφορίες από AI. Δεν αποτελούν επενδυτική συμβουλή.';

  @override
  String get salAskQuestionHint => 'Κάνε μια ερώτηση';

  @override
  String get salStopResponse => 'Διακοπή απάντησης';

  @override
  String get salSendQuestion => 'Αποστολή ερώτησης';

  @override
  String get salPrivateDetailsRemoved => 'Τα ιδιωτικά στοιχεία αφαιρέθηκαν';

  @override
  String get salPrivateInputBlocked =>
      'Αφαίρεσε ιδιωτικά στοιχεία όπως διευθύνσεις πορτοφολιών, φράσεις ανάκτησης, διευθύνσεις email ή ποσά προσωπικών λογαριασμών και κάνε μια γενική ερώτηση.';

  @override
  String get salAlreadyAccepted =>
      'Αυτή η ερώτηση έχει ήδη γίνει δεκτή. Δεν χρησιμοποίησε άλλη ερώτηση από το ημερήσιο όριό σου.';

  @override
  String get salResponseStopped => 'Η απάντηση διακόπηκε.';

  @override
  String get salResponseStoppedEarly =>
      'Η απάντηση διακόπηκε πριν ολοκληρωθεί.';

  @override
  String get salResetNextDaily => 'στον επόμενο ημερήσιο μηδενισμό';

  @override
  String salResetAt(String time, String day, String month) {
    return 'στις $time στις $day/$month';
  }

  @override
  String salDailyLimit(String reset) {
    return 'Χρησιμοποίησες τις σημερινές ερωτήσεις. Το όριό σου μηδενίζεται $reset. Μπορείς ακόμα να ψάχνεις αγορές.';
  }

  @override
  String salRetryInMinutes(int minutes) {
    return 'σε περίπου $minutes λεπτά';
  }

  @override
  String get salRetryInAMinute => 'σε περίπου ένα λεπτό';

  @override
  String get salRetryInAMoment => 'σε λίγο';

  @override
  String salRateLimited(String when) {
    return 'Έφτασες το όριο ερωτήσεων προς το παρόν. Ρώτησε ξανά $when.';
  }

  @override
  String get salCouldNotCompose =>
      'Συγγνώμη, δεν μπόρεσα να το συντάξω αυτή τη στιγμή. Μπορείς να το διατυπώσεις αλλιώς;';

  @override
  String get salStubReceiveLightning =>
      'Στο Kute, πάτησε Λήψη και διάλεξε το πορτοφόλι εξόδων. Μπορείς να μοιραστείς τη διεύθυνση Lightning ή τον κωδικό QR του. Για να ζητήσεις συγκεκριμένο ποσό, άνοιξε «Περισσότερες επιλογές», διάλεξε «Αίτημα συγκεκριμένου ποσού», βάλε το ποσό και πάτησε «Δημιουργία αιτήματος». Μοιράσου το αίτημα ή τον κωδικό QR με τον αποστολέα. Ένας κανονικός λογαριασμός Bitcoin, υλικού ή μόνο παρακολούθησης λαμβάνει on-chain. Διάλεξε το πορτοφόλι εξόδων για λήψη μέσω Lightning.';

  @override
  String get salStubReceiveBitcoin =>
      'Στο Kute, πάτησε Λήψη και διάλεξε τον λογαριασμό που θα λάβει το Bitcoin. Μοιράσου τη διεύθυνση Bitcoin ή τον κωδικό QR του με τον αποστολέα. Το πορτοφόλι εξόδων υποστηρίζει και Lightning. Ένας κανονικός λογαριασμός Bitcoin λαμβάνει απευθείας on-chain.';

  @override
  String get salStubSendBuy =>
      'Στο Kute, πάτησε Λήψη για να πάρεις Bitcoin από άλλο πορτοφόλι. Για αγορά, πάτησε Αγορά στην Αρχική και ακολούθησε τη διαδικασία αγοράς μέσω Cash App. Για αποστολή, πάτησε Αποστολή, διάλεξε τον λογαριασμό προέλευσης, βάλε το ποσό και σάρωσε ή επικόλλησε τον παραλήπτη στο «Αποστολή σε». Έλεγξε τον προορισμό και τη χρέωση και επιβεβαίωσε την πληρωμή. Οι κανονικοί λογαριασμοί Bitcoin στέλνουν on-chain. Το πορτοφόλι εξόδων υποστηρίζει και Lightning. Το άνοιγμα θέσης Επενδύσεων σε bitcoin δεν βάζει Bitcoin σε πορτοφόλι.';

  @override
  String get salStubWallets =>
      'Το Kute έχει πορτοφόλι εξόδων για Bitcoin και Lightning. Στην Προσθήκη πορτοφολιού, το «Πορτοφόλι Bitcoin» δημιουργεί ξεχωριστό λογαριασμό on-chain με νέα φράση ανάκτησης 12 λέξεων ή ανακτά μια υπάρχουσα φράση. Το αντίγραφό του εμφανίζεται ξεχωριστά στις Φράσεις ανάκτησης. Οι λογαριασμοί μόνο παρακολούθησης παρακολουθούν Bitcoin χωρίς να αποθηκεύουν κλειδιά υπογραφής. Κράτα όλες τις λέξεις ανάκτησης ιδιωτικές και βάλε τες μόνο στην οθόνη ανάκτησης πορτοφολιού, ποτέ στον Sal.';

  @override
  String get salStubLimitOrder =>
      'Μια εντολή ορίου ορίζει την υψηλότερη τιμή που θα πληρώσεις όταν αγοράζεις ή τη χαμηλότερη τιμή που θα δεχτείς όταν πουλάς. Μπορεί να εκτελεστεί μερικώς ή να μην εκτελεστεί αν η αγορά δεν φτάσει αυτή την τιμή.';

  @override
  String get salStubLeverage =>
      'Η μόχλευση δημιουργεί έκθεση μεγαλύτερη από το περιθώριο που στηρίζει μια θέση. Μεγεθύνει κέρδη και ζημιές. Ρευστοποίηση μπορεί να συμβεί όταν το περιθώριο δεν καλύπτει πλέον την απαίτηση διατήρησης της αγοράς.';

  @override
  String get salStubFunding =>
      'Τα perpetual συμβόλαια δεν λήγουν. Οι πληρωμές funding μεταξύ θέσεων long και short βοηθούν να μένει η τιμή του συμβολαίου κοντά στην τιμή αναφοράς. Το επιτόκιο και το ποιος πληρώνει μπορούν να αλλάξουν.';

  @override
  String get salStubRecoveryPhrase =>
      'Μια φράση ανάκτησης μπορεί να επαναφέρει την πρόσβαση σε ένα πορτοφόλι. Όποιος την έχει μπορεί να ελέγξει το πορτοφόλι. Κράτα την ιδιωτική και μην την επικολλήσεις ποτέ στον Sal ή σε συνομιλία υποστήριξης.';

  @override
  String get salStubApy =>
      'Το APY περιγράφει μια ετήσια απόδοση που περιλαμβάνει ανατοκισμό. Ένα επιτόκιο που εμφανίζεται μπορεί να αλλάξει και δεν εγγυάται μελλοντικές αποδόσεις.';

  @override
  String get salStubPredictionMarket =>
      'Μια αγορά προβλέψεων διαπραγματεύεται συμβόλαια συνδεδεμένα με ένα συγκεκριμένο γεγονός. Οι δημοσιευμένοι κανόνες επίλυσης της αγοράς καθορίζουν το αποτέλεσμα. Οι τιμές αντικατοπτρίζουν τη δραστηριότητα συναλλαγών και δεν αποτελούν εγγύηση για το αποτέλεσμα.';

  @override
  String get salStubStocksPerps =>
      'Μια μετοχή αντιπροσωπεύει ιδιοκτησία σε μια εταιρεία. Ένα perpetual συμβόλαιο είναι παράγωγο χωρίς λήξη και μπορεί να έχει κίνδυνο funding και ρευστοποίησης. Ένα perpetual συνδεδεμένο με μετοχή δεν δίνει ιδιοκτησία στις μετοχές της εταιρείας.';

  @override
  String get salStubOffline =>
      'Ο Sal δεν μπορεί να ανακτήσει τρέχουσες δημόσιες πληροφορίες αυτή τη στιγμή. Δοκίμασε ξανά σε λίγο. Μπορείς ακόμα να κάνεις γενική ερώτηση για τύπους εντολών, μόχλευση ή αγορές προβλέψεων.';

  @override
  String get salStubLiveUnavailable =>
      'Οι ζωντανές πληροφορίες δεν είναι διαθέσιμες.';

  @override
  String searchNoResultsFor(String query) {
    return 'Κανένα αποτέλεσμα για «$query»';
  }

  @override
  String get searchTypeToSearchMarkets => 'Πληκτρολόγησε για αναζήτηση αγορών';

  @override
  String get searchMarketsHint => 'Αναζήτηση αγορών';

  @override
  String get searchYourWallet => 'Αναζήτηση στο πορτοφόλι σου';

  @override
  String get searchNoMatchingActivity => 'Καμία δραστηριότητα δεν ταιριάζει';

  @override
  String searchYourPosition(String outcome) {
    return 'Η θέση σου · $outcome';
  }

  @override
  String searchMoreWaysToTrade(int count, String ticker) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ακόμη $count τρόποι για συναλλαγές σε $ticker',
      one: 'Ακόμη 1 τρόπος για συναλλαγές σε $ticker',
    );
    return '$_temp0';
  }

  @override
  String get searchSearchingMarkets => 'Αναζήτηση αγορών…';

  @override
  String get searchFilterAll => 'Όλα';

  @override
  String get searchSearching => 'Αναζήτηση…';

  @override
  String get salViewMarket => 'Προβολή αγοράς';

  @override
  String get salPredictionsMarket => 'Αγορά Προβλέψεων';

  @override
  String get salMarket => 'Αγορά';

  @override
  String get salStockLinkedInvestingMarket =>
      'Αγορά Επενδύσεων συνδεδεμένη με μετοχή';

  @override
  String get salCryptoInvestingMarket => 'Αγορά Επενδύσεων σε crypto';

  @override
  String get salSpotMarket => 'Αγορά spot';

  @override
  String get salStockLinkedSpotMarket => 'Αγορά spot συνδεδεμένη με μετοχή';

  @override
  String get salInvestingMarket => 'Αγορά Επενδύσεων';

  @override
  String salSemanticsLabel(String label) {
    return 'Sal. $label';
  }

  @override
  String get salSectionPublicActivity => 'Δημόσια δραστηριότητα';

  @override
  String get salMarkPrice => 'Τιμή αναφοράς (mark)';

  @override
  String get salResolutionRules => 'Κανόνες επίλυσης';

  @override
  String get salStockLinkedDisclaimer =>
      'Προϊόν συνδεδεμένο με μετοχή, όχι ιδιοκτησία των υποκείμενων μετοχών.';

  @override
  String salAsOf(String date) {
    return 'Στις $date';
  }

  @override
  String get salShowLess => 'Λιγότερα';

  @override
  String salShowMore(int count) {
    return '$count ακόμα';
  }

  @override
  String salTransactionDate(String date) {
    return 'Συναλλαγή: $date';
  }

  @override
  String salDisclosedDate(String date) {
    return 'Γνωστοποίηση: $date';
  }

  @override
  String get salCouldNotOpenSource =>
      'Δεν ήταν δυνατό το άνοιγμα αυτής της πηγής.';

  @override
  String get tnPredictionWon => 'Η πρόβλεψη κέρδισε';

  @override
  String get tnPredictionLost => 'Η πρόβλεψη έχασε';

  @override
  String get tnPredictionSettled => 'Η πρόβλεψη διακανονίστηκε';

  @override
  String get tnPredictionBought => 'Αγορά πρόβλεψης';

  @override
  String get tnPredictionSold => 'Πώληση πρόβλεψης';

  @override
  String get tnTradeClosedProfit => 'Η συναλλαγή έκλεισε με κέρδος';

  @override
  String get tnTradeClosed => 'Η συναλλαγή έκλεισε';

  @override
  String get tnClosingFill => 'Εκτέλεση κλεισίματος';

  @override
  String get tnSettlementPayout => 'Πληρωμή διακανονισμού';

  @override
  String get tnPositionCostBasis => 'Κόστος κτήσης θέσης';

  @override
  String get tnReturnLessCost => 'Απόδοση μείον κόστος κτήσης';

  @override
  String get tnProfitDetails => 'Λεπτομέρειες κέρδους';

  @override
  String get tnFeesMayAffect =>
      'Επιπλέον χρεώσεις μπορεί να επηρεάσουν το καθαρό κέρδος';

  @override
  String get tnResult => 'Αποτέλεσμα';

  @override
  String get tnCheckClaimStatus =>
      'Άνοιξε τις Θέσεις για να ελέγξεις την κατάσταση είσπραξης';

  @override
  String get tnNetProfit => 'Καθαρό κέρδος';

  @override
  String get tnTradingPnl => 'Κέρδη συναλλαγών';

  @override
  String get tnAllTradingFees => 'Όλες οι χρεώσεις συναλλαγών';

  @override
  String get tnFunding => 'Funding που ελήφθη / πληρώθηκε';

  @override
  String get tnIncludes => 'Περιλαμβάνει';

  @override
  String get tnIncludesAllCloses =>
      'Άνοιγμα, μερικά κλεισίματα και τελικό κλείσιμο';

  @override
  String get tnClosedPnlExchange => 'Κέρδη κλεισίματος (ανταλλακτήριο)';

  @override
  String get tnFillFee => 'Χρέωση εκτέλεσης';

  @override
  String get tnFilledSize => 'Μέγεθος εκτέλεσης';

  @override
  String get tnFillPrice => 'Τιμή εκτέλεσης';

  @override
  String get tnAccounting => 'Λογιστική';

  @override
  String get tnSeeTradeHistory =>
      'Δες το ιστορικό συναλλαγών για όλες τις χρεώσεις και το funding';

  @override
  String get tnClaimCredited => 'Η είσπραξη πιστώθηκε';

  @override
  String get tnAverageFillPrice => 'Μέση τιμή εκτέλεσης';

  @override
  String get tnTransaction => 'Συναλλαγή';

  @override
  String get tnFullPosition => 'Ολόκληρη η θέση';

  @override
  String get tnPrediction => 'Πρόβλεψη';

  @override
  String txValueAtTx(String value, String change) {
    return 'Αξία κατά τη συναλλαγή: $value  ($change%)';
  }

  @override
  String get txTypeToken => 'Token';

  @override
  String get txTypeOnChainWithdrawal => 'Ανάληψη on-chain';

  @override
  String get txTypeOnChain => 'On-chain';

  @override
  String get txTypeUnknown => 'Άγνωστο';

  @override
  String get openInvestPlacementFailed => 'Η καταχώριση απέτυχε';

  @override
  String get openInvestUpdatingPosition => 'Ενημέρωση θέσης…';

  @override
  String get openInvestOpenPredictions => 'Ανοιχτές προβλέψεις';

  @override
  String get openInvestPositionsUnavailable => 'Οι θέσεις δεν είναι διαθέσιμες';

  @override
  String get openInvestNoOpenPredictions => 'Δεν υπάρχουν ανοιχτές προβλέψεις';

  @override
  String get openInvestNoOpenInvestments => 'Δεν υπάρχουν ανοιχτές επενδύσεις';

  @override
  String openInvestHeld(String amount) {
    return '$amount σε κατοχή';
  }

  @override
  String get walletNotFound => 'Το πορτοφόλι δεν βρέθηκε';

  @override
  String get settingsSupportInfo => 'Πληροφορίες υποστήριξης';

  @override
  String get settingsAppVersion => 'Έκδοση εφαρμογής';

  @override
  String get settingsAffiliateId => 'Αριθμός χρήστη';

  @override
  String get settingsAffiliateIdNotRegistered => 'Δεν έχει καταχωριστεί ακόμα';

  @override
  String get feeVendorLightningRouting => 'Δρομολόγηση Lightning';

  @override
  String liveSince(String time) {
    return 'από $time';
  }

  @override
  String get jadeBluetoothPermission =>
      'Η άδεια Bluetooth απορρίφθηκε. Ενεργοποίησέ τη στις Ρυθμίσεις.';

  @override
  String get jadeBluetoothOff =>
      'Το Bluetooth δεν είναι διαθέσιμο. Ενεργοποίησε το Bluetooth και δοκίμασε ξανά.';

  @override
  String get jadeScanFailed => 'Η αναζήτηση Bluetooth απέτυχε. Δοκίμασε ξανά.';

  @override
  String get jadeDisconnected =>
      'Το Jade αποσυνδέθηκε. Σύνδεσέ το ξανά και δοκίμασε ξανά.';

  @override
  String get jadePinAuthFailed =>
      'Η ταυτοποίηση με PIN απέτυχε. Δοκίμασε ξανά.';

  @override
  String get jadeNotConnected =>
      'Το Jade δεν είναι συνδεδεμένο ή ταυτοποιημένο';

  @override
  String get jadeCancelledOnDevice =>
      'Η λειτουργία ακυρώθηκε στη συσκευή Jade.';

  @override
  String get jadeBadParams =>
      'Στάλθηκαν μη έγκυρες παράμετροι στο Jade. Δοκίμασε ξανά.';

  @override
  String get jadeCommunicationError =>
      'Σφάλμα επικοινωνίας με το Jade. Σύνδεσέ το ξανά.';

  @override
  String get jadeLocked => 'Το Jade δεν είναι ξεκλείδωτο. Βάλε το PIN σου.';

  @override
  String get jadeWrongPin =>
      'Λάθος PIN. Σημείωση: 3 αποτυχημένες προσπάθειες θα επαναφέρουν τη συσκευή.';

  @override
  String get jadeNotAJade =>
      'Η συσκευή δεν είναι Blockstream Jade. Έλεγξε τη συσκευή σου.';

  @override
  String get jadeNotFound =>
      'Δεν βρέθηκε Jade. Έλεγξε ότι:\n1. Το Jade είναι αναμμένο\n2. Το Bluetooth είναι ενεργό στο Jade και στο τηλέφωνό σου\n\nΣυμβουλή: Μπορείς επίσης να χρησιμοποιήσεις τη Λειτουργία QR για να σαρώσεις το xpub σου.';

  @override
  String get jadePinServerUnreachable =>
      'Δεν είναι δυνατή η σύνδεση με τον διακομιστή PIN. Έλεγξε τη σύνδεσή σου στο internet ή χρησιμοποίησε τη Λειτουργία QR.';

  @override
  String get jadePinServerEmpty =>
      'Ο διακομιστής PIN επέστρεψε κενή απάντηση. Έλεγξε τη σύνδεσή σου στο internet ή δοκίμασε τη Λειτουργία QR.';

  @override
  String get jadePinServerBlockstream =>
      'Δεν είναι δυνατή η σύνδεση με τον διακομιστή PIN της Blockstream. Έλεγξε τη σύνδεσή σου στο internet ή χρησιμοποίησε τη Λειτουργία QR.';

  @override
  String get betConfirmedAppearing =>
      'Επιβεβαιώθηκε. Εμφανίζεται στις προβλέψεις σου…';

  @override
  String get hlDepositArrivedPricesMoved =>
      'Η κατάθεσή σου έφτασε. Οι τιμές άλλαξαν από τη στιγμή που επιβεβαίωσες. Άνοιξε ξανά την εντολή για να την καταχωρίσεις.';

  @override
  String get hlFundsTimeout =>
      'Τα κεφάλαια δεν έφτασαν εγκαίρως. Δοκίμασε ξανά.';

  @override
  String get betAutofireFundsTimeout =>
      'Τα κεφάλαιά σου είναι ασφαλή στο υπόλοιπο Polymarket, αλλά η πρόβλεψη δεν καταχωρήθηκε αυτόματα. Άνοιξε τις Προβλέψεις και πάτησε για να την καταχωρίσεις ξανά. Θα γίνει αμέσως.';

  @override
  String get betAutofireBookUnavailable =>
      'Δεν ήταν δυνατή η σύνδεση με το Polymarket για την καταχώριση της πρόβλεψης. Τα κεφάλαιά σου είναι ασφαλή στο υπόλοιπο Polymarket. Δοκίμασε ξανά.';

  @override
  String get moveInvestingDepositsUnavailable =>
      'Οι καταθέσεις στις Επενδύσεις δεν είναι προσωρινά διαθέσιμες.';

  @override
  String get movePredictionsWalletNotReady =>
      'Το πορτοφόλι Προβλέψεων δεν είναι ακόμα έτοιμο.';

  @override
  String get predictionsUnreachableNothingSent =>
      'Οι Προβλέψεις δεν είναι προσβάσιμες αυτή τη στιγμή. Δεν στάλθηκε τίποτα. Ελέγξτε τη σύνδεσή σας και δοκιμάστε ξανά.';

  @override
  String get moveDepositRouteUnavailable =>
      'Αυτή η διαδρομή κατάθεσης δεν είναι προσωρινά διαθέσιμη. Δοκίμασε αργότερα.';

  @override
  String get moveWalletNotReady =>
      'Το πορτοφόλι δεν είναι ακόμα έτοιμο. Δοκίμασε ξανά σε λίγο.';

  @override
  String get moveSelectCurrency => 'Επιλογή νομίσματος';

  @override
  String get moveLedgerMakeFundsAvailable =>
      'Άνοιξε τις Προβλέψεις και διάλεξε Διάθεση κεφαλαίων για να επιβεβαιώσεις στο Ledger σου.';

  @override
  String get moveEstimatedConversionCost => 'Εκτιμώμενο κόστος μετατροπής';

  @override
  String get moveNotQuoted => 'Χωρίς τιμή';

  @override
  String get moveCashAppMayCharge => 'Το Cash App μπορεί να χρεώσει επιπλέον.';

  @override
  String get moveAvailableCaption => 'διαθέσιμα';

  @override
  String moveFeeAbout(String amount) {
    return 'Χρέωση περίπου $amount';
  }

  @override
  String moveActionWithAmount(String action, String amount) {
    return '$action $amount';
  }

  @override
  String moveAmountFrom(String amount, String source) {
    return '$amount από $source';
  }

  @override
  String moveAmountTo(String amount, String destination) {
    return '$amount σε $destination';
  }

  @override
  String get moveBankComingSoon => 'Οι τραπεζικές μεταφορές έρχονται σύντομα.';

  @override
  String get moveShownBeforeSigning => 'Εμφανίζεται πριν την υπογραφή';

  @override
  String get movePurchaseFee => 'Χρέωση αγοράς';

  @override
  String get moveAddFunds => 'Προσθήκη κεφαλαίων';

  @override
  String get moveHintAWallet => 'ένα πορτοφόλι';

  @override
  String moveHintTwo(String first, String second) {
    return '$first ή $second';
  }

  @override
  String moveHintFrom(String list) {
    return 'Διάλεξε από πού έρχονται τα χρήματα: $list.';
  }

  @override
  String get moveBuyFrom => 'Αγορά από';

  @override
  String get moveMoveFrom => 'Μετακίνηση από';

  @override
  String get moveMoveTo => 'Μετακίνηση σε';

  @override
  String get moveSelectedBadge => 'ΕΠΙΛΕΓΜΕΝΟ';

  @override
  String durationShortMinutes(int count) {
    return '$countλ';
  }

  @override
  String get predictLiveRound => 'Ζωντανός γύρος';

  @override
  String predictUpOrDown(String asset, int minutes) {
    return '$asset Πάνω ή Κάτω $minutesλ';
  }

  @override
  String predictTargetPrice(String price) {
    return 'Στόχος $price';
  }

  @override
  String get predictPastRounds => 'Προηγούμενοι γύροι';

  @override
  String get predictNoOpenMarketsCategory =>
      'Δεν υπάρχουν ανοιχτές αγορές σε αυτή την κατηγορία αυτή τη στιγμή';

  @override
  String predictSharesCount(String count) {
    return '$count μερίδια';
  }

  @override
  String predictStartsIn(String time) {
    return 'Ξεκινά σε $time';
  }

  @override
  String predictLiveEndsIn(String time) {
    return 'Live · Λήγει σε $time';
  }

  @override
  String predictEndsIn(String time) {
    return 'Λήγει σε $time';
  }

  @override
  String get predictYesChance => 'Πιθανότητα Ναι';

  @override
  String predictOutcomeLeading(String outcome) {
    return 'Προηγείται: $outcome';
  }

  @override
  String get betSlipBalanceUpdating => 'Ενημέρωση υπολοίπου…';

  @override
  String betSlipAvailableAmount(String amount) {
    return 'Διαθέσιμα $amount';
  }

  @override
  String get betSlipAdvancedTitle => 'Προχωρημένη πρόβλεψη';

  @override
  String betSlipLimitAt(String price) {
    return 'Όριο · $price';
  }

  @override
  String get betSlipLimitExplainer =>
      'Μένει στην τιμή σου μέχρι να εκτελεστεί ή να την ακυρώσεις. Μπορεί να μην εκτελεστεί ποτέ.';

  @override
  String betSlipMarketExplainer(String slippage) {
    return 'Εκτελείται αμέσως στην τρέχουσα τιμή αγοράς, πληρώνοντας έως $slippage% περισσότερο αν η τιμή κινηθεί πριν εκτελεστεί.';
  }

  @override
  String get slipExpertSettings => 'Ρυθμίσεις για ειδικούς';

  @override
  String get betSlipEstimatedShares => 'Εκτιμώμενα μερίδια';

  @override
  String get betSlipFromPredictions => 'Από τις Προβλέψεις';

  @override
  String marketCardStartsIn(String time) {
    return 'Ξεκινά σε $time';
  }

  @override
  String marketCardStartsOn(String date) {
    return 'Ξεκινά $date';
  }

  @override
  String get marketCardSoon => 'σύντομα';

  @override
  String get pmOrdersConnectLedger =>
      'Σύνδεσε τις συναλλαγές Προβλέψεων για αυτό το Ledger για να φορτώσεις τις εντολές.';

  @override
  String get pmOrdersCancelAllFailed =>
      'Δεν ήταν δυνατή η ακύρωση όλων των εντολών. Δοκίμασε ξανά.';

  @override
  String get ordersCancelAll => 'Ακύρωση όλων';

  @override
  String get betHistoryTitle => 'Ιστορικό προβλέψεων';

  @override
  String get betHistoryEmpty => 'Δεν υπάρχουν προβλέψεις ακόμα';

  @override
  String get betHistoryEmptyBody =>
      'Οι προβλέψεις που καταχώρισες, κέρδισες και έχασες θα εμφανίζονται εδώ.';

  @override
  String groupNoMatchesIn(String title) {
    return 'Κανένα αποτέλεσμα στο $title';
  }

  @override
  String groupSearchIn(String title) {
    return 'Αναζήτηση στο $title';
  }

  @override
  String get clearRulesTitle => 'Κανόνες αγοράς';

  @override
  String get clearRulesUnavailable =>
      'Οι πλήρεις κανόνες επίλυσης δεν μπόρεσαν να φορτωθούν αυτή τη στιγμή. Μπορείς ακόμα να εκκαθαρίσεις αυτή τη θέση.';

  @override
  String get marketResolved => 'Η αγορά επιλύθηκε';

  @override
  String get slipDependsOnPosition => 'Εξαρτάται από την ανοιχτή θέση σου';

  @override
  String get slipEnterLimitPrice => 'Βάλε τιμή ορίου.';

  @override
  String get slipEnterStartEndPrices => 'Βάλε τιμές έναρξης και λήξης.';

  @override
  String get slipScaleMinOrders =>
      'Η κλιμάκωση χρειάζεται τουλάχιστον 2 εντολές.';

  @override
  String get slipTwapDurationRange =>
      'Η διάρκεια πρέπει να είναι από 5 λεπτά έως 7 ημέρες.';

  @override
  String get slipEnterTriggerPrice => 'Βάλε τιμή ενεργοποίησης.';

  @override
  String get slipTpAboveEntry =>
      'Το take-profit πρέπει να είναι πάνω από την τιμή εισόδου.';

  @override
  String get slipTpBelowEntry =>
      'Το take-profit πρέπει να είναι κάτω από την τιμή εισόδου.';

  @override
  String get slipSlBelowEntry =>
      'Το stop-loss πρέπει να είναι κάτω από την τιμή εισόδου.';

  @override
  String get slipSlAboveEntry =>
      'Το stop-loss πρέπει να είναι πάνω από την τιμή εισόδου.';

  @override
  String get slipTrailingBelow100 => 'Βάλε απόσταση trailing κάτω από 100%.';

  @override
  String get slipEnterTrailingDistance => 'Βάλε απόσταση trailing.';

  @override
  String get slipEnterActivationPrice => 'Βάλε τιμή ενεργοποίησης.';

  @override
  String slipYouHold(String size, String coin, String value) {
    return 'Κατέχεις $size $coin ($value).';
  }

  @override
  String slipYouHoldNone(String coin) {
    return 'Δεν κατέχεις $coin για πώληση.';
  }

  @override
  String get slipWaitingForPrice => 'Αναμονή για τιμή…';

  @override
  String slipAdvancedTitle(String side, String coin) {
    return '$side $coin · Για προχωρημένους';
  }

  @override
  String get slipMarketOrder => 'Εντολή market';

  @override
  String get slipLimitOrder => 'Εντολή ορίου';

  @override
  String get slipReduceOnly => 'Μόνο μείωση';

  @override
  String get slipTakeProfitStopLoss => 'Take profit / stop loss';

  @override
  String get slipPostOnly => 'Post only';

  @override
  String slipMaxSlippageSummary(String percent) {
    return '$percent% μέγ. ολίσθηση';
  }

  @override
  String get slipScaleOrder => 'Κλιμακωτή εντολή';

  @override
  String get slipStopLimit => 'Stop limit';

  @override
  String get slipStopMarket => 'Stop market';

  @override
  String get slipTakeLimit => 'Take limit';

  @override
  String get slipTakeMarket => 'Take market';

  @override
  String get slipTwapOrder => 'Εντολή TWAP';

  @override
  String get slipScale => 'Κλιμάκωση';

  @override
  String get slipProtectPosition => 'Προστάτευσε αυτή τη θέση';

  @override
  String get slipAttachTrailing => 'Προσθήκη trailing stop';

  @override
  String get slipTrailingExplainLong =>
      'Ακολουθεί το υψηλό και πουλάει τη θέση όταν η τιμή πέσει κατά την απόστασή σου. Καταχωρείται μόλις εκτελεστεί η εντολή.';

  @override
  String get slipTrailingExplainShort =>
      'Ακολουθεί το χαμηλό και αγοράζει πίσω τη θέση όταν η τιμή ανέβει κατά την απόστασή σου. Καταχωρείται μόλις εκτελεστεί η εντολή.';

  @override
  String get slipPercent => 'Ποσοστό';

  @override
  String get slipDistancePercent => 'Απόσταση (%)';

  @override
  String get slipDistance => 'Απόσταση';

  @override
  String get slipActivationPrice => 'Τιμή ενεργοποίησης';

  @override
  String get slipStartFollowingAtPrice => 'Έναρξη παρακολούθησης σε μια τιμή';

  @override
  String slipTrailingNotPlaced(String reason) {
    return 'Η εντολή εκτελέστηκε, αλλά το trailing stop δεν καταχωρήθηκε: $reason';
  }

  @override
  String get slipCross => 'Διασταυρούμενο';

  @override
  String get slipIsolated => 'Μεμονωμένο';

  @override
  String slipMaxLeverage(String leverage) {
    return 'Μέγ. ${leverage}x';
  }

  @override
  String get slipIsolatedOnly =>
      'Μόνο μεμονωμένο περιθώριο. Αυτή η αγορά δεν υποστηρίζει διασταυρούμενο περιθώριο.';

  @override
  String slipHeld(String amount) {
    return 'Σε κατοχή: $amount';
  }

  @override
  String get slipTotalMargin => 'Συνολικό περιθώριο';

  @override
  String get slipStartPrice => 'Τιμή έναρξης';

  @override
  String get slipEndPrice => 'Τιμή λήξης';

  @override
  String get slipNumberOfOrders => 'Αριθμός εντολών';

  @override
  String get slipTwapMinutes => 'Διάρκεια (λεπτά, ελάχ. 5)';

  @override
  String get slipRandomizeTiming => 'Τυχαίος χρονισμός υπο-εντολών';

  @override
  String get slipTriggerPrice => 'Τιμή ενεργοποίησης';

  @override
  String get slipPostOnlyOption => 'Post-only (maker, ALO)';

  @override
  String get slipReduceOnlyOption => 'Μόνο μείωση (δεν ανοίγει ποτέ νέα θέση)';

  @override
  String get slipTimeInForce => 'Διάρκεια ισχύος';

  @override
  String get slipAttachTpSl => 'Προσθήκη take-profit / stop-loss';

  @override
  String get slipTakeProfitPrice => 'Τιμή take-profit';

  @override
  String get slipStopLossPrice => 'Τιμή stop-loss';

  @override
  String get slipVerbBuys => 'αγοράζει';

  @override
  String get slipVerbSells => 'πουλάει';

  @override
  String get slipVerbGoesLong => 'ανοίγει long σε';

  @override
  String get slipVerbGoesShort => 'ανοίγει short σε';

  @override
  String get slipMarginCross => 'διασταυρούμενο';

  @override
  String get slipMarginIsolated => 'μεμονωμένο';

  @override
  String slipLeverageSuffix(String leverage, String mode) {
    return ' με μόχλευση ${leverage}x σε $mode περιθώριο';
  }

  @override
  String get slipReduceSentence =>
      ' Μπορεί μόνο να μειώσει τη θέση σου, ποτέ να ανοίξει νέα.';

  @override
  String get slipTpSlSentence =>
      ' Έχουν προστεθεί take-profit και stop-loss που κλείνουν τη θέση όταν ενεργοποιηθούν.';

  @override
  String slipAction(String verb, String coin, String leverage) {
    return '$verb $coin$leverage';
  }

  @override
  String slipSliceAction(String verb, String coin, String leverage) {
    return '$verb ένα τμήμα $coin$leverage';
  }

  @override
  String slipExplainMarket(String slippage, String action, String extra) {
    return 'Εκτελείται τώρα στην καλύτερη διαθέσιμη τιμή, έως $slippage% από την τρέχουσα τιμή, και $action.$extra';
  }

  @override
  String get slipTifIoc => ' Ό,τι δεν εκτελεστεί αμέσως ακυρώνεται.';

  @override
  String get slipTifAlo =>
      ' Μένει πάντα μόνο στο βιβλίο εντολών (post-only), οπότε πληρώνει τη χρέωση maker.';

  @override
  String get slipTifGtc =>
      ' Μένει στο βιβλίο εντολών μέχρι να εκτελεστεί ή να ακυρωθεί.';

  @override
  String slipExplainLimit(String price, String action, String extra) {
    return 'Μένει στα $price και εκτελείται μόνο σε αυτή την τιμή ή καλύτερη, και $action.$extra';
  }

  @override
  String slipExplainScale(
      int count, String start, String end, String action, String extra) {
    return 'Καταχωρεί $count εντολές ορίου κατανεμημένες μεταξύ $start και $end. Η καθεμία $action.$extra';
  }

  @override
  String slipExplainTwap(int minutes, String action, String extra) {
    return 'Χωρίζει την εντολή σε μικρές εντολές market μέσα σε $minutes λεπτά για να ακολουθήσει τη μέση τιμή, και $action.$extra';
  }

  @override
  String slipExplainStopMarket(
      String coin, String trigger, String action, String extra) {
    return 'Περιμένει μέχρι το $coin να διαπραγματευτεί στα $trigger και μετά στέλνει εντολή market που $action.$extra';
  }

  @override
  String slipExplainStopLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return 'Περιμένει μέχρι το $coin να διαπραγματευτεί στα $trigger και μετά καταχωρεί εντολή ορίου στα $limit που $action.$extra';
  }

  @override
  String slipExplainTakeMarket(
      String coin, String trigger, String action, String extra) {
    return 'Κατοχύρωση κέρδους: μόλις το $coin φτάσει τα $trigger, μια εντολή market $action.$extra';
  }

  @override
  String slipExplainTakeLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return 'Κατοχύρωση κέρδους: μόλις το $coin φτάσει τα $trigger, μια εντολή ορίου στα $limit $action.$extra';
  }

  @override
  String get slipPositionValue => 'Αξία θέσης';

  @override
  String get slipEstLiquidation => 'Εκτ. ρευστοποίηση';

  @override
  String get slipNotional => 'Ονομαστική αξία';

  @override
  String get slipEstEntry => 'Εκτ. είσοδος';

  @override
  String get slipRange => 'Εύρος';

  @override
  String slipLegsCount(int count) {
    return '$count σκέλη';
  }

  @override
  String get slipOver => 'Σε';

  @override
  String slipMinutesValue(int minutes) {
    return '$minutes λεπτά';
  }

  @override
  String get slipTrigger => 'Ενεργοποίηση';

  @override
  String get slipLiqNoteCross =>
      'Εκτιμάται από τα ίδια κεφάλαια του λογαριασμού σου, τη μόχλευσή σου και το περιθώριο διατήρησης του Hyperliquid (το μισό του αρχικού περιθωρίου στη μέγιστη μόχλευση). Άλλες θέσεις, χρεώσεις και funding την επηρεάζουν. Η πλατφόρμα ορίζει την τελική τιμή μετά την εκτέλεση.';

  @override
  String get slipLiqNoteIsolated =>
      'Εκτιμάται από το περιθώριό σου, τη μόχλευσή σου και το περιθώριο διατήρησης του Hyperliquid (το μισό του αρχικού περιθωρίου στη μέγιστη μόχλευση). Χρεώσεις, funding και κλιμάκια μεγάλων θέσεων την επηρεάζουν. Η πλατφόρμα ορίζει την τελική τιμή μετά την εκτέλεση.';

  @override
  String slipWideSpread(String percent) {
    return 'Μεγάλο spread: $percent%. Οι εντολές market εδώ μπορεί να εκτελεστούν αισθητά μακριά από τη μέση τιμή.';
  }

  @override
  String slipCtaLimit(String side, String coin) {
    return 'Εντολή ορίου $side $coin';
  }

  @override
  String slipCtaScale(int count, String side) {
    return '$count κλιμακωτές εντολές $side';
  }

  @override
  String slipCtaTwap(int minutes) {
    return 'Έναρξη TWAP · $minutesλ';
  }

  @override
  String get slipCtaStop => 'Καταχώριση εντολής stop';

  @override
  String get slipCtaTakeProfit => 'Καταχώριση take-profit';

  @override
  String get closeMarketUnavailable =>
      'Η αγορά δεν είναι διαθέσιμη. Δοκίμασε αργότερα.';

  @override
  String get closeOrderDetailsUnavailable =>
      'Τα στοιχεία εντολής δεν είναι διαθέσιμα για αυτή την αγορά.';

  @override
  String closeTitle(String coin) {
    return 'Κλείσιμο $coin';
  }

  @override
  String closeNowPercent(int percent) {
    return 'Κλείσιμο $percent% τώρα';
  }

  @override
  String get closeMarketCta => 'Κλείσιμο με market';

  @override
  String get closeLimitCta => 'Κλείσιμο με όριο';

  @override
  String get closeStopMarketCta => 'Κλείσιμο με stop market';

  @override
  String get closeStopLimitCta => 'Κλείσιμο με stop limit';

  @override
  String get closeTakeMarketCta => 'Κλείσιμο με take market';

  @override
  String get closeTakeLimitCta => 'Κλείσιμο με take limit';

  @override
  String get closeTwapCta => 'Κλείσιμο με TWAP';

  @override
  String get closeTwapMinutes => 'Διάρκεια (λεπτά, 5–10080)';

  @override
  String get trailingClose => 'Κλείσιμο';

  @override
  String get trailingFollowsLowBuys =>
      'Ακολουθεί το χαμηλό και αγοράζει όταν η τιμή ανέβει κατά την απόσταση trailing.';

  @override
  String get trailingFollowsHighSells =>
      'Ακολουθεί το υψηλό και πουλάει όταν η τιμή πέσει κατά την απόσταση trailing.';

  @override
  String get trailingDistance => 'Απόσταση trailing';

  @override
  String get trailingDistanceUsd => 'Απόσταση (USD)';

  @override
  String get trailingActivationPriceUsd => 'Τιμή ενεργοποίησης (USD)';

  @override
  String get trailingPlace => 'Καταχώριση trailing stop';

  @override
  String get hlOrdersEmpty =>
      'Δεν υπάρχουν εκκρεμείς εντολές.\nΟι εντολές που δεν εκτελούνται αμέσως εμφανίζονται εδώ.';

  @override
  String get hlOrdersStop => 'Stop';

  @override
  String get hlOrdersReduceOnly => 'Μόνο μείωση';

  @override
  String get hlOrdersTrailingStopMarket => 'Trailing stop market';

  @override
  String get hlNoHistoryYet => 'Δεν υπάρχει ιστορικό ακόμα';

  @override
  String get hlClosePosition => 'Κλείσιμο θέσης';

  @override
  String get hlLongsPayShorts => 'Τα long πληρώνουν τα short';

  @override
  String get hlShortsPayLongs => 'Τα short πληρώνουν τα long';

  @override
  String get hlChartEntry => 'Είσοδος';

  @override
  String get hlChartLiq => 'Ρευστ.';

  @override
  String hlChartYourEntry(String price) {
    return 'Είσοδός σου $price';
  }

  @override
  String hlChartLiquidationCaption(String price) {
    return 'Ρευστοποίηση $price';
  }

  @override
  String get hlPositionYouPutIn => 'Επένδυσες';

  @override
  String hlPositionLeverage(String leverage) {
    return 'Μόχλευση ${leverage}x';
  }

  @override
  String get hlPositionNoLeverage => 'Χωρίς μόχλευση';

  @override
  String hlPositionWorthNow(String amount) {
    return 'Αξία τώρα $amount';
  }

  @override
  String hlPositionProfit(String amount, String percent) {
    return 'Κέρδος $amount ($percent)';
  }

  @override
  String hlPositionLoss(String amount, String percent) {
    return 'Ζημιά $amount ($percent)';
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
  String get hlBuyLimit => 'Όριο αγοράς';

  @override
  String get hlSellLimit => 'Όριο πώλησης';

  @override
  String get hlOrderBookUnavailable => 'Το βιβλίο εντολών δεν είναι διαθέσιμο';

  @override
  String get hlOrderBook => 'Βιβλίο εντολών';

  @override
  String get hlEmptyBook => 'Κενό βιβλίο';

  @override
  String get hlSpread => 'Spread';

  @override
  String get hlRecentTrades => 'Πρόσφατες συναλλαγές';

  @override
  String get hlWaitingNextTrade => 'Αναμονή για την επόμενη συναλλαγή';

  @override
  String get hlMark => 'Mark';

  @override
  String get hlOpenInterest => 'Ανοιχτές θέσεις (OI)';

  @override
  String get hlFunding => 'Funding';

  @override
  String hlChartBoughtSize(String size) {
    return 'Αγορά $size';
  }

  @override
  String hlChartSoldSize(String size) {
    return 'Πώληση $size';
  }

  @override
  String get hlChartYouTraded => 'Συναλλάχθηκες εδώ';

  @override
  String get hlChartYouBought => 'Αγόρασες εδώ';

  @override
  String get hlChartYouSold => 'Πούλησες εδώ';

  @override
  String hlChartOpenedLong(String size) {
    return 'Άνοιγμα long $size';
  }

  @override
  String hlChartOpenedShort(String size) {
    return 'Άνοιγμα short $size';
  }

  @override
  String hlChartAddedLong(String size) {
    return 'Προσθήκη σε long $size';
  }

  @override
  String hlChartAddedShort(String size) {
    return 'Προσθήκη σε short $size';
  }

  @override
  String hlChartReducedLong(String size) {
    return 'Μείωση long $size';
  }

  @override
  String hlChartReducedShort(String size) {
    return 'Μείωση short $size';
  }

  @override
  String hlChartClosedLong(String size) {
    return 'Κλείσιμο long $size';
  }

  @override
  String hlChartClosedShort(String size) {
    return 'Κλείσιμο short $size';
  }

  @override
  String hlChartFlippedLong(String size) {
    return 'Αλλαγή σε long $size';
  }

  @override
  String hlChartFlippedShort(String size) {
    return 'Αλλαγή σε short $size';
  }

  @override
  String hlChartLiquidatedSize(String size) {
    return 'Ρευστοποίηση $size';
  }

  @override
  String get hlChartYouWentLong => 'Άνοιξες long εδώ';

  @override
  String get hlChartYouWentShort => 'Άνοιξες short εδώ';

  @override
  String get hlChartYouClosedHere => 'Έκλεισες εδώ';

  @override
  String get hlWithdrawalsUnavailable =>
      'Οι αναλήψεις δεν είναι προσωρινά διαθέσιμες. Δοκίμασε αργότερα.';

  @override
  String get hlNoMarketsNow =>
      'Δεν υπάρχουν αγορές για εμφάνιση αυτή τη στιγμή';

  @override
  String hlChartFillTitle(String action, String coin, String price) {
    return '$action$coin στα $price';
  }

  @override
  String get ledgerSummaryOrder => 'Εντολή';

  @override
  String get ledgerSummaryReduceOnly => 'Μόνο μείωση';

  @override
  String get ledgerSummaryTrailingDistance => 'Απόσταση trailing';

  @override
  String get ledgerSummaryActivation => 'Ενεργοποίηση';

  @override
  String get ledgerSummaryImmediately => 'Αμέσως';

  @override
  String get ledgerSummaryActivationFeeMax =>
      'Χρέωση ενεργοποίησης δικτύου (μέγιστη)';

  @override
  String get ledgerActionMakeFundsAvailable => 'Διάθεση κεφαλαίων για ανάληψη';

  @override
  String get ledgerActionWithdrawToBitcoin =>
      'Ανάληψη στο πορτοφόλι Bitcoin του Ledger σου';

  @override
  String ledgerTrailingStopSubtitle(String side, String size) {
    return '$side · Trailing stop · $size';
  }

  @override
  String get ledgerFiveMinuteMarkets => 'Αγορές 5 λεπτών';

  @override
  String get builderSetAmount => 'Ορισμός ποσού';

  @override
  String get builderOrderNotPlaced => 'Η εντολή δεν καταχωρήθηκε.';

  @override
  String get builderBetNotPlaced => 'Η πρόβλεψη δεν καταχωρήθηκε.';

  @override
  String get builderMarketGone => 'Αυτή η αγορά δεν είναι πλέον διαθέσιμη.';

  @override
  String get builderStepBuild => 'Δημιουργία χαρτοφυλακίου';

  @override
  String get builderStepAmounts => 'Ορισμός ποσών';

  @override
  String get builderStepReview => 'Έλεγχος και καταχώριση';

  @override
  String get builderClearSearch => 'Εκκαθάριση αναζήτησης';

  @override
  String get builderSearchCoinsStocks => 'Αναζήτηση νομισμάτων και μετοχών';

  @override
  String get builderNoMarketsNow => 'Δεν υπάρχουν αγορές αυτή τη στιγμή.';

  @override
  String get builderNoMarketsFound => 'Δεν βρέθηκαν αγορές.';

  @override
  String get builderMarketsLoadFailed =>
      'Δεν ήταν δυνατή η φόρτωση των αγορών. Δοκίμασε αργότερα.';

  @override
  String get builderSelectMarkets => 'Επιλογή αγορών';

  @override
  String builderContinueSelected(int count) {
    return 'Συνέχεια · $count επιλεγμένες';
  }

  @override
  String get builderChooseMarkets =>
      'Διάλεξε αγορές για να δημιουργήσεις το χαρτοφυλάκιό σου.';

  @override
  String get builderReviewPortfolio => 'Έλεγχος χαρτοφυλακίου';

  @override
  String builderEditAmountSemantics(String amount) {
    return 'Επεξεργασία ποσού, $amount';
  }

  @override
  String builderBuySpot(String coin) {
    return 'Αγορά $coin · Spot';
  }

  @override
  String get builderRemoveMarket => 'Αφαίρεση αγοράς';

  @override
  String builderFailedCount(int count) {
    return '$count απέτυχαν. Δες λεπτομέρειες παραπάνω.';
  }

  @override
  String get builderAllPlaced => 'Όλα καταχωρήθηκαν.';

  @override
  String builderAddToContinue(String amount) {
    return 'Πρόσθεσε $amount για να συνεχίσεις.';
  }

  @override
  String builderPlacingProgress(int done, int total) {
    return 'Καταχώριση $done από $total';
  }

  @override
  String builderDoneOfTotal(int done, int total) {
    return '$done από $total';
  }

  @override
  String builderDepositTo(String pool) {
    return 'Κατάθεση σε $pool';
  }

  @override
  String builderPlacePredictions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Καταχώριση $count προβλέψεων',
      one: 'Καταχώριση 1 πρόβλεψης',
    );
    return '$_temp0';
  }

  @override
  String builderPlaceOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Καταχώριση $count εντολών',
      one: 'Καταχώριση 1 εντολής',
    );
    return '$_temp0';
  }

  @override
  String builderAvailableIn(String amount, String pool) {
    return '$amount διαθέσιμα σε $pool';
  }

  @override
  String get importEnterXpub => 'Βάλε ένα xPub';

  @override
  String get importInvalidXpub =>
      'Μη έγκυρη μορφή εκτεταμένου δημόσιου κλειδιού';

  @override
  String importAlreadyImported(String name) {
    return 'Αυτό το πορτοφόλι έχει ήδη εισαχθεί ως \"$name\"';
  }

  @override
  String get importEnterAddress => 'Βάλε μια διεύθυνση Bitcoin';

  @override
  String get importInvalidAddress => 'Μη έγκυρη μορφή διεύθυνσης Bitcoin';

  @override
  String get pdfNotTaxShort =>
      'Δεν είναι φορολογικό έγγραφο. Μόνο για προσωπικό προσανατολισμό.';

  @override
  String pdfPage(String number) {
    return 'Σελίδα $number';
  }

  @override
  String pdfPageOf(String number, String count) {
    return 'Σελίδα $number από $count';
  }

  @override
  String get pdfTotalReceived => 'Σύνολο ληφθέντων';

  @override
  String get pdfTotalSent => 'Σύνολο απεσταλμένων';

  @override
  String get pdfNetFlow => 'Καθαρή ροή';

  @override
  String get pdfOpeningBalance => 'Υπόλοιπο έναρξης';

  @override
  String pdfBefore(String date) {
    return 'Πριν από $date';
  }

  @override
  String get pdfStartOfHistory => 'Αρχή ιστορικού';

  @override
  String get pdfClosingBalance => 'Υπόλοιπο λήξης';

  @override
  String get pdfOpeningPlusNet => 'Υπόλοιπο έναρξης συν καθαρή ροή';

  @override
  String get pdfFeesPaid => 'Χρεώσεις που πληρώθηκαν';

  @override
  String pdfPlusVenueFees(String amount) {
    return 'Συν $amount χρεώσεις πλατφορμών';
  }

  @override
  String get pdfInvestingRealizedPnl =>
      'Πραγματοποιημένο κέρδος/ζημιά Επενδύσεων';

  @override
  String get pdfPredictionsNet => 'Καθαρό αποτέλεσμα Προβλέψεων';

  @override
  String get pdfSellsClaimsMinusBets =>
      'Πωλήσεις και εισπράξεις μείον προβλέψεις';

  @override
  String get pdfPredictionsClaimed => 'Εισπράξεις προβλέψεων';

  @override
  String pdfPlacedInBets(String amount) {
    return '$amount σε προβλέψεις';
  }

  @override
  String get pdfLargestTransaction => 'Μεγαλύτερη συναλλαγή';

  @override
  String get pdfSummary => 'Σύνοψη';

  @override
  String get pdfSummaryDesc =>
      'Σύνολα περιόδου, υπόλοιπα, χρεώσεις και πραγματοποιημένα αποτελέσματα';

  @override
  String get pdfYearlyBreakdown => 'Ανάλυση ανά έτος';

  @override
  String get pdfYearlyDesc => 'Ετήσια και τριμηνιαία σύνολα ανά κατηγορία';

  @override
  String get pdfPortfolioOverview => 'Επισκόπηση χαρτοφυλακίου';

  @override
  String get pdfPortfolioDesc => 'Κατανομή πορτοφολιών και τύπων συναλλαγών';

  @override
  String get pdfActivityAnalysis => 'Ανάλυση δραστηριότητας';

  @override
  String get pdfActivityDesc => 'Μοτίβα όγκου και βασικοί δείκτες';

  @override
  String get pdfActivityLedger => 'Μητρώο δραστηριότητας';

  @override
  String get pdfLedgerDesc =>
      'Πίνακες ανά πλατφόρμα με κάθε εγγραφή της περιόδου';

  @override
  String get pdfActivityReport => 'Αναφορά δραστηριότητας';

  @override
  String pdfPeriodRange(String from, String to) {
    return '$from έως $to';
  }

  @override
  String get pdfGenerated => 'Δημιουργήθηκε';

  @override
  String get pdfWallets => 'Πορτοφόλια';

  @override
  String get pdfTransactions => 'Συναλλαγές';

  @override
  String get pdfDays => 'Ημέρες';

  @override
  String get pdfBtcPrice => 'Τιμή BTC';

  @override
  String get pdfExecutiveSummary => 'Συνοπτική παρουσίαση';

  @override
  String get pdfContents => 'Περιεχόμενα';

  @override
  String pdfCoversOne(String venue) {
    return 'Καλύπτει: $venue.';
  }

  @override
  String pdfCoversMany(String list, String last) {
    return 'Καλύπτει: $list και $last.';
  }

  @override
  String get pdfYear => 'Έτος';

  @override
  String get pdfReceived => 'Ληφθέντα';

  @override
  String get pdfReceivedUsd => 'Ληφθέντα (USD)';

  @override
  String get pdfSent => 'Απεσταλμένα';

  @override
  String get pdfSentUsd => 'Απεσταλμένα (USD)';

  @override
  String get pdfTxs => 'Συναλλ.';

  @override
  String get pdfCategory => 'Κατηγορία';

  @override
  String get pdfValueUsd => 'Αξία (USD)';

  @override
  String get pdfShare => 'Μερίδιο';

  @override
  String get pdfAnnualSummary => 'Ετήσια σύνοψη';

  @override
  String pdfQuarterlyBreakdown(String year) {
    return 'Ανάλυση ανά τρίμηνο ($year)';
  }

  @override
  String get pdfCategoryBreakdown => 'Ανάλυση ανά κατηγορία';

  @override
  String get pdfNotTaxTitle => 'Δεν είναι φορολογικό έγγραφο';

  @override
  String get pdfTaxAdvice =>
      'Συμβουλέψου έναν πιστοποιημένο φοροτεχνικό για καθοδήγηση σχετικά με τις υποχρεώσεις δήλωσης στη χώρα σου. Οι αξίες συναλλαγών που εμφανίζονται μπορεί να μην αντιστοιχούν στην ακριβή αξία σε fiat τη στιγμή κάθε συναλλαγής.';

  @override
  String get pdfNoActivity => 'Καμία δραστηριότητα';

  @override
  String get pdfNet => 'Καθαρό';

  @override
  String get pdfWallet => 'Πορτοφόλι';

  @override
  String pdfAsOf(String date) {
    return 'Στις $date';
  }

  @override
  String get pdfWalletAllocation => 'Κατανομή πορτοφολιών';

  @override
  String get pdfTransactionTypes => 'Τύποι συναλλαγών';

  @override
  String get pdfWalletBreakdown => 'Ανάλυση ανά πορτοφόλι';

  @override
  String get pdfType => 'Τύπος';

  @override
  String get pdfBalance => 'Υπόλοιπο';

  @override
  String get pdfAllocation => 'Κατανομή';

  @override
  String get pdfWalletTracked => 'Σε παρακολούθηση';

  @override
  String get pdfWalletHardware => 'Υλικού';

  @override
  String get pdfWalletWatchOnly => 'Μόνο παρακολούθηση';

  @override
  String get pdfWalletStandard => 'Κανονικό';

  @override
  String get pdfKeyMetrics => 'Βασικοί δείκτες';

  @override
  String get pdfMostActiveWallet => 'Πιο ενεργό πορτοφόλι';

  @override
  String get pdfMostActiveMonth => 'Πιο ενεργός μήνας';

  @override
  String get pdfLargestReceive => 'Μεγαλύτερη λήψη';

  @override
  String get pdfLargestSend => 'Μεγαλύτερη αποστολή';

  @override
  String get pdfMedianTx => 'Διάμεσο μέγεθος συναλλαγής';

  @override
  String get pdfActiveMonths => 'Ενεργοί μήνες';

  @override
  String get pdfActivityByDay => 'Δραστηριότητα ανά ημέρα';

  @override
  String pdfLedgerIntro(String from, String to) {
    return '$from έως $to. Οι εντολές ανταλλαγής και τράπεζας δείχνουν και τα δύο στοιχεία. Οι μεταφορές διακανονισμού τους εμφανίζονται ξεχωριστά.';
  }

  @override
  String get pdfLedgerContinued => 'Μητρώο δραστηριότητας (συνέχεια)';

  @override
  String get pdfDate => 'Ημερομηνία';

  @override
  String get pdfMarket => 'Αγορά';

  @override
  String get pdfDetails => 'Λεπτομέρειες';

  @override
  String get pdfAmountUsd => 'Ποσό (USD)';

  @override
  String get pdfAmount => 'Ποσό';

  @override
  String get pdfRealizedPnl => 'Πραγματοποιημένο κέρδος/ζημιά';

  @override
  String get pdfFiatUsd => 'Fiat (USD)';

  @override
  String get pdfFee => 'Χρέωση';

  @override
  String get pdfStatus => 'Κατάσταση';

  @override
  String get pdfNoBalanceData => 'Δεν υπάρχουν δεδομένα υπολοίπου';

  @override
  String get pdfWeekdaysShort => 'Δευ,Τρί,Τετ,Πέμ,Παρ,Σάβ,Κυρ';

  @override
  String get pdfVenueInvesting => 'Επενδύσεις (Hyperliquid)';

  @override
  String get pdfVenuePredictions => 'Προβλέψεις (Polymarket)';

  @override
  String get pdfOther => 'Άλλα';

  @override
  String pdfRowSent(String rail) {
    return 'Αποστολή $rail';
  }

  @override
  String pdfRowReceived(String rail) {
    return 'Λήψη $rail';
  }

  @override
  String pdfRowPurchase(String provider) {
    return 'Αγορά $provider';
  }

  @override
  String pdfRowSwap(String provider) {
    return 'Ανταλλαγή $provider';
  }

  @override
  String get pdfRowUnclaimedDeposit => 'Μη εισπραγμένη κατάθεση';

  @override
  String get pdfRowBankPurchase => 'Αγορά μέσω τράπεζας';

  @override
  String get pdfRowBankWithdrawal => 'Ανάληψη σε τράπεζα';

  @override
  String get pdfRowBitcoinDeposit => 'Κατάθεση Bitcoin';

  @override
  String get pdfRowPredictionsReceived => 'Λήψη Προβλέψεων';

  @override
  String get pdfRowPredictionsDeposit => 'Κατάθεση Προβλέψεων';

  @override
  String get pdfRowPredictionsWithdrawal => 'Ανάληψη Προβλέψεων';

  @override
  String get pdfRowPredictionsBuy => 'Αγορά Προβλέψεων';

  @override
  String get pdfRowPredictionsSell => 'Πώληση Προβλέψεων';

  @override
  String get pdfRowPredictionsClaim => 'Είσπραξη Προβλέψεων';

  @override
  String get pdfCatExchange => 'Ανταλλαγή';

  @override
  String get pdfStatusConfirmed => 'Επιβεβαιωμένη';

  @override
  String get pdfStatusPending => 'Σε εκκρεμότητα';

  @override
  String get pdfStatusUnclaimed => 'Μη εισπραγμένη';

  @override
  String get pdfStatusCompleted => 'Ολοκληρώθηκε';

  @override
  String get pdfStatusFilled => 'Εκτελέστηκε';

  @override
  String get pdfStatusFailed => 'Απέτυχε';

  @override
  String pdfFillsFees(int count, String fees) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count εκτελέσεις',
      one: '1 εκτέλεση',
    );
    return '$_temp0, χρεώσεις $fees';
  }

  @override
  String pdfEntriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count εγγραφές',
      one: '1 εγγραφή',
    );
    return '$_temp0';
  }

  @override
  String pdfBtcPriceSuffix(String price) {
    return '. Τιμή BTC $price';
  }

  @override
  String pdfTxCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count συναλλαγές',
      one: '1 συναλλαγή',
    );
    return '$_temp0';
  }

  @override
  String pdfEntriesNet(String entries, String net) {
    return '$entries, καθαρό $net';
  }

  @override
  String get pdfDisclaimer =>
      'Αυτή η αναφορά είναι μόνο για προσωπικό προσανατολισμό. Δεν είναι φορολογικό έγγραφο και μπορεί να είναι ελλιπής ή ανακριβής.';

  @override
  String pdfShareSubject(String disclaimer) {
    return 'Αναφορά δραστηριότητας kute. $disclaimer';
  }

  @override
  String get hlChartRangeMax => 'Μέγ.';

  @override
  String get hlBookPrice => 'Τιμή';

  @override
  String get hlBookSize => 'Μέγεθος';

  @override
  String get hl24hHigh => 'Υψηλό 24ω';

  @override
  String get hl24hLow => 'Χαμηλό 24ω';

  @override
  String get hl24hVolume => 'Όγκος 24ω';

  @override
  String hlFundingIn(int minutes) {
    return 'σε $minutesλ';
  }

  @override
  String hlFundingRateLine(String payer, String hourly, String annual) {
    return '$payer $hourly/ώρα (≈ $annual ετησίως)';
  }

  @override
  String get chartIndFundingNote => 'Πληρωμές μεταξύ long και short';

  @override
  String chartFundingNow(String hourly, String annual, String countdown) {
    return '$hourly/ώρα (≈ $annual ετησίως) · $countdown';
  }

  @override
  String chartFundingCumulative(String value) {
    return 'Σωρευτικά $value';
  }

  @override
  String get chartFundingEmpty =>
      'Δεν υπάρχει funding για αυτές τις ημερομηνίες';

  @override
  String get chartFundingError => 'Δεν ήταν δυνατή η φόρτωση του funding';

  @override
  String get hlWideSpreadAck =>
      'Καταλαβαίνω ότι αυτή η αγορά έχει πολύ μεγάλο spread αυτή τη στιγμή.';

  @override
  String hlTwapOver(String size, int minutes) {
    return 'TWAP · $size σε $minutesλ';
  }

  @override
  String get ledgerNoPositionsYet => 'Δεν υπάρχουν θέσεις ακόμα';

  @override
  String get pdfFooterTagline => 'kute. Πορτοφόλι Bitcoin αυτοφύλαξης.';

  @override
  String get psbtShareText => 'Υπόγραψε αυτή τη συναλλαγή';

  @override
  String get usdSendAddressUnsupported =>
      'Δεν μπορούν να σταλούν Δολάρια σε αυτή τη διεύθυνση.';

  @override
  String get usdSendConvertedFromDollars => 'Μετατροπή από τα δολάριά σου';

  @override
  String get polyPillTrending => 'Τάσεις';

  @override
  String get polyPillBreaking => 'Έκτακτα';

  @override
  String get polyPillNew => 'Νέα';

  @override
  String get polyPillLive => 'Live';

  @override
  String get polyPillPolitics => 'Πολιτική';

  @override
  String get polyPillSports => 'Αθλητικά';

  @override
  String get polyPillCrypto => 'Crypto';

  @override
  String get polyPillEconomy => 'Οικονομία';

  @override
  String get polyPillWorld => 'Κόσμος';

  @override
  String get polyPillMore => 'Περισσότερα';

  @override
  String get polySubAll => 'Όλα';

  @override
  String get polySub5m => '5 λεπτά';

  @override
  String get polySub15m => '15 λεπτά';

  @override
  String get polySub1h => '1 ώρα';

  @override
  String get polySub4h => '4 ώρες';

  @override
  String get polySubDaily => 'Ημερήσιες';

  @override
  String get polySubWeekly => 'Εβδομαδιαίες';

  @override
  String get polySubMonthly => 'Μηνιαίες';

  @override
  String get polySubYearly => 'Ετήσιες';

  @override
  String get polySubPreMarket => 'Pre-Market';

  @override
  String get polySubFutures => 'Futures';

  @override
  String get polySubFinance => 'Οικονομικά';

  @override
  String get polyPillEsports => 'Esports';

  @override
  String get polyPillGeopolitics => 'Γεωπολιτική';

  @override
  String get polyPillTech => 'Τεχνολογία';

  @override
  String get polyPillCulture => 'Πολιτισμός';

  @override
  String get polyPillWeather => 'Καιρός';

  @override
  String get polyPillMentions => 'Αναφορές';

  @override
  String get polyPillElections => 'Εκλογές';

  @override
  String get polyPillArt => 'Τέχνη';

  @override
  String get polySubTargets => 'Στόχοι';

  @override
  String get polySubInstitutions => 'Θεσμοί';

  @override
  String get polySubIndustry => 'Κλάδος';

  @override
  String get polySubProtocolMetrics => 'Δείκτες πρωτοκόλλων';

  @override
  String get polySubStocks => 'Μετοχές';

  @override
  String get polySubEarnings => 'Αποτελέσματα';

  @override
  String get polySubIndices => 'Δείκτες';

  @override
  String get polySubCommodities => 'Εμπορεύματα';

  @override
  String get polySubForex => 'Forex';

  @override
  String get polySubPrivates => 'Ιδιωτικές';

  @override
  String get polySubAcquisitions => 'Εξαγορές';

  @override
  String get polySubIpos => 'IPO';

  @override
  String get polySubFedRates => 'Επιτόκια Fed';

  @override
  String get polySubPredictionMarkets => 'Αγορές προβλέψεων';

  @override
  String get polySubTreasuries => 'Κρατικά ομόλογα';

  @override
  String get polySubKpis => 'KPI';

  @override
  String get polySubTemperature => 'Θερμοκρασία';

  @override
  String get polySubPrecipitation => 'Βροχόπτωση';

  @override
  String get polySubDrought => 'Ξηρασία';

  @override
  String get polySubGlobal => 'Παγκόσμια';

  @override
  String get polySubTornadoes => 'Ανεμοστρόβιλοι';

  @override
  String get polySubHurricanes => 'Τυφώνες';

  @override
  String get polySubEarthquakes => 'Σεισμοί';

  @override
  String get polySubVolcanoes => 'Ηφαίστεια';

  @override
  String get polySubPandemics => 'Πανδημίες';

  @override
  String get polySportSoccer => 'Ποδόσφαιρο';

  @override
  String get polySportTennis => 'Τένις';

  @override
  String get polySportCricket => 'Κρίκετ';

  @override
  String get polySportBasketball => 'Μπάσκετ';

  @override
  String get polySportBaseball => 'Μπέιζμπολ';

  @override
  String get polySportFootball => 'Αμερικανικό ποδόσφαιρο';

  @override
  String get polySportHockey => 'Χόκεϊ';

  @override
  String get polySportRugby => 'Ράγκμπι';

  @override
  String get polySportTableTennis => 'Πινγκ πονγκ';

  @override
  String get polySportDarts => 'Βελάκια';

  @override
  String get polySportVolleyball => 'Βόλεϊ';

  @override
  String get polySportHandball => 'Χάντμπολ';

  @override
  String get polySportGolf => 'Γκολφ';

  @override
  String get polySportCombat => 'Μάχιμα';

  @override
  String get polySportMotorsports => 'Μηχανοκίνητα';

  @override
  String get polySportCycling => 'Ποδηλασία';

  @override
  String get polySportChess => 'Σκάκι';

  @override
  String get polyDayTomorrow => 'Αύριο';

  @override
  String get polyMoreTitle => 'Όλες οι κατηγορίες';

  @override
  String get polyStatsTitle => 'Στατιστικά';

  @override
  String get polyStatEnds => 'Λήγει';

  @override
  String get polyStatEnded => 'Έληξε';

  @override
  String get polyRulesAndResolution => 'Κανόνες και επίλυση';

  @override
  String polyCardMoveToday(String move) {
    return '$move σήμερα';
  }

  @override
  String polyCardMoreOutcomes(int count) {
    return '+$count ακόμα';
  }

  @override
  String polyCardMarkets(int count) {
    return '$count αγορές';
  }

  @override
  String polyCardVolume(String amount) {
    return 'Όγκος $amount';
  }

  @override
  String get polyCountSoFar => 'Μέτρηση μέχρι τώρα';

  @override
  String get polyCountNow => 'Τώρα';

  @override
  String get polyMapRepublican => 'Ρεπουμπλικανοί';

  @override
  String get polyMapDemocratic => 'Δημοκρατικοί';

  @override
  String get polyMapIndependent => 'Ανεξάρτητοι';

  @override
  String get polyMapNotRepublican => 'Όχι Ρεπουμπλικανοί';

  @override
  String get polyMapNotDemocratic => 'Όχι Δημοκρατικοί';

  @override
  String polyMapRepublicansFavoured(int count, int total) {
    return 'Οι Ρεπουμπλικανοί προηγούνται σε $count από $total πολιτείες';
  }

  @override
  String polyMapDemocratsFavoured(int count, int total) {
    return 'Οι Δημοκρατικοί προηγούνται σε $count από $total πολιτείες';
  }

  @override
  String polyMapYesLeads(int count, int total) {
    return 'Το «Ναι» προηγείται σε $count από $total πολιτείες';
  }

  @override
  String get polyMapNoMarket => 'Καμία ανοιχτή αγορά';

  @override
  String get polyMapChanceOfYes => 'Πιθανότητα για «Ναι»';

  @override
  String get polyMapTapToBuild =>
      'Πάτησε τις πολιτείες για να φτιάξεις τον χάρτη σου';

  @override
  String get polyMapMostLikely => 'Πιθανότερος χάρτης';

  @override
  String get polyMapYourMap => 'Ο χάρτης σου';

  @override
  String get polyMapNoSuchMap => 'Καμία αγορά για αυτόν τον χάρτη';

  @override
  String get polyMapBackToMostLikely => 'Πίσω στον πιθανότερο χάρτη';

  @override
  String polyMapStatePick(String state, String side) {
    return '$state: $side στον χάρτη σου';
  }

  @override
  String get polyPillWatchlist => 'Λίστα παρακολούθησης';

  @override
  String get polyWatchlistAdd => 'Προσθήκη στη λίστα παρακολούθησης';

  @override
  String get polyWatchlistRemove => 'Αφαίρεση από τη λίστα παρακολούθησης';

  @override
  String get hlWatchlistCreate => 'Δημιουργία λίστας παρακολούθησης';

  @override
  String get hlWatchlistCreateHint =>
      'Επιλέξτε τις αγορές που παρακολουθείτε. Οι Επενδύσεις θα ανοίγουν σε αυτές.';

  @override
  String get livestreamInMiniPlayer => 'Παίζει στο μίνι πρόγραμμα αναπαραγωγής';

  @override
  String polyLivePossession(String team) {
    return 'Μπάλα: $team';
  }

  @override
  String get polyMomentumTitle => 'Δυναμική';

  @override
  String polyPressureLabel(String team) {
    return 'Πίεση: $team';
  }

  @override
  String polyPressureCaption(String points, String minutes) {
    return 'Βάσει μόνο των τιμών της αγοράς: η πιθανότητα νίκης ανέβηκε $points μονάδες σε $minutes λεπτά χωρίς αλλαγή στο σκορ.';
  }

  @override
  String polyPressureCaptionTotals(String points, String minutes) {
    return 'Βάσει μόνο των τιμών της αγοράς: η πιθανότητα νίκης ανέβηκε $points μονάδες σε $minutes λεπτά χωρίς αλλαγή στο σκορ, και η τιμή του Over ανεβαίνει επίσης.';
  }

  @override
  String polyMapsEarlier(String score) {
    return 'Προηγούμενοι χάρτες $score';
  }

  @override
  String get polyGameMoneyline => 'Νικητής';

  @override
  String get polyGameSpread => 'Χάντικαπ';

  @override
  String get polyGameTotal => 'Σύνολο';

  @override
  String get polyMoreMarkets => 'Περισσότερες αγορές';

  @override
  String get polyGroupHalves => 'Ημίχρονα';

  @override
  String get polyGroupQuarters => 'Περίοδοι';

  @override
  String get polySubStreams => 'Μεταδόσεις';

  @override
  String polyGameInPlayDelay(String seconds) {
    return 'Όσο ο αγώνας είναι σε εξέλιξη, οι εντολές περιμένουν $secondsδ πριν φτάσουν στο βιβλίο εντολών.';
  }

  @override
  String get polyMarkerGoal => 'Γκολ';

  @override
  String get polyMarkerTouchdown => 'TD';

  @override
  String get polyMarkerFieldGoal => 'FG';

  @override
  String get polyMarkerScore => 'Σκορ';

  @override
  String get polyMarkerCorrection => 'Διόρθωση σκορ';

  @override
  String get polyMarkerFinal => 'Τελικό';

  @override
  String polyMarkerFinalOn(String date) {
    return 'Τελικό · $date';
  }

  @override
  String polyKickoffToday(String time) {
    return 'Σήμερα $time';
  }

  @override
  String polyKickoffTomorrow(String time) {
    return 'Αύριο $time';
  }

  @override
  String polyPosEndsTodayAt(String time) {
    return 'Λήγει σήμερα στις $time';
  }

  @override
  String polyPosEndsTomorrowAt(String time) {
    return 'Λήγει αύριο στις $time';
  }

  @override
  String polyKickoffStartsInMinutes(int minutes) {
    return 'Ξεκινά σε $minutes λεπτά';
  }

  @override
  String get polyMarkerHalfTime => 'Ημίχρονο';

  @override
  String get polyMarkerSecondHalf => '2ο ημίχρονο';

  @override
  String get polyMarkerFullTime => 'Τέλος αγώνα';

  @override
  String polyMarkerSet(String number) {
    return 'Σετ $number';
  }

  @override
  String polyMarkerMap(String number) {
    return 'Χάρτης $number';
  }

  @override
  String polyMarkerMapWon(String number) {
    return 'Χάρτης $number: νίκη';
  }

  @override
  String polyMarkerMapWonBy(String number, String team) {
    return 'Χάρτης $number: $team';
  }

  @override
  String polyMarkerApprox(String label) {
    return '$label (κατά προσέγγιση ώρα)';
  }

  @override
  String get livestreamMiniPlayer => 'Μίνι πρόγραμμα αναπαραγωγής';

  @override
  String livestreamOnHost(String host) {
    return 'Ζωντανά στο $host';
  }

  @override
  String livestreamNowPlaying(String title) {
    return 'Παίζει τώρα: $title';
  }

  @override
  String get hlPillTrending => 'Τάσεις';

  @override
  String get hlKindAll => 'Όλα';

  @override
  String get comboCombineTitle => 'Συνδυασμός σε μία πρόβλεψη';

  @override
  String get comboCombineSubtitle =>
      'Ένα ποσό. Κάθε σκέλος πρέπει να κερδίσει, για μεγαλύτερη πληρωμή.';

  @override
  String get comboStake => 'Ποσό';

  @override
  String get comboGettingPrice => 'Λήψη τιμής';

  @override
  String get comboPaysIfAllWin => 'Πληρώνει αν κερδίσουν όλα τα σκέλη';

  @override
  String get comboMultiplier => 'Πολλαπλασιαστής';

  @override
  String comboPriceValidFor(int seconds) {
    return 'Η τιμή ισχύει για $secondsδ';
  }

  @override
  String get comboRefreshingPrice => 'Ανανέωση τιμής';

  @override
  String get comboGetNewPrice => 'Νέα τιμή';

  @override
  String get comboNoPrice =>
      'Δεν υπάρχει τιμή για αυτό το combo αυτή τη στιγμή. Δοκίμασε άλλο ποσό ή άλλα σκέλη.';

  @override
  String get comboPriceFailed => 'Δεν ήταν δυνατή η λήψη τιμής. Δοκίμασε ξανά.';

  @override
  String get comboTooManyPrices =>
      'Ζητήθηκαν πάρα πολλές τιμές. Περίμενε ένα λεπτό και δοκίμασε ξανά.';

  @override
  String get comboPlace => 'Καταχώριση combo';

  @override
  String get comboPlaced => 'Το combo καταχωρήθηκε';

  @override
  String comboPlacedBody(String amount) {
    return 'Πληρώνει $amount αν κερδίσουν όλα τα σκέλη.';
  }

  @override
  String get comboSettling =>
      'Το combo σου διακανονίζεται. Θα συνεχίσουμε να ελέγχουμε.';

  @override
  String get comboDeclined =>
      'Η τιμή αποσύρθηκε πριν εκτελεστεί το combo σου. Δεν ξοδεύτηκε τίποτα.';

  @override
  String get comboPriceChanged =>
      'Η τιμή άλλαξε. Έλεγξε τη νέα τιμή και επιβεβαίωσε ξανά.';

  @override
  String get comboStillSettling =>
      'Ένα προηγούμενο combo διακανονίζεται ακόμα. Δοκίμασε ξανά σε λίγο.';

  @override
  String comboLegsLabel(int count) {
    return 'Combo · $count σκέλη';
  }

  @override
  String stepUpReasonCombo(int count) {
    return 'Επιβεβαίωσε το combo σου με $count σκέλη';
  }

  @override
  String get stepUpReasonComboClose => 'Επιβεβαίωσε το κλείσιμο του combo σου';

  @override
  String get combosTitle => 'Combo';

  @override
  String get comboPotentialPayout => 'Πιθανή πληρωμή';

  @override
  String get comboEstimatedValue => 'Εκτ. αξία';

  @override
  String get comboEstimateNote =>
      'Εκτίμηση από τις τιμές των σκελών. Η ακριβής τιμή εμφανίζεται όταν κλείσεις.';

  @override
  String comboLegsSettled(int settled, int total) {
    return '$settled από $total σκέλη διακανονίστηκαν';
  }

  @override
  String get comboLegWon => 'Κέρδισε';

  @override
  String get comboLegLost => 'Έχασε';

  @override
  String get comboLegOpen => 'Ανοιχτό';

  @override
  String get comboLegVoid => 'Άκυρο';

  @override
  String get comboLegs => 'Σκέλη';

  @override
  String get comboChartEstimate => 'Εκτιμώμενη αξία με τον χρόνο';

  @override
  String get comboChartUnavailable =>
      'Δεν υπάρχει ακόμα γράφημα για αυτό το combo';

  @override
  String get comboClose => 'Κλείσιμο combo';

  @override
  String comboCloseFor(String amount) {
    return 'Λαμβάνεις $amount';
  }

  @override
  String get comboCloseExact => 'Ακριβές ποσό μετά τις χρεώσεις';

  @override
  String comboClosed(String amount) {
    return 'Το combo έκλεισε για $amount';
  }

  @override
  String get comboNoBuyers =>
      'Κανείς δεν αγοράζει αυτό το combo αυτή τη στιγμή. Δοκίμασε αργότερα.';

  @override
  String comboClaim(String amount) {
    return 'Είσπραξη $amount';
  }

  @override
  String get comboLost => 'Αυτό το combo έχασε';

  @override
  String get hlOrdersEndedTitle => 'Τερματίστηκαν από το Hyperliquid';

  @override
  String get hlOrderEndedMargin =>
      'Ακυρώθηκε: δεν υπήρχε αρκετό περιθώριο για να μείνει ανοιχτή.';

  @override
  String get hlOrderEndedReduceOnly =>
      'Ακυρώθηκε: μπορούσε μόνο να μειώσει μια θέση που δεν υπάρχει πια.';

  @override
  String get hlOrderEndedSibling =>
      'Ακυρώθηκε: εκτελέστηκε το συνδεδεμένο take-profit ή stop-loss.';

  @override
  String get hlOrderEndedOiCap =>
      'Ακυρώθηκε: αυτή η αγορά έφτασε το όριο ανοιχτών θέσεων.';

  @override
  String get hlOrderEndedDelisted => 'Ακυρώθηκε: αυτή η αγορά αποσύρθηκε.';

  @override
  String get hlOrderEndedLiquidated => 'Ακυρώθηκε: η θέση ρευστοποιήθηκε.';

  @override
  String get hlOrderEndedSelfTrade =>
      'Ακυρώθηκε: θα συναλλασσόταν με άλλη δική σου εντολή.';

  @override
  String get hlOrderEndedScheduled => 'Ακυρώθηκε από προγραμματισμένη ακύρωση.';

  @override
  String get hlOrderEndedTriggered =>
      'Ενεργοποιήθηκε: η τιμή επιτεύχθηκε και η εντολή στάλθηκε.';

  @override
  String get hlOrderEndedRejected => 'Απορρίφθηκε από το Hyperliquid.';

  @override
  String get hlOrderEndedOther => 'Τερματίστηκε από το Hyperliquid.';

  @override
  String hlBannerFilled(String coin) {
    return 'Η εντολή $coin εκτελέστηκε';
  }

  @override
  String hlBannerTakeProfit(String coin) {
    return 'Ενεργοποιήθηκε το take-profit για $coin';
  }

  @override
  String hlBannerStopLoss(String coin) {
    return 'Ενεργοποιήθηκε το stop-loss για $coin';
  }

  @override
  String hlBannerTriggered(String coin) {
    return 'Στάλθηκε η εντολή ενεργοποίησης για $coin';
  }

  @override
  String hlBannerLiquidated(String coin) {
    return 'Η θέση σου σε $coin ρευστοποιήθηκε';
  }

  @override
  String hlBannerLiquidationRisk(String coin, String distance, String price) {
    return 'Το $coin απέχει $distance από την τιμή ρευστοποίησης ($price). Πρόσθεσε περιθώριο ή μείωσε τη θέση.';
  }

  @override
  String hlBannerFunding(String coin, String amount) {
    return 'Το funding του $coin είναι υψηλό: η θέση σου πληρώνει περίπου $amount την ημέρα.';
  }

  @override
  String hlBannerOrderCancelled(String coin, String reason) {
    return 'Εντολή $coin: $reason';
  }

  @override
  String hlNextFundingPay(String time, String amount) {
    return 'Επόμενο funding σε $time: πληρώνεις περίπου $amount';
  }

  @override
  String hlNextFundingReceive(String time, String amount) {
    return 'Επόμενο funding σε $time: λαμβάνεις περίπου $amount';
  }

  @override
  String hlMinutesShort(int count) {
    return '$count λεπτά';
  }

  @override
  String hlBannerTakeProfitNear(String coin, String distance, String price) {
    return 'Το $coin απέχει $distance από την τιμή take-profit ($price).';
  }

  @override
  String hlBannerStopLossNear(String coin, String distance, String price) {
    return 'Το $coin απέχει $distance από την τιμή stop-loss ($price).';
  }

  @override
  String get hlLayerPressure => 'Πίεση αγορών/πωλήσεων';

  @override
  String get hlLayerPressureNote =>
      'Μερίδιο αγορών και πωλήσεων τα τελευταία 5 λεπτά';

  @override
  String get hlLayerBigTrades => 'Μεγάλες συναλλαγές';

  @override
  String get hlLayerBigTradesNote =>
      'Ασυνήθιστα μεγάλες συναλλαγές από τότε που άνοιξες το γράφημα';

  @override
  String get hlLayerOi => 'Σήμα ανοιχτών θέσεων';

  @override
  String get hlLayerOiNote =>
      'Εμφανίζεται μετά από 10 λεπτά στο γράφημα, όταν κινείται απότομα';

  @override
  String get hlLayerCrowd => 'Επίπεδα Προβλέψεων';

  @override
  String get hlLayerCrowdNote =>
      'Πιθανότητες να φτάσει μια τιμή, από τις Προβλέψεις';

  @override
  String get hlLayerMacro => 'Ημερομηνίες Fed και πληθωρισμού';

  @override
  String get hlLayerMacroNote =>
      'Επόμενη απόφαση της Fed και έκθεση πληθωρισμού ΗΠΑ';

  @override
  String hlChartCrowdLevel(String percent, String date) {
    return '$percent έως $date';
  }

  @override
  String get hlChartFedDecision => 'Απόφαση Fed';

  @override
  String get hlChartUsInflation => 'Πληθωρισμός ΗΠΑ';

  @override
  String hlChartOiRising(String percent, int minutes) {
    return 'Οι ανοιχτές θέσεις αυξάνονται: $percent σε $minutes λεπτά';
  }

  @override
  String hlChartOiFalling(String percent, int minutes) {
    return 'Οι ανοιχτές θέσεις μειώνονται: $percent σε $minutes λεπτά';
  }

  @override
  String get hlMarginAdd => 'Προσθήκη περιθωρίου';

  @override
  String get hlMarginRemove => 'Αφαίρεση περιθωρίου';

  @override
  String get hlMarginAddExplain =>
      'Περισσότερο περιθώριο απομακρύνει την τιμή ρευστοποίησης. Προέρχεται από τα διαθέσιμα μετρητά σου.';

  @override
  String get hlMarginRemoveExplain =>
      'Λιγότερο περιθώριο φέρνει την τιμή ρευστοποίησης πιο κοντά. Επιστρέφει στα διαθέσιμα μετρητά σου.';

  @override
  String hlMarginCanAdd(String amount) {
    return 'Διαθέσιμα: $amount';
  }

  @override
  String hlMarginCanRemove(String amount) {
    return 'Μπορείς να αφαιρέσεις: $amount';
  }

  @override
  String get hlMarginLeverageAfter => 'Μόχλευση μετά';

  @override
  String get hlMarginTooMuch =>
      'Αυτό είναι περισσότερο από όσο μπορείς να μετακινήσεις.';

  @override
  String get hlMarginAdded => 'Το περιθώριο προστέθηκε';

  @override
  String get hlMarginRemoved => 'Το περιθώριο αφαιρέθηκε';

  @override
  String hlMarginStepUp(String coin) {
    return 'Αλλαγή περιθωρίου στο $coin';
  }

  @override
  String get hlPositionMoney => 'Τα χρήματά σου στη θέση';

  @override
  String get hlIfYouCloseNow => 'Αν κλείσεις τώρα';

  @override
  String get hlMargin => 'Περιθώριο';

  @override
  String get hlPositionSizeExplain =>
      'Το μέγεθος θέσης είναι το ποσό που ελέγχεις με μόχλευση, όχι τα χρήματά σου. Κλείνοντας παίρνεις πίσω το περιθώριο συν το κέρδος ή τη ζημία.';

  @override
  String get hlLiquidation => 'Ρευστοποίηση';

  @override
  String hlLiqAway(String percent) {
    return 'σε απόσταση $percent';
  }

  @override
  String get hlNoLiquidationPrice => 'Χωρίς τιμή ρευστοποίησης';

  @override
  String get hlMarginModeAdd => 'Προσθήκη';

  @override
  String get hlMarginModeRemove => 'Αφαίρεση';

  @override
  String hlMarginAddTitle(String coin) {
    return 'Προσθήκη περιθωρίου στο $coin';
  }

  @override
  String hlMarginRemoveTitle(String coin) {
    return 'Αφαίρεση περιθωρίου από το $coin';
  }

  @override
  String hlMarginAddSummary(String amount) {
    return 'Προσθέτει $amount από το υπόλοιπο Επενδύσεών σου σε αυτή τη θέση.';
  }

  @override
  String hlMarginRemoveSummary(String amount) {
    return 'Βγάζει $amount από αυτή τη θέση πίσω στο υπόλοιπο Επενδύσεών σου.';
  }

  @override
  String hlMarginLiqMoves(String from, String to) {
    return 'Η τιμή ρευστοποίησης πηγαίνει από $from σε $to.';
  }

  @override
  String hlMarginCashMoves(String from, String to) {
    return 'Το υπόλοιπο Επενδύσεών σου πηγαίνει από $from σε $to.';
  }

  @override
  String hlSlipChangesPosition(String coin) {
    return 'Αυτό αλλάζει επίσης τη μόχλευση και τη λειτουργία περιθωρίου της ανοιχτής θέσης σου σε $coin.';
  }

  @override
  String hlSlipOiCapWarning(String coin) {
    return 'Το $coin βρίσκεται στο όριο ανοιχτών θέσεων. Εντολές που μεγαλώνουν μια θέση μπορεί να απορριφθούν. Η μείωση ή το κλείσιμο λειτουργούν κανονικά.';
  }

  @override
  String get hlRejectTick =>
      'Η τιμή δεν ταιριάζει με τα βήματα τιμής αυτής της αγοράς. Δοκίμασε μια πιο στρογγυλή τιμή.';

  @override
  String get hlRejectMinNotional =>
      'Οι εντολές πρέπει να αξίζουν τουλάχιστον \$10.';

  @override
  String get hlRejectReduceOnly =>
      'Αυτή η εντολή μπορεί μόνο να μειώσει τη θέση σου, αλλά θα την αύξανε. Η θέση μπορεί να έχει ήδη κλείσει.';

  @override
  String get hlRejectPostOnly =>
      'Μια εντολή post-only δεν μπορεί να εκτελεστεί αμέσως. Απομάκρυνε την τιμή από την τρέχουσα τιμή αγοράς.';

  @override
  String get hlRejectNoLiquidity =>
      'Δεν υπήρχε αντισυμβαλλόμενος σε αυτή την τιμή. Δοκίμασε ξανά ή επίτρεψε μεγαλύτερη ολίσθηση.';

  @override
  String get hlRejectTpsl =>
      'Η τιμή take-profit ή stop-loss είναι στη λάθος πλευρά της τρέχουσας τιμής.';

  @override
  String get hlRejectOiCap =>
      'Αυτή η αγορά βρίσκεται στο όριο ανοιχτών θέσεων, οπότε η αύξηση θέσεων έχει παυθεί. Μπορείς ακόμα να μειώσεις ή να κλείσεις.';

  @override
  String get hlRejectOracle =>
      'Αυτή η τιμή απέχει πολύ από την τιμή της αγοράς.';

  @override
  String amountMinimumInline(String amount) {
    return 'Ελάχιστο $amount';
  }

  @override
  String get salSource => 'Πηγή';

  @override
  String get portfolioStatVolume => 'Όγκος συναλλαγών';

  @override
  String get portfolioStatTrades => 'Συναλλαγές';

  @override
  String get investingDeposit => 'Κατάθεση σε Επενδύσεις';

  @override
  String get predictionsDeposit => 'Κατάθεση σε Προβλέψεις';

  @override
  String get walletActionsTitle => 'Οικονομικό κέντρο';

  @override
  String portfolioCategoryShare(String percent) {
    return '$percent του συνόλου';
  }

  @override
  String get shareHeaderLabel => 'Αποστολή σε φίλο';

  @override
  String get bragPositionAction => 'Κάνε φιγούρα με αυτή τη θέση';

  @override
  String get bragPositionActionSub => 'Μια κάρτα με το αποτέλεσμά σου';

  @override
  String get bragPortfolioAction => 'Κάνε φιγούρα με το χαρτοφυλάκιό σου';

  @override
  String get bragBarLabel => 'Κοινοποίησε και καμάρωσε';

  @override
  String get bragPortfolioBarLabel => 'Κοινοποίησε το χαρτοφυλάκιο';

  @override
  String get bragPnlBarLabel => 'Κοινοποίησε τα κέρδη';

  @override
  String get bragMyPnl => 'Τα κέρδη μου';

  @override
  String bragShareText(String title, String link) {
    return '$title στο Kute $link';
  }

  @override
  String get bragMyPortfolio => 'Το χαρτοφυλάκιό μου';

  @override
  String bragHoldingsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count ακόμα',
      one: '+$count ακόμα',
    );
    return '$_temp0';
  }

  @override
  String get bragCodeLabel => 'Κωδικός';

  @override
  String get bragSinceYouBought => 'Από την αγορά';

  @override
  String get bragAboutIt => 'Κάνε φιγούρα';

  @override
  String get positionShareCardSub =>
      'Στείλε την αγορά ή καμάρωσε το αποτέλεσμά σου';

  @override
  String get recoverYourAccountTitle => 'Επανάφερε τον λογαριασμό σου';

  @override
  String get barNeedAmount => 'Βάλε ποσό';

  @override
  String get barNeedLowerAmount => 'Μείωσε το ποσό';

  @override
  String get barNeedRaiseAmount => 'Αύξησε το ποσό';

  @override
  String get barNeedRecipient => 'Πρόσθεσε παραλήπτη';

  @override
  String get barNeedNetwork => 'Διάλεξε δίκτυο';

  @override
  String get barNeedCoin => 'Διάλεξε νόμισμα';

  @override
  String get barNeedAddress => 'Επικόλλησε διεύθυνση';

  @override
  String get barNeedValidAddress => 'Έλεγξε τη διεύθυνση';

  @override
  String get barNeedTick => 'Τσέκαρε το κουτί για να συνεχίσεις';

  @override
  String get barNeedPin => 'Βάλε το 6ψήφιο PIN σου';

  @override
  String get barNeedPinAgain => 'Βάλε ξανά το PIN';

  @override
  String get barNeedPinCreate => 'Δημιούργησε';

  @override
  String get barNeedName => 'Βάλε όνομα';

  @override
  String get barNeedCode => 'Βάλε κωδικό';

  @override
  String get barNeedPhrase => 'Βάλε τις 12 λέξεις σου';

  @override
  String get passkeyChoiceHaveWallet => 'Έχω ήδη πορτοφόλι';

  @override
  String get startLogIn => 'Σύνδεση';

  @override
  String get logInChoiceDescription => 'Διάλεξε πώς ανοίγεις το πορτοφόλι σου.';

  @override
  String get logInWithWords => 'Χρησιμοποίησε τις 12 λέξεις σου';

  @override
  String get barNeedPublicKey => 'Επικόλλησε δημόσιο κλειδί';

  @override
  String get barNeedNote => 'Γράψε σημείωση';

  @override
  String get barNeedFee => 'Διάλεξε χρέωση';

  @override
  String get barNeedPrice => 'Λήψη τιμής…';

  @override
  String get barNeedOption => 'Διάλεξε επιλογή';

  @override
  String get barNeedWallet => 'Διάλεξε πορτοφόλι';

  @override
  String get barNeedCheckAmount => 'Έλεγξε το ποσό';

  @override
  String get barNeedWait => 'Μια στιγμή…';

  @override
  String get searchPredictionsOrManageAi =>
      'Βρες προβλέψεις ή διαχειρίσου με AI';

  @override
  String get searchInvestmentsOrManageAi =>
      'Βρες επενδύσεις ή διαχειρίσου με AI';

  @override
  String get searchOrManageAi => 'Αναζήτησε ή διαχειρίσου με AI';

  @override
  String get connectOwnAiTitle => 'Σύνδεσε το δικό σου AI';

  @override
  String get connectOwnAiSubtitle =>
      'Άφησε το Claude, το ChatGPT ή το Grok να διαχειρίζεται το πορτοφόλι σου';

  @override
  String get financialHubAndSettings => 'Οικονομικό κέντρο και ρυθμίσεις';

  @override
  String get portfolioStatsActive => 'Ενεργά';

  @override
  String get portfolioStatsHistoric => 'Ιστορικό';

  @override
  String get portfolioStatAtStake => 'Δεσμευμένο ποσό';

  @override
  String get portfolioProfitLoss => 'Κέρδη';

  @override
  String slipCtaAddTo(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Αύξηση θέσης long · $amount',
        'other': 'Αύξηση θέσης short · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaReduce(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Μείωση θέσης long · $amount',
        'other': 'Μείωση θέσης short · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaClose(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Κλείσιμο θέσης long',
        'other': 'Κλείσιμο θέσης short',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaFlip(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Αναστροφή σε long · $amount',
        'other': 'Αναστροφή σε short · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionAdds(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Έχετε θέση long $size $coin — αυτό την αυξάνει',
        'other': 'Έχετε θέση short $size $coin — αυτό την αυξάνει',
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
            'Έχετε θέση long $size $coin — αυτό τη μειώνει σε $remaining $coin',
        'other':
            'Έχετε θέση short $size $coin — αυτό τη μειώνει σε $remaining $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionCloses(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Έχετε θέση long $size $coin — αυτό την κλείνει',
        'other': 'Έχετε θέση short $size $coin — αυτό την κλείνει',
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
            'Έχετε θέση long $size $coin — αυτό την κλείνει και ανοίγει θέση short $remainder $coin',
        'other':
            'Έχετε θέση short $size $coin — αυτό την κλείνει και ανοίγει θέση long $remainder $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptAddedTo(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Αυξήθηκε η θέση long',
        'other': 'Αυξήθηκε η θέση short',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptReduced(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Μειώθηκε η θέση long · $size $coin',
        'other': 'Μειώθηκε η θέση short · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptClosed(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Έκλεισε η θέση long',
        'other': 'Έκλεισε η θέση short',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptFlipped(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Αναστράφηκε σε long · $size $coin',
        'other': 'Αναστράφηκε σε short · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String get investmentsTotal => 'Σύνολο επενδύσεων';

  @override
  String oneBalanceMovingTo(String amount, String venue) {
    return '$amount σε μεταφορά προς $venue';
  }

  @override
  String oneBalanceComingBack(String amount, String venue) {
    return '$amount επιστρέφουν από $venue';
  }

  @override
  String oneBalanceWaitingToWithdraw(String amount) {
    return '$amount μη διαθέσιμα μέχρι να ολοκληρωθεί η εξισορρόπηση';
  }

  @override
  String oneBalanceIncoming(String amount) {
    return 'Εισερχόμενα $amount';
  }

  @override
  String slipAddToInvestments(String amount) {
    return 'Πρόσθεσε $amount στα Δολάρια';
  }

  @override
  String slipCtaSideCoin(String side, String coin) {
    return '$side $coin';
  }

  @override
  String slipCtaSideMinimum(String side, String coin) {
    return '$side ελάχιστο σε $coin';
  }

  @override
  String slipCtaSideAmount(String side, String amount) {
    return '$side $amount';
  }

  @override
  String betPlaceOnSide(String side) {
    return 'Ελάχιστο στο $side';
  }

  @override
  String betAmountOnSide(String amount, String side) {
    return '$amount στο $side';
  }

  @override
  String slipAddThenOrder(String amount, String order) {
    return 'Πρόσθεσε $amount · $order';
  }

  @override
  String slipShortOfMinimum(String amount) {
    return 'Λείπουν $amount για το ελάχιστο';
  }

  @override
  String slipAddsToYourPosition(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Αυξάνει το Long σου',
        'other': 'Αυξάνει το Short σου',
      },
    );
    return '$_temp0';
  }

  @override
  String betSlipPaysIfYouWin(String side, String amount) {
    return '$side · πληρώνει $amount αν κερδίσεις';
  }

  @override
  String get slipMoveFee => 'Χρέωση μεταφοράς';

  @override
  String get slipMoveFromDollars => 'Μεταφορά από Δολάρια';

  @override
  String get slipMoveFromBitcoin => 'Μεταφορά από Bitcoin';

  @override
  String get slipMoveFromInvesting => 'Μεταφορά από Επενδύσεις';

  @override
  String get slipMoveFromPredictions => 'Μεταφορά από Προβλέψεις';

  @override
  String get addMoneyToInvestments => 'Προσθήκη χρημάτων στα Δολάρια';

  @override
  String get depositFromSpendingWallet => 'Το πορτοφόλι εξόδων σας';

  @override
  String depositFromSpendingWalletWithBalance(String amount) {
    return 'Το πορτοφόλι εξόδων σας · $amount';
  }

  @override
  String get depositFromAnotherWalletSubtitle =>
      'Λάβετε μια διεύθυνση για να στείλετε δολάρια';

  @override
  String get portfolioStatOpenPnl => 'Ανοιχτά κέρδη';

  @override
  String multiMoveSendTitle(String amount) {
    return 'Αποστολή $amount';
  }

  @override
  String multiMoveTitle(String amount, String destination) {
    return 'Μετακίνηση $amount σε $destination';
  }

  @override
  String multiMoveDeliveredRemaining(String delivered, String remaining) {
    return '$delivered παραδόθηκαν · $remaining απομένουν';
  }

  @override
  String get activityPartlyDone => 'Ολοκληρώθηκε εν μέρει';

  @override
  String multiMoveStillIn(String amount, String place) {
    return '$amount παραμένουν στο $place';
  }

  @override
  String multiMovePurchaseWaiting(String amount, String balance) {
    return 'Τα $amount σας είναι στο $balance. Πατήστε για να τα μεταφέρετε στο Bitcoin';
  }

  @override
  String multiMoveSendWaiting(String amount, String balance) {
    return 'Τα $amount σας είναι στο $balance. Η αποστολή δεν ολοκληρώθηκε';
  }

  @override
  String get usdReceiveDepositNow => 'Κατάθεση τώρα';

  @override
  String get usdReceiveFromYourWallet => 'Από το πορτοφόλι σου';

  @override
  String get usdReceiveFromAnotherWallet =>
      'Από άλλο πορτοφόλι ή ανταλλακτήριο';

  @override
  String get receiveAnotherCrypto => 'Άλλο crypto';

  @override
  String anotherCryptoCoinsAndMore(String coins) {
    return '$coins και άλλα';
  }

  @override
  String anotherCryptoCoinsPair(String first, String second) {
    return '$first και $second';
  }

  @override
  String get usdWithdrawToYourWallet => 'Στο πορτοφόλι σου';

  @override
  String get usdWithdrawToAnotherWallet => 'Σε άλλο πορτοφόλι ή ανταλλακτήριο';

  @override
  String get usdWithdrawNow => 'Ανάληψη τώρα';

  @override
  String slipStepAddingToInvestments(String amount) {
    return 'Προσθήκη $amount στα Δολάρια';
  }

  @override
  String get slipStepPreparingPrediction => 'Ετοιμάζουμε την πρόβλεψή σου';

  @override
  String get slipStepPreparingOrder => 'Ετοιμάζουμε την εντολή σου';

  @override
  String slipStepPlacingBet(String amount, String side) {
    return 'Τοποθέτηση $amount στο $side';
  }

  @override
  String slipStepOpeningOrder(String amount, String side, String market) {
    return 'Άνοιγμα $amount $side $market';
  }

  @override
  String get slipStepTakingLonger =>
      'Αργεί περισσότερο από το αναμενόμενο. Λίγη υπομονή, σχεδόν έτοιμο.';

  @override
  String slipFundingReadyToPlace(String amount) {
    return 'Τα $amount σου είναι στα Δολάρια. Πάτησε για τοποθέτηση.';
  }

  @override
  String get slipFundingBitcoinBack =>
      'Η προσθήκη στα Δολάρια δεν ολοκληρώθηκε. Τα bitcoin σου επιστρέφουν.';

  @override
  String get slipFundingPriceMoved => 'Η τιμή άλλαξε πολύ γρήγορα.';

  @override
  String get slipFundingRoundClosed =>
      'Αυτός ο γύρος έκλεισε πριν φτάσουν τα χρήματά σου.';

  @override
  String slipFundingRoundPriceMoved(String price) {
    return 'Η τιμή άλλαξε σε $price ενώ τα χρήματά σου μεταφέρονταν.';
  }

  @override
  String slipFundingRoundEnded(String amount) {
    return 'Αυτός ο γύρος έληξε ενώ τα χρήματά σου μεταφέρονταν. Τα $amount σου είναι στις Προβλέψεις.';
  }

  @override
  String slipFundingInPredictions(String amount) {
    return 'Τα $amount σου είναι στις Προβλέψεις. Πάτησε για να ξαναδοκιμάσεις.';
  }

  @override
  String slipFundingInInvesting(String amount) {
    return 'Τα $amount σου είναι στις Επενδύσεις. Πάτησε για να ξαναδοκιμάσεις.';
  }

  @override
  String hlMarginStepAdding(String amount, String coin) {
    return 'Προσθήκη περιθωρίου $amount στο $coin';
  }

  @override
  String hlMarginFundingReady(String amount) {
    return 'Τα $amount σου είναι στα Δολάρια. Πάτησε για προσθήκη περιθωρίου.';
  }

  @override
  String get positionProtectIt => 'Προστάτεψέ τη';

  @override
  String hlRiskLiquidationLong(String market, String price, String amount) {
    return 'Αν το $market πέσει στα $price, αυτή η θέση κλείνει και χάνεις $amount.';
  }

  @override
  String hlRiskLiquidationShort(String market, String price, String amount) {
    return 'Αν το $market ανέβει στα $price, αυτή η θέση κλείνει και χάνεις $amount.';
  }

  @override
  String polyRiskOutcome(String outcome, String cost, String payout) {
    return 'Αν το $outcome χάσει, χάνεις $cost· αν κερδίσει, παίρνεις $payout.';
  }

  @override
  String moneyStepMovingFrom(String amount, String source) {
    return 'Μεταφορά $amount από $source';
  }

  @override
  String moneyStepMovedFrom(String amount, String source) {
    return 'Μεταφέρθηκαν $amount από $source';
  }

  @override
  String moneyStepMovingFromTo(
      String amount, String source, String destination) {
    return 'Μεταφορά $amount από $source → $destination';
  }

  @override
  String moneyStepMovedFromTo(
      String amount, String source, String destination) {
    return 'Μεταφέρθηκαν $amount από $source → $destination';
  }

  @override
  String moneyStepMoveFailed(String amount, String source) {
    return 'Τα $amount από $source δεν μεταφέρθηκαν';
  }

  @override
  String moneyStepFellBack(String source, String via) {
    return 'Η διαδρομή $source είναι απασχολημένη, πάμε μέσω $via';
  }

  @override
  String moneyStepViaDollars(String source, String via) {
    return 'Από $source πάμε μέσω $via';
  }

  @override
  String moneyStepRouteUnavailable(String source, String via) {
    return 'Η διαδρομή $source δεν είναι διαθέσιμη, πάμε μέσω $via';
  }

  @override
  String moneyStepTooSmallDirect(String source, String via) {
    return 'Πολύ μικρό ποσό για απευθείας μεταφορά από $source, πάμε μέσω $via';
  }

  @override
  String multiMoveOrderWaiting(String amount, String balance) {
    return 'Τα $amount σας είναι στο $balance. Η εντολή δεν εκτελέστηκε';
  }

  @override
  String get moneyStepConverting => 'Μετατροπή σε pUSD';

  @override
  String get moneyStepConverted => 'Μετατράπηκε σε pUSD';

  @override
  String moneyStepGathering(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Αναμονή να φτάσουν όλα',
      two: 'Αναμονή να φτάσουν και τα δύο',
    );
    return '$_temp0';
  }

  @override
  String moneyStepGathered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Έφτασαν όλα',
      two: 'Έφτασαν και τα δύο',
    );
    return '$_temp0';
  }

  @override
  String moneyStepMovingTwo(
      String amount1, String source1, String amount2, String source2) {
    return 'Μεταφορά $amount1 από $source1 και $amount2 από $source2';
  }

  @override
  String moneyStepMovingMany(String amount, int count) {
    return 'Μεταφορά $amount από $count υπόλοιπα';
  }

  @override
  String get moneyStepApproving => 'Έγκριση δαπάνης';

  @override
  String get moneyStepApproved => 'Η δαπάνη εγκρίθηκε';

  @override
  String get moneyStepConfirming => 'Επιβεβαίωση υπολοίπου';

  @override
  String get moneyStepConfirmed => 'Το υπόλοιπο επιβεβαιώθηκε';

  @override
  String get moneyStepCrediting => 'Πίστωση στο υπόλοιπο συναλλαγών';

  @override
  String get moneyStepCredited => 'Πιστώθηκε στο υπόλοιπο συναλλαγών';

  @override
  String moneyStepBuying(String amount) {
    return 'Μεταφορά $amount στο Bitcoin';
  }

  @override
  String moneyStepBought(String amount) {
    return 'Μεταφέρθηκαν $amount στο Bitcoin';
  }

  @override
  String get moneyStepArriving => 'Άφιξη στο Bitcoin';

  @override
  String get moneyStepArrived => 'Έφτασε στο Bitcoin';

  @override
  String moneyStepSending(String amount) {
    return 'Αποστολή $amount';
  }

  @override
  String moneyStepSent(String amount) {
    return 'Στάλθηκαν $amount';
  }

  @override
  String moneyStepCompact(String source, String destination, String amount) {
    return '$source → $destination · $amount';
  }

  @override
  String moneyJourneyAt(String place) {
    return 'Στο $place';
  }

  @override
  String moneyJourneyArrived(int count, int total) {
    return '$count από $total έφτασαν';
  }

  @override
  String get moneyJourneyPlaced => 'Τοποθετήθηκε!';

  @override
  String cctpRefundReturnedTo(String network, String address) {
    return 'Επιστράφηκε στη διεύθυνσή σου στο $network $address.';
  }

  @override
  String get cctpRefundMoveWithWallet =>
      'Για να τα μετακινήσεις, χρησιμοποίησε ένα πορτοφόλι όπως το MetaMask με την ίδια φράση ανάκτησης.';

  @override
  String get cctpRefundContactSupport =>
      'Για να τα μετακινήσεις, επικοινώνησε με την υποστήριξη.';

  @override
  String get portfolioSectionPnlCharts => 'Κέρδη';

  @override
  String get portfolioSectionBalances => 'Θέσεις';

  @override
  String balanceChangePastWeek(String change) {
    return '$change την τελευταία εβδομάδα';
  }

  @override
  String balanceChangePastMonth(String change) {
    return '$change τον τελευταίο μήνα';
  }

  @override
  String balanceChangePast3Months(String change) {
    return '$change τους τελευταίους 3 μήνες';
  }

  @override
  String balanceChangePastYear(String change) {
    return '$change τον τελευταίο χρόνο';
  }

  @override
  String balanceChangeAllTime(String change) {
    return '$change συνολικά';
  }

  @override
  String balanceChangeSince(String change, String date) {
    return '$change από $date';
  }

  @override
  String balanceChangeBetween(String change, String start, String end) {
    return '$change, $start – $end';
  }

  @override
  String get balanceNoChangePastWeek => 'Καμία αλλαγή την τελευταία εβδομάδα';

  @override
  String get balanceNoChangePastMonth => 'Καμία αλλαγή τον τελευταίο μήνα';

  @override
  String get balanceNoChangePast3Months =>
      'Καμία αλλαγή τους τελευταίους 3 μήνες';

  @override
  String get balanceNoChangePastYear => 'Καμία αλλαγή τον τελευταίο χρόνο';

  @override
  String balanceNoChangeSince(String date) {
    return 'Καμία αλλαγή από $date';
  }

  @override
  String balanceNoChangeBetween(String start, String end) {
    return 'Καμία αλλαγή, $start – $end';
  }

  @override
  String get balanceChartEmptyBitcoin =>
      'Το υπόλοιπό σας στον χρόνο θα εμφανίζεται εδώ μόλις έχετε bitcoin';

  @override
  String get balanceChartEmptyDollars =>
      'Το υπόλοιπό σας στον χρόνο θα εμφανίζεται εδώ μόλις έχετε δολάρια';

  @override
  String get chartPeriodPastDay => 'Τελευταία ημέρα';

  @override
  String get chartPeriodPastWeek => 'Τελευταία εβδομάδα';

  @override
  String get chartPeriodPastMonth => 'Τελευταίος μήνας';

  @override
  String get chartPeriodPast3Months => 'Τελευταίοι 3 μήνες';

  @override
  String get chartPeriodPastYear => 'Τελευταίος χρόνος';

  @override
  String get chartPeriodAllTime => 'Όλο το διάστημα';

  @override
  String get chartNoChange => 'Καμία αλλαγή';

  @override
  String get pnlChartNoHistory =>
      'Τα κέρδη σου εμφανίζονται μετά την πρώτη σου θέση.';

  @override
  String get balanceChartNoHistory =>
      'Το ιστορικό υπολοίπου ξεκινά με την πρώτη σου συναλλαγή.';

  @override
  String get pnlChartEmpty =>
      'Τα κέρδη σας θα εμφανίζονται εδώ μόλις κάνετε συναλλαγές ή προβλέψεις';

  @override
  String portfolioPositionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count θέσεις',
      one: '1 θέση',
    );
    return '$_temp0';
  }

  @override
  String get portfolioBuyingPower => 'Διαθέσιμο για επένδυση';

  @override
  String get portfolioNoOpenPositions => 'Καμία ανοιχτή θέση';

  @override
  String portfolioRowShares(String shares, String price) {
    return '$shares μερίδια · μ.ο. $price';
  }

  @override
  String portfolioRowEntry(String price) {
    return 'είσοδος $price';
  }

  @override
  String get activityOnItsWay => 'Καθ\' οδόν';

  @override
  String get investingTradfi => 'Παραδοσιακά';

  @override
  String get purchaseShort => 'Αγορά';

  @override
  String get categoryGroupDiscover => 'Ανακάλυψε';

  @override
  String get categoryGroupMarkets => 'Αγορές';

  @override
  String get categoryGroupTopics => 'Θέματα';

  @override
  String get categoryGroupTrendingNow => 'Τάσεις τώρα';

  @override
  String categoryStatMarkets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count αγορές',
      one: '1 αγορά',
    );
    return '$_temp0';
  }

  @override
  String get categoryStatMostActive => 'Πιο ενεργές';

  @override
  String get categoryStatToday => 'σήμερα';

  @override
  String categoryStatVolToday(String amount) {
    return 'Όγκος $amount σήμερα';
  }

  @override
  String categoryAllOf(String group) {
    return 'Όλα: $group';
  }

  @override
  String get searchHomeMovingNow => 'Κινούνται τώρα';

  @override
  String get searchHomeTrendingPredictions => 'Δημοφιλείς προβλέψεις';

  @override
  String get barPickMarketGroup => 'Διάλεξε μια ομάδα αγορών';

  @override
  String get barPickMarketGroupSub => 'ή ζήτα από τον Sal να βρει μία';

  @override
  String get barShareWithFriends => 'Αποστολή σε φίλο';

  @override
  String get barShareMarketSub => 'Στείλε την αγορά ή μια πρόβλεψη';

  @override
  String get barSharePositionSub => 'Στείλε την αγορά ή τη θέση σου';

  @override
  String get shareTheMarket => 'Αποστολή της αγοράς';

  @override
  String get shareTheMarketSub => 'Λαμβάνουν έναν σύνδεσμο για να τη δουν';

  @override
  String get shareThisPosition => 'Αποστολή αυτής της θέσης';

  @override
  String get shareThisPositionSub => 'Η αγορά και πώς τα πας';

  @override
  String get sendThisPrediction => 'Στείλε αυτή την πρόβλεψη';

  @override
  String get sendThisInvestment => 'Στείλε αυτή την επένδυση';

  @override
  String get sendThisPickSub =>
      'Λαμβάνουν την επιλογή σου, έτοιμη για καταχώριση';

  @override
  String sharePickOn(String outcome, String title) {
    return '$outcome στο $title';
  }

  @override
  String get portfolioInvestedLabel => 'Επενδεδυμένα';

  @override
  String get portfolioAvailableLabel => 'Διαθέσιμο';

  @override
  String get balanceNoHistoryTitle => 'Δεν υπάρχει ακόμα ιστορικό υπολοίπου';

  @override
  String get balanceNoHistorySub => 'Ξεκινά με την πρώτη σου συναλλαγή.';

  @override
  String balanceGoalLevel(int level) {
    return 'Επίπεδο $level';
  }

  @override
  String get balanceLevelName0 => 'Kute Υπνάκος';

  @override
  String get balanceLevelName1 => 'Kute Νόμισμα';

  @override
  String get balanceLevelName2 => 'Kute Στοίβα';

  @override
  String get balanceLevelName3 => 'Kute Βάθρο';

  @override
  String get balanceLevelName4 => 'Kute Χαρτοφύλακας';

  @override
  String get balanceLevelName5 => 'Kute Θησαυροφυλάκιο';

  @override
  String get balanceLevelName6 => 'Kute Πύργος';

  @override
  String get balanceLevelName7 => 'Kute Ράβδοι';

  @override
  String get balanceLevelName8 => 'Kute Σωρός';

  @override
  String get balanceLevelName9 => 'Kute Στέμμα';

  @override
  String get balanceLevelName10 => 'Kute Θρύλος';

  @override
  String get balanceLevelName11 => 'Εκτός γραφημάτων Kute';

  @override
  String balanceGoalProgress(int percent, String goal) {
    return '$percent% προς $goal';
  }

  @override
  String get balanceGoalsHeading => 'Στόχοι';

  @override
  String get balanceGoalsTab => 'Στόχοι';

  @override
  String get balanceLadderTitle => 'Επίπεδα';

  @override
  String balanceLadderFrom(String amount) {
    return 'Από $amount';
  }

  @override
  String balanceLadderUnder(String amount) {
    return 'Κάτω από $amount';
  }

  @override
  String get balanceGoalNext => 'Επόμενος στόχος';

  @override
  String balanceGoalToGo(String amount) {
    return 'Απομένουν $amount';
  }

  @override
  String balanceGoalChartLabel(String goal) {
    return 'Επόμενο: $goal';
  }

  @override
  String balanceGoalMove(String amount) {
    return 'Μετακίνηση $amount στα Δολάρια';
  }

  @override
  String get balanceGoalMovePlain => 'Μετακίνηση στα Δολάρια';

  @override
  String balanceMilestonePassed(String amount) {
    return 'Ξεπέρασες τα $amount';
  }

  @override
  String get balanceMilestonePassedLine =>
      'Bitcoin και δολάρια μαζί. Ο Sal κάνει πως δεν είναι τίποτα.';

  @override
  String get pnlNoHistoryTitle => 'Δεν υπάρχουν ακόμα κέρδη';

  @override
  String get pnlByVenue => 'Ανά πλατφόρμα';

  @override
  String get portfolioPnlAllVenues => 'Όλα';

  @override
  String portfolioOpenPnlNotCharted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count θέσεις εκτός γραφήματος (χωρίς ιστορικό)',
      one: '1 θέση εκτός γραφήματος (χωρίς ιστορικό)',
    );
    return '$_temp0';
  }

  @override
  String portfolioHeroUp(String amount) {
    return 'Άνοδος $amount';
  }

  @override
  String portfolioHeroDown(String amount) {
    return 'Πτώση $amount';
  }

  @override
  String portfolioPnlYoureUp(String amount) {
    return 'Είσαι σε κέρδος $amount';
  }

  @override
  String portfolioPnlYoureDown(String amount) {
    return 'Είσαι σε ζημιά $amount';
  }

  @override
  String get portfolioPnlFromClosed => 'Από κλειστές θέσεις';

  @override
  String get portfolioPnlOnOpen => 'Σε ανοιχτές θέσεις';

  @override
  String get portfolioPnlByProduct => 'Ανά προϊόν';

  @override
  String get portfolioClosedPositions => 'Κλειστές θέσεις';

  @override
  String get portfolioBrowseInvesting => 'Εξερεύνησε τις Επενδύσεις';

  @override
  String get dollarsStartInvesting => 'Ξεκίνα να επενδύεις';

  @override
  String get activityFilterTrades => 'Συναλλαγές';

  @override
  String get activityFilterPayouts => 'Πληρωμές';

  @override
  String get activityFilterTransfers => 'Μεταφορές';

  @override
  String activityRowClosedLong(String coin) {
    return 'Κλείσιμο · $coin Long';
  }

  @override
  String activityRowClosedShort(String coin) {
    return 'Κλείσιμο · $coin Short';
  }

  @override
  String get pnlStatRealisedAllTime => 'Πραγματοποιημένα συνολικά';

  @override
  String get pnlStatUnrealisedAllTime => 'Μη πραγματοποιημένα συνολικά';

  @override
  String portfolioInvestedInVenue(String venue) {
    return 'Επενδυμένα στο $venue';
  }

  @override
  String get pnlStatWinRate => 'Ποσοστό επιτυχίας';

  @override
  String get portfolioAllTime => 'Όλο το διάστημα';

  @override
  String get barWhatIsThis => 'Τι είναι αυτό;';

  @override
  String get barReceiveExplainSub => 'Ο Sal εξηγεί πώς λειτουργεί η λήψη';

  @override
  String get barReceiveQuestion =>
      'Εξήγησέ μου αυτή την οθόνη λήψης: τον κωδικό QR, τη διεύθυνση Lightning, Ενιαίο vs Μόνο Bitcoin vs Μόνο Lightning και τι σημαίνει «Δέχεται επίσης»';

  @override
  String get barScannerLabel => 'Τι μπορώ να σαρώσω;';

  @override
  String get barScannerQuestion =>
      'Τι μπορώ να σαρώσω με τον σαρωτή του Kute: διευθύνσεις, τιμολόγια, κωδικούς QR, και τι γίνεται μετά τη σάρωση;';

  @override
  String get barBackupLabel => 'Γιατί αντίγραφο ασφαλείας;';

  @override
  String get barBackupQuestion =>
      'Γιατί να κρατήσω αντίγραφο ασφαλείας του πορτοφολιού μου, τι είναι η φράση ανάκτησης και πώς τη φυλάω με ασφάλεια;';

  @override
  String get barReceiptLabel => 'Τι έγινε εδώ;';

  @override
  String get barReceiptQuestion =>
      'Εξήγησέ μου αυτή την απόδειξη συναλλαγής: τι μετακινήθηκε, τις χρεώσεις, την κατάσταση και τι σημαίνει κάθε γραμμή';

  @override
  String get barAskSalSub => 'Ρώτα τον Sal για αυτή την οθόνη';

  @override
  String get barMoveMoney => 'Μετακίνηση χρημάτων';

  @override
  String get barMoveMoneySub => 'ρώτα τον Sal πού να πάνε';

  @override
  String get barAskWhatNext => 'Ρώτα τον Sal τι ακολουθεί';

  @override
  String get barAskAboutKute => 'Ρώτα τον Sal για το Kute';

  @override
  String get searchHomeRecent => 'Πρόσφατα';

  @override
  String get searchHomeClear => 'Εκκαθάριση';

  @override
  String get searchScopeTitle => 'Αναζήτηση σε';

  @override
  String get searchShowMore => 'Περισσότερα';

  @override
  String get shareSendToAnyone => 'Στείλε σε οποιονδήποτε';

  @override
  String get shareSendToAnyoneSubtitle =>
      'Ένας σύνδεσμος που εισπράττουν με το Kute';

  @override
  String get shareWhoIsItFor => 'Για ποιον είναι;';

  @override
  String get shareFirstNameHint => 'Όνομα (προαιρετικό)';

  @override
  String get shareCreateLink => 'Δημιουργία συνδέσμου';

  @override
  String get shareCreatingLink => 'Δημιουργείται ο σύνδεσμος';

  @override
  String get shareCreateFailed =>
      'Δεν ήταν δυνατή η δημιουργία του συνδέσμου. Δοκίμασε ξανά.';

  @override
  String shareAmountInBitcoin(String amount) {
    return '$amount σε Bitcoin';
  }

  @override
  String shareMessageNamed(String name, String amount, String url) {
    return '$name, σου έστειλα $amount με το Kute. Εισέπραξε εδώ: $url';
  }

  @override
  String shareMessageUnnamed(String amount, String url) {
    return 'Σου έστειλα $amount με το Kute. Εισέπραξε εδώ: $url';
  }

  @override
  String shareMessagePredictionNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, σου έστειλα μια πρόβλεψη στο Kute: $outcome στο $title, $amount. Εισέπραξέ την: $url';
  }

  @override
  String shareMessagePredictionUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Σου έστειλα μια πρόβλεψη στο Kute: $outcome στο $title, $amount. Εισέπραξέ την: $url';
  }

  @override
  String shareMessageInvestmentNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, σου έστειλα μια επένδυση στο Kute: $outcome στο $title, $amount. Εισέπραξέ την: $url';
  }

  @override
  String shareMessageInvestmentUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Σου έστειλα μια επένδυση στο Kute: $outcome στο $title, $amount. Εισέπραξέ την: $url';
  }

  @override
  String shareLinkSentWaiting(String name) {
    return 'Ο σύνδεσμος στάλθηκε · αναμονή για είσπραξη από $name';
  }

  @override
  String get shareLinkSentWaitingUnnamed =>
      'Ο σύνδεσμος στάλθηκε · αναμονή για είσπραξη';

  @override
  String get shareLinkClaimedReady => 'Εισπράχθηκε · έτοιμο για αποστολή';

  @override
  String get shareLinkPaid => 'Στάλθηκε';

  @override
  String get shareLinkCancelled => 'Ακυρώθηκε';

  @override
  String get shareLinkExpired => 'Έληξε';

  @override
  String get shareLinkCancel => 'Ακύρωση συνδέσμου';

  @override
  String get shareLinkCancelFailed =>
      'Δεν ήταν δυνατή η ακύρωση του συνδέσμου. Δοκίμασε ξανά.';

  @override
  String get shareLinkShareAgain => 'Κοινοποίηση ξανά';

  @override
  String get sharePendingLinksTitle => 'Σύνδεσμοι που έστειλες';

  @override
  String shareClaimedPromptTitle(String name, String amount) {
    return '$name εισέπραξε τα $amount σου';
  }

  @override
  String shareClaimedPromptTitleUnnamed(String amount) {
    return 'Τα $amount σου εισπράχθηκαν';
  }

  @override
  String get shareClaimedPromptBody =>
      'Στείλε τώρα για να ολοκληρωθεί. Τα χρήματα φεύγουν από το πορτοφόλι σου μόνο όταν επιβεβαιώσεις.';

  @override
  String get shareSendNow => 'Αποστολή τώρα';

  @override
  String get shareLater => 'Αργότερα';

  @override
  String get storageWarningBackupTitle => 'Γράψε τις 12 λέξεις σου';

  @override
  String get storageWarningBackupBody =>
      'Αυτό το πορτοφόλι βρίσκεται σε αυτό το πρόγραμμα περιήγησης. Το πρόγραμμα περιήγησης μπορεί να διαγράψει τα δεδομένα ενός ιστότοπου αν δεν τον ανοίξεις για 7 ημέρες. Οι 12 λέξεις σου είναι ο μόνος τρόπος να το πάρεις πίσω.';

  @override
  String get storageWarningHomeScreenTitle =>
      'Πρόσθεσε το Kute στην οθόνη Αφετηρίας';

  @override
  String get storageWarningHomeScreenBody =>
      'Στην οθόνη Αφετηρίας, το Kute κρατά τα δεδομένα του ακόμη κι αν δεν το ανοίγεις για λίγο καιρό. Άνοιξε το μενού Κοινοποίηση και επίλεξε Προσθήκη στην οθόνη Αφετηρίας. Εκεί το Kute ξεκινά άδειο: πάτησε Σύνδεση και πληκτρολόγησε τις 12 λέξεις σου.';

  @override
  String get storageWarningDockTitle => 'Πρόσθεσε το Kute στο Dock';

  @override
  String get storageWarningDockBody =>
      'Στο Safari επίλεξε Αρχείο και μετά Προσθήκη στο Dock. Το Kute τότε ανοίγει από το Dock ως ξεχωριστή εφαρμογή, χωριστά από το Safari. Ξεκινά άδειο: επίλεξε Σύνδεση και πληκτρολόγησε τις 12 λέξεις σου.';

  @override
  String get shareSendFailed =>
      'Η αποστολή απέτυχε. Το Kute θα ρωτήσει ξανά την επόμενη φορά που θα ανοίξει.';

  @override
  String claimTitle(String sender, String amount) {
    return '$sender σού έστειλε $amount';
  }

  @override
  String get claimSomeone => 'Κάποιος';

  @override
  String claimMarketLine(String market) {
    return 'για πρόβλεψη στο $market';
  }

  @override
  String get claimButton => 'Είσπραξη';

  @override
  String get claimClaiming => 'Είσπραξη σε εξέλιξη';

  @override
  String get claimOnItsWay => 'Έρχεται';

  @override
  String claimArrivesWhenOpens(String sender) {
    return 'Θα φτάσει όταν $sender ανοίξει το Kute.';
  }

  @override
  String claimSentPrediction(String sender) {
    return '$sender σού έστειλε μια πρόβλεψη';
  }

  @override
  String claimSentInvestment(String sender) {
    return '$sender σού έστειλε μια επένδυση';
  }

  @override
  String claimPickAmount(String outcome, String amount) {
    return '$outcome · $amount';
  }

  @override
  String claimWaitingForSender(String sender) {
    return 'Αναμονή για αποστολή από $sender';
  }

  @override
  String claimArrivedInDollars(String amount) {
    return 'Τα $amount είναι στα Δολάριά σου';
  }

  @override
  String get claimPlacePrediction => 'Καταχώριση της πρόβλεψης';

  @override
  String get claimPlaceInvestment => 'Καταχώριση της επένδυσης';

  @override
  String get claimOpenMarket => 'Άνοιγμα της αγοράς';

  @override
  String get claimAlreadyClaimed => 'Αυτός ο σύνδεσμος έχει ήδη εισπραχθεί.';

  @override
  String get claimExpired => 'Αυτός ο σύνδεσμος έχει λήξει.';

  @override
  String get claimUnavailable => 'Αυτός ο σύνδεσμος δεν είναι διαθέσιμος.';

  @override
  String get claimFailed => 'Η είσπραξη απέτυχε. Δοκίμασε ξανά.';

  @override
  String get claimNeedsWallet =>
      'Το πορτοφόλι σου ετοιμάζεται ακόμα. Δοκίμασε ξανά σε λίγο.';

  @override
  String get shareMarketShareLink => 'Αποστολή συνδέσμου';

  @override
  String shareMarketLookAt(String title, String link) {
    return 'Δες αυτό στο Kute: $title $link';
  }

  @override
  String shareMarketChance(String chance) {
    return '$chance% πιθανότητα';
  }

  @override
  String get sendRecipientSearchHint => 'Όνομα, κινητό ή διεύθυνση κρύπτο';

  @override
  String get sendRecipientSearchHintNoPhone => 'Όνομα ή διεύθυνση κρύπτο';

  @override
  String get sendMoveToYourDollars => 'Μεταφορά στα Δολάριά σου';

  @override
  String get sendMoveToYourBitcoin => 'Μεταφορά στο Bitcoin σου';

  @override
  String sendWhatTitle(String name) {
    return 'Αποστολή σε $name';
  }

  @override
  String get sendWhatSubtitle => 'Τι στέλνεις;';

  @override
  String get sendWhatGift => 'Μια πρόβλεψη ή επένδυση';

  @override
  String get sendDollarsTitle => 'Αποστολή δολαρίων';

  @override
  String sendCoinTitle(String coin) {
    return 'Αποστολή $coin';
  }

  @override
  String get sendContacts => 'Επαφές';

  @override
  String get sendToAFriend => 'Αποστολή σε φίλο';

  @override
  String get sendToAFriendSub => 'Το εισπράττουν με το Kute, χωρίς πορτοφόλι';

  @override
  String get sendDollarsToAFriend => 'Στείλε δολάρια σε φίλο';

  @override
  String get sendSomeoneElse => 'Κάποιος άλλος';

  @override
  String get sendAllowContactsInSettings =>
      'Επίτρεψε τις επαφές στις Ρυθμίσεις';

  @override
  String get sendAllowContactsInSettingsSub =>
      'Το Kute δείχνει μόνο τις επαφές που επιτρέπεις';

  @override
  String get sendNoContactsMatch => 'Δεν βρέθηκαν επαφές';

  @override
  String get sendContactsSearchHint => 'Αναζήτηση επαφών';

  @override
  String get sendContactsSeeYours => 'Δες τις επαφές σου';

  @override
  String get sendContactsSeeYoursSub =>
      'Στείλε σε φίλους από τις επαφές του τηλεφώνου σου';

  @override
  String sendLinkToPhone(String phone) {
    return 'Στείλε σύνδεσμο στο $phone';
  }

  @override
  String get sendBadgeKute => 'Στο Kute';

  @override
  String get sendBadgeLightning => 'Διεύθυνση Lightning';

  @override
  String get usdReceiveFromYourBitcoin => 'Από το Bitcoin σου';

  @override
  String get receiveFromYourDollars => 'Από τα Δολάρια';

  @override
  String usdDollarsBalanceLine(String amount) {
    return '$amount σε Δολάρια';
  }

  @override
  String get receiveBitcoinAndLightning => 'Bitcoin και Lightning';

  @override
  String get sendRailBitcoinOnchain => 'Bitcoin · on-chain';

  @override
  String get sendRailLightning => 'Lightning';

  @override
  String get sendRailSpark => 'Spark';

  @override
  String usdSendNotNetworkAddress(String network) {
    return 'Δεν είναι διεύθυνση $network';
  }

  @override
  String usdSendResolvedRail(String network, String asset) {
    return '$network · $asset';
  }

  @override
  String get sendPickMarket => 'Στείλε μια πρόβλεψη ή επένδυση';

  @override
  String get sendPickMarketSub => 'Αναζήτησε μια αγορά και διάλεξε πλευρά';

  @override
  String get sendPickMarketSearchHint =>
      'Αναζήτηση σε προβλέψεις και επενδύσεις';

  @override
  String get sendPickMarketNoResults => 'Δεν βρέθηκε τίποτα';

  @override
  String get sendPickSideSub => 'Διάλεξε την πλευρά που θα λάβουν';

  @override
  String get shareSendAgainWhatsApp => 'Στείλε ξανά μέσω WhatsApp';

  @override
  String get shareSendAgainSms => 'Στείλε ξανά μέσω SMS';

  @override
  String get sendToLabel => 'Αποστολή σε';

  @override
  String get predictionsChance => 'πιθανότητα';

  @override
  String get actionSoon => 'Σύντομα';

  @override
  String get sendDollarsCaption => '\$ · stocks · ₿';

  @override
  String get buyDollarsAction => 'Αγορά δολαρίων';

  @override
  String get passkeyPrfUnsupportedTitle =>
      'Αυτή η διαχείριση κωδικών δεν μπορεί να κρατήσει το πορτοφόλι σου στο Kute';

  @override
  String get passkeyPrfUnsupportedBody =>
      'Δεν υποστηρίζει το κλειδί που χρειάζεται το Kute, οπότε δεν δημιουργήθηκε τίποτα.';

  @override
  String get passkeyPrfUseApplePasswords => 'Χρήση Apple Συνθηματικά';

  @override
  String get passkeyPrfUseGooglePasswordManager =>
      'Χρήση Διαχείρισης κωδικών πρόσβασης Google';

  @override
  String get passkeyPrfPickApplePasswords =>
      'Διάλεξε Συνθηματικά όταν σου ζητηθεί';

  @override
  String get passkeyPrfPickGooglePasswordManager =>
      'Διάλεξε Διαχείριση κωδικών πρόσβασης Google όταν σου ζητηθεί';

  @override
  String get passkeyPrfUsePhraseInstead =>
      'Χρήση φράσης ανάκτησης αντί γι\' αυτό';

  @override
  String get passkeyPrfTryAgain => 'Δοκίμασε ξανά';

  @override
  String get passkeyPrfSignInTitle =>
      'Αυτή η διαχείριση κωδικών δεν επέστρεψε το κλειδί σου για το Kute';

  @override
  String get passkeyPrfSignInBody =>
      'Δεν άλλαξε τίποτα. Δοκίμασε ξανά και διάλεξε τη διαχείριση κωδικών που έχει το passkey σου για το Kute.';

  @override
  String get passkeyPrfRestoreBody =>
      'Δεν υποστηρίζει το κλειδί που χρειάζεται το Kute για να ανοίξει το πορτοφόλι σου. Κάνε επαναφορά με τη φράση ανάκτησης.';

  @override
  String get passkeyPrfRestoreWithPhrase => 'Επαναφορά με τη φράση ανάκτησης';

  @override
  String get passkeyChoiceWorksWithApple => 'Λειτουργεί με Apple Συνθηματικά';

  @override
  String get passkeyChoiceWorksWithGoogle =>
      'Λειτουργεί με τη Διαχείριση κωδικών πρόσβασης Google';

  @override
  String get sendRecipientSendingTo => 'Αποστολή σε';

  @override
  String get sendRecipientChange => 'Αλλαγή';

  @override
  String get sendOtherContacts => 'Άλλες επαφές';

  @override
  String get chartSheetTitle => 'Γράφημα';

  @override
  String get chartIndEmaNote => 'Βραχυπρόθεσμη τάση που αλλάζει γρήγορα';

  @override
  String get chartIndBb => 'Ζώνες Bollinger';

  @override
  String get chartIndBbNote => 'Πόσο ταλαντεύεται συνήθως η τιμή';

  @override
  String get chartIndRsiNote => 'Αν οι αγορές ή οι πωλήσεις έχουν παρατραβήξει';

  @override
  String get chartIndMacdNote => 'Η ορμή στρέφεται πάνω ή κάτω';

  @override
  String get chartIndVwapNote =>
      'Μέση τιμή που πληρώθηκε, σταθμισμένη με τον όγκο';

  @override
  String get chartIndVolumeNote => 'Πόσα διαπραγματεύτηκαν σε κάθε περίοδο';

  @override
  String get chartReset => 'Επαναφορά';

  @override
  String chartPaneLimit(String name) {
    return 'Το $name απενεργοποιήθηκε: χωράνε δύο κάτω από το γράφημα';
  }

  @override
  String get chartToolCursor => 'Δείκτης';

  @override
  String get chartToolHorizontalLine => 'Οριζόντια γραμμή';

  @override
  String get chartToolPriceLine => 'Γραμμή τιμής';

  @override
  String get chartPriceLines => 'Γραμμές τιμής';

  @override
  String get chartPriceLineNew => 'Νέα γραμμή';

  @override
  String get chartPriceLineNewNote =>
      'Ελέγχεται μόνο όσο το Kute είναι ανοιχτό';

  @override
  String get chartPriceLineAbove => 'Πάνω από την τιμή';

  @override
  String get chartPriceLineBelow => 'Κάτω από την τιμή';

  @override
  String chartPriceLineReachedOn(String when) {
    return 'Επιτεύχθηκε $when';
  }

  @override
  String chartPriceLineReachedToast(String coin, String price) {
    return 'Το $coin έφτασε τα $price';
  }

  @override
  String chartPriceLineLimit(int count) {
    return 'Έχετε $count γραμμές τιμής. Αφαιρέστε μία για να προσθέσετε άλλη.';
  }

  @override
  String get chartPriceLineAtPrice =>
      'Αυτή είναι η τρέχουσα τιμή. Επιλέξτε επίπεδο πάνω ή κάτω από αυτήν.';

  @override
  String get chartPriceLineTooFar =>
      'Είναι πολύ μακριά από την τιμή. Επιλέξτε πιο κοντινό επίπεδο.';

  @override
  String get chartPriceLineRemoveTitle => 'Αφαίρεση αυτής της γραμμής τιμής;';

  @override
  String chartPriceLineRemoveBody(String coin, String price) {
    return '$coin στα $price';
  }

  @override
  String get chartPriceLineRemoveCta => 'Αφαίρεση';

  @override
  String get chartMoreTools => 'Περισσότερα';

  @override
  String get chartColor => 'Χρώμα';

  @override
  String get chartBlueColor => 'Μπλε';

  @override
  String get chartLineSolid => 'Συνεχής γραμμή';

  @override
  String get chartLineDashed => 'Διακεκομμένη γραμμή';

  @override
  String get chartExtendLine => 'Επέκταση προς τα δεξιά';

  @override
  String get chartLock => 'Κλείδωμα';

  @override
  String get chartUnlock => 'Ξεκλείδωμα';

  @override
  String get chartDuplicate => 'Αντιγραφή';

  @override
  String chartHintTapFirstPoint(String tool) {
    return 'Πάτησε το πρώτο σημείο: $tool';
  }

  @override
  String get chartHintTapSecondPoint => 'Τώρα πάτησε το δεύτερο σημείο.';

  @override
  String chartHintToolKept(String tool) {
    return 'Το $tool μένει ενεργό. Πάτησέ το για να σταματήσεις.';
  }

  @override
  String get chartHintLocked =>
      'Κλειδωμένο. Ξεκλείδωσέ το για να το μετακινήσεις.';

  @override
  String get chartHintPickToolKeep =>
      'Διάλεξε εργαλείο. Πάτησε δύο φορές για να μείνει ενεργό.';

  @override
  String hlAboutTradedOn(String venue, String kind) {
    return 'Διαπραγματεύεται στο $venue · $kind';
  }

  @override
  String hlAboutMarketLabel(String name, String ticker) {
    return '$name ($ticker)';
  }

  @override
  String hlAboutFallbackBuilder(String market, String kind, String venue) {
    return '$market · $kind που διαπραγματεύεται στο $venue μέσω Hyperliquid.';
  }

  @override
  String hlAboutFallbackMain(String market, String kind) {
    return '$market · $kind που διαπραγματεύεται στο Hyperliquid.';
  }

  @override
  String get hlAboutKindCryptoPerp => 'ένα perpetual σε κρυπτοτοken';

  @override
  String get hlAboutKindStockPerp => 'ένα perpetual συνδεδεμένο με μετοχή';

  @override
  String get hlAboutKindCommodityPerp =>
      'ένα perpetual συνδεδεμένο με εμπόρευμα';

  @override
  String get hlAboutKindIndexPerp => 'ένα perpetual συνδεδεμένο με δείκτη';

  @override
  String get hlAboutKindFxPerp => 'ένα perpetual σε ζεύγος νομισμάτων';

  @override
  String get hlAboutKindPreIpoPerp =>
      'ένα perpetual σε ιδιωτική εταιρεία πριν από την IPO της';

  @override
  String get hlAboutKindRatesPerp => 'ένα perpetual σε επιτόκιο';

  @override
  String get hlAboutKindPerp => 'ένα perpetual';

  @override
  String get hlAboutKindSpot => 'ένα spot token';

  @override
  String get hlAboutKindStockSpot => 'ένα spot token που ακολουθεί μια μετοχή';

  @override
  String get hlAboutKindCommoditySpot =>
      'ένα spot token που ακολουθεί ένα εμπόρευμα';

  @override
  String get hlAboutKindIndexSpot => 'ένα spot token που ακολουθεί έναν δείκτη';

  @override
  String get receiptAskWhatHappened => 'Τι έγινε εδώ;';

  @override
  String receiptCardOnSide(String side) {
    return 'Είμαι με το $side';
  }

  @override
  String get receiptCardEntryChance => 'Πιθανότητα όταν μπήκα';

  @override
  String get receiptCardCashedOut => 'Ρευστοποιήθηκε';

  @override
  String receiptCardSoldFor(String amount) {
    return 'Πουλήθηκε για $amount';
  }

  @override
  String get receiptCardNotThisTime => 'Όχι αυτή τη φορά';

  @override
  String get receiptCardPaidOut => 'Πληρώθηκε';

  @override
  String get receiptCardMoved => 'Μεταφέρθηκε';

  @override
  String get receiptEdgeNoBank => 'Καμία τράπεζα δεν τραυματίστηκε.';

  @override
  String get receiptEdgeSentNext => 'Στάλθηκε. Επόμενο.';

  @override
  String get receiptEdgeLanded => 'Έφτασε. Χωρίς φόρμες.';

  @override
  String get receiptEdgeIncoming => 'Έρχεται. Η υπομονή είναι λειτουργία.';

  @override
  String get receiptEdgeMoved => 'Ίδια χρήματα. Καλύτερη θέση.';

  @override
  String get receiptEdgeStacked => 'Μάζεψα λίγο ακόμα.';

  @override
  String get receiptEdgeTookSome => 'Πήρα κάτι από το τραπέζι.';

  @override
  String get receiptEdgeLockedIn => 'Κλειδώθηκε. Τώρα περιμένουμε.';

  @override
  String get receiptEdgeOnRecord => 'Η πρόβλεψή μου. Επίσημα.';

  @override
  String get receiptEdgeTookWin => 'Πήρα το κέρδος και έφυγα.';

  @override
  String get receiptEdgeCutIt => 'Το έκοψα. Προχωράω.';

  @override
  String get receiptEdgeInAndOut => 'Μέσα και έξω.';

  @override
  String get receiptEdgeWrongToday => 'Λάθος σήμερα. Ξανά αύριο.';

  @override
  String get receiptEdgeLesson => 'Το μάθημα πληρώθηκε ολόκληρο.';

  @override
  String get receiptEdgeCollected => 'Το είπα. Το εισέπραξα.';

  @override
  String get receiptEdgeOpened => 'Μέσα. Τώρα είναι σειρά της αγοράς.';

  @override
  String get receiptResult => 'Αποτέλεσμα';

  @override
  String get categoryFilterPrompt => 'Φίλτρο';

  @override
  String activityPaidFrom(String source) {
    return 'Πληρώθηκε από $source';
  }

  @override
  String activityPaidFromBoth(String first, String second) {
    return 'Πληρώθηκε από $first και $second';
  }

  @override
  String predictNextWindow(String time) {
    return 'Επόμενο · $time';
  }

  @override
  String predictRoundWindow(String asset, String start, String end) {
    return '$asset Πάνω ή Κάτω · $start–$end';
  }

  @override
  String predictUpOrDownCompact(String asset, int minutes) {
    return '$asset Πάνω ή Κάτω · $minutesλ';
  }

  @override
  String get sendFrequent => 'Συχνές';

  @override
  String get sendAllContacts => 'Όλες οι επαφές';

  @override
  String get shareCardReadyTitle => 'Η κάρτα σου είναι έτοιμη';

  @override
  String shareCardToday(String change) {
    return '$change σήμερα';
  }

  @override
  String shareCardForNamed(String name) {
    return '$name, για σένα';
  }

  @override
  String get shareCardForYou => 'Για σένα';

  @override
  String shareCardPickForNamed(String name) {
    return '$name, μια επιλογή για σένα';
  }

  @override
  String get shareCardPickForYou => 'Μια επιλογή για σένα';

  @override
  String get shareCardInvestmentForYou => 'Μια επένδυση για σένα';

  @override
  String shareCardInvestmentForNamed(String name) {
    return '$name, μια επένδυση για σένα';
  }

  @override
  String shareCardPositionInvest(String side, String asset) {
    return '$side $asset';
  }

  @override
  String shareCardOutcomeToWin(String outcome) {
    return 'Νίκη για $outcome';
  }

  @override
  String shareCardInBitcoin(String amount) {
    return 'σε bitcoin · $amount';
  }

  @override
  String get shareCardClaimOnKute => 'Πάρ\' το στο Kute';

  @override
  String get shareEdgeStockEarly => 'Κάποιοι αγοράζουμε πριν από τους τίτλους.';

  @override
  String shareEdgeStockWelcome(String change) {
    return 'Πάνω $change. Παρακαλώ.';
  }

  @override
  String shareEdgeStockToldYou(String name) {
    return '$name. Σου τα \'λεγα.';
  }

  @override
  String get shareEdgeStockDiscount => 'Έκπτωση, όχι καταστροφή.';

  @override
  String get shareEdgeStockPanic => 'Αγοράζω όσο εσύ πανικοβάλλεσαι.';

  @override
  String shareEdgePredictionEarly(String chance) {
    return '$chance λένε ότι είμαι νωρίς, όχι λάθος.';
  }

  @override
  String shareEdgePredictionCrowd(String chance) {
    return 'Το $chance του πλήθους κάνει λάθος.';
  }

  @override
  String get shareEdgePredictionDare => 'Πάρε την άλλη πλευρά. Τόλμησε.';

  @override
  String get shareEdgePredictionPolitics =>
      'Οι δημοσκοπήσεις είναι απόψεις. Αυτό είναι χρήμα.';

  @override
  String shareEdgePredictionSports(String outcome) {
    return '$outcome ή τίποτα.';
  }

  @override
  String get shareEdgeMoneyWisely => 'Ξόδεψέ τα σοφά. Ή και όχι.';

  @override
  String get shareEdgeMoneyFlex => 'Θεώρησέ το flex.';

  @override
  String get shareEdgeMoneyBitcoin => 'Δωρεάν bitcoin. Σπάνιο θέαμα.';

  @override
  String get shareEdgeBragPattern => 'Όχι τύχη. Αναγνώριση μοτίβων.';

  @override
  String shareEdgeBragScrolling(String amount) {
    return '$amount όσο εσύ έκανες scroll.';
  }

  @override
  String get shareEdgeBragStillTrading =>
      'Βαθιά στο μείον, ακόμα κάνω trading.';

  @override
  String shareEdgeBragCharacter(String amount) {
    return 'Χτίζω χαρακτήρα, $amount τη φορά.';
  }

  @override
  String get shareEdgePatience => 'Η υπομονή είναι κι αυτή θέση.';

  @override
  String shareCardChanceOf(String outcome) {
    return 'Πιθανότητα για $outcome';
  }

  @override
  String shareCardAmountOn(String amount, String outcome) {
    return '$amount στο $outcome';
  }

  @override
  String get bragMyPosition => 'Η θέση μου';

  @override
  String get shareCardOutcomeYes => 'Ναι';

  @override
  String get shareCardOutcomeNo => 'Όχι';

  @override
  String shareCardHeadlineUp(String name, String price, String change) {
    return '$name: $price, άνοδος $change σήμερα';
  }

  @override
  String shareCardHeadlineDown(String name, String price, String change) {
    return '$name: $price, πτώση $change σήμερα';
  }

  @override
  String shareCardHeadlineIs(String name, String price) {
    return '$name: $price';
  }

  @override
  String shareCardHeadlinePreIpo(String name, String price) {
    return '$name: τεκμαρτή τιμή $price';
  }

  @override
  String shareCardHeadlineBarrel(String name, String price) {
    return '$name: $price το βαρέλι';
  }

  @override
  String shareCardHeadlineOunce(String name, String price) {
    return '$name: $price την ουγγιά';
  }

  @override
  String shareCardHeadlineAt(String name, String price) {
    return '$name: $price';
  }

  @override
  String shareCardHeadlinePoliticsNamed(String outcome, String chance) {
    return 'Αγορές: $outcome με πιθανότητα $chance';
  }

  @override
  String shareCardHeadlinePoliticsBinary(String chance) {
    return 'Αγορές: πιθανότητα $chance';
  }

  @override
  String shareCardHeadlineSportsVs(
      String outcome, String chance, String opponent) {
    return 'Φαβορί: $outcome με $chance έναντι $opponent';
  }

  @override
  String shareCardHeadlineSportsFav(String outcome, String chance) {
    return 'Φαβορί: $outcome με $chance';
  }

  @override
  String shareCardHeadlineSportsToWin(String outcome, String chance) {
    return '$outcome: $chance για νίκη';
  }

  @override
  String shareCardHeadlineCryptoBinary(String chance) {
    return 'Πιθανότητες $chance να συμβεί';
  }

  @override
  String shareCardHeadlineCryptoNamed(String chance, String outcome) {
    return 'Πιθανότητες $chance για $outcome';
  }

  @override
  String shareCardHeadlineEconomyBinary(String chance) {
    return '$chance πιθανότητα να συμβεί';
  }

  @override
  String shareCardHeadlineEconomyNamed(String chance, String outcome) {
    return '$chance πιθανότητα για $outcome';
  }

  @override
  String shareCardHeadlineSayYes(String chance) {
    return '$chance λένε ναι';
  }

  @override
  String shareCardHeadlineSayNo(String chance) {
    return '$chance λένε όχι';
  }

  @override
  String shareCardHeadlineFallback(String outcome, String chance) {
    return '$outcome: πιθανότητα $chance';
  }

  @override
  String claimCardFromFriendNamed(String name) {
    return '$name, ένας φίλος σου στέλνει';
  }

  @override
  String get claimCardFromFriend => 'Ένας φίλος σου στέλνει';

  @override
  String claimCardPickNamed(String name) {
    return '$name, ένας φίλος σου στέλνει μια επιλογή';
  }

  @override
  String get claimCardPick => 'Ένας φίλος σου στέλνει μια επιλογή';

  @override
  String get claimCardTapClaim => 'Δικά σου. Πάτα Είσπραξη.';

  @override
  String get bragWonCaps => 'Το είπα';

  @override
  String bragWonFrom(String entry) {
    return 'Νίκη από $entry';
  }

  @override
  String bragWonPaidPayout(String paid, String payout) {
    return 'Πλήρωσα $paid · Πήρα $payout';
  }

  @override
  String get bragWonAction => 'Κάνε φιγούρα με αυτή τη νίκη';

  @override
  String get bragEdgeWonReceipts => 'Κρίθηκε. Οι αποδείξεις συνημμένες.';

  @override
  String bragEdgeWonAgedWell(String entry) {
    return 'Μπήκα στα $entry. Βγήκε σωστό.';
  }

  @override
  String bragEdgeWonRight(String amount) {
    return '$amount επειδή είχα δίκιο.';
  }

  @override
  String get challengeToggle => 'Προκάλεσέ τους';

  @override
  String get challengeToggleSub => 'Προκάλεσέ τους να πάρουν την άλλη πλευρά';

  @override
  String get challengeCaps => 'Σε προκαλώ';

  @override
  String challengeCapsNamed(String name) {
    return '$name, σε προκαλώ';
  }

  @override
  String get challengeCapsRecipient => 'Ένας φίλος σε προκαλεί';

  @override
  String challengeCapsRecipientNamed(String name) {
    return '$name, σε προκαλούν';
  }

  @override
  String get challengeMySide => 'Η πλευρά μου';

  @override
  String get challengeFriendSide => 'Ο φίλος';

  @override
  String get challengeYourSide => 'Η πλευρά σου;';

  @override
  String challengeStake(String amount) {
    return '$amount για να παίξεις, κερνάω εγώ';
  }

  @override
  String challengeEdgeWrong(String side) {
    return 'Είμαι με το $side. Λάθος; Πάρε την άλλη πλευρά.';
  }

  @override
  String challengeEdgeFight(String side) {
    return 'Λέω $side. Θα τα βάλεις μαζί μου;';
  }

  @override
  String challengeEdgeProve(String side) {
    return '$side. Απόδειξε ότι κάνω λάθος.';
  }

  @override
  String challengeEdgeMove(String side) {
    return 'Διάλεξα $side. Σειρά σου.';
  }

  @override
  String get shareEdgeMoneyNoStrings => 'Χωρίς ψιλά γράμματα. Το έλεγξα.';

  @override
  String get shareEdgeMoneyMakeItText => 'Λεφτά, αλλά σαν μήνυμα.';

  @override
  String get shareEdgeMoneyLowBar => 'Ταχύτερο από τράπεζα. Χαμηλός πήχης.';

  @override
  String get shareEdgeMoneyNoForms => 'Χωρίς φόρμες. Χωρίς κουβεντούλα.';

  @override
  String get shareEdgeMoneyActNatural => 'Έκπληξη. Κάνε πως δεν τρέχει τίποτα.';

  @override
  String get shareEdgeMoneyInAdvance => 'Παρακαλώ, εκ των προτέρων.';

  @override
  String shareEdgeMoneyNoQuestions(String amount) {
    return '$amount, χωρίς ερωτήσεις.';
  }

  @override
  String get shareEdgeMoneyNotALoan => 'Δώρο. Όχι δάνειο. Μάλλον.';

  @override
  String get shareEdgeMoneyAllAtOnce => 'Μην τα φας όλα μαζί.';

  @override
  String get shareEdgeMoneyGetUsed => 'Μην το συνηθίσεις.';

  @override
  String get shareEdgeMoneyLittleEgo => 'Με αγάπη. Και λίγο εγωισμό.';

  @override
  String get shareEdgeMoneyNoBank => 'Καμία τράπεζα δεν ρωτήθηκε.';

  @override
  String get shareEdgeMoneyHandlePatience => 'Bitcoin. Χειριστείτε με υπομονή.';

  @override
  String get shareEdgeMoneyStackResponsibly => 'Μαζεύετε υπεύθυνα.';

  @override
  String get shareEdgeMoneyNoLecture => 'Bitcoin. Χωρίς κήρυγμα.';

  @override
  String get shareEdgeMoneyTinySats => 'Λίγα sats. Μεγάλη ευθύνη.';

  @override
  String get shareEdgeMoneySameDollars => 'Ψηφιακά δολάρια. Ίδια δολάρια.';

  @override
  String get shareEdgeMoneyNoEnvelope => 'Μετρητά, χωρίς τον φάκελο.';

  @override
  String get shareEdgeMoneyNoExchange => 'Δολάρια. Χωρίς ισοτιμία αεροδρομίου.';

  @override
  String get shareEdgePickScreenshot => 'Η πρόβλεψή μου. Κράτα screenshot.';

  @override
  String get shareEdgePickSaidFirst => 'Για το αρχείο: το είπα πρώτα εγώ.';

  @override
  String shareEdgePickFinalAnswer(String side) {
    return '$side. Τελική απάντηση.';
  }

  @override
  String get shareEdgePickStrongOpinion => 'Όχι συμβουλή. Απλώς έντονη άποψη.';

  @override
  String get shareEdgePickDidReading => 'Έκανα το διάβασμά μου. Σχεδόν.';

  @override
  String get shareEdgePickToldYouSo => 'Το κρατάω για το «σου τα \'λεγα».';

  @override
  String get shareEdgePickConviction => 'Η σιγουριά μού πάει.';

  @override
  String get shareEdgePickNotFree => 'Οι απόψεις είναι δωρεάν. Αυτή όχι.';

  @override
  String shareEdgePickAmountSays(String amount, String side) {
    return 'Τα $amount λένε $side.';
  }

  @override
  String get shareEdgePickLowDrama => 'Λίγο δράμα. Πολλή σιγουριά.';

  @override
  String get shareEdgePickInsufferable => 'Αν βγει, δεν θα με αντέχεις.';

  @override
  String get shareEdgePickRevolutionary => 'Με το φαβορί. Επαναστατικό.';

  @override
  String shareEdgePickSmartCrowd(String chance) {
    return '$chance συμφωνούν. Έξυπνο πλήθος.';
  }

  @override
  String get shareEdgePickSafePick => 'Ασφαλής επιλογή. Πάντως επιλογή.';

  @override
  String get shareEdgePickWithOdds => 'Πήγα με τις πιθανότητες. Σοκ.';

  @override
  String get shareEdgePickOnPurpose => 'Αουτσάιντερ. Επίτηδες.';

  @override
  String shareEdgePickOnlySee(String chance) {
    return 'Μόνο το $chance το βλέπει. Μια χαρά.';
  }

  @override
  String get shareEdgePickLongShot => 'Λίγες πιθανότητες. Λίγες εξηγήσεις.';

  @override
  String get shareEdgePickContrarian => 'Πάω κόντρα. Δεν μπερδεύτηκα.';

  @override
  String get shareEdgeTopicDebates => 'Ντιμπέιτ: θόρυβος. Ποσοστά: όχι.';

  @override
  String get shareEdgeTopicCoach => 'Σήμερα όλοι είναι προπονητές.';

  @override
  String get shareEdgeTopicVolatility => 'Με μεταβλητότητα. Χωρίς επιβάρυνση.';

  @override
  String get shareEdgeTopicMinutes => 'Διάβασα τα πρακτικά. Όλα.';

  @override
  String get shareEdgeMarketPickOrWatch => 'Διάλεξε πλευρά. Ή απλώς κοίτα.';

  @override
  String get shareEdgeMarketHasOdds => 'Απόψεις δωρεάν. Αυτή με ποσοστά.';

  @override
  String get shareEdgeMarketUntilResolves => 'Όλοι ειδικοί, μέχρι να κριθεί.';

  @override
  String get shareEdgeMarketGroupChat => 'Group chat, από εδώ τα ποσοστά.';

  @override
  String get shareEdgeMarketHotTakes => 'Καυτές απόψεις δεκτές. Με ποσοστά.';

  @override
  String get shareEdgeMarketJustMarket => 'Όχι συμβουλή. Απλώς η αγορά.';

  @override
  String get shareEdgeMarketOddsMove => 'Τα ποσοστά κινούνται. Η ερώτηση όχι.';

  @override
  String get shareEdgeMarketYourCall => 'Εσύ αποφασίζεις. Χωρίς πίεση.';

  @override
  String get shareEdgeMarketDiscuss => 'Συζητήστε. Ήρεμα.';

  @override
  String get shareEdgeMarketWhereLand => 'Εσύ με ποιους είσαι;';

  @override
  String shareEdgeMarketSayDiscuss(String chance, String side) {
    return '$chance λένε $side. Συζητήστε.';
  }

  @override
  String get shareEdgeMarketHarder => 'Ναι ή όχι. Ακούγεται εύκολο.';

  @override
  String get shareEdgeMarketTwoAnswers => 'Μία ερώτηση. Δύο απαντήσεις.';

  @override
  String shareEdgeMarketNotGuarantee(String chance) {
    return 'Το $chance δεν είναι εγγύηση.';
  }

  @override
  String get shareEdgeMarketFeelings => 'Απλή ερώτηση. Περίπλοκα συναισθήματα.';

  @override
  String get shareEdgeMarketLikely => 'Πιθανό δεν σημαίνει σίγουρο.';

  @override
  String shareEdgeMarketLeads(String leader) {
    return '$leader μπροστά. Τίποτα δεν κρίθηκε.';
  }

  @override
  String shareEdgeMarketCoronation(String chance) {
    return 'Το $chance δεν είναι στέψη.';
  }

  @override
  String shareEdgeMarketHistoryWait(String leader) {
    return 'Γράφημα: $leader. Ιστορία: περίμενε.';
  }

  @override
  String get shareEdgeMarketAskTomorrow => 'Φαβορί σήμερα. Ρώτα ξανά αύριο.';

  @override
  String get shareEdgeMarketCrowdedField => 'Πολλοί υποψήφιοι. Μία απάντηση.';

  @override
  String shareEdgeMarketStayTuned(String leader, String chance) {
    return '$leader στο $chance. Συνεχίζεται.';
  }

  @override
  String get shareEdgeMarketLeadingNotWinning =>
      'Το προβάδισμα δεν είναι νίκη.';

  @override
  String get shareEdgeMarketNotSureThing => 'Φαβορί, όχι σίγουρο.';

  @override
  String get shareEdgeMarketUpsets => 'Εκπλήξεις γίνονται. Φαβορί επίσης.';

  @override
  String get shareEdgeMarketGameDecides =>
      'Αποφασίζει ο αγώνας. Όχι τα σχόλια.';

  @override
  String get shareEdgeMarketOddsDontPlay =>
      'Τα ποσοστά δεν μπαίνουν στο γήπεδο.';

  @override
  String get shareEdgeMarketScoreboard => 'Τώρα κουβέντα. Μετά το σκορ.';

  @override
  String challengeEdgeComeAtMe(String side) {
    return '$side. Έλα, αν τολμάς.';
  }

  @override
  String challengeEdgeOnNotice(String side) {
    return 'Λέω $side. Έχεις ειδοποιηθεί.';
  }

  @override
  String challengeEdgeTalkCheap(String side) {
    return '$side. Λόγια φτηνά. Διάλεξε πλευρά.';
  }

  @override
  String challengeEdgeScared(String side) {
    return '$side. Φοβάσαι; Λογικό.';
  }

  @override
  String challengeEdgeKnowBetter(String side) {
    return '$side. Εκτός αν ξέρεις καλύτερα.';
  }

  @override
  String challengeEdgeTurnWrong(String side) {
    return 'Λέω $side. Σειρά σου να πέσεις έξω.';
  }

  @override
  String challengeEdgeNotSorry(String side) {
    return '$side, και δεν ζητώ συγγνώμη.';
  }

  @override
  String challengeEdgeAllYours(String side) {
    return 'Πήρα το $side. Η άλλη πλευρά δική σου.';
  }

  @override
  String challengeEdgeConvince(String side) {
    return '$side. Πείσε με για το αντίθετο.';
  }

  @override
  String challengeEdgeSeeYou(String side) {
    return '$side. Τα λέμε στο αποτέλεσμα.';
  }

  @override
  String challengeEdgeReceipts(String side) {
    return 'Λέω $side. Φέρε αποδείξεις.';
  }

  @override
  String get shareEdgeStockJustChart => 'Όχι συμβουλή. Απλώς ένα γράφημα.';

  @override
  String get shareEdgeStockFeelings => 'Το γράφημα δεν έχει συναισθήματα.';

  @override
  String shareEdgeStockHeardOfIt(String name) {
    return '$name. Ίσως το έχεις ακουστά.';
  }

  @override
  String get shareEdgeStockActNormal => 'Πράσινη μέρα. Φέρσου φυσιολογικά.';

  @override
  String shareEdgeStockJustChange(String change) {
    return 'Ηρέμησε. Μόνο $change είναι.';
  }

  @override
  String get shareEdgeStockIKnew => 'Δεν λέω ότι το ήξερα. Αλλά το ήξερα.';

  @override
  String get shareEdgeStockTomorrow => 'Πάνω σήμερα. Το αύριο δεν με αφορά.';

  @override
  String shareEdgeStockGreenLooks(String name) {
    return '$name στα πράσινα. Ταιριάζει.';
  }

  @override
  String get shareEdgeStockEgoSteady => 'Το γράφημα πάνω. Το εγώ σταθερό.';

  @override
  String get shareEdgeStockDontClap => 'Μη χειροκροτείς. Απλώς κοίτα.';

  @override
  String get shareEdgeStockDoubleDigits => 'Διψήφιο. Θα το επιτρέψω.';

  @override
  String shareEdgeStockCheckShorts(String change) {
    return 'Πάνω $change. Οι short είναι καλά;';
  }

  @override
  String get shareEdgeStockCalmAsEver => 'Κόκκινη μέρα. Ήρεμα, όπως πάντα.';

  @override
  String shareEdgeStockZoomOut(String change) {
    return 'Κάτω $change. Κάνε zoom out.';
  }

  @override
  String get shareEdgeStockPanicOptional =>
      'Πτώση; Ο πανικός είναι προαιρετικός.';

  @override
  String shareEdgeStockCharacterArc(String change) {
    return 'Κάτω $change. Εξέλιξη χαρακτήρα.';
  }

  @override
  String get shareEdgeStockPlotTwist => 'Βουτιά, όχι ανατροπή πλοκής.';

  @override
  String get shareEdgeStockStillHere => 'Κάτω σήμερα. Ακόμα εδώ.';

  @override
  String get shareEdgeStockAsIntended => 'Μεταβλητότητα: όπως σχεδιάστηκε.';

  @override
  String get shareEdgeStockBadDay => 'Κάθε γράφημα έχει κακές μέρες.';

  @override
  String shareEdgeStockDeepBreaths(String change) {
    return 'Κάτω $change. Βαθιές ανάσες.';
  }

  @override
  String get shareEdgeStockRiveting => 'Δεν έγινε τίποτα. Συναρπαστικό.';

  @override
  String get shareEdgeStockBoringUnderrated =>
      'Επίπεδη μέρα. Το βαρετό υποτιμάται.';

  @override
  String get shareEdgeStockSideways => 'Το πλάγια είναι κι αυτό κατεύθυνση.';

  @override
  String get shareEdgeStockSuspicious => 'Χωρίς δράμα σήμερα. Ύποπτο.';

  @override
  String get shareEdgeStockNap => 'Το γράφημα πήρε έναν υπνάκο.';

  @override
  String get shareEdgeStockPaintDry => 'Παρακολουθώ το τίποτα. Επαγγελματικά.';

  @override
  String get shareEdgeStockUnchanged => 'Αμετάβλητο. Ατάραχο.';

  @override
  String get shareEdgeStockShortUnbothered => 'Short, και με απόλυτη ηρεμία.';

  @override
  String get shareEdgeStockNotEverythingUp => 'Δεν ανεβαίνουν όλα.';

  @override
  String get shareEdgeStockGravity => 'Και η βαρύτητα είναι στρατηγική.';

  @override
  String get shareEdgeStockShortHype => 'Short στο hype. Ευγενικά.';

  @override
  String get shareEdgeStockShortContrarian => 'Πάω κόντρα. Με γράφημα.';

  @override
  String get shareEdgeStockFlipSide => 'Κάποιος πρέπει να πάει κόντρα.';

  @override
  String shareEdgeStockAsPlanned(String change) {
    return 'Κάτω $change. Όπως το σχεδίασα.';
  }

  @override
  String get shareEdgeStockICanWait => 'Πάνω σήμερα. Μπορώ να περιμένω.';

  @override
  String get shareEdgeBragQuietlyGreen => 'Ήσυχα στα πράσινα.';

  @override
  String get shareEdgeBragGreenSuits => 'Το πράσινο μού πάει.';

  @override
  String get shareEdgeBragCopyMe => 'Θα εξηγούσα, αλλά θα με αντέγραφες.';

  @override
  String get shareEdgeBragHumbleWorking => 'Ταπεινότητα; Δουλεύεται.';

  @override
  String get shareEdgeBragNotVibes => 'Αποτελέσματα, όχι vibes.';

  @override
  String get shareEdgeBragMildlyPleased =>
      'Καμία έκπληξη. Ελαφριά ικανοποίηση.';

  @override
  String get shareEdgeBragNotAPromise => 'Παλιές αποδόσεις. Όχι υπόσχεση.';

  @override
  String get shareEdgeBragBeforeItChanges => 'Screenshot πριν αλλάξει.';

  @override
  String get shareEdgeBragMainCharacter => 'Πρωταγωνιστική ενέργεια.';

  @override
  String shareEdgeBragUnbearable(String amount) {
    return '$amount. Θα το λέω για καιρό.';
  }

  @override
  String get shareEdgeBragBeingCalm => 'Αυτή είναι η ήρεμη εκδοχή μου.';

  @override
  String get shareEdgeBragAllegedly => 'Μεγάλο νούμερο. Μικρό εγώ. Λέμε τώρα.';

  @override
  String get shareEdgeBragStillAWin => 'Μικρή νίκη. Πάντως νίκη.';

  @override
  String shareEdgeBragRome(String amount) {
    return '$amount. Και η Ρώμη σιγά σιγά.';
  }

  @override
  String get shareEdgeBragModest => 'Μετριόφρον. Σαν εμένα.';

  @override
  String get shareEdgeBragHumbled => 'Προσωρινή προσγείωση.';

  @override
  String get shareEdgeBragRedPhase => 'Το κόκκινο είναι φάση.';

  @override
  String shareEdgeBragLessons(String amount) {
    return 'Μείον $amount. Μαθήματα δώρο.';
  }

  @override
  String get shareEdgeBragNotOut => 'Κάτω, αλλά όχι νοκ άουτ.';

  @override
  String get shareEdgeBragGrowth => 'Ανεβάζω τις απώλειές μου. Ωρίμανση.';

  @override
  String get shareEdgeBragHumbleEra => 'Αυτή είναι η ταπεινή μου εποχή.';

  @override
  String get shareEdgeBragOnTheChin => 'Έφαγα τη σφαλιάρα. Κομψά.';

  @override
  String get shareEdgeBragNotMyBest => 'Όχι η καλύτερή μου. Ούτε η τελευταία.';

  @override
  String get shareEdgeBragDignified => 'Κόκκινο, αλλά με αξιοπρέπεια.';

  @override
  String get shareEdgeBragTuition => 'Οι απώλειες είναι δίδακτρα.';

  @override
  String get shareEdgeBragNetCalm => 'Καθαρό μηδέν. Καθαρή ηρεμία.';

  @override
  String get shareEdgeBragBalanced => 'Επίπεδο. Τέλεια ισορροπημένο.';

  @override
  String get shareEdgeBragDidntPanic =>
      'Ούτε κέρδος. Ούτε ζημιά. Ούτε πανικός.';

  @override
  String get shareEdgeBragUndefeated => 'Το μηδέν μένει αήττητο.';

  @override
  String get shareEdgeBragWithStyle => 'Πλάγια, με στυλ.';

  @override
  String get shareEdgeBragSharedAnyway =>
      'Τίποτα να δεις. Το μοιράστηκα πάντως.';

  @override
  String get shareEdgeBragSteadyHands => 'Επίπεδη γραμμή. Σταθερά χέρια.';

  @override
  String get shareEdgeBragBlinked => 'Η αγορά λύγισε. Εγώ όχι.';

  @override
  String get shareEdgeBragEvenTemper => 'Ισορροπία. Σαν τον χαρακτήρα μου.';

  @override
  String get shareEdgeBragNoDrama => 'Μηδέν δράμα. Μηδέν αλλαγή.';

  @override
  String get bragEdgeWonToldPolitely => 'Σου το είπα. Ευγενικά.';

  @override
  String get bragEdgeWonNormal => 'Είχα δίκιο. Θα το πάρω ψύχραιμα.';

  @override
  String get bragEdgeWonMyFavour => 'Κρίθηκε υπέρ μου.';

  @override
  String get bragEdgeWonPaysSometimes => 'Το δίκιο πληρώνει. Καμιά φορά.';

  @override
  String get bragEdgeWonAgreed => 'Η αγορά συμφώνησε. Στο τέλος.';

  @override
  String get bragEdgeWonMySide => 'Η πλευρά μου τα κατάφερε.';

  @override
  String get bragEdgeWonThenPayout => 'Υπομονή, μετά πληρωμή.';

  @override
  String get bragEdgeWonNoNotes => 'Καμία παρατήρηση.';

  @override
  String get bragEdgeWonFutureSelf => 'Screenshot για το μελλοντικό μου εγώ.';

  @override
  String get bragEdgeWonEarlyThenRight => 'Πρώτα νωρίς. Μετά σωστά.';

  @override
  String get bragEdgeWonCollecting => 'Εισπράττω ήσυχα.';

  @override
  String get bragEdgeWonNotSurprised => 'Θα προσποιούμουν έκπληξη. Δεν έχω.';

  @override
  String get receiptEdgeSentNoHold => 'Στάλθηκε. Χωρίς μουσική αναμονής.';

  @override
  String get receiptEdgeSentBeforeBank => 'Έγινε πριν ανοίξει η τράπεζα.';

  @override
  String get receiptEdgeSentDrama => 'Τα λεφτά κινήθηκαν. Το δράμα όχι.';

  @override
  String get receiptEdgeSentBusinessDays => 'Δευτερόλεπτα, όχι εργάσιμες.';

  @override
  String get receiptEdgeSentThankLater => 'Στάλθηκε. Με ευχαριστείς μετά.';

  @override
  String get receiptEdgeSentEfficient => 'Γενναιόδωρα και αποτελεσματικά.';

  @override
  String get receiptEdgeSentOneTap => 'Ένα πάτημα. Χωρίς φόρμες.';

  @override
  String get receiptEdgeSentPaidUp => 'Ξεπληρώθηκε. Προχωράμε.';

  @override
  String get receiptEdgeSentAdult => 'Εξοφλήθηκε. Σαν ενήλικας.';

  @override
  String receiptEdgeSentGone(String amount) {
    return '$amount, έφυγαν σε δευτερόλεπτα.';
  }

  @override
  String get receiptEdgeSentSaga => 'Μια πληρωμή δεν θέλει σίριαλ.';

  @override
  String get receiptEdgeReceivedCasual => 'Πληρώθηκα. Ψυχραιμία.';

  @override
  String get receiptEdgeReceivedNoted => 'Ελήφθη. Σημειώθηκε. Εκτιμήθηκε.';

  @override
  String receiptEdgeReceivedRicher(String amount) {
    return '$amount παραπάνω. Καμία ταραχή.';
  }

  @override
  String get receiptEdgeReceivedThankYou =>
      'Έφτασε πριν το μήνυμα ευχαριστίας.';

  @override
  String get receiptEdgeReceivedMoodUp => 'Λεφτά μέσα. Διάθεση πάνω.';

  @override
  String get receiptEdgeReceivedGrace => 'Παραλήφθηκε με χάρη.';

  @override
  String get receiptEdgeReceivedAskTwice => 'Ούτε δεύτερη φορά δεν ρώτησα.';

  @override
  String get receiptEdgeReceivedUnscheduled =>
      'Μέρα πληρωμής, εκτός προγράμματος.';

  @override
  String get receiptEdgeReceivedNoMiddle => 'Έφτασε. Χωρίς τράπεζα στη μέση.';

  @override
  String get receiptEdgeReceivedCompliments =>
      'Δέχομαι κομπλιμέντα και μεταφορές.';

  @override
  String get receiptEdgeIncomingAlmost => 'Σχεδόν εδώ. Μη στέκεσαι από πάνω.';

  @override
  String get receiptEdgeIncomingLoading => 'Φορτώνει. Ψυχραιμία.';

  @override
  String get receiptEdgeIncomingRefreshing =>
      'Έρχεται. Το refresh δεν βοηθάει.';

  @override
  String get receiptEdgeIncomingNotChecking => 'Έρχεται. Δεν το ελέγχω.';

  @override
  String get receiptEdgeIncomingPending => 'Εκκρεμεί. Όπως όλα τα καλά.';

  @override
  String get receiptEdgeIncomingPatienceMode =>
      'Έρχεται. Λειτουργία υπομονής: ON.';

  @override
  String get receiptEdgeIncomingSnacks =>
      'Καθ\' οδόν. Σνακ δεν περιλαμβάνονται.';

  @override
  String get receiptEdgeIncomingMinute => 'Τα καλά πράγματα αργούν να γίνουν.';

  @override
  String get receiptEdgeIncomingMotion => 'Χρήματα σε κίνηση.';

  @override
  String get receiptEdgeIncomingWatched => 'Όσο την κοιτάς, τόσο αργεί.';

  @override
  String get receiptEdgeMovedFurniture => 'Αλλάζω τα έπιπλα θέση.';

  @override
  String get receiptEdgeMovedDidntLose => 'Τα μετακίνησα. Δεν τα έχασα.';

  @override
  String get receiptEdgeMovedPockets => 'Από τη μία τσέπη στην άλλη.';

  @override
  String get receiptEdgeMovedRelocated => 'Τα λεφτά μετακόμισαν.';

  @override
  String get receiptEdgeMovedNewRoom => 'Ίδιος ιδιοκτήτης. Νέο δωμάτιο.';

  @override
  String get receiptEdgeMovedHousekeeping => 'Νοικοκύρεμα, αλλά για λεφτά.';

  @override
  String get receiptEdgeMovedShuffle => 'Ένα στρατηγικό ανακάτεμα.';

  @override
  String get receiptEdgeMovedGrownUp => 'Μετακινώ λεφτά με ωριμότητα.';

  @override
  String get receiptEdgeMovedOrganised => 'Οργανωμένα. Για λίγο.';

  @override
  String get receiptEdgeMovedTidying => 'Απλώς συμμαζεύω.';

  @override
  String get receiptEdgeMovedAllocating => 'Κατανέμω. Πολύ ήρεμα.';

  @override
  String get receiptEdgeBoughtOverthink => 'Δεν το σκέφτηκα πολύ.';

  @override
  String get receiptEdgeBoughtPile => 'Προστέθηκε στη στοίβα.';

  @override
  String get receiptEdgeBoughtAccumulation => 'Ήσυχη συσσώρευση.';

  @override
  String get receiptEdgeBoughtToldNoOne =>
      'Δεν το είπα σε κανέναν. Μέχρι τώρα.';

  @override
  String get receiptEdgeBoughtNotTiming => 'Αγοράζω, δεν κάνω timing.';

  @override
  String receiptEdgeBoughtConviction(String amount) {
    return '$amount πεποίθησης.';
  }

  @override
  String get receiptEdgeBoughtPatience => 'Πρώτα αγορά. Μετά υπομονή.';

  @override
  String get receiptEdgeBoughtNoise => 'Αγοράζω. Αγνοώ τον θόρυβο.';

  @override
  String get receiptEdgeBoughtBackToDay => 'Το αγόρασα. Πίσω στη μέρα μου.';

  @override
  String get receiptEdgeBoughtShoes => 'Κάποιοι αγοράζουν παπούτσια.';

  @override
  String get receiptEdgeSoldKeptCool => 'Πούλησα λίγο. Με ψυχραιμία.';

  @override
  String get receiptEdgeSoldNoRegrets => 'Μετατράπηκε. Καμία μετάνοια. Ακόμα.';

  @override
  String get receiptEdgeSoldDidntCheck => 'Πούλησα. Δεν ξανακοιτάζω την τιμή.';

  @override
  String get receiptEdgeSoldLiquidity => 'Ρευστότητα: αποκτήθηκε.';

  @override
  String get receiptEdgeSoldLeftDrama => 'Πήρα τα λεφτά. Άφησα το δράμα.';

  @override
  String get receiptEdgeSoldSleeping => 'Πούλησα. Κοιμάμαι μια χαρά.';

  @override
  String get receiptEdgeSoldCashPosition => 'Και τα μετρητά είναι θέση.';

  @override
  String get receiptEdgeSoldDeliberately => 'Σε μετρητά. Συνειδητά.';

  @override
  String get receiptEdgeSoldPressed => 'Κουμπί πώλησης: πατήθηκε. Ήρεμα.';

  @override
  String get receiptEdgeSoldLittleCash => 'Λίγα μετρητά δεν βλάπτουν.';

  @override
  String get receiptEdgePredictedCommitted => 'Δεσμεύτηκα. Σχεδόν.';

  @override
  String get receiptEdgePredictedHardPart => 'Η αναμονή είναι το δύσκολο.';

  @override
  String get receiptEdgePredictedSkin => 'Μια άποψη, πλέον με αντίκρισμα.';

  @override
  String get receiptEdgePredictedNails => 'Καταχωρήθηκε. Τα νύχια ακέραια.';

  @override
  String get receiptEdgePredictedTookSide =>
      'Πήρα θέση. Κράτησα την ψυχραιμία.';

  @override
  String get receiptEdgePredictedJustMySide =>
      'Όχι συμβουλή. Απλώς η πλευρά μου.';

  @override
  String get receiptEdgePredictedResolution => 'Τα λέμε στο αποτέλεσμα.';

  @override
  String receiptEdgePredictedThatsThePost(String amount, String side) {
    return '$amount στο $side. Αυτά.';
  }

  @override
  String get receiptEdgeUpInUpOut => 'Μέσα. Πάνω. Έξω.';

  @override
  String get receiptEdgeUpEgo => 'Πήρα το κέρδος. Άφησα το εγώ.';

  @override
  String get receiptEdgeUpWhileGreen => 'Έφυγα όσο ήταν πράσινο.';

  @override
  String get receiptEdgeUpWhenToLeave => 'Ξέρω πότε να φεύγω. Είναι τέχνη.';

  @override
  String receiptEdgeUpDoneHere(String amount) {
    return '$amount. Τελειώσαμε εδώ.';
  }

  @override
  String get receiptEdgeUpBooked => 'Στην τσέπη.';

  @override
  String get receiptEdgeUpNoEncore => 'Πράσινη έξοδος. Χωρίς μπιζ.';

  @override
  String get receiptEdgeUpGreed => 'Η απληστία δεν είναι στρατηγική.';

  @override
  String get receiptEdgeUpDiscipline => 'Έφυγα με κέρδος. Σπάνια πειθαρχία.';

  @override
  String get receiptEdgeUpWinIsWin => 'Η νίκη είναι νίκη.';

  @override
  String get receiptEdgeDownDignity => 'Κόψιμο ζημιάς. Αξιοπρέπεια ακέραια.';

  @override
  String get receiptEdgeDownExits => 'Και οι έξοδοι είναι τέχνη.';

  @override
  String get receiptEdgeDownQuick => 'Έπεσα έξω. Το έκλεισα γρήγορα.';

  @override
  String get receiptEdgeDownLessonKept => 'Βγήκα νωρίς. Κράτησα το μάθημα.';

  @override
  String get receiptEdgeDownStubborn => 'Καλύτερα έξω παρά πείσμα.';

  @override
  String get receiptEdgeDownTookL => 'Έχασα. Κράτησα την απόδειξη.';

  @override
  String get receiptEdgeDownNotMyDay => 'Έκλεισε. Δεν ήταν η μέρα μου.';

  @override
  String get receiptEdgeDownZeroTears => 'Κόκκινη έξοδος. Μηδέν δάκρυα.';

  @override
  String get receiptEdgeDownHalfSkill => 'Η παραδοχή είναι η μισή τέχνη.';

  @override
  String receiptEdgeDownTuition(String amount) {
    return '$amount. Τα δίδακτρα πληρώθηκαν.';
  }

  @override
  String get receiptEdgeFlatRoundTrip => 'Μετ\' επιστροφής. Χωρίς σουβενίρ.';

  @override
  String get receiptEdgeFlatWiser => 'Πίσω στην αρχή. Με γνώσεις παραπάνω.';

  @override
  String get receiptEdgeFlatZeroStress => 'Μηδενικό άθροισμα. Μηδέν άγχος.';

  @override
  String get receiptEdgeFlatNoHarm => 'Καμία ζημιά. Κανένα φάουλ.';

  @override
  String get receiptEdgeFlatShrugged => 'Η αγορά σήκωσε τους ώμους. Κι εγώ.';

  @override
  String get receiptEdgeFlatStory => 'Καθαρό αποτέλεσμα: μια ιστορία.';

  @override
  String get receiptEdgeLostNextQuestion => 'Επόμενη ερώτηση.';

  @override
  String get receiptEdgeLostRudely => 'Η αγορά διαφώνησε. Αγενώς.';

  @override
  String get receiptEdgeLostHumour => 'Έχασα μία. Κράτησα το χιούμορ μου.';

  @override
  String get receiptEdgeLostCompany => 'Λάθος, αλλά σε καλή παρέα.';

  @override
  String get receiptEdgeLostOnMe => 'Αυτό το χρεώνομαι εγώ.';

  @override
  String get receiptEdgeLostConfidence => 'Πιο άδειο πορτοφόλι. Ίδιος αέρας.';

  @override
  String get receiptEdgeLostWrongly => 'Το προέβλεψα. Λάθος.';

  @override
  String get receiptEdgeLostGraceful => 'Το να χάνεις με χάρη είναι flex.';

  @override
  String get receiptEdgeLostOddsWereOdds => 'Οι πιθανότητες ήταν πιθανότητες.';

  @override
  String get receiptEdgeLostAlreadyMoved => 'Προχωράω. Ήδη προχώρησα.';

  @override
  String get receiptEdgeLostUpLesson => 'Μία πρόβλεψη κάτω. Ένα μάθημα πάνω.';

  @override
  String get receiptEdgePaidResolved => 'Κρίθηκε. Εισπράχθηκε.';

  @override
  String get receiptEdgePaidNormal => 'Η πληρωμή έφτασε. Φέρομαι κανονικά.';

  @override
  String receiptEdgePaidInFull(String amount) {
    return '$amount, πληρωμένα στο ακέραιο.';
  }

  @override
  String get receiptEdgePaidCourtesy => 'Πληρώνομαι επειδή είχα δίκιο.';

  @override
  String get receiptEdgeOpenedPulse => 'Θέση ανοιχτή. Σφυγμός κανονικός.';

  @override
  String get receiptEdgeOpenedCalmly => 'Μπήκα ήρεμα. Θα βγω ήρεμα.';

  @override
  String receiptEdgeOpenedInAt(String price) {
    return 'Μέσα στα $price. Σημειώθηκε.';
  }

  @override
  String get receiptEdgeOpenedNotRefreshing =>
      'Μέσα. Χωρίς refresh κάθε λεπτό.';

  @override
  String get receiptEdgeOpenedSized => 'Πεποίθηση, σε υπεύθυνη δόση.';

  @override
  String get receiptEdgeOpenedJustMine => 'Όχι συμβουλή. Απλώς το trade μου.';

  @override
  String get receiptEdgeOpenedUnderstanding =>
      'Με το γράφημα έχουμε μια συνεννόηση.';

  @override
  String get receiptEdgeOpenedMyProblem => 'Η είσοδός μου. Το πρόβλημά μου.';

  @override
  String get receiptEdgeOpenedEither => 'Πάνω ή κάτω, όλα καλά.';

  @override
  String shareMessageChallengeNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, η επιλογή μου: $outcome στο $title. Πάρε την άλλη πλευρά ή έλα μαζί μου. $amount κερνάω εγώ: $url';
  }

  @override
  String shareMessageChallengeUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Η επιλογή μου: $outcome στο $title. Πάρε την άλλη πλευρά ή έλα μαζί μου. $amount κερνάω εγώ: $url';
  }

  @override
  String get claimChallengeOtherSide => 'Πάρε την άλλη πλευρά';

  @override
  String get claimChallengeSameSide => 'Ίδια πλευρά με τον φίλο σου';

  @override
  String claimChallengeFriendOn(String outcome) {
    return 'Ο φίλος σου είναι με το $outcome';
  }

  @override
  String get activityLatest => 'Πρόσφατα';

  @override
  String get activityEarlier => 'Παλαιότερα';

  @override
  String polyRowLeads(String leader, String chance) {
    return 'Προηγείται: $leader · $chance';
  }

  @override
  String get predictAboveTarget => 'πάνω από τον στόχο';

  @override
  String get predictBelowTarget => 'κάτω από τον στόχο';

  @override
  String get sendAPrediction => 'Στείλε μια πρόβλεψη';

  @override
  String get sendAnInvestment => 'Στείλε μια επένδυση';

  @override
  String get sendAPredictionSub => 'Λαμβάνουν την πρόβλεψη που διαλέγεις';

  @override
  String get sendAnInvestmentSub => 'Λαμβάνουν την επένδυση που διαλέγεις';

  @override
  String get sendPickOutcomeSub => 'Διάλεξε το αποτέλεσμα που θα λάβουν';

  @override
  String get sendPickAmountSub => 'Πόσα λαμβάνουν;';

  @override
  String get sendToAFriendLabel => 'Σε φίλο';

  @override
  String get sendPickRowSub => 'Ή μια επένδυση. Βρες αγορά, διάλεξε πλευρά';

  @override
  String get chartSheetChartType => 'Τύπος γραφήματος';

  @override
  String get chartGroupTrend => 'Τάση';

  @override
  String get chartGroupMomentum => 'Ορμή';

  @override
  String get chartGroupVolatility => 'Μεταβλητότητα';

  @override
  String get chartGroupDisplay => 'Προβολή';

  @override
  String get chartLogScaleNote => 'Ίση % κίνηση, ίδιο ύψος';

  @override
  String get chartYourTrades => 'Οι συναλλαγές σου';

  @override
  String get chartYourTradesNote => 'Οι αγορές και πωλήσεις σου εδώ';

  @override
  String get chartIndSmaNote => 'Μακροπρόθεσμη τάση που αλλάζει αργά';

  @override
  String get chartIndStNote => 'Κινητό stop που αλλάζει πλευρά με την τάση';

  @override
  String get chartIndSrsiNote =>
      'Γρήγορες εναλλαγές υπεραγορασμένου και υπερπουλημένου';

  @override
  String get chartIndAtrNote => 'Πόσο κινείται συνήθως μια περίοδος';

  @override
  String get chartIndIchimokuNote => 'Τάση και επίπεδα σε ένα σύννεφο';

  @override
  String get chartIndPivotNote => 'Τα σημερινά επίπεδα από το χθεσινό εύρος';

  @override
  String get chartIndAdxNote => 'Πόσο ισχυρή είναι η τάση';

  @override
  String get chartIndObvNote => 'Αν ο όγκος στηρίζει την κίνηση';

  @override
  String get chartIndVp => 'Προφίλ όγκου';

  @override
  String get chartIndVpNote => 'Τιμές με τις περισσότερες συναλλαγές';

  @override
  String chartPriceLimit(String name) {
    return 'Το $name απενεργοποιήθηκε: χωράνε τέσσερα πάνω στην τιμή';
  }

  @override
  String chartIndSettingsTitle(String name) {
    return 'Ρυθμίσεις $name';
  }

  @override
  String get chartParamLength => 'Μήκος';

  @override
  String get chartParamFast => 'Γρήγορη';

  @override
  String get chartParamSlow => 'Αργή';

  @override
  String get chartParamSignal => 'Σήμα';

  @override
  String get chartParamMultiplier => 'Πολλαπλασιαστής';

  @override
  String get chartParamRsiLength => 'Μήκος RSI';

  @override
  String get chartParamStochLength => 'Μήκος στοχαστικού';

  @override
  String get chartParamSmoothK => 'Εξομάλυνση %K';

  @override
  String get chartParamSmoothD => 'Εξομάλυνση %D';

  @override
  String get chartParamRows => 'Γραμμές';

  @override
  String get chartParamSmoothing => 'Εξομάλυνση';

  @override
  String get chartParamConversion => 'Γραμμή μετατροπής';

  @override
  String get chartParamBase => 'Γραμμή βάσης';

  @override
  String get chartParamSpanB => 'Εύρος B';

  @override
  String get chartParamDisplacement => 'Μετατόπιση';

  @override
  String get polyPeriodMatch => 'Αγώνας';

  @override
  String get polyPeriodFullGame => 'Όλος ο αγώνας';

  @override
  String polyPeriodGame(int number) {
    return 'Παιχνίδι $number';
  }

  @override
  String polyPeriodMap(int number) {
    return 'Χάρτης $number';
  }

  @override
  String polyPeriodSet(int number) {
    return 'Σετ $number';
  }

  @override
  String get polyPeriodFirstHalf => '1ο ημίχρονο';

  @override
  String get polyPeriodSecondHalf => '2ο ημίχρονο';

  @override
  String polyPeriodQuarter(int number) {
    return 'Q$number';
  }

  @override
  String polyPeriodPeriod(int number) {
    return 'Περίοδος $number';
  }

  @override
  String get polyPeriodFirstFive => 'Πρώτα 5 innings';

  @override
  String get polyPeriodFirstInning => '1ο inning';

  @override
  String get polyLineSetHandicap => 'Χάντικαπ σετ';

  @override
  String get polyLineTotalGames => 'Σύνολο παιχνιδιών';

  @override
  String get polyLineTotalSets => 'Σύνολο σετ';

  @override
  String get polyLineTotalKills => 'Σύνολο kills';

  @override
  String get polyLineTotalRounds => 'Σύνολο γύρων';

  @override
  String get polyLineDuration => 'Διάρκεια';

  @override
  String get polyLineTeamTotals => 'Σύνολα ομάδας';

  @override
  String get polyLinePlayers => 'Παίκτες';

  @override
  String polyLinesNotTrading(int count) {
    return 'Χωρίς συναλλαγές ακόμη · $count';
  }

  @override
  String polyLinesSettled(int count) {
    return 'Κρίθηκαν · $count';
  }

  @override
  String get polySideOver => 'Over';

  @override
  String get polySideUnder => 'Under';

  @override
  String get sendPickCardSub => 'Διάλεξε αγορά, πλευρά και ποσό';

  @override
  String get sendPredictionCta => 'Στείλε πρόβλεψη';

  @override
  String get sendInvestmentCta => 'Στείλε επένδυση';

  @override
  String get sendPickYourFriend => 'Ο φίλος σου';

  @override
  String sendPickGets(String who, String amount, String market, String side) {
    return '$who παίρνει $amount στο $market — $side';
  }

  @override
  String sendPickSideAtChance(String side, String chance) {
    return '$side στο $chance';
  }

  @override
  String get sendPickHowItWorks =>
      'Τα παραλαμβάνει και την τοποθετεί με ένα πάτημα';

  @override
  String get shareCardPredictionForYou => 'Μια πρόβλεψη για σένα';

  @override
  String shareCardPredictionForNamed(String name) {
    return '$name, μια πρόβλεψη για σένα';
  }

  @override
  String get slipShareEnterAmount => 'Βάλε ποσό για αποστολή';

  @override
  String slipShareMinimum(String amount) {
    return 'Βάλε τουλάχιστον $amount για αποστολή';
  }

  @override
  String slipShareYesOnly(String outcome) {
    return 'Μόνο το Ναι στο $outcome μπορεί να σταλεί. Άλλαξε σε Ναι για να το στείλεις.';
  }

  @override
  String get sendPickMarketHow =>
      'Βρες μια αγορά, διάλεξε πλευρά και ποσό και πάτα τον Sal για αποστολή';

  @override
  String slipSendCta(String amount, String side) {
    return 'Αποστολή $amount · $side';
  }

  @override
  String slipSendYesOnly(String outcome) {
    return 'Μόνο το Ναι στο $outcome μπορεί να σταλεί';
  }

  @override
  String get sendPickChipFriend => 'Αποστολή σε φίλο';

  @override
  String get sendPickSearchHint => 'Αναζήτηση προβλέψεων και επενδύσεων';

  @override
  String get sendPickSheetTitle => 'Διάλεξε δώρο';

  @override
  String sendPickSheetTitleNamed(String name) {
    return 'Διάλεξε δώρο για: $name';
  }

  @override
  String sendPickChipForNamed(String name) {
    return 'Για: $name';
  }

  @override
  String sendPickTradeSide(String side) {
    return 'Αποστολή $side';
  }

  @override
  String get sendPickBarPickOutcome => 'Διάλεξε ένα αποτέλεσμα';

  @override
  String sendPickBarBuyingFor(String name) {
    return 'Το αγοράζεις για: $name';
  }

  @override
  String get sendPickBarBuyingForFriend => 'Το αγοράζεις για έναν φίλο';

  @override
  String get inviteCardCaps => 'Έχεις πρόσκληση';

  @override
  String inviteCardDiscount(String discount) {
    return '$discount έκπτωση';
  }

  @override
  String get inviteCardFees => 'στις χρεώσεις της Kute';

  @override
  String get inviteCardJoin => 'Έλα μαζί μου στο Kute';

  @override
  String get inviteCardUseCode => 'Χρησιμοποίησε τον κωδικό μου στην εγγραφή';

  @override
  String get shareEdgeInviteWelcome => 'Σε έφερα εδώ. Παρακαλώ.';

  @override
  String get shareEdgeInviteGroupChat =>
      'Το group chat σου το χρειαζόταν αυτό.';

  @override
  String get shareEdgeInviteSurprised => 'Σε σύστησαν. Κάνε τον έκπληκτο.';

  @override
  String get shareEdgeInviteTwice => 'Μη με βάλεις να ρωτήσω δύο φορές.';

  @override
  String get shareEdgeInviteChainLetter =>
      'Δεν είναι αλυσιδωτό μήνυμα. Λίγο καλύτερο.';

  @override
  String get shareEdgeInviteCut =>
      'Εγώ παίρνω ένα μερίδιο. Εσύ έκπτωση. Όλοι καλά.';

  @override
  String get shareEdgeInviteFees =>
      'Χαμηλότερες χρεώσεις. Ίδιος αριθμός απόψεων.';

  @override
  String get shareEdgeInviteDog =>
      'Η έκπτωση είναι αληθινή. Ο σκύλος παραμένει ατάραχος.';

  @override
  String get balanceGoalShareMyLevel => 'Κοινοποίηση του επιπέδου μου';

  @override
  String get goalCardCaps => 'Το επίπεδό μου';

  @override
  String get shareEdgeGoalNotFlex => 'Δεν το παινεύομαι. Απλώς ένα επίπεδο.';

  @override
  String get shareEdgeGoalUnimpressed =>
      'Ο Sal έλεγξε. Πάλι δεν εντυπωσιάστηκε.';

  @override
  String get shareEdgeGoalNoRush => 'Ένα επίπεδο τη φορά. Χωρίς βιασύνη.';

  @override
  String get shareEdgeGoalNobodyAsked =>
      'Κανείς δεν ρώτησε. Το μοιράζομαι πάντως.';

  @override
  String get shareEdgeGoalSaysNothing =>
      'Ο Sal λέει πως δεν είναι τίποτα. Το λέει συχνά.';

  @override
  String get shareEdgeGoalOnPurpose => 'Αργή ανάβαση. Επίτηδες.';

  @override
  String get shareEdgeGoalNoTrophy =>
      'Κανένα τρόπαιο. Μόνο ένας σκύλος κι ένα επίπεδο.';

  @override
  String get shareEdgeGoalYourTurn => 'Σειρά σου. Ο Sal θα περιμένει.';

  @override
  String get receiveArrivesAsBitcoin => 'Φτάνει ως bitcoin';

  @override
  String get sendEmailNoLightning => 'Email, χωρίς διεύθυνση Lightning';

  @override
  String get barNeedLightningAddress => 'Καμία διεύθυνση Lightning';

  @override
  String get orderNoticePlacingPrediction => 'Η πρόβλεψή σου καταχωρίζεται';

  @override
  String get orderNoticePlacingOrder => 'Η εντολή σου καταχωρίζεται';

  @override
  String get orderNoticeWaitingMoney => 'Περιμένουμε να φτάσουν τα χρήματά σου';

  @override
  String get orderNoticeConverting => 'Μετατρέπουμε τα δολάριά σου';

  @override
  String get orderNoticeSettingUp => 'Ρυθμίζουμε τον λογαριασμό σου';

  @override
  String get orderNoticeSending => 'Στέλνουμε την εντολή σου';

  @override
  String get orderNoticeConfirming => 'Επιβεβαίωση με την πλατφόρμα';

  @override
  String get orderNoticePredictionPlaced => 'Η πρόβλεψη καταχωρήθηκε';

  @override
  String get orderNoticeOrderPlaced => 'Η εντολή καταχωρήθηκε';

  @override
  String get orderNoticePredictionNotPlaced => 'Η πρόβλεψη δεν καταχωρήθηκε';

  @override
  String get orderNoticeOrderNotPlaced => 'Η εντολή δεν καταχωρήθηκε';

  @override
  String get orderNoticeNotConfirmed => 'Δεν επιβεβαιώθηκε ακόμη';

  @override
  String get orderNoticeOpenToSee => 'Άνοιξε το Kute για να δεις τι συνέβη.';

  @override
  String get orderNoticeProgressChannel => 'Εντολές σε εξέλιξη';

  @override
  String get orderNoticeProgressChannelDescription =>
      'Η πρόοδος μιας πρόβλεψης ή εντολής όσο το Kute είναι στο παρασκήνιο.';

  @override
  String get orderNoticeResultChannel => 'Αποτελέσματα εντολών';

  @override
  String get orderNoticeResultChannelDescription =>
      'Αν μια πρόβλεψη ή εντολή που καταχωρίστηκε όσο το Kute ήταν στο παρασκήνιο πέρασε.';

  @override
  String get predictionsInstant => 'Άμεσες';

  @override
  String get categoryInstantLengths => '5 λεπτά · 15 λεπτά · 1 ώρα · 4 ώρες';

  @override
  String get categoryFiveMinuteMarkets => 'Αγορές 5 λεπτών';

  @override
  String predictRoundNow(String time) {
    return 'Τώρα · $time';
  }

  @override
  String get predictRoundNoPricesYet => 'Χωρίς τιμές ακόμα';

  @override
  String predictQuickWin(String amount, String payout) {
    return '$amount · κέρδος $payout';
  }

  @override
  String predictUpOrDownLength(String asset, String length) {
    return '$asset Πάνω ή Κάτω · $length';
  }

  @override
  String get standingPlacingPrediction => 'Τοποθετούμε την πρόβλεψή σου';

  @override
  String get standingPlacingOrder => 'Τοποθετούμε την εντολή σου';

  @override
  String get standingPlacingInvestment => 'Τοποθετούμε την επένδυσή σου';

  @override
  String get standingPredictionPlaced => 'Η πρόβλεψη τοποθετήθηκε';

  @override
  String get standingOrderPlaced => 'Η εντολή τοποθετήθηκε';

  @override
  String get standingPredictionFailed =>
      'Η πρόβλεψή σου δεν τοποθετήθηκε. Τα χρήματα είναι στις Προβλέψεις, διαθέσιμα.';

  @override
  String get standingOrderFailed =>
      'Η εντολή σου δεν τοποθετήθηκε. Τα χρήματα είναι στις Επενδύσεις, διαθέσιμα.';

  @override
  String get standingPredictionCancelled =>
      'Ακυρώθηκε. Τα χρήματα μένουν στις Προβλέψεις, διαθέσιμα.';

  @override
  String get standingOrderCancelled =>
      'Ακυρώθηκε. Τα χρήματα μένουν στις Επενδύσεις, διαθέσιμα.';

  @override
  String standingPriceMoved(String price) {
    return 'Η τιμή πήγε στο $price. Πάτησε για να τοποθετήσεις στη νέα τιμή.';
  }

  @override
  String get standingStagePlacing => 'Τοποθετείται';

  @override
  String get standingStageApproval => 'Χρειάζεται την έγκρισή σου';

  @override
  String get activityDollarsYield => 'Απόδοση Δολαρίων';

  @override
  String chartHintPointOf(int current, int total) {
    return 'Σημείο $current από $total: πάτησε στο γράφημα.';
  }

  @override
  String get chartHintFinishShape =>
      'Πάτησε ξανά το τελευταίο σημείο για να ολοκληρώσεις.';

  @override
  String get chartToolGroupChannels => 'Κανάλια';

  @override
  String get chartToolGroupFibonacci => 'Fibonacci';

  @override
  String get chartToolGroupPositionsMeasure => 'Θέσεις και μέτρηση';

  @override
  String chartToolGroupShowAll(String group) {
    return 'Όλα τα εργαλεία: $group';
  }

  @override
  String get chartLineWidth => 'Πάχος γραμμής';

  @override
  String get chartFillOpacity => 'Γέμισμα';

  @override
  String get chartDrawingLabels => 'Ετικέτες';

  @override
  String get chartTextSize => 'Μέγεθος κειμένου';

  @override
  String get chartFibLevels => 'Επίπεδα';

  @override
  String chartPositionTarget(String price, String change) {
    return 'Στόχος $price  $change';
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
      other: '$count κεριά',
      one: '1 κερί',
    );
    return '$_temp0 · $duration';
  }

  @override
  String get hlAdvTpNotPlaced => 'Το take-profit δεν τοποθετήθηκε.';

  @override
  String get hlAdvSlNotPlaced => 'Το stop-loss δεν τοποθετήθηκε.';

  @override
  String get hlAdvTpSlNotPlaced =>
      'Το take-profit και το stop-loss δεν τοποθετήθηκαν.';

  @override
  String hlAdvScaleLegsPlaced(int placed, int total) {
    return 'Τοποθετήθηκαν μόνο $placed από $total εντολές.';
  }

  @override
  String get hlAdvPartlyFilled => 'Η εντολή εκτελέστηκε εν μέρει';

  @override
  String get hlAdvStillOpen => 'Ακόμη ανοιχτή';

  @override
  String get hlAdvRestStillOpen =>
      'Το υπόλοιπο της εντολής είναι ακόμη ανοιχτό.';

  @override
  String hlAdvTwapMinimum(String amount) {
    return 'Μια εντολή TWAP χρειάζεται τουλάχιστον $amount.';
  }

  @override
  String hlAdvTwapRunning(int minutes) {
    return 'Η εντολή TWAP εκτελείται για $minutes λεπ.';
  }

  @override
  String hlAdvScaleCountRange(int min, int max) {
    return 'Η κλιμάκωση δέχεται από $min έως $max εντολές.';
  }

  @override
  String get hlAdvScaleSamePrice =>
      'Η τιμή έναρξης και λήξης πρέπει να διαφέρουν.';

  @override
  String get hlAdvScaleBelowPrice =>
      'Και οι δύο τιμές πρέπει να είναι κάτω από την τρέχουσα τιμή.';

  @override
  String get hlAdvScaleAbovePrice =>
      'Και οι δύο τιμές πρέπει να είναι πάνω από την τρέχουσα τιμή.';

  @override
  String get hlAdvSlPastLiquidation =>
      'Αυτό το stop-loss είναι πέρα από την εκτιμώμενη τιμή ρευστοποίησης, οπότε η θέση μπορεί να ρευστοποιηθεί πρώτα.';

  @override
  String get hlAdvTrailingNotApproved =>
      'Η εντολή εκτελέστηκε, αλλά το trailing stop δεν τοποθετήθηκε επειδή δεν εγκρίθηκε.';

  @override
  String get getAppBannerTitle => 'Κατέβασε την εφαρμογή Kute';

  @override
  String get getAppBannerSubtitle => 'Διαθέσιμη για iPhone και Android';

  @override
  String get chartPriceScale => 'Κλίμακα τιμών';

  @override
  String get shareOpenInBrowserSafari =>
      'Αυτή η σελίδα είναι ανοιχτή μέσα σε άλλη εφαρμογή. Για Face ID και για να κρατήσετε το πορτοφόλι σας, ανοίξτε τη στο Safari.';

  @override
  String get shareOpenInBrowserChrome =>
      'Αυτή η σελίδα είναι ανοιχτή μέσα σε άλλη εφαρμογή. Για να χρησιμοποιήσετε κλειδί πρόσβασης και να κρατήσετε το πορτοφόλι σας, ανοίξτε τη στο Chrome.';

  @override
  String get shareOpenInAppBody => 'Έχετε την εφαρμογή Kute; Ανοίξτε το εκεί.';

  @override
  String get shareOpenInApp => 'Άνοιγμα στην εφαρμογή';

  @override
  String get hlLeftLedgerStopsOpen =>
      'Το κλείσιμο με Ledger δεν ακυρώνει τις εντολές stop και take profit της θέσης: κάθε ακύρωση χρειάζεται το Ledger σας. Ακυρώστε τις στις Εντολές, ώστε να μην κλείσουν νέα θέση.';

  @override
  String get maxChoiceDollars => 'Δολάρια';

  @override
  String get maxChoiceWallet => 'Δολάρια και Bitcoin';

  @override
  String get maxChoiceWalletNote =>
      'Τα Bitcoin σας ανταλλάσσονται σε δολάρια για αυτήν την εντολή.';

  @override
  String get passkeyFoundTitleOne => 'Βρήκαμε το πορτοφόλι σου';

  @override
  String get passkeyFoundTitleMany => 'Βρήκαμε τα πορτοφόλια σου';

  @override
  String passkeyFoundBodyOne(String method) {
    return 'Είναι αποθηκευμένο με $method. Επανάφερέ το ή δημιούργησε νέο πορτοφόλι.';
  }

  @override
  String passkeyFoundBodyMany(String method) {
    return 'Είναι αποθηκευμένα με $method. Επανάφερε ένα ή δημιούργησε νέο πορτοφόλι.';
  }

  @override
  String get passkeyFoundRestore => 'Επαναφορά';

  @override
  String get passkeyFoundCreateNew => 'Δημιουργία νέου πορτοφολιού';

  @override
  String get passkeyFoundFindOlder => 'Εύρεση παλαιότερων πορτοφολιών';

  @override
  String get passkeyFoundFindNewer => 'Εύρεση νεότερων πορτοφολιών';

  @override
  String get passkeyReadyTitle => 'Δημιούργησε το πορτοφόλι σου';

  @override
  String passkeyReadyBody(String method) {
    return 'Το $method είναι έτοιμο. Να δημιουργηθεί το πορτοφόλι σου με αυτό;';
  }

  @override
  String get orderWaiting => 'Σε αναμονή';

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
    return 'Αγορά $outcome · στα $price ή λιγότερο';
  }

  @override
  String waitingPolySellLine(String outcome, String price) {
    return 'Πώληση $outcome · στα $price ή περισσότερο';
  }

  @override
  String waitingNowFillsAt(String now, String price) {
    return 'Τώρα $now · εκτελείται στα $price';
  }

  @override
  String waitingFillsAt(String price) {
    return 'Εκτελείται στα $price';
  }

  @override
  String waitingBuyAt(String price) {
    return 'αγορά στα $price';
  }

  @override
  String waitingSellAt(String price) {
    return 'πώληση στα $price';
  }

  @override
  String waitingNowAbove(String now, String percent) {
    return 'Τώρα $now · $percent πάνω από την τιμή σου';
  }

  @override
  String waitingNowBelow(String now, String percent) {
    return 'Τώρα $now · $percent κάτω από την τιμή σου';
  }

  @override
  String waitingNowAtPrice(String now) {
    return 'Τώρα $now · στην τιμή σου';
  }

  @override
  String waitingTwapElapsed(String percent) {
    return 'Πέρασε το $percent%';
  }

  @override
  String get orderScreenYourPrice => 'Η τιμή σου';

  @override
  String get orderScreenNow => 'Τώρα';

  @override
  String orderScreenAbove(String percent) {
    return '$percent πάνω';
  }

  @override
  String orderScreenBelow(String percent) {
    return '$percent κάτω';
  }

  @override
  String get orderScreenFilledSoFar => 'Εκτελέστηκε μέχρι τώρα';

  @override
  String get orderScreenChangePrice => 'Αλλαγή τιμής';

  @override
  String get orderScreenChangePriceSub =>
      'Σύρε τη γραμμή της τιμής σου στο γράφημα';

  @override
  String get orderScreenCancel => 'Ακύρωση εντολής';

  @override
  String get orderScreenEnded => 'Δεν είναι πια σε αναμονή';

  @override
  String get webMovedTitle => 'Το Kute Money μετακόμισε';

  @override
  String webMovedBodyPasskey(String address, String method) {
    return 'Το Kute Money βρίσκεται τώρα στο $address. Συνδέσου εκεί με $method.';
  }

  @override
  String webMovedBodyPhrase(String address) {
    return 'Το Kute Money βρίσκεται τώρα στο $address. Γράψε τις 12 λέξεις σου και μετά συνδέσου εκεί με αυτές.';
  }

  @override
  String webMovedOpen(String address) {
    return 'Άνοιγμα $address';
  }

  @override
  String get passkeyChoiceFooterWeb =>
      'Η σύνδεσή σου αποθηκεύεται ως κλειδί πρόσβασης από το πρόγραμμα περιήγησης ή τη διαχείριση κωδικών σου. Κράτα αυτό το κλειδί πρόσβασης και θα μπορείς πάντα να μπεις ξανά.';

  @override
  String get restoreUsePasskeyWeb => 'Χρήση του κλειδιού πρόσβασης';

  @override
  String get restorePasskeyFailedWeb =>
      'Το Kute δεν μπόρεσε να επαναφέρει αυτό το πορτοφόλι με το κλειδί πρόσβασής σου. Δοκίμασε ξανά.';
}
