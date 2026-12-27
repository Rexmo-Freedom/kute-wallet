// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String slipFundingInInvestingNormalTicket(String amount) {
    return 'Vos $amount sont dans Investir. Le ticket revient à un ordre normal en 1x.';
  }

  @override
  String slipFundingInDollarsNormalTicket(String amount) {
    return 'Vos $amount sont dans Dollars. Le ticket revient à un ordre normal en 1x.';
  }

  @override
  String get slipAdvancedOrderOnItsWay =>
      'Votre ordre passé depuis Avancé est toujours en cours. Vous pourrez en passer un nouveau une fois qu\'il sera terminé.';

  @override
  String get hlNoOrderMoneyInInvesting =>
      'Aucun ordre n\'a été passé. L\'argent est dans votre solde d\'investissement.';

  @override
  String get hlExpoMoveNotReduceOnly =>
      'Cet ordre n\'est pas en réduction seule : il ne peut pas être déplacé tant que votre position ici utilise un levier ou un solde partagé. Annulez-le et passez un ordre en réduction seule.';

  @override
  String get slipLiqDependsOnShared =>
      'Dépend des autres positions qui partagent ce solde';

  @override
  String get slipLiqNoteTiers =>
      'Les grandes positions sont liquidées plus tôt (les paliers de marge de la plateforme).';

  @override
  String get hlExpoReductionNoBracket =>
      'Un ordre qui réduit cette position part en réduction seule : il ne peut pas porter de take profit ni de stop loss. Retirez-les pour le passer.';

  @override
  String get hlLeverageNotAvailable =>
      'Le levier n\'est pas disponible pour le moment.';

  @override
  String get hlExpoAboveOffer =>
      'Cette position utilise plus de levier que ce qui est proposé ici : vous pouvez seulement la réduire ou la clôturer.';

  @override
  String get hlExpoCloseFirst =>
      'Cette position utilise un levier ou un solde partagé. Clôturez-la avant d\'ouvrir le sens opposé.';

  @override
  String get hlLeverageSettingGone =>
      'La position ou les ordres pour lesquels cet ordre a été calculé n\'existent plus. Vérifiez l\'ordre à nouveau.';

  @override
  String hlSimpleTicketPosition(String setting) {
    return 'Votre position sur ce marché utilise $setting. Pour la renforcer, passez par Avancé.';
  }

  @override
  String hlSimpleTicketOrders(String setting) {
    return 'Vos ordres ouverts sur ce marché utilisent $setting. Les nouveaux ordres ici se passent depuis Avancé.';
  }

  @override
  String get slipLiqNotEstimated => 'Non estimé';

  @override
  String get hlExpoCrossPosition =>
      'Cette position utilise un solde partagé : ici, vous pouvez seulement la réduire ou la clôturer.';

  @override
  String hlLeverageAboveMarketMax(int max) {
    return 'Ce marché permet un levier jusqu\'à $max×.';
  }

  @override
  String get hlCrossMarginUnavailable =>
      'Le solde partagé n\'est pas disponible pour cet ordre.';

  @override
  String hlLeverageSetByPosition(String setting) {
    return 'Votre position sur ce marché utilise $setting. Un ordre ici doit utiliser le même réglage.';
  }

  @override
  String hlLeverageSetByOrders(String setting) {
    return 'Vos ordres ouverts sur ce marché utilisent $setting. Un ordre ici doit utiliser le même réglage.';
  }

  @override
  String get hlLeverageSettingUnreadable =>
      'Impossible de vérifier le levier de ce marché. Réessayez dans un instant.';

  @override
  String get hlLeverageSettingChecking =>
      'Vérification du levier de ce marché.';

  @override
  String hlLeverageLossLine(String leverage, String pct) {
    return 'À $leverage×, un mouvement d\'environ $pct % contre vous fait perdre tout le montant.';
  }

  @override
  String get hlLeverageSharedLine =>
      'Avec un solde partagé, une perte sur cette position peut emporter le reste de votre argent dans Investissement, pas seulement ce montant.';

  @override
  String get hlLeverageLockedPosition =>
      'Défini par votre position ouverte sur ce marché.';

  @override
  String get hlLeverageLockedOrders =>
      'Défini par vos ordres ouverts sur ce marché.';

  @override
  String get hlExpoLeveragedPosition =>
      'Cette position utilise un effet de levier : ici, vous pouvez seulement la réduire ou la clôturer.';

  @override
  String get webBiometricOfferBody =>
      'La prochaine fois, ouvrez Kute sans saisir votre code PIN. Votre code PIN fonctionne toujours.';

  @override
  String get webBiometricOfferFailed =>
      'Impossible de l\'activer dans ce navigateur. Votre code PIN ouvre toujours Kute.';

  @override
  String webBiometricOfferWalletTitle(String method) {
    return 'Ouvrir Kute avec $method';
  }

  @override
  String webBiometricOfferWalletBody(String method) {
    return 'Utilisez le même $method que pour votre portefeuille à la place de votre code PIN. Aucune nouvelle clé d\'accès n\'est créée.';
  }

  @override
  String get webBiometricBrowserPasskeyTitle =>
      'Enregistrer une clé d\'accès pour ce navigateur ?';

  @override
  String get webBiometricBrowserPasskeyBody =>
      'En l\'activant, une clé d\'accès pour ce navigateur est enregistrée dans votre gestionnaire de mots de passe. Elle n\'ouvre Kute qu\'ici, et votre code PIN fonctionne toujours.';

  @override
  String get hlExpoNothingToReduce =>
      'Il n\'y a ici aucune position que cet ordre puisse réduire.';

  @override
  String get hlRejectNoAccount =>
      'Il n\'y a pas encore d\'argent pour négocier. Ajoutez de l\'argent avant de passer cet ordre.';

  @override
  String get hlExpoPositionUnknown =>
      'Impossible de vérifier votre position sur ce marché. Réessayez dans un instant.';

  @override
  String get hlProtectStopBelowPrice =>
      'Placez le stop loss sous le prix actuel, sinon il clôture la position immédiatement.';

  @override
  String get hlProtectStopAbovePrice =>
      'Placez le stop loss au-dessus du prix actuel, sinon il clôture la position immédiatement.';

  @override
  String get hlProtectTakeAbovePrice =>
      'Placez le take profit au-dessus du prix actuel, sinon il clôture la position immédiatement.';

  @override
  String get hlProtectTakeBelowPrice =>
      'Placez le take profit sous le prix actuel, sinon il clôture la position immédiatement.';

  @override
  String get hlProtectLimitAtOrBelowTrigger =>
      'Placez le prix limite au niveau du prix de déclenchement ou en dessous.';

  @override
  String get hlProtectLimitAtOrAboveTrigger =>
      'Placez le prix limite au niveau du prix de déclenchement ou au-dessus.';

  @override
  String get hlProtectStopPastLiquidation =>
      'Ce stop est au-delà du prix de liquidation : la position serait liquidée avant qu\'il ne se déclenche.';

  @override
  String get hlProtectLimitFillsNow =>
      'Ce prix est au-delà du prix du marché : l\'ordre est exécuté maintenant, avec les frais taker plus élevés.';

  @override
  String hlProtectCloseCancelsOrders(int count) {
    return 'Tout clôturer annule aussi ses ordres stop et take profit ($count).';
  }

  @override
  String get hlProtectOrdersCancelledRow => 'Ordres de protection annulés';

  @override
  String get hlProtectOrdersNotCancelledRow =>
      'Ordres de protection encore ouverts';

  @override
  String get hlProtectCancelAfterCloseFailed =>
      'Ses ordres stop et take profit n\'ont pas pu être annulés. Annulez-les dans Ordres pour qu\'ils ne clôturent pas une nouvelle position.';

  @override
  String get hlProtectReplaceCancelFailed =>
      'Votre nouveau stop loss est placé, mais l\'ancien n\'a pas pu être annulé. Annulez-le dans Ordres.';

  @override
  String hlProtectExistingStop(String price) {
    return 'Cette position a déjà un stop loss à $price. Le remplacer n\'annule l\'ancien qu\'une fois le nouveau placé.';
  }

  @override
  String hlProtectExistingStops(int count) {
    return 'Cette position a déjà $count stop loss. Les remplacer n\'annule les anciens qu\'une fois le nouveau placé.';
  }

  @override
  String get hlProtectReplaceStop => 'Le remplacer';

  @override
  String get hlProtectAddStop => 'En ajouter un autre';

  @override
  String get hlProtectCancelAllTitle => 'Annuler tous les ordres ?';

  @override
  String hlProtectCancelAllCount(int count) {
    return 'Cela annule tous les ordres ouverts ($count).';
  }

  @override
  String hlProtectCancelAllWithStops(int count, int stops) {
    return 'Cela annule tous les ordres ouverts ($count), dont $stops qui protègent une position.';
  }

  @override
  String get hlProtectCancelAllPredictionsToo =>
      'Vos ordres Predictions sont aussi annulés.';

  @override
  String hlProtectSizeLeft(String left, String total) {
    return '$left sur $total restant';
  }

  @override
  String hlProtectPercentFilled(String percent) {
    return '$percent % exécuté';
  }

  @override
  String get hlProtectTrailPending =>
      'Votre dernier stop suiveur sur ce marché n\'est pas encore confirmé. Vérifiez vos ordres ouverts. Aucun second ordre n\'a été envoyé.';

  @override
  String hlProtectStopAt(String price) {
    return 'Stop à $price';
  }

  @override
  String get hlProtectCancelOrderTitle => 'Annuler cet ordre ?';

  @override
  String get totalBalance => 'Solde total';

  @override
  String get or => 'ou';

  @override
  String get recoverAccount => 'Récupérer un compte';

  @override
  String get recoverPickWalletOne => 'Restaurer ce portefeuille ?';

  @override
  String get recoverPickWalletMany => 'Choisissez un portefeuille à restaurer';

  @override
  String get setPin => 'Définir le PIN';

  @override
  String get unlock => 'Déverrouiller';

  @override
  String get exchange => 'Convertir';

  @override
  String get pay => 'Payer';

  @override
  String get home => 'Accueil';

  @override
  String get analytics => 'Analyse';

  @override
  String get currency => 'Devise';

  @override
  String get language => 'Langue';

  @override
  String get bitcoinUnit => 'Unité Bitcoin';

  @override
  String get deleteWallet => 'Supprimer le portefeuille';

  @override
  String get receiving => 'Réception';

  @override
  String get sending => 'Envoi';

  @override
  String get portuguese => 'Portugais';

  @override
  String get english => 'Anglais';

  @override
  String get assets => 'Actifs';

  @override
  String get comingSoon => 'Bientôt disponible';

  @override
  String get swap => 'Échanger';

  @override
  String get receive => 'Recevoir';

  @override
  String get fastest => 'Le plus rapide';

  @override
  String get paste => 'Coller';

  @override
  String get flash => 'Flash';

  @override
  String get sent => 'Envoyé';

  @override
  String get received => 'Reçu';

  @override
  String get fee => 'Frais';

  @override
  String get allTransactions => 'Toutes les transactions';

  @override
  String get confirm => 'Confirmer';

  @override
  String get cancel => 'Annuler';

  @override
  String get yes => 'Oui';

  @override
  String get outgoing => 'Sortant';

  @override
  String get incoming => 'Entrant';

  @override
  String get multiple => 'Plusieurs';

  @override
  String get amount => 'Montant';

  @override
  String get type => 'Type';

  @override
  String get invoice => 'Facture';

  @override
  String get pleaseAuthenticateToOpenTheApp =>
      'Authentifiez-vous pour ouvrir l\'app';

  @override
  String get invalidAddress => 'Adresse invalide';

  @override
  String get transactionSent => 'Transaction envoyée';

  @override
  String get transactionReceived => 'Transaction reçue';

  @override
  String get unconfirmed => 'Non confirmée';

  @override
  String get confirmed => 'Confirmée';

  @override
  String get unknown => 'Inconnu';

  @override
  String get burn => 'Destruction';

  @override
  String get settings => 'Paramètres';

  @override
  String get swaps => 'Échanges';

  @override
  String get orderId => 'ID de commande';

  @override
  String get receivedAt => 'Reçu le';

  @override
  String get sendTransaction => 'Envoyer la transaction';

  @override
  String get status => 'Statut';

  @override
  String get confirmations => 'Confirmations';

  @override
  String get needed => 'Requises';

  @override
  String get processing => 'En cours';

  @override
  String get done => 'Terminé';

  @override
  String get error => 'Erreur';

  @override
  String get details => 'Détails';

  @override
  String get days => 'Jours';

  @override
  String get weeks => 'Semaines';

  @override
  String get amountIsTooSmall => 'Montant trop faible';

  @override
  String get deleted => 'Supprimé';

  @override
  String get delete => 'Supprimer';

  @override
  String get claimed => 'Récupéré';

  @override
  String get claim => 'Récupérer';

  @override
  String get currentBalance => 'Solde actuel';

  @override
  String get addressCopiedToClipboard =>
      'Adresse copiée dans le presse-papiers';

  @override
  String get refund => 'Remboursement';

  @override
  String get custom => 'Personnalisé';

  @override
  String get spending => 'Dépenses';

  @override
  String get income => 'Revenus';

  @override
  String get words => 'mots';

  @override
  String get word => 'Mot';

  @override
  String get backupWallet => 'Sauvegarder le portefeuille';

  @override
  String get verify => 'Vérifier';

  @override
  String get incorrectSelectionsPleaseTryAgain =>
      'Sélection incorrecte. Réessayez.';

  @override
  String get balance => 'Solde';

  @override
  String get today => ' aujourd\'hui';

  @override
  String get skip => 'Passer';

  @override
  String get send => 'Envoyer';

  @override
  String get change => 'variation';

  @override
  String get services => 'Services';

  @override
  String get wallets => 'Portefeuilles';

  @override
  String get security => 'Sécurité';

  @override
  String get logout => 'Déconnexion';

  @override
  String get networkFee => 'Frais de réseau';

  @override
  String get failed => 'Échec';

  @override
  String get retry => 'Réessayer';

  @override
  String get createWallet => 'Créer un portefeuille';

  @override
  String get dashboards => 'Tableaux de bord';

  @override
  String get charts => 'Graphiques';

  @override
  String get history => 'historique';

  @override
  String get transactionDetails => 'Détails de la transaction';

  @override
  String get date => 'Date';

  @override
  String get pending => 'En attente';

  @override
  String get origin => 'Origine';

  @override
  String get name => 'Nom';

  @override
  String get completed => 'Terminé';

  @override
  String get instant => 'Instantané';

  @override
  String get openSupportChat => 'Ouvrir le chat d\'assistance';

  @override
  String get paymentId => 'ID de paiement';

  @override
  String get welcome => 'Bienvenue,';

  @override
  String get dailyLimit => 'Limite quotidienne';

  @override
  String get recover => 'Récupérer';

  @override
  String get affiliate => 'Affilié';

  @override
  String get share => 'Partager';

  @override
  String get copy => 'Copier';

  @override
  String get silver => 'Argent';

  @override
  String get gold => 'Or';

  @override
  String get registered => 'Inscrit :';

  @override
  String get submit => 'Envoyer';

  @override
  String get affiliateCode => 'Code d\'affiliation';

  @override
  String get close => 'Fermer';

  @override
  String get insufficientFunds => 'Fonds insuffisants';

  @override
  String get waiting => 'En attente';

  @override
  String get amounts => 'Montants';

  @override
  String get fees => 'Frais';

  @override
  String get awaitingPayment => 'En attente de paiement';

  @override
  String get about => 'À propos de ';

  @override
  String get paymentReceived => 'Paiement reçu';

  @override
  String get totalFees => 'Frais totaux';

  @override
  String get confirmPin => 'Confirmer le PIN';

  @override
  String get pinsDoNotMatch => 'Les PIN ne correspondent pas';

  @override
  String get attemptsRemaining => 'tentatives restantes';

  @override
  String get support => 'Assistance';

  @override
  String get price => 'Prix : ';

  @override
  String get register => 'S\'inscrire';

  @override
  String get bitcoin => 'Bitcoin';

  @override
  String get username => 'Nom d\'utilisateur';

  @override
  String get payments => 'paiements';

  @override
  String get migrate => 'Migrer';

  @override
  String get invalidInput => 'Saisie invalide';

  @override
  String get warning => 'Avertissement';

  @override
  String get information => 'Information';

  @override
  String get fromAsset => 'Actif source';

  @override
  String get toAsset => 'Actif cible';

  @override
  String get providerFee => 'Frais du prestataire';

  @override
  String get networkFee2 => 'Frais de réseau';

  @override
  String get minAmount => 'Montant min.';

  @override
  String get price2 => 'Prix';

  @override
  String get feeRate => 'Taux de frais';

  @override
  String get loading => 'Chargement...';

  @override
  String get buy => 'Acheter';

  @override
  String get sell => 'Vendre';

  @override
  String get deposit => 'Déposer';

  @override
  String get serviceFee => 'Frais de service';

  @override
  String get store => 'Boutique';

  @override
  String get paymentStatus => 'Statut du paiement';

  @override
  String get paid => 'Payé';

  @override
  String get asset => 'Actif';

  @override
  String get recipient => 'Destinataire';

  @override
  String get confirmation => 'Confirmation';

  @override
  String get transactionId => 'ID de transaction';

  @override
  String get copied => 'Copié';

  @override
  String get blocks => 'blocs';

  @override
  String get purchase => 'Achat';

  @override
  String get purchaseBitcoin => 'Acheter du Bitcoin';

  @override
  String get next => 'Suivant';

  @override
  String get accounts => 'Comptes';

  @override
  String get searchAction => 'Rechercher';

  @override
  String get all => 'TOUT';

  @override
  String get confirmTransaction => 'Confirmer la transaction';

  @override
  String get syncing => 'Synchronisation';

  @override
  String get online => 'En ligne';

  @override
  String get offline => 'Hors ligne';

  @override
  String get transactions => 'Transactions';

  @override
  String get optional => '(Facultatif)';

  @override
  String get recipientAddress => 'Adresse du destinataire';

  @override
  String get variation => 'Variation';

  @override
  String get chatWithSupport => 'Contacter l\'assistance';

  @override
  String get id => 'ID';

  @override
  String get from => 'De';

  @override
  String get to => 'À';

  @override
  String get paymentMethod => 'Moyen de paiement';

  @override
  String get provider => 'Prestataire';

  @override
  String get sync => 'Synchroniser';

  @override
  String get min => 'Min';

  @override
  String get max => 'Max';

  @override
  String get amountUseMaximum => 'Utiliser le maximum';

  @override
  String get serviceFee2 => 'Frais de service';

  @override
  String get backupCompleted => 'Sauvegarde terminée';

  @override
  String get waitingForDeposit => 'En attente du dépôt';

  @override
  String get refundInProgress => 'Remboursement en cours';

  @override
  String get shift => 'Shift';

  @override
  String get expiresAt => 'Expire le';

  @override
  String get coin => 'Pièce';

  @override
  String get network => 'Réseau';

  @override
  String get address => 'Adresse';

  @override
  String get memo => 'Mémo';

  @override
  String get networkFeeUsd => 'Frais de réseau USD';

  @override
  String get save => 'Enregistrer';

  @override
  String get copiedToClipboard => 'Copié dans le presse-papiers';

  @override
  String get expired => 'Expiré';

  @override
  String get receiveAddress => 'Adresse de réception';

  @override
  String get mandatory => '(Obligatoire)';

  @override
  String get refreshing => 'Actualisation';

  @override
  String get release => 'Relâchez';

  @override
  String get insufficientBalance => 'Solde insuffisant';

  @override
  String get welcomeBack => 'Bon retour';

  @override
  String get forgotPin2 => 'PIN oublié ?';

  @override
  String get biometricUnlock => 'Déverrouillage biométrique';

  @override
  String get createAPin => 'Créer un PIN';

  @override
  String get confirmYourPin => 'Confirmez votre PIN';

  @override
  String get depositAddress => 'Adresse de dépôt';

  @override
  String get rate => 'Taux';

  @override
  String get marketData => 'Données de marché';

  @override
  String get swapInitiated => 'Échange lancé';

  @override
  String get reverse => 'Inverser';

  @override
  String get refunded => 'Remboursé';

  @override
  String get comment => 'Commentaire';

  @override
  String get pleaseEnterAValidAmount => 'Saisissez un montant valide';

  @override
  String get usernameUpdatedSuccessfully => 'Nom d\'utilisateur mis à jour !';

  @override
  String get editUsername => 'Modifier le nom d\'utilisateur';

  @override
  String get editLightningAddress => 'Modifier l\'adresse Lightning';

  @override
  String get pleaseEnterAUsername => 'Saisissez un nom d\'utilisateur.';

  @override
  String get saveChanges => 'Enregistrer';

  @override
  String get usernameAlreadyExists => 'Ce nom d\'utilisateur existe déjà';

  @override
  String get anErrorOccurredPleaseTryAgain =>
      'Une erreur est survenue. Réessayez.';

  @override
  String get paymentPending => 'Paiement en attente';

  @override
  String get expires => 'Expire';

  @override
  String get description => 'Description';

  @override
  String get onChainTxid => 'TXID on-chain';

  @override
  String get paymentHash => 'Hash de paiement';

  @override
  String get sendTx => 'TX d\'envoi';

  @override
  String get verifyBackup => 'Vérifier la sauvegarde';

  @override
  String get slow => 'Lent';

  @override
  String get fast => 'Rapide';

  @override
  String get edit => 'Modifier';

  @override
  String get transactionIdCopied => 'ID de transaction copié';

  @override
  String get quoting => 'Cotation';

  @override
  String get valuation => 'Valorisation';

  @override
  String get allocation => 'Répartition';

  @override
  String get checking => 'Vérification...';

  @override
  String get comingSoon2 => 'Bientôt disponible';

  @override
  String get sendTo => 'Envoyer à';

  @override
  String get quoteExpired => 'Cotation expirée';

  @override
  String get account => 'Compte';

  @override
  String get actionRequired => 'Action requise';

  @override
  String get activeWallet => 'Portefeuille actif';

  @override
  String get activity => 'Activité';

  @override
  String get addressCopied => 'Adresse copiée';

  @override
  String get addressMismatchTheAddressOnYourJadeDoesNotMatch =>
      'Adresse différente ! L\'adresse sur votre Jade ne correspond pas.';

  @override
  String get addressMismatchTheAddressOnYourLedgerDoesNotMatch =>
      'Adresse différente ! L\'adresse sur votre Ledger ne correspond pas.';

  @override
  String get addressVerifiedOnJade => 'Adresse vérifiée sur Jade';

  @override
  String get addressVerifiedOnLedger => 'Adresse vérifiée sur Ledger';

  @override
  String get afterYourDeviceSignsTheTransactionScanTheSignedQrCodeItDisplays =>
      'Une fois la transaction signée par votre appareil, scannez le QR code signé qu\'il affiche.';

  @override
  String get appPin => 'PIN de l\'app';

  @override
  String get appearance => 'Apparence';

  @override
  String get available => 'Disponible';

  @override
  String get avg => 'Moy.';

  @override
  String get btc => 'BTC';

  @override
  String get back => 'Retour';

  @override
  String get bitcoinAddress => 'Adresse Bitcoin';

  @override
  String get bitcoinNetwork => 'Réseau Bitcoin';

  @override
  String get bitcoinLightningSpark => 'Bitcoin, Lightning et Spark';

  @override
  String get blockHeight => 'Hauteur de bloc';

  @override
  String get buys => 'Achats';

  @override
  String get changeUnlockCode => 'Changer le code de déverrouillage';

  @override
  String get chooseWhichWalletsToIncludeInTheReport =>
      'Choisissez les portefeuilles à inclure dans le rapport.';

  @override
  String get claimDeposit => 'Récupérer le dépôt';

  @override
  String get clear => 'Effacer';

  @override
  String get confirmClaim => 'Confirmer la récupération';

  @override
  String get connectSign => 'Connecter et signer';

  @override
  String get continueLabel => 'Continuer';

  @override
  String get createdAt => 'Créé le';

  @override
  String get creatingWallet => 'Création du portefeuille...';

  @override
  String get currentWallet => 'Portefeuille actuel';

  @override
  String get darkMode => 'Mode sombre';

  @override
  String get deselectAll => 'Tout désélectionner';

  @override
  String get destinationNetwork => 'Réseau de destination';

  @override
  String get displayCurrency => 'Devise d\'affichage';

  @override
  String get electrumNode => 'Serveur Bitcoin';

  @override
  String get encrypted => 'Chiffré';

  @override
  String get ensureTheNodeIsActiveIncorrectNodesMayShowIncorrectBalances =>
      'Vérifiez que le nœud est actif. Un nœud incorrect peut afficher des soldes erronés.';

  @override
  String get enterAmount => 'Saisissez un montant.';

  @override
  String enterAAssetCodeAddress(String assetCode) {
    return 'Saisissez une adresse $assetCode';
  }

  @override
  String get enterYourPinOnTheJadeDevice =>
      'Saisissez votre PIN sur le Jade...';

  @override
  String get errorLoadingUtxos => 'Impossible de charger les pièces';

  @override
  String get errorLoadingData => 'Erreur de chargement des données';

  @override
  String get errorLoadingPriceData => 'Erreur de chargement des prix';

  @override
  String get export => 'Exporter';

  @override
  String get exportPeriod => 'Période';

  @override
  String get exportPeriodAllTime => 'Depuis le début';

  @override
  String get exportPeriodThisYear => 'Cette année';

  @override
  String get exportPeriodLastYear => 'L\'année dernière';

  @override
  String get exportPeriodLast90Days => '90 derniers jours';

  @override
  String get exportOrientationOnly =>
      'Ce rapport est fourni à titre indicatif uniquement. Ce n\'est pas un document fiscal et il peut être incomplet ou inexact.';

  @override
  String get exportActivitySubtitle =>
      'Rapport PDF ou tableur CSV de votre activité portefeuille, Investir et Prédictions';

  @override
  String get exportTransactionsSheetTitle => 'Exporter les transactions';

  @override
  String get exported => 'Exporté';

  @override
  String get failedToGetAddress => 'Impossible d\'obtenir l\'adresse';

  @override
  String get failedToLoadUtxos => 'Impossible de charger les pièces';

  @override
  String get fasterIsMoreExpensiveSlowerIsCheaperButTakesLonger =>
      'Plus rapide coûte plus cher. Plus lent coûte moins cher mais prend plus de temps.';

  @override
  String get feeRate2 => 'Taux de frais';

  @override
  String get hlMarketInvestCta => 'Investir';

  @override
  String get financials => 'Finances';

  @override
  String get createAccount => 'Créer un compte';

  @override
  String get startTaglineLead => 'Le changement commence par ';

  @override
  String get startTaglineAccent => 'vous.';

  @override
  String get goBack => 'Retour';

  @override
  String get gotIt => 'Compris';

  @override
  String get howItWorks2 => 'Comment ça marche';

  @override
  String get importSignedFile => 'Importer le fichier signé';

  @override
  String get importTheSignedFileBackFromYourSdCard =>
      'Importez le fichier signé depuis votre carte SD.';

  @override
  String get incorrectPin => 'PIN incorrect';

  @override
  String get inputsOutputs => 'Entrées / Sorties';

  @override
  String get insufficientBalanceForFees => 'Solde insuffisant pour les frais';

  @override
  String get invalidAddressOrAmount => 'Adresse ou montant invalide';

  @override
  String get liquidity => 'LIQUIDITÉ';

  @override
  String get lastUpdated => 'Dernière mise à jour';

  @override
  String get lastAttemptWalletWillBeErased =>
      'Dernière tentative. Le portefeuille sera effacé.';

  @override
  String get lightMode => 'Mode clair';

  @override
  String get lightningBitcoin => 'Lightning Bitcoin';

  @override
  String get loadTheFileOnYourSigningDeviceAndApproveTheTransaction =>
      'Chargez le fichier sur votre appareil de signature et approuvez la transaction.';

  @override
  String get mustBe6Digits => '6 chiffres requis';

  @override
  String get netFlow => 'Flux net';

  @override
  String get networkSpeed => 'Vitesse du réseau';

  @override
  String get feeEstimateUnavailable =>
      'Estimation des frais indisponible. Réessayez ou définissez des frais personnalisés.';

  @override
  String get feeRatesStale =>
      'Les taux de frais en direct sont indisponibles pour le moment. Voici des estimations récentes.';

  @override
  String feeSpeedTimeRate(String time, String rate) {
    return '$time  ·  $rate sat/vB';
  }

  @override
  String get advanced => 'Avancé';

  @override
  String customFeeActive(String rate) {
    return 'Frais personnalisés : $rate sat/vB';
  }

  @override
  String coinSelectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pièces sélectionnées',
      one: '$count pièce sélectionnée',
    );
    return '$_temp0';
  }

  @override
  String get coinSelectionToSend => 'À envoyer';

  @override
  String get coinSelectionEstimatedFee => 'Frais estimés';

  @override
  String get coinSelectionEnough =>
      'Suffisant pour couvrir le paiement et les frais de réseau.';

  @override
  String get coinSelectionNotEnough =>
      'Pas encore assez. Sélectionnez plus de pièces.';

  @override
  String get coinSelectionAutomaticHint =>
      'La sélection automatique choisit les pièces pour vous.';

  @override
  String get coinSelectionDrainHint =>
      'Chaque pièce sélectionnée sera envoyée en totalité.';

  @override
  String get noUtxosAvailable => 'Aucune pièce disponible';

  @override
  String get noActiveWalletFound => 'Aucun portefeuille actif trouvé.';

  @override
  String get noPriceDataForThisRange =>
      'Aucune donnée de prix pour cette période';

  @override
  String get noResults => 'Aucun résultat';

  @override
  String get noTransactionSelected => 'Aucune transaction sélectionnée';

  @override
  String get noTransactionsToExport => 'Aucune transaction à exporter';

  @override
  String get noWalletSelected => 'Aucun portefeuille sélectionné';

  @override
  String get nodeId => 'ID du nœud';

  @override
  String get notAvailable => 'Non disponible';

  @override
  String get onlyLowercaseLettersNumbersAndAreAllowed2 =>
      'Seuls les minuscules, les chiffres et \"._-\" sont autorisés.';

  @override
  String get out => 'Sortie';

  @override
  String get overview => 'Aperçu';

  @override
  String get pasteSignedTransactionHere =>
      'Collez la transaction signée ici...';

  @override
  String get pasteTheSignedTransactionBelowAndSubmit =>
      'Collez la transaction signée ci-dessous et envoyez-la.';

  @override
  String get pleaseEnterAWalletName => 'Saisissez un nom de portefeuille';

  @override
  String get pleaseEnterAnAddress => 'Saisissez une adresse.';

  @override
  String get pleaseSetUpYourPinFirst => 'Configurez d\'abord votre PIN';

  @override
  String get popular => 'Populaire';

  @override
  String get preferences => 'Préférences';

  @override
  String get preimage => 'Préimage';

  @override
  String get private => 'Privé';

  @override
  String get receiveBitcoin => 'Recevoir du Bitcoin';

  @override
  String get refunding => 'Remboursement en cours';

  @override
  String get refundingDeposit => 'Remboursement du dépôt';

  @override
  String get rename => 'Renommer';

  @override
  String get renameWallet => 'Renommer le portefeuille';

  @override
  String get requirements => 'Conditions :';

  @override
  String get scan => 'Scanner';

  @override
  String get scanSignedQr => 'Scanner le QR signé';

  @override
  String get seeAll => 'Tout voir';

  @override
  String get selectAll => 'Tout sélectionner';

  @override
  String get selectADateRange => 'Sélectionnez une période.';

  @override
  String get selectTheCorrectWordForEachPosition2 =>
      'Sélectionnez le bon mot pour chaque position';

  @override
  String get sells => 'Ventes';

  @override
  String get signedTransactionDoesNotMatchOriginalBroadcastAborted =>
      'La transaction signée ne correspond pas à l\'originale. Diffusion annulée par sécurité.';

  @override
  String get showThisQrCodeToYourSigningDeviceAndLetItScanAllFrames =>
      'Présentez ce QR code à votre appareil de signature et laissez-le scanner toutes les images.';

  @override
  String get signTheTransactionWithYourExternalToolOrDevice =>
      'Signez la transaction avec votre outil ou appareil externe.';

  @override
  String get sparkTransfer => 'Transfert Spark';

  @override
  String get split => 'Diviser';

  @override
  String get tapBelowToConnectYouLlBePromptedToOpenTheBitcoinAppIfNeeded =>
      'Appuyez ci-dessous pour vous connecter. Il vous sera demandé d\'ouvrir l\'app Bitcoin si nécessaire.';

  @override
  String get technicalDetails => 'Détails techniques';

  @override
  String get timestamp => 'Horodatage';

  @override
  String get total => 'Total';

  @override
  String get totalFee => 'Frais totaux';

  @override
  String hlYieldAvailableLine(String amount) {
    return '$amount disponible';
  }

  @override
  String get trackAddress => 'Suivre une adresse';

  @override
  String get trading => 'Investir';

  @override
  String get turnOnYourJadeAndEnableBluetooth =>
      'Allumez votre Jade et activez le Bluetooth.';

  @override
  String get txId => 'ID Tx';

  @override
  String get unclaimedDeposit => 'Dépôt non récupéré';

  @override
  String get verifyYourBackup => 'Vérifiez votre sauvegarde';

  @override
  String get verifyOnJade => 'Vérifier sur Jade';

  @override
  String get verifyOnLedger => 'Vérifier sur Ledger';

  @override
  String get verifying => 'Vérification...';

  @override
  String get viewInMempool => 'Voir sur Mempool';

  @override
  String get viewOnSparkScan => 'Voir sur Spark Scan';

  @override
  String get volume => 'Volume';

  @override
  String get vout => 'Vout';

  @override
  String get walletCreated => 'Portefeuille créé';

  @override
  String get walletName => 'Nom du portefeuille';

  @override
  String get watchOnly => 'Lecture seule';

  @override
  String get withdraw => 'Retirer';

  @override
  String get youReceive => 'Vous recevez';

  @override
  String get youSend => 'Vous envoyez';

  @override
  String get k10Min => '~10 min';

  @override
  String get k30Min => '~30 min';

  @override
  String get k60Min => '~60 min';

  @override
  String get predictions => 'Prédictions';

  @override
  String get enterPinToContinue => 'Saisissez votre PIN pour continuer';

  @override
  String get verifyYourIdentity => 'Vérifiez votre identité';

  @override
  String get restoreSecretsTitle =>
      'Restaurez vos portefeuilles sur ce téléphone';

  @override
  String get restoreSecretsBody =>
      'Pour votre sécurité, la clé de votre portefeuille reste sur votre ancien téléphone. Elle n\'a donc pas été transférée avec vos données. Restaurez chaque portefeuille pour continuer ici.';

  @override
  String get restoreNeedsRecovery => 'À restaurer';

  @override
  String get restoreWalletRestored => 'Restauré';

  @override
  String get restoreEnterPhrase => 'Saisir la phrase de récupération';

  @override
  String restorePhraseMatch(String walletName) {
    return 'Ces mots correspondent à $walletName.';
  }

  @override
  String get restorePhraseMismatch =>
      'Ces mots appartiennent à un autre portefeuille. Vérifiez-les et réessayez.';

  @override
  String restorePhraseUnverified(String walletName, String amount) {
    return '$walletName n\'a aucune vérification enregistrée. Ces mots détiennent $amount sur le réseau Bitcoin. Les utiliser pour ce portefeuille ?';
  }

  @override
  String get restoreBalanceUnknown => 'un montant inconnu';

  @override
  String get restoreAddAsNewWallet => 'Ajouter comme nouveau portefeuille';

  @override
  String get restoreUseLegacyCopy =>
      'Utiliser la copie de récupération enregistrée';

  @override
  String restoreUsePasskey(String account) {
    return 'Utiliser votre $account';
  }

  @override
  String restorePasskeyFailed(String account) {
    return 'Kute n\'a pas pu restaurer ce portefeuille avec votre $account. Réessayez.';
  }

  @override
  String get restoreUsePhraseInstead => 'Utiliser plutôt vos 12 mots';

  @override
  String get restoreStartFresh => 'Repartir de zéro';

  @override
  String restoreStartFreshConfirm(String word) {
    return 'Saisissez $word pour supprimer tous les portefeuilles de ce téléphone.';
  }

  @override
  String get restoreStartFreshWord => 'SUPPRIMER';

  @override
  String get restoreWalletsAction => 'Restaurer les portefeuilles';

  @override
  String get seedUnavailableBanner =>
      'Ce portefeuille doit être restauré sur ce téléphone.';

  @override
  String get seedUnavailableAction => 'Restaurer';

  @override
  String get storageUnavailableTitle =>
      'Kute ne peut pas accéder au stockage sécurisé de votre téléphone pour le moment.';

  @override
  String get storageUnavailableBody =>
      'Vos portefeuilles sont en sécurité. Réessayez dans un instant.';

  @override
  String get storageUnavailableRetry => 'Réessayer';

  @override
  String get pinSheetLocked =>
      'Trop de PIN incorrects. Kute est verrouillé pour le moment.';

  @override
  String get changePinBlocked =>
      'Kute ne peut pas changer votre PIN tant qu\'un portefeuille est illisible. Réessayez plus tard.';

  @override
  String get backupDoneDeviceBound =>
      'Vos 12 mots permettent de restaurer ce portefeuille sur un nouveau téléphone. Les sauvegardes et transferts du téléphone ne contiennent pas la clé de votre portefeuille.';

  @override
  String get walletsShowQr => 'Afficher le QR code';

  @override
  String get seedHiddenWhileRecording =>
      'Votre phrase de récupération est masquée pendant l\'enregistrement de l\'écran.';

  @override
  String get seedScreenshotWarning =>
      'Vous avez fait une capture d\'écran de votre phrase de récupération. Supprimez-la de vos photos pour protéger votre portefeuille.';

  @override
  String lockedForTime(String time) {
    return 'Verrouillé pendant $time';
  }

  @override
  String get customFee => 'Frais personnalisés';

  @override
  String get setLabel => 'Définir';

  @override
  String get standard => 'Standard';

  @override
  String get sendRouteDetails => 'Détails de l\'itinéraire';

  @override
  String get sendRouteDetailsSubtitle => 'Qui transfère l\'argent et où il va';

  @override
  String sendAssetOnNetwork(String asset, String network) {
    return '$asset sur $network';
  }

  @override
  String get sendWhichNetworkIsThisAddressOn =>
      'Sur quel réseau est cette adresse ?';

  @override
  String get sendTapToChoose => 'Appuyez pour choisir';

  @override
  String get sendThisWalletCanOnlySendBitcoin =>
      'Ce portefeuille ne peut envoyer que du Bitcoin.';

  @override
  String get sendWhereTo => 'Vers où ?';

  @override
  String sendNetworkFeeFor(String speed) {
    return 'Frais de réseau $speed';
  }

  @override
  String get scanOnlyFromSpendingWallet =>
      'Ce code ne peut être payé que depuis votre portefeuille de dépenses.';

  @override
  String get scanAddressOnAnotherNetwork =>
      'Cette adresse est sur un autre réseau. Choisissez lequel ensuite.';

  @override
  String get hwUnsignedTransactionCopied => 'Transaction non signée copiée';

  @override
  String get hwApproveOnLedger => 'Approuvez sur votre Ledger';

  @override
  String get hwApproveOnJade => 'Approuvez sur votre Jade';

  @override
  String get hwOtherWaysToSign => 'Autres façons de signer';

  @override
  String get hwExportUnsignedTransactionStep =>
      'Enregistrez le fichier de transaction non signée sur votre carte SD ou dans le stockage de l\'appareil.';

  @override
  String get hwSaveUnsignedTransaction =>
      'Enregistrer la transaction non signée';

  @override
  String get hwCopyUnsignedTransactionStep =>
      'Copiez la transaction non signée et collez-la dans votre outil de signature.';

  @override
  String get hwCopyUnsignedTransaction => 'Copier la transaction non signée';

  @override
  String get hwNerdFormat => 'Format';

  @override
  String get hwNerdSize => 'Taille';

  @override
  String hwNerdBytes(String count) {
    return '$count octets';
  }

  @override
  String get hwNerdFingerprint => 'Empreinte du portefeuille';

  @override
  String get hwNerdUnsignedTransaction => 'Transaction non signée';

  @override
  String get qrHavingTroubleScanning => 'Un problème pour scanner ?';

  @override
  String get qrCouldNotBuild =>
      'Impossible de générer le QR code de cette transaction.';

  @override
  String qrTooLargeSwitchAnimated(String count) {
    return 'Cette transaction est trop volumineuse pour un seul QR code. Passez en mode Animé et votre appareil de signature scannera les $count images tout seul.';
  }

  @override
  String get qrTooLargeUseAnimated =>
      'Cette transaction est trop volumineuse pour un seul QR code. Utilisez plutôt le mode Animé.';

  @override
  String get sendApproveOnYourDeviceNext =>
      'Vous l\'approuverez ensuite sur votre appareil';

  @override
  String get sendPreparingTransaction => 'Préparation de la transaction…';

  @override
  String get sendDetectedLightningPayment => 'Paiement Lightning';

  @override
  String get sendDetectedLightningAddress => 'Adresse Lightning';

  @override
  String get sendVerifiedByBranta => 'Vérifié par Branta';

  @override
  String get sendBrantaTampered =>
      'Branta signale que cette adresse a été remplacée. Vérifiez-la auprès du destinataire avant d\'envoyer.';

  @override
  String get sendDetectedBitcoinAddress => 'Adresse Bitcoin';

  @override
  String get sendDetectedSpendingWalletAddress =>
      'Adresse du portefeuille de dépenses';

  @override
  String get sendDetectedEthereumStyleAddress => 'Adresse de type Ethereum';

  @override
  String get sendDetectedSolanaAddress => 'Adresse Solana';

  @override
  String walletImportedWithOthers(String wallet) {
    return '$wallet apparaît maintenant avec vos autres portefeuilles.';
  }

  @override
  String get sendCouldNotSend =>
      'Envoi impossible. Rien n\'a quitté votre portefeuille.';

  @override
  String get sendCouldNotComplete =>
      'Impossible de finaliser cet envoi. Vérifiez votre activité avant de réessayer.';

  @override
  String get sendCouldNotEstimateFee =>
      'Impossible d\'estimer les frais. Réessayez.';

  @override
  String get sendCouldNotPrepare =>
      'Impossible de préparer ce paiement. Vérifiez le montant et l\'adresse, puis réessayez.';

  @override
  String get scanCouldNotRead => 'Impossible de lire ce code. Réessayez.';

  @override
  String get scanSecretRefused =>
      'Ce code ressemble à une phrase de récupération ou à une clé privée, pas à une adresse. Gardez-le privé.';

  @override
  String get walletImportCouldNotImport =>
      'Impossible d\'importer ce portefeuille. Réessayez.';

  @override
  String get receiveWithdrawalCouldNotClaim =>
      'Impossible de récupérer ce retrait. Réessayez.';

  @override
  String get hwCouldNotReadSignedFile =>
      'Impossible de lire ce fichier. Choisissez le fichier de transaction signée et réessayez.';

  @override
  String get hwCouldNotSignWithJade =>
      'Impossible de signer avec votre Jade. Vérifiez l\'appareil et réessayez.';

  @override
  String get jadeErrorWrongDevice =>
      'Ce Jade n\'est pas celui associé à ce portefeuille. Rien n\'a été signé. Connectez le Jade associé, ou associez celui-ci en mettant à jour l\'empreinte principale du portefeuille.';

  @override
  String get medium => 'Moyen';

  @override
  String get claimFeeWarning =>
      'Les frais dépassent la moitié de la valeur du dépôt';

  @override
  String get claimFeeExceedsDeposit => 'Les frais dépassent la valeur du dépôt';

  @override
  String get btcUsd => 'BTC/USD';

  @override
  String get longLabel => 'Long';

  @override
  String get shortLabel => 'Short';

  @override
  String get upLabel => 'Hausse';

  @override
  String get downLabel => 'Baisse';

  @override
  String get backUpBannerTitle => 'Sauvegardez votre portefeuille';

  @override
  String get backUpBannerSubtitle => 'Au cas où vous perdriez votre téléphone';

  @override
  String get backUpBannerAction => 'Sauvegarder';

  @override
  String get cancelOrder => 'Annuler l\'ordre';

  @override
  String get requestRefund => 'Demander un remboursement';

  @override
  String get unspent => 'NON DÉPENSÉ';

  @override
  String get scanQrCode => 'Scanner un QR code';

  @override
  String get importFile => 'Importer un fichier';

  @override
  String get confirmImport => 'Confirmer l\'import';

  @override
  String get openBitcoinApp => 'Ouvrir l\'app Bitcoin';

  @override
  String get addWallet => 'Ajouter un compte';

  @override
  String get recoveryPhrase => 'Phrase de récupération';

  @override
  String get qrError => 'Erreur QR';

  @override
  String get satVb => 'sat/vB';

  @override
  String get method => 'Méthode';

  @override
  String get payout => 'Paiement';

  @override
  String get maxSlippage => 'Slippage max.';

  @override
  String get tapToRetry => 'Appuyez pour réessayer';

  @override
  String get resolved => 'Résolu';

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
    return 'Erreur : $err';
  }

  @override
  String get ledgerBitcoinAppNotOpenMessage =>
      'Votre Ledger est connecté, mais l\'app Bitcoin n\'est pas encore ouverte.\\n\\nOuvrez l\'app Bitcoin sur votre Ledger, puis appuyez sur Réessayer.';

  @override
  String get selectWalletType => 'Choisir le type de portefeuille';

  @override
  String get chooseDeviceForXpub =>
      'Choisissez l\'appareil qui a généré cette xpub';

  @override
  String connectViaBluetooth(String device) {
    return 'Connecter $device via Bluetooth';
  }

  @override
  String get scanBitcoinAddressQr =>
      'Scanner le QR code d\'une adresse Bitcoin';

  @override
  String get findBitcoinAddressToTrack =>
      'Trouvez l\'adresse Bitcoin que vous voulez suivre.';

  @override
  String get tapToScanQrCode => 'Appuyez ci-dessous pour scanner le QR code.';

  @override
  String get pasteBitcoinAddressFromClipboard =>
      'Coller une adresse Bitcoin depuis le presse-papiers';

  @override
  String get searchPredictions => 'Rechercher des prédictions...';

  @override
  String get labelOptional => 'Libellé (facultatif)';

  @override
  String get bluetooth => 'Bluetooth';

  @override
  String get connectJade => 'Connecter Jade';

  @override
  String get connectLedger => 'Connecter Ledger';

  @override
  String get target => 'Objectif';

  @override
  String get attention => 'Attention';

  @override
  String get sdCard => 'Carte SD';

  @override
  String get utxoDust => 'Poussière';

  @override
  String get coinMapAgeTitle => 'Âge';

  @override
  String get coinMapAgeDay => 'Moins d\'un jour';

  @override
  String get coinMapAgeMonth => 'Moins d\'un mois';

  @override
  String get coinMapAgeYear => 'Moins d\'un an';

  @override
  String get coinMapAgeOlder => 'Plus d\'un an';

  @override
  String coinMapDustLegend(String sats) {
    return 'Poussière sous $sats sats';
  }

  @override
  String get coinMapDustCoins => 'Pièces de poussière';

  @override
  String get coinMapSmallCoins => 'Petites pièces';

  @override
  String coinMapAgeShortHours(int count) {
    return '$count h';
  }

  @override
  String coinMapAgeShortDays(int count) {
    return '$count j';
  }

  @override
  String coinMapAgeShortMonths(int count) {
    return '$count mois';
  }

  @override
  String coinMapAgeShortYears(int count) {
    return '$count a';
  }

  @override
  String get pinsDoNotMatchRetry =>
      'Ça ne correspond pas. Saisissez-le à nouveau.';

  @override
  String get referrerFriendInvitedYou => 'Un ami vous a invité';

  @override
  String accountInviteMoreForRate(int count, String rate) {
    return 'Invitez $count amis de plus pour gagner $rate %';
  }

  @override
  String get restoreReconnectDeviceRow => 'Reconnectez votre appareil';

  @override
  String get restoreAddAddressAgainRow => 'Ajoutez à nouveau l\'adresse';

  @override
  String get restoreImportWalletAgainRow =>
      'Importez à nouveau le portefeuille';

  @override
  String removeWalletTitle(String name) {
    return 'Retirer $name de ce téléphone ?';
  }

  @override
  String get removeWalletHardwareBody =>
      'Vos bitcoins restent sur votre appareil. Vous pouvez le rajouter à tout moment.';

  @override
  String get removeWalletViewOnlyBody =>
      'Kute n\'affichera plus ce portefeuille. Rien n\'est dépensé ni déplacé.';

  @override
  String get removeWalletTrackedBody =>
      'Kute ne suivra plus cette adresse. Rien n\'est dépensé ni déplacé.';

  @override
  String get removeWalletHotBody =>
      'Vous ne pourrez le récupérer qu\'avec sa phrase de récupération. Assurez-vous de l\'avoir notée.';

  @override
  String get removeWalletPasskeyBody =>
      'Vous pourrez le rajouter plus tard avec le compte utilisé pour le créer.';

  @override
  String get removeWalletAction => 'Retirer';

  @override
  String get forgotPinTitle => 'PIN oublié ?';

  @override
  String get forgotPinBody =>
      'Rajoutez-le avec votre clé d\'accès ou vos 12 mots.';

  @override
  String get forgotPinAction => 'Retirer et recommencer';

  @override
  String get walletTypeHardware => 'Portefeuille matériel';

  @override
  String get walletTypeViewOnly => 'Lecture seule';

  @override
  String get walletTypeTracked => 'Adresse suivie';

  @override
  String get walletTypeBitcoin => 'Portefeuille Bitcoin';

  @override
  String get walletTypeKute => 'Portefeuille Kute';

  @override
  String get walletPublicKey => 'Clé publique du portefeuille';

  @override
  String get walletPublicKeyShowFull => 'Afficher la clé complète';

  @override
  String get sparkRecoveryNote =>
      'Spark est une couche rapide au-dessus de Bitcoin où Kute garde votre solde. Vous seul le contrôlez. Un portefeuille Bitcoin classique n\'affichera pas ce solde avec ces mots. Pour le récupérer, restaurez-les dans un portefeuille compatible Spark, comme Kute, Wallet of Satoshi ou Glow de Breez.';

  @override
  String get walletsNeverShareWordsPlain =>
      'Ne partagez jamais ces mots. Toute personne qui les possède peut prendre tout ce qu\'il y a dans ce portefeuille.';

  @override
  String get viewOnlyWalletTitle => 'Portefeuille en lecture seule';

  @override
  String get seedWordsViewOnlyNote =>
      'Ce portefeuille est en lecture seule. Ses clés ne sont pas sur ce téléphone, il n\'y a donc pas de phrase de récupération à afficher.';

  @override
  String get exportCollectingActivity => 'Collecte de votre activité';

  @override
  String get exportBuildingReport => 'Création de votre rapport';

  @override
  String get exportFormatPdf => 'PDF';

  @override
  String get exportFormatCsv => 'CSV';

  @override
  String get settingsAdvancedSubtitle =>
      'Infos d\'assistance et options techniques';

  @override
  String get settingsServerDefault => 'Par défaut';

  @override
  String get settingsServerCustom => 'Personnalisé';

  @override
  String get settingsServerCustomSubtitle => 'Votre propre serveur';

  @override
  String get settingsMoreServers => 'Plus de serveurs';

  @override
  String get settingsServerAddress => 'Adresse du serveur';

  @override
  String get settingsServerAddressExample =>
      'Par exemple electrum.example.com:50002';

  @override
  String get settingsServerFormatError =>
      'Saisissez une adresse de serveur comme electrum.example.com:50002 ou une adresse https.';

  @override
  String get importScanQrDescription =>
      'Scannez le QR code affiché sur votre appareil';

  @override
  String get importFileDescription =>
      'Chargez le fichier exporté par votre appareil';

  @override
  String get importPasteDescription => 'Collez la clé ici';

  @override
  String get importPasteHint => 'Collez la clé publique de votre appareil';

  @override
  String get importKeyLooksGood => 'C\'est bon';

  @override
  String get importCustomPath => 'Personnalisé';

  @override
  String get importWhereIsQr => 'Où trouver le QR code ?';

  @override
  String get scannerKeepInFrame => 'Gardez le code dans le cadre';

  @override
  String get trackAddressPasteHint => 'Collez une adresse Bitcoin';

  @override
  String get trackAddressWatchOnlyNote =>
      'Vous pouvez suivre cette adresse, mais pas envoyer depuis celle-ci.';

  @override
  String get trackAddressHeroTitle => 'Suivre une adresse Bitcoin';

  @override
  String get trackAddressHeroSubtitle =>
      'Consultez son solde et son activité dans Kute.';

  @override
  String get settingsBackupAndRecovery => 'Sauvegarde et récupération';

  @override
  String get settingsBackupAndRecoverySubtitle =>
      'Voir votre phrase de récupération';

  @override
  String get recoveryPhraseCopied =>
      'Phrase de récupération copiée. Le presse-papiers s\'efface dans 60 secondes.';

  @override
  String recoveryPhraseLoadFailed(String walletName) {
    return 'Impossible d\'afficher la phrase de récupération de $walletName. Réessayez.';
  }

  @override
  String get recoveryPhraseLoadFailedGeneric =>
      'Impossible de charger votre phrase de récupération. Réessayez.';

  @override
  String get enterPinToViewRecoveryPhrase =>
      'Saisissez votre PIN pour voir la phrase de récupération';

  @override
  String get recoveryPhraseInvalid =>
      'Ces mots ne forment pas une phrase de récupération valide. Vérifiez chaque mot et réessayez.';

  @override
  String get recoverWithRecoveryPhrase =>
      'Saisissez votre phrase de récupération pour retrouver votre portefeuille.';

  @override
  String get recoveryPhraseSectionLabel => 'Phrase de récupération';

  @override
  String get recoverChoicePasskeyLookupFailed =>
      'Votre portefeuille est introuvable. Réessayez ou connectez-vous avec vos 12 mots.';

  @override
  String get recoverChoicePasskeyRestoreFailed =>
      'Impossible d\'ouvrir ce portefeuille. Réessayez ou connectez-vous avec vos 12 mots.';

  @override
  String get recoverChoiceNoPasskeyWallet =>
      'Aucun portefeuille trouvé. Connectez-vous plutôt avec vos 12 mots.';

  @override
  String passkeyChoiceTitle(String method) {
    return 'Déverrouiller avec $method';
  }

  @override
  String get passkeyChoiceTitleNoBiometrics => 'Configurez votre portefeuille';

  @override
  String passkeyChoiceSubtitle(String method) {
    return 'Kute utilise $method pour protéger votre portefeuille. Rien à noter.';
  }

  @override
  String passkeyChoiceToggle(String method) {
    return 'Utiliser $method';
  }

  @override
  String passkeyChoiceFooter(String account) {
    return 'Votre connexion est enregistrée avec votre $account. Gardez ce compte et vous pourrez vous reconnecter sur un nouveau téléphone.';
  }

  @override
  String get passkeyChoiceAppleAccount => 'compte Apple';

  @override
  String get passkeyChoiceGoogleAccount => 'compte Google';

  @override
  String get passkeyChoiceCancelled =>
      'Configuration annulée. Rien n\'a été créé.';

  @override
  String get passkeyBackupSyncing => 'Synchronisation de votre sauvegarde…';

  @override
  String get passkeyFinishBackupTitle =>
      'Terminez l\'enregistrement de ce portefeuille';

  @override
  String get passkeyFinishBackupSubtitle =>
      'Enregistre le nom, jamais vos clés privées';

  @override
  String get passkeyFinishBackupBody =>
      'Confirmez avec votre clé d\'accès pour enregistrer le nom de ce portefeuille, afin qu\'un nouveau téléphone le retrouve. Vos clés privées ne sont jamais partagées.';

  @override
  String get passkeyFinishBackupFailed =>
      'Impossible d\'enregistrer le nom de ce portefeuille. Vérifiez votre connexion et réessayez.';

  @override
  String get passkeyCreateNewTitle => 'Aucune clé d\'accès trouvée';

  @override
  String passkeyCreateNewBody(String method) {
    return 'Rien n\'a été créé. Créer une nouvelle clé d\'accès pour ce portefeuille avec $method ?';
  }

  @override
  String get passkeyCreateNewAction => 'Créer une nouvelle clé d\'accès';

  @override
  String passkeyChoiceFallbackWords(String method) {
    return 'Impossible de configurer $method. Votre portefeuille a été créé avec des mots de récupération à la place.';
  }

  @override
  String get biometricFaceId => 'Face ID';

  @override
  String get biometricTouchId => 'Touch ID';

  @override
  String get biometricFingerprint => 'l\'empreinte digitale';

  @override
  String get biometricFaceUnlock => 'la reconnaissance faciale';

  @override
  String get confirmationAddressTracked => 'Adresse ajoutée';

  @override
  String get errorCopyCreateWallet =>
      'Impossible de créer votre portefeuille. Réessayez.';

  @override
  String get errorCopySetPin =>
      'Impossible d\'enregistrer votre PIN. Réessayez.';

  @override
  String get errorCopyUnlock => 'Impossible de déverrouiller Kute. Réessayez.';

  @override
  String get errorCopyRecoverWallet =>
      'Impossible de récupérer ce portefeuille. Vérifiez les mots et réessayez.';

  @override
  String get errorCopyImportWallet =>
      'Impossible d\'ajouter ce portefeuille. Réessayez.';

  @override
  String get errorCopyTrackAddress =>
      'Impossible d\'ajouter cette adresse. Réessayez.';

  @override
  String get errorCopyReadFile => 'Impossible de lire ce fichier. Réessayez.';

  @override
  String get errorCopyExport => 'Impossible de créer votre rapport. Réessayez.';

  @override
  String get errorCopyChangePin =>
      'Impossible de mettre à jour votre PIN. Réessayez.';

  @override
  String get restoreWriteFailedPlain =>
      'Kute n\'a pas pu enregistrer ce portefeuille sur ce téléphone. Rien n\'a été supprimé. Réessayez.';

  @override
  String get swapRouteTemporarilyUnavailable =>
      'Cet itinéraire est temporairement indisponible. Réessayez plus tard.';

  @override
  String get pleaseSetUpPINFirst => 'Configurez d\'abord votre PIN';

  @override
  String connectingToDevice(String device) {
    return 'Connexion à $device...';
  }

  @override
  String get failedToRetrieveWalletData =>
      'Impossible de récupérer les données du portefeuille.';

  @override
  String get enterPINOnJadeDevice => 'Saisissez votre PIN sur le Jade...';

  @override
  String get orderCancelled => 'Ordre annulé';

  @override
  String get cannotSellTokenUnavailable =>
      'Vente impossible : ID du jeton indisponible';

  @override
  String soldShares(String shares, String outcome) {
    return '$shares parts de $outcome vendues';
  }

  @override
  String get loadingAccount => 'Chargement de votre compte...';

  @override
  String get outcomeNotAvailable => 'Cette issue n\'est pas encore disponible.';

  @override
  String orderPlaced(String shares, String outcome) {
    return 'Ordre passé : $shares parts de $outcome';
  }

  @override
  String get tradingUnavailableRegion =>
      'Ce service est restreint dans la région où semble se trouver votre connexion internet. Si vous n\'êtes pas là-bas, vérifiez vos réglages VPN.';

  @override
  String get ohlcOpen => 'Ouv. : ';

  @override
  String get ohlcHigh => 'Haut : ';

  @override
  String get ohlcLow => 'Bas : ';

  @override
  String get ohlcClose => 'Clôt. : ';

  @override
  String get ok => 'OK';

  @override
  String get betaSurveyTitle => 'Parlez-nous un peu de vous';

  @override
  String get betaSurveySubtitle =>
      'Cela nous aide à adapter Kute à des personnes comme vous. Entièrement facultatif.';

  @override
  String get betaSurveyGender => 'GENRE';

  @override
  String get betaSurveyMale => 'Homme';

  @override
  String get betaSurveyFemale => 'Femme';

  @override
  String get betaSurveyAge => 'TRANCHE D\'ÂGE';

  @override
  String get betaSurveyContinue => 'Continuer';

  @override
  String get betaSurveySkip => 'Passer cette étape';

  @override
  String cashAppMinPerOrder(String amount) {
    return 'Le minimum est de $amount par commande.';
  }

  @override
  String cashAppMaxPerOrder(String amount) {
    return 'Le maximum est de $amount par commande.';
  }

  @override
  String get cashAppWaitingPayment => 'En attente de votre paiement';

  @override
  String get cashAppScanInvoice =>
      'Ou scannez la facture avec n\'importe quel portefeuille Lightning.';

  @override
  String get cashAppCopyInvoice => 'Copier la facture';

  @override
  String get cashAppInvoiceCopied => 'Facture copiée';

  @override
  String get cashAppWaitingForApp => 'En attente de Cash App';

  @override
  String get cashAppOpenAgain => 'Rouvrir Cash App';

  @override
  String get cashAppRefundNote =>
      'Si vous avez déjà payé, le montant sera remboursé.';

  @override
  String get cashAppPaymentWindowEnded => 'Délai de paiement écoulé';

  @override
  String get cashAppPaymentWindowEndedChecking =>
      'Délai de paiement écoulé. Vérification du statut final.';

  @override
  String get cashAppCheckStatus => 'Vérifier le statut';

  @override
  String get cashAppCreateNewPurchase => 'Nouvel achat';

  @override
  String get cashAppPreviousPurchaseTracked =>
      'L\'achat précédent reste dans Activité. Tout paiement déjà envoyé sera toujours suivi.';

  @override
  String get cashAppCancelPurchase => 'Annuler l\'achat';

  @override
  String get cashAppCancelPurchaseTitle => 'Annuler cet achat ?';

  @override
  String get cashAppCancelPurchaseBody =>
      'La facture est retirée d\'Activité et plus rien n\'en est attendu. N\'annulez que si vous n\'avez pas envoyé le paiement dans Cash App. Un paiement déjà envoyé arrivera quand même.';

  @override
  String get cashAppKeepPurchase => 'Garder';

  @override
  String get cashAppPurchaseCancelled => 'Achat annulé';

  @override
  String get cashAppInvoice => 'Facture Cash App';

  @override
  String get cashAppBitcoinPurchased => 'Bitcoin acheté';

  @override
  String get cashAppDollarsPurchased => 'Dollars achetés';

  @override
  String coldWalletAddressUnavailable(String name) {
    return 'Impossible d\'obtenir une adresse de réception pour $name. Réessayez.';
  }

  @override
  String get openCashApp => 'Ouvrir Cash App';

  @override
  String get purchaseProcessing => 'Traitement de votre achat...';

  @override
  String get purchaseFailed => 'Échec de l\'achat';

  @override
  String get tryAgain => 'Réessayer';

  @override
  String get shareLink => 'Partager';

  @override
  String get deletePayLink => 'Supprimer';

  @override
  String get receiveInto => 'Recevoir sur';

  @override
  String get receiveScanOrShareSubtitle =>
      'Scannez ou partagez ce code pour être payé.';

  @override
  String get receiveSyncingWalletCaption =>
      'Synchronisation de votre portefeuille. L\'adresse va apparaître dans un instant.';

  @override
  String get receiveBeneficiary => 'Bénéficiaire';

  @override
  String get receiveFailedToGetRate => 'Impossible d\'obtenir le taux';

  @override
  String get receiveNetworkErrorTapToRetry =>
      'Erreur réseau. Appuyez pour réessayer.';

  @override
  String get receiveUsdcWalletNotReady =>
      'Votre compte Prédictions est encore en cours de configuration. Réessayez dans un instant.';

  @override
  String get receiveConnectionFailed => 'Échec de la connexion.';

  @override
  String get receiveAuthenticationFailed => 'Échec de l\'authentification.';

  @override
  String get receiveFailedToVerifyAddressOnJade =>
      'Impossible de vérifier l\'adresse sur Jade.';

  @override
  String get receivePickANewHandle =>
      'Choisissez un nouvel identifiant que l\'on utilisera pour vous payer.';

  @override
  String get receiveQrFormatUnified => 'Unifié';

  @override
  String get receiveQrFormatBitcoinOnly => 'Bitcoin uniquement';

  @override
  String get receiveQrFormatLightningOnly => 'Lightning uniquement';

  @override
  String get receiveQrCodeLabel => 'QR code';

  @override
  String get receiveCopyAndPaste => 'Copier-coller';

  @override
  String get receiveSigningCancelledOrFailed =>
      'La signature a été annulée ou a échoué.';

  @override
  String get receiveVerifyDetailsMatchDevice =>
      'Vérifiez que ces détails correspondent à ce qu\'affiche votre appareil.';

  @override
  String receiveSendingBitcoinTo(String amount, String unit, String address) {
    return 'Envoi de $amount $unit de Bitcoin à $address';
  }

  @override
  String get receiveUsingQrPinUnlockJade =>
      'PIN par QR ? Déverrouillez d\'abord votre Jade ici';

  @override
  String get receiveConnecting => 'Connexion...';

  @override
  String get receiveVerifyOnJadeScreenBeforeConfirming =>
      'Vérifiez l\'adresse et le montant sur l\'écran de votre Jade avant de confirmer.';

  @override
  String get receiveVerifyOnLedgerScreenBeforeConfirming =>
      'Vérifiez l\'adresse et le montant sur l\'écran de votre Ledger avant de confirmer.';

  @override
  String get receiveWithdrawalNoBalance =>
      'Cette demande de retrait n\'a aucun solde disponible.';

  @override
  String get receiveLightningWithdrawal => 'Retrait Lightning';

  @override
  String get receiveWithdrawalLinkAlreadyUsed =>
      'Ce lien de retrait a déjà été utilisé.';

  @override
  String get receiveWithdrawalLinkExpired => 'Ce lien de retrait a expiré.';

  @override
  String get receiveWithdrawalServiceUnreachable =>
      'Impossible de joindre le service de retrait. Vérifiez votre connexion et réessayez.';

  @override
  String get receiveNoQrCodeFoundInImage =>
      'Aucun QR code trouvé dans cette image.';

  @override
  String get receiveCameraUnavailable => 'Appareil photo indisponible';

  @override
  String get receiveProcessing => 'Traitement...';

  @override
  String get receiveGallery => 'Galerie';

  @override
  String get walletsSpendingAccountSection => 'Compte de dépenses';

  @override
  String get walletsHardwareWalletsSection => 'Portefeuilles matériels';

  @override
  String get walletsWatchAnAddressSection => 'Suivre une adresse';

  @override
  String get walletsBank => 'Banque';

  @override
  String get walletsBankConnectionsComingSoon =>
      'Connexions bancaires. Bientôt disponible.';

  @override
  String get walletsExchange => 'Plateforme d\'échange';

  @override
  String get walletsExchangeImportComingSoon =>
      'Import depuis une plateforme. Bientôt disponible.';

  @override
  String get walletsWalletConnect => 'WalletConnect';

  @override
  String get walletsWalletConnectComingSoon =>
      'WalletConnect. Bientôt disponible.';

  @override
  String get walletsNostrWalletConnect => 'Nostr Wallet Connect';

  @override
  String get walletsNostrWalletConnectComingSoon =>
      'Nostr Wallet Connect. Bientôt disponible.';

  @override
  String get walletsSoon => 'Bientôt';

  @override
  String walletsCouldntConnectToDevice(String device) {
    return 'Impossible de se connecter à votre $device.';
  }

  @override
  String get walletsConnectionFailed => 'Échec de la connexion';

  @override
  String get walletsAuthenticationFailed => 'Échec de l\'authentification';

  @override
  String get walletsJadeUnlockExportXpub =>
      'Déverrouillez votre Jade et allez dans Options > Wallet > Export Xpub.';

  @override
  String get walletsUsingQrPinUnlockJade =>
      'PIN par QR ? Déverrouillez d\'abord votre Jade ici';

  @override
  String get walletsJadeQrAppearScan =>
      'Un QR code va s\'afficher sur l\'écran du Jade. Appuyez ci-dessous pour le scanner.';

  @override
  String walletsNavigateExportXpubQr(String device) {
    return 'Sur votre $device, allez dans Export Xpub et affichez le QR code.';
  }

  @override
  String get walletsTapToScanQrFromDevice =>
      'Appuyez ci-dessous pour scanner le QR code de votre appareil.';

  @override
  String get walletsTurnOnJadeBluetoothEnabled =>
      'Allumez votre Jade et vérifiez que le Bluetooth est activé.';

  @override
  String get walletsTapConnectEnterPinJade =>
      'Appuyez ci-dessous pour vous connecter. Saisissez votre PIN quand le Jade le demande.';

  @override
  String get walletsCloseLedgerLiveCompletely =>
      'Fermez complètement Ledger Live sur votre ordinateur et votre téléphone.';

  @override
  String get walletsTurnOnUnlockLedger =>
      'Allumez et déverrouillez votre Ledger.';

  @override
  String get walletsAdvanced => 'Avancé';

  @override
  String get walletsAddressType => 'Type d\'adresse';

  @override
  String get walletsAddressTypeHelper =>
      'La plupart des portefeuilles récents utilisent Native SegWit. Ne changez ce réglage que si votre appareil vous le demande.';

  @override
  String get walletsDerivationPath => 'Chemin de dérivation';

  @override
  String get walletsUsingCustomPathWarning =>
      'Chemin personnalisé. Assurez-vous qu\'il correspond à votre portefeuille matériel.';

  @override
  String get walletsConnect => 'Connecter';

  @override
  String get walletsImportXpubExplainer =>
      'Connectez votre appareil pour importer sa clé publique. Kute peut afficher les soldes et recevoir des fonds tandis que vos clés restent sur l\'appareil.';

  @override
  String get walletsInvalidKeyHint =>
      'Cela ne ressemble pas encore à une clé publique valide';

  @override
  String get walletsInvalidAddressHint =>
      'Cela ne ressemble pas encore à une adresse Bitcoin valide';

  @override
  String get walletsOtherWaysToImport => 'Autres façons d\'importer';

  @override
  String get walletsFixTurnOnJadeUnlockPin =>
      'Allumez votre Jade et déverrouillez-le avec votre PIN.';

  @override
  String get walletsFixBluetoothOnBothDevices =>
      'Vérifiez que le Bluetooth est activé sur les deux appareils.';

  @override
  String get walletsFixKeepJadeClose =>
      'Gardez le Jade près de votre téléphone.';

  @override
  String get walletsFixCloseLedgerLive =>
      'Fermez Ledger Live sur votre ordinateur et votre téléphone.';

  @override
  String get walletsFixUnlockLedgerOpenBitcoinApp =>
      'Déverrouillez votre Ledger et ouvrez l\'app Bitcoin.';

  @override
  String get walletsTryAgain => 'Réessayer';

  @override
  String get walletsSupportedModels => 'Modèles compatibles';

  @override
  String walletsExportWalletToFile(String device) {
    return 'Sur votre $device, exportez votre portefeuille dans un fichier (carte SD ou stockage).';
  }

  @override
  String get walletsTapToImportFile =>
      'Appuyez ci-dessous pour importer le fichier.';

  @override
  String get walletsTrackedAddress => 'Adresse suivie';

  @override
  String get walletsNoRecoveryPhraseStored =>
      'Aucune phrase de récupération enregistrée pour ce portefeuille.';

  @override
  String get walletsNoAddressStored =>
      'Aucune adresse enregistrée pour ce portefeuille.';

  @override
  String get walletsSafeToShareViewOnly =>
      'Peut être partagé sans risque. Toute personne qui l\'a peut voir le solde et l\'historique de ce portefeuille, mais ne peut rien dépenser.';

  @override
  String get walletsNoXpubStored =>
      'Aucune xpub enregistrée pour ce portefeuille.';

  @override
  String get walletsXpubSafeToShare =>
      'Peut être partagée sans risque avec des apps en lecture seule. Ne donne pas accès aux dépenses.';

  @override
  String get accountName => 'Nom du compte';

  @override
  String get walletsCheckingYourDevice => 'Vérification de votre appareil…';

  @override
  String get walletsNotAvailableOnDevice => 'Non disponible sur cet appareil.';

  @override
  String get walletsNoRecoveryPhraseToManage =>
      'Aucune phrase de récupération à gérer.';

  @override
  String get walletsWriteDown12WordsInstead =>
      'Vous noterez plutôt une phrase de récupération de 12 mots.';

  @override
  String get walletsShown12WordsWarning =>
      'Une phrase de récupération de 12 mots va s\'afficher. Toute personne qui la possède peut accéder à votre portefeuille. Notez-la dans un endroit sûr.';

  @override
  String walletsShareCodeEarnDescription(String rate) {
    return 'Partagez votre code et gagnez jusqu\'à $rate de ce que Kute perçoit sur les amis que vous invitez.';
  }

  @override
  String get walletsShareCodeEarnDescriptionNoRate =>
      'Partagez votre code et gagnez une part de ce que Kute perçoit sur les amis que vous invitez.';

  @override
  String walletsShareTextWithLink(String link, String discount) {
    return 'J\'utilise Kute. Inscris-toi avec mon lien et obtiens $discount de réduction sur les frais Kute : $link';
  }

  @override
  String walletsShareTextWithLinkNoDiscount(String link) {
    return 'J\'utilise Kute. Inscris-toi avec mon lien : $link';
  }

  @override
  String walletsShareTextWithCodeNoDiscount(String code) {
    return 'J\'utilise Kute. Inscris-toi avec mon code $code.';
  }

  @override
  String walletsShareTextWithCode(String code, String discount) {
    return 'J\'utilise Kute. Inscris-toi avec mon code $code et obtiens $discount de réduction sur les frais Kute.';
  }

  @override
  String walletsConfirmFriendInvite(String discount) {
    return 'Confirmez l\'invitation de votre ami pour obtenir $discount de réduction sur les frais Kute.';
  }

  @override
  String get walletsConfirmFriendInviteNoDiscount =>
      'Confirmez l\'invitation de votre ami.';

  @override
  String walletsEnterFriendCodeDescription(String discount) {
    return 'Si un ami vous a invité, saisissez son code pour obtenir $discount de réduction sur les frais Kute.';
  }

  @override
  String get walletsEnterFriendCodeDescriptionNoDiscount =>
      'Si un ami vous a invité, saisissez son code.';

  @override
  String get accountInviteFriendsEarnShare =>
      'Invitez des amis et gagnez une part de ce que Kute perçoit sur eux.';

  @override
  String get accountCouldntLoadEarnData =>
      'Impossible de charger vos données Gagner';

  @override
  String get accountTryAgain => 'Réessayer';

  @override
  String get accountCopyLink => 'Copier le lien';

  @override
  String get accountLinkCopied => 'Lien copié';

  @override
  String get accountCodeCopied => 'Code copié';

  @override
  String accountShareTextWithLink(String link, String discount) {
    return 'J\'utilise Kute. Inscris-toi avec mon lien et obtiens $discount de réduction sur les frais Kute : $link';
  }

  @override
  String accountShareTextWithCode(String code, String discount) {
    return 'J\'utilise Kute. Inscris-toi avec mon code $code et obtiens $discount de réduction sur les frais Kute.';
  }

  @override
  String get accountPendingPayout => 'Paiement en attente';

  @override
  String get accountPaidToDate => 'Versé à ce jour';

  @override
  String get accountEarnings => 'Gains';

  @override
  String get accountNotEnoughDataYet => 'Pas encore assez de données';

  @override
  String accountDaysAbbrev(int days) {
    return '$days j';
  }

  @override
  String accountRuleEarningsStep(String rate, int count) {
    return '$rate à partir de $count amis';
  }

  @override
  String accountRuleFriendDiscount(String discount) {
    return 'Vos amis ont $discount de réduction sur les frais Kute tant qu\'ils sont avec vous.';
  }

  @override
  String referralHeroTitle(String rate) {
    return 'Gagnez $rate des frais de vos amis';
  }

  @override
  String referralHeroLine(String discount) {
    return 'Ils ont $discount de réduction sur les frais Kute';
  }

  @override
  String get referralShareInvite => 'Partager l\'invitation';

  @override
  String get referralFriendsJoined => 'Amis inscrits';

  @override
  String get referralYourRate => 'Votre taux';

  @override
  String get referralTopRate => 'Vous êtes au taux maximum';

  @override
  String referralTierFriends(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count amis',
      one: '1 ami',
    );
    return '$_temp0';
  }

  @override
  String get referralStepShare => 'Partagez votre lien';

  @override
  String get referralStepShareLine =>
      'Envoyez votre lien ou votre code à vos amis.';

  @override
  String get referralStepJoin => 'Ils s\'inscrivent et échangent';

  @override
  String referralStepEarn(String rate) {
    return 'Vous gagnez $rate de leurs frais';
  }

  @override
  String get accountPayments => 'Paiements';

  @override
  String get accountYourFriends => 'Vos amis';

  @override
  String accountUserNumber(int number) {
    return 'Utilisateur n°$number';
  }

  @override
  String get accountGotAFriendsCode => 'Vous avez le code d\'un ami ?';

  @override
  String accountEnterFriendCode(String discount) {
    return 'Saisissez-le pour créditer votre ami et obtenir $discount de réduction sur les frais Kute.';
  }

  @override
  String get accountEnterFriendCodeNoDiscount =>
      'Saisissez-le pour créditer votre ami.';

  @override
  String get accountCodeHint => 'CODE';

  @override
  String get accountApplyCode => 'Appliquer le code';

  @override
  String accountCodeApplied(String discount) {
    return 'Code appliqué. Vous avez maintenant $discount de réduction sur les frais Kute.';
  }

  @override
  String get accountCodeAppliedNoDiscount => 'Code appliqué.';

  @override
  String get accountCodeDoesntExist => 'Ce code n\'existe pas.';

  @override
  String get accountFriendCodeAlreadySet => 'Vous avez déjà un code ami.';

  @override
  String get accountCodeEntryClosed =>
      'La saisie de code est fermée après 7 jours.';

  @override
  String get accountCantUseOwnCode =>
      'Vous ne pouvez pas utiliser votre propre code.';

  @override
  String get accountSomethingWentWrong => 'Un problème est survenu. Réessayez.';

  @override
  String get accountFollowSystemTheme => 'Suivre le thème du système';

  @override
  String get accountThemeMatchesDevice => 'Le thème suit votre appareil';

  @override
  String get accountPreparingExport => 'Préparation de l\'export...';

  @override
  String accountLoadingWallet(String walletName) {
    return 'Chargement de $walletName...';
  }

  @override
  String accountWalletNumber(int number) {
    return 'Portefeuille $number';
  }

  @override
  String get accountSats => 'Sats';

  @override
  String accountCouldntReachNode(String input) {
    return 'Impossible de joindre $input. Vérifiez l\'hôte et le port, ou choisissez un serveur prédéfini.';
  }

  @override
  String get accountWallet => 'Portefeuille';

  @override
  String get accountHardwareWallets => 'Portefeuilles matériels';

  @override
  String get accountWatchOnly => 'Lecture seule';

  @override
  String get accountOpenPositions => 'Positions ouvertes';

  @override
  String get accountSpendableBalance => 'Solde disponible';

  @override
  String get betCouldNotLoadTopic =>
      'Impossible de charger ce sujet. Tirez pour réessayer.';

  @override
  String get betNoOpenMarketsInTopic =>
      'Aucun marché ouvert dans ce sujet pour le moment.';

  @override
  String betMinimumBetIs(String amount) {
    return 'Le minimum est de $amount.';
  }

  @override
  String get betOrderTypeSpot => 'Spot';

  @override
  String get betOrderTypeLimit => 'Limite';

  @override
  String get betLimitPrice => 'Prix limite';

  @override
  String betMarketPrice(String price) {
    return 'Marché $price';
  }

  @override
  String get betLimitRestsOnBook =>
      'Peut être exécuté immédiatement à votre prix ou mieux. Les parts non exécutées restent dans Ordres ouverts jusqu\'à leur exécution ou annulation.';

  @override
  String betPlaceLimitCta(String price, String amount) {
    return 'Placer $amount en limite à $price';
  }

  @override
  String betPredictSide(String side, String amount) {
    return 'Placer $amount sur $side';
  }

  @override
  String betPredictAmount(String amount) {
    return 'Placer $amount';
  }

  @override
  String get betPredictionPlaced => 'Prédiction placée';

  @override
  String get betCouldNotPlacePrediction => 'Impossible de placer la prédiction';

  @override
  String get betFundsSafeRetryOrClose =>
      'Vos fonds sont en sécurité. Réessayez ou fermez. Rien n\'est bloqué.';

  @override
  String get betPlacingOrder => 'Passage de l\'ordre';

  @override
  String get betSendingBitcoin => 'Envoi des bitcoins';

  @override
  String get betContactingPolymarket => 'Connexion à Polymarket';

  @override
  String get betSwitchToSpendingWallet =>
      'Passez à votre portefeuille de dépenses';

  @override
  String get betAddSpendingWallet => 'Ajouter un portefeuille de dépenses';

  @override
  String get betSigningOnlyCantPlaceOrders =>
      'Les prédictions se placent depuis votre portefeuille de dépenses. Votre compte actuel sert uniquement à signer et ne peut pas passer d\'ordres.';

  @override
  String get betNeedSpendingWallet =>
      'Il vous faut un portefeuille de dépenses pour placer des prédictions. Les comptes matériels, en lecture seule et suivis ne peuvent pas signer d\'ordres.';

  @override
  String get betSwitchWallet => 'Changer de portefeuille';

  @override
  String get betCreateSpendingWallet => 'Créer un portefeuille de dépenses';

  @override
  String betYesPrice(String price) {
    return 'Oui $price';
  }

  @override
  String betNoPrice(String price) {
    return 'Non $price';
  }

  @override
  String get betPlacingOrderEllipsis => 'Passage de l\'ordre...';

  @override
  String get betCurrentValue => 'Valeur actuelle';

  @override
  String betPercentChance(String percent) {
    return '$percent % de chances';
  }

  @override
  String get betShares => 'Parts';

  @override
  String get betInvested => 'Investi';

  @override
  String betEndsDate(String date) {
    return 'Fin le $date';
  }

  @override
  String get betNoHistoryYet => 'Pas encore d\'historique';

  @override
  String get betClosingConditions => 'Conditions de clôture';

  @override
  String get betMarketCategory => 'Marché';

  @override
  String get betLiveUpper => 'EN DIRECT';

  @override
  String get betVersus => 'vs';

  @override
  String get betEndsIn => 'Fin dans';

  @override
  String get betYesChance => 'Chances de Oui';

  @override
  String get betAwaitingLiquidity => 'Pas encore ouvert';

  @override
  String get betNoPricesYet => 'Pas encore de prix';

  @override
  String get betTapMarketToPredict => 'Appuyez sur un marché pour prédire';

  @override
  String get betMarketsSuffix => 'marchés';

  @override
  String get betNo => 'Non';

  @override
  String get betDraw => 'Match nul';

  @override
  String get bet24hVolume => 'Volume 24 h';

  @override
  String get betTotalVolume => 'Volume total';

  @override
  String get betLiquidity => 'Liquidité';

  @override
  String get betMarketInfo => 'Infos du marché';

  @override
  String get betLivestream => 'Direct';

  @override
  String get betAbout => 'À propos';

  @override
  String get betResolution => 'Résolution';

  @override
  String get betMarketCreated => 'Marché créé';

  @override
  String get betTradingIsOpen => 'Le marché est ouvert';

  @override
  String get betTradingActive => 'Marché actif';

  @override
  String get betBuyAndSellShares => 'Achetez et vendez des parts';

  @override
  String get betMarketCloses => 'Clôture du marché';

  @override
  String get betDateTbd => 'Date à définir';

  @override
  String get betWinnersPaid => 'Gagnants payés 1,00 \$ par part';

  @override
  String get betGroupMoneyline => 'Vainqueur';

  @override
  String get betGroupSpread => 'Handicap';

  @override
  String get betGroupTotals => 'Plus/Moins';

  @override
  String get betGroupProps => 'Autres prédictions';

  @override
  String get betGroupOther => 'Autre';

  @override
  String betLimitSellPlaced(String price) {
    return 'Vente limite envoyée à $price. Suivez les parts non exécutées dans Ordres ouverts.';
  }

  @override
  String get betPositionSold => 'Position vendue';

  @override
  String get betCouldNotSell => 'Vente impossible';

  @override
  String get betSharesSafeRetryOrClose =>
      'Vos parts sont en sécurité. Réessayez ou fermez. Rien n\'est bloqué.';

  @override
  String get betSellAt => 'Vendre à';

  @override
  String betSharesCount(String count) {
    return '$count parts';
  }

  @override
  String betAvgNowPrice(String avg, String now) {
    return 'Moy. $avg  ·  Actuel $now';
  }

  @override
  String get betSellingEllipsis => 'Vente...';

  @override
  String betPlaceLimitAtPrice(String price) {
    return 'Vendre à $price · limite';
  }

  @override
  String get betPlaceLimit => 'Définir un prix limite';

  @override
  String get sellNow => 'Vendre maintenant';

  @override
  String get betPositionCleared => 'Position soldée';

  @override
  String get predictDustSellError =>
      'Plus personne n\'achète cette issue. Elle s\'échange à environ 0 \$, ces parts ne peuvent donc pas être vendues. Une fois le marché résolu, vous pourrez solder la position.';

  @override
  String get betAlreadyClaimedRefreshing => 'Déjà récupéré. Actualisation…';

  @override
  String get betClaimNothingHeld =>
      'Déjà vendue ou récupérée. Il ne reste rien à récupérer sur cette prédiction.';

  @override
  String betClaimResultRecording(String amount) {
    return 'Polymarket enregistre encore ce résultat. Vos $amount seront récupérables dans quelques minutes.';
  }

  @override
  String get betNoPayout => 'Aucun gain';

  @override
  String betClaimAmount(String amount) {
    return 'Récupérer $amount';
  }

  @override
  String get betClearPosition => 'Solder la position';

  @override
  String get betOpenOrders => 'Ordres ouverts';

  @override
  String get betLoadingEllipsis => 'Chargement…';

  @override
  String get betNoRestingOrders =>
      'Aucun ordre en attente.\nVos ordres limites apparaissent ici.';

  @override
  String get betCouldNotCancel => 'Annulation impossible. Réessayez.';

  @override
  String get betBuyUpper => 'ACHAT';

  @override
  String get betSellUpper => 'VENTE';

  @override
  String get betOrder => 'Ordre';

  @override
  String get betLimitPending => 'Limite · en attente';

  @override
  String betExecutesAt(String price) {
    return 'S\'exécute à $price';
  }

  @override
  String betBuysWhenPriceDrops(String price) {
    return 'Achète quand le prix descend à $price';
  }

  @override
  String betBuysWhenPriceReaches(String price) {
    return 'Achète quand le prix atteint $price';
  }

  @override
  String betSellsWhenPriceRises(String price) {
    return 'Vend quand le prix monte à $price';
  }

  @override
  String betSellsWhenPriceReaches(String price) {
    return 'Vend quand le prix atteint $price';
  }

  @override
  String betBuySharesCost(String count, String cost) {
    return 'Acheter $count parts · $cost';
  }

  @override
  String betSellSharesCost(String count, String cost) {
    return 'Vendre $count parts · $cost';
  }

  @override
  String betPercentFilled(String percent) {
    return '$percent % exécuté, partiellement apparié';
  }

  @override
  String get betRestingBuyNote =>
      'En attente dans le carnet. Il n\'apparaîtra pas dans vos positions avant d\'être exécuté.';

  @override
  String get betRestingSellNote =>
      'En attente dans le carnet. Vos parts restent bloquées jusqu\'à l\'exécution.';

  @override
  String get betRoutingToBitcoinWallet =>
      'Transfert vers votre portefeuille Bitcoin…';

  @override
  String betEndsCountdown(String time) {
    return 'FIN $time';
  }

  @override
  String get depositToPickerTitle => 'Déposer sur';

  @override
  String get depositPickHowYouWantToPay => 'Choisissez comment payer.';

  @override
  String get homeNavConversionStarted => 'Conversion lancée';

  @override
  String get sendBitcoinLightningOrSparkAddressHint =>
      'Adresse Bitcoin, Lightning ou Spark';

  @override
  String get sendAutoSwapFromBitcoin => 'Depuis votre Bitcoin';

  @override
  String get sendAddressNotIdentified => 'Adresse non identifiée';

  @override
  String get sendChooseANetworkFromTheSheetToContinue =>
      'Choisissez un réseau dans la liste pour continuer';

  @override
  String get sendOtherCrypto => 'Autre crypto';

  @override
  String sendFeeTimeTotal(String time, String total) {
    return '$time  ·  ₿$total';
  }

  @override
  String get sendWhereShouldTheMoneyLand => 'Où doit arriver l\'argent ?';

  @override
  String get sendWalletChangedMidPrepare =>
      'Le portefeuille a changé pendant la préparation. Appuyez sur Réessayer pour reconstruire avec le portefeuille actuel.';

  @override
  String get sendAmountBelowNetworkMinimumOnChain =>
      'Ce montant est inférieur au minimum du réseau pour une transaction on-chain. Essayez un montant plus élevé ou des frais plus bas.';

  @override
  String get sendNotEnoughBalanceCoverFee =>
      'Solde insuffisant pour couvrir le montant plus les frais de réseau. Baissez le montant, ou appuyez sur 100 % pour tout envoyer.';

  @override
  String get sendFeeChangedTryAgain =>
      'Les frais de réseau ont changé depuis votre vérification. Rien n\'a quitté votre portefeuille. Réessayez pour voir le nouveau montant.';

  @override
  String get sendTheDestinationAddressIsInvalid =>
      'L\'adresse de destination est invalide.';

  @override
  String get sendWalletCantSignLightningDestinationPicker =>
      'Ce portefeuille envoie du Bitcoin on-chain. Passez à votre portefeuille de dépenses pour payer en Lightning.';

  @override
  String get sendFromPickerTitle => 'Envoyer depuis';

  @override
  String get sendHowMuchBitcoin => 'Combien de Bitcoin ?';

  @override
  String get sendHowMuch => 'Combien ?';

  @override
  String get sendWhereShouldItLand => 'Où doit-il arriver ?';

  @override
  String get sendReview => 'Vérifier';

  @override
  String get sendConfirmTheDetails => 'Confirmez les détails.';

  @override
  String get sendSign => 'Signer';

  @override
  String get sendSignTheTransactionOnYourDevice =>
      'Signez la transaction sur votre appareil.';

  @override
  String get sendCalculatingEllipsis => 'Calcul…';

  @override
  String sendLiveQuoteProvider(String provider) {
    return 'Cotation en direct · $provider';
  }

  @override
  String sendLiveQuoteProviderWithFee(String provider, String fee) {
    return 'Cotation en direct · $provider · $fee de frais';
  }

  @override
  String sendAvailableBalanceSubtitle(String balance) {
    return 'Disponible · $balance';
  }

  @override
  String get sendEstimatedTime => 'Délai estimé';

  @override
  String get sendNetworkSpeed => 'Vitesse du réseau';

  @override
  String sendNeedHaveBalance(String needed, String available) {
    return 'Requis ₿$needed · disponible ₿$available';
  }

  @override
  String get sendAmountTooSmallForOnChainSend =>
      'Montant trop faible pour un envoi on-chain. Augmentez le montant.';

  @override
  String get sendAmountBelowNetworkMinimum =>
      'Le montant est inférieur au minimum du réseau. Augmentez le montant.';

  @override
  String get sendDestinationAddressIsInvalid =>
      'Adresse de destination invalide.';

  @override
  String sendFeeSatsWithFiat(String sats, String fiat) {
    return '$sats sats · $fiat';
  }

  @override
  String get sendRoutingFee => 'Frais de routage';

  @override
  String get sendPaymentRequestOnlySupportsLightning =>
      'Cette demande de paiement accepte uniquement Lightning. Passez à un portefeuille compatible Lightning pour payer.';

  @override
  String get sendPasteBitcoinAddress => 'Coller une adresse Bitcoin';

  @override
  String get sendPasteAddressOrLightning => 'Coller une adresse ou @lightning';

  @override
  String get sendWalletCantSignLightningOtherNetwork =>
      'Ce portefeuille envoie du Bitcoin on-chain. Passez à votre portefeuille de dépenses pour payer en Lightning.';

  @override
  String get sendSendingEllipsis => 'Envoi…';

  @override
  String get sendFundsLeaveYourWalletImmediately =>
      'Les fonds quittent votre portefeuille immédiatement';

  @override
  String get sendBuildingUnsignedTransaction =>
      'Création de la transaction non signée…';

  @override
  String get sendCouldntPrepareTheTransaction =>
      'Impossible de préparer la transaction';

  @override
  String get sendUnknownError => 'Erreur inconnue';

  @override
  String get sendSendFailed => 'Échec de l\'envoi';

  @override
  String get sendReadyToSend => 'Prêt à envoyer';

  @override
  String get sendSteps => 'Étapes';

  @override
  String get sendProgress => 'Progression';

  @override
  String get sendDontCloseTheAppWhileThisFinishes =>
      'Ne fermez pas l\'app pendant que cela se termine.';

  @override
  String get activityTracked => 'Suivi';

  @override
  String get activitySignerDevices => 'Appareils de signature';

  @override
  String get activityNoAccountsMatchAction =>
      'Aucun compte ne correspond à cette action.';

  @override
  String get activityUtxos => 'Pièces';

  @override
  String get activityBitcoinWaiting => 'Bitcoin en attente';

  @override
  String get activityTapToAddToWallet => 'Appuyez pour ajouter au portefeuille';

  @override
  String get activityDepositWaiting => 'Dépôt en attente';

  @override
  String get activityTapToAddToBalance =>
      'Appuyez pour l\'ajouter à votre solde';

  @override
  String get activityAddingToBalance => 'Ajout à votre solde…';

  @override
  String depositStatusConfirming(String current) {
    return 'Confirmation · $current sur 3';
  }

  @override
  String get depositStatusWaitingFee => 'En attente de frais plus bas';

  @override
  String get depositStatusFailed => 'Pas encore ajouté';

  @override
  String get depositAutoAfterConfirmations =>
      'Ajouté automatiquement, souvent en quelques minutes et au plus tard après 3 confirmations. Dès la première confirmation, vous pourrez peut-être le réclamer plus tôt, moyennant des frais.';

  @override
  String get activityClaimNowAvailable => 'Réclamable maintenant';

  @override
  String get depositReasonFeeHigh =>
      'Les frais pour l\'ajouter maintenant sont inhabituellement élevés. Il est ajouté automatiquement dès qu\'ils baissent, ou vous pouvez le récupérer maintenant.';

  @override
  String get depositReasonFailed =>
      'Il n\'a pas encore pu être ajouté. Réessayez.';

  @override
  String depositClaimNowFee(String fee) {
    return 'Récupérer maintenant · $fee de frais';
  }

  @override
  String get depositFeeToClaimNow => 'Frais pour récupérer maintenant';

  @override
  String get depositWaitForLowerFee => 'Attendre des frais plus bas';

  @override
  String depositHomeWaiting(String amount) {
    return '$amount attend d\'être ajouté à votre solde';
  }

  @override
  String stepUpReasonClaimDeposit(String fee) {
    return 'Confirmer des frais jusqu\'à $fee';
  }

  @override
  String get depositClaimFailedTitle => 'Impossible d\'ajouter vos bitcoins';

  @override
  String get activityAddToWallet => 'Ajouter au portefeuille';

  @override
  String get activityArriving => 'En cours d\'arrivée';

  @override
  String activityConfirmationsOfThree(String current) {
    return '$current confirmation(s) sur 3';
  }

  @override
  String activityReadyAfterConfirmations(String current) {
    return '$current confirmation(s) sur 3. Vos bitcoins sont utilisables à la troisième, souvent avant.';
  }

  @override
  String get activityFeeLimit => 'Limite de frais';

  @override
  String activityUpToAmount(String amount) {
    return 'Jusqu\'à $amount';
  }

  @override
  String get activityFeeQuotedWhenAdded => 'Coté lors de l\'ajout';

  @override
  String get activityBitcoinAdded => 'Bitcoin ajouté à votre portefeuille';

  @override
  String get activityBitcoinAddedPending =>
      'L\'affichage dans votre solde peut prendre quelques minutes.';

  @override
  String depositAddFeeAboveLimit(String amount) {
    return 'L\'ajout de ces bitcoins nécessite des frais de réseau de $amount, au-dessus de votre limite. Augmentez la limite dans Avancé et réessayez.';
  }

  @override
  String get receiveMoreOptions => 'Plus d\'options';

  @override
  String get investingTrailingStop => 'Stop suiveur';

  @override
  String get receiveCreateRequest => 'Créer une demande';

  @override
  String get receiveSendUsdcOnPolygonAutoConvert =>
      'Envoyez des USDC sur Polygon. Ils sont convertis en bitcoin à leur arrivée.';

  @override
  String get receiveSendUsdcOnPolygon => 'Envoyez des USDC sur Polygon.';

  @override
  String get receiveBridgedUsdcAccepted =>
      'Les USDC bridgés (USDC.e) sont aussi acceptés.';

  @override
  String get activityChangeOutput => 'Monnaie';

  @override
  String get activityNetworkFee => 'Frais de réseau';

  @override
  String get activityOtherOutputs => 'Autres';

  @override
  String get activityNeedsAttention => 'Action requise';

  @override
  String get activityStatusCode => 'Code de statut';

  @override
  String get activityNoLongerTracked => 'Plus suivi';

  @override
  String get activityLegacyOrderNote =>
      'Kute ne prend plus en charge ce prestataire, cet ordre n\'est donc plus mis à jour. Les détails montrent le dernier statut vu par Kute.';

  @override
  String get activityTrackExchange => 'Suivre cet échange';

  @override
  String get activityViewOnBlockchain => 'Voir sur la blockchain';

  @override
  String get searchIdlePrompt =>
      'Rechercher des transactions, Prédictions et Investir';

  @override
  String get searchInvestingMarket => 'Marché Investir';

  @override
  String get searchCryptoMarkets => 'Marchés crypto';

  @override
  String get activitySender => 'Expéditeur';

  @override
  String get depositAddFailed =>
      'Impossible d\'ajouter ces bitcoins à votre portefeuille. Réessayez.';

  @override
  String get receiveRequestFailed =>
      'Impossible de créer la demande de paiement. Réessayez.';

  @override
  String get receiveDepositAddressFailed =>
      'Impossible de créer une adresse de dépôt. Réessayez.';

  @override
  String get receiveOtherCoinsSpendingOnly =>
      'Les autres cryptos ne peuvent arriver que sur votre portefeuille de dépenses. Passez-y et réessayez.';

  @override
  String get receiveCoinNetworkUnavailable =>
      'Cette crypto et ce réseau ne sont pas encore disponibles pour les dépôts. Choisissez-en un autre.';

  @override
  String get activityStables => 'Stablecoins';

  @override
  String get activityBitcoinWallet => 'Portefeuille Bitcoin';

  @override
  String get activityNoBalancesYet => 'Aucun solde pour l\'instant';

  @override
  String activityUtxoCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pièces',
      one: '$count pièce',
    );
    return '$_temp0';
  }

  @override
  String get activityLiveLine => 'ligne en direct';

  @override
  String get activityToday => 'Aujourd\'hui';

  @override
  String get activityYesterday => 'Hier';

  @override
  String activityRowBought(String name) {
    return 'Acheté · $name';
  }

  @override
  String activityRowSold(String name) {
    return 'Vendu · $name';
  }

  @override
  String activityRowWon(String name) {
    return 'Gagné · $name';
  }

  @override
  String activityRowLost(String name) {
    return 'Perdu · $name';
  }

  @override
  String activityRowPrediction(String name) {
    return 'Prédiction · $name';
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
    return 'Réduit · $coin';
  }

  @override
  String activityRowLiquidated(String coin) {
    return 'Liquidé · $coin';
  }

  @override
  String activityRowTo(String name) {
    return 'vers $name';
  }

  @override
  String activityRowFrom(String name) {
    return 'depuis $name';
  }

  @override
  String get activityRowDeposit => 'Dépôt';

  @override
  String get activityRowWithdraw => 'Retrait';

  @override
  String get activityNoTransactionsYet => 'Aucune transaction pour l\'instant';

  @override
  String get activityDollar => 'Dollar';

  @override
  String get activityBlock => 'Bloc';

  @override
  String get activityTxHash => 'Hash Tx';

  @override
  String get activityOnChain => 'On-chain';

  @override
  String get activityAwaitingDeposit => 'En attente du dépôt';

  @override
  String get activityDepositReceived => 'Dépôt reçu';

  @override
  String get activityApproved => 'Approuvé';

  @override
  String get activityProcessingEllipsis => 'Traitement…';

  @override
  String get usdAccountTab => 'Dollars';

  @override
  String activityFromAmount(String amount) {
    return 'à partir de $amount';
  }

  @override
  String get activityUnclaimed => 'Non récupéré';

  @override
  String activitySwapLegs(String from, String to) {
    return '$from → $to';
  }

  @override
  String get activityYourWallet => 'Votre portefeuille';

  @override
  String get activityReference => 'Référence';

  @override
  String get activityDepositNetwork => 'Réseau de dépôt';

  @override
  String get activityReceiveNetwork => 'Réseau de réception';

  @override
  String get activityWithdrawalAddress => 'Adresse de retrait';

  @override
  String get activityExchangeId => 'ID de l\'échange';

  @override
  String get activityInvoicePaidByCashApp => 'Facture payée par Cash App';

  @override
  String get activityDeliveredTo => 'Livré à';

  @override
  String get activityRefundAddress => 'Adresse de remboursement';

  @override
  String get predictionsCryptoMarkets => 'Marchés crypto';

  @override
  String get activitySettling => 'Règlement en cours';

  @override
  String get activitySettled => 'Réglé';

  @override
  String activityAmountProfit(String amount) {
    return '$amount de gain';
  }

  @override
  String activityAmountLoss(String amount) {
    return '$amount de perte';
  }

  @override
  String get activitySharesLowercase => 'parts';

  @override
  String get activityTrade => 'Ordre';

  @override
  String get activityOutcome => 'Issue';

  @override
  String get activityBacked => 'Soutenu';

  @override
  String get activityProfit => 'Gain';

  @override
  String get activityLoss => 'Perte';

  @override
  String get activityValueThen => 'Valeur alors';

  @override
  String get activityChangeSince => 'Variation depuis';

  @override
  String get activityNerdData => 'Données techniques';

  @override
  String activityInputIndex(String index) {
    return 'Entrée n°$index';
  }

  @override
  String activityOutputIndex(String index) {
    return 'Sortie n°$index';
  }

  @override
  String get activityOnChainDeposit => 'Dépôt on-chain';

  @override
  String get predictOrderBookUnavailable => 'Carnet d\'ordres indisponible';

  @override
  String predictTradeYes(String price) {
    return 'Oui $price';
  }

  @override
  String predictTradeNo(String price) {
    return 'Non $price';
  }

  @override
  String get predictInfoTab => 'Infos';

  @override
  String get predictNewsTab => 'Actus';

  @override
  String get predictEndDate => 'Date de fin';

  @override
  String get predictTbd => 'À définir';

  @override
  String get predictPayoutPerShare => '1,00 \$ / part';

  @override
  String get predictJustNow => 'à l\'instant';

  @override
  String predictMinutesAgoShort(String minutes) {
    return 'il y a $minutes min';
  }

  @override
  String predictHoursAgoShort(String hours) {
    return 'il y a $hours h';
  }

  @override
  String predictDaysAgoShort(String days) {
    return 'il y a $days j';
  }

  @override
  String get predictNoCommentsYet => 'Aucun commentaire pour l\'instant';

  @override
  String get predictAnonymousUser => 'Anonyme';

  @override
  String get betPlacedJustNow => 'placée à l\'instant';

  @override
  String betPlacedMinutesAgo(int minutes) {
    return 'placée il y a $minutes min';
  }

  @override
  String betPlacedHoursAgo(int hours) {
    return 'placée il y a $hours h';
  }

  @override
  String betPlacedDaysAgo(int days) {
    return 'placée il y a $days j';
  }

  @override
  String get polyChartBought => 'Achat';

  @override
  String polyChartChangePast(String change, String span) {
    return '$change sur $span';
  }

  @override
  String get betTbd => 'À définir';

  @override
  String get betClosed => 'Clôturé';

  @override
  String get betNow => 'Maintenant';

  @override
  String get homeNavPredictionsWalletNotReadyYet =>
      'Portefeuille Prédictions pas encore prêt. Réessayez dans un instant.';

  @override
  String get homeNavPredictionsBalance => 'Solde Prédictions';

  @override
  String get homeNavMasterFingerprint => 'Empreinte principale';

  @override
  String get homeNavPasteYourHardwareWalletFingerprint =>
      'Collez l\'empreinte à 8 caractères de votre portefeuille matériel. Vous la trouverez dans les réglages ou le menu d\'identité de votre appareil.';

  @override
  String get homeNavDerivationPath => 'Chemin de dérivation';

  @override
  String get homeNavEnter8HexCharacters =>
      'Saisissez 8 caractères hexadécimaux';

  @override
  String get homeNavMustBeExactly8HexCharacters =>
      'Doit comporter exactement 8 caractères hexadécimaux (0-9, a-f)';

  @override
  String get homeNavBankAccount => 'Compte bancaire';

  @override
  String get homeNavPredictionsUnavailableHere =>
      'Prédictions indisponibles ici';

  @override
  String get hwScanningForDevices => 'Recherche d\'appareils...';

  @override
  String get hwNoDevicesFound => 'Aucun appareil trouvé';

  @override
  String hwDevicesFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count appareils trouvés',
      one: '$count appareil trouvé',
    );
    return '$_temp0';
  }

  @override
  String hwLookingForDevices(String brand) {
    return 'Recherche d\'appareils $brand...';
  }

  @override
  String hwNoBrandDevicesFound(String brand) {
    return 'Aucun appareil $brand trouvé';
  }

  @override
  String get hwMakeSureJadeOn =>
      'Vérifiez que votre Jade est allumé avec le Bluetooth activé.';

  @override
  String get hwMakeSureLedgerUnlocked =>
      'Vérifiez que votre Ledger est déverrouillé avec le Bluetooth activé.';

  @override
  String get hwJadeDevice => 'Appareil Jade';

  @override
  String get hwLedgerDevice => 'Appareil Ledger';

  @override
  String get hwUsb => 'USB';

  @override
  String get qrModeAnimated => 'Animé';

  @override
  String get qrModeStatic => 'Statique';

  @override
  String get qrSingleCode => 'QR code unique';

  @override
  String qrDensityBytes(int bytes) {
    return 'Densité : $bytes octets';
  }

  @override
  String qrFrameCount(int count) {
    return '$count QR codes';
  }

  @override
  String get milestones => 'Étapes';

  @override
  String get milestoneFirstSatTitle => 'Votre premier sat';

  @override
  String get milestoneFirstSatSubtitle =>
      'Vous avez reçu vos premiers bitcoins.';

  @override
  String get milestoneHundredKSatsTitle => '100k sats';

  @override
  String get milestoneHundredKSatsSubtitle =>
      'Votre solde a dépassé 100 000 sats.';

  @override
  String get milestoneOneMSatsTitle => '1M sats';

  @override
  String get milestoneOneMSatsSubtitle =>
      'Votre solde a dépassé 1 000 000 sats.';

  @override
  String get milestoneFirstLightningTitle => 'Premier paiement Lightning';

  @override
  String get milestoneFirstLightningSubtitle =>
      'Vous avez payé en Lightning pour la première fois.';

  @override
  String get milestoneFirstSavingsDepositTitle => 'Premier dépôt d\'épargne';

  @override
  String get milestoneFirstSavingsDepositSubtitle =>
      'Vous avez fait votre premier dépôt d\'épargne.';

  @override
  String get milestoneFirstPredictionTitle => 'Première prédiction';

  @override
  String get milestoneFirstPredictionSubtitle =>
      'Vous avez fait votre première prédiction.';

  @override
  String get milestoneFirstWinTitle => 'Première prédiction gagnante';

  @override
  String get milestoneFirstWinSubtitle =>
      'Votre première prédiction a été payée.';

  @override
  String get accountYourCode => 'Votre code';

  @override
  String get revealYourRecoveryPhrase =>
      'Afficher votre phrase de récupération';

  @override
  String get recoveryPhraseTitle => 'Phrase de récupération';

  @override
  String get writeTheseDown => 'Notez ces mots';

  @override
  String wordsInOrderWarning(int count) {
    return '$count mots dans l\'ordre. Toute personne qui les possède contrôle votre portefeuille.';
  }

  @override
  String get iHaveWrittenDownMyRecoveryPhrase =>
      'J\'ai noté ma phrase de récupération.';

  @override
  String get selectWallet => 'Choisir un portefeuille';

  @override
  String get couldNotLoadRecoveryPhrase =>
      'Impossible de charger votre phrase de récupération.';

  @override
  String get settingsSupportAndFeedback => 'Assistance et avis';

  @override
  String get settingsRateTheApp => 'Noter l\'app';

  @override
  String get settingsLeaveAReview => 'Laisser un avis';

  @override
  String get getHelpFromKuteTeam => 'Obtenir de l\'aide de l\'équipe Kute';

  @override
  String get settingsUnlockWithFaceIdOrTouchId =>
      'Déverrouiller avec Face ID ou Touch ID';

  @override
  String get settingsShareUsageAnalytics =>
      'Partager les statistiques d\'utilisation';

  @override
  String get settingsShareUsageAnalyticsSubtitle =>
      'Aidez à améliorer Kute avec des données sur votre usage de l\'app';

  @override
  String get settingsPickLightOrDarkBelow =>
      'Choisissez clair ou sombre ci-dessous';

  @override
  String get settingsReferralProgram => 'Programme de parrainage';

  @override
  String get hubReferrals => 'Parrainage';

  @override
  String get hubReferralsSubtitle => 'Invitez vos amis';

  @override
  String get hubSupportSubtitle => 'Obtenir de l\'aide';

  @override
  String get hubSettingsSubtitle => 'Sécurité et plus';

  @override
  String get settingsEarnAShareOfFees =>
      'Gagnez une part de ce que Kute perçoit sur vos amis';

  @override
  String get settingsExportTransactions => 'Exporter les transactions';

  @override
  String get settingsGeneratingReport => 'Création du rapport';

  @override
  String get settingsDone => 'Terminé';

  @override
  String get autoLock => 'Verrouillage auto';

  @override
  String get autoLockImmediately => 'Immédiatement';

  @override
  String get autoLockAfterOneMinute => 'Après 1 minute';

  @override
  String get autoLockAfterFiveMinutes => 'Après 5 minutes';

  @override
  String get changePinEnterCurrent => 'Saisissez votre PIN actuel';

  @override
  String get changePinCreateNew => 'Créez un PIN à 6 chiffres';

  @override
  String get changePinConfirmNew => 'Confirmez votre PIN à 6 chiffres';

  @override
  String get settingsCustomElectrumNode => 'Serveur Bitcoin personnalisé';

  @override
  String get maximumClaimFee => 'Frais de récupération max.';

  @override
  String get maximumClaimFeeExplanation =>
      'Définissez le coût maximal autorisé pour cette récupération, en sats. C\'est une limite de frais, pas une vitesse de confirmation. Si les frais requis sont plus élevés, la récupération s\'arrêtera.';

  @override
  String get depositActionWalletChanged =>
      'Le portefeuille a changé. Rouvrez le dépôt pour continuer.';

  @override
  String get depositActionBusy => 'Une action est déjà en cours sur ce dépôt.';

  @override
  String get depositActionWalletUnavailable =>
      'Le portefeuille n\'est pas prêt. Déverrouillez l\'app, patientez un instant et réessayez.';

  @override
  String get depositActionInvalidDeposit =>
      'Ce dépôt est illisible. Actualisez et réessayez.';

  @override
  String get depositActionImmature =>
      'Ce dépôt attend encore des confirmations.';

  @override
  String get depositActionRefundInProgress =>
      'Un remboursement est déjà en cours pour ce dépôt.';

  @override
  String get depositActionInvalidFee =>
      'Les frais de récupération max. doivent être supérieurs à zéro et inférieurs au dépôt.';

  @override
  String get depositAlreadyReceived =>
      'Ce dépôt a déjà été reçu. Mise à jour de votre solde.';

  @override
  String get depositNoLongerPending =>
      'Ce dépôt n\'est plus en attente. Actualisation de son statut.';

  @override
  String claimFeeLastQuote(String sats) {
    return 'Suggéré à partir de la dernière cotation de $sats sats, avec une marge.';
  }

  @override
  String claimFeeQuoteExceedsDeposit(String sats) {
    return 'La dernière cotation de récupération était de $sats sats, ce qui consommerait tout ce dépôt. Vous pouvez attendre des frais plus bas ou le rembourser.';
  }

  @override
  String get depositClaimStatusUnknown =>
      'Votre récupération a peut-être été envoyée. Vérification du statut du dépôt.';

  @override
  String get confirmationBitcoinSent => 'Bitcoin envoyé';

  @override
  String confirmationSentToRecipient(String recipient) {
    return 'À $recipient';
  }

  @override
  String get confirmationWalletBackedUp => 'Portefeuille sauvegardé';

  @override
  String get confirmationPinUpdated => 'PIN mis à jour';

  @override
  String get confirmationWalletRecovered => 'Portefeuille récupéré';

  @override
  String confirmationSentToWallet(String walletName) {
    return 'Envoyé à $walletName';
  }

  @override
  String confirmationMovedToWallet(String walletName) {
    return 'Transféré vers $walletName';
  }

  @override
  String confirmationSwappedToWallet(String walletName) {
    return 'Échangé contre $walletName';
  }

  @override
  String get confirmationOrderFilled => 'Ordre exécuté';

  @override
  String get confirmationWinningsClaimed => 'Gains récupérés';

  @override
  String get guardQuoteRejected =>
      'Nous n\'avons pas pu vérifier ce transfert, rien n\'a donc été envoyé. Réessayez.';

  @override
  String get guardAmountTooSmall =>
      'Ce transfert perdrait trop en frais, rien n\'a donc été envoyé. Essayez un montant plus élevé.';

  @override
  String get guardQuoteExpired =>
      'Ce prix a expiré. Vérifiez le montant mis à jour et confirmez à nouveau.';

  @override
  String get guardDepositTermsRejected =>
      'Les dépôts Investir sont indisponibles pour le moment. Rien n\'a été envoyé.';

  @override
  String get guardWithdrawDestinationRejected =>
      'Cette adresse de retrait n\'a pas pu être vérifiée, rien n\'a donc été retiré.';

  @override
  String get investingAccountNotReady =>
      'Votre compte Investir n\'est pas encore prêt. Ouvrez Investir une fois, puis réessayez.';

  @override
  String get invalidRecipientNothingSent =>
      'Adresse du destinataire invalide. Rien n\'a été envoyé.';

  @override
  String get walletSessionUnavailable =>
      'Nous n\'avons pas pu vérifier votre portefeuille, rien n\'a donc été envoyé. Réessayez dans un instant.';

  @override
  String get ledgerErrorLocked =>
      'Votre Ledger est verrouillé. Déverrouillez-le et réessayez.';

  @override
  String ledgerErrorOpenApp(String app) {
    return 'Ouvrez l\'app $app sur votre Ledger et réessayez.';
  }

  @override
  String ledgerErrorInstallApp(String app) {
    return 'Installez l\'app $app sur votre Ledger avec Ledger Live.';
  }

  @override
  String ledgerErrorUpdateApp(String app) {
    return 'Mettez à jour l\'app $app sur votre Ledger avec Ledger Live.';
  }

  @override
  String get ledgerErrorRejected =>
      'Vous avez refusé la demande sur votre Ledger. Rien n\'a été envoyé.';

  @override
  String get ledgerErrorDataRejected =>
      'Votre Ledger a refusé ces données. Vérifiez le type d\'adresse du portefeuille ou les réglages de l\'app sur votre Ledger.';

  @override
  String get ledgerErrorPayloadTooLarge =>
      'Cette demande est trop volumineuse pour votre Ledger.';

  @override
  String get ledgerErrorDisconnected =>
      'Votre Ledger s\'est déconnecté avant l\'approbation. Rien n\'a été envoyé.';

  @override
  String get ledgerErrorWrongDevice =>
      'Ce Ledger ne correspond pas à ce compte.';

  @override
  String get ledgerErrorWrongSigner =>
      'La signature de votre Ledger ne correspond pas à ce compte. Rien n\'a été envoyé.';

  @override
  String get ledgerErrorTimeout =>
      'Votre Ledger n\'a pas répondu à temps. Réessayez.';

  @override
  String get ledgerErrorBusy =>
      'Votre Ledger traite encore une autre demande. Terminez-la d\'abord.';

  @override
  String get ledgerErrorPermission =>
      'Autorisez l\'accès Bluetooth pour Kute dans Réglages pour connecter votre Ledger.';

  @override
  String get ledgerErrorUnknown =>
      'Un problème est survenu avec votre Ledger. Réessayez.';

  @override
  String ledgerErrorUnknownCode(String code) {
    return 'Un problème est survenu avec votre Ledger (code $code). Réessayez.';
  }

  @override
  String get ledgerTransportLabel => 'Connecter via';

  @override
  String get ledgerMakeSureUnlockedUsb =>
      'Vérifiez que votre Ledger est déverrouillé et branché avec un câble USB.';

  @override
  String get ledgerVenueIconsLabel =>
      'Compatible avec Hyperliquid et Polymarket';

  @override
  String get ledgerConnectTitle => 'Connecter Ledger';

  @override
  String get ledgerTabBitcoin => 'Bitcoin';

  @override
  String get ledgerTabInvesting => 'Investir';

  @override
  String get ledgerTabInvestingSemantics => 'Investir, Hyperliquid';

  @override
  String get ledgerTabPredictions => 'Prédictions';

  @override
  String get ledgerTabPredictionsSemantics => 'Prédictions, Polymarket';

  @override
  String get ledgerEnableInvestingTitle => 'Utiliser ce Ledger pour investir';

  @override
  String get ledgerPartialLoad => 'Certains soldes n\'ont pas pu être chargés';

  @override
  String get ledgerRetry => 'Réessayer';

  @override
  String get ledgerBalanceUnavailable => 'Indisponible';

  @override
  String get ledgerInvestCta => 'Connecter Ledger pour investir';

  @override
  String get ledgerSetupTurnOnCta => 'Activer Investir';

  @override
  String get ledgerSetupTurnedOnTitle => 'Investir activé';

  @override
  String get ledgerSetupBodyPlain =>
      'Votre Ledger peut aussi détenir vos comptes Investir et Prédictions. Confirmez une fois sur l\'appareil. Ensuite, chaque investissement et chaque prédiction nécessite votre approbation dessus.';

  @override
  String get ledgerSetupStepCheck => 'Vérifier ce Ledger';

  @override
  String get ledgerSetupStepConfirm => 'Confirmer sur Ledger';

  @override
  String get ledgerEnableInvestingBodyPlain =>
      'Confirmez une fois sur votre Ledger pour voir Investir et Prédictions ici. Chaque action nécessite toujours votre approbation sur l\'appareil.';

  @override
  String get ledgerTurnOnInvestingFirst =>
      'Activez d\'abord Investir pour ce Ledger.';

  @override
  String get ledgerTransferSubtitlePlain =>
      'Transférez de l\'argent entre vos liquidités et votre solde d\'investissement.';

  @override
  String get ledgerTransferToInvesting => 'Vers le solde d\'investissement';

  @override
  String get ledgerTransferToCash => 'Vers les liquidités';

  @override
  String get ledgerHlCash => 'Liquidités';

  @override
  String get ledgerHlInvestingBalance => 'Solde d\'investissement';

  @override
  String get ledgerActivityMergedShares => 'Parts fusionnées';

  @override
  String get ledgerActivitySplitShares => 'Parts divisées';

  @override
  String get ledgerFeeFree => 'Gratuit';

  @override
  String get ledgerFeeRelayerNote =>
      'Le relais de Kute paie les frais du réseau Polygon. Rien n\'est prélevé sur ce montant.';

  @override
  String get ledgerHowThisWorks => 'Comment ça marche';

  @override
  String get ledgerFundIntroLine =>
      'Vous approuvez deux fois sur votre Ledger. Les fonds sont disponibles après confirmation du réseau, généralement en moins d\'une heure.';

  @override
  String get ledgerPmFundIntroLine =>
      'Vous approuvez deux fois sur votre Ledger maintenant, puis une fois de plus à l\'arrivée des bitcoins.';

  @override
  String get ledgerWithdrawIntroLine =>
      'Vous confirmez l\'adresse de réception et le retrait sur votre Ledger. Les bitcoins arrivent après confirmation du réseau.';

  @override
  String get ledgerWithdrawExplainSteps =>
      'Confirmez votre adresse Bitcoin de réception et le retrait sur votre Ledger. Sortir de l\'argent de votre solde d\'investissement peut nécessiter une confirmation de plus.';

  @override
  String get ledgerFundArrivalPlain =>
      'Les bitcoins arrivent sur votre Ledger après confirmation du réseau.';

  @override
  String get ledgerFundExplainCashSeparate =>
      'L\'argent arrive en liquidités sur votre compte Investir. Le transférer vers votre solde d\'investissement est une étape distincte.';

  @override
  String get ledgerArrivesAfterNetwork =>
      'Arrive après confirmation du réseau.';

  @override
  String get ledgerSubmitPendingPlain => 'Envoyé. Confirmation en cours.';

  @override
  String get ledgerFundReviewProvider => 'Prestataire';

  @override
  String get ledgerPmFundGasTitlePlain =>
      'Les frais de réseau sont pris en charge';

  @override
  String get ledgerPmFundGasBodyPlain =>
      'Kute paie les frais de réseau pour cette étape. Les frais de conversion figurent dans la cotation avant votre approbation.';

  @override
  String get ledgerPmFundSheetGasPlain =>
      'Kute paie les frais de réseau pour cette étape.';

  @override
  String get ledgerPmWithdrawArrivalBodyPlain =>
      'Les bitcoins arrivent après confirmation du réseau. Cela peut prendre jusqu\'à une heure.';

  @override
  String get ledgerWithdrawSentPlain =>
      'Envoyé. Arrive après confirmation du réseau.';

  @override
  String ledgerFailureCodeDetail(String code) {
    return 'Code Ledger $code';
  }

  @override
  String get ledgerAdvancedTitle => 'Avancé';

  @override
  String get ledgerActivityEmpty => 'Aucune activité pour l\'instant';

  @override
  String get ledgerSetupStepSave => 'Enregistrer le compte';

  @override
  String get ledgerSetupCompareAddress =>
      'Comparez cette adresse avec celle affichée sur votre Ledger. N\'approuvez sur l\'appareil que si elles correspondent.';

  @override
  String get ledgerSetupWhyBothApps =>
      'Les vérifications Bitcoin avant et après confirment que le même Ledger et la même passphrase détiennent les deux comptes.';

  @override
  String get ledgerFundBalanceLabel => 'Solde';

  @override
  String get ledgerPositionsTitle => 'Positions';

  @override
  String get ledgerInvestingEmpty => 'Aucun investissement pour l\'instant';

  @override
  String get ledgerSideBuy => 'Achat';

  @override
  String get ledgerSideSell => 'Vente';

  @override
  String ledgerOrderSummary(String side, String size, String price) {
    return '$side $size à $price';
  }

  @override
  String get ledgerClaimCta => 'Connecter Ledger pour récupérer';

  @override
  String get ledgerSellCta => 'Connecter Ledger pour vendre';

  @override
  String get ledgerPmLegacyReadOnly =>
      'Ce compte Prédictions n\'est pas encore pris en charge dans Kute. Vous pouvez le voir ici mais pas agir dessus.';

  @override
  String get ledgerPmClaimable => 'Prêt à récupérer';

  @override
  String get polyAwaitingResult => 'Terminé · Résultat dans quelques minutes';

  @override
  String get polyAwaitingWon => 'Vous avez gagné';

  @override
  String get polyAwaitingLost => 'Terminé · Perdu';

  @override
  String get polyAwaitingResultSoon => 'Terminé · Résultat en attente';

  @override
  String get polyAwaitingWonSoon => 'Vous avez gagné';

  @override
  String polyAwaitingResultInMinutes(int minutes) {
    return 'Terminé · Résultat dans environ $minutes min';
  }

  @override
  String polyAwaitingResultInHours(int hours) {
    return 'Terminé · Résultat dans environ $hours h';
  }

  @override
  String get polyAwaitingResultUnderMinute =>
      'Terminé · Résultat dans moins d’une minute';

  @override
  String polyAwaitingWonInMinutes(int minutes) {
    return 'Vous avez gagné · Récupérable dans environ $minutes min';
  }

  @override
  String polyAwaitingWonInHours(int hours) {
    return 'Vous avez gagné · Récupérable dans environ $hours h';
  }

  @override
  String get polyAwaitingWonUnderMinute =>
      'Vous avez gagné · Récupérable dans moins d’une minute';

  @override
  String get ledgerSetupTitle => 'Investir avec votre Ledger';

  @override
  String get ledgerSetupTryAgainCta => 'Réessayer';

  @override
  String get ledgerSetupBitcoinOnlyCta => 'Garder Bitcoin uniquement';

  @override
  String get ledgerSetupStepConnecting => 'Connexion à votre Ledger';

  @override
  String get ledgerSetupStepOpenBitcoinApp =>
      'Ouvrez l\'app Bitcoin sur votre Ledger';

  @override
  String get ledgerSetupStepCheckingAccount => 'Vérification du compte';

  @override
  String get ledgerSetupStepOpenEthereumApp =>
      'Ouvrez l\'app Ethereum sur votre Ledger';

  @override
  String get ledgerSetupStepApproveAddress =>
      'Vérifiez l\'adresse sur votre Ledger et approuvez';

  @override
  String get ledgerSetupStepSaving => 'Enregistrement';

  @override
  String get ledgerAppAuthReason =>
      'Confirmez que c\'est vous pour approuver avec votre Ledger';

  @override
  String get ledgerApprovalConnectTitle => 'Connectez votre Ledger';

  @override
  String get ledgerApprovalConnectBody =>
      'Choisissez comment votre Ledger se connecte à ce téléphone.';

  @override
  String get ledgerApprovalBluetooth => 'Bluetooth';

  @override
  String get ledgerApprovalUsb => 'Câble USB';

  @override
  String get ledgerApprovalScanningTitle => 'Recherche de votre Ledger';

  @override
  String get ledgerApprovalScanningBody =>
      'Allumez votre Ledger, déverrouillez-le et gardez-le près de votre téléphone.';

  @override
  String get ledgerApprovalNoDevices => 'Aucun Ledger trouvé pour l\'instant';

  @override
  String get ledgerApprovalScanAgain => 'Rechercher à nouveau';

  @override
  String get ledgerApprovalConnectingTitle => 'Connexion';

  @override
  String get ledgerApprovalConnectingBody =>
      'Gardez votre Ledger déverrouillé et à proximité.';

  @override
  String get ledgerUnlockStep => 'Déverrouillez votre Ledger';

  @override
  String get ledgerUnlockStepBody =>
      'Saisissez votre PIN sur le Ledger, puis appuyez sur Réessayer.';

  @override
  String get ledgerOpenAppStep => 'Ouvrez l\'app Ethereum sur votre Ledger';

  @override
  String get ledgerOpenAppStepBody =>
      'Confirmez sur votre Ledger s\'il demande d\'ouvrir l\'app.';

  @override
  String get ledgerOpenAppRetryBody =>
      'Ouvrez l\'app Ethereum sur votre Ledger, puis appuyez sur Réessayer.';

  @override
  String get ledgerInstallAppStep =>
      'Installez l\'app Ethereum sur votre Ledger avec Ledger Live';

  @override
  String get ledgerUpdateAppStep =>
      'Mettez à jour l\'app Ethereum sur votre Ledger avec Ledger Live';

  @override
  String get ledgerAppStoreRetryBody =>
      'Une fois terminé, appuyez sur Réessayer.';

  @override
  String get ledgerCheckingAccountStep => 'Vérification du compte';

  @override
  String get ledgerCheckingAccountBody =>
      'Nous vérifions que ce Ledger correspond à ce compte.';

  @override
  String get ledgerReviewTitle => 'Vérification';

  @override
  String get ledgerReviewBody =>
      'Vérifiez les détails. Rien ne se passe tant que vous n\'approuvez pas sur votre Ledger.';

  @override
  String get ledgerReadableNote =>
      'Votre Ledger affiche ces détails. Vérifiez qu\'ils correspondent avant d\'approuver.';

  @override
  String get ledgerOpaqueNote =>
      'Votre Ledger affiche un code, pas les détails. Vérifiez les détails ici avant d\'approuver.';

  @override
  String get ledgerApproveStep => 'Approuver sur Ledger';

  @override
  String get ledgerApproveStepBody =>
      'Vérifiez la demande sur votre Ledger et approuvez-la.';

  @override
  String get ledgerSubmittingStep => 'Envoi';

  @override
  String get ledgerSubmittingBody =>
      'Votre Ledger a approuvé. Envoi de la demande.';

  @override
  String get ledgerPendingStatus => 'Envoyé. En attente de confirmation.';

  @override
  String get ledgerPendingBody =>
      'Vous pouvez fermer. Nous continuons à vérifier et ne l\'enverrons jamais deux fois.';

  @override
  String get ledgerCheckStatus => 'Vérifier le statut';

  @override
  String get ledgerApprovalFailedTitle => 'Non terminé';

  @override
  String get ledgerApproveAgain => 'Approuver à nouveau';

  @override
  String get ledgerApprovalClose => 'Fermer';

  @override
  String get ledgerRejectedAfterSignature =>
      'Vous avez refusé une demande sur votre Ledger. Vérifiez votre activité avant de réessayer.';

  @override
  String get ledgerDisconnectedAfterSignature =>
      'Votre Ledger s\'est déconnecté après l\'approbation. Vérifiez votre activité avant de réessayer.';

  @override
  String get ledgerErrorCheckActivity =>
      'Un problème est survenu après l\'approbation de votre Ledger. Vérifiez votre activité avant de réessayer.';

  @override
  String get ledgerErrorAppAuthDeclined =>
      'Confirmez que c\'est vous pour continuer.';

  @override
  String get ledgerErrorActionBlocked =>
      'Cette action n\'est pas encore disponible pour les comptes Ledger.';

  @override
  String get ledgerErrorGeoBlocked =>
      'Investir est restreint dans la région où semble se trouver votre connexion internet. Si vous n\'êtes pas là-bas, vérifiez vos réglages VPN.';

  @override
  String get ledgerErrorTradingDisabled =>
      'Investir est temporairement indisponible. Réessayez plus tard.';

  @override
  String get ledgerErrorAccountUnsupported =>
      'Ce compte Prédictions n\'est pas encore pris en charge dans Kute.';

  @override
  String get ledgerErrorDetailsChanged =>
      'Les détails ont changé. Vérifiez à nouveau avant d\'approuver.';

  @override
  String get ledgerErrorNonceRejected =>
      'La demande a expiré avant d\'être acceptée. Approuvez à nouveau pour réessayer.';

  @override
  String get ledgerErrorVenueRejected =>
      'La demande n\'a pas été acceptée. Rien n\'a changé sur votre compte.';

  @override
  String get ledgerPriceUnavailable => 'Prix indisponible';

  @override
  String ledgerAvailableAmount(String amount) {
    return 'Disponible : $amount';
  }

  @override
  String get ledgerSummaryAction => 'Action';

  @override
  String get ledgerSummaryAmount => 'Montant';

  @override
  String get ledgerSummaryMarket => 'Marché';

  @override
  String get ledgerSummaryOutcome => 'Issue';

  @override
  String get ledgerSummaryShares => 'Parts';

  @override
  String get ledgerSummaryMinProceeds => 'Vous recevez au moins';

  @override
  String get ledgerSummaryDestination => 'Destination';

  @override
  String get ledgerSummaryFrom => 'De';

  @override
  String get ledgerSummaryTo => 'Vers';

  @override
  String get ledgerSummarySide => 'Sens';

  @override
  String get ledgerSummarySize => 'Taille';

  @override
  String get ledgerSummaryLeverage => 'Levier';

  @override
  String get ledgerSummaryPriceType => 'Prix';

  @override
  String get ledgerSummaryLimitPrice => 'Pire prix';

  @override
  String get ledgerSummaryFeeRate => 'Taux de frais';

  @override
  String get ledgerSummaryBuilder => 'Bénéficiaire des frais';

  @override
  String get ledgerSellSlippageNote =>
      'Vend maintenant au meilleur prix disponible, au plus 5 % sous la meilleure offre d\'achat actuelle.';

  @override
  String get ledgerSellTooSmall =>
      'Ce montant est trop faible pour être vendu.';

  @override
  String get ledgerSold => 'Vendu';

  @override
  String get ledgerClaimTitle => 'Récupérer les gains';

  @override
  String get ledgerClaimSubtitle =>
      'Chaque récupération est approuvée sur votre Ledger.';

  @override
  String get ledgerClaimOneAtATime =>
      'Les récupérations sont approuvées un marché à la fois.';

  @override
  String get ledgerClaimNotReady =>
      'Ce résultat n\'est pas encore définitif. Réessayez plus tard.';

  @override
  String get ledgerClaimRowSubmitted => 'Envoyé';

  @override
  String get ledgerClaimRowPending => 'En attente';

  @override
  String get ledgerClaimSubmitted =>
      'Récupération envoyée. Les fonds arrivent après confirmation du réseau.';

  @override
  String get ledgerWithdrawTitle => 'Retirer vers Bitcoin';

  @override
  String get ledgerWithdrawSubtitle =>
      'Envoie vos liquidités Prédictions vers votre compte Bitcoin Ledger.';

  @override
  String get ledgerWithdrawDestination => 'Votre compte Bitcoin Ledger';

  @override
  String get ledgerWithdrawCta => 'Connecter Ledger pour retirer';

  @override
  String get ledgerWithdrawUnwrapFirst =>
      'Rendez d\'abord ces fonds retirables. C\'est une approbation distincte sur votre Ledger.';

  @override
  String get ledgerWithdrawUnwrapCta => 'Rendre les fonds retirables';

  @override
  String get ledgerWithdrawNotEnough =>
      'Ce compte n\'a pas assez de liquidités pour ce montant.';

  @override
  String get ledgerUnwrapSummary => 'Rendre les fonds retirables';

  @override
  String get ledgerUnwrapDone => 'Les fonds sont prêts à être retirés';

  @override
  String get ledgerTransferTitle => 'Transférer des fonds';

  @override
  String get ledgerMoveCta => 'Connecter Ledger pour transférer';

  @override
  String get ledgerTransferDone => 'Fonds transférés';

  @override
  String get ledgerOpaqueActionsUnavailable =>
      'Investir avec un Ledger n\'est pas encore disponible. Votre Ledger afficherait un code au lieu des détails, nous le laissons donc désactivé pour l\'instant.';

  @override
  String get depositToTrade => 'Déposer pour investir';

  @override
  String get depositToPredict => 'Déposer pour prédire';

  @override
  String slipDepositIncoming(String amount) {
    return 'Dépôt en cours · $amount';
  }

  @override
  String get slipDepositIncomingNote =>
      'Votre argent est en route. Ce bouton se débloque dès son arrivée.';

  @override
  String get slipOtherOrderPlacingNote =>
      'Votre autre ordre est encore en cours de placement. Vous pourrez placer celui-ci une fois qu\'il sera terminé.';

  @override
  String get betOtherPredictionPlacingNote =>
      'Votre autre prédiction est encore en cours de placement. Vous pourrez placer celle-ci une fois qu\'elle sera terminée.';

  @override
  String get slipDepositAddMore => 'Ajouter plus';

  @override
  String get slipDepositFailedNote =>
      'Votre dépôt n\'a pas abouti. Vous pouvez déposer à nouveau.';

  @override
  String get ledgerOrderStepsNote =>
      'Votre Ledger peut demander jusqu\'à trois approbations : une approbation unique des frais, le levier et l\'ordre.';

  @override
  String get ledgerOrderMarketPrice => 'Marché';

  @override
  String get ledgerOrderTooSmall =>
      'Ce montant est inférieur à la taille d\'ordre minimale.';

  @override
  String get ledgerOrderFilled => 'Exécuté';

  @override
  String get ledgerOrderPlaced => 'Ordre passé';

  @override
  String get ledgerOrderCancelled => 'Ordre annulé';

  @override
  String get ledgerCancelOrderSummary => 'Annuler l\'ordre';

  @override
  String get ledgerCancelOrderCta => 'Connecter Ledger pour annuler';

  @override
  String get ledgerVerifyAddressTitle => 'Vérifiez l\'adresse sur votre Ledger';

  @override
  String ledgerVerifyAddressSubtitle(String name) {
    return 'Vos bitcoins vont à cette adresse sur $name. N\'approuvez sur votre Ledger que s\'il affiche la même adresse.';
  }

  @override
  String get ledgerVerifyAddressLabel => 'Adresse de livraison';

  @override
  String get ledgerVerifyAddressButton => 'Vérifier sur Ledger';

  @override
  String get ledgerVerifyAddressWaiting =>
      'Regardez votre Ledger. N\'approuvez que si l\'adresse correspond.';

  @override
  String get ledgerVerifyAddressMismatch =>
      'L\'adresse sur votre Ledger ne correspond pas. Rien n\'a été acheté.';

  @override
  String get ledgerVerifyAddressUnavailable =>
      'Ce compte Ledger ne peut pas afficher son adresse. Rien n\'a été acheté.';

  @override
  String get ledgerCashAppAddressNotVerified =>
      'Confirmez l\'adresse sur votre Ledger pour acheter avec Cash App.';

  @override
  String get routeUnavailableNothingSent =>
      'Ce transfert n\'est pas disponible pour le moment. Rien n\'a été envoyé.';

  @override
  String routeAmountTooSmall(String minimum) {
    return 'Le minimum pour ce transfert est de $minimum.';
  }

  @override
  String routeAmountTooLarge(String maximum) {
    return 'Le maximum pour ce transfert est de $maximum.';
  }

  @override
  String get routeAmountTooSmallGeneric =>
      'Ce montant est inférieur au minimum pour ce transfert.';

  @override
  String get routeAmountTooLargeGeneric =>
      'Ce montant est supérieur au maximum pour ce transfert.';

  @override
  String get routeAmountLiquidity =>
      'Ce montant dépasse ce que l\'itinéraire peut absorber pour le moment. Essayez un montant plus faible.';

  @override
  String get settlementExpiredNothingSent =>
      'Ce prix a expiré avant tout envoi. Rien n\'a quitté votre compte.';

  @override
  String get settlementLedgerExpiredDuringApproval =>
      'Le prix a expiré pendant votre approbation sur le Ledger. Rien n\'a été envoyé. Vérifiez le nouveau prix et approuvez à nouveau.';

  @override
  String get settlementRegistering =>
      'Envoyé. Enregistrement de votre transfert.';

  @override
  String get settlementFundingUnknownBody =>
      'Nous n\'avons pas pu confirmer si votre transfert est parti. Nous vérifions et ne le renverrons pas.';

  @override
  String get withdrawalStillSettlingBody =>
      'Votre retrait a été envoyé et est encore en cours de règlement. Nous le suivons et ne le renverrons pas.';

  @override
  String get withdrawalEarlierStillSettlingBody =>
      'Un retrait précédent est encore en cours de règlement, rien de nouveau n\'a donc été envoyé. Réessayez une fois qu\'il sera terminé.';

  @override
  String get settlementBlockedPending =>
      'Un transfert précédent sur cet itinéraire est encore en cours de vérification. Réessayez une fois qu\'il sera résolu.';

  @override
  String get settlementQuoteChangedConfirmAgain =>
      'Le prix a changé avant tout envoi. Rien n\'a quitté votre compte. Confirmez à nouveau pour continuer.';

  @override
  String get ledgerFundInvestingTitle => 'Ajouter du Bitcoin à Investir';

  @override
  String get ledgerFundInvestingSubtitle => 'Depuis votre Ledger';

  @override
  String ledgerFundExplainConfirmations(int count) {
    return 'Votre Ledger vous demandera de confirmer $count fois : d\'abord l\'adresse de remboursement, puis la transaction Bitcoin.';
  }

  @override
  String get ledgerFundExplainUnavailable =>
      'Les fonds ne sont utilisables qu\'une fois la transaction confirmée par le réseau Bitcoin. Cela peut prendre une heure ou plus.';

  @override
  String get ledgerFundAmountLabel => 'Montant à envoyer';

  @override
  String get ledgerFundConnectCta => 'Connecter Ledger pour investir';

  @override
  String get ledgerFundApproveCta => 'Approuver sur Ledger';

  @override
  String get ledgerFundStepConnect =>
      'Connectez votre Ledger et ouvrez l\'app Bitcoin';

  @override
  String get ledgerFundStepConfirmRefund =>
      'Vérifiez l\'adresse de remboursement sur votre Ledger et approuvez-la';

  @override
  String get ledgerFundStepQuote => 'Obtention d\'un prix';

  @override
  String get ledgerFundStepPrepare => 'Préparation de la transaction';

  @override
  String get ledgerFundStepSign =>
      'Vérifiez le montant et l\'adresse sur votre Ledger et approuvez';

  @override
  String get ledgerFundStepBroadcast => 'Envoi au réseau Bitcoin';

  @override
  String get ledgerFundReviewRefund => 'Adresse de remboursement';

  @override
  String get ledgerFundReviewExpires => 'Prix valable pendant';

  @override
  String ledgerFundReviewSecondsLeft(int seconds) {
    return '$seconds s';
  }

  @override
  String get ledgerFundReviewDeviceNote =>
      'Vérifiez que l\'adresse et le montant sur votre Ledger correspondent à cet écran avant d\'approuver.';

  @override
  String get ledgerFundSentMessage => 'Bitcoin envoyé';

  @override
  String get ledgerFundSentDetail => 'En attente de confirmations.';

  @override
  String get ledgerFundInvalidAmount => 'Saisissez un montant valide.';

  @override
  String get ledgerFundGenericError =>
      'Un problème est survenu. Rien n\'a été envoyé. Réessayez.';

  @override
  String get ledgerFundQuoteFailed =>
      'Nous n\'avons pas pu obtenir de prix. Rien n\'a été envoyé. Réessayez.';

  @override
  String get ledgerFundBuildFailed =>
      'Nous n\'avons pas pu préparer cette transaction. Rien n\'a été envoyé.';

  @override
  String get ledgerFundSignedTxMismatch =>
      'La transaction signée ne correspond pas à ce que vous avez vérifié. Rien n\'a été envoyé.';

  @override
  String get ledgerFundAddressMismatch =>
      'L\'adresse sur votre Ledger ne correspond pas à ce compte. Rien n\'a été envoyé.';

  @override
  String get ledgerFundFingerprintMissing =>
      'Importez à nouveau ce Ledger avant de l\'utiliser pour transférer des fonds.';

  @override
  String get ledgerFundRouteUnavailable =>
      'Ce transfert n\'est pas disponible pour le moment. Rien n\'a été envoyé.';

  @override
  String get ledgerFundOutcomeUnknown =>
      'Nous n\'avons pas pu confirmer l\'envoi. Vérifiez votre compte Ledger avant de réessayer.';

  @override
  String get ledgerWithdrawInvestingTitle => 'Retirer vers Ledger Bitcoin';

  @override
  String get ledgerWithdrawNotAvailableYet =>
      'Les retraits vers votre Ledger ne sont pas encore disponibles.';

  @override
  String get ledgerWithdrawAmountLabel => 'Montant à retirer';

  @override
  String get ledgerWithdrawBalanceUnavailable =>
      'Votre solde n\'a pas pu être chargé.';

  @override
  String get ledgerWithdrawExceedsAvailable =>
      'C\'est plus que ce dont vous disposez.';

  @override
  String get ledgerWithdrawConnectCta => 'Connecter Ledger pour retirer';

  @override
  String get ledgerWithdrawStepConfirmRecipient =>
      'Vérifiez l\'adresse de réception sur votre Ledger et approuvez-la';

  @override
  String get ledgerWithdrawStepSend =>
      'Approuvez le transfert sur votre Ledger';

  @override
  String get ledgerWithdrawReviewSend => 'Vous retirez';

  @override
  String get ledgerWithdrawReviewReceive => 'Vous recevez environ';

  @override
  String get ledgerWithdrawReviewTo => 'Vers votre Ledger';

  @override
  String get ledgerWithdrawSentMessage => 'Retrait envoyé';

  @override
  String get ledgerPmFundExplainerTitle => 'Ajouter des bitcoins à Prédictions';

  @override
  String get ledgerPmFundExplainerSubtitle =>
      'Avant de commencer, voici comment cela fonctionne avec votre Ledger.';

  @override
  String ledgerPmFundApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count approbations sur votre Ledger',
      one: '$count approbation sur votre Ledger',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmFundApprovalsBody =>
      'D\'abord, vous approuvez la transaction bitcoin. Après son arrivée, vous approuvez une fois de plus pour rendre les fonds disponibles.';

  @override
  String get ledgerPmFundConfirmationsTitle =>
      'Le bitcoin nécessite des confirmations';

  @override
  String get ledgerPmFundConfirmationsBody =>
      'Vos bitcoins arrivent après confirmation du réseau. Cela prend généralement 10 à 60 minutes.';

  @override
  String get ledgerPmFundUnavailableTitle =>
      'Les fonds ne sont pas utilisables immédiatement';

  @override
  String get ledgerPmFundUnavailableBody =>
      'Tant que vous ne les rendez pas disponibles sur votre Ledger, les fonds ne peuvent pas servir aux prédictions.';

  @override
  String get ledgerPmDeployConfirmLabel => 'Créer mon compte Prédictions';

  @override
  String get ledgerPmDeployConfirmBody =>
      'Ce Ledger n\'a pas encore de compte Prédictions. Kute en crée un lié à votre Ledger. Aucune approbation ni aucuns frais ne sont nécessaires.';

  @override
  String get ledgerPmDeployConfirmHint =>
      'Cochez la case ci-dessus pour continuer.';

  @override
  String get ledgerPmExplainerContinue => 'Continuer';

  @override
  String get ledgerPmWithdrawExplainerTitle => 'Retirer vers votre Ledger';

  @override
  String get ledgerPmWithdrawExplainerSubtitle =>
      'Vos liquidités disponibles sont converties en bitcoin et envoyées à une adresse Ledger que vous confirmez sur l\'appareil.';

  @override
  String get ledgerPmWithdrawUnavailable =>
      'Les retraits vers votre Ledger ne sont pas encore disponibles.';

  @override
  String get ledgerPmWithdrawPositionsTitle =>
      'Les prédictions ouvertes restent en place';

  @override
  String get ledgerPmWithdrawPositionsBody =>
      'Seules les liquidités disponibles peuvent être retirées. Vendez ou récupérez d\'abord une prédiction pour l\'inclure.';

  @override
  String ledgerPmWithdrawPositionsOpenBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Vous avez $count prédictions ouvertes. Elles ne peuvent pas être retirées. Vendez-les ou récupérez-les d\'abord.',
      one:
          'Vous avez $count prédiction ouverte. Elle ne peut pas être retirée. Vendez-la ou récupérez-la d\'abord.',
    );
    return '$_temp0';
  }

  @override
  String ledgerPmWithdrawApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count approbations sur votre Ledger',
      one: '$count approbation sur votre Ledger',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmWithdrawApprovalsBody =>
      'Si une partie de vos liquidités est utilisée par des prédictions, vous approuvez d\'abord sa libération. Puis vous approuvez le transfert.';

  @override
  String get ledgerPmWithdrawOpaqueTitle => 'Votre Ledger affiche un code';

  @override
  String get ledgerPmWithdrawArrivalTitle => 'Arrive après confirmations';

  @override
  String get ledgerPmFundSentHeadline => 'Bitcoin envoyé';

  @override
  String get ledgerPmFundSentDetail => 'En attente de confirmations.';

  @override
  String get ledgerPmFundsAvailableHeadline => 'Conversion envoyée';

  @override
  String get ledgerPmFundsAvailableDetail =>
      'Vos fonds sont disponibles après confirmation du réseau.';

  @override
  String get ledgerPmWithdrawSentHeadline => 'Retrait envoyé';

  @override
  String get ledgerPmWithdrawSentDetail =>
      'Arrive après confirmation d\'Orchestra et du réseau.';

  @override
  String get ledgerPmFundSheetConfirmations =>
      'Votre Ledger vous demande d\'approuver deux fois maintenant : l\'adresse de remboursement, puis la transaction bitcoin. Après l\'arrivée des bitcoins, vous approuvez une fois de plus pour rendre les fonds disponibles.';

  @override
  String get ledgerPmFundSheetUnavailable =>
      'Les fonds ne peuvent pas servir aux prédictions tant que le bitcoin n\'est pas confirmé et que vous ne les avez pas rendus disponibles.';

  @override
  String get ledgerPmFundSheetDeploy =>
      'Votre compte Prédictions est créé en premier. Aucune approbation ni aucuns frais ne sont nécessaires.';

  @override
  String get ledgerPmFundConnectCta => 'Connecter Ledger pour continuer';

  @override
  String get ledgerPmFundStepPlan => 'Vérification de votre compte Prédictions';

  @override
  String get ledgerPmFundStepQuote =>
      'Vérifiez l\'adresse de remboursement sur votre Ledger et approuvez-la. Nous obtenons ensuite un prix.';

  @override
  String get ledgerPmFundReviewAccount => 'Compte Prédictions';

  @override
  String get ledgerPmFundReviewNextStep =>
      'Après l\'arrivée des bitcoins, rendez les fonds disponibles dans Prédictions avec une approbation Ledger de plus.';

  @override
  String get ledgerPmFundErrorAccountUnsupported =>
      'Ce compte Prédictions ne peut pas recevoir de fonds depuis votre Ledger. Rien n\'a été envoyé.';

  @override
  String get ledgerPmFundErrorDeployNotConfirmed =>
      'Confirmez d\'abord la création de votre compte Prédictions. Rien n\'a été envoyé.';

  @override
  String get ledgerPmFundErrorAccountPending =>
      'Votre compte Prédictions est encore en cours de création. Réessayez dans une minute. Rien n\'a été envoyé.';

  @override
  String get ledgerPmFundErrorAddressNotOwned =>
      'Une adresse ne correspondait pas à ce Ledger. Rien n\'a été envoyé.';

  @override
  String get ledgerPmFundErrorBalanceUnknown =>
      'Nous n\'avons pas pu lire votre compte Prédictions. Rien n\'a été envoyé. Réessayez.';

  @override
  String get ledgerPmMakeAvailableCta => 'Rendre les fonds disponibles';

  @override
  String get ledgerPmMakeAvailableTitle => 'Rendre les fonds disponibles';

  @override
  String get ledgerPmMakeAvailableSubtitle =>
      'Utiliser les fonds arrivés pour les prédictions';

  @override
  String get ledgerPmMakeAvailableTabNote =>
      'Des fonds sont arrivés mais ne sont pas encore utilisables pour les prédictions.';

  @override
  String get ledgerPmMakeAvailableBody =>
      'Vos bitcoins sont arrivés sur votre compte Prédictions. Une étape de plus les convertit en liquidités utilisées par les prédictions.';

  @override
  String get ledgerPmMakeAvailableApproval =>
      'Votre Ledger vous demande d\'approuver une fois. Il affiche un code, pas les détails, vérifiez donc d\'abord le montant ici.';

  @override
  String get ledgerPmMakeAvailableAmountLabel => 'Montant à rendre disponible';

  @override
  String get ledgerPmMakeAvailableNothing =>
      'Aucun fonds arrivé n\'attend d\'être rendu disponible.';

  @override
  String get ledgerPmMakeAvailablePending =>
      'Nous vérifions encore cette conversion. Inutile de l\'approuver à nouveau.';

  @override
  String get settlementOpenLedgerAccount => 'Ouvrir le compte Ledger';

  @override
  String get routePausedBody =>
      'Cette action est suspendue pour le moment. Vos soldes et transferts en attente ne sont pas affectés.';

  @override
  String get stepUpBiometricUnavailable =>
      'Face ID n\'est pas disponible pour le moment. Saisissez votre PIN Kute pour continuer.';

  @override
  String get stepUpBiometricUnavailableAndroid =>
      'Votre empreinte digitale n\'est pas disponible pour le moment. Saisissez votre PIN Kute pour continuer.';

  @override
  String get stepUpBiometricChanged =>
      'Face ID a changé sur ce téléphone. Saisissez votre PIN Kute pour continuer.';

  @override
  String get stepUpDetailsChanged =>
      'Le montant, le prix ou la destination a changé après votre confirmation. Vérifiez les détails et confirmez à nouveau.';

  @override
  String get stepUpReviewAgain => 'Vérifier à nouveau';

  @override
  String stepUpReasonSend(String amount) {
    return 'Confirmer l\'envoi de $amount';
  }

  @override
  String stepUpReasonBet(String amount) {
    return 'Confirmer une prédiction de $amount';
  }

  @override
  String get stepUpReasonSell => 'Confirmer la vente de votre position';

  @override
  String stepUpReasonOrder(String market) {
    return 'Confirmer votre ordre $market';
  }

  @override
  String stepUpReasonDeposit(String amount) {
    return 'Confirmer votre dépôt de $amount';
  }

  @override
  String stepUpReasonWithdraw(String amount) {
    return 'Confirmer votre retrait de $amount';
  }

  @override
  String get stepUpReasonRevealSeed => 'Afficher votre phrase de récupération';

  @override
  String stepUpReasonSwitchWallet(String name) {
    return 'Passer à $name';
  }

  @override
  String get stepUpReasonRemoveWallet => 'Retirer ce portefeuille';

  @override
  String get stepUpReasonBiometrics => 'Modifier le déverrouillage biométrique';

  @override
  String get removeWalletNotBackedUpTitle =>
      'Ce portefeuille n\'est pas sauvegardé';

  @override
  String get removeWalletNotBackedUpBody =>
      'Si vous le retirez sans vos 12 mots, vous ne pourrez pas le récupérer.';

  @override
  String get removeWalletBackUpFirst => 'Sauvegarder d\'abord';

  @override
  String get removeWalletAnyway => 'Retirer quand même';

  @override
  String get pendingIntentExpired =>
      'Votre ordre en file d\'attente a expiré. Confirmez-le à nouveau pour le passer.';

  @override
  String stepUpReasonBuilderOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Confirmer vos $count ordres de portefeuille',
      one: 'Confirmer votre ordre de portefeuille',
    );
    return '$_temp0';
  }

  @override
  String get builderLegApprovalExpired =>
      'Votre approbation a expiré. Passez cet ordre à nouveau.';

  @override
  String get stepUpApprovalExpired =>
      'Votre approbation a expiré. Confirmez à nouveau pour continuer.';

  @override
  String get feeUiEstimatedFee => 'Frais estimés';

  @override
  String get feeUiYouReceiveAtLeast => 'Vous recevez au moins';

  @override
  String get feeUiShownBeforeYouConfirm => 'Affichés avant confirmation';

  @override
  String get feeUiIncludedInTheAmountYouReceive =>
      'Inclus dans le montant reçu';

  @override
  String get feeUiEstimateExactFeesShownBeforeYouConfirm =>
      'Estimation. Les frais exacts sont affichés avant confirmation.';

  @override
  String get feeUiTakenFromTheAmountYouSend =>
      'Prélevés sur le montant envoyé.';

  @override
  String feeUiKuteFeeWithRate(String rate) {
    return 'Frais Kute ($rate)';
  }

  @override
  String feeUiFriendDiscountIncluded(String discount) {
    return 'Inclut votre réduction ami de $discount.';
  }

  @override
  String get feeUiUnavailable => 'Indisponible';

  @override
  String get feeUiEnterAnAmount => 'Saisissez un montant';

  @override
  String get feeUiCalculating => 'Calcul…';

  @override
  String get feeUiUnavailableRetry => 'Indisponible · Réessayer';

  @override
  String get feeUiTotalUnavailable => 'Total indisponible';

  @override
  String get feeUiExchangeFeeEstimate => 'Estimation des frais d\'échange';

  @override
  String get feeUiKuteFee => 'Frais Kute';

  @override
  String get feeUiPolymarketFee => 'Frais Polymarket';

  @override
  String get feeUiEstimatedProceedsAfterFees => 'Produit estimé après frais';

  @override
  String get feeUiConversionFeeEstimate => 'Estimation des frais de conversion';

  @override
  String get feeUiBridgeWithdrawalFee => 'Frais de retrait du bridge';

  @override
  String get feeUiNetworkFee => 'Frais de réseau';

  @override
  String get feeUiBitcoinNetworkFee => 'Frais du réseau Bitcoin';

  @override
  String get feeUiShownOnLedgerBeforeSigning =>
      'Affichés sur Ledger avant signature';

  @override
  String get feeUiCoveredByRelayer => 'Pris en charge par le relais';

  @override
  String get feeUiPaidFee => 'Frais payés';

  @override
  String get feeUiFeeRebate => 'Remise sur frais';

  @override
  String get feeUiPaidTradingFee => 'Frais d\'exécution payés';

  @override
  String get feeUiNotReportedInActivity => 'Non indiqué dans l\'activité';

  @override
  String get feeUiProviderQuote => 'Cotation du prestataire';

  @override
  String get feeUiEntryHistoryUnavailable =>
      'Historique d\'entrée indisponible';

  @override
  String get feeUiEntryCapitalUnavailable => 'Capital d\'entrée indisponible';

  @override
  String get feeUiAvailableAfterSelling => 'Disponible après la vente';

  @override
  String get feeUiVsHoldingBitcoin => 'vs conserver du Bitcoin';

  @override
  String get feeUiPositionVsHoldingBitcoin =>
      'Position vs conserver du Bitcoin';

  @override
  String get feeUiEstimatedDailyBitcoinPricesBeforeFees =>
      'Estimation · prix Bitcoin quotidiens · avant frais';

  @override
  String get feeUiCurrentPositionDailyEntryBitcoinPricesBeforeFees =>
      'Position actuelle · prix Bitcoin quotidiens à l\'entrée · avant frais';

  @override
  String get feeUiAheadOfHoldingBitcoin => 'Mieux que conserver du Bitcoin.';

  @override
  String get feeUiBehindHoldingBitcoin =>
      'Moins bien que conserver du Bitcoin.';

  @override
  String get feeUiIncludedInTheConversionNetworkFeesAndExchangeRateSpreadMayAlsoApply =>
      'Inclus dans la conversion. Des frais de réseau et un écart de taux de change peuvent aussi s\'appliquer.';

  @override
  String get feeUiIfFilledAsATakerMakerFeesMayBeLower =>
      'Si exécuté en taker. Les frais maker peuvent être plus bas.';

  @override
  String get feeUiFinalFeeDependsOnTheFillPrice =>
      'Les frais finaux dépendent du prix d\'exécution.';

  @override
  String get feeUiOnFilledTradeValueFinalFeesMayVaryRebatesAreNotDeducted =>
      'Sur la valeur exécutée. Les frais finaux peuvent varier. Les remises ne sont pas déduites.';

  @override
  String get feeUiVenueFeeVariesByMarketKuteFeeShownBelow =>
      'Les frais de la plateforme varient selon le marché. Frais Kute indiqués ci-dessous.';

  @override
  String get feeUiIncludesAnyKuteBuilderFee =>
      'Inclut les éventuels frais builder Kute.';

  @override
  String get feeUiTransferFee => 'Frais de transfert';

  @override
  String get feeUiNotQuotedByVenue => 'Non coté par la plateforme';

  @override
  String get coinLabelHint => 'Donnez-lui un nom';

  @override
  String get coinBlockHeight => 'Hauteur de bloc';

  @override
  String get coinsEmptyHint =>
      'Les pièces apparaissent ici une fois ce portefeuille synchronisé.';

  @override
  String get coinLabelsLocal =>
      'Les libellés restent sur cet appareil. Votre phrase de récupération ne les restaure pas.';

  @override
  String get coinLabelInheritedHint =>
      'Laissez vide pour utiliser le libellé de la transaction.';

  @override
  String get coinLabelSaveFailed =>
      'Impossible d\'enregistrer le libellé. Réessayez.';

  @override
  String get coinAddTransactionLabel => 'Libeller la transaction';

  @override
  String get coinTransactionLabel => 'Libellé de la transaction';

  @override
  String get coinDetails => 'Détails de la pièce';

  @override
  String get coinAddLabel => 'Libeller la pièce';

  @override
  String get coinLabel => 'Libellé de la pièce';

  @override
  String get coinOutput => 'Sortie';

  @override
  String get coinSelection => 'Sélection des pièces';

  @override
  String get coinSelectionAutomatic => 'Automatique';

  @override
  String get coinSelectionHelp =>
      'Choisissez les pièces à dépenser. Ne sélectionnez rien pour une sélection automatique.';

  @override
  String get coinSelectionInsufficient =>
      'Les pièces sélectionnées doivent couvrir le paiement et les frais de réseau.';

  @override
  String get feeUiAddFundsToContinue => 'Ajoutez des fonds pour continuer';

  @override
  String get feeUiPriceUnavailable => 'Prix indisponible';

  @override
  String get feeUiEstimateUnavailable => 'Estimation indisponible';

  @override
  String get feeUiVariesByMarket => 'Varie selon le marché';

  @override
  String get feeUiAvailableAfterAccountSetup =>
      'Disponible après configuration du compte';

  @override
  String get feeUiChooseALargerAmount => 'Choisissez un montant plus élevé';

  @override
  String get feeUiShownInCashApp => 'Affiché dans Cash App';

  @override
  String get feeUiInsufficientBalance => 'Solde insuffisant';

  @override
  String get feeUiUpdatingBalance => 'Mise à jour du solde';

  @override
  String get feeUiBalanceUnavailable => 'Solde indisponible';

  @override
  String get walletImportedConfirmation => 'Portefeuille importé';

  @override
  String get errorCopyGeneric => 'Un problème est survenu. Réessayez.';

  @override
  String get errorCopyOffline =>
      'Vous semblez hors ligne. Vérifiez votre connexion et réessayez.';

  @override
  String get errorCopyTimeout => 'Cela a pris trop de temps. Réessayez.';

  @override
  String get errorCopyLocked => 'Déverrouillez d\'abord Kute, puis réessayez.';

  @override
  String get errorCopyBusy =>
      'Votre portefeuille est encore en cours de synchronisation. Réessayez dans un instant.';

  @override
  String get errorCopyInsufficientFunds =>
      'Fonds insuffisants pour couvrir ce montant et les frais de réseau.';

  @override
  String get errorCopyInvalidInput => 'Vérifiez votre saisie et réessayez.';

  @override
  String get sendAmountUnitTitle => 'Montant en';

  @override
  String get sendAmountUnitSubtitle =>
      'Choisissez l\'unité dans laquelle saisir le montant.';

  @override
  String get sendUnitSats => 'Bitcoin, en sats';

  @override
  String get sendUnitBtc => 'Bitcoin';

  @override
  String get currencyNameUsd => 'Dollar américain';

  @override
  String get currencyNameEur => 'Euro';

  @override
  String get currencyNameBrl => 'Réal brésilien';

  @override
  String get currencyNameGbp => 'Livre sterling';

  @override
  String get currencyNameChf => 'Franc suisse';

  @override
  String get chartToolTrendLine => 'Ligne de tendance';

  @override
  String get chartToolLevel => 'Niveau horizontal';

  @override
  String get chartToolRay => 'Rayon';

  @override
  String get chartToolRectangle => 'Rectangle';

  @override
  String get chartToolFibonacci => 'Retracement de Fibonacci';

  @override
  String get chartToolText => 'Note texte';

  @override
  String get chartToolHorizontalRay => 'Rayon horizontal';

  @override
  String get chartToolVerticalLine => 'Ligne verticale';

  @override
  String get chartToolExtendedLine => 'Ligne étendue';

  @override
  String get chartToolParallelChannel => 'Canal parallèle';

  @override
  String get chartToolLongPosition => 'Position long';

  @override
  String get chartToolShortPosition => 'Position short';

  @override
  String get chartToolPriceRange => 'Plage de prix';

  @override
  String get chartToolDateRange => 'Plage de dates';

  @override
  String get chartToolDateAndPriceRange => 'Plage de dates et de prix';

  @override
  String get chartToolsButton => 'Outils';

  @override
  String get chartStyleTitle => 'Style du graphique';

  @override
  String get hlAdvancedChart => 'Graphique avancé';

  @override
  String get optionAdvancedChartSub => 'Dessins et indicateurs';

  @override
  String get optionAboutMarketSub => 'Stats et carnet d\'ordres';

  @override
  String get optionAddMarginSub => 'Plus loin de la liquidation';

  @override
  String get optionPositionDetailsSub => 'Taille, entrée et financement';

  @override
  String optionEndsOn(String date) {
    return 'Fin le $date';
  }

  @override
  String optionEndedOn(String date) {
    return 'Terminé le $date';
  }

  @override
  String get optionHowItResolves => 'Comment c\'est résolu';

  @override
  String get optionViewMarketSub => 'Graphique et cotes';

  @override
  String get optionPredictionDetailsSub => 'Parts et prix payé';

  @override
  String get optionProtectSellSub => 'Vendre à votre prix';

  @override
  String get chartStyleCandles => 'Bougies';

  @override
  String get chartStyleHollow => 'Bougies creuses';

  @override
  String get chartStyleBars => 'Barres';

  @override
  String get chartStyleHeikinAshi => 'Heikin Ashi';

  @override
  String get chartStyleLine => 'Ligne';

  @override
  String get chartStyleArea => 'Aire';

  @override
  String get chartStyleBaseline => 'Ligne de base';

  @override
  String get chartToolGroupLines => 'Lignes';

  @override
  String get chartToolGroupShapes => 'Formes';

  @override
  String get chartToolGroupPositions => 'Positions';

  @override
  String get chartToolGroupMeasure => 'Mesure';

  @override
  String get chartToolGroupNotes => 'Notes';

  @override
  String chartHintTapToPlace(String tool) {
    return 'Appuyez sur le graphique pour placer : $tool';
  }

  @override
  String chartHintDragToPlace(String tool) {
    return 'Faites glisser sur le graphique pour tracer : $tool';
  }

  @override
  String get chartHintAdjust =>
      'Faites glisser une poignée pour ajuster, faites glisser la ligne pour la déplacer.';

  @override
  String get chartHintPickTool =>
      'Choisissez un outil, ou appuyez sur un tracé pour le modifier.';

  @override
  String get chartMoveOrderTitle => 'Déplacer l\'ordre';

  @override
  String get chartMoveOrderCta => 'Déplacer l\'ordre';

  @override
  String chartOrderMoved(String price) {
    return 'Ordre déplacé à $price';
  }

  @override
  String get chartOrderMoveFailed =>
      'L\'ordre n\'a pas pu être déplacé. Il est toujours au même endroit.';

  @override
  String get chartUndo => 'Annuler';

  @override
  String get chartRedo => 'Rétablir';

  @override
  String get chartDelete => 'Supprimer le tracé';

  @override
  String get chartMagnet => 'Aimanter aux prix des bougies';

  @override
  String get chartNoteHint => 'Ajoutez une note à ce graphique';

  @override
  String get chartEditNote => 'Modifier la note';

  @override
  String get chartNeutralColor => 'Couleur neutre';

  @override
  String get chartUpColor => 'Vert';

  @override
  String get chartDownColor => 'Rouge';

  @override
  String get chartHighlightColor => 'Ambre';

  @override
  String get chartVolume => 'Volume';

  @override
  String get chartLogScale => 'Échelle log';

  @override
  String get chartVwapWindow => 'VWAP sur les bougies affichées';

  @override
  String get chartIndicators => 'Indicateurs';

  @override
  String get chartInterval => 'Intervalle';

  @override
  String get chartIntervalMinute => '1 minute';

  @override
  String get chartIntervalMinuteHint => 'Mouvements en direct';

  @override
  String get chartIntervalFiveMinutes => '5 minutes';

  @override
  String get chartIntervalFiveMinutesHint => 'Les variations du jour';

  @override
  String get chartIntervalFifteenMinutes => '15 minutes';

  @override
  String get chartIntervalFifteenMinutesHint => 'La dernière journée';

  @override
  String get chartIntervalHour => '1 heure';

  @override
  String get chartIntervalHourHint => 'Les derniers jours';

  @override
  String get chartIntervalFourHours => '4 heures';

  @override
  String get chartIntervalFourHoursHint => 'Les dernières semaines';

  @override
  String get chartIntervalDay => '1 jour';

  @override
  String get chartIntervalDayHint => 'Les derniers mois';

  @override
  String get chartIntervalWeek => '1 semaine';

  @override
  String get chartIntervalWeekHint => 'Sur le long terme';

  @override
  String get chartSelectTool => 'Sélectionner et modifier les tracés';

  @override
  String get chartStopDrawing => 'Arrêter de tracer';

  @override
  String get chartRemoveAllTitle => 'Supprimer tous les tracés';

  @override
  String get chartRemoveAllBody =>
      'Tous les tracés de ce graphique sont supprimés. Annuler les restaure tant que le graphique reste ouvert.';

  @override
  String get chartRemoveAllCta => 'Tout supprimer';

  @override
  String get portfolioPerformanceUnavailable => 'Performance indisponible';

  @override
  String get portfolioStatRealized => 'Gains réalisés';

  @override
  String get portfolioStatAmountPredicted => 'Montant des prédictions';

  @override
  String get portfolioStatCount => 'Prédictions';

  @override
  String portfolioPredictionEntry(String shares, String price) {
    return '$shares parts à $price';
  }

  @override
  String get ledgerBetReviewTitle => 'Vérifier la prédiction';

  @override
  String get ledgerBetMaxSpend => 'Dépense maximale';

  @override
  String get ledgerBetMinShares => 'Parts minimales avant frais';

  @override
  String get ledgerBetWorstPrice => 'Prix maximal';

  @override
  String get ledgerBetVerifyCash =>
      'Connectez Ledger pour vérifier votre solde Prédictions et vos ordres ouverts.';

  @override
  String get ledgerBetCashUnavailable =>
      'Votre solde Prédictions et vos ordres ouverts n\'ont pas pu être vérifiés. Réessayez.';

  @override
  String get ledgerBetInsufficientCash =>
      'Cette prédiction dépasse vos liquidités disponibles. Déposez ou rendez d\'abord disponibles les fonds arrivés.';

  @override
  String get ledgerBetPending =>
      'Une prédiction précédente est encore en cours de confirmation. Vérifiez son statut avant d\'en placer une autre.';

  @override
  String get ledgerBetSubmitted => 'Prédiction envoyée';

  @override
  String get ledgerBetDetailsChanged =>
      'Les détails du marché ou du compte ont changé. Vérifiez à nouveau la prédiction.';

  @override
  String get ledgerBetUnavailable =>
      'Ce compte Ledger ne peut pas encore placer de prédictions.';

  @override
  String get ledgerBetCheckStatus => 'Vérifier le statut de la prédiction';

  @override
  String get chartPriceDelayed => 'Prix différé';

  @override
  String get chartMaxLeverage => 'Levier maximal';

  @override
  String get chartInstrument => 'Instrument';

  @override
  String get chartYourInvestment => 'Votre investissement';

  @override
  String get chartBoughtAt => 'Acheté à';

  @override
  String get chartSoldAt => 'Vendu à';

  @override
  String get chartManage => 'Gérer';

  @override
  String get chartPositionSize => 'Taille de position';

  @override
  String get chartLeverage => 'Levier';

  @override
  String get chartLiquidationPrice => 'Prix de liquidation';

  @override
  String get chartYouHold => 'Vous détenez';

  @override
  String polyPosIfReaches(String side) {
    return 'Si $side atteint';
  }

  @override
  String get polyPosWorthNow => 'Vaut maintenant';

  @override
  String get polyPosWorthThen => 'Vaudrait';

  @override
  String get polyPosNow => 'Maintenant';

  @override
  String polyPosIfWins(String side) {
    return 'Si $side gagne';
  }

  @override
  String polyPosSetSellAt(String percent) {
    return 'Placer une vente à $percent %';
  }

  @override
  String polyPosSinceBoughtAt(String price) {
    return 'depuis votre achat à $price';
  }

  @override
  String get polyPosDragHint =>
      'Faites glisser l\'aiguille pour voir combien cela vaudrait';

  @override
  String polyPosChangeSince(String percent, String price) {
    return '$percent depuis $price';
  }

  @override
  String polyPosYourAvg(String price) {
    return 'Votre moy. $price';
  }

  @override
  String get chartNoData => 'Aucune donnée';

  @override
  String get ledgerBetPrepared =>
      'Dépenses autorisées. Vérifiez votre prédiction pour continuer.';

  @override
  String get moveAddPredictions => 'Ajouter à Prédictions';

  @override
  String get moveAddInvesting => 'Ajouter à Investir';

  @override
  String get moveWithdrawPredictions => 'Retirer de Prédictions';

  @override
  String get moveWithdrawInvesting => 'Retirer d\'Investir';

  @override
  String get moveBuyBitcoin => 'Acheter du bitcoin';

  @override
  String get dollarDeposit => 'Dépôt en Dollars';

  @override
  String get dollarWithdrawal => 'Retrait en dollars';

  @override
  String get moveSellBitcoin => 'Vendre du bitcoin';

  @override
  String get moveTransfer => 'Transférer';

  @override
  String get moveVerb => 'Transférer';

  @override
  String get moveToBitcoin => 'Déplacer vers Bitcoin';

  @override
  String get moveAdd => 'Ajouter';

  @override
  String get moveWithdraw => 'Retirer';

  @override
  String get moveBuy => 'Acheter';

  @override
  String get moveSell => 'Vendre';

  @override
  String get moveFailure =>
      'Le transfert n\'a pas pu aboutir. Vérifiez son statut avant de réessayer.';

  @override
  String get moveInvestingBalance => 'Votre solde Investir';

  @override
  String moveAmountArrived(String amount) {
    return '$amount arrivé sur votre compte de dépenses';
  }

  @override
  String moveAmountSentWallet(String amount, String name) {
    return '$amount envoyé à $name. En attente de confirmation.';
  }

  @override
  String recoveryCandidateBalance(String amount, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transactions',
      one: '$count transaction',
    );
    return '$amount · $_temp0';
  }

  @override
  String get ledgerBetEnableSpending => 'Autoriser les dépenses de prédictions';

  @override
  String get ledgerSummaryContracts => 'Contrats autorisés';

  @override
  String get ledgerPmEnableShareTrading =>
      'Autoriser la vente et la réclamation des gains';

  @override
  String get feeBitcoinNetwork => 'Réseau Bitcoin';

  @override
  String get feeLightningNetwork => 'Paiement Lightning';

  @override
  String get feePredictions => 'Prédictions';

  @override
  String get feeConversion => 'Conversion de devises';

  @override
  String get feeApp => 'Frais de l\'app';

  @override
  String get feeNoHistory => 'Aucuns frais sur cette période';

  @override
  String get feeTotalPaid => 'Frais totaux';

  @override
  String feeShareOfTotal(String share) {
    return '$share % du total';
  }

  @override
  String feeTransactionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transactions',
      one: '$count transaction',
    );
    return '$_temp0';
  }

  @override
  String chartLastMinutes(int count) {
    return '$count dernières minutes';
  }

  @override
  String get investingMinimumOrderUnknown =>
      'En dessous de la taille minimale d’ordre.';

  @override
  String investingMinimumOrder(String amount) {
    return 'Le minimum est de $amount.';
  }

  @override
  String investingMinimumScaleOrder(String amount) {
    return 'Chaque ordre doit être d\'au moins $amount.';
  }

  @override
  String investingFundingFromBalance(String amount) {
    return '$amount sera prélevé sur votre solde Investir.';
  }

  @override
  String get investingThinMarket =>
      'Ce marché manque de liquidité en ce moment. Vous pourriez obtenir un prix moins bon que celui affiché.';

  @override
  String get investingFeeApprovalFailed =>
      'L\'approbation des frais n\'a pas abouti. Réessayez.';

  @override
  String get investingFeeSettingsUnavailable =>
      'Les réglages de frais Investir n\'ont pas pu être vérifiés. Réessayez.';

  @override
  String get investingViewOrders => 'Voir les ordres';

  @override
  String get investingViewPositions => 'Voir les positions';

  @override
  String get investingBought => 'Acheté';

  @override
  String get investingSold => 'Vendu';

  @override
  String get investingBalanceUpdating =>
      'Votre solde sera mis à jour dans un instant.';

  @override
  String get investingNoFillConfirmed => 'Aucune exécution confirmée';

  @override
  String get investingPartiallyClosed => 'Partiellement clôturée';

  @override
  String get investingPositionClosed => 'Position clôturée';

  @override
  String get investingAmountClosed => 'Montant clôturé';

  @override
  String get investingExitPrice => 'Prix de sortie';

  @override
  String get investingProfitBeforeCosts =>
      'Gain / perte (avant frais et financement)';

  @override
  String get investingStillOpen => 'Toujours ouverte';

  @override
  String get investingOrderAccepted => 'Ordre passé';

  @override
  String get investingCloseOrderAccepted => 'Ordre de clôture passé';

  @override
  String get investingOrderPendingFill =>
      'Votre ordre a été accepté. Il peut s\'exécuter progressivement. Vous pouvez le consulter ou l\'annuler dans Investir.';

  @override
  String get investingCurrentPrice => 'Prix actuel';

  @override
  String get investingInsufficientBalance =>
      'Solde insuffisant pour cet ordre.';

  @override
  String get investingTradeRejected =>
      'La plateforme a refusé cette demande. Vérifiez vos ordres avant de réessayer.';

  @override
  String get investingSubmissionUnknown =>
      'La plateforme n\'a pas confirmé le résultat. Vérifiez vos ordres et votre solde avant de réessayer.';

  @override
  String get betConfirmingWithVenue => 'Confirmation auprès de Polymarket…';

  @override
  String get investingConfirmingWithExchange =>
      'Confirmation auprès de la plateforme…';

  @override
  String get investingOrderNotPlaced =>
      'Cet ordre n\'est pas passé. Rien n\'a été placé.';

  @override
  String get investingApprovalExpired =>
      'Approbation expirée. Vérifiez l\'ordre et approuvez-le à nouveau.';

  @override
  String investingLeverageCapped(int max) {
    return 'Kute limite le levier à ${max}x dans votre région.';
  }

  @override
  String get investingMarginMode => 'Mode de marge';

  @override
  String get investingCrossMargin => 'Solde partagé';

  @override
  String get investingIsolatedMargin => 'Solde séparé';

  @override
  String get investingReturnOnInvestment => 'Retour sur investissement';

  @override
  String get investingCollateral => 'Garantie';

  @override
  String get investingFundingPaid => 'Financement payé';

  @override
  String get investingFundingReceived => 'Financement reçu';

  @override
  String get investingDepositsUnavailable =>
      'Les dépôts Investir sont temporairement indisponibles';

  @override
  String get investingWithdrawalsUnavailable =>
      'Les retraits Investir sont temporairement indisponibles';

  @override
  String get betReceiptCost => 'Coût';

  @override
  String get betReceiptPayout => 'Gain si vous gagnez';

  @override
  String get betReceiptUpdating => 'Mise à jour des montants finaux.';

  @override
  String get betViewPrediction => 'Voir la prédiction';

  @override
  String get betSaleProceeds => 'Produit avant frais';

  @override
  String get betSaleReturn => 'Gain / perte estimé avant frais';

  @override
  String get betAddFundsToPredict => 'Ajoutez des fonds pour prédire';

  @override
  String get betMarketNotReady =>
      'Ce marché n\'est pas encore ouvert. Réessayez dans un instant.';

  @override
  String get betSaleNoBuyers =>
      'Personne n\'achète cette issue pour le moment. Vous pouvez attendre ou garder vos parts.';

  @override
  String get betSaleTooThin =>
      'Il n\'y a pas assez d\'acheteurs à ce prix. Essayez un montant plus faible ou attendez.';

  @override
  String get betSaleBalanceChanged =>
      'Vos parts disponibles ont changé. Actualisez votre position et vérifiez à nouveau.';

  @override
  String get betMarketEndedReview =>
      'Ce marché est terminé. Actualisez votre position pour voir les actions disponibles.';

  @override
  String get betApprovalRefresh =>
      'Votre approbation n\'a pas pu être vérifiée. Vérifiez à nouveau l\'action.';

  @override
  String get betActionNotCompleted =>
      'Cette action n\'a pas abouti. Vérifiez votre solde et votre activité avant de réessayer.';

  @override
  String get investingPerps => 'Perps';

  @override
  String get investingCrypto => 'Crypto';

  @override
  String get investingSpot => 'Spot';

  @override
  String get investingStocks => 'Actions';

  @override
  String get investingCommodities => 'Matières premières';

  @override
  String get investingIndices => 'Indices';

  @override
  String get investingPrelaunch => 'Pré-lancement';

  @override
  String get investingHip3 => 'HIP-3';

  @override
  String get investingKindOwn => 'Spot';

  @override
  String get investingLowLiquidity => 'Faible liquidité';

  @override
  String get investingStats => 'Stats';

  @override
  String investingAboutMarket(String name) {
    return 'À propos de $name';
  }

  @override
  String get investingKindLeveraged => 'Perp';

  @override
  String investingSlipHoldingCost(String amount) {
    return 'Conserver cette position coûte environ $amount par jour au taux actuel.';
  }

  @override
  String investingSlipHoldingPaid(String amount) {
    return 'Au taux actuel, cette position reçoit environ $amount par jour, et cela peut devenir un coût.';
  }

  @override
  String get investingCancelled => 'Ordre annulé';

  @override
  String get investingAllCancelled => 'Ordres annulés';

  @override
  String get investingRecurringStopped => 'Ordre arrêté';

  @override
  String get investingCancelUnconfirmed =>
      'L\'annulation n\'est pas confirmée. Vérifiez vos ordres ouverts avant de réessayer.';

  @override
  String get investingOrderType => 'Type d\'ordre';

  @override
  String get investingReference => 'Référence de l\'ordre';

  @override
  String get investingCloseRemainderNote =>
      'Votre solde sera mis à jour dans un instant. Vérifiez vos ordres ouverts pour tout ordre de clôture restant.';

  @override
  String get betSalePending => 'Statut de la vente en attente';

  @override
  String get betSalePendingDetail =>
      'Aucune exécution n\'est encore confirmée. Vérifiez vos positions et ordres ouverts avant de réessayer.';

  @override
  String get betClaimUpdating =>
      'Récupération confirmée. Le montant crédité est en cours de mise à jour.';

  @override
  String get betClaimAdded => 'Ajouté à votre solde Prédictions.';

  @override
  String get investingCancellationIncomplete =>
      'Certains ordres n\'ont pas pu être identifiés. Rien n\'a été annulé. Actualisez vos ordres et réessayez.';

  @override
  String get investingOrderCount => 'Ordres';

  @override
  String get investingCancellationDetails =>
      'Les montants déjà exécutés restent sur votre compte.';

  @override
  String get betPreviousOrderChecked =>
      'Ordre précédent vérifié. Vérifiez vos ordres et votre solde avant de continuer.';

  @override
  String get walletPortfolioAction => 'Portefeuille';

  @override
  String get seeFullPortfolioAndActivity =>
      'Voir tout le portefeuille et l\'activité';

  @override
  String get walletActionsWalletChanged =>
      'Le portefeuille a changé. Rouvrez le menu des actions pour continuer.';

  @override
  String get ledgerBuilderReviewEach =>
      'Vérifiez chaque prédiction sur votre Ledger. Une configuration ou un envoi incertain met le portefeuille en pause.';

  @override
  String get ledgerBuilderCashUnknown =>
      'Connectez votre Ledger pour vérifier les fonds disponibles.';

  @override
  String get builderRunPaused =>
      'Portefeuille en pause. Vérifiez le statut ci-dessus avant de continuer.';

  @override
  String get builderRunReviewRemaining => 'Vérifier les prédictions restantes';

  @override
  String get builderRunSummary => 'Envois du portefeuille';

  @override
  String get builderOrderStatusPending =>
      'Statut de l\'ordre en attente. Vérifiez son statut avant de continuer.';

  @override
  String get investingTwapPending =>
      'Votre ordre temporisé précédent est peut-être déjà en cours. Les nouveaux ordres temporisés sont bloqués tant que son statut est inconnu. Vérifiez votre compte Hyperliquid avant de continuer.';

  @override
  String get investingTwapPreviouslyAccepted =>
      'L\'ordre temporisé précédent a été accepté. Aucun nouvel ordre n\'a été envoyé. Vérifiez votre compte avant d\'en passer un autre.';

  @override
  String get investingTwapPreviouslyRejected =>
      'L\'ordre temporisé précédent n\'a pas été accepté. Aucun nouvel ordre n\'a été envoyé. Vérifiez l\'ordre avant de réessayer.';

  @override
  String get investingTwapPreviouslyExpired =>
      'La période de l\'ordre temporisé précédent est terminée et son résultat n\'a jamais été confirmé. Aucun nouvel ordre n\'a été envoyé. Vérifiez les exécutions sur votre compte Hyperliquid avant d\'en passer un autre.';

  @override
  String get investingTotal => 'Total Investir';

  @override
  String get predictionsTotal => 'Total Prédictions';

  @override
  String investingInOpenOrders(String amount) {
    return '$amount en ordres ouverts';
  }

  @override
  String get portfolioTabOpen => 'Ouvertes';

  @override
  String get portfolioTabOrders => 'Ordres';

  @override
  String get portfolioTabStatistics => 'Statistiques';

  @override
  String get portfolioBalanceDollars => 'Dollars';

  @override
  String get portfolioRebalance => 'Rééquilibrer';

  @override
  String get portfolioRebalanceMoving => 'Transfert vers USDB…';

  @override
  String get portfolioRebalanceMovingMinutes =>
      'Transfert vers USDB… quelques minutes';

  @override
  String get portfolioRebalanceHeldOrders => 'Bloqué par des ordres ouverts';

  @override
  String get portfolioRebalanceHeldMargin =>
      'Conservé comme marge pour les positions ouvertes';

  @override
  String get portfolioRebalanceBelowMinimum => 'Sous le minimum de transfert';

  @override
  String get portfolioRebalanceNotNow =>
      'Transfert impossible pour l\'instant. Touchez Rééquilibrer pour réessayer.';

  @override
  String get sendMoreThanAvailable => 'C\'est plus que ce dont vous disposez.';

  @override
  String get receiveRequestAmount => 'Demander un montant';

  @override
  String get sendRecentRecipients => 'Récents';

  @override
  String get sendClipboardAddressFound =>
      'Adresse trouvée dans le presse-papiers. L\'utiliser ?';

  @override
  String get useIt => 'Utiliser';

  @override
  String get sendFailedTitle => 'Paiement non envoyé';

  @override
  String get scannerCameraAccessOff =>
      'L\'accès à l\'appareil photo est désactivé. Ouvrez Réglages pour l\'autoriser.';

  @override
  String get openSettings => 'Ouvrir Réglages';

  @override
  String get sendChooseAccountFirst =>
      'Choisissez un compte disponible avant d\'envoyer.';

  @override
  String get sendWaitForFee =>
      'Attendez les frais de réseau, puis vérifiez le paiement.';

  @override
  String get sendFeeEstimateFailed =>
      'Impossible d\'estimer les frais de réseau.';

  @override
  String get lightningInvoiceMemo => 'Paiement à un utilisateur Kute';

  @override
  String get sendEstimatedNetworkFee => 'Frais de réseau estimés';

  @override
  String get searchInvestmentsHint => 'Rechercher des investissements';

  @override
  String get searchPredictionsHint => 'Rechercher des prédictions';

  @override
  String get assetDollars => 'Dollars';

  @override
  String get moveSourceDollarsSubtitle => 'Payer avec votre solde Dollars';

  @override
  String hwSignKeepDeviceNearby(String device) {
    return 'Gardez $device à proximité et déverrouillé.';
  }

  @override
  String get hwSignUnlockJadeTitle => 'Déverrouillez votre Jade';

  @override
  String get hwSignUnlockJadeBody => 'Saisissez votre PIN sur l\'appareil.';

  @override
  String get hwSignReadyTitle => 'Prêt à envoyer';

  @override
  String get hwSignReadyBody =>
      'Votre appareil l\'a signée. Rien ne quitte votre portefeuille tant que vous n\'envoyez pas.';

  @override
  String get hwSignSendingTitle => 'Envoi de votre paiement';

  @override
  String get hwSignSendingBody =>
      'Cela prend quelques secondes. Gardez l\'app ouverte.';

  @override
  String get usdSendTitle => 'Envoyer des dollars';

  @override
  String get usdSendPickCoin =>
      'Choisissez ce que le destinataire reçoit. Vos dollars sont convertis à l\'envoi.';

  @override
  String get usdSendAddressHint => 'Collez l\'adresse du destinataire';

  @override
  String usdSendAddressWrongNetwork(String network) {
    return 'Ce n\'est pas une adresse $network.';
  }

  @override
  String get usdSendRoutesUnavailable =>
      'Les destinations sont en cours de chargement. Réessayez dans un instant.';

  @override
  String get usdSendDestinationsUnavailable =>
      'Aucune destination disponible pour le moment. Vérifiez votre connexion et réessayez.';

  @override
  String usdSendMinimum(String amount) {
    return 'Le montant minimum d\'envoi est de $amount.';
  }

  @override
  String get usdSendNotEnough => 'Vous n\'avez pas autant de dollars.';

  @override
  String get usdSendFailed => 'Envoi impossible. Vos dollars n\'ont pas bougé.';

  @override
  String get receiveOneOffTag => 'un seul paiement';

  @override
  String receiveOneOffExpiresIn(String time) {
    return 'Expire dans $time';
  }

  @override
  String get receiveOneOffLateDepositRepriced =>
      'Un dépôt tardif peut obtenir un autre prix.';

  @override
  String get quotedReceiveWrongCoinWarning =>
      'Mauvaise crypto ou mauvais réseau ? Votre argent peut être perdu.';

  @override
  String get receiveOneOffNewAddress => 'Obtenir une nouvelle adresse';

  @override
  String get usdFlowStepCoin => 'Choisissez une crypto';

  @override
  String get usdSendAmountSubtitle => 'Combien de dollars envoyez-vous ?';

  @override
  String get usdReceiveTitle => 'Recevoir des dollars';

  @override
  String get usdReceivePickCoin =>
      'Choisissez ce qui vous est envoyé. Cela arrive dans vos dollars.';

  @override
  String get usdReceiveRoutesUnavailable =>
      'Les cryptos sont en cours de chargement. Réessayez dans un instant.';

  @override
  String get usdReceiveCoinsUnavailable =>
      'Aucune crypto disponible pour le moment. Vérifiez votre connexion et réessayez.';

  @override
  String get usdReceiveShareStep => 'Partagez ceci';

  @override
  String usdReceiveShareSubtitle(String asset, String network) {
    return 'Envoyez uniquement des $asset sur $network à cette adresse.';
  }

  @override
  String get usdReceiveCreating => 'Configuration de votre adresse.';

  @override
  String get receiveAlsoAccepts => 'Accepte aussi';

  @override
  String receiveAlsoAcceptsMore(int count) {
    return '+$count';
  }

  @override
  String get receiveCoinsLoading =>
      'Les cryptos sont en cours de chargement. Réessayez dans un instant.';

  @override
  String get receiveAlsoAcceptsSubtitle =>
      'Choisissez ce qui vous est envoyé. Cela arrive en bitcoin.';

  @override
  String get receivePickNetwork => 'Quel réseau ?';

  @override
  String get betAdvancedSale => 'Vente avancée';

  @override
  String get betSaleStatusChecked => 'Statut de la vente vérifié';

  @override
  String get betSaleStatusCheckedDetail =>
      'Vérifiez vos positions et ordres ouverts pour voir le résultat de la vente.';

  @override
  String get betSoldConfirming => 'Vendu · confirmation';

  @override
  String get betSaleNotMatched =>
      'Il ne restait plus d\'acheteurs à votre prix, rien n\'a donc été vendu. Vos parts sont en sécurité.';

  @override
  String get betSaleFailedOnChain =>
      'La vente a été appariée mais n\'a pas abouti sur le réseau. Vos parts sont toujours à vous.';

  @override
  String betLimitSellPartial(
      String sold, String total, String price, String remaining) {
    return '$sold parts sur $total vendues à $price. $remaining parts sont toujours en vente à votre prix.';
  }

  @override
  String get betSaleSettlingNote =>
      'Règlement en cours sur le réseau. Votre solde se met à jour dans un instant.';

  @override
  String get betPlacingPrediction => 'Placement de la prédiction…';

  @override
  String get betMatchedConfirming => 'Appariée · confirmation';

  @override
  String get betSettingUpWallet =>
      'Configuration de votre portefeuille Prédictions…';

  @override
  String get betSetupSlow =>
      'Votre compte Prédictions est encore en cours de configuration. Cela peut prendre une minute. Réessayez bientôt.';

  @override
  String get betSetupFailed =>
      'La configuration de votre compte Prédictions n\'a pas pu aboutir. Votre argent est en sécurité. Réessayez.';

  @override
  String get betVenueBalanceRefused =>
      'Solde ou autorisation insuffisants pour ce marché. Votre argent est en sécurité. Essayez un montant plus petit.';

  @override
  String get betVenueSettling =>
      'Polymarket règle encore une transaction précédente sur votre solde. Votre argent est en sécurité. Réessayez dans un instant.';

  @override
  String get betDepositStillConverting =>
      'Votre dépôt est encore en préparation. Réessayez dans un instant.';

  @override
  String get betPreviousStillPlacing =>
      'Votre dernière prédiction est encore en cours de passage. Vérifiez son statut dans un instant.';

  @override
  String get betApprovingSpend => 'Approbation…';

  @override
  String betBuyPartialMarket(String bought, String total, String price) {
    return '$bought parts sur $total achetées à $price. Il n\'y avait plus de vendeurs à votre prix, le reste n\'a donc pas été acheté.';
  }

  @override
  String betSellPartialMarket(String sold, String total, String price) {
    return '$sold parts sur $total vendues à $price. Il n\'y avait plus d\'acheteurs à votre prix, le reste n\'a donc pas été vendu.';
  }

  @override
  String betBuyPartialLimit(String bought, String total, String price) {
    return '$bought parts sur $total achetées à $price. Le reste attend à votre prix dans Ordres ouverts.';
  }

  @override
  String get betBuyNotMatched =>
      'Il ne restait plus de vendeurs à votre prix, rien n\'a donc été acheté. Votre argent n\'a pas été dépensé.';

  @override
  String get betBuyFailedOnChain =>
      'La prédiction a été appariée mais n\'a pas abouti sur le réseau. Votre argent n\'a pas été dépensé.';

  @override
  String get sendAlsoSendsTo => 'Envoie aussi à';

  @override
  String get ledgerSellOrderType => 'Type d\'ordre';

  @override
  String get ledgerSellAdvancedFixedNote =>
      'Ces conditions sont fixes. Votre Ledger vérifie et signe exactement cet ordre.';

  @override
  String get betSharesToSell => 'Parts à vendre';

  @override
  String get betPricePerShare => 'Prix par part';

  @override
  String get betOrderDuration => 'Durée';

  @override
  String get betUntilCanceled => 'Jusqu\'à annulation';

  @override
  String get advancedFillsNow => 'Exécuté tout de suite';

  @override
  String get advancedRests => 'En attente dans le carnet';

  @override
  String get betLimitOrderFilled => 'Ordre limite exécuté';

  @override
  String betLimitBoughtShares(String shares, String outcome, String price) {
    return '$shares parts de $outcome achetées à $price';
  }

  @override
  String betLimitPriceSteps(String step) {
    return 'Choisissez un prix par pas de $step.';
  }

  @override
  String betLimitPriceRange(String low, String high) {
    return 'Choisissez un prix de $low à $high.';
  }

  @override
  String betLimitMinimumShares(String count) {
    return 'Le plus petit ordre ici est de $count parts.';
  }

  @override
  String betSharesInOpenOrders(String count) {
    return '$count parts dans des ordres ouverts';
  }

  @override
  String betSellFreeShares(String count) {
    return 'Seules $count parts sont libres à la vente. Le reste est dans vos ordres ouverts.';
  }

  @override
  String get ordersCancelAllTitle => 'Annuler tous les ordres ?';

  @override
  String ordersCancelAllBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cela supprime $count ordres ouverts :',
      one: 'Cela supprime 1 ordre ouvert :',
    );
    return '$_temp0';
  }

  @override
  String get ordersKeep => 'Garder les ordres';

  @override
  String get betOrderTypeRow => 'Type d\'ordre';

  @override
  String get betReservedRow => 'Réservé';

  @override
  String get betProceedsToPredictions => 'Vers Prédictions';

  @override
  String get betYourPosition => 'Votre position';

  @override
  String get betAdvancedSaleSellingAll => 'Vente de toute votre position';

  @override
  String get moveWithdrawDestinationHint =>
      'Choisissez ce qui arrive sur votre compte de dépenses.';

  @override
  String get moveDestDollarsSubtitle => 'Vers votre solde Dollars';

  @override
  String get moveConversionOngoing => 'Conversion en cours';

  @override
  String get quotedReceiveExpired =>
      'Cette adresse a expiré. N\'envoyez pas d\'autre paiement. Consultez Activité si vous avez déjà payé.';

  @override
  String quotedReceiveExpectedOutput(String amount) {
    return 'Montant attendu : $amount';
  }

  @override
  String get quotedReceiveWalletChanged =>
      'Votre compte a changé. Fermez ceci et recommencez.';

  @override
  String get onetimeRefundAddressTitle => 'Adresse de retour';

  @override
  String get optionalLabel => 'Facultatif';

  @override
  String get quotedReceiveReturnsTo => 'Renvoyé à';

  @override
  String activityReturnedTo(String address, String network) {
    return 'Renvoyé à $address sur $network';
  }

  @override
  String stepUpReasonWithdrawWithSourceFee(
      String amount, String fee, String total) {
    return 'Confirmer le retrait de $amount, avec jusqu\'à $fee de frais de réseau. Débit maximal : $total.';
  }

  @override
  String get errorCopyActivationFeeUnavailable =>
      'Impossible de vérifier les frais d\'activation du réseau. Réessayez.';

  @override
  String get errorCopyActivationFeeChanged =>
      'Les frais d\'activation du réseau ont changé. Vérifiez à nouveau ce retrait.';

  @override
  String get errorCopyActivationFeeBalanceRequired =>
      'Laissez 1 USDC disponible pour les frais d\'activation du réseau, puis réessayez.';

  @override
  String get salProgressPreparing => 'Préparation de votre réponse…';

  @override
  String get salProgressReading => 'Lecture de votre question…';

  @override
  String get salProgressConnecting => 'Rapprochement des détails…';

  @override
  String get salProgressWriting => 'Mise en mots…';

  @override
  String get salProgressChecking => 'Vérification des détails…';

  @override
  String get receiveOwnRefundAddress =>
      'Pour les remboursements, utilisez votre propre adresse de portefeuille qui ne requiert ni mémo ni tag.';

  @override
  String get standingDepositsRefund => 'Demander un remboursement';

  @override
  String get standingDepositsRefundRequested =>
      'Remboursement demandé. Il n\'a pas encore été envoyé.';

  @override
  String get standingDepositsRefundNote =>
      'Renvoyez ce dépôt vers une adresse que vous contrôlez sur le réseau source. Des frais de réseau peuvent s\'appliquer.';

  @override
  String get standingDepositsOperatorRefund =>
      'Ce dépôt nécessite l\'assistance du prestataire pour être renvoyé.';

  @override
  String get standingDepositsUnknownRefund =>
      'Le statut du remboursement est en cours de vérification. N\'envoyez pas d\'autre demande.';

  @override
  String get activityNeedsReturn => 'À renvoyer';

  @override
  String get activityReturnRequested => 'Renvoi demandé';

  @override
  String get betOrderAcceptedPendingFill =>
      'Ordre accepté. Vérifiez vos positions et ordres ouverts pour l\'exécution.';

  @override
  String get betAccountUnavailable =>
      'Impossible de vérifier votre compte Prédictions. Actualisez Prédictions et réessayez.';

  @override
  String get betConnectionUnavailable =>
      'Impossible de joindre Polymarket. Vérifiez votre connexion et réessayez.';

  @override
  String get betConnectionSlowNotSent =>
      'Votre connexion est lente et cet ordre n\'est pas passé.';

  @override
  String get betFeesUnavailable =>
      'Impossible de vérifier les frais de transaction. Actualisez l\'estimation et réessayez.';

  @override
  String get betMarketUnavailable =>
      'Ce marché n\'est pas prêt à accepter cet ordre. Actualisez le marché et réessayez.';

  @override
  String get betOrderFormatRejected =>
      'Polymarket a refusé le format de l\'ordre. Aucun ordre n\'a été passé.';

  @override
  String get betBuyLiquidityUnavailable =>
      'Pas assez de parts disponibles à ce prix. Essayez un montant plus faible ou attendez.';

  @override
  String get betSideMismatchStopped =>
      'L\'ordre ne correspondait pas au côté choisi, donc rien n\'a été placé. Vérifiez votre choix et réessayez.';

  @override
  String betBuyFillsUpTo(String amount) {
    return 'Jusqu\'à $amount peut être exécuté maintenant à ce prix. Rien n\'a été acheté. Essayez ce montant ou moins.';
  }

  @override
  String betBuyPriceMoved(String price, String limit) {
    return 'Le prix est passé à $price, au-delà de votre limite de $limit, donc rien n\'a été acheté. Réessayez au nouveau prix.';
  }

  @override
  String betSlipMaxAt(String price) {
    return 'Jusqu\'à $price par part';
  }

  @override
  String betRetryAtPrice(String price) {
    return 'Réessayer à $price';
  }

  @override
  String betSellPriceMoved(String price, String limit) {
    return 'Le prix est passé à $price, sous votre limite de $limit, donc rien n\'a été vendu. Réessayez au nouveau prix.';
  }

  @override
  String get walletsInvestingAndPredictions => 'Investir et Prédictions';

  @override
  String get walletsEvmKey => 'Clé Investir et Prédictions';

  @override
  String get walletsInvestingAccount => 'Compte Investir';

  @override
  String get walletsInvestingAccountNote =>
      'Vos fonds Investir sur Hyperliquid se trouvent à cette adresse. C\'est l\'adresse de votre clé Investir et Prédictions. Peut être partagée sans risque. Elle ne donne pas accès à vos fonds.';

  @override
  String get walletsPredictionsWallet => 'Portefeuille Prédictions';

  @override
  String get walletsPredictionsWalletNote =>
      'Vos fonds Prédictions se trouvent dans ce smart wallet sur Polymarket, contrôlé par votre clé Investir et Prédictions. Peut être partagé sans risque. Il ne donne pas accès à vos fonds.';

  @override
  String get walletsEvmNotSetUp => 'Pas encore configuré';

  @override
  String get walletsEvmFormatStandard => 'Format standard';

  @override
  String get walletsEvmFormatLegacy => 'Ancien format';

  @override
  String get walletsPrivateKey => 'Clé privée';

  @override
  String get walletsPrivateKeyWarning =>
      'Toute personne qui possède cette clé contrôle vos fonds Investir et Prédictions. Ne la partagez jamais.';

  @override
  String get walletsShowPrivateKey => 'Afficher la clé';

  @override
  String get walletsPrivateKeyCopied =>
      'Clé copiée. Le presse-papiers s\'efface dans 60 secondes.';

  @override
  String get walletsPrivateKeyUnavailable =>
      'Impossible de lire cette clé. Réessayez.';

  @override
  String get settingsNotifications => 'Notifications';

  @override
  String get settingsNotificationsOn => 'Activées';

  @override
  String get settingsNotificationsOffTapToTurnOn =>
      'Désactivées · Appuyez pour activer';

  @override
  String get settingsNotificationsOffOpenSystemSettings =>
      'Désactivées · Activez-les dans les Réglages de l\'appareil';

  @override
  String get settingsNotificationsSystemSettingsHint =>
      'Activez les notifications pour Kute dans l\'app Réglages de votre appareil.';

  @override
  String get buyUnavailableTitle => 'Achat indisponible';

  @override
  String get buyUnavailableBody =>
      'Aucun prestataire d\'achat n\'est disponible pour le moment.';

  @override
  String get capabilityComingSoon => 'Bientôt disponible.';

  @override
  String get capabilityRegionRestricted =>
      'Cette fonctionnalité est restreinte dans la région où semble se trouver votre connexion internet. Si vous n\'êtes pas là-bas, vérifiez vos réglages VPN.';

  @override
  String get capabilityUpdateRequired =>
      'Mettez Kute à jour vers la dernière version pour utiliser cette fonctionnalité.';

  @override
  String get capabilityDeviceRestricted =>
      'Cette fonctionnalité n\'est pas disponible sur cet appareil.';

  @override
  String get capabilityAccountRestricted =>
      'Cette fonctionnalité n\'est pas encore disponible pour votre compte.';

  @override
  String get capabilityCountryUnknown =>
      'Impossible de vérifier votre région avec Kute. Réessayez.';

  @override
  String get capabilityPolicyUnavailable =>
      'Impossible de vérifier la disponibilité avec Kute. Réessayez.';

  @override
  String get capabilityOfflineGrace =>
      'Kute est injoignable pour le moment. Ceci reste disponible d\'après votre dernière vérification.';

  @override
  String get capabilityUnavailable =>
      'Cette fonctionnalité est actuellement indisponible dans Kute.';

  @override
  String leverageCapExceeded(int maxLeverage) {
    return 'Un levier supérieur à ${maxLeverage}x n\'est pas disponible dans votre région.';
  }

  @override
  String providerRegionRestricted(String provider) {
    return '$provider est restreint dans la région où semble se trouver votre connexion internet. Si vous n\'êtes pas là-bas, vérifiez vos réglages VPN.';
  }

  @override
  String providerAvailabilityUnknown(String provider) {
    return 'Impossible de vérifier la disponibilité avec $provider. Réessayez.';
  }

  @override
  String get tradingNotAvailableInRegion =>
      'Ce service n\'est pas disponible dans votre région.';

  @override
  String get gateNotAvailableFromConnection =>
      'Indisponible depuis cette connexion';

  @override
  String get gatePredictionsUnavailable => 'Prédictions indisponibles';

  @override
  String get gateInvestingUnavailable => 'Investir indisponible';

  @override
  String get capabilityRegionTitle => 'Indisponible dans votre région';

  @override
  String get capabilityNotAvailableNow => 'Indisponible pour le moment';

  @override
  String capabilityRegionTitleNamed(String regions) {
    return 'Indisponible dans $regions';
  }

  @override
  String get capabilityRegionCheckVpn =>
      'Si vous n\'êtes pas là-bas, vérifiez vos réglages VPN.';

  @override
  String get checkConnection => 'Vérifier la connexion';

  @override
  String get gateUnavailableTitle => 'Indisponible';

  @override
  String get ledgerInvestingUnavailable =>
      'Investir avec Ledger est actuellement indisponible.';

  @override
  String get ledgerPredictionsUnavailable =>
      'Prédictions avec Ledger est actuellement indisponible.';

  @override
  String get salActionUnavailable => 'Cette action n\'est pas disponible.';

  @override
  String get salPredictionMarketUnavailable =>
      'Ce marché de prédiction est indisponible.';

  @override
  String get salMarketUnavailable => 'Ce marché est indisponible.';

  @override
  String get salOpenFromOrder =>
      'Ouvrez Demander à Sal depuis l\'ordre pour utiliser cette commande.';

  @override
  String get salCouldNotOpenMarket =>
      'Impossible d\'ouvrir ce marché. Réessayez.';

  @override
  String get sendUnsupportedAddressFormat =>
      'Format d\'adresse non pris en charge ou invalide';

  @override
  String get errorCopyDepositTermsChanged =>
      'Les conditions de dépôt ont changé. Réessayez.';

  @override
  String get errorCopyReusableDepositTermsChanged =>
      'Les conditions de dépôt réutilisable ont changé. Utilisez une adresse de dépôt à usage unique.';

  @override
  String get errorCopyFeesUnavailable =>
      'Impossible de charger les frais. Réessayez.';

  @override
  String get errorCopyWalletNameLength =>
      'Saisissez un nom de portefeuille de 60 caractères maximum.';

  @override
  String get errorCopyUnsupportedAddressType =>
      'Choisissez un type d\'adresse Bitcoin pris en charge.';

  @override
  String get errorCopyInvalidTwelveWords =>
      'Saisissez une phrase de récupération valide de 12 mots.';

  @override
  String get feeUiEstimatedFees => 'Frais estimés';

  @override
  String get feeUiNetworkActivation => 'Activation du réseau';

  @override
  String get feeUiNetworkActivationUpTo => 'Activation du réseau (jusqu\'à)';

  @override
  String get feeUiFeeSettingsUnavailable => 'Réglages de frais indisponibles';

  @override
  String get fillExecutionPrice => 'Prix d\'exécution';

  @override
  String get fillDirection => 'Sens';

  @override
  String get fillId => 'ID d\'exécution';

  @override
  String get ledgerTotalWithdrawal => 'Retrait total';

  @override
  String get hlFillLiquidated => 'Position liquidée';

  @override
  String get hlFillBoughtAsset => 'Actif acheté';

  @override
  String get hlFillSoldAsset => 'Actif vendu';

  @override
  String get hlFillOpened => 'Position ouverte';

  @override
  String get hlFillClosed => 'Position clôturée';

  @override
  String get hlFillReversed => 'Position inversée';

  @override
  String get hlFillAdded => 'Position renforcée';

  @override
  String get hlFillReduced => 'Position réduite';

  @override
  String get hlFillTradeFilled => 'Ordre exécuté';

  @override
  String notificationsNewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nouvelles notifications',
      one: '$count nouvelle notification',
    );
    return '$_temp0';
  }

  @override
  String get notificationsSheetTitle => 'Vos notifications';

  @override
  String get notificationsLoadFailedRetry =>
      'Impossible de charger les notifications. Réessayer';

  @override
  String get notificationsEmpty =>
      'Les prédictions réglées et les clôtures de positions apparaissent ici.';

  @override
  String get hlActivityRefreshFailedRetry =>
      'Impossible d\'actualiser les ordres. Réessayer';

  @override
  String poweredByProvider(String provider) {
    return 'Fourni par $provider';
  }

  @override
  String comingSoonWorkingOn(String title) {
    return 'Nous travaillons dur pour apporter $title à Kute. Restez à l\'écoute !';
  }

  @override
  String pendingDepositArriving(String amount) {
    return '≈ $amount en arrivée · dépôt en cours';
  }

  @override
  String pendingWithdrawalLeaving(String amount) {
    return '≈ $amount en sortie · retrait en cours';
  }

  @override
  String get btcPredictPriceToBeat => 'Prix à battre';

  @override
  String get liveBadge => 'En direct';

  @override
  String get addWalletCreateNew => 'Créer un portefeuille';

  @override
  String get addWalletCreateNewSubtitle =>
      'Configuration instantanée pour les dépenses du quotidien.';

  @override
  String get addWalletRecover => 'Récupérer un portefeuille';

  @override
  String get addWalletRecoverSubtitle =>
      'Restaurer avec 12/24 mots de récupération.';

  @override
  String get addWalletSeedSignerSubtitle => 'Signataire DIY isolé';

  @override
  String get addWalletKruxSubtitle => 'Signataire isolé open source';

  @override
  String get addWalletOther => 'Autre portefeuille';

  @override
  String get addWalletOtherSubtitle => 'QR code, fichier ou copier-coller';

  @override
  String get addWalletTrackSubtitle =>
      'Suivre n\'importe quelle adresse Bitcoin (lecture seule).';

  @override
  String addWalletImportDevice(String device) {
    return 'Importer $device';
  }

  @override
  String get addWalletImportWallet => 'Importer un portefeuille';

  @override
  String get btcSetupSubtitle =>
      'Créez un nouveau portefeuille ou restaurez-en un existant.';

  @override
  String get btcSetupCreateSubtitle =>
      'Un portefeuille distinct avec une nouvelle phrase de récupération de 12 mots.';

  @override
  String get btcSetupRecoverTitle => 'Récupérer avec 12 mots';

  @override
  String get btcSetupRecoverSubtitle =>
      'Restaurez votre portefeuille Bitcoin avec sa phrase de récupération.';

  @override
  String get btcSetupUnlockFirst =>
      'Déverrouillez Kute avant d\'ajouter un portefeuille.';

  @override
  String get btcSetupCreateFailed =>
      'Impossible de créer le portefeuille Bitcoin. Vérifiez le nom et réessayez.';

  @override
  String get btcSetupCreateTitle => 'Créer un portefeuille Bitcoin';

  @override
  String get btcSetupCreateBody =>
      'Envoyez et recevez du Bitcoin avec une phrase de récupération distincte de 12 mots.';

  @override
  String get btcSetupBackupTitle => 'Sauvegardez vos 12 mots';

  @override
  String get btcSetupBackupBody =>
      'Notez-les dans un endroit sûr. Vous en aurez besoin pour récupérer ce portefeuille.';

  @override
  String get btcSetupCreateOrRecover => 'Créer ou récupérer avec 12 mots';

  @override
  String get kuteTagline01 =>
      'L\'ancien système n\'a pas été conçu pour vous. Alors on en a conçu un nouveau.';

  @override
  String get kuteTagline02 =>
      'Ils ont rendu l\'argent compliqué. Nous l\'avons rendu simple.';

  @override
  String get kuteTagline03 =>
      'Pas besoin de permission pour bâtir votre patrimoine.';

  @override
  String get kuteTagline04 => 'Votre argent. Votre avenir. Vos règles.';

  @override
  String get kuteTagline05 =>
      'Possédez un peu aujourd\'hui. Possédez votre avenir demain.';

  @override
  String get kuteTagline06 =>
      'Arrêtez de louer votre avenir. Commencez à le posséder.';

  @override
  String get kuteTagline07 =>
      'L\'avenir appartient à ceux qui le construisent.';

  @override
  String get kuteTagline08 =>
      'Vous n\'êtes pas en retard. Vous ne faites que commencer.';

  @override
  String get kuteTagline09 => 'Les grandes choses commencent petit.';

  @override
  String get kuteTagline10 =>
      'Le plus dur, c\'est de commencer. C\'est déjà fait.';

  @override
  String get kuteTagline11 =>
      'Les beaux jours ne viendront pas tout seuls. Vous les construisez.';

  @override
  String get kuteTagline12 =>
      'Le meilleur moment pour commencer, c\'était hier. Le deuxième meilleur, c\'est maintenant.';

  @override
  String get splashTagline => 'Le changement commence par vous';

  @override
  String get shareCodeTitle => 'Invitez vos amis, gagnez ensemble';

  @override
  String get shareCodeStartUsing => 'Commencer avec Kute';

  @override
  String get shareCodeSettingUp => 'Création de votre code…';

  @override
  String get shareCodeTimedOut =>
      'Votre code est en cours de création. Vous le trouverez à tout moment dans Paramètres → Programme de parrainage.';

  @override
  String get referrerCaptureInvalid =>
      'Nous n\'avons pas pu vérifier votre code d\'invitation. Saisissez-le manuellement si vous en avez un.';

  @override
  String get referrerCodeNotFound =>
      'Nous n\'avons pas trouvé ce code. Vérifiez-le avec votre ami.';

  @override
  String get referrerCodeNetwork =>
      'Impossible de vérifier le code. Vérifiez votre connexion et réessayez.';

  @override
  String referrerPartnerInvite(String tier) {
    return 'Invitation partenaire $tier';
  }

  @override
  String get referrerGotCode => 'Vous avez le code d\'un ami ?';

  @override
  String get referrerCodeAdded => 'Code ajouté';

  @override
  String get referrerAddLater =>
      'Vous pouvez aussi l\'ajouter plus tard dans Paramètres → Programme de parrainage (sous 7 jours).';

  @override
  String get referrerSkip => 'Passer, je n\'ai pas de code';

  @override
  String get recoverBtcFailed =>
      'Impossible de récupérer le portefeuille Bitcoin. Vérifiez les 12 mots et réessayez.';

  @override
  String get recoverOriginalAddressType => 'Type d\'adresse d\'origine';

  @override
  String get recoverOriginalAddressTypeSubtitle =>
      'Choisissez le type utilisé par le portefeuille que vous restaurez.';

  @override
  String recoverAddressesStartWith(String prefix) {
    return 'Les adresses commencent par $prefix';
  }

  @override
  String recoverPasskeyCreated(String date) {
    return 'Créé le $date';
  }

  @override
  String get recoverFoundOnDevice =>
      'Trouvé sur cet appareil. Vérifiez que le solde semble correct avant de restaurer.';

  @override
  String get recoverOlderVersionSection =>
      'D’une version précédente sur ce téléphone';

  @override
  String get recoverOlderVersionWallet =>
      'Portefeuille d’une version précédente';

  @override
  String get recoverOlderVersionNeedsPin =>
      'S’ouvre avec le code PIN de cette version';

  @override
  String get recoverOlderVersionIcloud =>
      'Enregistrée dans le trousseau iCloud';

  @override
  String get recoverOlderVersionEnterPin =>
      'Saisissez le code PIN utilisé par cette version';

  @override
  String get recoverOlderVersionFailed =>
      'Impossible de restaurer cette copie.';

  @override
  String get restoreRescueOfferBody =>
      'Des copies de vos portefeuilles issues d’une version précédente de Kute sont encore sur ce téléphone. Les utiliser plutôt que de repartir de zéro ?';

  @override
  String get restoreRescueOfferConfirm => 'Utiliser les copies enregistrées';

  @override
  String recoverConfirmWallet(String wallet) {
    return 'Confirmez pour ouvrir $wallet.';
  }

  @override
  String get btcSetupCreateTitleShort => 'Créer un portefeuille';

  @override
  String get btcSetupWalletNameHint => 'Nom du portefeuille';

  @override
  String get salControlUnavailable =>
      'Cette commande n\'est pas disponible sur cet écran.';

  @override
  String get salChatWith => 'Discuter avec Sal';

  @override
  String get salUnavailable => 'Sal est indisponible pour le moment.';

  @override
  String get salDisclaimer =>
      'Informations factuelles par IA. Pas un conseil en investissement.';

  @override
  String get salAskQuestionHint => 'Posez une question';

  @override
  String get salStopResponse => 'Arrêter la réponse';

  @override
  String get salSendQuestion => 'Envoyer la question';

  @override
  String get salPrivateDetailsRemoved => 'Données privées supprimées';

  @override
  String get salPrivateInputBlocked =>
      'Retirez les données privées comme les adresses de portefeuille, phrases de récupération, adresses e-mail ou montants de comptes personnels, puis posez une question générale.';

  @override
  String get salAlreadyAccepted =>
      'Cette question a déjà été acceptée. Elle n\'a pas consommé une autre question de votre quota quotidien.';

  @override
  String get salResponseStopped => 'Réponse arrêtée.';

  @override
  String get salResponseStoppedEarly => 'Réponse arrêtée avant la fin.';

  @override
  String get salResetNextDaily => 'à la prochaine réinitialisation quotidienne';

  @override
  String salResetAt(String time, String day, String month) {
    return 'à $time le $day/$month';
  }

  @override
  String salDailyLimit(String reset) {
    return 'Vous avez utilisé vos questions du jour. Votre quota se réinitialise $reset. Vous pouvez toujours rechercher des marchés.';
  }

  @override
  String salRetryInMinutes(int minutes) {
    return 'dans environ $minutes minutes';
  }

  @override
  String get salRetryInAMinute => 'dans environ une minute';

  @override
  String get salRetryInAMoment => 'dans un instant';

  @override
  String salRateLimited(String when) {
    return 'Vous avez atteint votre limite de questions pour le moment. Reposez votre question $when.';
  }

  @override
  String get salCouldNotCompose =>
      'Désolé, je n\'ai pas pu formuler de réponse pour l\'instant. Pouvez-vous reformuler ?';

  @override
  String get salStubReceiveLightning =>
      'Dans Kute, appuyez sur Recevoir et sélectionnez le portefeuille de dépenses. Vous pouvez partager son adresse Lightning ou son QR code. Pour demander un montant précis, ouvrez « Plus d\'options », choisissez « Demander un montant précis », saisissez le montant et appuyez sur « Créer une demande ». Partagez la demande ou le QR code avec l\'expéditeur. Un compte Bitcoin classique, matériel ou en lecture seule reçoit on-chain. Sélectionnez le portefeuille de dépenses pour recevoir via Lightning.';

  @override
  String get salStubReceiveBitcoin =>
      'Dans Kute, appuyez sur Recevoir et sélectionnez le compte qui doit recevoir le Bitcoin. Partagez son adresse Bitcoin ou son QR code avec l\'expéditeur. Le portefeuille de dépenses accepte aussi Lightning. Un compte Bitcoin classique reçoit directement on-chain.';

  @override
  String get salStubSendBuy =>
      'Dans Kute, appuyez sur Recevoir pour obtenir du Bitcoin depuis un autre portefeuille. Pour acheter, appuyez sur Achat dans Accueil et suivez le parcours d\'achat Cash App. Pour envoyer, appuyez sur Envoyer, sélectionnez le compte source, saisissez le montant, puis scannez ou collez le destinataire dans « Envoyer à ». Vérifiez la destination et les frais, puis confirmez le paiement. Les comptes Bitcoin classiques envoient on-chain. Le portefeuille de dépenses accepte aussi Lightning. Ouvrir une position Investir sur le bitcoin ne place pas de Bitcoin dans un portefeuille.';

  @override
  String get salStubWallets =>
      'Kute dispose d\'un portefeuille de dépenses pour Bitcoin et Lightning. Dans Ajouter un compte, « Portefeuille Bitcoin » crée un compte on-chain distinct avec une nouvelle phrase de récupération de 12 mots, ou récupère une phrase existante. Sa sauvegarde apparaît séparément dans Seeds. Les comptes en lecture seule suivent du Bitcoin sans stocker de clés de signature. Gardez tous vos mots de récupération privés et saisissez-les uniquement dans l\'écran de récupération du portefeuille, jamais dans Sal.';

  @override
  String get salStubLimitOrder =>
      'Un ordre limite fixe le prix le plus élevé que vous paierez à l\'achat ou le prix le plus bas que vous accepterez à la vente. Il peut être exécuté en partie ou rester non exécuté si le marché n\'atteint pas ce prix.';

  @override
  String get salStubLeverage =>
      'Le levier crée une exposition supérieure à la marge qui soutient une position. Il amplifie les gains et les pertes. La liquidation peut survenir lorsque la marge ne satisfait plus l\'exigence de maintien du marché.';

  @override
  String get salStubFunding =>
      'Les contrats perpétuels n\'ont pas d\'échéance. Les paiements de financement entre positions long et short aident à maintenir le prix du contrat proche de son prix de référence. Le taux et la partie qui paie peuvent changer.';

  @override
  String get salStubRecoveryPhrase =>
      'Une phrase de récupération peut restaurer l\'accès à un portefeuille. Toute personne qui la possède peut contrôler le portefeuille. Gardez-la privée et ne la collez jamais dans Sal ou dans un chat d\'assistance.';

  @override
  String get salStubApy =>
      'L\'APY désigne un rendement annualisé qui inclut les intérêts composés. Un taux affiché peut changer et ne garantit pas les rendements futurs.';

  @override
  String get salStubPredictionMarket =>
      'Un marché de prédiction échange des contrats liés à un événement défini. Les règles de résolution publiées par le marché déterminent le résultat. Les prix reflètent l\'activité des échanges et ne garantissent pas l\'issue.';

  @override
  String get salStubStocksPerps =>
      'Une action représente une part de propriété dans une entreprise. Un contrat perpétuel est un dérivé sans échéance qui peut comporter des risques de financement et de liquidation. Un perpétuel lié à une action ne donne pas la propriété des actions de l\'entreprise.';

  @override
  String get salStubOffline =>
      'Sal ne peut pas récupérer les informations publiques actuelles pour le moment. Réessayez dans peu de temps. Vous pouvez toujours poser une question générale sur les types d\'ordres, le levier ou les marchés de prédiction.';

  @override
  String get salStubLiveUnavailable =>
      'Les informations en direct sont indisponibles.';

  @override
  String searchNoResultsFor(String query) {
    return 'Aucun résultat pour « $query »';
  }

  @override
  String get searchTypeToSearchMarkets => 'Tapez pour rechercher des marchés';

  @override
  String get searchMarketsHint => 'Rechercher des marchés';

  @override
  String get searchYourWallet => 'Rechercher dans votre portefeuille';

  @override
  String get searchNoMatchingActivity => 'Aucune activité correspondante';

  @override
  String searchYourPosition(String outcome) {
    return 'Votre position · $outcome';
  }

  @override
  String searchMoreWaysToTrade(int count, String ticker) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count autres façons de trader $ticker',
      one: '1 autre façon de trader $ticker',
    );
    return '$_temp0';
  }

  @override
  String get searchSearchingMarkets => 'Recherche de marchés…';

  @override
  String get searchFilterAll => 'Tout';

  @override
  String get searchSearching => 'Recherche…';

  @override
  String get salViewMarket => 'Voir le marché';

  @override
  String get salPredictionsMarket => 'Marché Prédictions';

  @override
  String get salMarket => 'Marché';

  @override
  String get salStockLinkedInvestingMarket =>
      'Marché Investir lié à une action';

  @override
  String get salCryptoInvestingMarket => 'Marché Investir crypto';

  @override
  String get salSpotMarket => 'Marché spot';

  @override
  String get salStockLinkedSpotMarket => 'Marché spot lié à une action';

  @override
  String get salInvestingMarket => 'Marché Investir';

  @override
  String salSemanticsLabel(String label) {
    return 'Sal. $label';
  }

  @override
  String get salSectionPublicActivity => 'Activité publique';

  @override
  String get salMarkPrice => 'Prix de marque';

  @override
  String get salResolutionRules => 'Règles de résolution';

  @override
  String get salStockLinkedDisclaimer =>
      'Produit lié à une action, sans propriété des actions sous-jacentes.';

  @override
  String salAsOf(String date) {
    return 'Au $date';
  }

  @override
  String get salShowLess => 'Afficher moins';

  @override
  String salShowMore(int count) {
    return 'Afficher $count de plus';
  }

  @override
  String salTransactionDate(String date) {
    return 'Transaction : $date';
  }

  @override
  String salDisclosedDate(String date) {
    return 'Déclaré : $date';
  }

  @override
  String get salCouldNotOpenSource => 'Impossible d\'ouvrir cette source.';

  @override
  String get tnPredictionWon => 'Prédiction gagnée';

  @override
  String get tnPredictionLost => 'Prédiction perdue';

  @override
  String get tnPredictionSettled => 'Prédiction réglée';

  @override
  String get tnPredictionBought => 'Prédiction achetée';

  @override
  String get tnPredictionSold => 'Prédiction vendue';

  @override
  String get tnTradeClosedProfit => 'Position clôturée en gain';

  @override
  String get tnTradeClosed => 'Position clôturée';

  @override
  String get tnClosingFill => 'Exécution de clôture';

  @override
  String get tnSettlementPayout => 'Paiement du règlement';

  @override
  String get tnPositionCostBasis => 'Prix de revient de la position';

  @override
  String get tnReturnLessCost => 'Rendement moins le prix de revient';

  @override
  String get tnProfitDetails => 'Détails du gain';

  @override
  String get tnFeesMayAffect =>
      'Des frais supplémentaires peuvent affecter le gain net';

  @override
  String get tnResult => 'Résultat';

  @override
  String get tnCheckClaimStatus =>
      'Ouvrez Positions pour vérifier le statut de la récupération';

  @override
  String get tnNetProfit => 'Gain net';

  @override
  String get tnTradingPnl => 'Gains des ordres';

  @override
  String get tnAllTradingFees => 'Tous les frais de transaction';

  @override
  String get tnFunding => 'Financement reçu / payé';

  @override
  String get tnIncludes => 'Inclut';

  @override
  String get tnIncludesAllCloses =>
      'Ouverture, clôtures partielles et clôture finale';

  @override
  String get tnClosedPnlExchange => 'Gains clôturés (plateforme)';

  @override
  String get tnFillFee => 'Frais d\'exécution';

  @override
  String get tnFilledSize => 'Taille exécutée';

  @override
  String get tnFillPrice => 'Prix d\'exécution';

  @override
  String get tnAccounting => 'Comptabilité';

  @override
  String get tnSeeTradeHistory =>
      'Consultez l\'historique des ordres pour tous les frais et financements';

  @override
  String get tnClaimCredited => 'Récupération créditée';

  @override
  String get tnAverageFillPrice => 'Prix d\'exécution moyen';

  @override
  String get tnTransaction => 'Transaction';

  @override
  String get tnFullPosition => 'Position complète';

  @override
  String get tnPrediction => 'Prédiction';

  @override
  String txValueAtTx(String value, String change) {
    return 'Valeur à la tx : $value  ($change %)';
  }

  @override
  String get txTypeToken => 'Jeton';

  @override
  String get txTypeOnChainWithdrawal => 'Retrait on-chain';

  @override
  String get txTypeOnChain => 'On-chain';

  @override
  String get txTypeUnknown => 'Inconnu';

  @override
  String get openInvestPlacementFailed => 'Échec du placement';

  @override
  String get openInvestUpdatingPosition => 'Mise à jour de la position…';

  @override
  String get openInvestOpenPredictions => 'Prédictions ouvertes';

  @override
  String get openInvestPositionsUnavailable => 'Positions indisponibles';

  @override
  String get openInvestNoOpenPredictions => 'Aucune prédiction ouverte';

  @override
  String get openInvestNoOpenInvestments => 'Aucun investissement ouvert';

  @override
  String openInvestHeld(String amount) {
    return '$amount détenu';
  }

  @override
  String get walletNotFound => 'Portefeuille introuvable';

  @override
  String get settingsSupportInfo => 'Infos d\'assistance';

  @override
  String get settingsAppVersion => 'Version de l\'app';

  @override
  String get settingsAffiliateId => 'Numéro d\'utilisateur';

  @override
  String get settingsAffiliateIdNotRegistered => 'Pas encore inscrit';

  @override
  String get feeVendorLightningRouting => 'Routage Lightning';

  @override
  String liveSince(String time) {
    return 'depuis $time';
  }

  @override
  String get jadeBluetoothPermission =>
      'Autorisation Bluetooth refusée. Activez-la dans Réglages.';

  @override
  String get jadeBluetoothOff =>
      'Bluetooth indisponible. Activez le Bluetooth et réessayez.';

  @override
  String get jadeScanFailed => 'Échec de la recherche Bluetooth. Réessayez.';

  @override
  String get jadeDisconnected =>
      'Jade déconnecté. Reconnectez-le et réessayez.';

  @override
  String get jadePinAuthFailed =>
      'Échec de l\'authentification par PIN. Réessayez.';

  @override
  String get jadeNotConnected => 'Jade non connecté ou non authentifié';

  @override
  String get jadeCancelledOnDevice => 'L\'opération a été annulée sur le Jade.';

  @override
  String get jadeBadParams =>
      'Paramètres invalides envoyés au Jade. Réessayez.';

  @override
  String get jadeCommunicationError =>
      'Erreur de communication avec le Jade. Reconnectez-le.';

  @override
  String get jadeLocked =>
      'Le Jade n\'est pas déverrouillé. Saisissez votre PIN.';

  @override
  String get jadeWrongPin =>
      'PIN incorrect. Attention : 3 tentatives échouées réinitialiseront l\'appareil.';

  @override
  String get jadeNotAJade =>
      'Cet appareil n\'est pas un Blockstream Jade. Vérifiez votre appareil.';

  @override
  String get jadeNotFound =>
      'Aucun Jade trouvé. Vérifiez que :\n1. Le Jade est allumé\n2. Le Bluetooth est activé sur le Jade et sur votre téléphone\n\nAstuce : vous pouvez aussi utiliser le mode QR pour scanner votre xpub.';

  @override
  String get jadePinServerUnreachable =>
      'Impossible de joindre le serveur PIN. Vérifiez votre connexion internet ou utilisez le mode QR.';

  @override
  String get jadePinServerEmpty =>
      'Le serveur PIN a renvoyé une réponse vide. Vérifiez votre connexion internet ou essayez le mode QR.';

  @override
  String get jadePinServerBlockstream =>
      'Impossible de joindre le serveur PIN de Blockstream. Vérifiez votre connexion internet ou utilisez plutôt le mode QR.';

  @override
  String get betConfirmedAppearing =>
      'Confirmé. Apparition dans vos prédictions…';

  @override
  String get hlDepositArrivedPricesMoved =>
      'Votre dépôt est arrivé. Les prix ont bougé depuis votre confirmation. Rouvrez l\'ordre pour le passer.';

  @override
  String get hlFundsTimeout =>
      'Les fonds ne sont pas arrivés à temps. Réessayez.';

  @override
  String get betAutofireFundsTimeout =>
      'Vos fonds sont en sécurité sur votre solde Polymarket, mais la prédiction n\'a pas pu être placée automatiquement. Ouvrez Prédictions et appuyez pour la placer à nouveau. Cela devrait être instantané.';

  @override
  String get betAutofireBookUnavailable =>
      'Impossible de joindre Polymarket pour placer la prédiction. Vos fonds sont en sécurité sur votre solde Polymarket. Réessayez.';

  @override
  String get moveInvestingDepositsUnavailable =>
      'Les dépôts Investir sont temporairement indisponibles.';

  @override
  String get movePredictionsWalletNotReady =>
      'Le portefeuille Prédictions n\'est pas encore prêt.';

  @override
  String get predictionsUnreachableNothingSent =>
      'Impossible de joindre Prédictions pour le moment. Rien n\'a été envoyé. Vérifiez votre connexion et réessayez.';

  @override
  String get moveDepositRouteUnavailable =>
      'Cet itinéraire de dépôt est temporairement indisponible. Réessayez plus tard.';

  @override
  String get moveWalletNotReady =>
      'Portefeuille pas encore prêt. Réessayez dans un instant.';

  @override
  String get moveSelectCurrency => 'Choisir une devise';

  @override
  String get moveLedgerMakeFundsAvailable =>
      'Ouvrez Prédictions et choisissez Rendre les fonds disponibles pour confirmer sur votre Ledger.';

  @override
  String get moveEstimatedConversionCost => 'Coût de conversion estimé';

  @override
  String get moveNotQuoted => 'Non coté';

  @override
  String get moveCashAppMayCharge =>
      'Cash App peut facturer des frais supplémentaires.';

  @override
  String get moveAvailableCaption => 'disponible';

  @override
  String moveFeeAbout(String amount) {
    return 'Frais d\'environ $amount';
  }

  @override
  String moveActionWithAmount(String action, String amount) {
    return '$action $amount';
  }

  @override
  String moveAmountFrom(String amount, String source) {
    return '$amount depuis $source';
  }

  @override
  String moveAmountTo(String amount, String destination) {
    return '$amount vers $destination';
  }

  @override
  String get moveBankComingSoon => 'Les virements bancaires arrivent bientôt.';

  @override
  String get moveShownBeforeSigning => 'Affiché avant signature';

  @override
  String get movePurchaseFee => 'Frais d\'achat';

  @override
  String get moveAddFunds => 'Ajouter des fonds';

  @override
  String get moveHintAWallet => 'un portefeuille';

  @override
  String moveHintTwo(String first, String second) {
    return '$first ou $second';
  }

  @override
  String moveHintFrom(String list) {
    return 'Choisissez d\'où vient l\'argent : $list.';
  }

  @override
  String get moveBuyFrom => 'Acheter depuis';

  @override
  String get moveMoveFrom => 'Transférer depuis';

  @override
  String get moveMoveTo => 'Transférer vers';

  @override
  String get moveSelectedBadge => 'SÉLECTIONNÉ';

  @override
  String durationShortMinutes(int count) {
    return '$count min';
  }

  @override
  String get predictLiveRound => 'Manche en direct';

  @override
  String predictUpOrDown(String asset, int minutes) {
    return '$asset Hausse ou Baisse $minutes min';
  }

  @override
  String predictTargetPrice(String price) {
    return 'Objectif $price';
  }

  @override
  String get predictPastRounds => 'Manches précédentes';

  @override
  String get predictNoOpenMarketsCategory =>
      'Aucun marché ouvert dans cette catégorie pour le moment';

  @override
  String predictSharesCount(String count) {
    return '$count parts';
  }

  @override
  String predictStartsIn(String time) {
    return 'Commence dans $time';
  }

  @override
  String predictLiveEndsIn(String time) {
    return 'En direct · Fin dans $time';
  }

  @override
  String predictEndsIn(String time) {
    return 'Fin dans $time';
  }

  @override
  String get predictYesChance => 'Chances de Oui';

  @override
  String predictOutcomeLeading(String outcome) {
    return '$outcome en tête';
  }

  @override
  String get betSlipBalanceUpdating => 'Mise à jour du solde…';

  @override
  String betSlipAvailableAmount(String amount) {
    return 'Disponible $amount';
  }

  @override
  String get betSlipAdvancedTitle => 'Prédiction avancée';

  @override
  String betSlipLimitAt(String price) {
    return 'Limite · $price';
  }

  @override
  String get betSlipLimitExplainer =>
      'Reste à votre prix jusqu\'à son exécution ou votre annulation. Il peut ne jamais être exécuté.';

  @override
  String betSlipMarketExplainer(String slippage) {
    return 'S\'exécute immédiatement au prix actuel du marché, en payant jusqu\'à $slippage % de plus si le prix bouge avant l\'exécution.';
  }

  @override
  String get slipExpertSettings => 'Réglages experts';

  @override
  String get betSlipEstimatedShares => 'Parts estimées';

  @override
  String get betSlipFromPredictions => 'Depuis Prédictions';

  @override
  String marketCardStartsIn(String time) {
    return 'Commence dans $time';
  }

  @override
  String marketCardStartsOn(String date) {
    return 'Commence le $date';
  }

  @override
  String get marketCardSoon => 'bientôt';

  @override
  String get pmOrdersConnectLedger =>
      'Connectez Prédictions pour ce Ledger afin de charger les ordres.';

  @override
  String get pmOrdersCancelAllFailed =>
      'Impossible d\'annuler tous les ordres. Réessayez.';

  @override
  String get ordersCancelAll => 'Tout annuler';

  @override
  String get betHistoryTitle => 'Historique des prédictions';

  @override
  String get betHistoryEmpty => 'Aucune prédiction pour l\'instant';

  @override
  String get betHistoryEmptyBody =>
      'Vos prédictions placées, gagnées et perdues apparaîtront ici.';

  @override
  String groupNoMatchesIn(String title) {
    return 'Aucun résultat dans $title';
  }

  @override
  String groupSearchIn(String title) {
    return 'Rechercher dans $title';
  }

  @override
  String get clearRulesTitle => 'Règles du marché';

  @override
  String get clearRulesUnavailable =>
      'Les règles de résolution complètes n\'ont pas pu être chargées. Vous pouvez quand même solder cette position.';

  @override
  String get marketResolved => 'Marché résolu';

  @override
  String get slipDependsOnPosition => 'Dépend de votre position ouverte';

  @override
  String get slipEnterLimitPrice => 'Saisissez un prix limite.';

  @override
  String get slipEnterStartEndPrices =>
      'Saisissez les prix de début et de fin.';

  @override
  String get slipScaleMinOrders => 'Le scale nécessite au moins 2 ordres.';

  @override
  String get slipTwapDurationRange =>
      'La durée doit être comprise entre 5 minutes et 7 jours.';

  @override
  String get slipEnterTriggerPrice => 'Saisissez un prix de déclenchement.';

  @override
  String get slipTpAboveEntry =>
      'Le take-profit doit être au-dessus du prix d\'entrée.';

  @override
  String get slipTpBelowEntry =>
      'Le take-profit doit être en dessous du prix d\'entrée.';

  @override
  String get slipSlBelowEntry =>
      'Le stop-loss doit être en dessous du prix d\'entrée.';

  @override
  String get slipSlAboveEntry =>
      'Le stop-loss doit être au-dessus du prix d\'entrée.';

  @override
  String get slipTrailingBelow100 =>
      'Saisissez une distance de suivi inférieure à 100 %.';

  @override
  String get slipEnterTrailingDistance => 'Saisissez une distance de suivi.';

  @override
  String get slipEnterActivationPrice => 'Saisissez un prix d\'activation.';

  @override
  String slipYouHold(String size, String coin, String value) {
    return 'Vous détenez $size $coin ($value).';
  }

  @override
  String slipYouHoldNone(String coin) {
    return 'Vous ne détenez aucun $coin à vendre.';
  }

  @override
  String get slipWaitingForPrice => 'En attente d\'un prix…';

  @override
  String slipAdvancedTitle(String side, String coin) {
    return '$side $coin · Avancé';
  }

  @override
  String get slipMarketOrder => 'Ordre au marché';

  @override
  String get slipLimitOrder => 'Ordre limite';

  @override
  String get slipReduceOnly => 'Réduction seule';

  @override
  String get slipTakeProfitStopLoss => 'Take profit / stop loss';

  @override
  String get slipPostOnly => 'Post only';

  @override
  String slipMaxSlippageSummary(String percent) {
    return 'Slippage max. $percent %';
  }

  @override
  String get slipScaleOrder => 'Ordre scale';

  @override
  String get slipStopLimit => 'Stop limite';

  @override
  String get slipStopMarket => 'Stop marché';

  @override
  String get slipTakeLimit => 'Take limite';

  @override
  String get slipTakeMarket => 'Take marché';

  @override
  String get slipTwapOrder => 'Ordre TWAP';

  @override
  String get slipScale => 'Scale';

  @override
  String get slipProtectPosition => 'Protéger cette position';

  @override
  String get slipAttachTrailing => 'Ajouter un stop suiveur';

  @override
  String get slipTrailingExplainLong =>
      'Suit le plus haut et vend la position quand le prix baisse de votre distance. Placé dès l\'exécution de l\'ordre.';

  @override
  String get slipTrailingExplainShort =>
      'Suit le plus bas et rachète la position quand le prix monte de votre distance. Placé dès l\'exécution de l\'ordre.';

  @override
  String get slipPercent => 'Pourcentage';

  @override
  String get slipDistancePercent => 'Distance (%)';

  @override
  String get slipDistance => 'Distance';

  @override
  String get slipActivationPrice => 'Prix d\'activation';

  @override
  String get slipStartFollowingAtPrice => 'Commencer le suivi à un prix';

  @override
  String slipTrailingNotPlaced(String reason) {
    return 'L\'ordre a été exécuté, mais le stop suiveur n\'a pas été placé : $reason';
  }

  @override
  String get slipCross => 'Croisée';

  @override
  String get slipIsolated => 'Isolée';

  @override
  String slipMaxLeverage(String leverage) {
    return 'Max ${leverage}x';
  }

  @override
  String get slipIsolatedOnly =>
      'Marge isolée uniquement. Ce marché ne prend pas en charge la marge croisée.';

  @override
  String slipHeld(String amount) {
    return 'Détenu : $amount';
  }

  @override
  String get slipTotalMargin => 'Marge totale';

  @override
  String get slipStartPrice => 'Prix de début';

  @override
  String get slipEndPrice => 'Prix de fin';

  @override
  String get slipNumberOfOrders => 'Nombre d\'ordres';

  @override
  String get slipTwapMinutes => 'Durée (minutes, min. 5)';

  @override
  String get slipRandomizeTiming =>
      'Rendre aléatoire le timing des sous-ordres';

  @override
  String get slipTriggerPrice => 'Prix de déclenchement';

  @override
  String get slipPostOnlyOption => 'Post-only (maker, ALO)';

  @override
  String get slipReduceOnlyOption =>
      'Réduction seule (n\'ouvre jamais de nouvelle position)';

  @override
  String get slipTimeInForce => 'Durée de validité';

  @override
  String get slipAttachTpSl => 'Ajouter take-profit / stop-loss';

  @override
  String get slipTakeProfitPrice => 'Prix de take-profit';

  @override
  String get slipStopLossPrice => 'Prix de stop-loss';

  @override
  String get slipVerbBuys => 'achète';

  @override
  String get slipVerbSells => 'vend';

  @override
  String get slipVerbGoesLong => 'passe long sur';

  @override
  String get slipVerbGoesShort => 'passe short sur';

  @override
  String get slipMarginCross => 'croisée';

  @override
  String get slipMarginIsolated => 'isolée';

  @override
  String slipLeverageSuffix(String leverage, String mode) {
    return ' avec un levier ${leverage}x en marge $mode';
  }

  @override
  String get slipReduceSentence =>
      ' Il peut seulement réduire votre position, jamais en ouvrir une.';

  @override
  String get slipTpSlSentence =>
      ' Un take-profit et un stop-loss sont ajoutés et clôturent la position lorsqu\'ils sont atteints.';

  @override
  String slipAction(String verb, String coin, String leverage) {
    return '$verb $coin$leverage';
  }

  @override
  String slipSliceAction(String verb, String coin, String leverage) {
    return '$verb une tranche de $coin$leverage';
  }

  @override
  String slipExplainMarket(String slippage, String action, String extra) {
    return 'S\'exécute maintenant au meilleur prix disponible, jusqu\'à $slippage % du prix actuel. Il $action.$extra';
  }

  @override
  String get slipTifIoc =>
      ' Tout ce qui n\'est pas exécuté immédiatement est annulé.';

  @override
  String get slipTifAlo =>
      ' Il reste toujours dans le carnet (post-only), il paie donc les frais maker.';

  @override
  String get slipTifGtc =>
      ' Il reste dans le carnet jusqu\'à exécution ou annulation.';

  @override
  String slipExplainLimit(String price, String action, String extra) {
    return 'Reste à $price et ne s\'exécute qu\'à ce prix ou mieux. Il $action.$extra';
  }

  @override
  String slipExplainScale(
      int count, String start, String end, String action, String extra) {
    return 'Place $count ordres limites répartis entre $start et $end. Chacun $action.$extra';
  }

  @override
  String slipExplainTwap(int minutes, String action, String extra) {
    return 'Divise l\'ordre en petits ordres au marché sur $minutes minutes pour suivre le prix moyen. Il $action.$extra';
  }

  @override
  String slipExplainStopMarket(
      String coin, String trigger, String action, String extra) {
    return 'Attend que $coin s\'échange à $trigger, puis envoie un ordre au marché qui $action.$extra';
  }

  @override
  String slipExplainStopLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return 'Attend que $coin s\'échange à $trigger, puis place un ordre limite à $limit qui $action.$extra';
  }

  @override
  String slipExplainTakeMarket(
      String coin, String trigger, String action, String extra) {
    return 'Prise de profit : quand $coin atteint $trigger, un ordre au marché $action.$extra';
  }

  @override
  String slipExplainTakeLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return 'Prise de profit : quand $coin atteint $trigger, un ordre limite à $limit $action.$extra';
  }

  @override
  String get slipPositionValue => 'Valeur de la position';

  @override
  String get slipEstLiquidation => 'Liquidation est.';

  @override
  String get slipNotional => 'Notionnel';

  @override
  String get slipEstEntry => 'Entrée est.';

  @override
  String get slipRange => 'Plage';

  @override
  String slipLegsCount(int count) {
    return '$count ordres';
  }

  @override
  String get slipOver => 'Sur';

  @override
  String slipMinutesValue(int minutes) {
    return '$minutes min';
  }

  @override
  String get slipTrigger => 'Déclencheur';

  @override
  String get slipLiqNoteCross =>
      'Estimé à partir des fonds propres de votre compte, de votre levier et de la marge de maintien d\'Hyperliquid (la moitié de la marge initiale au levier max). D\'autres positions, les frais et le financement le font varier. La plateforme fixe le chiffre final après exécution.';

  @override
  String get slipLiqNoteIsolated =>
      'Estimé à partir de votre marge, de votre levier et de la marge de maintien d\'Hyperliquid (la moitié de la marge initiale au levier max). Les frais, le financement et les paliers des grosses positions le font varier. La plateforme fixe le chiffre final après exécution.';

  @override
  String slipWideSpread(String percent) {
    return 'Spread large : $percent %. Les ordres au marché ici peuvent s\'exécuter nettement loin du prix moyen.';
  }

  @override
  String slipCtaLimit(String side, String coin) {
    return 'Placer l\'ordre limite $side $coin';
  }

  @override
  String slipCtaScale(int count, String side) {
    return 'Placer $count ordres scale $side';
  }

  @override
  String slipCtaTwap(int minutes) {
    return 'Lancer le TWAP · $minutes min';
  }

  @override
  String get slipCtaStop => 'Placer l\'ordre stop';

  @override
  String get slipCtaTakeProfit => 'Placer le take-profit';

  @override
  String get closeMarketUnavailable =>
      'Marché indisponible. Réessayez plus tard.';

  @override
  String get closeOrderDetailsUnavailable =>
      'Détails de l\'ordre indisponibles pour ce marché.';

  @override
  String closeTitle(String coin) {
    return 'Clôturer $coin';
  }

  @override
  String closeNowPercent(int percent) {
    return 'Clôturer $percent % maintenant';
  }

  @override
  String get closeMarketCta => 'Clôturer au marché';

  @override
  String get closeLimitCta => 'Clôturer en limite';

  @override
  String get closeStopMarketCta => 'Clôturer en stop marché';

  @override
  String get closeStopLimitCta => 'Clôturer en stop limite';

  @override
  String get closeTakeMarketCta => 'Clôturer en take marché';

  @override
  String get closeTakeLimitCta => 'Clôturer en take limite';

  @override
  String get closeTwapCta => 'Clôturer en TWAP';

  @override
  String get closeTwapMinutes => 'Durée (minutes, 5–10080)';

  @override
  String get trailingClose => 'Clôturer';

  @override
  String get trailingFollowsLowBuys =>
      'Suit le plus bas, puis achète quand le prix monte de votre distance de suivi.';

  @override
  String get trailingFollowsHighSells =>
      'Suit le plus haut, puis vend quand le prix baisse de votre distance de suivi.';

  @override
  String get trailingDistance => 'Distance de suivi';

  @override
  String get trailingDistanceUsd => 'Distance (USD)';

  @override
  String get trailingActivationPriceUsd => 'Prix d\'activation (USD)';

  @override
  String get trailingPlace => 'Placer le stop suiveur';

  @override
  String get hlOrdersEmpty =>
      'Aucun ordre en attente.\nLes ordres non exécutés immédiatement apparaissent ici.';

  @override
  String get hlOrdersStop => 'Stop';

  @override
  String get hlOrdersReduceOnly => 'Réduction seule';

  @override
  String get hlOrdersTrailingStopMarket => 'Stop suiveur au marché';

  @override
  String get hlNoHistoryYet => 'Pas encore d\'historique';

  @override
  String get hlClosePosition => 'Clôturer la position';

  @override
  String get hlLongsPayShorts => 'Les longs paient les shorts';

  @override
  String get hlShortsPayLongs => 'Les shorts paient les longs';

  @override
  String get hlChartEntry => 'Entrée';

  @override
  String get hlChartLiq => 'Liq.';

  @override
  String hlChartYourEntry(String price) {
    return 'Votre entrée $price';
  }

  @override
  String hlChartLiquidationCaption(String price) {
    return 'Liquidation $price';
  }

  @override
  String get hlPositionYouPutIn => 'Votre mise';

  @override
  String hlPositionLeverage(String leverage) {
    return 'Levier ${leverage}x';
  }

  @override
  String get hlPositionNoLeverage => 'Sans levier';

  @override
  String hlPositionWorthNow(String amount) {
    return 'Vaut $amount maintenant';
  }

  @override
  String hlPositionProfit(String amount, String percent) {
    return 'Gain $amount ($percent)';
  }

  @override
  String hlPositionLoss(String amount, String percent) {
    return 'Perte $amount ($percent)';
  }

  @override
  String get hlChartTrail => 'Suivi';

  @override
  String get hlChartStop => 'Stop';

  @override
  String get hlTakeProfit => 'Take profit';

  @override
  String get hlStopLoss => 'Stop loss';

  @override
  String get hlBuyLimit => 'Achat limite';

  @override
  String get hlSellLimit => 'Vente limite';

  @override
  String get hlOrderBookUnavailable => 'Carnet d\'ordres indisponible';

  @override
  String get hlOrderBook => 'Carnet d\'ordres';

  @override
  String get hlEmptyBook => 'Carnet vide';

  @override
  String get hlSpread => 'Spread';

  @override
  String get hlRecentTrades => 'Échanges récents';

  @override
  String get hlWaitingNextTrade => 'En attente du prochain échange';

  @override
  String get hlMark => 'Marque';

  @override
  String get hlOpenInterest => 'Intérêt ouvert';

  @override
  String get hlFunding => 'Financement';

  @override
  String hlChartBoughtSize(String size) {
    return 'Acheté $size';
  }

  @override
  String hlChartSoldSize(String size) {
    return 'Vendu $size';
  }

  @override
  String get hlChartYouTraded => 'Vous avez exécuté ici';

  @override
  String get hlChartYouBought => 'Vous avez acheté ici';

  @override
  String get hlChartYouSold => 'Vous avez vendu ici';

  @override
  String hlChartOpenedLong(String size) {
    return 'Long ouvert $size';
  }

  @override
  String hlChartOpenedShort(String size) {
    return 'Short ouvert $size';
  }

  @override
  String hlChartAddedLong(String size) {
    return 'Ajouté au long $size';
  }

  @override
  String hlChartAddedShort(String size) {
    return 'Ajouté au short $size';
  }

  @override
  String hlChartReducedLong(String size) {
    return 'Long réduit $size';
  }

  @override
  String hlChartReducedShort(String size) {
    return 'Short réduit $size';
  }

  @override
  String hlChartClosedLong(String size) {
    return 'Long clôturé $size';
  }

  @override
  String hlChartClosedShort(String size) {
    return 'Short clôturé $size';
  }

  @override
  String hlChartFlippedLong(String size) {
    return 'Passé long $size';
  }

  @override
  String hlChartFlippedShort(String size) {
    return 'Passé short $size';
  }

  @override
  String hlChartLiquidatedSize(String size) {
    return 'Liquidé $size';
  }

  @override
  String get hlChartYouWentLong => 'Vous êtes passé long ici';

  @override
  String get hlChartYouWentShort => 'Vous êtes passé short ici';

  @override
  String get hlChartYouClosedHere => 'Vous avez clôturé ici';

  @override
  String get hlWithdrawalsUnavailable =>
      'Les retraits sont temporairement indisponibles. Réessayez plus tard.';

  @override
  String get hlNoMarketsNow => 'Aucun marché à afficher pour le moment';

  @override
  String hlChartFillTitle(String action, String coin, String price) {
    return '$action$coin à $price';
  }

  @override
  String get ledgerSummaryOrder => 'Ordre';

  @override
  String get ledgerSummaryReduceOnly => 'Réduction seule';

  @override
  String get ledgerSummaryTrailingDistance => 'Distance de suivi';

  @override
  String get ledgerSummaryActivation => 'Activation';

  @override
  String get ledgerSummaryImmediately => 'Immédiatement';

  @override
  String get ledgerSummaryActivationFeeMax =>
      'Frais d\'activation du réseau (maximum)';

  @override
  String get ledgerActionMakeFundsAvailable =>
      'Rendre les fonds disponibles au retrait';

  @override
  String get ledgerActionWithdrawToBitcoin =>
      'Retirer vers votre portefeuille Bitcoin Ledger';

  @override
  String ledgerTrailingStopSubtitle(String side, String size) {
    return '$side · Stop suiveur · $size';
  }

  @override
  String get ledgerFiveMinuteMarkets => 'Marchés 5 minutes';

  @override
  String get builderSetAmount => 'Définir le montant';

  @override
  String get builderOrderNotPlaced => 'L\'ordre n\'a pas pu être passé.';

  @override
  String get builderBetNotPlaced => 'La prédiction n\'a pas pu être placée.';

  @override
  String get builderMarketGone => 'Ce marché n\'est plus disponible.';

  @override
  String get builderStepBuild => 'Créer le portefeuille';

  @override
  String get builderStepAmounts => 'Définir les montants';

  @override
  String get builderStepReview => 'Vérifier et placer';

  @override
  String get builderClearSearch => 'Effacer la recherche';

  @override
  String get builderSearchCoinsStocks => 'Rechercher cryptos et actions';

  @override
  String get builderNoMarketsNow => 'Aucun marché pour le moment.';

  @override
  String get builderNoMarketsFound => 'Aucun marché trouvé.';

  @override
  String get builderMarketsLoadFailed =>
      'Les marchés n\'ont pas pu être chargés. Réessayez plus tard.';

  @override
  String get builderSelectMarkets => 'Choisir des marchés';

  @override
  String builderContinueSelected(int count) {
    return 'Continuer · $count sélectionné(s)';
  }

  @override
  String get builderChooseMarkets =>
      'Choisissez des marchés pour créer votre portefeuille.';

  @override
  String get builderReviewPortfolio => 'Vérifier le portefeuille';

  @override
  String builderEditAmountSemantics(String amount) {
    return 'Modifier le montant, $amount';
  }

  @override
  String builderBuySpot(String coin) {
    return 'Acheter $coin · Spot';
  }

  @override
  String get builderRemoveMarket => 'Retirer le marché';

  @override
  String builderFailedCount(int count) {
    return '$count en échec. Voir les détails ci-dessus.';
  }

  @override
  String get builderAllPlaced => 'Tout a été placé.';

  @override
  String builderAddToContinue(String amount) {
    return 'Ajoutez $amount pour continuer.';
  }

  @override
  String builderPlacingProgress(int done, int total) {
    return 'Placement de $done sur $total';
  }

  @override
  String builderDoneOfTotal(int done, int total) {
    return '$done sur $total';
  }

  @override
  String builderDepositTo(String pool) {
    return 'Déposer sur $pool';
  }

  @override
  String builderPlacePredictions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Placer $count prédictions',
      one: 'Placer $count prédiction',
    );
    return '$_temp0';
  }

  @override
  String builderPlaceOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Passer $count ordres',
      one: 'Passer $count ordre',
    );
    return '$_temp0';
  }

  @override
  String builderAvailableIn(String amount, String pool) {
    return '$amount disponible dans $pool';
  }

  @override
  String get importEnterXpub => 'Saisissez une xPub';

  @override
  String get importInvalidXpub => 'Format de clé publique étendue invalide';

  @override
  String importAlreadyImported(String name) {
    return 'Ce portefeuille est déjà importé sous le nom \"$name\"';
  }

  @override
  String get importEnterAddress => 'Saisissez une adresse Bitcoin';

  @override
  String get importInvalidAddress => 'Format d\'adresse Bitcoin invalide';

  @override
  String get pdfNotTaxShort =>
      'Pas un document fiscal. À titre indicatif uniquement.';

  @override
  String pdfPage(String number) {
    return 'Page $number';
  }

  @override
  String pdfPageOf(String number, String count) {
    return 'Page $number sur $count';
  }

  @override
  String get pdfTotalReceived => 'Total reçu';

  @override
  String get pdfTotalSent => 'Total envoyé';

  @override
  String get pdfNetFlow => 'Flux net';

  @override
  String get pdfOpeningBalance => 'Solde d\'ouverture';

  @override
  String pdfBefore(String date) {
    return 'Avant le $date';
  }

  @override
  String get pdfStartOfHistory => 'Début de l\'historique';

  @override
  String get pdfClosingBalance => 'Solde de clôture';

  @override
  String get pdfOpeningPlusNet => 'Ouverture plus flux net';

  @override
  String get pdfFeesPaid => 'Frais payés';

  @override
  String pdfPlusVenueFees(String amount) {
    return 'Plus $amount de frais de plateforme';
  }

  @override
  String get pdfInvestingRealizedPnl => 'Gain / perte réalisé Investir';

  @override
  String get pdfPredictionsNet => 'Net Prédictions';

  @override
  String get pdfSellsClaimsMinusBets =>
      'Ventes et récupérations moins les prédictions';

  @override
  String get pdfPredictionsClaimed => 'Prédictions récupérées';

  @override
  String pdfPlacedInBets(String amount) {
    return '$amount placés en prédictions';
  }

  @override
  String get pdfLargestTransaction => 'Plus grosse transaction';

  @override
  String get pdfSummary => 'Résumé';

  @override
  String get pdfSummaryDesc =>
      'Totaux de la période, soldes, frais et résultats réalisés';

  @override
  String get pdfYearlyBreakdown => 'Détail annuel';

  @override
  String get pdfYearlyDesc => 'Totaux annuels et trimestriels par catégorie';

  @override
  String get pdfPortfolioOverview => 'Aperçu du portefeuille';

  @override
  String get pdfPortfolioDesc =>
      'Répartition par portefeuille et par type de transaction';

  @override
  String get pdfActivityAnalysis => 'Analyse de l\'activité';

  @override
  String get pdfActivityDesc => 'Tendances de volume et indicateurs clés';

  @override
  String get pdfActivityLedger => 'Journal d\'activité';

  @override
  String get pdfLedgerDesc =>
      'Tableaux par plateforme de chaque entrée de la période';

  @override
  String get pdfActivityReport => 'Rapport d\'activité';

  @override
  String pdfPeriodRange(String from, String to) {
    return 'Du $from au $to';
  }

  @override
  String get pdfGenerated => 'Généré le';

  @override
  String get pdfWallets => 'Portefeuilles';

  @override
  String get pdfTransactions => 'Transactions';

  @override
  String get pdfDays => 'Jours';

  @override
  String get pdfBtcPrice => 'Prix du BTC';

  @override
  String get pdfExecutiveSummary => 'Synthèse';

  @override
  String get pdfContents => 'Sommaire';

  @override
  String pdfCoversOne(String venue) {
    return 'Couvre $venue.';
  }

  @override
  String pdfCoversMany(String list, String last) {
    return 'Couvre $list et $last.';
  }

  @override
  String get pdfYear => 'Année';

  @override
  String get pdfReceived => 'Reçu';

  @override
  String get pdfReceivedUsd => 'Reçu (USD)';

  @override
  String get pdfSent => 'Envoyé';

  @override
  String get pdfSentUsd => 'Envoyé (USD)';

  @override
  String get pdfTxs => 'Tx';

  @override
  String get pdfCategory => 'Catégorie';

  @override
  String get pdfValueUsd => 'Valeur (USD)';

  @override
  String get pdfShare => 'Part';

  @override
  String get pdfAnnualSummary => 'Résumé annuel';

  @override
  String pdfQuarterlyBreakdown(String year) {
    return 'Détail trimestriel ($year)';
  }

  @override
  String get pdfCategoryBreakdown => 'Détail par catégorie';

  @override
  String get pdfNotTaxTitle => 'Pas un document fiscal';

  @override
  String get pdfTaxAdvice =>
      'Consultez un fiscaliste qualifié pour connaître les obligations déclaratives dans votre juridiction. Les valeurs de transaction affichées peuvent ne pas refléter la valeur fiat exacte au moment de chaque transaction.';

  @override
  String get pdfNoActivity => 'Aucune activité';

  @override
  String get pdfNet => 'Net';

  @override
  String get pdfWallet => 'Portefeuille';

  @override
  String pdfAsOf(String date) {
    return 'Au $date';
  }

  @override
  String get pdfWalletAllocation => 'Répartition par portefeuille';

  @override
  String get pdfTransactionTypes => 'Types de transaction';

  @override
  String get pdfWalletBreakdown => 'Détail par portefeuille';

  @override
  String get pdfType => 'Type';

  @override
  String get pdfBalance => 'Solde';

  @override
  String get pdfAllocation => 'Répartition';

  @override
  String get pdfWalletTracked => 'Suivi';

  @override
  String get pdfWalletHardware => 'Matériel';

  @override
  String get pdfWalletWatchOnly => 'Lecture seule';

  @override
  String get pdfWalletStandard => 'Standard';

  @override
  String get pdfKeyMetrics => 'Indicateurs clés';

  @override
  String get pdfMostActiveWallet => 'Portefeuille le plus actif';

  @override
  String get pdfMostActiveMonth => 'Mois le plus actif';

  @override
  String get pdfLargestReceive => 'Plus grosse réception';

  @override
  String get pdfLargestSend => 'Plus gros envoi';

  @override
  String get pdfMedianTx => 'Taille médiane des tx';

  @override
  String get pdfActiveMonths => 'Mois actifs';

  @override
  String get pdfActivityByDay => 'Activité par jour';

  @override
  String pdfLedgerIntro(String from, String to) {
    return 'Du $from au $to. Les ordres d\'échange et bancaires affichent les deux actifs. Leurs transferts de règlement apparaissent séparément.';
  }

  @override
  String get pdfLedgerContinued => 'Journal d\'activité (suite)';

  @override
  String get pdfDate => 'Date';

  @override
  String get pdfMarket => 'Marché';

  @override
  String get pdfDetails => 'Détails';

  @override
  String get pdfAmountUsd => 'Montant (USD)';

  @override
  String get pdfAmount => 'Montant';

  @override
  String get pdfRealizedPnl => 'Gain / perte réalisé';

  @override
  String get pdfFiatUsd => 'Fiat (USD)';

  @override
  String get pdfFee => 'Frais';

  @override
  String get pdfStatus => 'Statut';

  @override
  String get pdfNoBalanceData => 'Aucune donnée de solde';

  @override
  String get pdfWeekdaysShort => 'Lun,Mar,Mer,Jeu,Ven,Sam,Dim';

  @override
  String get pdfVenueInvesting => 'Investir (Hyperliquid)';

  @override
  String get pdfVenuePredictions => 'Prédictions (Polymarket)';

  @override
  String get pdfOther => 'Autre';

  @override
  String pdfRowSent(String rail) {
    return '$rail envoyé';
  }

  @override
  String pdfRowReceived(String rail) {
    return '$rail reçu';
  }

  @override
  String pdfRowPurchase(String provider) {
    return 'Achat $provider';
  }

  @override
  String pdfRowSwap(String provider) {
    return 'Échange $provider';
  }

  @override
  String get pdfRowUnclaimedDeposit => 'Dépôt non récupéré';

  @override
  String get pdfRowBankPurchase => 'Achat bancaire';

  @override
  String get pdfRowBankWithdrawal => 'Retrait bancaire';

  @override
  String get pdfRowBitcoinDeposit => 'Dépôt Bitcoin';

  @override
  String get pdfRowPredictionsReceived => 'Prédictions reçu';

  @override
  String get pdfRowPredictionsDeposit => 'Dépôt Prédictions';

  @override
  String get pdfRowPredictionsWithdrawal => 'Retrait Prédictions';

  @override
  String get pdfRowPredictionsBuy => 'Achat Prédictions';

  @override
  String get pdfRowPredictionsSell => 'Vente Prédictions';

  @override
  String get pdfRowPredictionsClaim => 'Récupération Prédictions';

  @override
  String get pdfCatExchange => 'Échange';

  @override
  String get pdfStatusConfirmed => 'Confirmé';

  @override
  String get pdfStatusPending => 'En attente';

  @override
  String get pdfStatusUnclaimed => 'Non récupéré';

  @override
  String get pdfStatusCompleted => 'Terminé';

  @override
  String get pdfStatusFilled => 'Exécuté';

  @override
  String get pdfStatusFailed => 'Échec';

  @override
  String pdfFillsFees(int count, String fees) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count exécutions',
      one: '$count exécution',
    );
    return '$_temp0, $fees de frais';
  }

  @override
  String pdfEntriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entrées',
      one: '$count entrée',
    );
    return '$_temp0';
  }

  @override
  String pdfBtcPriceSuffix(String price) {
    return '. Prix du BTC $price';
  }

  @override
  String pdfTxCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tx',
      one: '$count tx',
    );
    return '$_temp0';
  }

  @override
  String pdfEntriesNet(String entries, String net) {
    return '$entries, net $net';
  }

  @override
  String get pdfDisclaimer =>
      'Ce rapport est fourni à titre indicatif uniquement. Ce n\'est pas un document fiscal et il peut être incomplet ou inexact.';

  @override
  String pdfShareSubject(String disclaimer) {
    return 'Rapport d\'activité kute. $disclaimer';
  }

  @override
  String get hlChartRangeMax => 'Max';

  @override
  String get hlBookPrice => 'Prix';

  @override
  String get hlBookSize => 'Taille';

  @override
  String get hl24hHigh => 'Haut 24 h';

  @override
  String get hl24hLow => 'Bas 24 h';

  @override
  String get hl24hVolume => 'Volume 24 h';

  @override
  String hlFundingIn(int minutes) {
    return 'dans $minutes min';
  }

  @override
  String hlFundingRateLine(String payer, String hourly, String annual) {
    return '$payer $hourly/h (≈ $annual annualisé)';
  }

  @override
  String get chartIndFundingNote => 'Paiements entre longs et shorts';

  @override
  String chartFundingNow(String hourly, String annual, String countdown) {
    return '$hourly/h (≈ $annual annualisé) · $countdown';
  }

  @override
  String chartFundingCumulative(String value) {
    return 'Cumulé $value';
  }

  @override
  String get chartFundingEmpty => 'Aucun financement à ces dates';

  @override
  String get chartFundingError => 'Impossible de charger le financement';

  @override
  String get hlWideSpreadAck =>
      'Je comprends que ce marché a un spread très large en ce moment.';

  @override
  String hlTwapOver(String size, int minutes) {
    return 'TWAP · $size sur $minutes min';
  }

  @override
  String get ledgerNoPositionsYet => 'Aucune position pour l\'instant';

  @override
  String get pdfFooterTagline =>
      'kute. Portefeuille Bitcoin en auto-conservation.';

  @override
  String get psbtShareText => 'Signez cette transaction';

  @override
  String get usdSendAddressUnsupported =>
      'Impossible d\'envoyer des dollars à cette adresse.';

  @override
  String get usdSendConvertedFromDollars => 'Converti depuis vos dollars';

  @override
  String get polyPillTrending => 'Tendances';

  @override
  String get polyPillBreaking => 'À la une';

  @override
  String get polyPillNew => 'Nouveau';

  @override
  String get polyPillLive => 'En direct';

  @override
  String get polyPillPolitics => 'Politique';

  @override
  String get polyPillSports => 'Sports';

  @override
  String get polyPillCrypto => 'Crypto';

  @override
  String get polyPillEconomy => 'Économie';

  @override
  String get polyPillWorld => 'Monde';

  @override
  String get polyPillMore => 'Plus';

  @override
  String get polySubAll => 'Tout';

  @override
  String get polySub5m => '5 min';

  @override
  String get polySub15m => '15 min';

  @override
  String get polySub1h => '1 heure';

  @override
  String get polySub4h => '4 heures';

  @override
  String get polySubDaily => 'Quotidien';

  @override
  String get polySubWeekly => 'Hebdo';

  @override
  String get polySubMonthly => 'Mensuel';

  @override
  String get polySubYearly => 'Annuel';

  @override
  String get polySubPreMarket => 'Pré-marché';

  @override
  String get polySubFutures => 'Futures';

  @override
  String get polySubFinance => 'Finance';

  @override
  String get polyPillEsports => 'Esport';

  @override
  String get polyPillGeopolitics => 'Géopolitique';

  @override
  String get polyPillTech => 'Tech';

  @override
  String get polyPillCulture => 'Culture';

  @override
  String get polyPillWeather => 'Météo';

  @override
  String get polyPillMentions => 'Mentions';

  @override
  String get polyPillElections => 'Élections';

  @override
  String get polyPillArt => 'Art';

  @override
  String get polySubTargets => 'Objectifs';

  @override
  String get polySubInstitutions => 'Institutions';

  @override
  String get polySubIndustry => 'Secteur';

  @override
  String get polySubProtocolMetrics => 'Métriques de protocole';

  @override
  String get polySubStocks => 'Actions';

  @override
  String get polySubEarnings => 'Résultats';

  @override
  String get polySubIndices => 'Indices';

  @override
  String get polySubCommodities => 'Matières premières';

  @override
  String get polySubForex => 'Forex';

  @override
  String get polySubPrivates => 'Non cotées';

  @override
  String get polySubAcquisitions => 'Acquisitions';

  @override
  String get polySubIpos => 'IPO';

  @override
  String get polySubFedRates => 'Taux de la Fed';

  @override
  String get polySubPredictionMarkets => 'Marchés de prédiction';

  @override
  String get polySubTreasuries => 'Bons du Trésor';

  @override
  String get polySubKpis => 'KPI';

  @override
  String get polySubTemperature => 'Température';

  @override
  String get polySubPrecipitation => 'Précipitations';

  @override
  String get polySubDrought => 'Sécheresse';

  @override
  String get polySubGlobal => 'Mondial';

  @override
  String get polySubTornadoes => 'Tornades';

  @override
  String get polySubHurricanes => 'Ouragans';

  @override
  String get polySubEarthquakes => 'Séismes';

  @override
  String get polySubVolcanoes => 'Volcans';

  @override
  String get polySubPandemics => 'Pandémies';

  @override
  String get polySportSoccer => 'Football';

  @override
  String get polySportTennis => 'Tennis';

  @override
  String get polySportCricket => 'Cricket';

  @override
  String get polySportBasketball => 'Basket';

  @override
  String get polySportBaseball => 'Baseball';

  @override
  String get polySportFootball => 'Football américain';

  @override
  String get polySportHockey => 'Hockey';

  @override
  String get polySportRugby => 'Rugby';

  @override
  String get polySportTableTennis => 'Tennis de table';

  @override
  String get polySportDarts => 'Fléchettes';

  @override
  String get polySportVolleyball => 'Volley-ball';

  @override
  String get polySportHandball => 'Handball';

  @override
  String get polySportGolf => 'Golf';

  @override
  String get polySportCombat => 'Combat';

  @override
  String get polySportMotorsports => 'Sports mécaniques';

  @override
  String get polySportCycling => 'Cyclisme';

  @override
  String get polySportChess => 'Échecs';

  @override
  String get polyDayTomorrow => 'Demain';

  @override
  String get polyMoreTitle => 'Toutes les catégories';

  @override
  String get polyStatsTitle => 'Stats';

  @override
  String get polyStatEnds => 'Fin';

  @override
  String get polyStatEnded => 'Terminé';

  @override
  String get polyRulesAndResolution => 'Règles et résolution';

  @override
  String polyCardMoveToday(String move) {
    return '$move aujourd\'hui';
  }

  @override
  String polyCardMoreOutcomes(int count) {
    return '+$count de plus';
  }

  @override
  String polyCardMarkets(int count) {
    return '$count marchés';
  }

  @override
  String polyCardVolume(String amount) {
    return '$amount vol.';
  }

  @override
  String get polyCountSoFar => 'Compte actuel';

  @override
  String get polyCountNow => 'Maintenant';

  @override
  String get polyMapRepublican => 'Républicain';

  @override
  String get polyMapDemocratic => 'Démocrate';

  @override
  String get polyMapIndependent => 'Indépendant';

  @override
  String get polyMapNotRepublican => 'Non républicain';

  @override
  String get polyMapNotDemocratic => 'Non démocrate';

  @override
  String polyMapRepublicansFavoured(int count, int total) {
    return 'Républicains en tête dans $count États sur $total';
  }

  @override
  String polyMapDemocratsFavoured(int count, int total) {
    return 'Démocrates en tête dans $count États sur $total';
  }

  @override
  String polyMapYesLeads(int count, int total) {
    return 'Oui en tête dans $count États sur $total';
  }

  @override
  String get polyMapNoMarket => 'Aucun marché ouvert';

  @override
  String get polyMapChanceOfYes => 'Probabilité du Oui';

  @override
  String get polyMapTapToBuild =>
      'Appuyez sur les États pour composer votre carte';

  @override
  String get polyMapMostLikely => 'Carte la plus probable';

  @override
  String get polyMapYourMap => 'Votre carte';

  @override
  String get polyMapNoSuchMap => 'Aucun marché pour cette carte';

  @override
  String get polyMapBackToMostLikely => 'Revenir à la carte la plus probable';

  @override
  String polyMapStatePick(String state, String side) {
    return '$state : $side sur votre carte';
  }

  @override
  String get polyPillWatchlist => 'Favoris';

  @override
  String get polyWatchlistAdd => 'Ajouter aux favoris';

  @override
  String get polyWatchlistRemove => 'Retirer des favoris';

  @override
  String get hlWatchlistCreate => 'Créer des favoris';

  @override
  String get hlWatchlistCreateHint =>
      'Choisissez les marchés que vous suivez. Investir s’ouvrira sur eux.';

  @override
  String get livestreamInMiniPlayer => 'Lecture dans le mini-lecteur';

  @override
  String polyLivePossession(String team) {
    return '$team a le ballon';
  }

  @override
  String get polyMomentumTitle => 'Dynamique';

  @override
  String polyPressureLabel(String team) {
    return 'Pression : $team';
  }

  @override
  String polyPressureCaption(String points, String minutes) {
    return 'Lu uniquement à partir des prix du marché : chances de victoire en hausse de $points points en $minutes min sans changement de score.';
  }

  @override
  String polyPressureCaptionTotals(String points, String minutes) {
    return 'Lu uniquement à partir des prix du marché : chances de victoire en hausse de $points points en $minutes min sans changement de score, et le prix du Plus monte aussi.';
  }

  @override
  String polyMapsEarlier(String score) {
    return 'Cartes précédentes $score';
  }

  @override
  String get polyGameMoneyline => 'Vainqueur';

  @override
  String get polyGameSpread => 'Handicap';

  @override
  String get polyGameTotal => 'Total';

  @override
  String get polyMoreMarkets => 'Plus de marchés';

  @override
  String get polyGroupHalves => 'Mi-temps';

  @override
  String get polyGroupQuarters => 'Quart-temps';

  @override
  String get polySubStreams => 'Directs';

  @override
  String polyGameInPlayDelay(String seconds) {
    return 'Pendant le match, les ordres attendent $seconds s avant d\'arriver dans le carnet.';
  }

  @override
  String get polyMarkerGoal => 'But';

  @override
  String get polyMarkerTouchdown => 'TD';

  @override
  String get polyMarkerFieldGoal => 'FG';

  @override
  String get polyMarkerScore => 'Score';

  @override
  String get polyMarkerCorrection => 'Score corrigé';

  @override
  String get polyMarkerFinal => 'Final';

  @override
  String polyMarkerFinalOn(String date) {
    return 'Final · $date';
  }

  @override
  String polyKickoffToday(String time) {
    return 'Aujourd\'hui $time';
  }

  @override
  String polyKickoffTomorrow(String time) {
    return 'Demain $time';
  }

  @override
  String polyPosEndsTodayAt(String time) {
    return 'Fin aujourd\'hui à $time';
  }

  @override
  String polyPosEndsTomorrowAt(String time) {
    return 'Fin demain à $time';
  }

  @override
  String polyKickoffStartsInMinutes(int minutes) {
    return 'Commence dans $minutes min';
  }

  @override
  String get polyMarkerHalfTime => 'Mi-temps';

  @override
  String get polyMarkerSecondHalf => '2e mi-temps';

  @override
  String get polyMarkerFullTime => 'Fin du match';

  @override
  String polyMarkerSet(String number) {
    return 'Set $number';
  }

  @override
  String polyMarkerMap(String number) {
    return 'Carte $number';
  }

  @override
  String polyMarkerMapWon(String number) {
    return 'Carte $number gagnée';
  }

  @override
  String polyMarkerMapWonBy(String number, String team) {
    return 'Carte $number pour $team';
  }

  @override
  String polyMarkerApprox(String label) {
    return '$label (heure approximative)';
  }

  @override
  String get livestreamMiniPlayer => 'Mini-lecteur';

  @override
  String livestreamOnHost(String host) {
    return 'En direct sur $host';
  }

  @override
  String livestreamNowPlaying(String title) {
    return 'En cours de lecture : $title';
  }

  @override
  String get hlPillTrending => 'Tendances';

  @override
  String get hlKindAll => 'Tout';

  @override
  String get comboCombineTitle => 'Combiner en une seule prédiction';

  @override
  String get comboCombineSubtitle =>
      'Un seul montant. Chaque sélection doit gagner, pour un gain plus élevé.';

  @override
  String get comboStake => 'Montant';

  @override
  String get comboGettingPrice => 'Obtention d\'un prix';

  @override
  String get comboPaysIfAllWin => 'Paie si chaque sélection gagne';

  @override
  String get comboMultiplier => 'Multiplicateur';

  @override
  String comboPriceValidFor(int seconds) {
    return 'Prix valable $seconds s';
  }

  @override
  String get comboRefreshingPrice => 'Actualisation du prix';

  @override
  String get comboGetNewPrice => 'Obtenir un nouveau prix';

  @override
  String get comboNoPrice =>
      'Aucun prix pour ce combiné pour le moment. Essayez un autre montant ou d\'autres sélections.';

  @override
  String get comboPriceFailed => 'Impossible d\'obtenir un prix. Réessayez.';

  @override
  String get comboTooManyPrices =>
      'Trop de demandes de prix. Attendez une minute et réessayez.';

  @override
  String get comboPlace => 'Placer le combiné';

  @override
  String get comboPlaced => 'Combiné placé';

  @override
  String comboPlacedBody(String amount) {
    return 'Paie $amount si chaque sélection gagne.';
  }

  @override
  String get comboSettling =>
      'Votre combiné est en cours de règlement. Nous continuons à vérifier.';

  @override
  String get comboDeclined =>
      'Le prix a été retiré avant l\'exécution de votre combiné. Rien n\'a été dépensé.';

  @override
  String get comboPriceChanged =>
      'Le prix a changé. Vérifiez le nouveau prix et confirmez à nouveau.';

  @override
  String get comboStillSettling =>
      'Un combiné précédent est encore en cours de règlement. Réessayez dans un instant.';

  @override
  String comboLegsLabel(int count) {
    return 'Combiné · $count sélections';
  }

  @override
  String stepUpReasonCombo(int count) {
    return 'Confirmer votre combiné de $count sélections';
  }

  @override
  String get stepUpReasonComboClose => 'Confirmer la clôture de votre combiné';

  @override
  String get combosTitle => 'Combinés';

  @override
  String get comboPotentialPayout => 'Gain potentiel';

  @override
  String get comboEstimatedValue => 'Valeur est.';

  @override
  String get comboEstimateNote =>
      'Estimation d\'après les prix des sélections. Le prix exact s\'affiche à la clôture.';

  @override
  String comboLegsSettled(int settled, int total) {
    return '$settled sélection(s) sur $total réglée(s)';
  }

  @override
  String get comboLegWon => 'Gagnée';

  @override
  String get comboLegLost => 'Perdue';

  @override
  String get comboLegOpen => 'Ouverte';

  @override
  String get comboLegVoid => 'Annulée';

  @override
  String get comboLegs => 'Sélections';

  @override
  String get comboChartEstimate => 'Valeur estimée dans le temps';

  @override
  String get comboChartUnavailable => 'Pas encore de graphique pour ce combiné';

  @override
  String get comboClose => 'Clôturer le combiné';

  @override
  String comboCloseFor(String amount) {
    return 'Vous recevez $amount';
  }

  @override
  String get comboCloseExact => 'Montant exact après frais';

  @override
  String comboClosed(String amount) {
    return 'Combiné clôturé pour $amount';
  }

  @override
  String get comboNoBuyers =>
      'Personne n\'achète ce combiné pour le moment. Réessayez plus tard.';

  @override
  String comboClaim(String amount) {
    return 'Récupérer $amount';
  }

  @override
  String get comboLost => 'Ce combiné a perdu';

  @override
  String get hlOrdersEndedTitle => 'Terminés par Hyperliquid';

  @override
  String get hlOrderEndedMargin =>
      'Annulé : la marge était insuffisante pour le maintenir ouvert.';

  @override
  String get hlOrderEndedReduceOnly =>
      'Annulé : il pouvait seulement réduire une position qui n\'existe plus.';

  @override
  String get hlOrderEndedSibling =>
      'Annulé : son take-profit ou stop-loss associé a été exécuté.';

  @override
  String get hlOrderEndedOiCap =>
      'Annulé : ce marché a atteint sa limite d\'intérêt ouvert.';

  @override
  String get hlOrderEndedDelisted =>
      'Annulé : ce marché a été retiré de la cote.';

  @override
  String get hlOrderEndedLiquidated => 'Annulé : la position a été liquidée.';

  @override
  String get hlOrderEndedSelfTrade =>
      'Annulé : il se serait exécuté contre un autre de vos ordres.';

  @override
  String get hlOrderEndedScheduled => 'Annulé par une annulation programmée.';

  @override
  String get hlOrderEndedTriggered =>
      'Déclenché : le prix a été atteint et l\'ordre a été envoyé.';

  @override
  String get hlOrderEndedRejected => 'Refusé par Hyperliquid.';

  @override
  String get hlOrderEndedOther => 'Terminé par Hyperliquid.';

  @override
  String hlBannerFilled(String coin) {
    return 'Ordre $coin exécuté';
  }

  @override
  String hlBannerTakeProfit(String coin) {
    return 'Take-profit $coin déclenché';
  }

  @override
  String hlBannerStopLoss(String coin) {
    return 'Stop-loss $coin déclenché';
  }

  @override
  String hlBannerTriggered(String coin) {
    return 'Ordre conditionnel $coin envoyé';
  }

  @override
  String hlBannerLiquidated(String coin) {
    return 'Votre position $coin a été liquidée';
  }

  @override
  String hlBannerLiquidationRisk(String coin, String distance, String price) {
    return '$coin est à $distance de son prix de liquidation ($price). Ajoutez de la marge ou réduisez la position.';
  }

  @override
  String hlBannerFunding(String coin, String amount) {
    return 'Le financement de $coin est élevé : votre position paie environ $amount par jour.';
  }

  @override
  String hlBannerOrderCancelled(String coin, String reason) {
    return 'Ordre $coin : $reason';
  }

  @override
  String hlNextFundingPay(String time, String amount) {
    return 'Prochain financement dans $time : vous payez environ $amount';
  }

  @override
  String hlNextFundingReceive(String time, String amount) {
    return 'Prochain financement dans $time : vous recevez environ $amount';
  }

  @override
  String hlMinutesShort(int count) {
    return '$count min';
  }

  @override
  String hlBannerTakeProfitNear(String coin, String distance, String price) {
    return '$coin est à $distance de votre prix de take-profit ($price).';
  }

  @override
  String hlBannerStopLossNear(String coin, String distance, String price) {
    return '$coin est à $distance de votre prix de stop-loss ($price).';
  }

  @override
  String get hlLayerPressure => 'Pression achat/vente';

  @override
  String get hlLayerPressureNote =>
      'Part achetée et vendue sur les 5 dernières minutes';

  @override
  String get hlLayerBigTrades => 'Gros échanges';

  @override
  String get hlLayerBigTradesNote =>
      'Échanges inhabituellement importants depuis l\'ouverture du graphique';

  @override
  String get hlLayerOi => 'Signal d\'intérêt ouvert';

  @override
  String get hlLayerOiNote =>
      'Affiché après 10 minutes sur le graphique, en cas de forte variation';

  @override
  String get hlLayerCrowd => 'Niveaux Prédictions';

  @override
  String get hlLayerCrowdNote =>
      'Probabilités d\'atteindre un prix, selon Prédictions';

  @override
  String get hlLayerMacro => 'Dates Fed et inflation';

  @override
  String get hlLayerMacroNote =>
      'Prochaine décision de la Fed et prochain rapport sur l\'inflation américaine';

  @override
  String hlChartCrowdLevel(String percent, String date) {
    return '$percent d\'ici le $date';
  }

  @override
  String get hlChartFedDecision => 'Décision de la Fed';

  @override
  String get hlChartUsInflation => 'Inflation US';

  @override
  String hlChartOiRising(String percent, int minutes) {
    return 'Intérêt ouvert en hausse : $percent en $minutes min';
  }

  @override
  String hlChartOiFalling(String percent, int minutes) {
    return 'Intérêt ouvert en baisse : $percent en $minutes min';
  }

  @override
  String get hlMarginAdd => 'Ajouter de la marge';

  @override
  String get hlMarginRemove => 'Retirer de la marge';

  @override
  String get hlMarginAddExplain =>
      'Plus de marge éloigne le prix de liquidation. Elle provient de vos liquidités disponibles.';

  @override
  String get hlMarginRemoveExplain =>
      'Moins de marge rapproche le prix de liquidation. Elle retourne dans vos liquidités disponibles.';

  @override
  String hlMarginCanAdd(String amount) {
    return 'Disponible : $amount';
  }

  @override
  String hlMarginCanRemove(String amount) {
    return 'Retirable : $amount';
  }

  @override
  String get hlMarginLeverageAfter => 'Levier après';

  @override
  String get hlMarginTooMuch =>
      'C\'est plus que ce que vous pouvez transférer.';

  @override
  String get hlMarginAdded => 'Marge ajoutée';

  @override
  String get hlMarginRemoved => 'Marge retirée';

  @override
  String hlMarginStepUp(String coin) {
    return 'Modifier la marge sur $coin';
  }

  @override
  String get hlPositionMoney => 'Votre argent dans la position';

  @override
  String get hlIfYouCloseNow => 'Si vous clôturez maintenant';

  @override
  String get hlMargin => 'Marge';

  @override
  String get hlPositionSizeExplain =>
      'La taille de position est le montant que votre effet de levier contrôle, pas votre argent. En clôturant, vous récupérez votre marge plus le gain ou la perte.';

  @override
  String get hlLiquidation => 'Liquidation';

  @override
  String hlLiqAway(String percent) {
    return 'à $percent';
  }

  @override
  String get hlNoLiquidationPrice => 'Pas de prix de liquidation';

  @override
  String get hlMarginModeAdd => 'Ajouter';

  @override
  String get hlMarginModeRemove => 'Retirer';

  @override
  String hlMarginAddTitle(String coin) {
    return 'Ajouter de la marge à $coin';
  }

  @override
  String hlMarginRemoveTitle(String coin) {
    return 'Retirer de la marge de $coin';
  }

  @override
  String hlMarginAddSummary(String amount) {
    return 'Ajoute $amount de votre solde Investir à cette position.';
  }

  @override
  String hlMarginRemoveSummary(String amount) {
    return 'Retire $amount de cette position et le remet sur votre solde Investir.';
  }

  @override
  String hlMarginLiqMoves(String from, String to) {
    return 'Le prix de liquidation passe de $from à $to.';
  }

  @override
  String hlMarginCashMoves(String from, String to) {
    return 'Votre solde Investir passe de $from à $to.';
  }

  @override
  String hlSlipChangesPosition(String coin) {
    return 'Cela modifie aussi le levier et le mode de marge de votre position $coin ouverte.';
  }

  @override
  String hlSlipOiCapWarning(String coin) {
    return '$coin a atteint sa limite d\'intérêt ouvert. Les ordres qui augmentent une position peuvent être refusés. Réduire ou clôturer reste possible.';
  }

  @override
  String get hlRejectTick =>
      'Le prix ne correspond pas aux paliers de prix de ce marché. Essayez un prix plus arrondi.';

  @override
  String get hlRejectMinNotional => 'Les ordres doivent valoir au moins 10 \$.';

  @override
  String get hlRejectReduceOnly =>
      'Cet ordre peut seulement réduire votre position, et il l\'aurait augmentée. La position est peut-être déjà clôturée.';

  @override
  String get hlRejectPostOnly =>
      'Un ordre post-only ne peut pas s\'exécuter immédiatement. Éloignez le prix du marché.';

  @override
  String get hlRejectNoLiquidity =>
      'Personne n\'était disponible pour échanger à ce prix. Réessayez ou autorisez plus de slippage.';

  @override
  String get hlRejectTpsl =>
      'Le prix de take-profit ou de stop-loss est du mauvais côté du prix actuel.';

  @override
  String get hlRejectOiCap =>
      'Ce marché a atteint sa limite d\'intérêt ouvert, l\'augmentation des positions est donc suspendue. Vous pouvez toujours réduire ou clôturer.';

  @override
  String get hlRejectOracle => 'Ce prix est trop éloigné du prix du marché.';

  @override
  String amountMinimumInline(String amount) {
    return 'Minimum $amount';
  }

  @override
  String get salSource => 'Source';

  @override
  String get portfolioStatVolume => 'Volume échangé';

  @override
  String get portfolioStatTrades => 'Ordres exécutés';

  @override
  String get investingDeposit => 'Dépôt pour Investir';

  @override
  String get predictionsDeposit => 'Dépôt pour Prédictions';

  @override
  String get walletActionsTitle => 'Centre financier';

  @override
  String portfolioCategoryShare(String percent) {
    return '$percent du total';
  }

  @override
  String get shareHeaderLabel => 'Envoyer à un ami';

  @override
  String get bragPositionAction => 'Frimez avec cette position';

  @override
  String get bragPositionActionSub => 'Une carte avec votre résultat';

  @override
  String get bragPortfolioAction => 'Frimez avec votre portefeuille';

  @override
  String get bragBarLabel => 'Partager et frimer';

  @override
  String get bragPortfolioBarLabel => 'Partager mon portefeuille';

  @override
  String get bragPnlBarLabel => 'Partager mes gains';

  @override
  String get bragMyPnl => 'Mes gains';

  @override
  String bragShareText(String title, String link) {
    return '$title sur Kute $link';
  }

  @override
  String get bragMyPortfolio => 'Mon portefeuille';

  @override
  String bragHoldingsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count autres',
      one: '+$count autre',
    );
    return '$_temp0';
  }

  @override
  String get bragCodeLabel => 'Code';

  @override
  String get bragSinceYouBought => 'Depuis l\'achat';

  @override
  String get bragAboutIt => 'Faites-le savoir';

  @override
  String get positionShareCardSub =>
      'Envoyez le marché ou montrez votre résultat';

  @override
  String get recoverYourAccountTitle => 'Récupérer votre compte';

  @override
  String get barNeedAmount => 'Saisissez un montant';

  @override
  String get barNeedLowerAmount => 'Réduisez le montant';

  @override
  String get barNeedRaiseAmount => 'Augmentez le montant';

  @override
  String get barNeedRecipient => 'Ajoutez un destinataire';

  @override
  String get barNeedNetwork => 'Choisissez un réseau';

  @override
  String get barNeedCoin => 'Choisissez un jeton';

  @override
  String get barNeedAddress => 'Collez une adresse';

  @override
  String get barNeedValidAddress => 'Vérifiez l\'adresse';

  @override
  String get barNeedTick => 'Cochez la case pour continuer';

  @override
  String get barNeedPin => 'Saisissez votre PIN à 6 chiffres';

  @override
  String get barNeedPinAgain => 'Saisissez à nouveau le PIN';

  @override
  String get barNeedPinCreate => 'Créer';

  @override
  String get barNeedName => 'Saisissez un nom';

  @override
  String get barNeedCode => 'Saisissez un code';

  @override
  String get barNeedPhrase => 'Saisissez vos 12 mots';

  @override
  String get passkeyChoiceHaveWallet => 'J\'ai déjà un portefeuille';

  @override
  String get startLogIn => 'Se connecter';

  @override
  String get logInChoiceDescription =>
      'Choisissez comment ouvrir votre portefeuille.';

  @override
  String get logInWithWords => 'Utiliser vos 12 mots';

  @override
  String get barNeedPublicKey => 'Collez une clé publique';

  @override
  String get barNeedNote => 'Rédigez une note';

  @override
  String get barNeedFee => 'Choisissez des frais';

  @override
  String get barNeedPrice => 'Obtention d\'un prix…';

  @override
  String get barNeedOption => 'Choisissez une option';

  @override
  String get barNeedWallet => 'Choisissez un portefeuille';

  @override
  String get barNeedCheckAmount => 'Vérifiez le montant';

  @override
  String get barNeedWait => 'Un instant…';

  @override
  String get searchPredictionsOrManageAi =>
      'Chercher des prédictions ou gérer par IA';

  @override
  String get searchInvestmentsOrManageAi =>
      'Chercher des placements ou gérer par IA';

  @override
  String get searchOrManageAi => 'Cherchez ou gérez par IA';

  @override
  String get connectOwnAiTitle => 'Connectez votre propre IA';

  @override
  String get connectOwnAiSubtitle =>
      'Laissez Claude, ChatGPT ou Grok gérer votre portefeuille';

  @override
  String get financialHubAndSettings => 'Centre financier et paramètres';

  @override
  String get portfolioStatsActive => 'Actives';

  @override
  String get portfolioStatsHistoric => 'Historique';

  @override
  String get portfolioStatAtStake => 'Montant engagé';

  @override
  String get portfolioProfitLoss => 'Gains';

  @override
  String slipCtaAddTo(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Renforcer le long · $amount',
        'other': 'Renforcer le short · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaReduce(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Réduire le long · $amount',
        'other': 'Réduire le short · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaClose(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Clôturer le long',
        'other': 'Clôturer le short',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaFlip(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Passer en long · $amount',
        'other': 'Passer en short · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionAdds(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Vous détenez un long de $size $coin — cet ordre le renforce',
        'other': 'Vous détenez un short de $size $coin — cet ordre le renforce',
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
            'Vous détenez un long de $size $coin — cet ordre le réduit à $remaining $coin',
        'other':
            'Vous détenez un short de $size $coin — cet ordre le réduit à $remaining $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionCloses(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Vous détenez un long de $size $coin — cet ordre le clôture',
        'other': 'Vous détenez un short de $size $coin — cet ordre le clôture',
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
            'Vous détenez un long de $size $coin — cet ordre le clôture et ouvre un short de $remainder $coin',
        'other':
            'Vous détenez un short de $size $coin — cet ordre le clôture et ouvre un long de $remainder $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptAddedTo(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Long renforcé',
        'other': 'Short renforcé',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptReduced(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Long réduit · $size $coin',
        'other': 'Short réduit · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptClosed(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Long clôturé',
        'other': 'Short clôturé',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptFlipped(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Passé en long · $size $coin',
        'other': 'Passé en short · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String get investmentsTotal => 'Total des investissements';

  @override
  String oneBalanceMovingTo(String amount, String venue) {
    return '$amount en cours de transfert vers $venue';
  }

  @override
  String oneBalanceComingBack(String amount, String venue) {
    return '$amount en retour depuis $venue';
  }

  @override
  String oneBalanceWaitingToWithdraw(String amount) {
    return '$amount indisponible jusqu\'à la fin du rééquilibrage';
  }

  @override
  String oneBalanceIncoming(String amount) {
    return '$amount en cours de réception';
  }

  @override
  String slipAddToInvestments(String amount) {
    return 'Ajouter $amount à Dollars';
  }

  @override
  String slipCtaSideCoin(String side, String coin) {
    return '$side $coin';
  }

  @override
  String slipCtaSideMinimum(String side, String coin) {
    return '$side le minimum sur $coin';
  }

  @override
  String slipCtaSideAmount(String side, String amount) {
    return '$side $amount';
  }

  @override
  String betPlaceOnSide(String side) {
    return 'Placer le minimum sur $side';
  }

  @override
  String betAmountOnSide(String amount, String side) {
    return '$amount sur $side';
  }

  @override
  String slipAddThenOrder(String amount, String order) {
    return 'Ajouter $amount · $order';
  }

  @override
  String slipShortOfMinimum(String amount) {
    return 'Il manque $amount pour atteindre le minimum';
  }

  @override
  String slipAddsToYourPosition(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Renforce votre Long',
        'other': 'Renforce votre Short',
      },
    );
    return '$_temp0';
  }

  @override
  String betSlipPaysIfYouWin(String side, String amount) {
    return '$side · rapporte $amount si vous gagnez';
  }

  @override
  String get slipMoveFee => 'Frais de transfert';

  @override
  String get slipMoveFromDollars => 'Transfert depuis Dollars';

  @override
  String get slipMoveFromBitcoin => 'Transfert depuis Bitcoin';

  @override
  String get slipMoveFromInvesting => 'Transfert depuis Investir';

  @override
  String get slipMoveFromPredictions => 'Transfert depuis Prédictions';

  @override
  String get addMoneyToInvestments => 'Ajouter de l\'argent à Dollars';

  @override
  String get depositFromSpendingWallet => 'Votre portefeuille de dépenses';

  @override
  String depositFromSpendingWalletWithBalance(String amount) {
    return 'Votre portefeuille de dépenses · $amount';
  }

  @override
  String get depositFromAnotherWalletSubtitle =>
      'Obtenez une adresse pour envoyer des dollars';

  @override
  String get portfolioStatOpenPnl => 'Gains latents';

  @override
  String multiMoveSendTitle(String amount) {
    return 'Envoyer $amount';
  }

  @override
  String multiMoveTitle(String amount, String destination) {
    return 'Transférer $amount vers $destination';
  }

  @override
  String multiMoveDeliveredRemaining(String delivered, String remaining) {
    return '$delivered livrés · $remaining restants';
  }

  @override
  String get activityPartlyDone => 'Partiellement effectué';

  @override
  String multiMoveStillIn(String amount, String place) {
    return '$amount est toujours dans $place';
  }

  @override
  String multiMovePurchaseWaiting(String amount, String balance) {
    return 'Vos $amount sont dans $balance. Touchez pour les transférer vers Bitcoin';
  }

  @override
  String multiMoveSendWaiting(String amount, String balance) {
    return 'Vos $amount sont dans $balance. L’envoi n’a pas abouti';
  }

  @override
  String get usdReceiveDepositNow => 'Déposer maintenant';

  @override
  String get usdReceiveFromYourWallet => 'Depuis votre portefeuille';

  @override
  String get usdReceiveFromAnotherWallet =>
      'Depuis un autre portefeuille ou une plateforme';

  @override
  String get receiveAnotherCrypto => 'Autre crypto';

  @override
  String anotherCryptoCoinsAndMore(String coins) {
    return '$coins et d\'autres';
  }

  @override
  String anotherCryptoCoinsPair(String first, String second) {
    return '$first et $second';
  }

  @override
  String get usdWithdrawToYourWallet => 'Vers votre portefeuille';

  @override
  String get usdWithdrawToAnotherWallet =>
      'Vers un autre portefeuille ou une plateforme';

  @override
  String get usdWithdrawNow => 'Retirer maintenant';

  @override
  String slipStepAddingToInvestments(String amount) {
    return 'Ajout de $amount à Dollars';
  }

  @override
  String get slipStepPreparingPrediction => 'Préparation de votre prédiction';

  @override
  String get slipStepPreparingOrder => 'Préparation de votre ordre';

  @override
  String slipStepPlacingBet(String amount, String side) {
    return 'Mise de $amount sur $side';
  }

  @override
  String slipStepOpeningOrder(String amount, String side, String market) {
    return 'Ouverture de $amount $side $market';
  }

  @override
  String get slipStepTakingLonger =>
      'Cela prend plus de temps que prévu. Encore un instant, c\'est presque fini.';

  @override
  String slipFundingReadyToPlace(String amount) {
    return 'Vos $amount sont dans Dollars. Touchez pour placer.';
  }

  @override
  String get slipFundingBitcoinBack =>
      'L\'ajout à Dollars n\'a pas abouti. Vos bitcoins vous reviennent.';

  @override
  String get slipFundingPriceMoved => 'Le prix a bougé trop vite.';

  @override
  String get slipFundingRoundClosed =>
      'Ce tour s\'est fermé avant l\'arrivée de votre argent.';

  @override
  String slipFundingRoundPriceMoved(String price) {
    return 'Le prix est passé à $price pendant le transfert de votre argent.';
  }

  @override
  String slipFundingRoundEnded(String amount) {
    return 'Ce tour s\'est terminé pendant le transfert de votre argent. Vos $amount sont dans Prédictions.';
  }

  @override
  String slipFundingInPredictions(String amount) {
    return 'Vos $amount sont dans Prédictions. Touchez pour réessayer.';
  }

  @override
  String slipFundingInInvesting(String amount) {
    return 'Vos $amount sont dans Investir. Touchez pour réessayer.';
  }

  @override
  String hlMarginStepAdding(String amount, String coin) {
    return 'Ajout de $amount de marge à $coin';
  }

  @override
  String hlMarginFundingReady(String amount) {
    return 'Vos $amount sont dans Dollars. Touchez pour ajouter la marge.';
  }

  @override
  String get positionProtectIt => 'La protéger';

  @override
  String hlRiskLiquidationLong(String market, String price, String amount) {
    return 'Si $market descend à $price, cette position est clôturée et vous perdez $amount.';
  }

  @override
  String hlRiskLiquidationShort(String market, String price, String amount) {
    return 'Si $market monte à $price, cette position est clôturée et vous perdez $amount.';
  }

  @override
  String polyRiskOutcome(String outcome, String cost, String payout) {
    return 'Si $outcome perd, vous perdez $cost ; s\'il gagne, vous recevez $payout.';
  }

  @override
  String moneyStepMovingFrom(String amount, String source) {
    return 'Transfert de $amount depuis $source';
  }

  @override
  String moneyStepMovedFrom(String amount, String source) {
    return '$amount transférés depuis $source';
  }

  @override
  String moneyStepMovingFromTo(
      String amount, String source, String destination) {
    return 'Transfert de $amount depuis $source → $destination';
  }

  @override
  String moneyStepMovedFromTo(
      String amount, String source, String destination) {
    return '$amount transférés depuis $source → $destination';
  }

  @override
  String moneyStepMoveFailed(String amount, String source) {
    return '$amount depuis $source n\'ont pas été transférés';
  }

  @override
  String moneyStepFellBack(String source, String via) {
    return 'Route $source saturée, passage par $via';
  }

  @override
  String moneyStepViaDollars(String source, String via) {
    return '$source passe par $via';
  }

  @override
  String moneyStepRouteUnavailable(String source, String via) {
    return 'Route $source indisponible, passage par $via';
  }

  @override
  String moneyStepTooSmallDirect(String source, String via) {
    return 'Montant trop faible pour passer directement depuis $source, passage par $via';
  }

  @override
  String multiMoveOrderWaiting(String amount, String balance) {
    return 'Vos $amount sont dans $balance. L’ordre n’a pas abouti';
  }

  @override
  String get moneyStepConverting => 'Conversion en pUSD';

  @override
  String get moneyStepConverted => 'Converti en pUSD';

  @override
  String moneyStepGathering(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'En attente de tout l’argent',
      two: 'En attente des deux arrivées',
    );
    return '$_temp0';
  }

  @override
  String moneyStepGathered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tout est arrivé',
      two: 'Les deux sont arrivés',
    );
    return '$_temp0';
  }

  @override
  String moneyStepMovingTwo(
      String amount1, String source1, String amount2, String source2) {
    return 'Transfert de $amount1 depuis $source1 et de $amount2 depuis $source2';
  }

  @override
  String moneyStepMovingMany(String amount, int count) {
    return 'Transfert de $amount depuis $count soldes';
  }

  @override
  String get moneyStepApproving => 'Autorisation de dépense';

  @override
  String get moneyStepApproved => 'Dépense autorisée';

  @override
  String get moneyStepConfirming => 'Confirmation du solde';

  @override
  String get moneyStepConfirmed => 'Solde confirmé';

  @override
  String get moneyStepCrediting => 'Crédit sur le solde de trading';

  @override
  String get moneyStepCredited => 'Crédité sur le solde de trading';

  @override
  String moneyStepBuying(String amount) {
    return 'Transfert de $amount vers Bitcoin';
  }

  @override
  String moneyStepBought(String amount) {
    return '$amount transférés vers Bitcoin';
  }

  @override
  String get moneyStepArriving => 'Arrivée dans Bitcoin';

  @override
  String get moneyStepArrived => 'Arrivé dans Bitcoin';

  @override
  String moneyStepSending(String amount) {
    return 'Envoi de $amount';
  }

  @override
  String moneyStepSent(String amount) {
    return '$amount envoyés';
  }

  @override
  String moneyStepCompact(String source, String destination, String amount) {
    return '$source → $destination · $amount';
  }

  @override
  String moneyJourneyAt(String place) {
    return 'À $place';
  }

  @override
  String moneyJourneyArrived(int count, int total) {
    return '$count sur $total arrivés';
  }

  @override
  String get moneyJourneyPlaced => 'Placé !';

  @override
  String cctpRefundReturnedTo(String network, String address) {
    return 'Remboursé sur votre adresse $network $address.';
  }

  @override
  String get cctpRefundMoveWithWallet =>
      'Pour le déplacer, utilisez un portefeuille comme MetaMask avec la même phrase de récupération.';

  @override
  String get cctpRefundContactSupport =>
      'Pour le déplacer, contactez l\'assistance.';

  @override
  String get portfolioSectionPnlCharts => 'Gains';

  @override
  String get portfolioSectionBalances => 'Positions';

  @override
  String balanceChangePastWeek(String change) {
    return '$change sur la dernière semaine';
  }

  @override
  String balanceChangePastMonth(String change) {
    return '$change sur le dernier mois';
  }

  @override
  String balanceChangePast3Months(String change) {
    return '$change sur les 3 derniers mois';
  }

  @override
  String balanceChangePastYear(String change) {
    return '$change sur la dernière année';
  }

  @override
  String balanceChangeAllTime(String change) {
    return '$change au total';
  }

  @override
  String balanceChangeSince(String change, String date) {
    return '$change depuis le $date';
  }

  @override
  String balanceChangeBetween(String change, String start, String end) {
    return '$change, $start – $end';
  }

  @override
  String get balanceNoChangePastWeek =>
      'Aucun changement sur la dernière semaine';

  @override
  String get balanceNoChangePastMonth => 'Aucun changement sur le dernier mois';

  @override
  String get balanceNoChangePast3Months =>
      'Aucun changement sur les 3 derniers mois';

  @override
  String get balanceNoChangePastYear =>
      'Aucun changement sur la dernière année';

  @override
  String balanceNoChangeSince(String date) {
    return 'Aucun changement depuis le $date';
  }

  @override
  String balanceNoChangeBetween(String start, String end) {
    return 'Aucun changement, $start – $end';
  }

  @override
  String get balanceChartEmptyBitcoin =>
      'L\'évolution de votre solde s\'affichera ici dès que vous détiendrez des bitcoins';

  @override
  String get balanceChartEmptyDollars =>
      'L\'évolution de votre solde s\'affichera ici dès que vous détiendrez des dollars';

  @override
  String get chartPeriodPastDay => 'Dernier jour';

  @override
  String get chartPeriodPastWeek => 'Dernière semaine';

  @override
  String get chartPeriodPastMonth => 'Dernier mois';

  @override
  String get chartPeriodPast3Months => '3 derniers mois';

  @override
  String get chartPeriodPastYear => 'Dernière année';

  @override
  String get chartPeriodAllTime => 'Depuis le début';

  @override
  String get chartNoChange => 'Aucune variation';

  @override
  String get pnlChartNoHistory =>
      'Vos gains s\'affichent après votre première position.';

  @override
  String get balanceChartNoHistory =>
      'L\'historique de votre solde commence avec votre première transaction.';

  @override
  String get pnlChartEmpty =>
      'Vos gains s\'afficheront ici dès que vous négocierez ou ferez des prédictions';

  @override
  String portfolioPositionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count positions',
      one: '$count position',
    );
    return '$_temp0';
  }

  @override
  String get portfolioBuyingPower => 'Disponible à investir';

  @override
  String get portfolioNoOpenPositions => 'Aucune position ouverte';

  @override
  String portfolioRowShares(String shares, String price) {
    return '$shares parts · moy. $price';
  }

  @override
  String portfolioRowEntry(String price) {
    return 'entrée $price';
  }

  @override
  String get activityOnItsWay => 'En route';

  @override
  String get investingTradfi => 'Traditionnel';

  @override
  String get purchaseShort => 'Acheter';

  @override
  String get categoryGroupDiscover => 'Découvrir';

  @override
  String get categoryGroupMarkets => 'Marchés';

  @override
  String get categoryGroupTopics => 'Sujets';

  @override
  String get categoryGroupTrendingNow => 'Tendances du moment';

  @override
  String categoryStatMarkets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count marchés',
      one: '$count marché',
    );
    return '$_temp0';
  }

  @override
  String get categoryStatMostActive => 'Les plus actifs';

  @override
  String get categoryStatToday => 'aujourd\'hui';

  @override
  String categoryStatVolToday(String amount) {
    return '$amount vol. aujourd\'hui';
  }

  @override
  String categoryAllOf(String group) {
    return 'Tout $group';
  }

  @override
  String get searchHomeMovingNow => 'En mouvement';

  @override
  String get searchHomeTrendingPredictions => 'Prédictions tendance';

  @override
  String get barPickMarketGroup => 'Choisissez un groupe de marchés';

  @override
  String get barPickMarketGroupSub => 'ou demandez à Sal d\'en trouver un';

  @override
  String get barShareWithFriends => 'Envoyer à un ami';

  @override
  String get barShareMarketSub => 'Envoyez le marché ou une prédiction';

  @override
  String get barSharePositionSub => 'Envoyez le marché ou votre position';

  @override
  String get shareTheMarket => 'Envoyer le marché';

  @override
  String get shareTheMarketSub => 'Ils reçoivent un lien pour le voir';

  @override
  String get shareThisPosition => 'Envoyer cette position';

  @override
  String get shareThisPositionSub => 'Le marché et vos résultats';

  @override
  String get sendThisPrediction => 'Envoyer cette prédiction';

  @override
  String get sendThisInvestment => 'Envoyer cet investissement';

  @override
  String get sendThisPickSub => 'Votre choix arrive prêt à être placé';

  @override
  String sharePickOn(String outcome, String title) {
    return '$outcome sur $title';
  }

  @override
  String get portfolioInvestedLabel => 'Investi';

  @override
  String get portfolioAvailableLabel => 'Disponible';

  @override
  String get balanceNoHistoryTitle => 'Pas encore d\'historique de solde';

  @override
  String get balanceNoHistorySub =>
      'Il commence avec votre première transaction.';

  @override
  String balanceGoalLevel(int level) {
    return 'Niveau $level';
  }

  @override
  String get balanceLevelName0 => 'Sieste Kute';

  @override
  String get balanceLevelName1 => 'Pièce Kute';

  @override
  String get balanceLevelName2 => 'Pile Kute';

  @override
  String get balanceLevelName3 => 'Podium Kute';

  @override
  String get balanceLevelName4 => 'Mallette Kute';

  @override
  String get balanceLevelName5 => 'Coffre Kute';

  @override
  String get balanceLevelName6 => 'Tour Kute';

  @override
  String get balanceLevelName7 => 'Lingots Kute';

  @override
  String get balanceLevelName8 => 'Tas Kute';

  @override
  String get balanceLevelName9 => 'Couronne Kute';

  @override
  String get balanceLevelName10 => 'Légende Kute';

  @override
  String get balanceLevelName11 => 'Hors des graphiques Kute';

  @override
  String balanceGoalProgress(int percent, String goal) {
    return '$percent % vers $goal';
  }

  @override
  String get balanceGoalsHeading => 'Objectifs';

  @override
  String get balanceGoalsTab => 'Objectifs';

  @override
  String get balanceLadderTitle => 'Niveaux';

  @override
  String balanceLadderFrom(String amount) {
    return 'À partir de $amount';
  }

  @override
  String balanceLadderUnder(String amount) {
    return 'Moins de $amount';
  }

  @override
  String get balanceGoalNext => 'Prochain objectif';

  @override
  String balanceGoalToGo(String amount) {
    return 'Encore $amount';
  }

  @override
  String balanceGoalChartLabel(String goal) {
    return 'Prochain : $goal';
  }

  @override
  String balanceGoalMove(String amount) {
    return 'Déplacer $amount vers Dollars';
  }

  @override
  String get balanceGoalMovePlain => 'Déplacer vers Dollars';

  @override
  String balanceMilestonePassed(String amount) {
    return 'Vous avez dépassé $amount';
  }

  @override
  String get balanceMilestonePassedLine =>
      'Bitcoin et dollars réunis. Sal fait comme si de rien n\'était.';

  @override
  String get pnlNoHistoryTitle => 'Pas encore de gains';

  @override
  String get pnlByVenue => 'Par plateforme';

  @override
  String get portfolioPnlAllVenues => 'Tout';

  @override
  String portfolioOpenPnlNotCharted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count positions absentes du graphique (historique indisponible)',
      one: '$count position absente du graphique (historique indisponible)',
    );
    return '$_temp0';
  }

  @override
  String portfolioHeroUp(String amount) {
    return 'Hausse de $amount';
  }

  @override
  String portfolioHeroDown(String amount) {
    return 'Baisse de $amount';
  }

  @override
  String portfolioPnlYoureUp(String amount) {
    return 'En hausse de $amount';
  }

  @override
  String portfolioPnlYoureDown(String amount) {
    return 'En baisse de $amount';
  }

  @override
  String get portfolioPnlFromClosed => 'Des positions clôturées';

  @override
  String get portfolioPnlOnOpen => 'Des positions ouvertes';

  @override
  String get portfolioPnlByProduct => 'Par produit';

  @override
  String get portfolioClosedPositions => 'Positions clôturées';

  @override
  String get portfolioBrowseInvesting => 'Explorer les marchés';

  @override
  String get dollarsStartInvesting => 'Commencer à investir';

  @override
  String get activityFilterTrades => 'Opérations';

  @override
  String get activityFilterPayouts => 'Paiements';

  @override
  String get activityFilterTransfers => 'Transferts';

  @override
  String activityRowClosedLong(String coin) {
    return 'Clôturé · $coin Long';
  }

  @override
  String activityRowClosedShort(String coin) {
    return 'Clôturé · $coin Short';
  }

  @override
  String get pnlStatRealisedAllTime => 'Réalisé depuis le début';

  @override
  String get pnlStatUnrealisedAllTime => 'Non réalisé depuis le début';

  @override
  String portfolioInvestedInVenue(String venue) {
    return 'Investi dans $venue';
  }

  @override
  String get pnlStatWinRate => 'Taux de réussite';

  @override
  String get portfolioAllTime => 'Depuis le début';

  @override
  String get barWhatIsThis => 'Qu\'est-ce que c\'est ?';

  @override
  String get barReceiveExplainSub =>
      'Sal explique comment fonctionne la réception';

  @override
  String get barReceiveQuestion =>
      'Explique-moi cet écran de réception : le QR code, l\'adresse Lightning, Unifié vs Bitcoin uniquement vs Lightning uniquement, et ce que signifie « Accepte aussi »';

  @override
  String get barScannerLabel => 'Que puis-je scanner ?';

  @override
  String get barScannerQuestion =>
      'Que puis-je scanner avec le scanner de Kute : adresses, factures, QR codes, et que se passe-t-il après un scan ?';

  @override
  String get barBackupLabel => 'Pourquoi sauvegarder ?';

  @override
  String get barBackupQuestion =>
      'Pourquoi dois-je sauvegarder mon portefeuille, qu\'est-ce que la phrase de récupération et comment la garder en sécurité ?';

  @override
  String get barReceiptLabel => 'Que s\'est-il passé ?';

  @override
  String get barReceiptQuestion =>
      'Explique-moi ce reçu de transaction : ce qui a bougé, les frais, le statut et ce que signifie chaque ligne';

  @override
  String get barAskSalSub => 'Interrogez Sal sur cet écran';

  @override
  String get barMoveMoney => 'Transférer de l\'argent';

  @override
  String get barMoveMoneySub => 'demandez à Sal où l\'envoyer';

  @override
  String get barAskWhatNext => 'Demandez à Sal la suite';

  @override
  String get barAskAboutKute => 'Interrogez Sal sur Kute';

  @override
  String get searchHomeRecent => 'Récents';

  @override
  String get searchHomeClear => 'Effacer';

  @override
  String get searchScopeTitle => 'Rechercher dans';

  @override
  String get searchShowMore => 'Afficher plus';

  @override
  String get shareSendToAnyone => 'Envoyer à n\'importe qui';

  @override
  String get shareSendToAnyoneSubtitle => 'Un lien à récupérer avec Kute';

  @override
  String get shareWhoIsItFor => 'C\'est pour qui ?';

  @override
  String get shareFirstNameHint => 'Prénom (facultatif)';

  @override
  String get shareCreateLink => 'Créer le lien';

  @override
  String get shareCreatingLink => 'Création du lien';

  @override
  String get shareCreateFailed => 'Impossible de créer le lien. Réessayez.';

  @override
  String shareAmountInBitcoin(String amount) {
    return '$amount en Bitcoin';
  }

  @override
  String shareMessageNamed(String name, String amount, String url) {
    return '$name, je t\'ai envoyé $amount avec Kute. À récupérer ici : $url';
  }

  @override
  String shareMessageUnnamed(String amount, String url) {
    return 'Je t\'ai envoyé $amount avec Kute. À récupérer ici : $url';
  }

  @override
  String shareMessagePredictionNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, je t\'ai envoyé une prédiction sur Kute : $outcome sur $title, $amount. Récupère-la : $url';
  }

  @override
  String shareMessagePredictionUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Je t\'ai envoyé une prédiction sur Kute : $outcome sur $title, $amount. Récupère-la : $url';
  }

  @override
  String shareMessageInvestmentNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, je t\'ai envoyé un investissement sur Kute : $outcome sur $title, $amount. Récupère-le : $url';
  }

  @override
  String shareMessageInvestmentUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Je t\'ai envoyé un investissement sur Kute : $outcome sur $title, $amount. Récupère-le : $url';
  }

  @override
  String shareLinkSentWaiting(String name) {
    return 'Lien envoyé · en attente de récupération par $name';
  }

  @override
  String get shareLinkSentWaitingUnnamed =>
      'Lien envoyé · en attente de récupération';

  @override
  String get shareLinkClaimedReady => 'Récupéré · prêt à envoyer';

  @override
  String get shareLinkPaid => 'Envoyé';

  @override
  String get shareLinkCancelled => 'Annulé';

  @override
  String get shareLinkExpired => 'Expiré';

  @override
  String get shareLinkCancel => 'Annuler le lien';

  @override
  String get shareLinkCancelFailed =>
      'Impossible d\'annuler le lien. Réessayez.';

  @override
  String get shareLinkShareAgain => 'Partager à nouveau';

  @override
  String get sharePendingLinksTitle => 'Liens envoyés';

  @override
  String shareClaimedPromptTitle(String name, String amount) {
    return '$name a récupéré vos $amount';
  }

  @override
  String shareClaimedPromptTitleUnnamed(String amount) {
    return 'Vos $amount ont été récupérés';
  }

  @override
  String get shareClaimedPromptBody =>
      'Envoyez maintenant pour terminer. Les fonds ne quittent votre portefeuille qu\'après votre confirmation.';

  @override
  String get shareSendNow => 'Envoyer maintenant';

  @override
  String get shareLater => 'Plus tard';

  @override
  String get storageWarningBackupTitle => 'Notez vos 12 mots';

  @override
  String get storageWarningBackupBody =>
      'Ce portefeuille se trouve dans ce navigateur. Le navigateur peut effacer les données d\'un site si vous ne l\'ouvrez pas pendant 7 jours. Vos 12 mots sont le seul moyen de le récupérer.';

  @override
  String get storageWarningHomeScreenTitle =>
      'Ajoutez Kute à votre écran d\'accueil';

  @override
  String get storageWarningHomeScreenBody =>
      'Sur l\'écran d\'accueil, Kute garde ses données même si vous ne l\'ouvrez pas pendant un moment. Ouvrez le menu Partager, puis choisissez Sur l\'écran d\'accueil. Kute y démarre vide : touchez Se connecter et saisissez vos 12 mots.';

  @override
  String get storageWarningDockTitle => 'Ajoutez Kute à votre Dock';

  @override
  String get storageWarningDockBody =>
      'Dans Safari, choisissez Fichier, puis Ajouter au Dock. Kute s\'ouvre alors depuis le Dock comme une app à part, séparée de Safari. Il démarre vide : choisissez Se connecter et saisissez vos 12 mots.';

  @override
  String get shareSendFailed =>
      'Envoi impossible. Kute vous le redemandera à sa prochaine ouverture.';

  @override
  String claimTitle(String sender, String amount) {
    return '$sender vous a envoyé $amount';
  }

  @override
  String get claimSomeone => 'Quelqu\'un';

  @override
  String claimMarketLine(String market) {
    return 'pour une prédiction sur $market';
  }

  @override
  String get claimButton => 'Récupérer';

  @override
  String get claimClaiming => 'Récupération';

  @override
  String get claimOnItsWay => 'En route';

  @override
  String claimArrivesWhenOpens(String sender) {
    return 'Le paiement arrive dès que $sender ouvre Kute.';
  }

  @override
  String claimSentPrediction(String sender) {
    return '$sender vous a envoyé une prédiction';
  }

  @override
  String claimSentInvestment(String sender) {
    return '$sender vous a envoyé un investissement';
  }

  @override
  String claimPickAmount(String outcome, String amount) {
    return '$outcome · $amount';
  }

  @override
  String claimWaitingForSender(String sender) {
    return 'En attente de l\'envoi par $sender';
  }

  @override
  String claimArrivedInDollars(String amount) {
    return '$amount est arrivé dans vos Dollars';
  }

  @override
  String get claimPlacePrediction => 'Placer la prédiction';

  @override
  String get claimPlaceInvestment => 'Placer l\'investissement';

  @override
  String get claimOpenMarket => 'Ouvrir le marché';

  @override
  String get claimAlreadyClaimed => 'Ce lien a déjà été récupéré.';

  @override
  String get claimExpired => 'Ce lien a expiré.';

  @override
  String get claimUnavailable => 'Ce lien n\'est pas disponible.';

  @override
  String get claimFailed => 'Récupération impossible. Réessayez.';

  @override
  String get claimNeedsWallet =>
      'Votre portefeuille est encore en préparation. Réessayez dans un instant.';

  @override
  String get shareMarketShareLink => 'Envoyer le lien';

  @override
  String shareMarketLookAt(String title, String link) {
    return 'Regarde ça sur Kute : $title $link';
  }

  @override
  String shareMarketChance(String chance) {
    return '$chance % de chances';
  }

  @override
  String get sendRecipientSearchHint => 'Nom, téléphone ou adresse crypto';

  @override
  String get sendRecipientSearchHintNoPhone => 'Nom ou adresse crypto';

  @override
  String get sendMoveToYourDollars => 'Transférer vers tes Dollars';

  @override
  String get sendMoveToYourBitcoin => 'Transférer vers ton Bitcoin';

  @override
  String sendWhatTitle(String name) {
    return 'Envoyer à $name';
  }

  @override
  String get sendWhatSubtitle => 'Qu\'envoies-tu ?';

  @override
  String get sendWhatGift => 'Une prédiction ou un placement';

  @override
  String get sendDollarsTitle => 'Envoyer des dollars';

  @override
  String sendCoinTitle(String coin) {
    return 'Envoyer $coin';
  }

  @override
  String get sendContacts => 'Contacts';

  @override
  String get sendToAFriend => 'Envoyer à un ami';

  @override
  String get sendToAFriendSub =>
      'Récupération avec Kute, aucun portefeuille requis';

  @override
  String get sendDollarsToAFriend => 'Envoyer des dollars à un ami';

  @override
  String get sendSomeoneElse => 'Quelqu\'un d\'autre';

  @override
  String get sendAllowContactsInSettings =>
      'Autorisez les contacts dans les Paramètres';

  @override
  String get sendAllowContactsInSettingsSub =>
      'Kute n\'affiche que les contacts que vous autorisez';

  @override
  String get sendNoContactsMatch => 'Aucun contact correspondant';

  @override
  String get sendContactsSearchHint => 'Rechercher des contacts';

  @override
  String get sendContactsSeeYours => 'Voir vos contacts';

  @override
  String get sendContactsSeeYoursSub =>
      'Envoyez à des amis depuis votre répertoire';

  @override
  String sendLinkToPhone(String phone) {
    return 'Envoyer un lien au $phone';
  }

  @override
  String get sendBadgeKute => 'Sur Kute';

  @override
  String get sendBadgeLightning => 'Adresse Lightning';

  @override
  String get usdReceiveFromYourBitcoin => 'Depuis ton Bitcoin';

  @override
  String get receiveFromYourDollars => 'Depuis vos Dollars';

  @override
  String usdDollarsBalanceLine(String amount) {
    return '$amount en Dollars';
  }

  @override
  String get receiveBitcoinAndLightning => 'Bitcoin et Lightning';

  @override
  String get sendRailBitcoinOnchain => 'Bitcoin · on-chain';

  @override
  String get sendRailLightning => 'Lightning';

  @override
  String get sendRailSpark => 'Spark';

  @override
  String usdSendNotNetworkAddress(String network) {
    return 'Pas une adresse $network';
  }

  @override
  String usdSendResolvedRail(String network, String asset) {
    return '$network · $asset';
  }

  @override
  String get sendPickMarket => 'Envoyer une prédiction ou un investissement';

  @override
  String get sendPickMarketSub => 'Cherchez un marché, puis choisissez le côté';

  @override
  String get sendPickMarketSearchHint =>
      'Rechercher dans Prédictions et Investir';

  @override
  String get sendPickMarketNoResults => 'Aucun résultat';

  @override
  String get sendPickSideSub => 'Choisissez le côté qu\'ils reçoivent';

  @override
  String get shareSendAgainWhatsApp => 'Renvoyer via WhatsApp';

  @override
  String get shareSendAgainSms => 'Renvoyer par SMS';

  @override
  String get sendToLabel => 'Envoyer à';

  @override
  String get predictionsChance => 'de chances';

  @override
  String get actionSoon => 'Bientôt';

  @override
  String get sendDollarsCaption => '\$ · stocks · ₿';

  @override
  String get buyDollarsAction => 'Acheter des dollars';

  @override
  String get passkeyPrfUnsupportedTitle =>
      'Ce gestionnaire de mots de passe ne peut pas contenir votre portefeuille Kute';

  @override
  String get passkeyPrfUnsupportedBody =>
      'Il ne prend pas en charge la clé dont Kute a besoin, donc rien n\'a été créé.';

  @override
  String get passkeyPrfUseApplePasswords =>
      'Utiliser l\'app Mots de passe d\'Apple';

  @override
  String get passkeyPrfUseGooglePasswordManager =>
      'Utiliser le Gestionnaire de mots de passe de Google';

  @override
  String get passkeyPrfPickApplePasswords =>
      'Choisissez Mots de passe lorsqu\'on vous le demande';

  @override
  String get passkeyPrfPickGooglePasswordManager =>
      'Choisissez le Gestionnaire de mots de passe de Google lorsqu\'on vous le demande';

  @override
  String get passkeyPrfUsePhraseInstead =>
      'Utiliser plutôt une phrase de récupération';

  @override
  String get passkeyPrfTryAgain => 'Réessayer';

  @override
  String get passkeyPrfSignInTitle =>
      'Ce gestionnaire de mots de passe n\'a pas renvoyé votre clé Kute';

  @override
  String get passkeyPrfSignInBody =>
      'Rien n\'a été modifié. Réessayez et choisissez le gestionnaire de mots de passe qui contient votre clé d\'accès Kute.';

  @override
  String get passkeyPrfRestoreBody =>
      'Il ne prend pas en charge la clé dont Kute a besoin pour ouvrir votre portefeuille. Restaurez plutôt avec votre phrase de récupération.';

  @override
  String get passkeyPrfRestoreWithPhrase =>
      'Restaurer avec votre phrase de récupération';

  @override
  String get passkeyChoiceWorksWithApple =>
      'Fonctionne avec l\'app Mots de passe d\'Apple';

  @override
  String get passkeyChoiceWorksWithGoogle =>
      'Fonctionne avec le Gestionnaire de mots de passe de Google';

  @override
  String get sendRecipientSendingTo => 'Envoi à';

  @override
  String get sendRecipientChange => 'Modifier';

  @override
  String get sendOtherContacts => 'Autres contacts';

  @override
  String get chartSheetTitle => 'Graphique';

  @override
  String get chartIndEmaNote => 'Tendance courte, qui se retourne vite';

  @override
  String get chartIndBb => 'Bandes de Bollinger';

  @override
  String get chartIndBbNote => 'L’amplitude habituelle du prix';

  @override
  String get chartIndRsiNote => 'Si l’achat ou la vente est excessif';

  @override
  String get chartIndMacdNote =>
      'Le momentum se retourne à la hausse ou à la baisse';

  @override
  String get chartIndVwapNote => 'Prix moyen payé, pondéré par le volume';

  @override
  String get chartIndVolumeNote => 'Le volume échangé à chaque période';

  @override
  String get chartReset => 'Réinitialiser';

  @override
  String chartPaneLimit(String name) {
    return '$name désactivé : deux tiennent sous le graphique';
  }

  @override
  String get chartToolCursor => 'Curseur';

  @override
  String get chartToolHorizontalLine => 'Ligne horizontale';

  @override
  String get chartToolPriceLine => 'Ligne de prix';

  @override
  String get chartPriceLines => 'Lignes de prix';

  @override
  String get chartPriceLineNew => 'Nouvelle ligne';

  @override
  String get chartPriceLineNewNote => 'Vérifiée seulement si Kute est ouvert';

  @override
  String get chartPriceLineAbove => 'Au-dessus du prix';

  @override
  String get chartPriceLineBelow => 'En dessous du prix';

  @override
  String chartPriceLineReachedOn(String when) {
    return 'Atteinte le $when';
  }

  @override
  String chartPriceLineReachedToast(String coin, String price) {
    return '$coin a atteint $price';
  }

  @override
  String chartPriceLineLimit(int count) {
    return 'Vous avez $count lignes de prix. Retirez-en une pour en ajouter une autre.';
  }

  @override
  String get chartPriceLineAtPrice =>
      'C\'est le prix actuel. Choisissez un niveau au-dessus ou en dessous.';

  @override
  String get chartPriceLineTooFar =>
      'C\'est trop loin du prix. Choisissez un niveau plus proche.';

  @override
  String get chartPriceLineRemoveTitle => 'Retirer cette ligne de prix ?';

  @override
  String chartPriceLineRemoveBody(String coin, String price) {
    return '$coin à $price';
  }

  @override
  String get chartPriceLineRemoveCta => 'Retirer';

  @override
  String get chartMoreTools => 'Plus';

  @override
  String get chartColor => 'Couleur';

  @override
  String get chartBlueColor => 'Bleu';

  @override
  String get chartLineSolid => 'Ligne continue';

  @override
  String get chartLineDashed => 'Ligne pointillée';

  @override
  String get chartExtendLine => 'Prolonger vers la droite';

  @override
  String get chartLock => 'Verrouiller';

  @override
  String get chartUnlock => 'Déverrouiller';

  @override
  String get chartDuplicate => 'Dupliquer';

  @override
  String chartHintTapFirstPoint(String tool) {
    return 'Touchez le premier point : $tool';
  }

  @override
  String get chartHintTapSecondPoint => 'Touchez maintenant le deuxième point.';

  @override
  String chartHintToolKept(String tool) {
    return '$tool reste actif. Touchez-le pour arrêter.';
  }

  @override
  String get chartHintLocked =>
      'Verrouillé. Déverrouillez-le pour le déplacer.';

  @override
  String get chartHintPickToolKeep =>
      'Choisissez un outil. Touchez-le deux fois pour le garder actif.';

  @override
  String hlAboutTradedOn(String venue, String kind) {
    return 'Négocié sur $venue · $kind';
  }

  @override
  String hlAboutMarketLabel(String name, String ticker) {
    return '$name ($ticker)';
  }

  @override
  String hlAboutFallbackBuilder(String market, String kind, String venue) {
    return '$market · $kind négocié sur $venue via Hyperliquid.';
  }

  @override
  String hlAboutFallbackMain(String market, String kind) {
    return '$market · $kind négocié sur Hyperliquid.';
  }

  @override
  String get hlAboutKindCryptoPerp =>
      'un contrat perpétuel sur un jeton crypto';

  @override
  String get hlAboutKindStockPerp => 'un contrat perpétuel lié à une action';

  @override
  String get hlAboutKindCommodityPerp =>
      'un contrat perpétuel lié à une matière première';

  @override
  String get hlAboutKindIndexPerp => 'un contrat perpétuel lié à un indice';

  @override
  String get hlAboutKindFxPerp =>
      'un contrat perpétuel sur une paire de devises';

  @override
  String get hlAboutKindPreIpoPerp =>
      'un contrat perpétuel sur une entreprise privée avant son introduction en bourse';

  @override
  String get hlAboutKindRatesPerp =>
      'un contrat perpétuel sur les taux d\'intérêt';

  @override
  String get hlAboutKindPerp => 'un contrat perpétuel';

  @override
  String get hlAboutKindSpot => 'un jeton spot';

  @override
  String get hlAboutKindStockSpot => 'un jeton spot qui suit une action';

  @override
  String get hlAboutKindCommoditySpot =>
      'un jeton spot qui suit une matière première';

  @override
  String get hlAboutKindIndexSpot => 'un jeton spot qui suit un indice';

  @override
  String get receiptAskWhatHappened => 'Que s\'est-il passé ici ?';

  @override
  String receiptCardOnSide(String side) {
    return 'Je suis pour $side';
  }

  @override
  String get receiptCardEntryChance => 'Probabilité à mon entrée';

  @override
  String get receiptCardCashedOut => 'Encaissé';

  @override
  String receiptCardSoldFor(String amount) {
    return 'Vendu pour $amount';
  }

  @override
  String get receiptCardNotThisTime => 'Pas cette fois';

  @override
  String get receiptCardPaidOut => 'Versé';

  @override
  String get receiptCardMoved => 'Déplacé';

  @override
  String get receiptEdgeNoBank =>
      'Aucune banque n\'a été blessée lors de ce paiement.';

  @override
  String get receiptEdgeSentNext => 'Envoyé. Suivant.';

  @override
  String get receiptEdgeLanded => 'Arrivé. Aucun formulaire rempli.';

  @override
  String get receiptEdgeIncoming =>
      'En route. La patience est une fonctionnalité.';

  @override
  String get receiptEdgeMoved => 'Même argent. Meilleure place.';

  @override
  String get receiptEdgeStacked => 'Un peu plus dans la pile.';

  @override
  String get receiptEdgeTookSome => 'J\'ai retiré un peu de la table.';

  @override
  String get receiptEdgeLockedIn => 'C\'est décidé. Maintenant, on attend.';

  @override
  String get receiptEdgeOnRecord => 'Ma prédiction. C\'est officiel.';

  @override
  String get receiptEdgeTookWin => 'Gain pris, au revoir.';

  @override
  String get receiptEdgeCutIt => 'Coupé. On passe à autre chose.';

  @override
  String get receiptEdgeInAndOut => 'Entré, sorti.';

  @override
  String get receiptEdgeWrongToday => 'Raté aujourd\'hui. Retour demain.';

  @override
  String get receiptEdgeLesson => 'Leçon payée en entier.';

  @override
  String get receiptEdgeCollected => 'Prédit. Encaissé.';

  @override
  String get receiptEdgeOpened => 'Dedans. Au marché de jouer.';

  @override
  String get receiptResult => 'Résultat';

  @override
  String get categoryFilterPrompt => 'Filtrer';

  @override
  String activityPaidFrom(String source) {
    return 'Payé depuis $source';
  }

  @override
  String activityPaidFromBoth(String first, String second) {
    return 'Payé depuis $first et $second';
  }

  @override
  String predictNextWindow(String time) {
    return 'Suivant · $time';
  }

  @override
  String predictRoundWindow(String asset, String start, String end) {
    return '$asset Hausse ou Baisse · $start–$end';
  }

  @override
  String predictUpOrDownCompact(String asset, int minutes) {
    return '$asset hausse ou baisse · $minutes min';
  }

  @override
  String get sendFrequent => 'Fréquents';

  @override
  String get sendAllContacts => 'Tous les contacts';

  @override
  String get shareCardReadyTitle => 'Votre carte est prête';

  @override
  String shareCardToday(String change) {
    return '$change aujourd\'hui';
  }

  @override
  String shareCardForNamed(String name) {
    return 'Pour $name';
  }

  @override
  String get shareCardForYou => 'Pour toi';

  @override
  String shareCardPickForNamed(String name) {
    return '$name, un tuyau pour toi';
  }

  @override
  String get shareCardPickForYou => 'Un tuyau pour toi';

  @override
  String get shareCardInvestmentForYou => 'Un investissement pour toi';

  @override
  String shareCardInvestmentForNamed(String name) {
    return '$name, un investissement pour toi';
  }

  @override
  String shareCardPositionInvest(String side, String asset) {
    return '$side $asset';
  }

  @override
  String shareCardOutcomeToWin(String outcome) {
    return 'Victoire de $outcome';
  }

  @override
  String shareCardInBitcoin(String amount) {
    return 'en bitcoin · $amount';
  }

  @override
  String get shareCardClaimOnKute => 'Récupère-le sur Kute';

  @override
  String get shareEdgeStockEarly => 'Certains achètent avant les gros titres.';

  @override
  String shareEdgeStockWelcome(String change) {
    return '$change de hausse. De rien.';
  }

  @override
  String shareEdgeStockToldYou(String name) {
    return '$name. Je te l\'avais dit.';
  }

  @override
  String get shareEdgeStockDiscount => 'Une promo, pas une catastrophe.';

  @override
  String get shareEdgeStockPanic => 'J\'achète pendant que tu paniques.';

  @override
  String shareEdgePredictionEarly(String chance) {
    return '$chance disent que je suis en avance, pas dans l\'erreur.';
  }

  @override
  String shareEdgePredictionCrowd(String chance) {
    return '$chance de la foule se trompe.';
  }

  @override
  String get shareEdgePredictionDare => 'Prends l’autre camp. Chiche.';

  @override
  String get shareEdgePredictionPolitics =>
      'Les sondages sont des opinions. Ici, c\'est de l\'argent.';

  @override
  String shareEdgePredictionSports(String outcome) {
    return '$outcome ou rien.';
  }

  @override
  String get shareEdgeMoneyWisely => 'Dépense-le intelligemment. Ou pas.';

  @override
  String get shareEdgeMoneyFlex => 'Prends ça comme un flex.';

  @override
  String get shareEdgeMoneyBitcoin => 'Du bitcoin gratuit. C\'est rare.';

  @override
  String get shareEdgeBragPattern => 'Pas de la chance. Du flair.';

  @override
  String shareEdgeBragScrolling(String amount) {
    return '$amount pendant que tu scrollais.';
  }

  @override
  String get shareEdgeBragStillTrading => 'Dans le rouge, toujours en piste.';

  @override
  String shareEdgeBragCharacter(String amount) {
    return 'Je me forge le caractère, $amount à la fois.';
  }

  @override
  String get shareEdgePatience => 'La patience est une position.';

  @override
  String shareCardChanceOf(String outcome) {
    return 'Probabilité pour $outcome';
  }

  @override
  String shareCardAmountOn(String amount, String outcome) {
    return '$amount sur $outcome';
  }

  @override
  String get bragMyPosition => 'Ma position';

  @override
  String get shareCardOutcomeYes => 'Oui';

  @override
  String get shareCardOutcomeNo => 'Non';

  @override
  String shareCardHeadlineUp(String name, String price, String change) {
    return '$name est à $price, en hausse de $change aujourd\'hui';
  }

  @override
  String shareCardHeadlineDown(String name, String price, String change) {
    return '$name est à $price, en baisse de $change aujourd\'hui';
  }

  @override
  String shareCardHeadlineIs(String name, String price) {
    return '$name est à $price';
  }

  @override
  String shareCardHeadlinePreIpo(String name, String price) {
    return '$name s\'échange à un prix implicite de $price';
  }

  @override
  String shareCardHeadlineBarrel(String name, String price) {
    return '$name à $price le baril';
  }

  @override
  String shareCardHeadlineOunce(String name, String price) {
    return '$name à $price l\'once';
  }

  @override
  String shareCardHeadlineAt(String name, String price) {
    return '$name à $price';
  }

  @override
  String shareCardHeadlinePoliticsNamed(String outcome, String chance) {
    return '$outcome : $chance de chances selon les marchés';
  }

  @override
  String shareCardHeadlinePoliticsBinary(String chance) {
    return '$chance de chances selon les marchés';
  }

  @override
  String shareCardHeadlineSportsVs(
      String outcome, String chance, String opponent) {
    return 'Favori : $outcome ($chance) face à $opponent';
  }

  @override
  String shareCardHeadlineSportsFav(String outcome, String chance) {
    return 'Favori : $outcome ($chance)';
  }

  @override
  String shareCardHeadlineSportsToWin(String outcome, String chance) {
    return '$outcome : $chance de chances de gagner';
  }

  @override
  String shareCardHeadlineCryptoBinary(String chance) {
    return '$chance de chances que ça arrive';
  }

  @override
  String shareCardHeadlineCryptoNamed(String chance, String outcome) {
    return '$chance de chances pour $outcome';
  }

  @override
  String shareCardHeadlineEconomyBinary(String chance) {
    return '$chance de chances que ça arrive';
  }

  @override
  String shareCardHeadlineEconomyNamed(String chance, String outcome) {
    return '$outcome : $chance de chances';
  }

  @override
  String shareCardHeadlineSayYes(String chance) {
    return '$chance disent oui';
  }

  @override
  String shareCardHeadlineSayNo(String chance) {
    return '$chance disent non';
  }

  @override
  String shareCardHeadlineFallback(String outcome, String chance) {
    return '$outcome : $chance de chances';
  }

  @override
  String claimCardFromFriendNamed(String name) {
    return '$name, un ami vous a envoyé';
  }

  @override
  String get claimCardFromFriend => 'Un ami vous a envoyé';

  @override
  String claimCardPickNamed(String name) {
    return '$name, un ami vous envoie un tuyau';
  }

  @override
  String get claimCardPick => 'Un ami vous envoie un tuyau';

  @override
  String get claimCardTapClaim => 'C\'est à vous. Appuyez sur Récupérer.';

  @override
  String get bragWonCaps => 'Je l\'avais dit';

  @override
  String bragWonFrom(String entry) {
    return 'Gagné, entrée à $entry';
  }

  @override
  String bragWonPaidPayout(String paid, String payout) {
    return 'Payé $paid · Reçu $payout';
  }

  @override
  String get bragWonAction => 'Frimez avec ce gain';

  @override
  String get bragEdgeWonReceipts => 'Tranché. Preuves à l’appui.';

  @override
  String bragEdgeWonAgedWell(String entry) {
    return 'Entré à $entry. Ça a bien vieilli.';
  }

  @override
  String bragEdgeWonRight(String amount) {
    return '$amount pour avoir eu raison.';
  }

  @override
  String get challengeToggle => 'Lancer un défi';

  @override
  String get challengeToggleSub => 'Défiez-le de prendre l’autre camp';

  @override
  String get challengeCaps => 'Je te défie';

  @override
  String challengeCapsNamed(String name) {
    return '$name, je te défie';
  }

  @override
  String get challengeCapsRecipient => 'Un ami te défie';

  @override
  String challengeCapsRecipientNamed(String name) {
    return '$name, un ami te défie';
  }

  @override
  String get challengeMySide => 'Mon camp';

  @override
  String get challengeFriendSide => 'Camp de ton ami';

  @override
  String get challengeYourSide => 'Ton camp ?';

  @override
  String challengeStake(String amount) {
    return '$amount pour jouer, c’est moi qui offre';
  }

  @override
  String challengeEdgeWrong(String side) {
    return 'Je suis sur $side. J’ai tort ? Prends l’autre camp.';
  }

  @override
  String challengeEdgeFight(String side) {
    return 'Je dis $side. Tu oses ?';
  }

  @override
  String challengeEdgeProve(String side) {
    return '$side. Prouve-moi que j’ai tort.';
  }

  @override
  String challengeEdgeMove(String side) {
    return 'J’ai choisi $side. À toi.';
  }

  @override
  String get shareEdgeMoneyNoStrings => 'Sans conditions. J\'ai vérifié.';

  @override
  String get shareEdgeMoneyMakeItText => 'L\'argent, version texto.';

  @override
  String get shareEdgeMoneyLowBar => 'Plus vite qu\'une banque. Pas dur.';

  @override
  String get shareEdgeMoneyNoForms => 'Pas de formulaire. Pas de blabla.';

  @override
  String get shareEdgeMoneyActNatural => 'Surprise. Reste naturel.';

  @override
  String get shareEdgeMoneyInAdvance => 'De rien, d\'avance.';

  @override
  String shareEdgeMoneyNoQuestions(String amount) {
    return '$amount, sans poser de questions.';
  }

  @override
  String get shareEdgeMoneyNotALoan => 'Un cadeau. Pas un prêt. En principe.';

  @override
  String get shareEdgeMoneyAllAtOnce => 'Ne dépense pas tout d\'un coup.';

  @override
  String get shareEdgeMoneyGetUsed => 'Ne t\'y habitue pas.';

  @override
  String get shareEdgeMoneyLittleEgo => 'Envoyé avec amour. Et un peu d\'ego.';

  @override
  String get shareEdgeMoneyNoBank => 'Aucune banque n\'a été consultée.';

  @override
  String get shareEdgeMoneyHandlePatience => 'Bitcoin. À manier avec patience.';

  @override
  String get shareEdgeMoneyStackResponsibly => 'Empile avec modération.';

  @override
  String get shareEdgeMoneyNoLecture => 'Du bitcoin. Sans leçon de morale.';

  @override
  String get shareEdgeMoneyTinySats => 'Petits sats. Grande responsabilité.';

  @override
  String get shareEdgeMoneySameDollars => 'Dollars numériques. Mêmes dollars.';

  @override
  String get shareEdgeMoneyNoEnvelope => 'Du cash, sans l\'enveloppe.';

  @override
  String get shareEdgeMoneyNoExchange => 'Dollars. Sans le taux d\'aéroport.';

  @override
  String get shareEdgePickScreenshot => 'Mon choix. Fais une capture.';

  @override
  String get shareEdgePickSaidFirst => 'Rubrique : je l\'ai dit en premier.';

  @override
  String shareEdgePickFinalAnswer(String side) {
    return '$side. C\'est mon dernier mot.';
  }

  @override
  String get shareEdgePickStrongOpinion => 'Pas un conseil. Un avis tranché.';

  @override
  String get shareEdgePickDidReading => 'J\'ai fait mes devoirs. En gros.';

  @override
  String get shareEdgePickToldYouSo => 'Gardé pour le « je te l\'avais dit ».';

  @override
  String get shareEdgePickConviction => 'La conviction me va bien.';

  @override
  String get shareEdgePickNotFree => 'Avis gratuits. Sauf celui-ci.';

  @override
  String shareEdgePickAmountSays(String amount, String side) {
    return '$amount disent $side.';
  }

  @override
  String get shareEdgePickLowDrama => 'Zéro drame. Pleine conviction.';

  @override
  String get shareEdgePickInsufferable =>
      'Si ça passe, je serai insupportable.';

  @override
  String get shareEdgePickRevolutionary => 'Avec le favori. Révolutionnaire.';

  @override
  String shareEdgePickSmartCrowd(String chance) {
    return '$chance d\'accord. Foule avisée.';
  }

  @override
  String get shareEdgePickSafePick => 'Choix prudent. Ça reste un choix.';

  @override
  String get shareEdgePickWithOdds => 'J\'ai suivi les cotes. Quelle audace.';

  @override
  String get shareEdgePickOnPurpose => 'Outsider. Et c\'est voulu.';

  @override
  String shareEdgePickOnlySee(String chance) {
    return 'Seuls $chance y croient. Ça me va.';
  }

  @override
  String get shareEdgePickLongShot => 'Grosse cote. Petite explication.';

  @override
  String get shareEdgePickContrarian => 'À contre-courant. Pas perdu.';

  @override
  String get shareEdgeTopicDebates => 'Le débat fait du bruit. Pas les cotes.';

  @override
  String get shareEdgeTopicCoach => 'Tout le monde est sélectionneur.';

  @override
  String get shareEdgeTopicVolatility => 'Volatilité incluse. Sans supplément.';

  @override
  String get shareEdgeTopicMinutes => 'Lis le compte rendu. En entier.';

  @override
  String get shareEdgeMarketPickOrWatch =>
      'Choisis ton camp. Ou regarde juste.';

  @override
  String get shareEdgeMarketHasOdds => 'Avis gratuits. Celui-ci a des cotes.';

  @override
  String get shareEdgeMarketUntilResolves =>
      'Tous experts, jusqu\'à la résolution.';

  @override
  String get shareEdgeMarketGroupChat => 'Le groupe, voici les cotes.';

  @override
  String get shareEdgeMarketHotTakes => 'Avis tranchés ? Cotes jointes.';

  @override
  String get shareEdgeMarketJustMarket => 'Pas un conseil. Juste le marché.';

  @override
  String get shareEdgeMarketOddsMove => 'Les cotes bougent. La question, non.';

  @override
  String get shareEdgeMarketYourCall => 'À toi de voir. Sans pression.';

  @override
  String get shareEdgeMarketDiscuss => 'À débattre. Calmement.';

  @override
  String get shareEdgeMarketWhereLand => 'Et toi, tu penches où ?';

  @override
  String shareEdgeMarketSayDiscuss(String chance, String side) {
    return '$chance disent $side. À débattre.';
  }

  @override
  String get shareEdgeMarketHarder => 'Oui ou non. Pas si simple.';

  @override
  String get shareEdgeMarketTwoAnswers => 'Une question. Deux réponses.';

  @override
  String shareEdgeMarketNotGuarantee(String chance) {
    return '$chance n\'est pas une garantie.';
  }

  @override
  String get shareEdgeMarketFeelings => 'Question simple. Émotions complexes.';

  @override
  String get shareEdgeMarketLikely => 'Probable, pas certain.';

  @override
  String shareEdgeMarketLeads(String leader) {
    return '$leader mène. Rien n\'est joué.';
  }

  @override
  String shareEdgeMarketCoronation(String chance) {
    return '$chance, ce n\'est pas un sacre.';
  }

  @override
  String shareEdgeMarketHistoryWait(String leader) {
    return 'Courbe : $leader. Histoire : patience.';
  }

  @override
  String get shareEdgeMarketAskTomorrow => 'Favori du jour. Redemande demain.';

  @override
  String get shareEdgeMarketCrowdedField =>
      'Beaucoup de candidats. Une réponse.';

  @override
  String shareEdgeMarketStayTuned(String leader, String chance) {
    return '$leader à $chance. À suivre.';
  }

  @override
  String get shareEdgeMarketLeadingNotWinning => 'Mener n\'est pas gagner.';

  @override
  String get shareEdgeMarketNotSureThing => 'Favori, pas gagnant d\'avance.';

  @override
  String get shareEdgeMarketUpsets => 'Surprises possibles. Favoris aussi.';

  @override
  String get shareEdgeMarketGameDecides =>
      'Le match décide. Pas les commentaires.';

  @override
  String get shareEdgeMarketOddsDontPlay => 'Les cotes ne jouent pas le match.';

  @override
  String get shareEdgeMarketScoreboard => 'On parle. Le score tranchera.';

  @override
  String challengeEdgeComeAtMe(String side) {
    return '$side. Viens me chercher.';
  }

  @override
  String challengeEdgeOnNotice(String side) {
    return 'Je suis sur $side. T\'es prévenu.';
  }

  @override
  String challengeEdgeTalkCheap(String side) {
    return '$side. Assez parlé. Choisis ton camp.';
  }

  @override
  String challengeEdgeScared(String side) {
    return '$side. Peur ? Je comprends.';
  }

  @override
  String challengeEdgeKnowBetter(String side) {
    return '$side. Sauf si tu en sais plus.';
  }

  @override
  String challengeEdgeTurnWrong(String side) {
    return 'Moi, $side. À toi d\'avoir tort.';
  }

  @override
  String challengeEdgeNotSorry(String side) {
    return '$side, et je ne m\'excuse pas.';
  }

  @override
  String challengeEdgeAllYours(String side) {
    return 'J\'ai pris $side. L\'autre est à toi.';
  }

  @override
  String challengeEdgeConvince(String side) {
    return '$side. Convaincs-moi du contraire.';
  }

  @override
  String challengeEdgeSeeYou(String side) {
    return '$side. Rendez-vous à la résolution.';
  }

  @override
  String challengeEdgeReceipts(String side) {
    return 'Moi, $side. Apporte des preuves.';
  }

  @override
  String get shareEdgeStockJustChart => 'Pas un conseil. Juste un graphique.';

  @override
  String get shareEdgeStockFeelings =>
      'Les courbes n\'ont pas d\'états d\'âme.';

  @override
  String shareEdgeStockHeardOfIt(String name) {
    return '$name. Ça te dit quelque chose ?';
  }

  @override
  String get shareEdgeStockActNormal => 'Journée verte. L\'air de rien.';

  @override
  String shareEdgeStockJustChange(String change) {
    return 'Du calme. Ce n\'est que $change.';
  }

  @override
  String get shareEdgeStockIKnew => 'Je ne dis rien. Mais je savais.';

  @override
  String get shareEdgeStockTomorrow => 'En hausse. Demain, pas mon souci.';

  @override
  String shareEdgeStockGreenLooks(String name) {
    return 'Le vert va bien à $name.';
  }

  @override
  String get shareEdgeStockEgoSteady => 'Courbe en hausse. Ego stable.';

  @override
  String get shareEdgeStockDontClap => 'N\'applaudis pas. Regarde.';

  @override
  String get shareEdgeStockDoubleDigits => 'À deux chiffres. Je valide.';

  @override
  String shareEdgeStockCheckShorts(String change) {
    return '+$change. Une pensée pour les shorts.';
  }

  @override
  String get shareEdgeStockCalmAsEver => 'Journée rouge. Calme olympien.';

  @override
  String shareEdgeStockZoomOut(String change) {
    return 'Baisse de $change. Prends du recul.';
  }

  @override
  String get shareEdgeStockPanicOptional =>
      'Ça baisse. La panique est en option.';

  @override
  String shareEdgeStockCharacterArc(String change) {
    return 'Baisse de $change. Arc de rédemption.';
  }

  @override
  String get shareEdgeStockPlotTwist => 'Un creux, pas un plot twist.';

  @override
  String get shareEdgeStockStillHere => 'En baisse aujourd\'hui. Toujours là.';

  @override
  String get shareEdgeStockAsIntended => 'Volatilité : fonctionne comme prévu.';

  @override
  String get shareEdgeStockBadDay => 'Chaque courbe a ses mauvais jours.';

  @override
  String shareEdgeStockDeepBreaths(String change) {
    return 'Baisse de $change. On respire.';
  }

  @override
  String get shareEdgeStockRiveting => 'Rien ne s\'est passé. Palpitant.';

  @override
  String get shareEdgeStockBoringUnderrated =>
      'Journée plate. L\'ennui, sous-coté.';

  @override
  String get shareEdgeStockSideways => 'Latéral, c\'est aussi une direction.';

  @override
  String get shareEdgeStockSuspicious => 'Zéro drame aujourd\'hui. Suspect.';

  @override
  String get shareEdgeStockNap => 'La courbe fait la sieste.';

  @override
  String get shareEdgeStockPaintDry => 'Regarder l\'herbe pousser. En pro.';

  @override
  String get shareEdgeStockUnchanged => 'Inchangé. Imperturbable.';

  @override
  String get shareEdgeStockShortUnbothered => 'Short et serein.';

  @override
  String get shareEdgeStockNotEverythingUp => 'Tout ne monte pas.';

  @override
  String get shareEdgeStockGravity => 'La gravité aussi est une stratégie.';

  @override
  String get shareEdgeStockShortHype => 'Short sur la hype. Poliment.';

  @override
  String get shareEdgeStockShortContrarian =>
      'À contre-courant, courbe à l\'appui.';

  @override
  String get shareEdgeStockFlipSide => 'Il faut bien quelqu\'un en face.';

  @override
  String shareEdgeStockAsPlanned(String change) {
    return 'Baisse de $change. Comme prévu.';
  }

  @override
  String get shareEdgeStockICanWait => 'Ça monte. Je peux attendre.';

  @override
  String get shareEdgeBragQuietlyGreen => 'Discrètement dans le vert.';

  @override
  String get shareEdgeBragGreenSuits => 'Le vert me va bien.';

  @override
  String get shareEdgeBragCopyMe => 'J\'expliquerais, mais tu me copierais.';

  @override
  String get shareEdgeBragHumbleWorking => 'Humble ? J\'y travaille.';

  @override
  String get shareEdgeBragNotVibes => 'Des résultats, pas des vibes.';

  @override
  String get shareEdgeBragMildlyPleased => 'Pas surpris. Vaguement content.';

  @override
  String get shareEdgeBragNotAPromise => 'Résultats passés. Pas une promesse.';

  @override
  String get shareEdgeBragBeforeItChanges => 'Capture avant que ça change.';

  @override
  String get shareEdgeBragMainCharacter => 'Énergie de personnage principal.';

  @override
  String shareEdgeBragUnbearable(String amount) {
    return '$amount. Me voilà insupportable.';
  }

  @override
  String get shareEdgeBragBeingCalm => 'Ça, c\'est moi en mode calme.';

  @override
  String get shareEdgeBragAllegedly => 'Gros chiffre. Petit ego. Paraît-il.';

  @override
  String get shareEdgeBragStillAWin => 'Petit gain. Mais un gain.';

  @override
  String shareEdgeBragRome(String amount) {
    return '$amount. L\'oiseau fait son nid.';
  }

  @override
  String get shareEdgeBragModest => 'Modeste. Comme moi.';

  @override
  String get shareEdgeBragHumbled => 'Temporairement humble.';

  @override
  String get shareEdgeBragRedPhase => 'Le rouge, c\'est une phase.';

  @override
  String shareEdgeBragLessons(String amount) {
    return '$amount de moins. Leçons incluses.';
  }

  @override
  String get shareEdgeBragNotOut => 'À terre, pas KO.';

  @override
  String get shareEdgeBragGrowth => 'Je poste mes pertes. Maturité.';

  @override
  String get shareEdgeBragHumbleEra => 'C\'est mon ère de l\'humilité.';

  @override
  String get shareEdgeBragOnTheChin => 'Encaissé. Avec élégance.';

  @override
  String get shareEdgeBragNotMyBest => 'Pas mon meilleur. Pas mon dernier.';

  @override
  String get shareEdgeBragDignified => 'Dans le rouge, mais avec dignité.';

  @override
  String get shareEdgeBragTuition => 'Les pertes, c\'est l\'école.';

  @override
  String get shareEdgeBragNetCalm => 'Bilan nul. Calme total.';

  @override
  String get shareEdgeBragBalanced => 'Plat. Parfaitement équilibré.';

  @override
  String get shareEdgeBragDidntPanic => 'Ni gagné. Ni perdu. Ni paniqué.';

  @override
  String get shareEdgeBragUndefeated => 'L\'équilibre reste invaincu.';

  @override
  String get shareEdgeBragWithStyle => 'Latéral, avec style.';

  @override
  String get shareEdgeBragSharedAnyway => 'Rien à voir. Partagé quand même.';

  @override
  String get shareEdgeBragSteadyHands => 'Ligne plate. Mains sûres.';

  @override
  String get shareEdgeBragBlinked => 'Le marché a cillé. Pas moi.';

  @override
  String get shareEdgeBragEvenTemper => 'Stable. Comme mon humeur.';

  @override
  String get shareEdgeBragNoDrama => 'Zéro drame. Zéro variation.';

  @override
  String get bragEdgeWonToldPolitely => 'Je te l\'avais dit. Poliment.';

  @override
  String get bragEdgeWonNormal => 'J\'avais raison. Je reste normal.';

  @override
  String get bragEdgeWonMyFavour => 'Tranché en ma faveur.';

  @override
  String get bragEdgeWonPaysSometimes => 'Avoir raison, ça paie. Parfois.';

  @override
  String get bragEdgeWonAgreed => 'Le marché m\'a donné raison. Enfin.';

  @override
  String get bragEdgeWonMySide => 'Mon camp a assuré.';

  @override
  String get bragEdgeWonThenPayout => 'Patience, puis paiement.';

  @override
  String get bragEdgeWonNoNotes => 'Rien à redire.';

  @override
  String get bragEdgeWonFutureSelf => 'Capture pour mon moi du futur.';

  @override
  String get bragEdgeWonEarlyThenRight => 'En avance, puis dans le vrai.';

  @override
  String get bragEdgeWonCollecting => 'J\'encaisse. Discrètement.';

  @override
  String get bragEdgeWonNotSurprised => 'Je jouerais la surprise. Mais non.';

  @override
  String get receiptEdgeSentNoHold => 'Envoyé. Sans musique d\'attente.';

  @override
  String get receiptEdgeSentBeforeBank => 'Réglé avant que la banque n\'ouvre.';

  @override
  String get receiptEdgeSentDrama => 'Argent envoyé. Drame évité.';

  @override
  String get receiptEdgeSentBusinessDays =>
      'Des secondes, pas des jours ouvrés.';

  @override
  String get receiptEdgeSentThankLater =>
      'Envoyé. Tu me remercieras plus tard.';

  @override
  String get receiptEdgeSentEfficient => 'Généreux et efficace.';

  @override
  String get receiptEdgeSentOneTap => 'Un clic. Zéro formulaire.';

  @override
  String get receiptEdgeSentPaidUp => 'Payé. Affaire classée.';

  @override
  String get receiptEdgeSentAdult => 'Réglé. Comme un adulte.';

  @override
  String receiptEdgeSentGone(String amount) {
    return '$amount, envoyés en un éclair.';
  }

  @override
  String get receiptEdgeSentSaga => 'Un virement, pas une saga.';

  @override
  String get receiptEdgeReceivedCasual => 'J\'ai été payé. Je reste cool.';

  @override
  String get receiptEdgeReceivedNoted => 'Reçu. Noté. Apprécié.';

  @override
  String receiptEdgeReceivedRicher(String amount) {
    return '$amount de plus. Imperturbable.';
  }

  @override
  String get receiptEdgeReceivedThankYou => 'Arrivé avant le merci.';

  @override
  String get receiptEdgeReceivedMoodUp => 'Argent reçu. Moral en hausse.';

  @override
  String get receiptEdgeReceivedGrace => 'Reçu avec grâce.';

  @override
  String get receiptEdgeReceivedAskTwice => 'Pas eu à demander deux fois.';

  @override
  String get receiptEdgeReceivedUnscheduled => 'Jour de paie, imprévu.';

  @override
  String get receiptEdgeReceivedNoMiddle => 'Arrivé. Sans banque au milieu.';

  @override
  String get receiptEdgeReceivedCompliments =>
      'J\'accepte compliments et virements.';

  @override
  String get receiptEdgeIncomingAlmost => 'Presque là. Arrête de guetter.';

  @override
  String get receiptEdgeIncomingLoading => 'Chargement. Reste calme.';

  @override
  String get receiptEdgeIncomingRefreshing =>
      'En route. Actualiser ne sert à rien.';

  @override
  String get receiptEdgeIncomingNotChecking =>
      'C\'est en route. Je ne vérifie pas.';

  @override
  String get receiptEdgeIncomingPending =>
      'En attente. Comme les bonnes choses.';

  @override
  String get receiptEdgeIncomingPatienceMode =>
      'En approche. Mode patience activé.';

  @override
  String get receiptEdgeIncomingSnacks => 'En route. Snacks non inclus.';

  @override
  String get receiptEdgeIncomingMinute =>
      'Les bonnes choses prennent du temps.';

  @override
  String get receiptEdgeIncomingMotion => 'Argent en mouvement.';

  @override
  String get receiptEdgeIncomingWatched => 'Tout vient à qui sait attendre.';

  @override
  String get receiptEdgeMovedFurniture => 'Je change les meubles de place.';

  @override
  String get receiptEdgeMovedDidntLose => 'Déplacé. Pas perdu.';

  @override
  String get receiptEdgeMovedPockets => 'Poche gauche, poche droite.';

  @override
  String get receiptEdgeMovedRelocated => 'Argent, déménagé.';

  @override
  String get receiptEdgeMovedNewRoom => 'Même proprio. Nouvelle pièce.';

  @override
  String get receiptEdgeMovedHousekeeping => 'Le ménage, version argent.';

  @override
  String get receiptEdgeMovedShuffle => 'Un remaniement stratégique.';

  @override
  String get receiptEdgeMovedGrownUp => 'Je bouge mon argent comme un grand.';

  @override
  String get receiptEdgeMovedOrganised => 'Bien rangé. Pour l\'instant.';

  @override
  String get receiptEdgeMovedTidying => 'Juste un peu de rangement.';

  @override
  String get receiptEdgeMovedAllocating => 'Je répartis. Très calmement.';

  @override
  String get receiptEdgeBoughtOverthink => 'Sans me prendre la tête.';

  @override
  String get receiptEdgeBoughtPile => 'Ajouté à la pile.';

  @override
  String get receiptEdgeBoughtAccumulation => 'Accumulation discrète.';

  @override
  String get receiptEdgeBoughtToldNoOne =>
      'Dit à personne. Jusqu\'à maintenant.';

  @override
  String get receiptEdgeBoughtNotTiming => 'J\'achète. Sans jouer les devins.';

  @override
  String receiptEdgeBoughtConviction(String amount) {
    return '$amount de conviction.';
  }

  @override
  String get receiptEdgeBoughtPatience => 'Un : acheter. Deux : patienter.';

  @override
  String get receiptEdgeBoughtNoise => 'J\'achète. J\'ignore le bruit.';

  @override
  String get receiptEdgeBoughtBackToDay => 'Acheté. Je retourne à ma journée.';

  @override
  String get receiptEdgeBoughtShoes => 'Certains achètent des chaussures.';

  @override
  String get receiptEdgeSoldKeptCool => 'Un peu vendu. Calme intact.';

  @override
  String get receiptEdgeSoldNoRegrets => 'Converti. Zéro regret. À ce jour.';

  @override
  String get receiptEdgeSoldDidntCheck => 'Vendu. Je ne regarde plus le prix.';

  @override
  String get receiptEdgeSoldLiquidity => 'Liquidités : acquises.';

  @override
  String get receiptEdgeSoldLeftDrama => 'J\'ai pris l\'argent. Pas le drame.';

  @override
  String get receiptEdgeSoldSleeping => 'Vendu. Je dors bien.';

  @override
  String get receiptEdgeSoldCashPosition => 'Le cash aussi est une position.';

  @override
  String get receiptEdgeSoldDeliberately => 'Passé en cash. Délibérément.';

  @override
  String get receiptEdgeSoldPressed => 'Bouton vendre : pressé. Calmement.';

  @override
  String get receiptEdgeSoldLittleCash =>
      'Un peu de cash, ça ne se refuse pas.';

  @override
  String get receiptEdgePredictedCommitted => 'Engagé. Plus ou moins.';

  @override
  String get receiptEdgePredictedHardPart => 'Le plus dur, c\'est d\'attendre.';

  @override
  String get receiptEdgePredictedSkin => 'Un avis, de ma poche cette fois.';

  @override
  String get receiptEdgePredictedNails => 'C\'est fait. Ongles intacts.';

  @override
  String get receiptEdgePredictedTookSide => 'Camp choisi. Calme gardé.';

  @override
  String get receiptEdgePredictedJustMySide =>
      'Pas un conseil. Juste mon camp.';

  @override
  String get receiptEdgePredictedResolution => 'Rendez-vous à la résolution.';

  @override
  String receiptEdgePredictedThatsThePost(String amount, String side) {
    return '$amount sur $side. C\'est le post.';
  }

  @override
  String get receiptEdgeUpInUpOut => 'Entré. Monté. Sorti.';

  @override
  String get receiptEdgeUpEgo => 'Gain encaissé. Ego laissé de côté.';

  @override
  String get receiptEdgeUpWhileGreen => 'Sorti tant que c\'était vert.';

  @override
  String get receiptEdgeUpWhenToLeave => 'Savoir partir, c\'est un talent.';

  @override
  String receiptEdgeUpDoneHere(String amount) {
    return '$amount. Affaire conclue.';
  }

  @override
  String get receiptEdgeUpBooked => 'Encaissé.';

  @override
  String get receiptEdgeUpNoEncore => 'Sortie en vert. Pas de rappel.';

  @override
  String get receiptEdgeUpGreed => 'L\'avidité n\'est pas une stratégie.';

  @override
  String get receiptEdgeUpDiscipline => 'Sorti gagnant. Discipline rare.';

  @override
  String get receiptEdgeUpWinIsWin => 'Un gain reste un gain.';

  @override
  String get receiptEdgeDownDignity => 'Perte coupée. Dignité gardée.';

  @override
  String get receiptEdgeDownExits => 'Sortir aussi, c\'est un talent.';

  @override
  String get receiptEdgeDownQuick => 'Dans l\'erreur, puis vite dehors.';

  @override
  String get receiptEdgeDownLessonKept => 'Sorti tôt. Leçon retenue.';

  @override
  String get receiptEdgeDownStubborn => 'Mieux vaut sortir que s\'entêter.';

  @override
  String get receiptEdgeDownTookL => 'Perte encaissée. Reçu gardé.';

  @override
  String get receiptEdgeDownNotMyDay => 'Clôturé. Pas mon jour.';

  @override
  String get receiptEdgeDownZeroTears => 'Sortie en rouge. Zéro larme.';

  @override
  String get receiptEdgeDownHalfSkill => 'L\'admettre, c\'est déjà la moitié.';

  @override
  String receiptEdgeDownTuition(String amount) {
    return '$amount. Frais de scolarité payés.';
  }

  @override
  String get receiptEdgeFlatRoundTrip => 'Aller-retour. Sans souvenirs.';

  @override
  String get receiptEdgeFlatWiser => 'Retour au départ. Plus sage.';

  @override
  String get receiptEdgeFlatZeroStress => 'Somme nulle. Zéro stress.';

  @override
  String get receiptEdgeFlatNoHarm => 'Pas de casse. Pas de faute.';

  @override
  String get receiptEdgeFlatShrugged => 'Le marché a fait bof. Moi aussi.';

  @override
  String get receiptEdgeFlatStory => 'Résultat net : une anecdote.';

  @override
  String get receiptEdgeLostNextQuestion => 'Question suivante.';

  @override
  String get receiptEdgeLostRudely => 'Le marché a dit non. Sèchement.';

  @override
  String get receiptEdgeLostHumour => 'Une de perdue. Humour intact.';

  @override
  String get receiptEdgeLostCompany => 'Dans l\'erreur, mais bien accompagné.';

  @override
  String get receiptEdgeLostOnMe => 'Celle-là, je l\'assume.';

  @override
  String get receiptEdgeLostConfidence =>
      'Poches plus légères. Même assurance.';

  @override
  String get receiptEdgeLostWrongly => 'Prédit. À tort.';

  @override
  String get receiptEdgeLostGraceful => 'Perdre avec classe, c\'est un flex.';

  @override
  String get receiptEdgeLostOddsWereOdds => 'Les cotes restent les cotes.';

  @override
  String get receiptEdgeLostAlreadyMoved => 'Page tournée. Déjà.';

  @override
  String get receiptEdgeLostUpLesson => 'Moins une prédiction. Plus une leçon.';

  @override
  String get receiptEdgePaidResolved => 'Tranché. Encaissé.';

  @override
  String get receiptEdgePaidNormal => 'Gain arrivé. Je reste normal.';

  @override
  String receiptEdgePaidInFull(String amount) {
    return '$amount, payés rubis sur l\'ongle.';
  }

  @override
  String get receiptEdgePaidCourtesy => 'Jour de paie, offert par mon flair.';

  @override
  String get receiptEdgeOpenedPulse => 'Position ouverte. Pouls normal.';

  @override
  String get receiptEdgeOpenedCalmly => 'Entré calmement. Sortirai calmement.';

  @override
  String receiptEdgeOpenedInAt(String price) {
    return 'Entré à $price. C\'est noté.';
  }

  @override
  String get receiptEdgeOpenedNotRefreshing =>
      'Dedans. Sans actualiser en boucle.';

  @override
  String get receiptEdgeOpenedSized => 'Conviction, dosée avec sagesse.';

  @override
  String get receiptEdgeOpenedJustMine => 'Pas un conseil. Juste mon trade.';

  @override
  String get receiptEdgeOpenedUnderstanding =>
      'La courbe et moi, on se comprend.';

  @override
  String get receiptEdgeOpenedMyProblem => 'Mon entrée. Mon problème.';

  @override
  String get receiptEdgeOpenedEither => 'Prêt dans les deux sens.';

  @override
  String shareMessageChallengeNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, mon choix : $outcome sur $title. Prends l’autre camp ou rejoins-moi. $amount offerts : $url';
  }

  @override
  String shareMessageChallengeUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Mon choix : $outcome sur $title. Prends l’autre camp ou rejoins-moi. $amount offerts : $url';
  }

  @override
  String get claimChallengeOtherSide => 'Prendre l’autre camp';

  @override
  String get claimChallengeSameSide => 'Même camp que votre ami';

  @override
  String claimChallengeFriendOn(String outcome) {
    return 'Votre ami est sur $outcome';
  }

  @override
  String get activityLatest => 'Récents';

  @override
  String get activityEarlier => 'Précédents';

  @override
  String polyRowLeads(String leader, String chance) {
    return '$leader en tête · $chance';
  }

  @override
  String get predictAboveTarget => 'au-dessus de l\'objectif';

  @override
  String get predictBelowTarget => 'en dessous de l\'objectif';

  @override
  String get sendAPrediction => 'Envoyer une prédiction';

  @override
  String get sendAnInvestment => 'Envoyer un investissement';

  @override
  String get sendAPredictionSub => 'Ils reçoivent la prédiction choisie';

  @override
  String get sendAnInvestmentSub => 'Ils reçoivent l\'investissement choisi';

  @override
  String get sendPickOutcomeSub => 'Choisissez l\'issue qu\'ils reçoivent';

  @override
  String get sendPickAmountSub => 'Combien reçoivent-ils ?';

  @override
  String get sendToAFriendLabel => 'À un ami';

  @override
  String get sendPickRowSub =>
      'Ou un investissement. Cherchez un marché, choisissez le côté';

  @override
  String get chartSheetChartType => 'Type de graphique';

  @override
  String get chartGroupTrend => 'Tendance';

  @override
  String get chartGroupMomentum => 'Momentum';

  @override
  String get chartGroupVolatility => 'Volatilité';

  @override
  String get chartGroupDisplay => 'Affichage';

  @override
  String get chartLogScaleNote => 'Même variation en %, même hauteur';

  @override
  String get chartYourTrades => 'Vos transactions';

  @override
  String get chartYourTradesNote => 'Vos achats et ventes sur ce marché';

  @override
  String get chartIndSmaNote => 'Tendance longue, qui se retourne lentement';

  @override
  String get chartIndStNote => 'Un stop suiveur qui bascule avec la tendance';

  @override
  String get chartIndSrsiNote =>
      'Allers-retours rapides entre surachat et survente';

  @override
  String get chartIndAtrNote => 'L’amplitude habituelle d’une période';

  @override
  String get chartIndIchimokuNote => 'Tendance et niveaux dans un nuage';

  @override
  String get chartIndPivotNote => 'Les niveaux du jour, d’après la veille';

  @override
  String get chartIndAdxNote => 'La force de la tendance';

  @override
  String get chartIndObvNote => 'Si le volume soutient le mouvement';

  @override
  String get chartIndVp => 'Profil de volume';

  @override
  String get chartIndVpNote => 'Les prix où l’on a le plus échangé';

  @override
  String chartPriceLimit(String name) {
    return '$name désactivé : quatre tiennent sur le prix';
  }

  @override
  String chartIndSettingsTitle(String name) {
    return 'Paramètres de $name';
  }

  @override
  String get chartParamLength => 'Longueur';

  @override
  String get chartParamFast => 'Rapide';

  @override
  String get chartParamSlow => 'Lente';

  @override
  String get chartParamSignal => 'Signal';

  @override
  String get chartParamMultiplier => 'Multiplicateur';

  @override
  String get chartParamRsiLength => 'Longueur du RSI';

  @override
  String get chartParamStochLength => 'Longueur stochastique';

  @override
  String get chartParamSmoothK => 'Lissage %K';

  @override
  String get chartParamSmoothD => 'Lissage %D';

  @override
  String get chartParamRows => 'Lignes';

  @override
  String get chartParamSmoothing => 'Lissage';

  @override
  String get chartParamConversion => 'Ligne de conversion';

  @override
  String get chartParamBase => 'Ligne de base';

  @override
  String get chartParamSpanB => 'Span B';

  @override
  String get chartParamDisplacement => 'Décalage';

  @override
  String get polyPeriodMatch => 'Match';

  @override
  String get polyPeriodFullGame => 'Match complet';

  @override
  String polyPeriodGame(int number) {
    return 'Partie $number';
  }

  @override
  String polyPeriodMap(int number) {
    return 'Carte $number';
  }

  @override
  String polyPeriodSet(int number) {
    return 'Set $number';
  }

  @override
  String get polyPeriodFirstHalf => '1re mi-temps';

  @override
  String get polyPeriodSecondHalf => '2e mi-temps';

  @override
  String polyPeriodQuarter(int number) {
    return 'Q$number';
  }

  @override
  String polyPeriodPeriod(int number) {
    return 'Période $number';
  }

  @override
  String get polyPeriodFirstFive => '5 premières manches';

  @override
  String get polyPeriodFirstInning => '1re manche';

  @override
  String get polyLineSetHandicap => 'Handicap de sets';

  @override
  String get polyLineTotalGames => 'Total de jeux';

  @override
  String get polyLineTotalSets => 'Total de sets';

  @override
  String get polyLineTotalKills => 'Total d\'éliminations';

  @override
  String get polyLineTotalRounds => 'Total de rounds';

  @override
  String get polyLineDuration => 'Durée';

  @override
  String get polyLineTeamTotals => 'Totaux par équipe';

  @override
  String get polyLinePlayers => 'Joueurs';

  @override
  String polyLinesNotTrading(int count) {
    return 'Pas encore échangé · $count';
  }

  @override
  String polyLinesSettled(int count) {
    return 'Tranchés · $count';
  }

  @override
  String get polySideOver => 'Plus';

  @override
  String get polySideUnder => 'Moins';

  @override
  String get sendPickCardSub => 'Choisissez un marché, le côté et le montant';

  @override
  String get sendPredictionCta => 'Envoyer la prédiction';

  @override
  String get sendInvestmentCta => 'Envoyer l\'investissement';

  @override
  String get sendPickYourFriend => 'Ton ami';

  @override
  String sendPickGets(String who, String amount, String market, String side) {
    return '$who reçoit $amount sur $market — $side';
  }

  @override
  String sendPickSideAtChance(String side, String chance) {
    return '$side à $chance';
  }

  @override
  String get sendPickHowItWorks => 'À récupérer, puis à placer en un geste';

  @override
  String get shareCardPredictionForYou => 'Une prédiction pour toi';

  @override
  String shareCardPredictionForNamed(String name) {
    return '$name, une prédiction pour toi';
  }

  @override
  String get slipShareEnterAmount => 'Saisissez un montant à envoyer';

  @override
  String slipShareMinimum(String amount) {
    return 'Saisissez au moins $amount pour envoyer';
  }

  @override
  String slipShareYesOnly(String outcome) {
    return 'Seul Oui sur $outcome peut être envoyé. Passez à Oui pour l\'envoyer.';
  }

  @override
  String get sendPickMarketHow =>
      'Trouvez un marché, choisissez le côté et le montant, puis touchez Sal pour l\'envoyer';

  @override
  String slipSendCta(String amount, String side) {
    return 'Envoyer $amount · $side';
  }

  @override
  String slipSendYesOnly(String outcome) {
    return 'Seul Oui sur $outcome peut être envoyé';
  }

  @override
  String get sendPickChipFriend => 'Envoi à un ami';

  @override
  String get sendPickSearchHint => 'Rechercher prédictions et placements';

  @override
  String get sendPickSheetTitle => 'Choisissez un cadeau';

  @override
  String sendPickSheetTitleNamed(String name) {
    return 'Choisissez un cadeau pour $name';
  }

  @override
  String sendPickChipForNamed(String name) {
    return 'Pour $name';
  }

  @override
  String sendPickTradeSide(String side) {
    return 'Envoyer $side';
  }

  @override
  String get sendPickBarPickOutcome => 'Choisissez une issue';

  @override
  String sendPickBarBuyingFor(String name) {
    return 'Vous l\'achetez pour $name';
  }

  @override
  String get sendPickBarBuyingForFriend => 'Vous l\'achetez pour un ami';

  @override
  String get inviteCardCaps => 'Tu es invité';

  @override
  String inviteCardDiscount(String discount) {
    return '$discount de réduction';
  }

  @override
  String get inviteCardFees => 'sur les frais Kute';

  @override
  String get inviteCardJoin => 'Rejoins-moi sur Kute';

  @override
  String get inviteCardUseCode => 'Utilise mon code en t\'inscrivant';

  @override
  String get shareEdgeInviteWelcome => 'Je t\'ai amené ici. De rien.';

  @override
  String get shareEdgeInviteGroupChat =>
      'Ton groupe de discussion en avait besoin.';

  @override
  String get shareEdgeInviteSurprised =>
      'On t\'a recommandé. Fais semblant d\'être surpris.';

  @override
  String get shareEdgeInviteTwice => 'Ne m\'oblige pas à demander deux fois.';

  @override
  String get shareEdgeInviteChainLetter => 'Pas une chaîne. Un peu mieux.';

  @override
  String get shareEdgeInviteCut =>
      'J\'ai une part. Toi une réduction. Tout le monde va bien.';

  @override
  String get shareEdgeInviteFees => 'Moins de frais. Autant d\'avis.';

  @override
  String get shareEdgeInviteDog =>
      'La réduction est réelle. Le chien reste de marbre.';

  @override
  String get balanceGoalShareMyLevel => 'Partager mon niveau';

  @override
  String get goalCardCaps => 'Mon niveau';

  @override
  String get shareEdgeGoalNotFlex => 'Pas pour frimer. Juste un niveau.';

  @override
  String get shareEdgeGoalUnimpressed =>
      'Sal a vérifié. Toujours pas impressionné.';

  @override
  String get shareEdgeGoalNoRush => 'Un niveau à la fois. Aucune urgence.';

  @override
  String get shareEdgeGoalNobodyAsked =>
      'Personne n\'a demandé. Je partage quand même.';

  @override
  String get shareEdgeGoalSaysNothing =>
      'Sal dit que ce n\'est rien. Sal dit ça souvent.';

  @override
  String get shareEdgeGoalOnPurpose => 'Montée lente. Exprès.';

  @override
  String get shareEdgeGoalNoTrophy =>
      'Pas de trophée. Juste un chien et un niveau.';

  @override
  String get shareEdgeGoalYourTurn => 'À toi. Sal attendra.';

  @override
  String get receiveArrivesAsBitcoin => 'Arrive en bitcoin';

  @override
  String get sendEmailNoLightning => 'E-mail, pas d’adresse Lightning';

  @override
  String get barNeedLightningAddress => 'Pas d’adresse Lightning';

  @override
  String get orderNoticePlacingPrediction => 'Placement de votre prédiction';

  @override
  String get orderNoticePlacingOrder => 'Passage de votre ordre';

  @override
  String get orderNoticeWaitingMoney =>
      'En attente de l\'arrivée de votre argent';

  @override
  String get orderNoticeConverting => 'Conversion de vos dollars';

  @override
  String get orderNoticeSettingUp => 'Configuration de votre compte';

  @override
  String get orderNoticeSending => 'Envoi de votre ordre';

  @override
  String get orderNoticeConfirming => 'Confirmation auprès de la plateforme';

  @override
  String get orderNoticePredictionPlaced => 'Prédiction placée';

  @override
  String get orderNoticeOrderPlaced => 'Ordre passé';

  @override
  String get orderNoticePredictionNotPlaced => 'Prédiction non placée';

  @override
  String get orderNoticeOrderNotPlaced => 'Ordre non passé';

  @override
  String get orderNoticeNotConfirmed => 'Pas encore confirmé';

  @override
  String get orderNoticeOpenToSee =>
      'Ouvrez Kute pour voir ce qui s\'est passé.';

  @override
  String get orderNoticeProgressChannel => 'Ordres en cours';

  @override
  String get orderNoticeProgressChannelDescription =>
      'L\'avancement d\'une prédiction ou d\'un ordre pendant que Kute est en arrière-plan.';

  @override
  String get orderNoticeResultChannel => 'Résultats des ordres';

  @override
  String get orderNoticeResultChannelDescription =>
      'Si une prédiction ou un ordre passé pendant que Kute était en arrière-plan a abouti.';

  @override
  String get predictionsInstant => 'Instantanées';

  @override
  String get categoryInstantLengths => '5 min · 15 min · 1 heure · 4 heures';

  @override
  String get categoryFiveMinuteMarkets => 'Marchés 5 minutes';

  @override
  String predictRoundNow(String time) {
    return 'Maintenant · $time';
  }

  @override
  String get predictRoundNoPricesYet => 'Pas encore de prix';

  @override
  String predictQuickWin(String amount, String payout) {
    return '$amount · gain $payout';
  }

  @override
  String predictUpOrDownLength(String asset, String length) {
    return '$asset Hausse ou Baisse · $length';
  }

  @override
  String get standingPlacingPrediction => 'Placement de votre prédiction';

  @override
  String get standingPlacingOrder => 'Placement de votre ordre';

  @override
  String get standingPlacingInvestment => 'Placement de votre investissement';

  @override
  String get standingPredictionPlaced => 'Prédiction placée';

  @override
  String get standingOrderPlaced => 'Ordre placé';

  @override
  String get standingPredictionFailed =>
      'Votre prédiction n\'a pas été placée. L\'argent est dans Prédictions, disponible.';

  @override
  String get standingOrderFailed =>
      'Votre ordre n\'a pas été placé. L\'argent est dans Investir, disponible.';

  @override
  String get standingPredictionCancelled =>
      'Annulé. L\'argent reste dans Prédictions, disponible.';

  @override
  String get standingOrderCancelled =>
      'Annulé. L\'argent reste dans Investir, disponible.';

  @override
  String standingPriceMoved(String price) {
    return 'Le prix est passé à $price. Touchez pour placer au nouveau prix.';
  }

  @override
  String get standingStagePlacing => 'Placement';

  @override
  String get standingStageApproval => 'Votre accord est requis';

  @override
  String get activityDollarsYield => 'Rendement des Dollars';

  @override
  String chartHintPointOf(int current, int total) {
    return 'Point $current sur $total : touchez le graphique.';
  }

  @override
  String get chartHintFinishShape =>
      'Touchez à nouveau le dernier point pour terminer.';

  @override
  String get chartToolGroupChannels => 'Canaux';

  @override
  String get chartToolGroupFibonacci => 'Fibonacci';

  @override
  String get chartToolGroupPositionsMeasure => 'Positions et mesure';

  @override
  String chartToolGroupShowAll(String group) {
    return 'Tous les outils : $group';
  }

  @override
  String get chartLineWidth => 'Épaisseur du trait';

  @override
  String get chartFillOpacity => 'Remplissage';

  @override
  String get chartDrawingLabels => 'Étiquettes';

  @override
  String get chartTextSize => 'Taille du texte';

  @override
  String get chartFibLevels => 'Niveaux';

  @override
  String chartPositionTarget(String price, String change) {
    return 'Objectif $price  $change';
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
      other: '$count bougies',
      one: '1 bougie',
    );
    return '$_temp0 · $duration';
  }

  @override
  String get hlAdvTpNotPlaced => 'Le take-profit n\'a pas été placé.';

  @override
  String get hlAdvSlNotPlaced => 'Le stop-loss n\'a pas été placé.';

  @override
  String get hlAdvTpSlNotPlaced =>
      'Le take-profit et le stop-loss n\'ont pas été placés.';

  @override
  String hlAdvScaleLegsPlaced(int placed, int total) {
    return 'Seulement $placed ordres sur $total ont été placés.';
  }

  @override
  String get hlAdvPartlyFilled => 'Ordre exécuté en partie';

  @override
  String get hlAdvStillOpen => 'Encore ouvert';

  @override
  String get hlAdvRestStillOpen => 'Le reste de l\'ordre est encore ouvert.';

  @override
  String hlAdvTwapMinimum(String amount) {
    return 'Un ordre TWAP doit être d\'au moins $amount.';
  }

  @override
  String hlAdvTwapRunning(int minutes) {
    return 'Votre ordre TWAP s\'exécute pendant $minutes min.';
  }

  @override
  String hlAdvScaleCountRange(int min, int max) {
    return 'L\'échelonné prend de $min à $max ordres.';
  }

  @override
  String get hlAdvScaleSamePrice =>
      'Les prix de début et de fin doivent être différents.';

  @override
  String get hlAdvScaleBelowPrice =>
      'Les deux prix doivent être sous le prix actuel.';

  @override
  String get hlAdvScaleAbovePrice =>
      'Les deux prix doivent être au-dessus du prix actuel.';

  @override
  String get hlAdvSlPastLiquidation =>
      'Ce stop-loss est au-delà du prix de liquidation estimé : la position pourrait être liquidée avant.';

  @override
  String get hlAdvTrailingNotApproved =>
      'L\'ordre a été exécuté, mais le trailing stop n\'a pas été placé car il n\'a pas été approuvé.';

  @override
  String get getAppBannerTitle => 'Téléchargez l\'app Kute';

  @override
  String get getAppBannerSubtitle => 'Disponible sur iPhone et Android';

  @override
  String get chartPriceScale => 'Échelle de prix';

  @override
  String get shareOpenInBrowserSafari =>
      'Cette page est ouverte dans une autre app. Pour Face ID et pour garder votre portefeuille, ouvrez-la dans Safari.';

  @override
  String get shareOpenInBrowserChrome =>
      'Cette page est ouverte dans une autre app. Pour utiliser une clé d\'accès et garder votre portefeuille, ouvrez-la dans Chrome.';

  @override
  String get shareOpenInAppBody => 'Vous avez l\'app Kute ? Ouvrez-le là-bas.';

  @override
  String get shareOpenInApp => 'Ouvrir dans l\'app';

  @override
  String get hlLeftLedgerStopsOpen =>
      'Clôturer avec un Ledger n\'annule pas les ordres stop et take profit de la position : chaque annulation nécessite votre Ledger. Annulez-les dans Ordres pour qu\'ils ne clôturent pas une nouvelle position.';

  @override
  String get maxChoiceDollars => 'Dollars';

  @override
  String get maxChoiceWallet => 'Dollars et Bitcoin';

  @override
  String get maxChoiceWalletNote =>
      'Votre Bitcoin est échangé en dollars pour cet ordre.';

  @override
  String get passkeyFoundTitleOne => 'Nous avons trouvé votre portefeuille';

  @override
  String get passkeyFoundTitleMany => 'Nous avons trouvé vos portefeuilles';

  @override
  String passkeyFoundBodyOne(String method) {
    return 'Il est enregistré avec $method. Restaurez-le ou créez un nouveau portefeuille.';
  }

  @override
  String passkeyFoundBodyMany(String method) {
    return 'Ils sont enregistrés avec $method. Restaurez-en un ou créez un nouveau portefeuille.';
  }

  @override
  String get passkeyFoundRestore => 'Restaurer';

  @override
  String get passkeyFoundCreateNew => 'Créer un nouveau portefeuille';

  @override
  String get passkeyFoundFindOlder => 'Chercher d\'anciens portefeuilles';

  @override
  String get passkeyFoundFindNewer => 'Chercher des portefeuilles plus récents';

  @override
  String get passkeyReadyTitle => 'Créer votre portefeuille';

  @override
  String passkeyReadyBody(String method) {
    return '$method est prêt. Créer votre portefeuille avec ?';
  }

  @override
  String get orderWaiting => 'En attente';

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
    return 'Acheter $outcome · à $price ou moins';
  }

  @override
  String waitingPolySellLine(String outcome, String price) {
    return 'Vendre $outcome · à $price ou plus';
  }

  @override
  String waitingNowFillsAt(String now, String price) {
    return 'Maintenant $now · exécuté à $price';
  }

  @override
  String waitingFillsAt(String price) {
    return 'Exécuté à $price';
  }

  @override
  String waitingBuyAt(String price) {
    return 'acheter à $price';
  }

  @override
  String waitingSellAt(String price) {
    return 'vendre à $price';
  }

  @override
  String waitingNowAbove(String now, String percent) {
    return 'Maintenant $now · $percent au-dessus de votre prix';
  }

  @override
  String waitingNowBelow(String now, String percent) {
    return 'Maintenant $now · $percent en dessous de votre prix';
  }

  @override
  String waitingNowAtPrice(String now) {
    return 'Maintenant $now · à votre prix';
  }

  @override
  String waitingTwapElapsed(String percent) {
    return '$percent % écoulé';
  }

  @override
  String get orderScreenYourPrice => 'Votre prix';

  @override
  String get orderScreenNow => 'Maintenant';

  @override
  String orderScreenAbove(String percent) {
    return '$percent au-dessus';
  }

  @override
  String orderScreenBelow(String percent) {
    return '$percent en dessous';
  }

  @override
  String get orderScreenFilledSoFar => 'Exécuté jusqu’ici';

  @override
  String get orderScreenChangePrice => 'Changer le prix';

  @override
  String get orderScreenChangePriceSub =>
      'Faites glisser la ligne de votre prix sur le graphique';

  @override
  String get orderScreenCancel => 'Annuler l’ordre';

  @override
  String get orderScreenEnded => 'N’est plus en attente';

  @override
  String get webMovedTitle => 'Kute Money a déménagé';

  @override
  String webMovedBodyPasskey(String address, String method) {
    return 'Kute Money est désormais sur $address. Connectez-vous là-bas avec $method.';
  }

  @override
  String webMovedBodyPhrase(String address) {
    return 'Kute Money est désormais sur $address. Notez vos 12 mots, puis connectez-vous là-bas avec eux.';
  }

  @override
  String webMovedOpen(String address) {
    return 'Ouvrir $address';
  }

  @override
  String get passkeyChoiceFooterWeb =>
      'Votre connexion est enregistrée sous forme de clé d\'accès par votre navigateur ou votre gestionnaire de mots de passe. Gardez cette clé d\'accès et vous pourrez toujours vous reconnecter.';

  @override
  String get restoreUsePasskeyWeb => 'Utiliser votre clé d\'accès';

  @override
  String get restorePasskeyFailedWeb =>
      'Kute n\'a pas pu restaurer ce portefeuille avec votre clé d\'accès. Réessayez.';
}
