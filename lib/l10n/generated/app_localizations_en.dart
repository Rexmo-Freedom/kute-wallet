// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String slipFundingInInvestingNormalTicket(String amount) {
    return 'Your $amount is in Investing. The ticket is back to a normal 1x order.';
  }

  @override
  String slipFundingInDollarsNormalTicket(String amount) {
    return 'Your $amount is in Dollars. The ticket is back to a normal 1x order.';
  }

  @override
  String get slipAdvancedOrderOnItsWay =>
      'Your order from Advanced is still on its way. A new order can be placed once it is done.';

  @override
  String get hlNoOrderMoneyInInvesting =>
      'No order was placed. The money is in your Investing balance.';

  @override
  String get hlExpoMoveNotReduceOnly =>
      'This order isn\'t reduce-only, so it can\'t be moved while your position here uses leverage or a shared balance. Cancel it and place a reduce-only order instead.';

  @override
  String get slipLiqDependsOnShared =>
      'Depends on the other positions sharing this balance';

  @override
  String get slipLiqNoteTiers =>
      'Large positions are liquidated earlier (the venue\'s margin tiers).';

  @override
  String get hlExpoReductionNoBracket =>
      'An order that reduces this position goes out reduce-only, so it can\'t carry a take profit or stop loss. Remove them to place it.';

  @override
  String get hlLeverageNotAvailable => 'Leverage isn\'t available right now.';

  @override
  String get hlExpoAboveOffer =>
      'This position uses more leverage than is offered here, so you can only reduce or close it.';

  @override
  String get hlExpoCloseFirst =>
      'This position uses leverage or a shared balance. Close it before opening the other side.';

  @override
  String get hlLeverageSettingGone =>
      'The position or orders this order was sized for are gone. Review the order again.';

  @override
  String hlSimpleTicketPosition(String setting) {
    return 'Your position on this market uses $setting. Adding to it is done from Advanced.';
  }

  @override
  String hlSimpleTicketOrders(String setting) {
    return 'Your open orders on this market use $setting. New orders here are placed from Advanced.';
  }

  @override
  String get slipLiqNotEstimated => 'Not estimated';

  @override
  String get hlExpoCrossPosition =>
      'This position uses a shared balance, so here you can only reduce or close it.';

  @override
  String hlLeverageAboveMarketMax(int max) {
    return 'This market allows up to $max× leverage.';
  }

  @override
  String get hlCrossMarginUnavailable =>
      'Shared balance isn\'t available for this order.';

  @override
  String hlLeverageSetByPosition(String setting) {
    return 'Your position on this market uses $setting. An order here has to use the same.';
  }

  @override
  String hlLeverageSetByOrders(String setting) {
    return 'Your open orders on this market use $setting. An order here has to use the same.';
  }

  @override
  String get hlLeverageSettingUnreadable =>
      'Couldn\'t check this market\'s leverage. Try again in a moment.';

  @override
  String get hlLeverageSettingChecking => 'Checking this market\'s leverage.';

  @override
  String hlLeverageLossLine(String leverage, String pct) {
    return 'At $leverage× a move of about $pct% against you loses the whole amount.';
  }

  @override
  String get hlLeverageSharedLine =>
      'With a shared balance, a loss on this position can take the rest of your cash in Investing, not only this amount.';

  @override
  String get hlLeverageLockedPosition =>
      'Set by your open position on this market.';

  @override
  String get hlLeverageLockedOrders =>
      'Set by your open orders on this market.';

  @override
  String get hlExpoLeveragedPosition =>
      'This position uses leverage, so here you can only reduce or close it.';

  @override
  String get webBiometricOfferBody =>
      'Next time, open Kute without typing your PIN. Your PIN still works.';

  @override
  String get webBiometricOfferFailed =>
      'Couldn\'t turn it on in this browser. Your PIN still opens Kute.';

  @override
  String webBiometricOfferWalletTitle(String method) {
    return 'Open Kute with $method';
  }

  @override
  String webBiometricOfferWalletBody(String method) {
    return 'Use the same $method as your wallet in place of your PIN. No new passkey is created.';
  }

  @override
  String get webBiometricBrowserPasskeyTitle =>
      'Save a passkey for this browser?';

  @override
  String get webBiometricBrowserPasskeyBody =>
      'Turning this on saves a passkey for this browser in your password manager. It only opens Kute here, and your PIN still works.';

  @override
  String get hlExpoNothingToReduce =>
      'There is no position here for this order to reduce.';

  @override
  String get hlRejectNoAccount =>
      'There is no money to trade with yet. Add money before placing this order.';

  @override
  String get hlExpoPositionUnknown =>
      'Couldn\'t check your position on this market. Try again in a moment.';

  @override
  String get hlProtectStopBelowPrice =>
      'Set the stop loss below the current price, or it closes the position at once.';

  @override
  String get hlProtectStopAbovePrice =>
      'Set the stop loss above the current price, or it closes the position at once.';

  @override
  String get hlProtectTakeAbovePrice =>
      'Set the take profit above the current price, or it closes the position at once.';

  @override
  String get hlProtectTakeBelowPrice =>
      'Set the take profit below the current price, or it closes the position at once.';

  @override
  String get hlProtectLimitAtOrBelowTrigger =>
      'Set the limit price at or below the trigger price.';

  @override
  String get hlProtectLimitAtOrAboveTrigger =>
      'Set the limit price at or above the trigger price.';

  @override
  String get hlProtectStopPastLiquidation =>
      'This stop is past the liquidation price: the position would be liquidated before it fires.';

  @override
  String get hlProtectLimitFillsNow =>
      'This price is past the market price: it fills now, at the higher taker fee.';

  @override
  String hlProtectCloseCancelsOrders(int count) {
    return 'Closing all of it also cancels its stop and take-profit orders ($count).';
  }

  @override
  String get hlProtectOrdersCancelledRow => 'Protective orders cancelled';

  @override
  String get hlProtectOrdersNotCancelledRow => 'Protective orders still open';

  @override
  String get hlProtectCancelAfterCloseFailed =>
      'Its stop and take-profit orders could not be cancelled. Cancel them in Orders so they cannot close a new position.';

  @override
  String get hlProtectReplaceCancelFailed =>
      'Your new stop loss is placed, but the old one could not be cancelled. Cancel it in Orders.';

  @override
  String hlProtectExistingStop(String price) {
    return 'This position already has a stop loss at $price. Replacing it cancels the old one only once the new one is placed.';
  }

  @override
  String hlProtectExistingStops(int count) {
    return 'This position already has $count stop losses. Replacing them cancels the old ones only once the new one is placed.';
  }

  @override
  String get hlProtectReplaceStop => 'Replace it';

  @override
  String get hlProtectAddStop => 'Add another';

  @override
  String get hlProtectCancelAllTitle => 'Cancel all orders?';

  @override
  String hlProtectCancelAllCount(int count) {
    return 'This cancels every open order ($count).';
  }

  @override
  String hlProtectCancelAllWithStops(int count, int stops) {
    return 'This cancels every open order ($count), the stops protecting a position included ($stops).';
  }

  @override
  String get hlProtectCancelAllPredictionsToo =>
      'Your Predictions orders are cancelled too.';

  @override
  String hlProtectSizeLeft(String left, String total) {
    return '$left of $total left';
  }

  @override
  String hlProtectPercentFilled(String percent) {
    return '$percent% filled';
  }

  @override
  String get hlProtectTrailPending =>
      'Your last trailing stop on this market is not confirmed yet. Check your open orders. No second order was sent.';

  @override
  String hlProtectStopAt(String price) {
    return 'Stop at $price';
  }

  @override
  String get hlProtectCancelOrderTitle => 'Cancel this order?';

  @override
  String get totalBalance => 'Total Balance';

  @override
  String get or => 'or';

  @override
  String get recoverAccount => 'Recover Account';

  @override
  String get recoverPickWalletOne => 'Restore this wallet?';

  @override
  String get recoverPickWalletMany => 'Pick a wallet to restore';

  @override
  String get setPin => 'Set PIN';

  @override
  String get unlock => 'Unlock';

  @override
  String get exchange => 'Exchange';

  @override
  String get pay => 'Pay';

  @override
  String get home => 'Home';

  @override
  String get analytics => 'Analytics';

  @override
  String get currency => 'Currency';

  @override
  String get language => 'Language';

  @override
  String get bitcoinUnit => 'Bitcoin unit';

  @override
  String get deleteWallet => 'Delete Wallet';

  @override
  String get receiving => 'Receiving';

  @override
  String get sending => 'Sending';

  @override
  String get portuguese => 'Portuguese';

  @override
  String get english => 'English';

  @override
  String get assets => 'Assets';

  @override
  String get comingSoon => 'Coming Soon';

  @override
  String get swap => 'Swap';

  @override
  String get receive => 'Receive';

  @override
  String get fastest => 'Fastest';

  @override
  String get paste => 'Paste';

  @override
  String get flash => 'Flash';

  @override
  String get sent => 'Sent';

  @override
  String get received => 'Received';

  @override
  String get fee => 'Fee';

  @override
  String get allTransactions => 'All Transactions';

  @override
  String get confirm => 'Confirm';

  @override
  String get cancel => 'Cancel';

  @override
  String get yes => 'Yes';

  @override
  String get outgoing => 'Outgoing';

  @override
  String get incoming => 'Incoming';

  @override
  String get multiple => 'Multiple';

  @override
  String get amount => 'Amount';

  @override
  String get type => 'Type';

  @override
  String get invoice => 'Invoice';

  @override
  String get pleaseAuthenticateToOpenTheApp =>
      'Please authenticate to open the app';

  @override
  String get invalidAddress => 'Invalid address';

  @override
  String get transactionSent => 'Transaction Sent';

  @override
  String get transactionReceived => 'Transaction Received';

  @override
  String get unconfirmed => 'Unconfirmed';

  @override
  String get confirmed => 'Confirmed';

  @override
  String get unknown => 'Unknown';

  @override
  String get burn => 'Burn';

  @override
  String get settings => 'Settings';

  @override
  String get swaps => 'Swaps';

  @override
  String get orderId => 'Order ID';

  @override
  String get receivedAt => 'Received at';

  @override
  String get sendTransaction => 'Send Transaction';

  @override
  String get status => 'Status';

  @override
  String get confirmations => 'Confirmations';

  @override
  String get needed => 'Needed';

  @override
  String get processing => 'Processing';

  @override
  String get done => 'Done';

  @override
  String get error => 'Error';

  @override
  String get details => 'Details';

  @override
  String get days => 'Days';

  @override
  String get weeks => 'Weeks';

  @override
  String get amountIsTooSmall => 'Amount is too small';

  @override
  String get deleted => 'Deleted';

  @override
  String get delete => 'Delete';

  @override
  String get claimed => 'Claimed';

  @override
  String get claim => 'Claim';

  @override
  String get currentBalance => 'Current Balance';

  @override
  String get addressCopiedToClipboard => 'Address copied to clipboard';

  @override
  String get refund => 'Refund';

  @override
  String get custom => 'Custom';

  @override
  String get spending => 'Spending';

  @override
  String get income => 'Income';

  @override
  String get words => 'words';

  @override
  String get word => 'Word';

  @override
  String get backupWallet => 'Backup Wallet';

  @override
  String get verify => 'Verify';

  @override
  String get incorrectSelectionsPleaseTryAgain =>
      'Incorrect selections. Please try again.';

  @override
  String get balance => 'Balance';

  @override
  String get today => ' today';

  @override
  String get skip => 'Skip';

  @override
  String get send => 'Send';

  @override
  String get change => 'change';

  @override
  String get services => 'Services';

  @override
  String get wallets => 'Wallets';

  @override
  String get security => 'Security';

  @override
  String get logout => 'Logout';

  @override
  String get networkFee => 'Network Fee';

  @override
  String get failed => 'Failed';

  @override
  String get retry => 'Retry';

  @override
  String get createWallet => 'Create wallet';

  @override
  String get dashboards => 'Dashboards';

  @override
  String get charts => 'Charts';

  @override
  String get history => 'history';

  @override
  String get transactionDetails => 'Transaction Details';

  @override
  String get date => 'Date';

  @override
  String get pending => 'Pending';

  @override
  String get origin => 'Origin';

  @override
  String get name => 'Name';

  @override
  String get completed => 'Completed';

  @override
  String get instant => 'Instant';

  @override
  String get openSupportChat => 'Open support chat';

  @override
  String get paymentId => 'Payment ID';

  @override
  String get welcome => 'Welcome,';

  @override
  String get dailyLimit => 'Daily limit';

  @override
  String get recover => 'Recover';

  @override
  String get affiliate => 'Affiliate';

  @override
  String get share => 'Share';

  @override
  String get copy => 'Copy';

  @override
  String get silver => 'Silver';

  @override
  String get gold => 'Gold';

  @override
  String get registered => 'Registered:';

  @override
  String get submit => 'Submit';

  @override
  String get affiliateCode => 'Affiliate Code';

  @override
  String get close => 'Close';

  @override
  String get insufficientFunds => 'Insufficient funds';

  @override
  String get waiting => 'Waiting';

  @override
  String get amounts => 'Amounts';

  @override
  String get fees => 'Fees';

  @override
  String get awaitingPayment => 'Awaiting payment';

  @override
  String get about => 'About ';

  @override
  String get paymentReceived => 'Payment received';

  @override
  String get totalFees => 'Total fees';

  @override
  String get confirmPin => 'Confirm PIN';

  @override
  String get pinsDoNotMatch => 'PINs do not match';

  @override
  String get attemptsRemaining => 'attempts remaining';

  @override
  String get support => 'Support';

  @override
  String get price => 'Price: ';

  @override
  String get register => 'Register';

  @override
  String get bitcoin => 'Bitcoin';

  @override
  String get username => 'Username';

  @override
  String get payments => 'payments';

  @override
  String get migrate => 'Migrate';

  @override
  String get invalidInput => 'Invalid Input';

  @override
  String get warning => 'Warning';

  @override
  String get information => 'Information';

  @override
  String get fromAsset => 'From Asset';

  @override
  String get toAsset => 'To Asset';

  @override
  String get providerFee => 'Provider fee';

  @override
  String get networkFee2 => 'Network fee';

  @override
  String get minAmount => 'Min amount';

  @override
  String get price2 => 'Price';

  @override
  String get feeRate => 'Fee rate';

  @override
  String get loading => 'Loading...';

  @override
  String get buy => 'Buy';

  @override
  String get sell => 'Sell';

  @override
  String get deposit => 'Deposit';

  @override
  String get serviceFee => 'Service Fee';

  @override
  String get store => 'Store';

  @override
  String get paymentStatus => 'Payment Status';

  @override
  String get paid => 'Paid';

  @override
  String get asset => 'Asset';

  @override
  String get recipient => 'Recipient';

  @override
  String get confirmation => 'Confirmation';

  @override
  String get transactionId => 'Transaction ID';

  @override
  String get copied => 'Copied';

  @override
  String get blocks => 'blocks';

  @override
  String get purchase => 'Purchase';

  @override
  String get purchaseBitcoin => 'Purchase Bitcoin';

  @override
  String get next => 'Next';

  @override
  String get accounts => 'Accounts';

  @override
  String get searchAction => 'Search';

  @override
  String get all => 'ALL';

  @override
  String get confirmTransaction => 'Confirm Transaction';

  @override
  String get syncing => 'Syncing';

  @override
  String get online => 'Online';

  @override
  String get offline => 'Offline';

  @override
  String get transactions => 'Transactions';

  @override
  String get optional => '(Optional)';

  @override
  String get recipientAddress => 'Recipient Address';

  @override
  String get variation => 'Variation';

  @override
  String get chatWithSupport => 'Chat with support';

  @override
  String get id => 'ID';

  @override
  String get from => 'From';

  @override
  String get to => 'To';

  @override
  String get paymentMethod => 'Payment Method';

  @override
  String get provider => 'Provider';

  @override
  String get sync => 'Sync';

  @override
  String get min => 'Min';

  @override
  String get max => 'Max';

  @override
  String get amountUseMaximum => 'Use maximum';

  @override
  String get serviceFee2 => 'Service fee';

  @override
  String get backupCompleted => 'Backup Completed';

  @override
  String get waitingForDeposit => 'Waiting for deposit';

  @override
  String get refundInProgress => 'Refund in progress';

  @override
  String get shift => 'Shift';

  @override
  String get expiresAt => 'Expires At';

  @override
  String get coin => 'Coin';

  @override
  String get network => 'Network';

  @override
  String get address => 'Address';

  @override
  String get memo => 'Memo';

  @override
  String get networkFeeUsd => 'Network Fee USD';

  @override
  String get save => 'Save';

  @override
  String get copiedToClipboard => 'Copied to clipboard';

  @override
  String get expired => 'Expired';

  @override
  String get receiveAddress => 'Receive Address';

  @override
  String get mandatory => '(Mandatory)';

  @override
  String get refreshing => 'Refreshing';

  @override
  String get release => 'Release';

  @override
  String get insufficientBalance => 'Insufficient balance';

  @override
  String get welcomeBack => 'Welcome Back';

  @override
  String get forgotPin2 => 'Forgot PIN?';

  @override
  String get biometricUnlock => 'Biometric unlock';

  @override
  String get createAPin => 'Create a PIN';

  @override
  String get confirmYourPin => 'Confirm Your PIN';

  @override
  String get depositAddress => 'Deposit address';

  @override
  String get rate => 'Rate';

  @override
  String get marketData => 'Market Data';

  @override
  String get swapInitiated => 'Swap Initiated';

  @override
  String get reverse => 'Reverse';

  @override
  String get refunded => 'Refunded';

  @override
  String get comment => 'Comment';

  @override
  String get pleaseEnterAValidAmount => 'Please enter a valid amount';

  @override
  String get usernameUpdatedSuccessfully => 'Username updated successfully!';

  @override
  String get editUsername => 'Edit Username';

  @override
  String get editLightningAddress => 'Edit Lightning Address';

  @override
  String get pleaseEnterAUsername => 'Please enter a username.';

  @override
  String get saveChanges => 'Save Changes';

  @override
  String get usernameAlreadyExists => 'Username already exists';

  @override
  String get anErrorOccurredPleaseTryAgain =>
      'An error occurred. Please try again.';

  @override
  String get paymentPending => 'Payment Pending';

  @override
  String get expires => 'Expires';

  @override
  String get description => 'Description';

  @override
  String get onChainTxid => 'On-chain TXID';

  @override
  String get paymentHash => 'Payment Hash';

  @override
  String get sendTx => 'Send TX';

  @override
  String get verifyBackup => 'Verify Backup';

  @override
  String get slow => 'Slow';

  @override
  String get fast => 'Fast';

  @override
  String get edit => 'Edit';

  @override
  String get transactionIdCopied => 'Transaction ID copied';

  @override
  String get quoting => 'Quoting';

  @override
  String get valuation => 'Valuation';

  @override
  String get allocation => 'Allocation';

  @override
  String get checking => 'Checking...';

  @override
  String get comingSoon2 => 'Coming soon';

  @override
  String get sendTo => 'Send to';

  @override
  String get quoteExpired => 'Quote expired';

  @override
  String get account => 'Account';

  @override
  String get actionRequired => 'Action Required';

  @override
  String get activeWallet => 'Active wallet';

  @override
  String get activity => 'Activity';

  @override
  String get addressCopied => 'Address copied';

  @override
  String get addressMismatchTheAddressOnYourJadeDoesNotMatch =>
      'Address mismatch! The address on your Jade does not match.';

  @override
  String get addressMismatchTheAddressOnYourLedgerDoesNotMatch =>
      'Address mismatch! The address on your Ledger does not match.';

  @override
  String get addressVerifiedOnJade => 'Address verified on Jade';

  @override
  String get addressVerifiedOnLedger => 'Address verified on Ledger';

  @override
  String get afterYourDeviceSignsTheTransactionScanTheSignedQrCodeItDisplays =>
      'After your device signs the transaction, scan the signed QR code it displays.';

  @override
  String get appPin => 'App PIN';

  @override
  String get appearance => 'Appearance';

  @override
  String get available => 'Available';

  @override
  String get avg => 'Avg';

  @override
  String get btc => 'BTC';

  @override
  String get back => 'Back';

  @override
  String get bitcoinAddress => 'Bitcoin Address';

  @override
  String get bitcoinNetwork => 'Bitcoin Network';

  @override
  String get bitcoinLightningSpark => 'Bitcoin, Lightning & Spark';

  @override
  String get blockHeight => 'Block Height';

  @override
  String get buys => 'Buys';

  @override
  String get changeUnlockCode => 'Change unlock code';

  @override
  String get chooseWhichWalletsToIncludeInTheReport =>
      'Choose which wallets to include in the report.';

  @override
  String get claimDeposit => 'Claim Deposit';

  @override
  String get clear => 'Clear';

  @override
  String get confirmClaim => 'Confirm Claim';

  @override
  String get connectSign => 'Connect & Sign';

  @override
  String get continueLabel => 'Continue';

  @override
  String get createdAt => 'Created At';

  @override
  String get creatingWallet => 'Creating wallet...';

  @override
  String get currentWallet => 'Current Wallet';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get deselectAll => 'Deselect All';

  @override
  String get destinationNetwork => 'Destination Network';

  @override
  String get displayCurrency => 'Display currency';

  @override
  String get electrumNode => 'Bitcoin server';

  @override
  String get encrypted => 'Encrypted';

  @override
  String get ensureTheNodeIsActiveIncorrectNodesMayShowIncorrectBalances =>
      'Ensure the node is active. Incorrect nodes may show incorrect balances.';

  @override
  String get enterAmount => 'Enter an amount.';

  @override
  String enterAAssetCodeAddress(String assetCode) {
    return 'Enter a $assetCode address';
  }

  @override
  String get enterYourPinOnTheJadeDevice =>
      'Enter your PIN on the Jade device...';

  @override
  String get errorLoadingUtxos => 'Could not load coins';

  @override
  String get errorLoadingData => 'Error loading data';

  @override
  String get errorLoadingPriceData => 'Error loading price data';

  @override
  String get export => 'Export';

  @override
  String get exportPeriod => 'Period';

  @override
  String get exportPeriodAllTime => 'All time';

  @override
  String get exportPeriodThisYear => 'This year';

  @override
  String get exportPeriodLastYear => 'Last year';

  @override
  String get exportPeriodLast90Days => 'Last 90 days';

  @override
  String get exportOrientationOnly =>
      'This report is for personal orientation only. It is not a tax document and may be incomplete or inaccurate.';

  @override
  String get exportActivitySubtitle =>
      'PDF report or CSV spreadsheet of your wallet, investing and predictions activity';

  @override
  String get exportTransactionsSheetTitle => 'Export transactions';

  @override
  String get exported => 'Exported';

  @override
  String get failedToGetAddress => 'Failed to get Address';

  @override
  String get failedToLoadUtxos => 'Could not load coins';

  @override
  String get fasterIsMoreExpensiveSlowerIsCheaperButTakesLonger =>
      'Faster is more expensive, slower is cheaper but takes longer.';

  @override
  String get feeRate2 => 'Fee Rate';

  @override
  String get hlMarketInvestCta => 'Invest';

  @override
  String get financials => 'Financials';

  @override
  String get createAccount => 'Create account';

  @override
  String get startTaglineLead => 'Change starts with ';

  @override
  String get startTaglineAccent => 'you.';

  @override
  String get goBack => 'Go Back';

  @override
  String get gotIt => 'Got it';

  @override
  String get howItWorks2 => 'How it works';

  @override
  String get importSignedFile => 'Import Signed File';

  @override
  String get importTheSignedFileBackFromYourSdCard =>
      'Import the signed file back from your SD card.';

  @override
  String get incorrectPin => 'Incorrect PIN';

  @override
  String get inputsOutputs => 'Inputs / Outputs';

  @override
  String get insufficientBalanceForFees => 'Insufficient balance for fees';

  @override
  String get invalidAddressOrAmount => 'Invalid address or amount';

  @override
  String get liquidity => 'LIQUIDITY';

  @override
  String get lastUpdated => 'Last Updated';

  @override
  String get lastAttemptWalletWillBeErased =>
      'Last attempt. Wallet will be erased.';

  @override
  String get lightMode => 'Light Mode';

  @override
  String get lightningBitcoin => 'Lightning Bitcoin';

  @override
  String get loadTheFileOnYourSigningDeviceAndApproveTheTransaction =>
      'Load the file on your signing device and approve the transaction.';

  @override
  String get mustBe6Digits => 'Must be 6 digits';

  @override
  String get netFlow => 'Net Flow';

  @override
  String get networkSpeed => 'Network Speed';

  @override
  String get feeEstimateUnavailable =>
      'Fee estimate unavailable. Retry or set a custom fee.';

  @override
  String get feeRatesStale =>
      'Live fee rates are unavailable right now. These are recent estimates.';

  @override
  String feeSpeedTimeRate(String time, String rate) {
    return '$time  ·  $rate sat/vB';
  }

  @override
  String get advanced => 'Advanced';

  @override
  String customFeeActive(String rate) {
    return 'Custom fee: $rate sat/vB';
  }

  @override
  String coinSelectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count coins selected',
      one: '1 coin selected',
    );
    return '$_temp0';
  }

  @override
  String get coinSelectionToSend => 'To send';

  @override
  String get coinSelectionEstimatedFee => 'Estimated fee';

  @override
  String get coinSelectionEnough =>
      'Enough to cover the payment and the network fee.';

  @override
  String get coinSelectionNotEnough => 'Not enough yet. Select more coins.';

  @override
  String get coinSelectionAutomaticHint =>
      'Automatic selection picks the coins for you.';

  @override
  String get coinSelectionDrainHint =>
      'Every selected coin will be sent in full.';

  @override
  String get noUtxosAvailable => 'No coins available';

  @override
  String get noActiveWalletFound => 'No active wallet found.';

  @override
  String get noPriceDataForThisRange => 'No price data for this range';

  @override
  String get noResults => 'No results';

  @override
  String get noTransactionSelected => 'No transaction selected';

  @override
  String get noTransactionsToExport => 'No transactions to export';

  @override
  String get noWalletSelected => 'No wallet selected';

  @override
  String get nodeId => 'Node ID';

  @override
  String get notAvailable => 'Not Available';

  @override
  String get onlyLowercaseLettersNumbersAndAreAllowed2 =>
      'Only lowercase letters, numbers, and \"._-\" are allowed.';

  @override
  String get out => 'Out';

  @override
  String get overview => 'Overview';

  @override
  String get pasteSignedTransactionHere => 'Paste signed transaction here...';

  @override
  String get pasteTheSignedTransactionBelowAndSubmit =>
      'Paste the signed transaction below and submit.';

  @override
  String get pleaseEnterAWalletName => 'Please enter a wallet name';

  @override
  String get pleaseEnterAnAddress => 'Please enter an address.';

  @override
  String get pleaseSetUpYourPinFirst => 'Please set up your PIN first';

  @override
  String get popular => 'Popular';

  @override
  String get preferences => 'Preferences';

  @override
  String get preimage => 'Preimage';

  @override
  String get private => 'Private';

  @override
  String get receiveBitcoin => 'Receive Bitcoin';

  @override
  String get refunding => 'Refunding';

  @override
  String get refundingDeposit => 'Refunding Deposit';

  @override
  String get rename => 'Rename';

  @override
  String get renameWallet => 'Rename Wallet';

  @override
  String get requirements => 'Requirements:';

  @override
  String get scan => 'Scan';

  @override
  String get scanSignedQr => 'Scan Signed QR';

  @override
  String get seeAll => 'See all';

  @override
  String get selectAll => 'Select All';

  @override
  String get selectADateRange => 'Select a date range.';

  @override
  String get selectTheCorrectWordForEachPosition2 =>
      'Select the correct word for each position';

  @override
  String get sells => 'Sells';

  @override
  String get signedTransactionDoesNotMatchOriginalBroadcastAborted =>
      'Signed transaction does not match the original. Broadcast aborted for safety.';

  @override
  String get showThisQrCodeToYourSigningDeviceAndLetItScanAllFrames =>
      'Show this QR code to your signing device and let it scan all frames.';

  @override
  String get signTheTransactionWithYourExternalToolOrDevice =>
      'Sign the transaction with your external tool or device.';

  @override
  String get sparkTransfer => 'Spark Transfer';

  @override
  String get split => 'Split';

  @override
  String get tapBelowToConnectYouLlBePromptedToOpenTheBitcoinAppIfNeeded =>
      'Tap below to connect. You\'ll be prompted to open the Bitcoin app if needed.';

  @override
  String get technicalDetails => 'Technical Details';

  @override
  String get timestamp => 'Timestamp';

  @override
  String get total => 'Total';

  @override
  String get totalFee => 'Total Fee';

  @override
  String hlYieldAvailableLine(String amount) {
    return '$amount available';
  }

  @override
  String get trackAddress => 'Track Address';

  @override
  String get trading => 'Investing';

  @override
  String get turnOnYourJadeAndEnableBluetooth =>
      'Turn on your Jade and enable Bluetooth.';

  @override
  String get txId => 'Tx ID';

  @override
  String get unclaimedDeposit => 'Unclaimed Deposit';

  @override
  String get verifyYourBackup => 'Verify Your Backup';

  @override
  String get verifyOnJade => 'Verify on Jade';

  @override
  String get verifyOnLedger => 'Verify on Ledger';

  @override
  String get verifying => 'Verifying...';

  @override
  String get viewInMempool => 'View in Mempool';

  @override
  String get viewOnSparkScan => 'View on Spark Scan';

  @override
  String get volume => 'Volume';

  @override
  String get vout => 'Vout';

  @override
  String get walletCreated => 'Wallet Created';

  @override
  String get walletName => 'Wallet Name';

  @override
  String get watchOnly => 'Watch Only';

  @override
  String get withdraw => 'Withdraw';

  @override
  String get youReceive => 'You receive';

  @override
  String get youSend => 'You send';

  @override
  String get k10Min => '~10 min';

  @override
  String get k30Min => '~30 min';

  @override
  String get k60Min => '~60 min';

  @override
  String get predictions => 'Predictions';

  @override
  String get enterPinToContinue => 'Enter PIN to continue';

  @override
  String get verifyYourIdentity => 'Verify your identity';

  @override
  String get restoreSecretsTitle => 'Restore your wallets on this phone';

  @override
  String get restoreSecretsBody =>
      'Your wallet key stays on your old phone for your safety, so it did not move with your data. Restore each wallet to keep going here.';

  @override
  String get restoreNeedsRecovery => 'Needs recovery';

  @override
  String get restoreWalletRestored => 'Restored';

  @override
  String get restoreEnterPhrase => 'Enter recovery phrase';

  @override
  String restorePhraseMatch(String walletName) {
    return 'These words match $walletName.';
  }

  @override
  String get restorePhraseMismatch =>
      'These words belong to a different wallet. Check them and try again.';

  @override
  String restorePhraseUnverified(String walletName, String amount) {
    return '$walletName has no saved check. These words hold $amount on the Bitcoin network. Use them for this wallet?';
  }

  @override
  String get restoreBalanceUnknown => 'an unknown amount';

  @override
  String get restoreAddAsNewWallet => 'Add as a new wallet';

  @override
  String get restoreUseLegacyCopy => 'Use saved recovery copy';

  @override
  String restoreUsePasskey(String account) {
    return 'Use your $account';
  }

  @override
  String restorePasskeyFailed(String account) {
    return 'Kute couldn\'t restore this wallet with your $account. Try again.';
  }

  @override
  String get restoreUsePhraseInstead => 'Use your 12 words instead';

  @override
  String get restoreStartFresh => 'Start fresh';

  @override
  String restoreStartFreshConfirm(String word) {
    return 'Type $word to remove every wallet from this phone.';
  }

  @override
  String get restoreStartFreshWord => 'DELETE';

  @override
  String get restoreWalletsAction => 'Restore wallets';

  @override
  String get seedUnavailableBanner =>
      'This wallet needs to be restored on this phone.';

  @override
  String get seedUnavailableAction => 'Restore';

  @override
  String get storageUnavailableTitle =>
      'Kute can\'t reach your phone\'s secure storage right now.';

  @override
  String get storageUnavailableBody =>
      'Your wallets are safe. Try again in a moment.';

  @override
  String get storageUnavailableRetry => 'Try again';

  @override
  String get pinSheetLocked => 'Too many wrong PINs. Kute is locked for now.';

  @override
  String get changePinBlocked =>
      'Kute can\'t change your PIN while a wallet can\'t be read. Try again later.';

  @override
  String get backupDoneDeviceBound =>
      'Your 12 words are how you restore this wallet on a new phone. Phone backups and transfers don\'t carry your wallet key.';

  @override
  String get walletsShowQr => 'Show QR code';

  @override
  String get seedHiddenWhileRecording =>
      'Your recovery phrase is hidden while your screen is being recorded.';

  @override
  String get seedScreenshotWarning =>
      'You took a screenshot of your recovery phrase. Delete it from your photos to keep your wallet safe.';

  @override
  String lockedForTime(String time) {
    return 'Locked for $time';
  }

  @override
  String get customFee => 'Custom Fee';

  @override
  String get setLabel => 'Set';

  @override
  String get standard => 'Standard';

  @override
  String get sendRouteDetails => 'Route details';

  @override
  String get sendRouteDetailsSubtitle =>
      'Who moves the money and where it goes';

  @override
  String sendAssetOnNetwork(String asset, String network) {
    return '$asset on $network';
  }

  @override
  String get sendWhichNetworkIsThisAddressOn =>
      'Which network is this address on?';

  @override
  String get sendTapToChoose => 'Tap to choose';

  @override
  String get sendThisWalletCanOnlySendBitcoin =>
      'This wallet can only send Bitcoin.';

  @override
  String get sendWhereTo => 'Where to?';

  @override
  String sendNetworkFeeFor(String speed) {
    return '$speed network fee';
  }

  @override
  String get scanOnlyFromSpendingWallet =>
      'This code can only be paid from your spending wallet.';

  @override
  String get scanAddressOnAnotherNetwork =>
      'This address is on another network. Choose which one next.';

  @override
  String get hwUnsignedTransactionCopied => 'Unsigned transaction copied';

  @override
  String get hwApproveOnLedger => 'Approve on your Ledger';

  @override
  String get hwApproveOnJade => 'Approve on your Jade';

  @override
  String get hwOtherWaysToSign => 'Other ways to sign';

  @override
  String get hwExportUnsignedTransactionStep =>
      'Save the unsigned transaction file to your SD card or device storage.';

  @override
  String get hwSaveUnsignedTransaction => 'Save unsigned transaction';

  @override
  String get hwCopyUnsignedTransactionStep =>
      'Copy the unsigned transaction and paste it into your signing tool.';

  @override
  String get hwCopyUnsignedTransaction => 'Copy unsigned transaction';

  @override
  String get hwNerdFormat => 'Format';

  @override
  String get hwNerdSize => 'Size';

  @override
  String hwNerdBytes(String count) {
    return '$count bytes';
  }

  @override
  String get hwNerdFingerprint => 'Wallet fingerprint';

  @override
  String get hwNerdUnsignedTransaction => 'Unsigned transaction';

  @override
  String get qrHavingTroubleScanning => 'Having trouble scanning?';

  @override
  String get qrCouldNotBuild =>
      'Couldn\'t build the QR code for this transaction.';

  @override
  String qrTooLargeSwitchAnimated(String count) {
    return 'This transaction is too large for a single QR code. Switch to Animated and your signing device scans all $count frames on its own.';
  }

  @override
  String get qrTooLargeUseAnimated =>
      'This transaction is too large for a single QR code. Use Animated instead.';

  @override
  String get sendApproveOnYourDeviceNext =>
      'You approve it on your device next';

  @override
  String get sendPreparingTransaction => 'Preparing the transaction…';

  @override
  String get sendDetectedLightningPayment => 'Lightning payment';

  @override
  String get sendDetectedLightningAddress => 'Lightning address';

  @override
  String get sendVerifiedByBranta => 'Verified by Branta';

  @override
  String get sendBrantaTampered =>
      'Branta says this address was swapped. Check it with the recipient before you send.';

  @override
  String get sendDetectedBitcoinAddress => 'Bitcoin address';

  @override
  String get sendDetectedSpendingWalletAddress => 'Spending wallet address';

  @override
  String get sendDetectedEthereumStyleAddress => 'Ethereum style address';

  @override
  String get sendDetectedSolanaAddress => 'Solana address';

  @override
  String walletImportedWithOthers(String wallet) {
    return '$wallet now appears with your other wallets.';
  }

  @override
  String get sendCouldNotSend => 'Couldn\'t send. Nothing left your wallet.';

  @override
  String get sendCouldNotComplete =>
      'Couldn\'t complete this send. Check your activity before trying again.';

  @override
  String get sendCouldNotEstimateFee =>
      'Couldn\'t estimate the fee. Try again.';

  @override
  String get sendCouldNotPrepare =>
      'Couldn\'t prepare this payment. Check the amount and address, then try again.';

  @override
  String get scanCouldNotRead => 'Couldn\'t read that code. Try again.';

  @override
  String get scanSecretRefused =>
      'This code looks like a recovery phrase or private key, not an address. Keep it private.';

  @override
  String get walletImportCouldNotImport =>
      'Couldn\'t import this wallet. Try again.';

  @override
  String get receiveWithdrawalCouldNotClaim =>
      'Couldn\'t claim this withdrawal. Try again.';

  @override
  String get hwCouldNotReadSignedFile =>
      'Couldn\'t read that file. Pick the signed transaction file and try again.';

  @override
  String get hwCouldNotSignWithJade =>
      'Couldn\'t sign with your Jade. Check the device and try again.';

  @override
  String get jadeErrorWrongDevice =>
      'This Jade isn\'t the one paired with this wallet. Nothing was signed. Connect the paired Jade, or re-pair this one by updating the wallet\'s master fingerprint.';

  @override
  String get medium => 'Medium';

  @override
  String get claimFeeWarning => 'Fee is more than half the deposit value';

  @override
  String get claimFeeExceedsDeposit => 'Fee exceeds deposit value';

  @override
  String get btcUsd => 'BTC/USD';

  @override
  String get longLabel => 'Long';

  @override
  String get shortLabel => 'Short';

  @override
  String get upLabel => 'Up';

  @override
  String get downLabel => 'Down';

  @override
  String get backUpBannerTitle => 'Back up your wallet';

  @override
  String get backUpBannerSubtitle => 'In case you lose your phone';

  @override
  String get backUpBannerAction => 'Back up';

  @override
  String get cancelOrder => 'Cancel Order';

  @override
  String get requestRefund => 'Request Refund';

  @override
  String get unspent => 'UNSPENT';

  @override
  String get scanQrCode => 'Scan QR Code';

  @override
  String get importFile => 'Import File';

  @override
  String get confirmImport => 'Confirm Import';

  @override
  String get openBitcoinApp => 'Open Bitcoin App';

  @override
  String get addWallet => 'Add account';

  @override
  String get recoveryPhrase => 'Recovery phrase';

  @override
  String get qrError => 'QR Error';

  @override
  String get satVb => 'sat/vB';

  @override
  String get method => 'Method';

  @override
  String get payout => 'Payout';

  @override
  String get maxSlippage => 'Max slippage';

  @override
  String get tapToRetry => 'Tap to retry';

  @override
  String get resolved => 'Resolved';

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
    return 'Error: $err';
  }

  @override
  String get ledgerBitcoinAppNotOpenMessage =>
      'Your Ledger is connected, but the Bitcoin app isn\\\'t open yet.\\n\\nPlease open the Bitcoin app on your Ledger device, then tap Retry.';

  @override
  String get selectWalletType => 'Select Wallet Type';

  @override
  String get chooseDeviceForXpub =>
      'Choose the device that generated this xpub';

  @override
  String connectViaBluetooth(String device) {
    return 'Connect to $device via Bluetooth';
  }

  @override
  String get scanBitcoinAddressQr => 'Scan a Bitcoin address QR code';

  @override
  String get findBitcoinAddressToTrack =>
      'Find the Bitcoin address you want to track.';

  @override
  String get tapToScanQrCode => 'Tap below to scan the QR code.';

  @override
  String get pasteBitcoinAddressFromClipboard =>
      'Paste a Bitcoin address from clipboard';

  @override
  String get searchPredictions => 'Search predictions...';

  @override
  String get labelOptional => 'Label (optional)';

  @override
  String get bluetooth => 'Bluetooth';

  @override
  String get connectJade => 'Connect Jade';

  @override
  String get connectLedger => 'Connect Ledger';

  @override
  String get target => 'Target';

  @override
  String get attention => 'Attention';

  @override
  String get sdCard => 'SD Card';

  @override
  String get utxoDust => 'Dust';

  @override
  String get coinMapAgeTitle => 'Age';

  @override
  String get coinMapAgeDay => 'Under a day';

  @override
  String get coinMapAgeMonth => 'Under a month';

  @override
  String get coinMapAgeYear => 'Under a year';

  @override
  String get coinMapAgeOlder => 'Over a year';

  @override
  String coinMapDustLegend(String sats) {
    return 'Dust under $sats sats';
  }

  @override
  String get coinMapDustCoins => 'Dust coins';

  @override
  String get coinMapSmallCoins => 'Smaller coins';

  @override
  String coinMapAgeShortHours(int count) {
    return '${count}h';
  }

  @override
  String coinMapAgeShortDays(int count) {
    return '${count}d';
  }

  @override
  String coinMapAgeShortMonths(int count) {
    return '${count}mo';
  }

  @override
  String coinMapAgeShortYears(int count) {
    return '${count}y';
  }

  @override
  String get pinsDoNotMatchRetry => 'That did not match. Enter it again.';

  @override
  String get referrerFriendInvitedYou => 'A friend invited you';

  @override
  String accountInviteMoreForRate(int count, String rate) {
    return 'Invite $count more friends to earn $rate%';
  }

  @override
  String get restoreReconnectDeviceRow => 'Connect your device again';

  @override
  String get restoreAddAddressAgainRow => 'Add the address again';

  @override
  String get restoreImportWalletAgainRow => 'Import the wallet again';

  @override
  String removeWalletTitle(String name) {
    return 'Remove $name from this phone?';
  }

  @override
  String get removeWalletHardwareBody =>
      'Your bitcoin stays on your device. You can add it again any time.';

  @override
  String get removeWalletViewOnlyBody =>
      'Kute stops showing this wallet. Nothing is spent or moved.';

  @override
  String get removeWalletTrackedBody =>
      'Kute stops watching this address. Nothing is spent or moved.';

  @override
  String get removeWalletHotBody =>
      'You can only get it back with its recovery phrase. Make sure you have it written down.';

  @override
  String get removeWalletPasskeyBody =>
      'You can add it back later with the account you created it with.';

  @override
  String get removeWalletAction => 'Remove';

  @override
  String get forgotPinTitle => 'Forgot your PIN?';

  @override
  String get forgotPinBody => 'Add it back with your passkey or 12 words.';

  @override
  String get forgotPinAction => 'Remove and start over';

  @override
  String get walletTypeHardware => 'Hardware wallet';

  @override
  String get walletTypeViewOnly => 'View only';

  @override
  String get walletTypeTracked => 'Tracked address';

  @override
  String get walletTypeBitcoin => 'Bitcoin wallet';

  @override
  String get walletTypeKute => 'Kute wallet';

  @override
  String get walletPublicKey => 'Wallet public key';

  @override
  String get walletPublicKeyShowFull => 'Show full key';

  @override
  String get sparkRecoveryNote =>
      'Spark is a fast layer on top of Bitcoin where Kute keeps your balance. Only you control it. A regular Bitcoin wallet won\'t show this balance from these words. To recover it, restore them in a wallet that supports Spark, like Kute, Wallet of Satoshi or Glow by Breez.';

  @override
  String get walletsNeverShareWordsPlain =>
      'Never share these words. Anyone who has them can take everything in this wallet.';

  @override
  String get viewOnlyWalletTitle => 'View only wallet';

  @override
  String get seedWordsViewOnlyNote =>
      'This wallet is view only. Its keys are not on this phone, so there is no recovery phrase to show.';

  @override
  String get exportCollectingActivity => 'Collecting your activity';

  @override
  String get exportBuildingReport => 'Building your report';

  @override
  String get exportFormatPdf => 'PDF';

  @override
  String get exportFormatCsv => 'CSV';

  @override
  String get settingsAdvancedSubtitle => 'Support info and technical options';

  @override
  String get settingsServerDefault => 'Default';

  @override
  String get settingsServerCustom => 'Custom';

  @override
  String get settingsServerCustomSubtitle => 'Your own server';

  @override
  String get settingsMoreServers => 'More servers';

  @override
  String get settingsServerAddress => 'Server address';

  @override
  String get settingsServerAddressExample =>
      'For example electrum.example.com:50002';

  @override
  String get settingsServerFormatError =>
      'Enter a server address like electrum.example.com:50002 or an https address.';

  @override
  String get importScanQrDescription => 'Scan the QR code shown on your device';

  @override
  String get importFileDescription => 'Load the file your device exported';

  @override
  String get importPasteDescription => 'Paste the key here';

  @override
  String get importPasteHint => 'Paste the public key from your device';

  @override
  String get importKeyLooksGood => 'Looks good';

  @override
  String get importCustomPath => 'Custom';

  @override
  String get importWhereIsQr => 'Where do I find the QR code?';

  @override
  String get scannerKeepInFrame => 'Keep the code in the frame';

  @override
  String get trackAddressPasteHint => 'Paste a Bitcoin address';

  @override
  String get trackAddressWatchOnlyNote =>
      'You can watch this address, but you can\'t send from it.';

  @override
  String get trackAddressHeroTitle => 'Watch a Bitcoin address';

  @override
  String get trackAddressHeroSubtitle =>
      'See its balance and activity in Kute.';

  @override
  String get settingsBackupAndRecovery => 'Backup and recovery';

  @override
  String get settingsBackupAndRecoverySubtitle => 'View your recovery phrase';

  @override
  String get recoveryPhraseCopied =>
      'Recovery phrase copied. The clipboard clears in 60 seconds.';

  @override
  String recoveryPhraseLoadFailed(String walletName) {
    return 'Couldn\'t show the recovery phrase for $walletName. Please try again.';
  }

  @override
  String get recoveryPhraseLoadFailedGeneric =>
      'Couldn\'t load your recovery phrase. Please try again.';

  @override
  String get enterPinToViewRecoveryPhrase =>
      'Enter your PIN to view the recovery phrase';

  @override
  String get recoveryPhraseInvalid =>
      'These words don\'t form a valid recovery phrase. Check each word and try again.';

  @override
  String get recoverWithRecoveryPhrase =>
      'Enter your recovery phrase to bring your wallet back.';

  @override
  String get recoveryPhraseSectionLabel => 'Recovery phrase';

  @override
  String get recoverChoicePasskeyLookupFailed =>
      'Couldn\'t find your wallet. Try again, or log in with your 12 words.';

  @override
  String get recoverChoicePasskeyRestoreFailed =>
      'Couldn\'t open that wallet. Try again, or log in with your 12 words.';

  @override
  String get recoverChoiceNoPasskeyWallet =>
      'No wallet was found. Log in with your 12 words instead.';

  @override
  String passkeyChoiceTitle(String method) {
    return 'Unlock with $method';
  }

  @override
  String get passkeyChoiceTitleNoBiometrics => 'Set up your wallet';

  @override
  String passkeyChoiceSubtitle(String method) {
    return 'Kute uses $method to protect your wallet. There is nothing to write down.';
  }

  @override
  String passkeyChoiceToggle(String method) {
    return 'Use $method';
  }

  @override
  String passkeyChoiceFooter(String account) {
    return 'Your login is saved with your $account. Keep that account and you can get back in on a new phone.';
  }

  @override
  String get passkeyChoiceAppleAccount => 'Apple account';

  @override
  String get passkeyChoiceGoogleAccount => 'Google account';

  @override
  String get passkeyChoiceCancelled => 'Setup cancelled. Nothing was created.';

  @override
  String get passkeyBackupSyncing => 'Syncing your backup…';

  @override
  String get passkeyFinishBackupTitle => 'Finish saving this wallet';

  @override
  String get passkeyFinishBackupSubtitle => 'Saves its name, never your keys';

  @override
  String get passkeyFinishBackupBody =>
      'Confirm with your passkey to save this wallet\'s name, so a new phone can find it. Your keys are never shared.';

  @override
  String get passkeyFinishBackupFailed =>
      'Couldn\'t save this wallet\'s name. Check your connection and try again.';

  @override
  String get passkeyCreateNewTitle => 'No passkey found';

  @override
  String passkeyCreateNewBody(String method) {
    return 'Nothing was created. Create a new passkey for this wallet with $method instead?';
  }

  @override
  String get passkeyCreateNewAction => 'Create a new passkey';

  @override
  String passkeyChoiceFallbackWords(String method) {
    return 'Couldn\'t set up $method. Your wallet was created with recovery words instead.';
  }

  @override
  String get biometricFaceId => 'Face ID';

  @override
  String get biometricTouchId => 'Touch ID';

  @override
  String get biometricFingerprint => 'fingerprint';

  @override
  String get biometricFaceUnlock => 'face unlock';

  @override
  String get confirmationAddressTracked => 'Address added';

  @override
  String get errorCopyCreateWallet =>
      'Couldn\'t create your wallet. Please try again.';

  @override
  String get errorCopySetPin => 'Couldn\'t save your PIN. Please try again.';

  @override
  String get errorCopyUnlock => 'Couldn\'t unlock Kute. Please try again.';

  @override
  String get errorCopyRecoverWallet =>
      'Couldn\'t recover this wallet. Check the words and try again.';

  @override
  String get errorCopyImportWallet =>
      'Couldn\'t add this wallet. Please try again.';

  @override
  String get errorCopyTrackAddress =>
      'Couldn\'t add this address. Please try again.';

  @override
  String get errorCopyReadFile => 'Couldn\'t read that file. Please try again.';

  @override
  String get errorCopyExport =>
      'Couldn\'t build your report. Please try again.';

  @override
  String get errorCopyChangePin =>
      'Couldn\'t update your PIN. Please try again.';

  @override
  String get restoreWriteFailedPlain =>
      'Kute couldn\'t save this wallet on this phone. Nothing was deleted. Try again.';

  @override
  String get swapRouteTemporarilyUnavailable =>
      'This route is temporarily unavailable. Please try again later.';

  @override
  String get pleaseSetUpPINFirst => 'Please set up your PIN first';

  @override
  String connectingToDevice(String device) {
    return 'Connecting to $device...';
  }

  @override
  String get failedToRetrieveWalletData => 'Failed to retrieve wallet data.';

  @override
  String get enterPINOnJadeDevice => 'Enter your PIN on the Jade device...';

  @override
  String get orderCancelled => 'Order cancelled';

  @override
  String get cannotSellTokenUnavailable => 'Cannot sell: token ID unavailable';

  @override
  String soldShares(String shares, String outcome) {
    return 'Sold $shares shares of $outcome';
  }

  @override
  String get loadingAccount => 'Loading your account...';

  @override
  String get outcomeNotAvailable =>
      'This outcome is not available for trading yet.';

  @override
  String orderPlaced(String shares, String outcome) {
    return 'Order placed: $shares shares of $outcome';
  }

  @override
  String get tradingUnavailableRegion =>
      'Trading is restricted in the region your internet connection appears to be in. If this isn\'t where you are, check your VPN settings.';

  @override
  String get ohlcOpen => 'Open: ';

  @override
  String get ohlcHigh => 'High: ';

  @override
  String get ohlcLow => 'Low: ';

  @override
  String get ohlcClose => 'Close: ';

  @override
  String get ok => 'OK';

  @override
  String get betaSurveyTitle => 'Tell us a bit about you';

  @override
  String get betaSurveySubtitle =>
      'This helps us tailor Kute to people like you. Totally optional.';

  @override
  String get betaSurveyGender => 'GENDER';

  @override
  String get betaSurveyMale => 'Male';

  @override
  String get betaSurveyFemale => 'Female';

  @override
  String get betaSurveyAge => 'AGE RANGE';

  @override
  String get betaSurveyContinue => 'Continue';

  @override
  String get betaSurveySkip => 'Skip this step';

  @override
  String cashAppMinPerOrder(String amount) {
    return 'The minimum is $amount per order.';
  }

  @override
  String cashAppMaxPerOrder(String amount) {
    return 'The maximum is $amount per order.';
  }

  @override
  String get cashAppWaitingPayment => 'Waiting for your payment';

  @override
  String get cashAppScanInvoice =>
      'Or scan the invoice with any Lightning wallet.';

  @override
  String get cashAppCopyInvoice => 'Copy invoice';

  @override
  String get cashAppInvoiceCopied => 'Invoice copied';

  @override
  String get cashAppWaitingForApp => 'Waiting for Cash App';

  @override
  String get cashAppOpenAgain => 'Open Cash App again';

  @override
  String get cashAppRefundNote =>
      'If you already paid, the amount will be refunded.';

  @override
  String get cashAppPaymentWindowEnded => 'Payment window ended';

  @override
  String get cashAppPaymentWindowEndedChecking =>
      'Payment window ended. Checking final status.';

  @override
  String get cashAppCheckStatus => 'Check status';

  @override
  String get cashAppCreateNewPurchase => 'Create new purchase';

  @override
  String get cashAppPreviousPurchaseTracked =>
      'The previous purchase stays in Activity. Any payment already sent will still be tracked.';

  @override
  String get cashAppCancelPurchase => 'Cancel purchase';

  @override
  String get cashAppCancelPurchaseTitle => 'Cancel this purchase?';

  @override
  String get cashAppCancelPurchaseBody =>
      'The invoice is removed from Activity and nothing more is expected from it. Only cancel if you have not sent the payment in Cash App. A payment already sent still arrives.';

  @override
  String get cashAppKeepPurchase => 'Keep';

  @override
  String get cashAppPurchaseCancelled => 'Purchase cancelled';

  @override
  String get cashAppInvoice => 'Cash App invoice';

  @override
  String get cashAppBitcoinPurchased => 'Bitcoin purchased';

  @override
  String get cashAppDollarsPurchased => 'Dollars purchased';

  @override
  String coldWalletAddressUnavailable(String name) {
    return 'Could not get a receive address for $name. Try again.';
  }

  @override
  String get openCashApp => 'Open Cash App';

  @override
  String get purchaseProcessing => 'Processing your purchase...';

  @override
  String get purchaseFailed => 'Purchase failed';

  @override
  String get tryAgain => 'Try Again';

  @override
  String get shareLink => 'Share';

  @override
  String get deletePayLink => 'Delete';

  @override
  String get receiveInto => 'Receive into';

  @override
  String get receiveScanOrShareSubtitle =>
      'Scan or share this code to get paid.';

  @override
  String get receiveSyncingWalletCaption =>
      'Syncing your wallet. The address will appear in a moment.';

  @override
  String get receiveBeneficiary => 'Beneficiary';

  @override
  String get receiveFailedToGetRate => 'Failed to get rate';

  @override
  String get receiveNetworkErrorTapToRetry => 'Network error. Tap to retry.';

  @override
  String get receiveUsdcWalletNotReady =>
      'Your Predictions account is still setting up. Try again in a moment.';

  @override
  String get receiveConnectionFailed => 'Connection failed.';

  @override
  String get receiveAuthenticationFailed => 'Authentication failed.';

  @override
  String get receiveFailedToVerifyAddressOnJade =>
      'Failed to verify address on Jade.';

  @override
  String get receivePickANewHandle =>
      'Pick a new handle people will use to pay you.';

  @override
  String get receiveQrFormatUnified => 'Unified';

  @override
  String get receiveQrFormatBitcoinOnly => 'Bitcoin only';

  @override
  String get receiveQrFormatLightningOnly => 'Lightning only';

  @override
  String get receiveQrCodeLabel => 'QR Code';

  @override
  String get receiveCopyAndPaste => 'Copy & Paste';

  @override
  String get receiveSigningCancelledOrFailed =>
      'Signing was cancelled or failed.';

  @override
  String get receiveVerifyDetailsMatchDevice =>
      'Verify these details match what your device displays.';

  @override
  String receiveSendingBitcoinTo(String amount, String unit, String address) {
    return 'Sending $amount $unit of Bitcoin to $address';
  }

  @override
  String get receiveUsingQrPinUnlockJade =>
      'Using QR PIN? Unlock your Jade here first';

  @override
  String get receiveConnecting => 'Connecting...';

  @override
  String get receiveVerifyOnJadeScreenBeforeConfirming =>
      'Verify the address and amount on your Jade screen before confirming.';

  @override
  String get receiveVerifyOnLedgerScreenBeforeConfirming =>
      'Verify the address and amount on your Ledger screen before confirming.';

  @override
  String get receiveWithdrawalNoBalance =>
      'This withdrawal request has no available balance.';

  @override
  String get receiveLightningWithdrawal => 'Lightning withdrawal';

  @override
  String get receiveWithdrawalLinkAlreadyUsed =>
      'This withdrawal link has already been used.';

  @override
  String get receiveWithdrawalLinkExpired =>
      'This withdrawal link has expired.';

  @override
  String get receiveWithdrawalServiceUnreachable =>
      'Couldn\'t reach the withdrawal service. Check your connection and try again.';

  @override
  String get receiveNoQrCodeFoundInImage => 'No QR code found in that image.';

  @override
  String get receiveCameraUnavailable => 'Camera unavailable';

  @override
  String get receiveProcessing => 'Processing...';

  @override
  String get receiveGallery => 'Gallery';

  @override
  String get walletsSpendingAccountSection => 'Spending account';

  @override
  String get walletsHardwareWalletsSection => 'Hardware wallets';

  @override
  String get walletsWatchAnAddressSection => 'Watch an address';

  @override
  String get walletsBank => 'Bank';

  @override
  String get walletsBankConnectionsComingSoon =>
      'Bank connections. Coming soon.';

  @override
  String get walletsExchange => 'Exchange';

  @override
  String get walletsExchangeImportComingSoon => 'Exchange import. Coming soon.';

  @override
  String get walletsWalletConnect => 'WalletConnect';

  @override
  String get walletsWalletConnectComingSoon => 'WalletConnect. Coming soon.';

  @override
  String get walletsNostrWalletConnect => 'Nostr Wallet Connect';

  @override
  String get walletsNostrWalletConnectComingSoon =>
      'Nostr Wallet Connect. Coming soon.';

  @override
  String get walletsSoon => 'Soon';

  @override
  String walletsCouldntConnectToDevice(String device) {
    return 'We couldn\'t connect to your $device.';
  }

  @override
  String get walletsConnectionFailed => 'Connection failed';

  @override
  String get walletsAuthenticationFailed => 'Authentication failed';

  @override
  String get walletsJadeUnlockExportXpub =>
      'Unlock your Jade and navigate to Options > Wallet > Export Xpub.';

  @override
  String get walletsUsingQrPinUnlockJade =>
      'Using QR PIN? Unlock your Jade here first';

  @override
  String get walletsJadeQrAppearScan =>
      'A QR code will appear on the Jade screen. Tap below to scan it.';

  @override
  String walletsNavigateExportXpubQr(String device) {
    return 'On your $device, navigate to Export Xpub and display the QR code.';
  }

  @override
  String get walletsTapToScanQrFromDevice =>
      'Tap below to scan the QR code from your device.';

  @override
  String get walletsTurnOnJadeBluetoothEnabled =>
      'Turn on your Jade and make sure Bluetooth is enabled.';

  @override
  String get walletsTapConnectEnterPinJade =>
      'Tap below to connect. Enter your PIN when prompted on the Jade.';

  @override
  String get walletsCloseLedgerLiveCompletely =>
      'Close Ledger Live completely on your computer and phone.';

  @override
  String get walletsTurnOnUnlockLedger =>
      'Turn on and unlock your Ledger device.';

  @override
  String get walletsAdvanced => 'Advanced';

  @override
  String get walletsAddressType => 'Address Type';

  @override
  String get walletsAddressTypeHelper =>
      'Most modern wallets use Native SegWit. Only change this if your device tells you to.';

  @override
  String get walletsDerivationPath => 'Derivation Path';

  @override
  String get walletsUsingCustomPathWarning =>
      'Using custom path. Make sure it matches your hardware wallet.';

  @override
  String get walletsConnect => 'Connect';

  @override
  String get walletsImportXpubExplainer =>
      'Connect your device to import its public key. Kute can show balances and receive funds while your keys stay on the device.';

  @override
  String get walletsInvalidKeyHint =>
      'This does not look like a valid public key yet';

  @override
  String get walletsInvalidAddressHint =>
      'This does not look like a valid Bitcoin address yet';

  @override
  String get walletsOtherWaysToImport => 'Other ways to import';

  @override
  String get walletsFixTurnOnJadeUnlockPin =>
      'Turn on your Jade and unlock it with your PIN.';

  @override
  String get walletsFixBluetoothOnBothDevices =>
      'Make sure Bluetooth is on for both devices.';

  @override
  String get walletsFixKeepJadeClose => 'Keep the Jade close to your phone.';

  @override
  String get walletsFixCloseLedgerLive =>
      'Close Ledger Live on your computer and phone.';

  @override
  String get walletsFixUnlockLedgerOpenBitcoinApp =>
      'Unlock your Ledger and open the Bitcoin app.';

  @override
  String get walletsTryAgain => 'Try again';

  @override
  String get walletsSupportedModels => 'Supported models';

  @override
  String walletsExportWalletToFile(String device) {
    return 'On your $device, export your wallet to a file (SD card or storage).';
  }

  @override
  String get walletsTapToImportFile => 'Tap below to import the file.';

  @override
  String get walletsTrackedAddress => 'Tracked address';

  @override
  String get walletsNoRecoveryPhraseStored =>
      'No recovery phrase stored for this wallet.';

  @override
  String get walletsNoAddressStored => 'No address stored for this wallet.';

  @override
  String get walletsSafeToShareViewOnly =>
      'Safe to share. Anyone with this can see this wallet\'s balance and history but cannot spend.';

  @override
  String get walletsNoXpubStored => 'No xpub stored for this wallet.';

  @override
  String get walletsXpubSafeToShare =>
      'Safe to share for watch-only apps. Does not grant spending access.';

  @override
  String get accountName => 'Account name';

  @override
  String get walletsCheckingYourDevice => 'Checking your device…';

  @override
  String get walletsNotAvailableOnDevice => 'Not available on this device.';

  @override
  String get walletsNoRecoveryPhraseToManage => 'No recovery phrase to manage.';

  @override
  String get walletsWriteDown12WordsInstead =>
      'You\'ll write down a 12-word recovery phrase instead.';

  @override
  String get walletsShown12WordsWarning =>
      'You\'ll be shown a 12-word recovery phrase. Anyone who has it can access your wallet. Write it down somewhere safe.';

  @override
  String walletsShareCodeEarnDescription(String rate) {
    return 'Share your code and earn up to $rate of what Kute makes from friends you invite.';
  }

  @override
  String get walletsShareCodeEarnDescriptionNoRate =>
      'Share your code and earn a share of what Kute makes from friends you invite.';

  @override
  String walletsShareTextWithLink(String link, String discount) {
    return 'I\'m using Kute. Join with my link and get $discount off Kute fees: $link';
  }

  @override
  String walletsShareTextWithLinkNoDiscount(String link) {
    return 'I\'m using Kute. Join with my link: $link';
  }

  @override
  String walletsShareTextWithCodeNoDiscount(String code) {
    return 'I\'m using Kute. Join with my code $code.';
  }

  @override
  String walletsShareTextWithCode(String code, String discount) {
    return 'I\'m using Kute. Join with my code $code and get $discount off Kute fees.';
  }

  @override
  String walletsConfirmFriendInvite(String discount) {
    return 'Confirm your friend\'s invite to get $discount off Kute fees.';
  }

  @override
  String get walletsConfirmFriendInviteNoDiscount =>
      'Confirm your friend\'s invite.';

  @override
  String walletsEnterFriendCodeDescription(String discount) {
    return 'If a friend invited you, enter their code to get $discount off Kute fees.';
  }

  @override
  String get walletsEnterFriendCodeDescriptionNoDiscount =>
      'If a friend invited you, enter their code.';

  @override
  String get accountInviteFriendsEarnShare =>
      'Invite friends and earn a share of what Kute makes from them.';

  @override
  String get accountCouldntLoadEarnData => 'Couldn\'t load your Earn data';

  @override
  String get accountTryAgain => 'Try again';

  @override
  String get accountCopyLink => 'Copy link';

  @override
  String get accountLinkCopied => 'Link copied';

  @override
  String get accountCodeCopied => 'Code copied';

  @override
  String accountShareTextWithLink(String link, String discount) {
    return 'I\'m using Kute. Join with my link and get $discount off Kute fees: $link';
  }

  @override
  String accountShareTextWithCode(String code, String discount) {
    return 'I\'m using Kute. Join with my code $code and get $discount off Kute fees.';
  }

  @override
  String get accountPendingPayout => 'Pending payout';

  @override
  String get accountPaidToDate => 'Paid to date';

  @override
  String get accountEarnings => 'Earnings';

  @override
  String get accountNotEnoughDataYet => 'Not enough data yet';

  @override
  String accountDaysAbbrev(int days) {
    return '${days}d';
  }

  @override
  String accountRuleEarningsStep(String rate, int count) {
    return '$rate at $count friends';
  }

  @override
  String accountRuleFriendDiscount(String discount) {
    return 'Friends get $discount off Kute fees while they\'re with you.';
  }

  @override
  String referralHeroTitle(String rate) {
    return 'Earn $rate of your friends\' fees';
  }

  @override
  String referralHeroLine(String discount) {
    return 'They get $discount off Kute fees';
  }

  @override
  String get referralShareInvite => 'Share invite';

  @override
  String get referralFriendsJoined => 'Friends joined';

  @override
  String get referralYourRate => 'Your rate';

  @override
  String get referralTopRate => 'You\'re on the top rate';

  @override
  String referralTierFriends(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count friends',
      one: '1 friend',
    );
    return '$_temp0';
  }

  @override
  String get referralStepShare => 'Share your link';

  @override
  String get referralStepShareLine => 'Send your link or code to friends.';

  @override
  String get referralStepJoin => 'They join and trade';

  @override
  String referralStepEarn(String rate) {
    return 'You earn $rate of their fees';
  }

  @override
  String get accountPayments => 'Payments';

  @override
  String get accountYourFriends => 'Your friends';

  @override
  String accountUserNumber(int number) {
    return 'User #$number';
  }

  @override
  String get accountGotAFriendsCode => 'Got a friend\'s code?';

  @override
  String accountEnterFriendCode(String discount) {
    return 'Enter it to give your friend credit and get $discount off Kute fees.';
  }

  @override
  String get accountEnterFriendCodeNoDiscount =>
      'Enter it to give your friend credit.';

  @override
  String get accountCodeHint => 'CODE';

  @override
  String get accountApplyCode => 'Apply code';

  @override
  String accountCodeApplied(String discount) {
    return 'Code applied. You now get $discount off Kute fees.';
  }

  @override
  String get accountCodeAppliedNoDiscount => 'Code applied.';

  @override
  String get accountCodeDoesntExist => 'That code doesn\'t exist.';

  @override
  String get accountFriendCodeAlreadySet =>
      'You already have a friend code set.';

  @override
  String get accountCodeEntryClosed => 'Code entry is closed after 7 days.';

  @override
  String get accountCantUseOwnCode => 'You can\'t use your own code.';

  @override
  String get accountSomethingWentWrong => 'Something went wrong. Try again.';

  @override
  String get accountFollowSystemTheme => 'Follow system theme';

  @override
  String get accountThemeMatchesDevice => 'Theme matches your device';

  @override
  String get accountPreparingExport => 'Preparing export...';

  @override
  String accountLoadingWallet(String walletName) {
    return 'Loading $walletName...';
  }

  @override
  String accountWalletNumber(int number) {
    return 'Wallet $number';
  }

  @override
  String get accountSats => 'Sats';

  @override
  String accountCouldntReachNode(String input) {
    return 'Couldn\'t reach $input. Check the host and port, or pick a preset server.';
  }

  @override
  String get accountWallet => 'Wallet';

  @override
  String get accountHardwareWallets => 'Hardware wallets';

  @override
  String get accountWatchOnly => 'Watch-only';

  @override
  String get accountOpenPositions => 'Open positions';

  @override
  String get accountSpendableBalance => 'Spendable balance';

  @override
  String get betCouldNotLoadTopic =>
      'Could not load this topic. Pull to retry.';

  @override
  String get betNoOpenMarketsInTopic =>
      'No open markets in this topic right now.';

  @override
  String betMinimumBetIs(String amount) {
    return 'Minimum is $amount.';
  }

  @override
  String get betOrderTypeSpot => 'Spot';

  @override
  String get betOrderTypeLimit => 'Limit';

  @override
  String get betLimitPrice => 'Limit price';

  @override
  String betMarketPrice(String price) {
    return 'Market $price';
  }

  @override
  String get betLimitRestsOnBook =>
      'May fill immediately at your price or better. Any unfilled shares stay in Open orders until filled or cancelled.';

  @override
  String betPlaceLimitCta(String price, String amount) {
    return 'Place $amount limit at $price';
  }

  @override
  String betPredictSide(String side, String amount) {
    return 'Place $amount on $side';
  }

  @override
  String betPredictAmount(String amount) {
    return 'Place $amount';
  }

  @override
  String get betPredictionPlaced => 'Prediction placed';

  @override
  String get betCouldNotPlacePrediction => 'Could not place prediction';

  @override
  String get betFundsSafeRetryOrClose =>
      'Your funds are safe. Retry the flow or close. Nothing is stuck.';

  @override
  String get betPlacingOrder => 'Placing order';

  @override
  String get betSendingBitcoin => 'Sending bitcoin';

  @override
  String get betContactingPolymarket => 'Contacting Polymarket';

  @override
  String get betSwitchToSpendingWallet => 'Switch to your spending wallet';

  @override
  String get betAddSpendingWallet => 'Add a spending wallet';

  @override
  String get betSigningOnlyCantPlaceOrders =>
      'Predictions are placed from your spending wallet. Your current account is signing-only and can\'t place orders.';

  @override
  String get betNeedSpendingWallet =>
      'You need a spending wallet to place predictions. Hardware, watch-only and tracked accounts can\'t sign orders.';

  @override
  String get betSwitchWallet => 'Switch wallet';

  @override
  String get betCreateSpendingWallet => 'Create spending wallet';

  @override
  String betYesPrice(String price) {
    return 'Yes $price';
  }

  @override
  String betNoPrice(String price) {
    return 'No $price';
  }

  @override
  String get betPlacingOrderEllipsis => 'Placing order...';

  @override
  String get betCurrentValue => 'Current value';

  @override
  String betPercentChance(String percent) {
    return '$percent% chance';
  }

  @override
  String get betShares => 'Shares';

  @override
  String get betInvested => 'Invested';

  @override
  String betEndsDate(String date) {
    return 'Ends $date';
  }

  @override
  String get betNoHistoryYet => 'No history yet';

  @override
  String get betClosingConditions => 'Closing Conditions';

  @override
  String get betMarketCategory => 'Market';

  @override
  String get betLiveUpper => 'LIVE';

  @override
  String get betVersus => 'vs';

  @override
  String get betEndsIn => 'Ends in';

  @override
  String get betYesChance => 'Yes chance';

  @override
  String get betAwaitingLiquidity => 'Not open yet';

  @override
  String get betNoPricesYet => 'No prices yet';

  @override
  String get betTapMarketToPredict => 'Tap a market to predict';

  @override
  String get betMarketsSuffix => 'markets';

  @override
  String get betNo => 'No';

  @override
  String get betDraw => 'Draw';

  @override
  String get bet24hVolume => '24h Volume';

  @override
  String get betTotalVolume => 'Total volume';

  @override
  String get betLiquidity => 'Liquidity';

  @override
  String get betMarketInfo => 'Market info';

  @override
  String get betLivestream => 'Livestream';

  @override
  String get betAbout => 'About';

  @override
  String get betResolution => 'Resolution';

  @override
  String get betMarketCreated => 'Market created';

  @override
  String get betTradingIsOpen => 'Trading is open';

  @override
  String get betTradingActive => 'Trading active';

  @override
  String get betBuyAndSellShares => 'Buy and sell shares';

  @override
  String get betMarketCloses => 'Market closes';

  @override
  String get betDateTbd => 'Date TBD';

  @override
  String get betWinnersPaid => 'Winners paid \$1.00 per share';

  @override
  String get betGroupMoneyline => 'Winner';

  @override
  String get betGroupSpread => 'Handicap';

  @override
  String get betGroupTotals => 'Over-Under';

  @override
  String get betGroupProps => 'Other predictions';

  @override
  String get betGroupOther => 'Other';

  @override
  String betLimitSellPlaced(String price) {
    return 'Limit sell submitted at $price. Track any unfilled shares in Open orders.';
  }

  @override
  String get betPositionSold => 'Position sold';

  @override
  String get betCouldNotSell => 'Could not sell';

  @override
  String get betSharesSafeRetryOrClose =>
      'Your shares are safe. Retry, or close. Nothing is stuck.';

  @override
  String get betSellAt => 'Sell at';

  @override
  String betSharesCount(String count) {
    return '$count shares';
  }

  @override
  String betAvgNowPrice(String avg, String now) {
    return 'Avg $avg  ·  Now $now';
  }

  @override
  String get betSellingEllipsis => 'Selling...';

  @override
  String betPlaceLimitAtPrice(String price) {
    return 'Sell at $price · limit';
  }

  @override
  String get betPlaceLimit => 'Set a limit price';

  @override
  String get sellNow => 'Sell now';

  @override
  String get betPositionCleared => 'Position cleared';

  @override
  String get predictDustSellError =>
      'No one is buying this outcome anymore. It\'s trading at effectively \$0, so these shares can\'t be sold. Once the market resolves you can clear the position.';

  @override
  String get betAlreadyClaimedRefreshing => 'Already claimed. Refreshing…';

  @override
  String get betClaimNothingHeld =>
      'Already sold or claimed. Nothing is left to claim on this prediction.';

  @override
  String betClaimResultRecording(String amount) {
    return 'Polymarket is still recording this result. Your $amount will be ready to claim in a few minutes.';
  }

  @override
  String get betNoPayout => 'No payout';

  @override
  String betClaimAmount(String amount) {
    return 'Claim $amount';
  }

  @override
  String get betClearPosition => 'Clear position';

  @override
  String get betOpenOrders => 'Open orders';

  @override
  String get betLoadingEllipsis => 'Loading…';

  @override
  String get betNoRestingOrders =>
      'No resting orders.\nLimit orders you place show up here.';

  @override
  String get betCouldNotCancel => 'Could not cancel. Try again.';

  @override
  String get betBuyUpper => 'BUY';

  @override
  String get betSellUpper => 'SELL';

  @override
  String get betOrder => 'Order';

  @override
  String get betLimitPending => 'Limit · pending';

  @override
  String betExecutesAt(String price) {
    return 'Executes at $price';
  }

  @override
  String betBuysWhenPriceDrops(String price) {
    return 'Buys when the price drops to $price';
  }

  @override
  String betBuysWhenPriceReaches(String price) {
    return 'Buys when the price reaches $price';
  }

  @override
  String betSellsWhenPriceRises(String price) {
    return 'Sells when the price rises to $price';
  }

  @override
  String betSellsWhenPriceReaches(String price) {
    return 'Sells when the price reaches $price';
  }

  @override
  String betBuySharesCost(String count, String cost) {
    return 'Buy $count shares · $cost';
  }

  @override
  String betSellSharesCost(String count, String cost) {
    return 'Sell $count shares · $cost';
  }

  @override
  String betPercentFilled(String percent) {
    return '$percent% filled, partially matched';
  }

  @override
  String get betRestingBuyNote =>
      'Resting on the book. It won\'t show in your positions until it fills.';

  @override
  String get betRestingSellNote =>
      'Resting on the book. Your shares stay held until it fills.';

  @override
  String get betRoutingToBitcoinWallet => 'Routing to your Bitcoin wallet…';

  @override
  String betEndsCountdown(String time) {
    return 'ENDS $time';
  }

  @override
  String get depositToPickerTitle => 'Deposit to';

  @override
  String get depositPickHowYouWantToPay => 'Pick how you want to pay.';

  @override
  String get homeNavConversionStarted => 'Conversion started';

  @override
  String get sendBitcoinLightningOrSparkAddressHint =>
      'Bitcoin, Lightning or Spark address';

  @override
  String get sendAutoSwapFromBitcoin => 'From your Bitcoin';

  @override
  String get sendAddressNotIdentified => 'Address not identified';

  @override
  String get sendChooseANetworkFromTheSheetToContinue =>
      'Choose a network from the sheet to continue';

  @override
  String get sendOtherCrypto => 'Other crypto';

  @override
  String sendFeeTimeTotal(String time, String total) {
    return '$time  ·  ₿$total';
  }

  @override
  String get sendWhereShouldTheMoneyLand => 'Where should the money land?';

  @override
  String get sendWalletChangedMidPrepare =>
      'Wallet changed mid-prepare. Tap Try again to rebuild against the current wallet.';

  @override
  String get sendAmountBelowNetworkMinimumOnChain =>
      'This amount is below the network\'s minimum for an on-chain transaction. Try a larger amount or pick a lower fee.';

  @override
  String get sendNotEnoughBalanceCoverFee =>
      'Not enough balance to cover the amount plus the network fee. Lower the amount, or tap 100% to send everything.';

  @override
  String get sendFeeChangedTryAgain =>
      'The network fee changed since you reviewed. Nothing left your wallet. Try again to see the new amount.';

  @override
  String get sendTheDestinationAddressIsInvalid =>
      'The destination address is invalid.';

  @override
  String get sendWalletCantSignLightningDestinationPicker =>
      'This wallet sends on-chain Bitcoin. Switch to your spending wallet to pay Lightning.';

  @override
  String get sendFromPickerTitle => 'Send from';

  @override
  String get sendHowMuchBitcoin => 'How much Bitcoin?';

  @override
  String get sendHowMuch => 'How much?';

  @override
  String get sendWhereShouldItLand => 'Where should it land?';

  @override
  String get sendReview => 'Review';

  @override
  String get sendConfirmTheDetails => 'Confirm the details.';

  @override
  String get sendSign => 'Sign';

  @override
  String get sendSignTheTransactionOnYourDevice =>
      'Sign the transaction on your device.';

  @override
  String get sendCalculatingEllipsis => 'Calculating…';

  @override
  String sendLiveQuoteProvider(String provider) {
    return 'Live quote · $provider';
  }

  @override
  String sendLiveQuoteProviderWithFee(String provider, String fee) {
    return 'Live quote · $provider · $fee fee';
  }

  @override
  String sendAvailableBalanceSubtitle(String balance) {
    return 'Available · $balance';
  }

  @override
  String get sendEstimatedTime => 'Estimated time';

  @override
  String get sendNetworkSpeed => 'Network speed';

  @override
  String sendNeedHaveBalance(String needed, String available) {
    return 'Need ₿$needed · have ₿$available';
  }

  @override
  String get sendAmountTooSmallForOnChainSend =>
      'Amount too small for an on-chain send. Increase the amount.';

  @override
  String get sendAmountBelowNetworkMinimum =>
      'Amount is below the network minimum. Increase the amount.';

  @override
  String get sendDestinationAddressIsInvalid =>
      'Destination address is invalid.';

  @override
  String sendFeeSatsWithFiat(String sats, String fiat) {
    return '$sats sats · $fiat';
  }

  @override
  String get sendRoutingFee => 'Routing fee';

  @override
  String get sendPaymentRequestOnlySupportsLightning =>
      'This payment request only supports Lightning. Switch to a Lightning-capable wallet to pay.';

  @override
  String get sendPasteBitcoinAddress => 'Paste Bitcoin address';

  @override
  String get sendPasteAddressOrLightning => 'Paste address or @lightning';

  @override
  String get sendWalletCantSignLightningOtherNetwork =>
      'This wallet sends on-chain Bitcoin. Switch to your spending wallet to pay Lightning.';

  @override
  String get sendSendingEllipsis => 'Sending…';

  @override
  String get sendFundsLeaveYourWalletImmediately =>
      'Funds leave your wallet immediately';

  @override
  String get sendBuildingUnsignedTransaction =>
      'Building unsigned transaction…';

  @override
  String get sendCouldntPrepareTheTransaction =>
      'Couldn\'t prepare the transaction';

  @override
  String get sendUnknownError => 'Unknown error';

  @override
  String get sendSendFailed => 'Send failed';

  @override
  String get sendReadyToSend => 'Ready to send';

  @override
  String get sendSteps => 'Steps';

  @override
  String get sendProgress => 'Progress';

  @override
  String get sendDontCloseTheAppWhileThisFinishes =>
      'Don\'t close the app while this finishes.';

  @override
  String get activityTracked => 'Tracked';

  @override
  String get activitySignerDevices => 'Signer devices';

  @override
  String get activityNoAccountsMatchAction => 'No accounts match this action.';

  @override
  String get activityUtxos => 'Coins';

  @override
  String get activityBitcoinWaiting => 'Bitcoin waiting';

  @override
  String get activityTapToAddToWallet => 'Tap to add to wallet';

  @override
  String get activityDepositWaiting => 'Deposit waiting';

  @override
  String get activityTapToAddToBalance => 'Tap to add it to your balance';

  @override
  String get activityAddingToBalance => 'Adding to your balance…';

  @override
  String depositStatusConfirming(String current) {
    return 'Confirming · $current of 3';
  }

  @override
  String get depositStatusWaitingFee => 'Waiting for a lower fee';

  @override
  String get depositStatusFailed => 'Couldn\'t add it yet';

  @override
  String get depositAutoAfterConfirmations =>
      'Added automatically, often within minutes and at the latest after 3 confirmations. From the first confirmation you may be able to claim it sooner, for a fee.';

  @override
  String get activityClaimNowAvailable => 'Claim now available';

  @override
  String get depositReasonFeeHigh =>
      'The fee to add this right now is unusually high. It\'s added automatically when it drops, or you can claim it now.';

  @override
  String get depositReasonFailed => 'It couldn\'t be added yet. Try again.';

  @override
  String depositClaimNowFee(String fee) {
    return 'Claim now · $fee fee';
  }

  @override
  String get depositFeeToClaimNow => 'Fee to claim now';

  @override
  String get depositWaitForLowerFee => 'Wait for a lower fee';

  @override
  String depositHomeWaiting(String amount) {
    return '$amount is waiting to be added to your balance';
  }

  @override
  String stepUpReasonClaimDeposit(String fee) {
    return 'Confirm a fee of up to $fee';
  }

  @override
  String get depositClaimFailedTitle => 'Couldn\'t add your bitcoin';

  @override
  String get activityAddToWallet => 'Add to wallet';

  @override
  String get activityArriving => 'Arriving';

  @override
  String activityConfirmationsOfThree(String current) {
    return '$current of 3 confirmations';
  }

  @override
  String activityReadyAfterConfirmations(String current) {
    return '$current of 3 confirmations. Your bitcoin is ready to use by the third, often sooner.';
  }

  @override
  String get activityFeeLimit => 'Fee limit';

  @override
  String activityUpToAmount(String amount) {
    return 'Up to $amount';
  }

  @override
  String get activityFeeQuotedWhenAdded => 'Quoted when you add it';

  @override
  String get activityBitcoinAdded => 'Bitcoin added to your wallet';

  @override
  String get activityBitcoinAddedPending =>
      'It can take a few minutes to show in your balance.';

  @override
  String depositAddFeeAboveLimit(String amount) {
    return 'Adding this bitcoin needs a network fee of $amount, above your limit. Raise the limit under Advanced and try again.';
  }

  @override
  String get receiveMoreOptions => 'More options';

  @override
  String get investingTrailingStop => 'Trailing stop';

  @override
  String get receiveCreateRequest => 'Create request';

  @override
  String get receiveSendUsdcOnPolygonAutoConvert =>
      'Send USDC on Polygon. It converts to bitcoin once it lands.';

  @override
  String get receiveSendUsdcOnPolygon => 'Send USDC on Polygon.';

  @override
  String get receiveBridgedUsdcAccepted =>
      'Bridged USDC (USDC.e) is also accepted.';

  @override
  String get activityChangeOutput => 'Change';

  @override
  String get activityNetworkFee => 'Network fee';

  @override
  String get activityOtherOutputs => 'Others';

  @override
  String get activityNeedsAttention => 'Needs attention';

  @override
  String get activityStatusCode => 'Status code';

  @override
  String get activityNoLongerTracked => 'No longer tracked';

  @override
  String get activityLegacyOrderNote =>
      'Kute no longer supports this provider, so this order is not updated. The details show the last status Kute saw.';

  @override
  String get activityTrackExchange => 'Track this exchange';

  @override
  String get activityViewOnBlockchain => 'View on the blockchain';

  @override
  String get searchIdlePrompt =>
      'Search transactions, Predictions and Investing';

  @override
  String get searchInvestingMarket => 'Investing market';

  @override
  String get searchCryptoMarkets => 'Crypto markets';

  @override
  String get activitySender => 'Sender';

  @override
  String get depositAddFailed =>
      'Couldn\'t add this bitcoin to your wallet. Try again.';

  @override
  String get receiveRequestFailed =>
      'Couldn\'t create the payment request. Try again.';

  @override
  String get receiveDepositAddressFailed =>
      'Couldn\'t create a deposit address. Try again.';

  @override
  String get receiveOtherCoinsSpendingOnly =>
      'Other coins can only arrive in your spending wallet. Switch to it and try again.';

  @override
  String get receiveCoinNetworkUnavailable =>
      'This coin and network are not available for deposits yet. Pick another one.';

  @override
  String get activityStables => 'Stables';

  @override
  String get activityBitcoinWallet => 'Bitcoin wallet';

  @override
  String get activityNoBalancesYet => 'No balances yet';

  @override
  String activityUtxoCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count coins',
      one: '1 coin',
    );
    return '$_temp0';
  }

  @override
  String get activityLiveLine => 'live line';

  @override
  String get activityToday => 'Today';

  @override
  String get activityYesterday => 'Yesterday';

  @override
  String activityRowBought(String name) {
    return 'Bought · $name';
  }

  @override
  String activityRowSold(String name) {
    return 'Sold · $name';
  }

  @override
  String activityRowWon(String name) {
    return 'Won · $name';
  }

  @override
  String activityRowLost(String name) {
    return 'Lost · $name';
  }

  @override
  String activityRowPrediction(String name) {
    return 'Prediction · $name';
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
    return 'Reduced $coin';
  }

  @override
  String activityRowLiquidated(String coin) {
    return 'Liquidated $coin';
  }

  @override
  String activityRowTo(String name) {
    return 'to $name';
  }

  @override
  String activityRowFrom(String name) {
    return 'from $name';
  }

  @override
  String get activityRowDeposit => 'Deposit';

  @override
  String get activityRowWithdraw => 'Withdraw';

  @override
  String get activityNoTransactionsYet => 'No transactions yet';

  @override
  String get activityDollar => 'Dollar';

  @override
  String get activityBlock => 'Block';

  @override
  String get activityTxHash => 'Tx Hash';

  @override
  String get activityOnChain => 'On-chain';

  @override
  String get activityAwaitingDeposit => 'Awaiting Deposit';

  @override
  String get activityDepositReceived => 'Deposit Received';

  @override
  String get activityApproved => 'Approved';

  @override
  String get activityProcessingEllipsis => 'Processing…';

  @override
  String get usdAccountTab => 'Dollars';

  @override
  String activityFromAmount(String amount) {
    return 'from $amount';
  }

  @override
  String get activityUnclaimed => 'Unclaimed';

  @override
  String activitySwapLegs(String from, String to) {
    return '$from → $to';
  }

  @override
  String get activityYourWallet => 'Your wallet';

  @override
  String get activityReference => 'Reference';

  @override
  String get activityDepositNetwork => 'Deposit Network';

  @override
  String get activityReceiveNetwork => 'Receive Network';

  @override
  String get activityWithdrawalAddress => 'Withdrawal Address';

  @override
  String get activityExchangeId => 'Exchange ID';

  @override
  String get activityInvoicePaidByCashApp => 'Invoice paid by Cash App';

  @override
  String get activityDeliveredTo => 'Delivered to';

  @override
  String get activityRefundAddress => 'Refund Address';

  @override
  String get predictionsCryptoMarkets => 'Crypto markets';

  @override
  String get activitySettling => 'Settling';

  @override
  String get activitySettled => 'Settled';

  @override
  String activityAmountProfit(String amount) {
    return '$amount profit';
  }

  @override
  String activityAmountLoss(String amount) {
    return '$amount loss';
  }

  @override
  String get activitySharesLowercase => 'shares';

  @override
  String get activityTrade => 'Trade';

  @override
  String get activityOutcome => 'Outcome';

  @override
  String get activityBacked => 'Predicted';

  @override
  String get activityProfit => 'Profit';

  @override
  String get activityLoss => 'Loss';

  @override
  String get activityValueThen => 'Value then';

  @override
  String get activityChangeSince => 'Change since';

  @override
  String get activityNerdData => 'Nerd data';

  @override
  String activityInputIndex(String index) {
    return 'Input #$index';
  }

  @override
  String activityOutputIndex(String index) {
    return 'Output #$index';
  }

  @override
  String get activityOnChainDeposit => 'On-Chain Deposit';

  @override
  String get predictOrderBookUnavailable => 'Order book unavailable';

  @override
  String predictTradeYes(String price) {
    return 'Trade Yes $price';
  }

  @override
  String predictTradeNo(String price) {
    return 'Trade No $price';
  }

  @override
  String get predictInfoTab => 'Info';

  @override
  String get predictNewsTab => 'News';

  @override
  String get predictEndDate => 'End Date';

  @override
  String get predictTbd => 'TBD';

  @override
  String get predictPayoutPerShare => '\$1.00 / share';

  @override
  String get predictJustNow => 'just now';

  @override
  String predictMinutesAgoShort(String minutes) {
    return '${minutes}m ago';
  }

  @override
  String predictHoursAgoShort(String hours) {
    return '${hours}h ago';
  }

  @override
  String predictDaysAgoShort(String days) {
    return '${days}d ago';
  }

  @override
  String get predictNoCommentsYet => 'No comments yet';

  @override
  String get predictAnonymousUser => 'Anon';

  @override
  String get betPlacedJustNow => 'placed just now';

  @override
  String betPlacedMinutesAgo(int minutes) {
    return 'placed ${minutes}m ago';
  }

  @override
  String betPlacedHoursAgo(int hours) {
    return 'placed ${hours}h ago';
  }

  @override
  String betPlacedDaysAgo(int days) {
    return 'placed ${days}d ago';
  }

  @override
  String get polyChartBought => 'Bought';

  @override
  String polyChartChangePast(String change, String span) {
    return '$change past $span';
  }

  @override
  String get betTbd => 'TBD';

  @override
  String get betClosed => 'Closed';

  @override
  String get betNow => 'Now';

  @override
  String get homeNavPredictionsWalletNotReadyYet =>
      'Predictions wallet not ready yet. Try again in a moment.';

  @override
  String get homeNavPredictionsBalance => 'Predictions balance';

  @override
  String get homeNavMasterFingerprint => 'Master fingerprint';

  @override
  String get homeNavPasteYourHardwareWalletFingerprint =>
      'Paste your hardware wallet\'s 8-character fingerprint. You can find it in your device\'s settings or identity menu.';

  @override
  String get homeNavDerivationPath => 'Derivation path';

  @override
  String get homeNavEnter8HexCharacters => 'Enter 8 hex characters';

  @override
  String get homeNavMustBeExactly8HexCharacters =>
      'Must be exactly 8 hex characters (0-9, a-f)';

  @override
  String get homeNavBankAccount => 'Bank account';

  @override
  String get homeNavPredictionsUnavailableHere =>
      'Predictions unavailable here';

  @override
  String get hwScanningForDevices => 'Scanning for devices...';

  @override
  String get hwNoDevicesFound => 'No devices found';

  @override
  String hwDevicesFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count devices found',
      one: '1 device found',
    );
    return '$_temp0';
  }

  @override
  String hwLookingForDevices(String brand) {
    return 'Looking for $brand devices...';
  }

  @override
  String hwNoBrandDevicesFound(String brand) {
    return 'No $brand devices found';
  }

  @override
  String get hwMakeSureJadeOn =>
      'Make sure your Jade is powered on with Bluetooth enabled.';

  @override
  String get hwMakeSureLedgerUnlocked =>
      'Make sure your Ledger is unlocked with Bluetooth enabled.';

  @override
  String get hwJadeDevice => 'Jade device';

  @override
  String get hwLedgerDevice => 'Ledger device';

  @override
  String get hwUsb => 'USB';

  @override
  String get qrModeAnimated => 'Animated';

  @override
  String get qrModeStatic => 'Static';

  @override
  String get qrSingleCode => 'Single QR code';

  @override
  String qrDensityBytes(int bytes) {
    return 'Density: $bytes bytes';
  }

  @override
  String qrFrameCount(int count) {
    return '$count QR codes';
  }

  @override
  String get milestones => 'Milestones';

  @override
  String get milestoneFirstSatTitle => 'Your first sat';

  @override
  String get milestoneFirstSatSubtitle => 'You received your first bitcoin.';

  @override
  String get milestoneHundredKSatsTitle => '100k sats';

  @override
  String get milestoneHundredKSatsSubtitle =>
      'Your balance passed 100,000 sats.';

  @override
  String get milestoneOneMSatsTitle => '1M sats';

  @override
  String get milestoneOneMSatsSubtitle => 'Your balance passed 1,000,000 sats.';

  @override
  String get milestoneFirstLightningTitle => 'First Lightning payment';

  @override
  String get milestoneFirstLightningSubtitle =>
      'You paid over Lightning for the first time.';

  @override
  String get milestoneFirstSavingsDepositTitle => 'First savings deposit';

  @override
  String get milestoneFirstSavingsDepositSubtitle =>
      'You made your first savings deposit.';

  @override
  String get milestoneFirstPredictionTitle => 'First prediction';

  @override
  String get milestoneFirstPredictionSubtitle =>
      'You made your first prediction.';

  @override
  String get milestoneFirstWinTitle => 'First winning prediction';

  @override
  String get milestoneFirstWinSubtitle => 'Your first prediction paid out.';

  @override
  String get accountYourCode => 'Your code';

  @override
  String get revealYourRecoveryPhrase => 'Reveal your recovery phrase';

  @override
  String get recoveryPhraseTitle => 'Recovery phrase';

  @override
  String get writeTheseDown => 'Write these down';

  @override
  String wordsInOrderWarning(int count) {
    return '$count words in order. Anyone who has them controls your wallet.';
  }

  @override
  String get iHaveWrittenDownMyRecoveryPhrase =>
      'I have written down my recovery phrase.';

  @override
  String get selectWallet => 'Select wallet';

  @override
  String get couldNotLoadRecoveryPhrase =>
      'Could not load your recovery phrase.';

  @override
  String get settingsSupportAndFeedback => 'Support and feedback';

  @override
  String get settingsRateTheApp => 'Rate the app';

  @override
  String get settingsLeaveAReview => 'Leave a review';

  @override
  String get getHelpFromKuteTeam => 'Get help from the Kute team';

  @override
  String get settingsUnlockWithFaceIdOrTouchId =>
      'Unlock with Face ID or Touch ID';

  @override
  String get settingsShareUsageAnalytics => 'Share usage analytics';

  @override
  String get settingsShareUsageAnalyticsSubtitle =>
      'Help improve Kute with data on how you use the app';

  @override
  String get settingsPickLightOrDarkBelow => 'Pick light or dark below';

  @override
  String get settingsReferralProgram => 'Referral program';

  @override
  String get hubReferrals => 'Referrals';

  @override
  String get hubReferralsSubtitle => 'Invite friends';

  @override
  String get hubSupportSubtitle => 'Get help';

  @override
  String get hubSettingsSubtitle => 'Security and more';

  @override
  String get settingsEarnAShareOfFees =>
      'Earn a share of what Kute makes from your friends';

  @override
  String get settingsExportTransactions => 'Export transactions';

  @override
  String get settingsGeneratingReport => 'Generating report';

  @override
  String get settingsDone => 'Done';

  @override
  String get autoLock => 'Auto-lock';

  @override
  String get autoLockImmediately => 'Immediately';

  @override
  String get autoLockAfterOneMinute => 'After 1 minute';

  @override
  String get autoLockAfterFiveMinutes => 'After 5 minutes';

  @override
  String get changePinEnterCurrent => 'Enter your current PIN';

  @override
  String get changePinCreateNew => 'Create a 6-digit PIN';

  @override
  String get changePinConfirmNew => 'Confirm your 6-digit PIN';

  @override
  String get settingsCustomElectrumNode => 'Custom Bitcoin server';

  @override
  String get maximumClaimFee => 'Maximum claim fee';

  @override
  String get maximumClaimFeeExplanation =>
      'Set the most you allow this claim to cost, in sats. This is a fee limit, not a confirmation speed. If the required fee is higher, the claim will stop.';

  @override
  String get depositActionWalletChanged =>
      'The wallet changed. Reopen the deposit to continue.';

  @override
  String get depositActionBusy =>
      'This deposit already has an action in progress.';

  @override
  String get depositActionWalletUnavailable =>
      'The wallet is not ready. Unlock the app, wait a moment and try again.';

  @override
  String get depositActionInvalidDeposit =>
      'This deposit could not be read. Refresh and try again.';

  @override
  String get depositActionImmature =>
      'This deposit is still waiting for confirmations.';

  @override
  String get depositActionRefundInProgress =>
      'This deposit already has a refund in progress.';

  @override
  String get depositActionInvalidFee =>
      'The maximum claim fee must be above zero and less than the deposit.';

  @override
  String get depositAlreadyReceived =>
      'This deposit was already received. Updating your balance.';

  @override
  String get depositNoLongerPending =>
      'This deposit is no longer pending. Refreshing its status.';

  @override
  String claimFeeLastQuote(String sats) {
    return 'Suggested from the last quote of $sats sats, plus some headroom.';
  }

  @override
  String claimFeeQuoteExceedsDeposit(String sats) {
    return 'The last claim quote was $sats sats, which would use up this deposit. You can wait for lower fees or refund it.';
  }

  @override
  String get depositClaimStatusUnknown =>
      'Your claim may have been submitted. Checking the deposit status.';

  @override
  String get confirmationBitcoinSent => 'Bitcoin sent';

  @override
  String confirmationSentToRecipient(String recipient) {
    return 'To $recipient';
  }

  @override
  String get confirmationWalletBackedUp => 'Wallet backed up';

  @override
  String get confirmationPinUpdated => 'PIN updated';

  @override
  String get confirmationWalletRecovered => 'Wallet recovered';

  @override
  String confirmationSentToWallet(String walletName) {
    return 'Sent to $walletName';
  }

  @override
  String confirmationMovedToWallet(String walletName) {
    return 'Moved to $walletName';
  }

  @override
  String confirmationSwappedToWallet(String walletName) {
    return 'Swapped to $walletName';
  }

  @override
  String get confirmationOrderFilled => 'Order filled';

  @override
  String get confirmationWinningsClaimed => 'Winnings claimed';

  @override
  String get guardQuoteRejected =>
      'We couldn\'t verify this transfer, so nothing was sent. Please try again.';

  @override
  String get guardAmountTooSmall =>
      'This transfer would lose too much to fees, so nothing was sent. Try a larger amount.';

  @override
  String get guardQuoteExpired =>
      'This price expired. Check the updated amount and confirm again.';

  @override
  String get guardDepositTermsRejected =>
      'Investing deposits are unavailable right now. Nothing was sent.';

  @override
  String get guardWithdrawDestinationRejected =>
      'This withdrawal address couldn\'t be verified, so nothing was withdrawn.';

  @override
  String get investingAccountNotReady =>
      'Your Investing account isn\'t ready yet. Open Investing once, then try again.';

  @override
  String get invalidRecipientNothingSent =>
      'Invalid recipient address. Nothing was sent.';

  @override
  String get walletSessionUnavailable =>
      'We couldn\'t verify your wallet right now, so nothing was sent. Please try again in a moment.';

  @override
  String get ledgerErrorLocked =>
      'Your Ledger is locked. Unlock it and try again.';

  @override
  String ledgerErrorOpenApp(String app) {
    return 'Open the $app app on your Ledger and try again.';
  }

  @override
  String ledgerErrorInstallApp(String app) {
    return 'Install the $app app on your Ledger with Ledger Live.';
  }

  @override
  String ledgerErrorUpdateApp(String app) {
    return 'Update the $app app on your Ledger with Ledger Live.';
  }

  @override
  String get ledgerErrorRejected =>
      'You rejected the request on your Ledger. Nothing was sent.';

  @override
  String get ledgerErrorDataRejected =>
      'Your Ledger rejected this data. Check the wallet address type or the app settings on your Ledger.';

  @override
  String get ledgerErrorPayloadTooLarge =>
      'This request is too large for your Ledger.';

  @override
  String get ledgerErrorDisconnected =>
      'Your Ledger disconnected before approving. Nothing was sent.';

  @override
  String get ledgerErrorWrongDevice =>
      'This Ledger does not match this account.';

  @override
  String get ledgerErrorWrongSigner =>
      'The signature from your Ledger does not match this account. Nothing was sent.';

  @override
  String get ledgerErrorTimeout =>
      'Your Ledger did not respond in time. Try again.';

  @override
  String get ledgerErrorBusy =>
      'Your Ledger is still handling another request. Finish it first.';

  @override
  String get ledgerErrorPermission =>
      'Allow Bluetooth access for Kute in Settings to connect your Ledger.';

  @override
  String get ledgerErrorUnknown =>
      'Something went wrong with your Ledger. Try again.';

  @override
  String ledgerErrorUnknownCode(String code) {
    return 'Something went wrong with your Ledger (code $code). Try again.';
  }

  @override
  String get ledgerTransportLabel => 'Connect with';

  @override
  String get ledgerMakeSureUnlockedUsb =>
      'Make sure your Ledger is unlocked and connected with a USB cable.';

  @override
  String get ledgerVenueIconsLabel => 'Works with Hyperliquid and Polymarket';

  @override
  String get ledgerConnectTitle => 'Connect Ledger';

  @override
  String get ledgerTabBitcoin => 'Bitcoin';

  @override
  String get ledgerTabInvesting => 'Investing';

  @override
  String get ledgerTabInvestingSemantics => 'Investing, Hyperliquid';

  @override
  String get ledgerTabPredictions => 'Predictions';

  @override
  String get ledgerTabPredictionsSemantics => 'Predictions, Polymarket';

  @override
  String get ledgerEnableInvestingTitle => 'Use this Ledger for investing';

  @override
  String get ledgerPartialLoad => 'Some balances could not load';

  @override
  String get ledgerRetry => 'Retry';

  @override
  String get ledgerBalanceUnavailable => 'Unavailable';

  @override
  String get ledgerInvestCta => 'Connect Ledger to invest';

  @override
  String get ledgerSetupTurnOnCta => 'Turn on investing';

  @override
  String get ledgerSetupTurnedOnTitle => 'Investing turned on';

  @override
  String get ledgerSetupBodyPlain =>
      'Your Ledger can also hold your Investing and Predictions accounts. Confirm it once on the device. After that, every investment and prediction needs your approval there.';

  @override
  String get ledgerSetupStepCheck => 'Check this Ledger';

  @override
  String get ledgerSetupStepConfirm => 'Confirm on Ledger';

  @override
  String get ledgerEnableInvestingBodyPlain =>
      'Confirm once on your Ledger to see Investing and Predictions here. Every action still needs your approval on the device.';

  @override
  String get ledgerTurnOnInvestingFirst =>
      'Turn on investing for this Ledger first.';

  @override
  String get ledgerTransferSubtitlePlain =>
      'Move money between cash and your investing balance.';

  @override
  String get ledgerTransferToInvesting => 'To investing balance';

  @override
  String get ledgerTransferToCash => 'To cash';

  @override
  String get ledgerHlCash => 'Cash';

  @override
  String get ledgerHlInvestingBalance => 'Investing balance';

  @override
  String get ledgerActivityMergedShares => 'Merged shares';

  @override
  String get ledgerActivitySplitShares => 'Split shares';

  @override
  String get ledgerFeeFree => 'Free';

  @override
  String get ledgerFeeRelayerNote =>
      'Kute\'s relayer pays the Polygon network fee. Nothing is taken from this amount.';

  @override
  String get ledgerHowThisWorks => 'How this works';

  @override
  String get ledgerFundIntroLine =>
      'You approve twice on your Ledger. Funds are ready after the network confirms, usually within an hour.';

  @override
  String get ledgerPmFundIntroLine =>
      'You approve twice on your Ledger now, and once more when the bitcoin arrives.';

  @override
  String get ledgerWithdrawIntroLine =>
      'You confirm the receiving address and the withdrawal on your Ledger. Bitcoin arrives after the network confirms.';

  @override
  String get ledgerWithdrawExplainSteps =>
      'Confirm your receiving Bitcoin address and the withdrawal on your Ledger. Moving money out of your investing balance may need one more confirmation.';

  @override
  String get ledgerFundArrivalPlain =>
      'Bitcoin arrives at your Ledger after the network confirms.';

  @override
  String get ledgerFundExplainCashSeparate =>
      'The money lands as cash in your Investing account. Moving it to your investing balance is a separate step.';

  @override
  String get ledgerArrivesAfterNetwork => 'Arrives after the network confirms.';

  @override
  String get ledgerSubmitPendingPlain => 'Sent. We are still confirming it.';

  @override
  String get ledgerFundReviewProvider => 'Provider';

  @override
  String get ledgerPmFundGasTitlePlain => 'Network fees are covered';

  @override
  String get ledgerPmFundGasBodyPlain =>
      'Kute pays the network fee for this step. The conversion fee is shown in the quote before you approve.';

  @override
  String get ledgerPmFundSheetGasPlain =>
      'Kute pays the network fee for this step.';

  @override
  String get ledgerPmWithdrawArrivalBodyPlain =>
      'Bitcoin arrives after the network confirms. This can take up to an hour.';

  @override
  String get ledgerWithdrawSentPlain =>
      'Sent. Arrives after the network confirms.';

  @override
  String ledgerFailureCodeDetail(String code) {
    return 'Ledger code $code';
  }

  @override
  String get ledgerAdvancedTitle => 'Advanced';

  @override
  String get ledgerActivityEmpty => 'No activity yet';

  @override
  String get ledgerSetupStepSave => 'Save the account';

  @override
  String get ledgerSetupCompareAddress =>
      'Compare this address with the one on your Ledger screen. Approve on the device only if they match.';

  @override
  String get ledgerSetupWhyBothApps =>
      'The Bitcoin checks before and after confirm that the same Ledger and passphrase hold both accounts.';

  @override
  String get ledgerFundBalanceLabel => 'Balance';

  @override
  String get ledgerPositionsTitle => 'Positions';

  @override
  String get ledgerInvestingEmpty => 'No investments yet';

  @override
  String get ledgerSideBuy => 'Buy';

  @override
  String get ledgerSideSell => 'Sell';

  @override
  String ledgerOrderSummary(String side, String size, String price) {
    return '$side $size at $price';
  }

  @override
  String get ledgerClaimCta => 'Connect Ledger to claim';

  @override
  String get ledgerSellCta => 'Connect Ledger to sell';

  @override
  String get ledgerPmLegacyReadOnly =>
      'This Predictions account is not supported in Kute yet. You can see it here but not act on it.';

  @override
  String get ledgerPmClaimable => 'Ready to claim';

  @override
  String get polyAwaitingResult => 'Ended · Result in a few minutes';

  @override
  String get polyAwaitingWon => 'You won';

  @override
  String get polyAwaitingLost => 'Ended · Lost';

  @override
  String get polyAwaitingResultSoon => 'Ended · Waiting for the result';

  @override
  String get polyAwaitingWonSoon => 'You won';

  @override
  String polyAwaitingResultInMinutes(int minutes) {
    return 'Ended · Result in about $minutes min';
  }

  @override
  String polyAwaitingResultInHours(int hours) {
    return 'Ended · Result in about $hours h';
  }

  @override
  String get polyAwaitingResultUnderMinute =>
      'Ended · Result in under a minute';

  @override
  String polyAwaitingWonInMinutes(int minutes) {
    return 'You won · Ready to claim in about $minutes min';
  }

  @override
  String polyAwaitingWonInHours(int hours) {
    return 'You won · Ready to claim in about $hours h';
  }

  @override
  String get polyAwaitingWonUnderMinute =>
      'You won · Ready to claim in under a minute';

  @override
  String get ledgerSetupTitle => 'Invest with your Ledger';

  @override
  String get ledgerSetupTryAgainCta => 'Try again';

  @override
  String get ledgerSetupBitcoinOnlyCta => 'Keep Bitcoin only';

  @override
  String get ledgerSetupStepConnecting => 'Connecting to your Ledger';

  @override
  String get ledgerSetupStepOpenBitcoinApp =>
      'Open the Bitcoin app on your Ledger';

  @override
  String get ledgerSetupStepCheckingAccount => 'Checking account';

  @override
  String get ledgerSetupStepOpenEthereumApp =>
      'Open the Ethereum app on your Ledger';

  @override
  String get ledgerSetupStepApproveAddress =>
      'Check the address on your Ledger and approve';

  @override
  String get ledgerSetupStepSaving => 'Saving';

  @override
  String get ledgerAppAuthReason =>
      'Confirm it is you to approve with your Ledger';

  @override
  String get ledgerApprovalConnectTitle => 'Connect your Ledger';

  @override
  String get ledgerApprovalConnectBody =>
      'Choose how your Ledger connects to this phone.';

  @override
  String get ledgerApprovalBluetooth => 'Bluetooth';

  @override
  String get ledgerApprovalUsb => 'USB cable';

  @override
  String get ledgerApprovalScanningTitle => 'Looking for your Ledger';

  @override
  String get ledgerApprovalScanningBody =>
      'Turn on your Ledger, unlock it and keep it close to your phone.';

  @override
  String get ledgerApprovalNoDevices => 'No Ledger found yet';

  @override
  String get ledgerApprovalScanAgain => 'Search again';

  @override
  String get ledgerApprovalConnectingTitle => 'Connecting';

  @override
  String get ledgerApprovalConnectingBody =>
      'Keep your Ledger unlocked and nearby.';

  @override
  String get ledgerUnlockStep => 'Unlock your Ledger';

  @override
  String get ledgerUnlockStepBody =>
      'Enter your PIN on the Ledger, then tap Try again.';

  @override
  String get ledgerOpenAppStep => 'Open the Ethereum app on your Ledger';

  @override
  String get ledgerOpenAppStepBody =>
      'Confirm on your Ledger if it asks to open the app.';

  @override
  String get ledgerOpenAppRetryBody =>
      'Open the Ethereum app on your Ledger, then tap Try again.';

  @override
  String get ledgerInstallAppStep =>
      'Install the Ethereum app on your Ledger with Ledger Live';

  @override
  String get ledgerUpdateAppStep =>
      'Update the Ethereum app on your Ledger with Ledger Live';

  @override
  String get ledgerAppStoreRetryBody => 'When it is done, tap Try again.';

  @override
  String get ledgerCheckingAccountStep => 'Checking account';

  @override
  String get ledgerCheckingAccountBody =>
      'Making sure this Ledger matches this account.';

  @override
  String get ledgerReviewTitle => 'Review';

  @override
  String get ledgerReviewBody =>
      'Check the details. Nothing happens until you approve on your Ledger.';

  @override
  String get ledgerReadableNote =>
      'Your Ledger shows these details. Check they match before you approve.';

  @override
  String get ledgerOpaqueNote =>
      'Your Ledger shows a code, not the details. Check the details here before you approve.';

  @override
  String get ledgerApproveStep => 'Approve on Ledger';

  @override
  String get ledgerApproveStepBody =>
      'Check the request on your Ledger and approve it there.';

  @override
  String get ledgerSubmittingStep => 'Submitting';

  @override
  String get ledgerSubmittingBody =>
      'Your Ledger approved. Sending the request now.';

  @override
  String get ledgerPendingStatus => 'Submitted. Waiting for confirmation.';

  @override
  String get ledgerPendingBody =>
      'You can close this. We keep checking and never send it twice.';

  @override
  String get ledgerCheckStatus => 'Check status';

  @override
  String get ledgerApprovalFailedTitle => 'Not completed';

  @override
  String get ledgerApproveAgain => 'Approve again';

  @override
  String get ledgerApprovalClose => 'Close';

  @override
  String get ledgerRejectedAfterSignature =>
      'You rejected a request on your Ledger. Check your activity before trying again.';

  @override
  String get ledgerDisconnectedAfterSignature =>
      'Your Ledger disconnected after approving. Check your activity before trying again.';

  @override
  String get ledgerErrorCheckActivity =>
      'Something went wrong after your Ledger approved. Check your activity before trying again.';

  @override
  String get ledgerErrorAppAuthDeclined => 'Confirm it is you to continue.';

  @override
  String get ledgerErrorActionBlocked =>
      'This action is not available for Ledger accounts yet.';

  @override
  String get ledgerErrorGeoBlocked =>
      'Investing is restricted in the region your internet connection appears to be in. If this isn\'t where you are, check your VPN settings.';

  @override
  String get ledgerErrorTradingDisabled =>
      'Investing is temporarily unavailable. Try again later.';

  @override
  String get ledgerErrorAccountUnsupported =>
      'This predictions account is not supported in Kute yet.';

  @override
  String get ledgerErrorDetailsChanged =>
      'The details changed. Review again before approving.';

  @override
  String get ledgerErrorNonceRejected =>
      'The request expired before it was accepted. Approve again to retry.';

  @override
  String get ledgerErrorVenueRejected =>
      'The request was not accepted. Nothing changed in your account.';

  @override
  String get ledgerPriceUnavailable => 'Price unavailable';

  @override
  String ledgerAvailableAmount(String amount) {
    return 'Available: $amount';
  }

  @override
  String get ledgerSummaryAction => 'Action';

  @override
  String get ledgerSummaryAmount => 'Amount';

  @override
  String get ledgerSummaryMarket => 'Market';

  @override
  String get ledgerSummaryOutcome => 'Outcome';

  @override
  String get ledgerSummaryShares => 'Shares';

  @override
  String get ledgerSummaryMinProceeds => 'You receive at least';

  @override
  String get ledgerSummaryDestination => 'Destination';

  @override
  String get ledgerSummaryFrom => 'From';

  @override
  String get ledgerSummaryTo => 'To';

  @override
  String get ledgerSummarySide => 'Side';

  @override
  String get ledgerSummarySize => 'Size';

  @override
  String get ledgerSummaryLeverage => 'Leverage';

  @override
  String get ledgerSummaryPriceType => 'Price';

  @override
  String get ledgerSummaryLimitPrice => 'Worst price';

  @override
  String get ledgerSummaryFeeRate => 'Fee rate';

  @override
  String get ledgerSummaryBuilder => 'Fee recipient';

  @override
  String get ledgerSellSlippageNote =>
      'Sells now at the best available price, at most 5% below the current bid.';

  @override
  String get ledgerSellTooSmall => 'This amount is too small to sell.';

  @override
  String get ledgerSold => 'Sold';

  @override
  String get ledgerClaimTitle => 'Claim winnings';

  @override
  String get ledgerClaimSubtitle => 'Each claim is approved on your Ledger.';

  @override
  String get ledgerClaimOneAtATime =>
      'Claims are approved one market at a time.';

  @override
  String get ledgerClaimNotReady =>
      'This result is not final yet. Try again later.';

  @override
  String get ledgerClaimRowSubmitted => 'Submitted';

  @override
  String get ledgerClaimRowPending => 'Waiting';

  @override
  String get ledgerClaimSubmitted =>
      'Claim submitted. Funds arrive after the network confirms.';

  @override
  String get ledgerWithdrawTitle => 'Withdraw to Bitcoin';

  @override
  String get ledgerWithdrawSubtitle =>
      'Sends your predictions cash to your Ledger Bitcoin account.';

  @override
  String get ledgerWithdrawDestination => 'Your Ledger Bitcoin account';

  @override
  String get ledgerWithdrawCta => 'Connect Ledger to withdraw';

  @override
  String get ledgerWithdrawUnwrapFirst =>
      'First make these funds withdrawable. This is a separate approval on your Ledger.';

  @override
  String get ledgerWithdrawUnwrapCta => 'Make funds withdrawable';

  @override
  String get ledgerWithdrawNotEnough =>
      'There is not enough cash in this account for this amount.';

  @override
  String get ledgerUnwrapSummary => 'Make funds withdrawable';

  @override
  String get ledgerUnwrapDone => 'Funds are ready to withdraw';

  @override
  String get ledgerTransferTitle => 'Move funds';

  @override
  String get ledgerMoveCta => 'Connect Ledger to move';

  @override
  String get ledgerTransferDone => 'Funds moved';

  @override
  String get ledgerOpaqueActionsUnavailable =>
      'Investing with a Ledger is not available yet. Your Ledger would show a code instead of the details, so we keep this off for now.';

  @override
  String get depositToTrade => 'Deposit to invest';

  @override
  String get depositToPredict => 'Deposit to predict';

  @override
  String slipDepositIncoming(String amount) {
    return 'Deposit incoming · $amount';
  }

  @override
  String get slipDepositIncomingNote =>
      'Your money is on its way. This button unlocks when it lands.';

  @override
  String get slipOtherOrderPlacingNote =>
      'Your other order is still being placed. You can place this one when it\'s done.';

  @override
  String get betOtherPredictionPlacingNote =>
      'Your other prediction is still being placed. You can place this one when it\'s done.';

  @override
  String get slipDepositAddMore => 'Add more';

  @override
  String get slipDepositFailedNote =>
      'Your deposit didn\'t go through. You can deposit again.';

  @override
  String get ledgerOrderStepsNote =>
      'Your Ledger may ask for up to three approvals: a one time fee approval, the leverage and the order.';

  @override
  String get ledgerOrderMarketPrice => 'Market';

  @override
  String get ledgerOrderTooSmall =>
      'This amount is below the minimum order size.';

  @override
  String get ledgerOrderFilled => 'Filled';

  @override
  String get ledgerOrderPlaced => 'Order placed';

  @override
  String get ledgerOrderCancelled => 'Order cancelled';

  @override
  String get ledgerCancelOrderSummary => 'Cancel order';

  @override
  String get ledgerCancelOrderCta => 'Connect Ledger to cancel';

  @override
  String get ledgerVerifyAddressTitle => 'Check the address on your Ledger';

  @override
  String ledgerVerifyAddressSubtitle(String name) {
    return 'Your bitcoin goes to this address on $name. Approve on your Ledger only if it shows the same address.';
  }

  @override
  String get ledgerVerifyAddressLabel => 'Delivery address';

  @override
  String get ledgerVerifyAddressButton => 'Verify on Ledger';

  @override
  String get ledgerVerifyAddressWaiting =>
      'Check your Ledger. Approve only if the address matches.';

  @override
  String get ledgerVerifyAddressMismatch =>
      'The address on your Ledger does not match. Nothing was bought.';

  @override
  String get ledgerVerifyAddressUnavailable =>
      'This Ledger account cannot show its address. Nothing was bought.';

  @override
  String get ledgerCashAppAddressNotVerified =>
      'Confirm the address on your Ledger to buy with Cash App.';

  @override
  String get routeUnavailableNothingSent =>
      'This transfer isn\'t available right now. Nothing was sent.';

  @override
  String routeAmountTooSmall(String minimum) {
    return 'The minimum for this transfer is $minimum.';
  }

  @override
  String routeAmountTooLarge(String maximum) {
    return 'The maximum for this transfer is $maximum.';
  }

  @override
  String get routeAmountTooSmallGeneric =>
      'This amount is below the minimum for this transfer.';

  @override
  String get routeAmountTooLargeGeneric =>
      'This amount is above the maximum for this transfer.';

  @override
  String get routeAmountLiquidity =>
      'This amount is more than the route can take right now. Try a smaller amount.';

  @override
  String get settlementExpiredNothingSent =>
      'This price expired before anything was sent. Nothing left your account.';

  @override
  String get settlementLedgerExpiredDuringApproval =>
      'The price expired while you approved on your Ledger. Nothing was sent. Review the new price and approve again.';

  @override
  String get settlementRegistering => 'Sent. Registering your transfer.';

  @override
  String get settlementFundingUnknownBody =>
      'We couldn\'t confirm whether your transfer left. We\'re checking and won\'t send it again.';

  @override
  String get withdrawalStillSettlingBody =>
      'Your withdrawal was sent and is still settling. We are tracking it and will not send it again.';

  @override
  String get withdrawalEarlierStillSettlingBody =>
      'An earlier withdrawal is still settling, so nothing new was sent. Try again once it is done.';

  @override
  String get settlementBlockedPending =>
      'A previous transfer on this route is still being checked. Try again once it\'s resolved.';

  @override
  String get settlementQuoteChangedConfirmAgain =>
      'The price changed before anything was sent. Nothing left your account. Confirm again to continue.';

  @override
  String get ledgerFundInvestingTitle => 'Add Bitcoin to Investing';

  @override
  String get ledgerFundInvestingSubtitle => 'From your Ledger';

  @override
  String ledgerFundExplainConfirmations(int count) {
    return 'Your Ledger will ask you to confirm $count times: first the refund address, then the Bitcoin transaction.';
  }

  @override
  String get ledgerFundExplainUnavailable =>
      'The funds cannot be used until the Bitcoin network confirms the transaction. This can take an hour or more.';

  @override
  String get ledgerFundAmountLabel => 'Amount to send';

  @override
  String get ledgerFundConnectCta => 'Connect Ledger to invest';

  @override
  String get ledgerFundApproveCta => 'Approve on Ledger';

  @override
  String get ledgerFundStepConnect =>
      'Connect your Ledger and open the Bitcoin app';

  @override
  String get ledgerFundStepConfirmRefund =>
      'Check the refund address on your Ledger and approve it';

  @override
  String get ledgerFundStepQuote => 'Getting a price';

  @override
  String get ledgerFundStepPrepare => 'Preparing the transaction';

  @override
  String get ledgerFundStepSign =>
      'Check the amount and address on your Ledger and approve';

  @override
  String get ledgerFundStepBroadcast => 'Sending to the Bitcoin network';

  @override
  String get ledgerFundReviewRefund => 'Refund address';

  @override
  String get ledgerFundReviewExpires => 'Price valid for';

  @override
  String ledgerFundReviewSecondsLeft(int seconds) {
    return '$seconds s';
  }

  @override
  String get ledgerFundReviewDeviceNote =>
      'Check that the address and amount on your Ledger match this screen before you approve.';

  @override
  String get ledgerFundSentMessage => 'Bitcoin sent';

  @override
  String get ledgerFundSentDetail => 'Waiting for confirmations.';

  @override
  String get ledgerFundInvalidAmount => 'Enter a valid amount.';

  @override
  String get ledgerFundGenericError =>
      'Something went wrong. Nothing was sent. Try again.';

  @override
  String get ledgerFundQuoteFailed =>
      'We could not get a price. Nothing was sent. Try again.';

  @override
  String get ledgerFundBuildFailed =>
      'We could not prepare this transaction. Nothing was sent.';

  @override
  String get ledgerFundSignedTxMismatch =>
      'The signed transaction does not match what you reviewed. Nothing was sent.';

  @override
  String get ledgerFundAddressMismatch =>
      'The address on your Ledger does not match this account. Nothing was sent.';

  @override
  String get ledgerFundFingerprintMissing =>
      'Import this Ledger again before moving funds with it.';

  @override
  String get ledgerFundRouteUnavailable =>
      'This transfer is not available right now. Nothing was sent.';

  @override
  String get ledgerFundOutcomeUnknown =>
      'We could not confirm whether this was sent. Check your Ledger account before trying again.';

  @override
  String get ledgerWithdrawInvestingTitle => 'Withdraw to Ledger Bitcoin';

  @override
  String get ledgerWithdrawNotAvailableYet =>
      'Withdrawals to your Ledger are not available yet.';

  @override
  String get ledgerWithdrawAmountLabel => 'Amount to withdraw';

  @override
  String get ledgerWithdrawBalanceUnavailable => 'Your balance could not load.';

  @override
  String get ledgerWithdrawExceedsAvailable =>
      'This is more than you have available.';

  @override
  String get ledgerWithdrawConnectCta => 'Connect Ledger to withdraw';

  @override
  String get ledgerWithdrawStepConfirmRecipient =>
      'Check the receiving address on your Ledger and approve it';

  @override
  String get ledgerWithdrawStepSend => 'Approve the transfer on your Ledger';

  @override
  String get ledgerWithdrawReviewSend => 'You withdraw';

  @override
  String get ledgerWithdrawReviewReceive => 'You receive about';

  @override
  String get ledgerWithdrawReviewTo => 'To your Ledger';

  @override
  String get ledgerWithdrawSentMessage => 'Withdrawal sent';

  @override
  String get ledgerPmFundExplainerTitle => 'Add bitcoin to Predictions';

  @override
  String get ledgerPmFundExplainerSubtitle =>
      'Before you start, here is how this works with your Ledger.';

  @override
  String ledgerPmFundApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count approvals on your Ledger',
      one: '1 approval on your Ledger',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmFundApprovalsBody =>
      'First you approve the bitcoin transaction. After it arrives, you approve once more to make the funds available.';

  @override
  String get ledgerPmFundConfirmationsTitle => 'Bitcoin needs confirmations';

  @override
  String get ledgerPmFundConfirmationsBody =>
      'Your bitcoin arrives after the network confirms it. This usually takes 10 to 60 minutes.';

  @override
  String get ledgerPmFundUnavailableTitle => 'Funds are not usable right away';

  @override
  String get ledgerPmFundUnavailableBody =>
      'Until you make them available on your Ledger, the funds cannot be used for predictions.';

  @override
  String get ledgerPmDeployConfirmLabel => 'Create my predictions account';

  @override
  String get ledgerPmDeployConfirmBody =>
      'This Ledger has no predictions account yet. Kute creates one linked to your Ledger. No approval or fee is needed.';

  @override
  String get ledgerPmDeployConfirmHint => 'Tick the box above to continue.';

  @override
  String get ledgerPmExplainerContinue => 'Continue';

  @override
  String get ledgerPmWithdrawExplainerTitle => 'Withdraw to your Ledger';

  @override
  String get ledgerPmWithdrawExplainerSubtitle =>
      'Your available cash is converted to bitcoin and sent to a Ledger address you confirm on the device.';

  @override
  String get ledgerPmWithdrawUnavailable =>
      'Withdrawals to your Ledger are not available yet.';

  @override
  String get ledgerPmWithdrawPositionsTitle => 'Open predictions stay put';

  @override
  String get ledgerPmWithdrawPositionsBody =>
      'Only available cash can be withdrawn. Sell or claim a prediction first to include it.';

  @override
  String ledgerPmWithdrawPositionsOpenBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'You have $count open predictions. They cannot be withdrawn. Sell or claim them first.',
      one:
          'You have 1 open prediction. It cannot be withdrawn. Sell or claim it first.',
    );
    return '$_temp0';
  }

  @override
  String ledgerPmWithdrawApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count approvals on your Ledger',
      one: '1 approval on your Ledger',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmWithdrawApprovalsBody =>
      'If part of your cash is in use for predictions, you first approve releasing it. Then you approve the transfer.';

  @override
  String get ledgerPmWithdrawOpaqueTitle => 'Your Ledger shows a code';

  @override
  String get ledgerPmWithdrawArrivalTitle => 'Arrives after confirmations';

  @override
  String get ledgerPmFundSentHeadline => 'Bitcoin sent';

  @override
  String get ledgerPmFundSentDetail => 'Waiting for confirmations.';

  @override
  String get ledgerPmFundsAvailableHeadline => 'Conversion submitted';

  @override
  String get ledgerPmFundsAvailableDetail =>
      'Your funds are available after the network confirms.';

  @override
  String get ledgerPmWithdrawSentHeadline => 'Withdrawal sent';

  @override
  String get ledgerPmWithdrawSentDetail =>
      'Arrives after Orchestra and the network confirm.';

  @override
  String get ledgerPmFundSheetConfirmations =>
      'Your Ledger asks you to approve twice now: the refund address, then the bitcoin transaction. After the bitcoin arrives, you approve once more to make the funds available.';

  @override
  String get ledgerPmFundSheetUnavailable =>
      'The funds cannot be used for predictions until the bitcoin confirms and you make them available.';

  @override
  String get ledgerPmFundSheetDeploy =>
      'Your predictions account is created first. No approval or fee is needed.';

  @override
  String get ledgerPmFundConnectCta => 'Connect Ledger to continue';

  @override
  String get ledgerPmFundStepPlan => 'Checking your predictions account';

  @override
  String get ledgerPmFundStepQuote =>
      'Check the refund address on your Ledger and approve it. We then get a price.';

  @override
  String get ledgerPmFundReviewAccount => 'Predictions account';

  @override
  String get ledgerPmFundReviewNextStep =>
      'After the bitcoin arrives, make the funds available in Predictions with one more Ledger approval.';

  @override
  String get ledgerPmFundErrorAccountUnsupported =>
      'This predictions account cannot receive funds from your Ledger. Nothing was sent.';

  @override
  String get ledgerPmFundErrorDeployNotConfirmed =>
      'Confirm creating your predictions account first. Nothing was sent.';

  @override
  String get ledgerPmFundErrorAccountPending =>
      'Your predictions account is still being created. Try again in a minute. Nothing was sent.';

  @override
  String get ledgerPmFundErrorAddressNotOwned =>
      'An address did not match this Ledger. Nothing was sent.';

  @override
  String get ledgerPmFundErrorBalanceUnknown =>
      'We could not read your predictions account. Nothing was sent. Try again.';

  @override
  String get ledgerPmMakeAvailableCta => 'Make funds available';

  @override
  String get ledgerPmMakeAvailableTitle => 'Make funds available';

  @override
  String get ledgerPmMakeAvailableSubtitle =>
      'Use the funds that arrived for predictions';

  @override
  String get ledgerPmMakeAvailableTabNote =>
      'Some funds arrived and are not usable for predictions yet.';

  @override
  String get ledgerPmMakeAvailableBody =>
      'Your bitcoin arrived in your predictions account. One more step converts it into the cash predictions use.';

  @override
  String get ledgerPmMakeAvailableApproval =>
      'Your Ledger asks you to approve once. It shows a code, not the details, so check the amount here first.';

  @override
  String get ledgerPmMakeAvailableAmountLabel => 'Amount to make available';

  @override
  String get ledgerPmMakeAvailableNothing =>
      'No arrived funds are waiting to be made available.';

  @override
  String get ledgerPmMakeAvailablePending =>
      'We are still checking this conversion. You do not need to approve it again.';

  @override
  String get settlementOpenLedgerAccount => 'Open Ledger account';

  @override
  String get routePausedBody =>
      'This action is paused for now. Your balances and pending transfers are not affected.';

  @override
  String get stepUpBiometricUnavailable =>
      'Face ID isn\'t available right now. Enter your Kute PIN to continue.';

  @override
  String get stepUpBiometricUnavailableAndroid =>
      'Your fingerprint isn\'t available right now. Enter your Kute PIN to continue.';

  @override
  String get stepUpBiometricChanged =>
      'Face ID changed on this phone. Enter your Kute PIN to continue.';

  @override
  String get stepUpDetailsChanged =>
      'The amount, price or destination changed after you confirmed. Check the details and confirm again.';

  @override
  String get stepUpReviewAgain => 'Review again';

  @override
  String stepUpReasonSend(String amount) {
    return 'Confirm sending $amount';
  }

  @override
  String stepUpReasonBet(String amount) {
    return 'Confirm a $amount prediction';
  }

  @override
  String get stepUpReasonSell => 'Confirm selling your position';

  @override
  String stepUpReasonOrder(String market) {
    return 'Confirm your $market order';
  }

  @override
  String stepUpReasonDeposit(String amount) {
    return 'Confirm your deposit of $amount';
  }

  @override
  String stepUpReasonWithdraw(String amount) {
    return 'Confirm your withdrawal of $amount';
  }

  @override
  String get stepUpReasonRevealSeed => 'Show your recovery phrase';

  @override
  String stepUpReasonSwitchWallet(String name) {
    return 'Switch to $name';
  }

  @override
  String get stepUpReasonRemoveWallet => 'Remove this wallet';

  @override
  String get stepUpReasonBiometrics => 'Change biometric unlock';

  @override
  String get removeWalletNotBackedUpTitle => 'This wallet isn\'t backed up';

  @override
  String get removeWalletNotBackedUpBody =>
      'If you remove it without your 12 words, you can\'t get it back.';

  @override
  String get removeWalletBackUpFirst => 'Back up first';

  @override
  String get removeWalletAnyway => 'Remove anyway';

  @override
  String get pendingIntentExpired =>
      'Your queued order expired. Confirm it again to place it.';

  @override
  String stepUpReasonBuilderOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Confirm your $count portfolio orders',
      one: 'Confirm your portfolio order',
    );
    return '$_temp0';
  }

  @override
  String get builderLegApprovalExpired =>
      'Your approval expired. Place this order again.';

  @override
  String get stepUpApprovalExpired =>
      'Your approval expired. Confirm again to continue.';

  @override
  String get feeUiEstimatedFee => 'Estimated fee';

  @override
  String get feeUiYouReceiveAtLeast => 'You receive at least';

  @override
  String get feeUiShownBeforeYouConfirm => 'Shown before you confirm';

  @override
  String get feeUiIncludedInTheAmountYouReceive =>
      'Included in the amount you receive';

  @override
  String get feeUiEstimateExactFeesShownBeforeYouConfirm =>
      'Estimate. The exact fees are shown before you confirm.';

  @override
  String get feeUiTakenFromTheAmountYouSend =>
      'Taken from the amount you send.';

  @override
  String feeUiKuteFeeWithRate(String rate) {
    return 'Kute fee ($rate)';
  }

  @override
  String feeUiFriendDiscountIncluded(String discount) {
    return 'Includes your $discount friend discount.';
  }

  @override
  String get feeUiUnavailable => 'Unavailable';

  @override
  String get feeUiEnterAnAmount => 'Enter an amount';

  @override
  String get feeUiCalculating => 'Calculating…';

  @override
  String get feeUiUnavailableRetry => 'Unavailable · Retry';

  @override
  String get feeUiTotalUnavailable => 'Total unavailable';

  @override
  String get feeUiExchangeFeeEstimate => 'Exchange fee estimate';

  @override
  String get feeUiKuteFee => 'Kute fee';

  @override
  String get feeUiPolymarketFee => 'Polymarket fee';

  @override
  String get feeUiEstimatedProceedsAfterFees => 'Estimated proceeds after fees';

  @override
  String get feeUiConversionFeeEstimate => 'Conversion fee estimate';

  @override
  String get feeUiBridgeWithdrawalFee => 'Bridge withdrawal fee';

  @override
  String get feeUiNetworkFee => 'Network fee';

  @override
  String get feeUiBitcoinNetworkFee => 'Bitcoin network fee';

  @override
  String get feeUiShownOnLedgerBeforeSigning =>
      'Shown on Ledger before signing';

  @override
  String get feeUiCoveredByRelayer => 'Covered by relayer';

  @override
  String get feeUiPaidFee => 'Paid fee';

  @override
  String get feeUiFeeRebate => 'Fee rebate';

  @override
  String get feeUiPaidTradingFee => 'Paid trading fee';

  @override
  String get feeUiNotReportedInActivity => 'Not reported in activity';

  @override
  String get feeUiProviderQuote => 'Provider quote';

  @override
  String get feeUiEntryHistoryUnavailable => 'Entry history unavailable';

  @override
  String get feeUiEntryCapitalUnavailable => 'Entry capital unavailable';

  @override
  String get feeUiAvailableAfterSelling => 'Available after selling';

  @override
  String get feeUiVsHoldingBitcoin => 'vs holding Bitcoin';

  @override
  String get feeUiPositionVsHoldingBitcoin => 'Position vs holding Bitcoin';

  @override
  String get feeUiEstimatedDailyBitcoinPricesBeforeFees =>
      'Estimated · daily Bitcoin prices · before fees';

  @override
  String get feeUiCurrentPositionDailyEntryBitcoinPricesBeforeFees =>
      'Current position · daily entry Bitcoin prices · before fees';

  @override
  String get feeUiAheadOfHoldingBitcoin => 'Ahead of holding Bitcoin.';

  @override
  String get feeUiBehindHoldingBitcoin => 'Behind holding Bitcoin.';

  @override
  String get feeUiIncludedInTheConversionNetworkFeesAndExchangeRateSpreadMayAlsoApply =>
      'Included in the conversion. Network fees and exchange-rate spread may also apply.';

  @override
  String get feeUiIfFilledAsATakerMakerFeesMayBeLower =>
      'If filled as a taker. Maker fees may be lower.';

  @override
  String get feeUiFinalFeeDependsOnTheFillPrice =>
      'Final fee depends on the fill price.';

  @override
  String get feeUiOnFilledTradeValueFinalFeesMayVaryRebatesAreNotDeducted =>
      'On filled trade value. Final fees may vary; rebates are not deducted.';

  @override
  String get feeUiVenueFeeVariesByMarketKuteFeeShownBelow =>
      'Venue fee varies by market. Kute fee shown below.';

  @override
  String get feeUiIncludesAnyKuteBuilderFee => 'Includes any Kute builder fee.';

  @override
  String get feeUiTransferFee => 'Transfer fee';

  @override
  String get feeUiNotQuotedByVenue => 'Not quoted by venue';

  @override
  String get coinLabelHint => 'Give this a name';

  @override
  String get coinBlockHeight => 'Block height';

  @override
  String get coinsEmptyHint =>
      'Coins show up here once this wallet has synced.';

  @override
  String get coinLabelsLocal =>
      'Labels stay on this device. Your recovery phrase does not restore them.';

  @override
  String get coinLabelInheritedHint =>
      'Leave blank to use the transaction label.';

  @override
  String get coinLabelSaveFailed =>
      'Could not save the label. Please try again.';

  @override
  String get coinAddTransactionLabel => 'Label transaction';

  @override
  String get coinTransactionLabel => 'Transaction label';

  @override
  String get coinDetails => 'Coin details';

  @override
  String get coinAddLabel => 'Label coin';

  @override
  String get coinLabel => 'Coin label';

  @override
  String get coinOutput => 'Output';

  @override
  String get coinSelection => 'Coin selection';

  @override
  String get coinSelectionAutomatic => 'Automatic';

  @override
  String get coinSelectionHelp =>
      'Choose the coins to spend. Leave all unselected for automatic selection.';

  @override
  String get coinSelectionInsufficient =>
      'Selected coins must cover the payment and network fee.';

  @override
  String get feeUiAddFundsToContinue => 'Add funds to continue';

  @override
  String get feeUiPriceUnavailable => 'Price unavailable';

  @override
  String get feeUiEstimateUnavailable => 'Estimate unavailable';

  @override
  String get feeUiVariesByMarket => 'Varies by market';

  @override
  String get feeUiAvailableAfterAccountSetup => 'Available after account setup';

  @override
  String get feeUiChooseALargerAmount => 'Choose a larger amount';

  @override
  String get feeUiShownInCashApp => 'Shown in Cash App';

  @override
  String get feeUiInsufficientBalance => 'Insufficient balance';

  @override
  String get feeUiUpdatingBalance => 'Updating balance';

  @override
  String get feeUiBalanceUnavailable => 'Balance unavailable';

  @override
  String get walletImportedConfirmation => 'Wallet imported';

  @override
  String get errorCopyGeneric => 'Something went wrong. Please try again.';

  @override
  String get errorCopyOffline =>
      'You seem to be offline. Check your connection and try again.';

  @override
  String get errorCopyTimeout => 'That took too long. Please try again.';

  @override
  String get errorCopyLocked => 'Unlock Kute first, then try again.';

  @override
  String get errorCopyBusy =>
      'Your wallet is still syncing. Try again in a moment.';

  @override
  String get errorCopyInsufficientFunds =>
      'Not enough funds to cover this amount and the network fee.';

  @override
  String get errorCopyInvalidInput => 'Check what you entered and try again.';

  @override
  String get sendAmountUnitTitle => 'Amount in';

  @override
  String get sendAmountUnitSubtitle =>
      'Choose the unit you want to type the amount in.';

  @override
  String get sendUnitSats => 'Bitcoin, in sats';

  @override
  String get sendUnitBtc => 'Bitcoin';

  @override
  String get currencyNameUsd => 'US dollar';

  @override
  String get currencyNameEur => 'Euro';

  @override
  String get currencyNameBrl => 'Brazilian real';

  @override
  String get currencyNameGbp => 'British pound';

  @override
  String get currencyNameChf => 'Swiss franc';

  @override
  String get chartToolTrendLine => 'Trend line';

  @override
  String get chartToolLevel => 'Horizontal level';

  @override
  String get chartToolRay => 'Ray';

  @override
  String get chartToolRectangle => 'Rectangle';

  @override
  String get chartToolFibonacci => 'Fibonacci retracement';

  @override
  String get chartToolText => 'Text note';

  @override
  String get chartToolHorizontalRay => 'Horizontal ray';

  @override
  String get chartToolVerticalLine => 'Vertical line';

  @override
  String get chartToolExtendedLine => 'Extended line';

  @override
  String get chartToolParallelChannel => 'Parallel channel';

  @override
  String get chartToolLongPosition => 'Long position';

  @override
  String get chartToolShortPosition => 'Short position';

  @override
  String get chartToolPriceRange => 'Price range';

  @override
  String get chartToolDateRange => 'Date range';

  @override
  String get chartToolDateAndPriceRange => 'Date and price range';

  @override
  String get chartToolsButton => 'Tools';

  @override
  String get chartStyleTitle => 'Chart style';

  @override
  String get hlAdvancedChart => 'Advanced chart';

  @override
  String get optionAdvancedChartSub => 'Drawings and indicators';

  @override
  String get optionAboutMarketSub => 'Stats and order book';

  @override
  String get optionAddMarginSub => 'Further from liquidation';

  @override
  String get optionPositionDetailsSub => 'Size, entry and funding';

  @override
  String optionEndsOn(String date) {
    return 'Ends $date';
  }

  @override
  String optionEndedOn(String date) {
    return 'Ended $date';
  }

  @override
  String get optionHowItResolves => 'How it resolves';

  @override
  String get optionViewMarketSub => 'Chart and odds';

  @override
  String get optionPredictionDetailsSub => 'Shares and price paid';

  @override
  String get optionProtectSellSub => 'Sell at your price';

  @override
  String get chartStyleCandles => 'Candles';

  @override
  String get chartStyleHollow => 'Hollow candles';

  @override
  String get chartStyleBars => 'Bars';

  @override
  String get chartStyleHeikinAshi => 'Heikin Ashi';

  @override
  String get chartStyleLine => 'Line';

  @override
  String get chartStyleArea => 'Area';

  @override
  String get chartStyleBaseline => 'Baseline';

  @override
  String get chartToolGroupLines => 'Lines';

  @override
  String get chartToolGroupShapes => 'Shapes';

  @override
  String get chartToolGroupPositions => 'Positions';

  @override
  String get chartToolGroupMeasure => 'Measure';

  @override
  String get chartToolGroupNotes => 'Notes';

  @override
  String chartHintTapToPlace(String tool) {
    return 'Tap the chart to place: $tool';
  }

  @override
  String chartHintDragToPlace(String tool) {
    return 'Drag on the chart to draw: $tool';
  }

  @override
  String get chartHintAdjust =>
      'Drag a handle to adjust, drag the line to move it.';

  @override
  String get chartHintPickTool => 'Pick a tool, or tap a drawing to edit it.';

  @override
  String get chartMoveOrderTitle => 'Move order';

  @override
  String get chartMoveOrderCta => 'Move order';

  @override
  String chartOrderMoved(String price) {
    return 'Order moved to $price';
  }

  @override
  String get chartOrderMoveFailed =>
      'The order could not be moved. It is still where it was.';

  @override
  String get chartUndo => 'Undo';

  @override
  String get chartRedo => 'Redo';

  @override
  String get chartDelete => 'Delete drawing';

  @override
  String get chartMagnet => 'Snap to candle prices';

  @override
  String get chartNoteHint => 'Add a note to this chart';

  @override
  String get chartEditNote => 'Edit note';

  @override
  String get chartNeutralColor => 'Neutral color';

  @override
  String get chartUpColor => 'Green';

  @override
  String get chartDownColor => 'Red';

  @override
  String get chartHighlightColor => 'Amber';

  @override
  String get chartVolume => 'Volume';

  @override
  String get chartLogScale => 'Log scale';

  @override
  String get chartVwapWindow => 'VWAP across the displayed candles';

  @override
  String get chartIndicators => 'Indicators';

  @override
  String get chartInterval => 'Interval';

  @override
  String get chartIntervalMinute => '1 minute';

  @override
  String get chartIntervalMinuteHint => 'Live moves';

  @override
  String get chartIntervalFiveMinutes => '5 minutes';

  @override
  String get chartIntervalFiveMinutesHint => 'Today\'s swings';

  @override
  String get chartIntervalFifteenMinutes => '15 minutes';

  @override
  String get chartIntervalFifteenMinutesHint => 'The last day';

  @override
  String get chartIntervalHour => '1 hour';

  @override
  String get chartIntervalHourHint => 'The last few days';

  @override
  String get chartIntervalFourHours => '4 hours';

  @override
  String get chartIntervalFourHoursHint => 'The last few weeks';

  @override
  String get chartIntervalDay => '1 day';

  @override
  String get chartIntervalDayHint => 'The last months';

  @override
  String get chartIntervalWeek => '1 week';

  @override
  String get chartIntervalWeekHint => 'The long run';

  @override
  String get chartSelectTool => 'Select and edit drawings';

  @override
  String get chartStopDrawing => 'Stop drawing';

  @override
  String get chartRemoveAllTitle => 'Remove all drawings';

  @override
  String get chartRemoveAllBody =>
      'Every drawing on this chart is removed. Undo brings them back while the chart stays open.';

  @override
  String get chartRemoveAllCta => 'Remove all';

  @override
  String get portfolioPerformanceUnavailable => 'Performance unavailable';

  @override
  String get portfolioStatRealized => 'Realized profits';

  @override
  String get portfolioStatAmountPredicted => 'Amount predicted';

  @override
  String get portfolioStatCount => 'Predictions';

  @override
  String portfolioPredictionEntry(String shares, String price) {
    return '$shares shares at $price';
  }

  @override
  String get ledgerBetReviewTitle => 'Review prediction';

  @override
  String get ledgerBetMaxSpend => 'Maximum spend';

  @override
  String get ledgerBetMinShares => 'Minimum shares before fees';

  @override
  String get ledgerBetWorstPrice => 'Maximum price';

  @override
  String get ledgerBetVerifyCash =>
      'Connect Ledger to verify your Predictions balance and open orders.';

  @override
  String get ledgerBetCashUnavailable =>
      'Your Predictions balance and open orders could not be verified. Try again.';

  @override
  String get ledgerBetInsufficientCash =>
      'This prediction exceeds your available cash. Deposit or make arrived funds available first.';

  @override
  String get ledgerBetPending =>
      'A previous prediction is still being confirmed. Check its status before placing another.';

  @override
  String get ledgerBetSubmitted => 'Prediction submitted';

  @override
  String get ledgerBetDetailsChanged =>
      'The market or account details changed. Review the prediction again.';

  @override
  String get ledgerBetUnavailable =>
      'This Ledger account cannot place predictions yet.';

  @override
  String get ledgerBetCheckStatus => 'Check prediction status';

  @override
  String get chartPriceDelayed => 'Price delayed';

  @override
  String get chartMaxLeverage => 'Maximum leverage';

  @override
  String get chartInstrument => 'Instrument';

  @override
  String get chartYourInvestment => 'Your investment';

  @override
  String get chartBoughtAt => 'Bought at';

  @override
  String get chartSoldAt => 'Sold at';

  @override
  String get chartManage => 'Manage';

  @override
  String get chartPositionSize => 'Position size';

  @override
  String get chartLeverage => 'Leverage';

  @override
  String get chartLiquidationPrice => 'Liquidation price';

  @override
  String get chartYouHold => 'You hold';

  @override
  String polyPosIfReaches(String side) {
    return 'If $side reaches';
  }

  @override
  String get polyPosWorthNow => 'Worth now';

  @override
  String get polyPosWorthThen => 'Worth then';

  @override
  String get polyPosNow => 'Now';

  @override
  String polyPosIfWins(String side) {
    return 'If $side wins';
  }

  @override
  String polyPosSetSellAt(String percent) {
    return 'Set a sell at $percent%';
  }

  @override
  String polyPosSinceBoughtAt(String price) {
    return 'since you bought at $price';
  }

  @override
  String get polyPosDragHint => 'Drag the needle to see what it\'d be worth';

  @override
  String polyPosChangeSince(String percent, String price) {
    return '$percent since $price';
  }

  @override
  String polyPosYourAvg(String price) {
    return 'Your avg $price';
  }

  @override
  String get chartNoData => 'No chart data';

  @override
  String get ledgerBetPrepared =>
      'Spending enabled. Review your prediction to continue.';

  @override
  String get moveAddPredictions => 'Add to Predictions';

  @override
  String get moveAddInvesting => 'Add to Investing';

  @override
  String get moveWithdrawPredictions => 'Withdraw from Predictions';

  @override
  String get moveWithdrawInvesting => 'Withdraw from Investing';

  @override
  String get moveBuyBitcoin => 'Buy bitcoin';

  @override
  String get dollarDeposit => 'Dollars deposit';

  @override
  String get dollarWithdrawal => 'Dollar withdrawal';

  @override
  String get moveSellBitcoin => 'Sell bitcoin';

  @override
  String get moveTransfer => 'Move money';

  @override
  String get moveVerb => 'Move';

  @override
  String get moveToBitcoin => 'Move to Bitcoin';

  @override
  String get moveAdd => 'Add';

  @override
  String get moveWithdraw => 'Withdraw';

  @override
  String get moveBuy => 'Buy';

  @override
  String get moveSell => 'Sell';

  @override
  String get moveFailure =>
      'The move could not be completed. Check its status before trying again.';

  @override
  String get moveInvestingBalance => 'Your Investing balance';

  @override
  String moveAmountArrived(String amount) {
    return '$amount arrived in your Spending account';
  }

  @override
  String moveAmountSentWallet(String amount, String name) {
    return '$amount sent to $name. Waiting for confirmation.';
  }

  @override
  String recoveryCandidateBalance(String amount, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transactions',
      one: '1 transaction',
    );
    return '$amount · $_temp0';
  }

  @override
  String get ledgerBetEnableSpending => 'Allow predictions spending';

  @override
  String get ledgerSummaryContracts => 'Contracts allowed';

  @override
  String get ledgerPmEnableShareTrading => 'Allow selling and claiming';

  @override
  String get feeBitcoinNetwork => 'Bitcoin network';

  @override
  String get feeLightningNetwork => 'Lightning payment';

  @override
  String get feePredictions => 'Prediction trading';

  @override
  String get feeConversion => 'Currency conversion';

  @override
  String get feeApp => 'App fee';

  @override
  String get feeNoHistory => 'No fees in this period';

  @override
  String get feeTotalPaid => 'Total fees';

  @override
  String feeShareOfTotal(String share) {
    return '$share% of total';
  }

  @override
  String feeTransactionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transactions',
      one: '1 transaction',
    );
    return '$_temp0';
  }

  @override
  String chartLastMinutes(int count) {
    return 'Last $count minutes';
  }

  @override
  String get investingMinimumOrderUnknown => 'Below the minimum order size.';

  @override
  String investingMinimumOrder(String amount) {
    return 'Minimum is $amount.';
  }

  @override
  String investingMinimumScaleOrder(String amount) {
    return 'Each order must be at least $amount.';
  }

  @override
  String investingFundingFromBalance(String amount) {
    return '$amount will be taken from your Investing balance.';
  }

  @override
  String get investingThinMarket =>
      'This market is thin right now. You may get a worse price than shown.';

  @override
  String get investingFeeApprovalFailed =>
      'Fee approval was not completed. Please try again.';

  @override
  String get investingFeeSettingsUnavailable =>
      'Investing fee settings could not be verified. Try again.';

  @override
  String get investingViewOrders => 'View orders';

  @override
  String get investingViewPositions => 'View positions';

  @override
  String get investingBought => 'Bought';

  @override
  String get investingSold => 'Sold';

  @override
  String get investingBalanceUpdating =>
      'Your balance will update in a moment.';

  @override
  String get investingNoFillConfirmed => 'No fill confirmed';

  @override
  String get investingPartiallyClosed => 'Partially closed';

  @override
  String get investingPositionClosed => 'Position closed';

  @override
  String get investingAmountClosed => 'Amount closed';

  @override
  String get investingExitPrice => 'Exit price';

  @override
  String get investingProfitBeforeCosts =>
      'Profit / loss (before fees and funding)';

  @override
  String get investingStillOpen => 'Still open';

  @override
  String get investingOrderAccepted => 'Order placed';

  @override
  String get investingCloseOrderAccepted => 'Close order placed';

  @override
  String get investingOrderPendingFill =>
      'Your order was accepted. It may fill over time. You can review or cancel it in Investing.';

  @override
  String get investingCurrentPrice => 'Current price';

  @override
  String get investingInsufficientBalance =>
      'Not enough balance for this trade.';

  @override
  String get investingTradeRejected =>
      'The exchange rejected this request. Review your orders before trying again.';

  @override
  String get investingSubmissionUnknown =>
      'The exchange has not confirmed the result. Check your orders and balance before trying again.';

  @override
  String get betConfirmingWithVenue => 'Confirming with Polymarket…';

  @override
  String get investingConfirmingWithExchange => 'Confirming with the exchange…';

  @override
  String get investingOrderNotPlaced =>
      'This order did not go through. Nothing was placed.';

  @override
  String get investingApprovalExpired =>
      'Approval expired. Review the trade and approve it again.';

  @override
  String investingLeverageCapped(int max) {
    return 'Kute limits leverage to ${max}x in your region.';
  }

  @override
  String get investingMarginMode => 'Margin mode';

  @override
  String get investingCrossMargin => 'Shared balance';

  @override
  String get investingIsolatedMargin => 'Separate balance';

  @override
  String get investingReturnOnInvestment => 'Return on investment';

  @override
  String get investingCollateral => 'Collateral';

  @override
  String get investingFundingPaid => 'Funding paid';

  @override
  String get investingFundingReceived => 'Funding received';

  @override
  String get investingDepositsUnavailable =>
      'Investing deposits are temporarily unavailable';

  @override
  String get investingWithdrawalsUnavailable =>
      'Investing withdrawals are temporarily unavailable';

  @override
  String get betReceiptCost => 'Cost';

  @override
  String get betReceiptPayout => 'Payout if you win';

  @override
  String get betReceiptUpdating => 'Final amounts are updating.';

  @override
  String get betViewPrediction => 'View prediction';

  @override
  String get betSaleProceeds => 'Proceeds before fees';

  @override
  String get betSaleReturn => 'Estimated profit / loss before fees';

  @override
  String get betAddFundsToPredict => 'Add funds to predict';

  @override
  String get betMarketNotReady =>
      'This market is not open yet. Try again in a moment.';

  @override
  String get betSaleNoBuyers =>
      'No one is buying this outcome right now. You can wait or keep your shares.';

  @override
  String get betSaleTooThin =>
      'There are not enough buyers at this price. Try a smaller amount or wait.';

  @override
  String get betSaleBalanceChanged =>
      'Your available shares changed. Refresh your position and review again.';

  @override
  String get betMarketEndedReview =>
      'This market has ended. Refresh your position to see the available actions.';

  @override
  String get betApprovalRefresh =>
      'Your approval could not be verified. Review the action again.';

  @override
  String get betActionNotCompleted =>
      'This action did not complete. Check your balance and activity before trying again.';

  @override
  String get investingPerps => 'Perps';

  @override
  String get investingCrypto => 'Crypto';

  @override
  String get investingSpot => 'Spot';

  @override
  String get investingStocks => 'Stocks';

  @override
  String get investingCommodities => 'Commodities';

  @override
  String get investingIndices => 'Indices';

  @override
  String get investingPrelaunch => 'Pre-launch';

  @override
  String get investingHip3 => 'HIP-3';

  @override
  String get investingKindOwn => 'Spot';

  @override
  String get investingLowLiquidity => 'Low liquidity';

  @override
  String get investingStats => 'Stats';

  @override
  String investingAboutMarket(String name) {
    return 'About $name';
  }

  @override
  String get investingKindLeveraged => 'Perp';

  @override
  String investingSlipHoldingCost(String amount) {
    return 'Holding this costs about $amount a day at the current rate.';
  }

  @override
  String investingSlipHoldingPaid(String amount) {
    return 'At the current rate this position is paid about $amount a day, and that can turn into a cost.';
  }

  @override
  String get investingCancelled => 'Order cancelled';

  @override
  String get investingAllCancelled => 'Orders cancelled';

  @override
  String get investingRecurringStopped => 'Order stopped';

  @override
  String get investingCancelUnconfirmed =>
      'Cancellation is not confirmed. Check your open orders before trying again.';

  @override
  String get investingOrderType => 'Order type';

  @override
  String get investingReference => 'Order reference';

  @override
  String get investingCloseRemainderNote =>
      'Your balance will update in a moment. Check open orders for any remaining close order.';

  @override
  String get betSalePending => 'Sale status pending';

  @override
  String get betSalePendingDetail =>
      'No fill is confirmed yet. Check your positions and open orders before trying again.';

  @override
  String get betClaimUpdating =>
      'Claim confirmed. The credited amount is updating.';

  @override
  String get betClaimAdded => 'Added to your Predictions balance.';

  @override
  String get investingCancellationIncomplete =>
      'Some orders could not be identified. Nothing was cancelled. Refresh your orders and try again.';

  @override
  String get investingOrderCount => 'Orders';

  @override
  String get investingCancellationDetails =>
      'Any amounts already filled remain in your account.';

  @override
  String get betPreviousOrderChecked =>
      'Previous order checked. Review your orders and balance before continuing.';

  @override
  String get walletPortfolioAction => 'Portfolio';

  @override
  String get seeFullPortfolioAndActivity => 'See full portfolio and activity';

  @override
  String get walletActionsWalletChanged =>
      'The wallet changed. Reopen the actions menu to continue.';

  @override
  String get ledgerBuilderReviewEach =>
      'Review each prediction on your Ledger. Setup or an uncertain submission pauses the portfolio.';

  @override
  String get ledgerBuilderCashUnknown =>
      'Connect your Ledger to verify available funds.';

  @override
  String get builderRunPaused =>
      'Portfolio paused. Review the status above before continuing.';

  @override
  String get builderRunReviewRemaining => 'Review remaining predictions';

  @override
  String get builderRunSummary => 'Portfolio submissions';

  @override
  String get builderOrderStatusPending =>
      'Order status pending. Check its status before continuing.';

  @override
  String get investingTwapPending =>
      'Your previous timed order may already be running. New timed orders are blocked until its status is known. Check your Hyperliquid account before continuing.';

  @override
  String get investingTwapPreviouslyAccepted =>
      'The previous timed order was accepted. No new order was sent. Review your account before placing another.';

  @override
  String get investingTwapPreviouslyRejected =>
      'The previous timed order was not accepted. No new order was sent. Review the order before trying again.';

  @override
  String get investingTwapPreviouslyExpired =>
      'The previous timed order\'s window has ended and its result was never confirmed. No new order was sent. Check your Hyperliquid account for fills before placing another.';

  @override
  String get investingTotal => 'Investing total';

  @override
  String get predictionsTotal => 'Predictions total';

  @override
  String investingInOpenOrders(String amount) {
    return '$amount in open orders';
  }

  @override
  String get portfolioTabOpen => 'Open';

  @override
  String get portfolioTabOrders => 'Orders';

  @override
  String get portfolioTabStatistics => 'Statistics';

  @override
  String get portfolioBalanceDollars => 'Dollars';

  @override
  String get portfolioRebalance => 'Rebalance';

  @override
  String get portfolioRebalanceMoving => 'Moving to USDB…';

  @override
  String get portfolioRebalanceMovingMinutes =>
      'Moving to USDB… takes a few minutes';

  @override
  String get portfolioRebalanceHeldOrders => 'Held by open orders';

  @override
  String get portfolioRebalanceHeldMargin =>
      'Kept as margin for open positions';

  @override
  String get portfolioRebalanceBelowMinimum => 'Below the minimum to move';

  @override
  String get portfolioRebalanceNotNow =>
      'Couldn\'t move now. Tap Rebalance to try again.';

  @override
  String get sendMoreThanAvailable => 'That is more than you have available.';

  @override
  String get receiveRequestAmount => 'Request amount';

  @override
  String get sendRecentRecipients => 'Recent';

  @override
  String get sendClipboardAddressFound => 'Address found in clipboard. Use it?';

  @override
  String get useIt => 'Use';

  @override
  String get sendFailedTitle => 'Payment not sent';

  @override
  String get scannerCameraAccessOff =>
      'Camera access is off. Open Settings to allow it.';

  @override
  String get openSettings => 'Open Settings';

  @override
  String get sendChooseAccountFirst =>
      'Choose an available account before sending.';

  @override
  String get sendWaitForFee =>
      'Wait for the network fee, then review the payment.';

  @override
  String get sendFeeEstimateFailed => 'Could not estimate the network fee.';

  @override
  String get lightningInvoiceMemo => 'Payment to a Kute user';

  @override
  String get sendEstimatedNetworkFee => 'Estimated network fee';

  @override
  String get searchInvestmentsHint => 'Search investments';

  @override
  String get searchPredictionsHint => 'Search predictions';

  @override
  String get assetDollars => 'Dollars';

  @override
  String get moveSourceDollarsSubtitle => 'Pay with your Dollars balance';

  @override
  String hwSignKeepDeviceNearby(String device) {
    return 'Keep $device nearby and unlocked.';
  }

  @override
  String get hwSignUnlockJadeTitle => 'Unlock your Jade';

  @override
  String get hwSignUnlockJadeBody => 'Enter your PIN on the device.';

  @override
  String get hwSignReadyTitle => 'Ready to send';

  @override
  String get hwSignReadyBody =>
      'Your device signed it. Nothing leaves your wallet until you send.';

  @override
  String get hwSignSendingTitle => 'Sending your payment';

  @override
  String get hwSignSendingBody =>
      'This takes a few seconds. Keep the app open.';

  @override
  String get usdSendTitle => 'Send dollars';

  @override
  String get usdSendPickCoin =>
      'Pick what they receive. Your dollars are converted on the way out.';

  @override
  String get usdSendAddressHint => 'Paste the recipient address';

  @override
  String usdSendAddressWrongNetwork(String network) {
    return 'That is not a $network address.';
  }

  @override
  String get usdSendRoutesUnavailable =>
      'Destinations are still loading. Try again in a moment.';

  @override
  String get usdSendDestinationsUnavailable =>
      'No destinations available right now. Check your connection and try again.';

  @override
  String usdSendMinimum(String amount) {
    return 'The smallest you can send is $amount.';
  }

  @override
  String get usdSendNotEnough => 'You do not have that many dollars.';

  @override
  String get usdSendFailed => 'Could not send. Your dollars did not move.';

  @override
  String get receiveOneOffTag => 'one payment';

  @override
  String receiveOneOffExpiresIn(String time) {
    return 'Expires in $time';
  }

  @override
  String get receiveOneOffLateDepositRepriced =>
      'Late deposits may get a different price.';

  @override
  String get quotedReceiveWrongCoinWarning =>
      'Wrong coin or network? Your money may be lost.';

  @override
  String get receiveOneOffNewAddress => 'Get a new address';

  @override
  String get usdFlowStepCoin => 'Pick a coin';

  @override
  String get usdSendAmountSubtitle => 'How many dollars are you sending?';

  @override
  String get usdReceiveTitle => 'Receive dollars';

  @override
  String get usdReceivePickCoin =>
      'Pick what is being sent to you. It lands in your dollars.';

  @override
  String get usdReceiveRoutesUnavailable =>
      'Coins are still loading. Try again in a moment.';

  @override
  String get usdReceiveCoinsUnavailable =>
      'No coins available right now. Check your connection and try again.';

  @override
  String get usdReceiveShareStep => 'Share this';

  @override
  String usdReceiveShareSubtitle(String asset, String network) {
    return 'Send only $asset on $network to this address.';
  }

  @override
  String get usdReceiveCreating => 'Setting up your address.';

  @override
  String get receiveAlsoAccepts => 'Also accepts';

  @override
  String receiveAlsoAcceptsMore(int count) {
    return '+$count';
  }

  @override
  String get receiveCoinsLoading =>
      'Coins are still loading. Try again in a moment.';

  @override
  String get receiveAlsoAcceptsSubtitle =>
      'Pick what is being sent to you. It arrives as bitcoin.';

  @override
  String get receivePickNetwork => 'Which network?';

  @override
  String get betAdvancedSale => 'Advanced sale';

  @override
  String get betSaleStatusChecked => 'Sale status checked';

  @override
  String get betSaleStatusCheckedDetail =>
      'Review your positions and open orders to see where the sale landed.';

  @override
  String get betSoldConfirming => 'Sold · confirming';

  @override
  String get betSaleNotMatched =>
      'No buyers were left at your price, so nothing was sold. Your shares are safe.';

  @override
  String get betSaleFailedOnChain =>
      'The sale matched but did not go through on the network. Your shares are still yours.';

  @override
  String betLimitSellPartial(
      String sold, String total, String price, String remaining) {
    return 'Sold $sold of $total shares at $price. $remaining shares are still for sale at your price.';
  }

  @override
  String get betSaleSettlingNote =>
      'Settling on the network. Your balance updates in a moment.';

  @override
  String get betPlacingPrediction => 'Placing prediction…';

  @override
  String get betMatchedConfirming => 'Matched · confirming';

  @override
  String get betSettingUpWallet => 'Setting up your Predictions wallet…';

  @override
  String get betSetupSlow =>
      'Your Predictions account is still being set up. This can take a minute. Try again shortly.';

  @override
  String get betSetupFailed =>
      'Your Predictions account could not finish setting up. Your money is safe. Try again.';

  @override
  String get betVenueBalanceRefused =>
      'Not enough balance or allowance for this market. Your money is safe. Try a smaller amount.';

  @override
  String get betVenueSettling =>
      'Polymarket is still settling an earlier trade on your balance. Your money is safe. Try again in a moment.';

  @override
  String get betDepositStillConverting =>
      'Your deposit is still being made ready to use. Try again in a moment.';

  @override
  String get betPreviousStillPlacing =>
      'Your last prediction is still being placed. Check its status in a moment.';

  @override
  String get betApprovingSpend => 'Approving…';

  @override
  String betBuyPartialMarket(String bought, String total, String price) {
    return 'Bought $bought of $total shares at $price. No more sellers were at your price, so the rest was not bought.';
  }

  @override
  String betSellPartialMarket(String sold, String total, String price) {
    return 'Sold $sold of $total shares at $price. No more buyers were at your price, so the rest was not sold.';
  }

  @override
  String betBuyPartialLimit(String bought, String total, String price) {
    return 'Bought $bought of $total shares at $price. The rest is waiting at your price in Open orders.';
  }

  @override
  String get betBuyNotMatched =>
      'No sellers were left at your price, so nothing was bought. Your money was not spent.';

  @override
  String get betBuyFailedOnChain =>
      'The prediction matched but did not go through on the network. Your money was not spent.';

  @override
  String get sendAlsoSendsTo => 'Also sends to';

  @override
  String get ledgerSellOrderType => 'Order type';

  @override
  String get ledgerSellAdvancedFixedNote =>
      'These terms are fixed. Your Ledger reviews and signs exactly this order.';

  @override
  String get betSharesToSell => 'Shares to sell';

  @override
  String get betPricePerShare => 'Price per share';

  @override
  String get betOrderDuration => 'Duration';

  @override
  String get betUntilCanceled => 'Until canceled';

  @override
  String get advancedFillsNow => 'Fills now';

  @override
  String get advancedRests => 'Rests on the book';

  @override
  String get betLimitOrderFilled => 'Limit order filled';

  @override
  String betLimitBoughtShares(String shares, String outcome, String price) {
    return 'Bought $shares shares of $outcome at $price';
  }

  @override
  String betLimitPriceSteps(String step) {
    return 'Pick a price in steps of $step.';
  }

  @override
  String betLimitPriceRange(String low, String high) {
    return 'Pick a price from $low to $high.';
  }

  @override
  String betLimitMinimumShares(String count) {
    return 'The smallest order here is $count shares.';
  }

  @override
  String betSharesInOpenOrders(String count) {
    return '$count shares in open orders';
  }

  @override
  String betSellFreeShares(String count) {
    return 'Only $count shares are free to sell. The rest are in your open orders.';
  }

  @override
  String get ordersCancelAllTitle => 'Cancel all orders?';

  @override
  String ordersCancelAllBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'This removes $count open orders:',
      one: 'This removes 1 open order:',
    );
    return '$_temp0';
  }

  @override
  String get ordersKeep => 'Keep orders';

  @override
  String get betOrderTypeRow => 'Order type';

  @override
  String get betReservedRow => 'Reserved';

  @override
  String get betProceedsToPredictions => 'To Predictions';

  @override
  String get betYourPosition => 'Your position';

  @override
  String get betAdvancedSaleSellingAll => 'Selling your whole position';

  @override
  String get moveWithdrawDestinationHint =>
      'Pick what lands in your spending account.';

  @override
  String get moveDestDollarsSubtitle => 'Into your Dollars balance';

  @override
  String get moveConversionOngoing => 'Conversion ongoing';

  @override
  String get quotedReceiveExpired =>
      'This address has expired. Do not send another payment. Check Activity if you already paid.';

  @override
  String quotedReceiveExpectedOutput(String amount) {
    return 'Expected to receive $amount';
  }

  @override
  String get quotedReceiveWalletChanged =>
      'Your account changed. Close this and start again.';

  @override
  String get onetimeRefundAddressTitle => 'Return address';

  @override
  String get optionalLabel => 'Optional';

  @override
  String get quotedReceiveReturnsTo => 'Returns to';

  @override
  String activityReturnedTo(String address, String network) {
    return 'Returned to $address on $network';
  }

  @override
  String stepUpReasonWithdrawWithSourceFee(
      String amount, String fee, String total) {
    return 'Confirm withdrawal of $amount, with up to $fee network fee. Maximum debit: $total.';
  }

  @override
  String get errorCopyActivationFeeUnavailable =>
      'Couldn’t check the network activation fee. Try again.';

  @override
  String get errorCopyActivationFeeChanged =>
      'The network activation fee changed. Review this withdrawal again.';

  @override
  String get errorCopyActivationFeeBalanceRequired =>
      'Leave 1 USDC available for the network activation fee, then try again.';

  @override
  String get salProgressPreparing => 'Preparing your answer…';

  @override
  String get salProgressReading => 'Reading your question…';

  @override
  String get salProgressConnecting => 'Connecting the details…';

  @override
  String get salProgressWriting => 'Putting it into words…';

  @override
  String get salProgressChecking => 'Checking the details…';

  @override
  String get receiveOwnRefundAddress =>
      'Use your own wallet address that does not require a memo or tag for refunds.';

  @override
  String get standingDepositsRefund => 'Request refund';

  @override
  String get standingDepositsRefundRequested =>
      'Refund requested. It has not been sent yet.';

  @override
  String get standingDepositsRefundNote =>
      'Return this deposit to an address you control on the source network. Network fees may apply.';

  @override
  String get standingDepositsOperatorRefund =>
      'This deposit needs provider support to return it.';

  @override
  String get standingDepositsUnknownRefund =>
      'Refund status is being checked. Do not submit another request.';

  @override
  String get activityNeedsReturn => 'Needs return';

  @override
  String get activityReturnRequested => 'Return requested';

  @override
  String get betOrderAcceptedPendingFill =>
      'Order accepted. Check your positions and open orders for the fill.';

  @override
  String get betAccountUnavailable =>
      'Could not verify your Predictions account. Refresh Predictions and try again.';

  @override
  String get betConnectionUnavailable =>
      'Could not reach Polymarket. Check your connection and try again.';

  @override
  String get betConnectionSlowNotSent =>
      'Your connection is slow and this order did not go through.';

  @override
  String get betFeesUnavailable =>
      'Could not verify the trading fees. Refresh the estimate and try again.';

  @override
  String get betMarketUnavailable =>
      'This market is not ready to accept this order. Refresh the market and try again.';

  @override
  String get betOrderFormatRejected =>
      'Polymarket rejected the order format. No order was placed.';

  @override
  String get betBuyLiquidityUnavailable =>
      'There are not enough shares available at this price. Try a smaller amount or wait.';

  @override
  String get betSideMismatchStopped =>
      'The order did not match the side you picked, so nothing was placed. Check your pick and try again.';

  @override
  String betBuyFillsUpTo(String amount) {
    return 'Up to $amount fills now at this price. Nothing was bought. Try that amount or less.';
  }

  @override
  String betBuyPriceMoved(String price, String limit) {
    return 'The price moved to $price, past your limit of $limit, so nothing was bought. Try again at the new price.';
  }

  @override
  String betSlipMaxAt(String price) {
    return 'Up to $price a share';
  }

  @override
  String betRetryAtPrice(String price) {
    return 'Retry at $price';
  }

  @override
  String betSellPriceMoved(String price, String limit) {
    return 'The price moved to $price, under your limit of $limit, so nothing was sold. Try again at the new price.';
  }

  @override
  String get walletsInvestingAndPredictions => 'Investing and Predictions';

  @override
  String get walletsEvmKey => 'Investing & Predictions key';

  @override
  String get walletsInvestingAccount => 'Investing account';

  @override
  String get walletsInvestingAccountNote =>
      'Your Investing funds on Hyperliquid live at this address. It is the address of your Investing & Predictions key. Safe to share. It does not give access to your funds.';

  @override
  String get walletsPredictionsWallet => 'Predictions wallet';

  @override
  String get walletsPredictionsWalletNote =>
      'Your Predictions funds live in this smart wallet on Polymarket, controlled by your Investing & Predictions key. Safe to share. It does not give access to your funds.';

  @override
  String get walletsEvmNotSetUp => 'Not set up yet';

  @override
  String get walletsEvmFormatStandard => 'Standard format';

  @override
  String get walletsEvmFormatLegacy => 'Legacy format';

  @override
  String get walletsPrivateKey => 'Private key';

  @override
  String get walletsPrivateKeyWarning =>
      'Anyone with this key controls your Investing and Predictions funds. Never share it.';

  @override
  String get walletsShowPrivateKey => 'Show key';

  @override
  String get walletsPrivateKeyCopied =>
      'Key copied. The clipboard clears in 60 seconds.';

  @override
  String get walletsPrivateKeyUnavailable =>
      'Couldn\'t read this key. Try again.';

  @override
  String get settingsNotifications => 'Notifications';

  @override
  String get settingsNotificationsOn => 'On';

  @override
  String get settingsNotificationsOffTapToTurnOn => 'Off · Tap to turn on';

  @override
  String get settingsNotificationsOffOpenSystemSettings =>
      'Off · Turn on in your device\'s Settings';

  @override
  String get settingsNotificationsSystemSettingsHint =>
      'Turn on notifications for Kute in your device\'s Settings app.';

  @override
  String get buyUnavailableTitle => 'Buy unavailable';

  @override
  String get buyUnavailableBody =>
      'No purchase providers are available at the moment.';

  @override
  String get capabilityComingSoon => 'Coming soon.';

  @override
  String get capabilityRegionRestricted =>
      'This feature is restricted in the region your internet connection appears to be in. If this isn\'t where you are, check your VPN settings.';

  @override
  String get capabilityUpdateRequired =>
      'Update Kute to the latest version to use this feature.';

  @override
  String get capabilityDeviceRestricted =>
      'This feature is not available on this device.';

  @override
  String get capabilityAccountRestricted =>
      'This feature is not available for your account yet.';

  @override
  String get capabilityCountryUnknown =>
      'Unable to verify your region with Kute. Please try again.';

  @override
  String get capabilityPolicyUnavailable =>
      'Unable to check availability with Kute. Please try again.';

  @override
  String get capabilityOfflineGrace =>
      'Kute can\'t be reached right now. This is still available from your last check.';

  @override
  String get capabilityUnavailable =>
      'This feature is currently unavailable in Kute.';

  @override
  String leverageCapExceeded(int maxLeverage) {
    return 'Leverage above ${maxLeverage}x is not available in your region.';
  }

  @override
  String providerRegionRestricted(String provider) {
    return '$provider is restricted in the region your internet connection appears to be in. If this isn\'t where you are, check your VPN settings.';
  }

  @override
  String providerAvailabilityUnknown(String provider) {
    return 'Unable to verify availability with $provider. Please try again.';
  }

  @override
  String get tradingNotAvailableInRegion =>
      'Trading is not available in your region.';

  @override
  String get gateNotAvailableFromConnection =>
      'Not available from this connection';

  @override
  String get gatePredictionsUnavailable => 'Predictions unavailable';

  @override
  String get gateInvestingUnavailable => 'Investing unavailable';

  @override
  String get capabilityRegionTitle => 'Not available in your region';

  @override
  String get capabilityNotAvailableNow => 'Not available right now';

  @override
  String capabilityRegionTitleNamed(String regions) {
    return 'Not available in $regions';
  }

  @override
  String get capabilityRegionCheckVpn =>
      'If this isn\'t where you are, check your VPN settings.';

  @override
  String get checkConnection => 'Check connection';

  @override
  String get gateUnavailableTitle => 'Unavailable';

  @override
  String get ledgerInvestingUnavailable =>
      'Investing with Ledger is currently unavailable.';

  @override
  String get ledgerPredictionsUnavailable =>
      'Predictions with Ledger is currently unavailable.';

  @override
  String get salActionUnavailable => 'That action is not available.';

  @override
  String get salPredictionMarketUnavailable =>
      'This prediction market is unavailable.';

  @override
  String get salMarketUnavailable => 'This market is unavailable.';

  @override
  String get salOpenFromOrder =>
      'Open Ask Sal from the order to use that control.';

  @override
  String get salCouldNotOpenMarket =>
      'Could not open that market. Please try again.';

  @override
  String get sendUnsupportedAddressFormat =>
      'Unsupported or invalid address format';

  @override
  String get errorCopyDepositTermsChanged =>
      'Deposit terms changed. Please try again.';

  @override
  String get errorCopyReusableDepositTermsChanged =>
      'Reusable deposit terms changed. Use a one-time deposit address.';

  @override
  String get errorCopyFeesUnavailable => 'Couldn\'t load fees. Try again.';

  @override
  String get errorCopyWalletNameLength =>
      'Enter a wallet name of up to 60 characters.';

  @override
  String get errorCopyUnsupportedAddressType =>
      'Choose a supported Bitcoin address type.';

  @override
  String get errorCopyInvalidTwelveWords =>
      'Enter a valid 12-word recovery phrase.';

  @override
  String get feeUiEstimatedFees => 'Estimated fees';

  @override
  String get feeUiNetworkActivation => 'Network activation';

  @override
  String get feeUiNetworkActivationUpTo => 'Network activation (up to)';

  @override
  String get feeUiFeeSettingsUnavailable => 'Fee settings unavailable';

  @override
  String get fillExecutionPrice => 'Execution price';

  @override
  String get fillDirection => 'Direction';

  @override
  String get fillId => 'Fill ID';

  @override
  String get ledgerTotalWithdrawal => 'Total withdrawal';

  @override
  String get hlFillLiquidated => 'Position liquidated';

  @override
  String get hlFillBoughtAsset => 'Bought asset';

  @override
  String get hlFillSoldAsset => 'Sold asset';

  @override
  String get hlFillOpened => 'Opened position';

  @override
  String get hlFillClosed => 'Closed position';

  @override
  String get hlFillReversed => 'Reversed position';

  @override
  String get hlFillAdded => 'Added to position';

  @override
  String get hlFillReduced => 'Reduced position';

  @override
  String get hlFillTradeFilled => 'Trade filled';

  @override
  String notificationsNewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count new notifications',
      one: '1 new notification',
    );
    return '$_temp0';
  }

  @override
  String get notificationsSheetTitle => 'Your notifications';

  @override
  String get notificationsLoadFailedRetry =>
      'Could not load notifications. Retry';

  @override
  String get notificationsEmpty =>
      'Settled predictions and closing trades appear here.';

  @override
  String get hlActivityRefreshFailedRetry => 'Could not refresh trades. Retry';

  @override
  String poweredByProvider(String provider) {
    return 'Powered by $provider';
  }

  @override
  String comingSoonWorkingOn(String title) {
    return 'We\'re working hard to bring $title to Kute. Stay tuned!';
  }

  @override
  String pendingDepositArriving(String amount) {
    return '≈ $amount arriving · deposit processing';
  }

  @override
  String pendingWithdrawalLeaving(String amount) {
    return '≈ $amount leaving · withdrawal processing';
  }

  @override
  String get btcPredictPriceToBeat => 'Price to beat';

  @override
  String get liveBadge => 'Live';

  @override
  String get addWalletCreateNew => 'Create New Wallet';

  @override
  String get addWalletCreateNewSubtitle => 'Instant setup for daily spending.';

  @override
  String get addWalletRecover => 'Recover Wallet';

  @override
  String get addWalletRecoverSubtitle => 'Restore using 12/24 seed words.';

  @override
  String get addWalletSeedSignerSubtitle => 'Air-gapped DIY signer';

  @override
  String get addWalletKruxSubtitle => 'Open-source air-gapped signer';

  @override
  String get addWalletOther => 'Other Wallet';

  @override
  String get addWalletOtherSubtitle => 'QR code, file or paste';

  @override
  String get addWalletTrackSubtitle =>
      'Monitor any Bitcoin address (view only).';

  @override
  String addWalletImportDevice(String device) {
    return 'Import $device';
  }

  @override
  String get addWalletImportWallet => 'Import Wallet';

  @override
  String get btcSetupSubtitle =>
      'Create a new wallet or restore one you already have.';

  @override
  String get btcSetupCreateSubtitle =>
      'A separate wallet with a new 12-word recovery phrase.';

  @override
  String get btcSetupRecoverTitle => 'Recover with 12 words';

  @override
  String get btcSetupRecoverSubtitle =>
      'Restore your Bitcoin wallet with its recovery phrase.';

  @override
  String get btcSetupUnlockFirst => 'Unlock Kute before adding a wallet.';

  @override
  String get btcSetupCreateFailed =>
      'Could not create the Bitcoin wallet. Check the name and try again.';

  @override
  String get btcSetupCreateTitle => 'Create Bitcoin wallet';

  @override
  String get btcSetupCreateBody =>
      'Send and receive Bitcoin with a separate 12-word recovery phrase.';

  @override
  String get btcSetupBackupTitle => 'Back up your 12 words';

  @override
  String get btcSetupBackupBody =>
      'Write them down somewhere safe. You need them to recover this wallet.';

  @override
  String get btcSetupCreateOrRecover => 'Create or recover with 12 words';

  @override
  String get kuteTagline01 =>
      'The old system wasn’t built for you. So we built a new one.';

  @override
  String get kuteTagline02 => 'They made money complicated. We made it simple.';

  @override
  String get kuteTagline03 => 'You don’t need permission to build wealth.';

  @override
  String get kuteTagline04 => 'Your money. Your future. Your terms.';

  @override
  String get kuteTagline05 => 'Own a little today. Own your future tomorrow.';

  @override
  String get kuteTagline06 => 'Stop renting your future. Start owning it.';

  @override
  String get kuteTagline07 => 'The future belongs to the people who build it.';

  @override
  String get kuteTagline08 => 'You’re not behind. You’re just getting started.';

  @override
  String get kuteTagline09 => 'Big things start small.';

  @override
  String get kuteTagline10 => 'The hardest part is starting. You already did.';

  @override
  String get kuteTagline11 =>
      'Brighter days aren’t coming on their own. You’re building them.';

  @override
  String get kuteTagline12 =>
      'The best time to start was yesterday. The second best is now.';

  @override
  String get splashTagline => 'Change starts with you';

  @override
  String get shareCodeTitle => 'Invite friends, earn together';

  @override
  String get shareCodeStartUsing => 'Start using Kute';

  @override
  String get shareCodeSettingUp => 'Setting up your code…';

  @override
  String get shareCodeTimedOut =>
      'Your code is being created. You can find it any time in Settings → Referral program.';

  @override
  String get referrerCaptureInvalid =>
      'We couldn\'t verify your invite code. Enter it manually if you have one.';

  @override
  String get referrerCodeNotFound =>
      'We couldn\'t find that code. Double-check with your friend.';

  @override
  String get referrerCodeNetwork =>
      'Couldn\'t verify the code. Check your connection and try again.';

  @override
  String referrerPartnerInvite(String tier) {
    return '$tier partner invite';
  }

  @override
  String get referrerGotCode => 'Got a friend\'s code?';

  @override
  String get referrerCodeAdded => 'Code added';

  @override
  String get referrerAddLater =>
      'You can also add it later from Settings → Referral program (within 7 days).';

  @override
  String get referrerSkip => 'Skip, I don\'t have a code';

  @override
  String get recoverBtcFailed =>
      'Could not recover the Bitcoin wallet. Check the 12 words and try again.';

  @override
  String get recoverOriginalAddressType => 'Original address type';

  @override
  String get recoverOriginalAddressTypeSubtitle =>
      'Choose the type used by the wallet you are restoring.';

  @override
  String recoverAddressesStartWith(String prefix) {
    return 'Addresses start with $prefix';
  }

  @override
  String recoverPasskeyCreated(String date) {
    return 'Created $date';
  }

  @override
  String get recoverFoundOnDevice =>
      'Found on this device. Check the balance looks right before you restore.';

  @override
  String get recoverOlderVersionSection =>
      'From an older version on this phone';

  @override
  String get recoverOlderVersionWallet => 'Wallet from an older version';

  @override
  String get recoverOlderVersionNeedsPin =>
      'Opens with the PIN that version used';

  @override
  String get recoverOlderVersionIcloud => 'Saved in iCloud Keychain';

  @override
  String get recoverOlderVersionEnterPin => 'Enter the PIN that version used';

  @override
  String get recoverOlderVersionFailed => 'This copy couldn\'t be restored.';

  @override
  String get restoreRescueOfferBody =>
      'Copies of your wallets from an older version of Kute are still on this phone. Use them instead of starting over?';

  @override
  String get restoreRescueOfferConfirm => 'Use the saved copies';

  @override
  String recoverConfirmWallet(String wallet) {
    return 'Confirm to open $wallet.';
  }

  @override
  String get btcSetupCreateTitleShort => 'Create new wallet';

  @override
  String get btcSetupWalletNameHint => 'Wallet name';

  @override
  String get salControlUnavailable =>
      'That control is not available on this screen.';

  @override
  String get salChatWith => 'Chat with Sal';

  @override
  String get salUnavailable => 'Sal is unavailable right now.';

  @override
  String get salDisclaimer => 'Factual AI information. Not investment advice.';

  @override
  String get salAskQuestionHint => 'Ask a question';

  @override
  String get salStopResponse => 'Stop response';

  @override
  String get salSendQuestion => 'Send question';

  @override
  String get salPrivateDetailsRemoved => 'Private details removed';

  @override
  String get salPrivateInputBlocked =>
      'Please remove private details such as wallet addresses, recovery phrases, email addresses or personal account amounts, then ask a general question.';

  @override
  String get salAlreadyAccepted =>
      'This question was already accepted. It has not used another question from your daily allowance.';

  @override
  String get salResponseStopped => 'Response stopped.';

  @override
  String get salResponseStoppedEarly => 'Response stopped before completion.';

  @override
  String get salResetNextDaily => 'at the next daily reset';

  @override
  String salResetAt(String time, String day, String month) {
    return 'at $time on $day/$month';
  }

  @override
  String salDailyLimit(String reset) {
    return 'You\'ve used today\'s questions. Your allowance resets $reset. You can still search markets.';
  }

  @override
  String salRetryInMinutes(int minutes) {
    return 'in about $minutes minutes';
  }

  @override
  String get salRetryInAMinute => 'in about a minute';

  @override
  String get salRetryInAMoment => 'in a moment';

  @override
  String salRateLimited(String when) {
    return 'You\'ve reached your question limit for now. Please ask again $when.';
  }

  @override
  String get salCouldNotCompose =>
      'Sorry, I couldn\'t put that together just now. Mind rephrasing?';

  @override
  String get salStubReceiveLightning =>
      'In Kute, tap Receive and select the spending wallet. You can share its Lightning address or QR. To ask for a specific amount, open “More options”, choose “Request a specific amount”, enter the amount and tap “Create request”. Share the request or QR with the sender. A normal Bitcoin, hardware or watch-only account receives on-chain; select the spending wallet to receive over Lightning.';

  @override
  String get salStubReceiveBitcoin =>
      'In Kute, tap Receive and select the account that should receive the Bitcoin. Share its Bitcoin address or QR with the sender. The spending wallet also supports Lightning. A normal Bitcoin account receives directly on-chain.';

  @override
  String get salStubSendBuy =>
      'In Kute, tap Receive to get Bitcoin from another wallet. To buy, tap Purchase on Home and follow the Cash App buying flow. To send, tap Send, select the source account, enter the amount, then scan or paste the recipient in “Send to”. Review the destination and fee, then confirm the payment. Normal Bitcoin accounts send on-chain; the spending wallet also supports Lightning. Opening an Investing position on bitcoin does not put Bitcoin into a wallet.';

  @override
  String get salStubWallets =>
      'Kute has a spending wallet for Bitcoin and Lightning. In Add wallet, “Bitcoin wallet” creates a separate on-chain account with a new 12-word recovery phrase, or recovers an existing phrase. Its backup appears separately in Seeds. Watch-only accounts monitor Bitcoin without storing signing keys. Keep all recovery words private and enter them only in the wallet recovery screen, never in Sal.';

  @override
  String get salStubLimitOrder =>
      'A limit order sets the highest price you will pay when buying or the lowest price you will accept when selling. It may fill partly or remain unfilled if the market does not reach that price.';

  @override
  String get salStubLeverage =>
      'Leverage creates exposure larger than the margin supporting a position. It magnifies gains and losses. Liquidation can occur when the margin no longer meets the market’s maintenance requirement.';

  @override
  String get salStubFunding =>
      'Perpetual contracts have no expiry. Funding payments between long and short positions help keep the contract price near its reference price. The rate and who pays can change.';

  @override
  String get salStubRecoveryPhrase =>
      'A recovery phrase can restore access to a wallet. Anyone who has it may be able to control the wallet. Keep it private and never paste it into Sal or a support chat.';

  @override
  String get salStubApy =>
      'APY describes an annualised return that includes compounding. A displayed rate can change and does not guarantee future returns.';

  @override
  String get salStubPredictionMarket =>
      'A prediction market trades contracts tied to a stated event. The market’s published resolution rules determine the result. Prices reflect trading activity and are not a guarantee of the outcome.';

  @override
  String get salStubStocksPerps =>
      'A stock represents ownership in a company. A perpetual contract is a derivative with no expiry and may involve funding and liquidation risk. A stock-linked perpetual does not give ownership of the company’s shares.';

  @override
  String get salStubOffline =>
      'Sal cannot retrieve current public information right now. Please try again shortly. You can still ask a general question about order types, leverage or prediction markets.';

  @override
  String get salStubLiveUnavailable => 'Live information is unavailable.';

  @override
  String searchNoResultsFor(String query) {
    return 'No results for “$query”';
  }

  @override
  String get searchTypeToSearchMarkets => 'Type to search markets';

  @override
  String get searchMarketsHint => 'Search markets';

  @override
  String get searchYourWallet => 'Search your wallet';

  @override
  String get searchNoMatchingActivity => 'No matching activity';

  @override
  String searchYourPosition(String outcome) {
    return 'Your position · $outcome';
  }

  @override
  String searchMoreWaysToTrade(int count, String ticker) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more ways to trade $ticker',
      one: '1 more way to trade $ticker',
    );
    return '$_temp0';
  }

  @override
  String get searchSearchingMarkets => 'Searching markets…';

  @override
  String get searchFilterAll => 'All';

  @override
  String get searchSearching => 'Searching…';

  @override
  String get salViewMarket => 'View market';

  @override
  String get salPredictionsMarket => 'Predictions market';

  @override
  String get salMarket => 'Market';

  @override
  String get salStockLinkedInvestingMarket => 'Stock-linked Investing market';

  @override
  String get salCryptoInvestingMarket => 'Crypto Investing market';

  @override
  String get salSpotMarket => 'Spot market';

  @override
  String get salStockLinkedSpotMarket => 'Stock-linked spot market';

  @override
  String get salInvestingMarket => 'Investing market';

  @override
  String salSemanticsLabel(String label) {
    return 'Sal. $label';
  }

  @override
  String get salSectionPublicActivity => 'Public activity';

  @override
  String get salMarkPrice => 'Mark price';

  @override
  String get salResolutionRules => 'Resolution rules';

  @override
  String get salStockLinkedDisclaimer =>
      'Stock-linked product, not ownership of the underlying shares.';

  @override
  String salAsOf(String date) {
    return 'As of $date';
  }

  @override
  String get salShowLess => 'Show less';

  @override
  String salShowMore(int count) {
    return 'Show $count more';
  }

  @override
  String salTransactionDate(String date) {
    return 'Transaction: $date';
  }

  @override
  String salDisclosedDate(String date) {
    return 'Disclosed: $date';
  }

  @override
  String get salCouldNotOpenSource => 'Could not open this source.';

  @override
  String get tnPredictionWon => 'Prediction won';

  @override
  String get tnPredictionLost => 'Prediction lost';

  @override
  String get tnPredictionSettled => 'Prediction settled';

  @override
  String get tnPredictionBought => 'Prediction bought';

  @override
  String get tnPredictionSold => 'Prediction sold';

  @override
  String get tnTradeClosedProfit => 'Trade closed in profit';

  @override
  String get tnTradeClosed => 'Trade closed';

  @override
  String get tnClosingFill => 'Closing fill';

  @override
  String get tnSettlementPayout => 'Settlement payout';

  @override
  String get tnPositionCostBasis => 'Position cost basis';

  @override
  String get tnReturnLessCost => 'Return less cost basis';

  @override
  String get tnProfitDetails => 'Profit details';

  @override
  String get tnFeesMayAffect => 'Additional fees may affect net profit';

  @override
  String get tnResult => 'Result';

  @override
  String get tnCheckClaimStatus => 'Open Positions to check claim status';

  @override
  String get tnNetProfit => 'Net profit';

  @override
  String get tnTradingPnl => 'Trading profits';

  @override
  String get tnAllTradingFees => 'All trading fees';

  @override
  String get tnFunding => 'Funding received / paid';

  @override
  String get tnIncludes => 'Includes';

  @override
  String get tnIncludesAllCloses => 'Opening, partial closes and final close';

  @override
  String get tnClosedPnlExchange => 'Closed profits (exchange)';

  @override
  String get tnFillFee => 'Fill fee';

  @override
  String get tnFilledSize => 'Filled size';

  @override
  String get tnFillPrice => 'Fill price';

  @override
  String get tnAccounting => 'Accounting';

  @override
  String get tnSeeTradeHistory => 'See trade history for all fees and funding';

  @override
  String get tnClaimCredited => 'Claim credited';

  @override
  String get tnAverageFillPrice => 'Average fill price';

  @override
  String get tnTransaction => 'Transaction';

  @override
  String get tnFullPosition => 'Full position';

  @override
  String get tnPrediction => 'Prediction';

  @override
  String txValueAtTx(String value, String change) {
    return 'Value at tx: $value  ($change%)';
  }

  @override
  String get txTypeToken => 'Token';

  @override
  String get txTypeOnChainWithdrawal => 'On-Chain Withdrawal';

  @override
  String get txTypeOnChain => 'On-Chain';

  @override
  String get txTypeUnknown => 'Unknown';

  @override
  String get openInvestPlacementFailed => 'Placement failed';

  @override
  String get openInvestUpdatingPosition => 'Updating position…';

  @override
  String get openInvestOpenPredictions => 'Open predictions';

  @override
  String get openInvestPositionsUnavailable => 'Positions unavailable';

  @override
  String get openInvestNoOpenPredictions => 'No open predictions';

  @override
  String get openInvestNoOpenInvestments => 'No open investments';

  @override
  String openInvestHeld(String amount) {
    return '$amount held';
  }

  @override
  String get walletNotFound => 'Wallet not found';

  @override
  String get settingsSupportInfo => 'Support info';

  @override
  String get settingsAppVersion => 'App version';

  @override
  String get settingsAffiliateId => 'User number';

  @override
  String get settingsAffiliateIdNotRegistered => 'Not registered yet';

  @override
  String get feeVendorLightningRouting => 'Lightning routing';

  @override
  String liveSince(String time) {
    return 'since $time';
  }

  @override
  String get jadeBluetoothPermission =>
      'Bluetooth permission denied. Please enable it in Settings.';

  @override
  String get jadeBluetoothOff =>
      'Bluetooth is unavailable. Please turn on Bluetooth and try again.';

  @override
  String get jadeScanFailed => 'Bluetooth scan failed. Please try again.';

  @override
  String get jadeDisconnected =>
      'Jade disconnected. Please reconnect and try again.';

  @override
  String get jadePinAuthFailed =>
      'PIN authentication failed. Please try again.';

  @override
  String get jadeNotConnected => 'Jade not connected or authenticated';

  @override
  String get jadeCancelledOnDevice =>
      'Operation was cancelled on the Jade device.';

  @override
  String get jadeBadParams =>
      'Invalid parameters sent to Jade. Please try again.';

  @override
  String get jadeCommunicationError =>
      'Communication error with Jade. Please reconnect.';

  @override
  String get jadeLocked => 'Jade is not unlocked. Please enter your PIN.';

  @override
  String get jadeWrongPin =>
      'Wrong PIN entered. Note: 3 failed attempts will reset the device.';

  @override
  String get jadeNotAJade =>
      'Device is not a Blockstream Jade. Please check your device.';

  @override
  String get jadeNotFound =>
      'No Jade found. Please check:\n1. Jade is powered on\n2. Bluetooth is enabled on Jade and your phone\n\nTip: You can also use QR Mode to scan your xpub.';

  @override
  String get jadePinServerUnreachable =>
      'Cannot reach PIN server. Check your internet or use QR Mode.';

  @override
  String get jadePinServerEmpty =>
      'PIN server returned an empty response. Check your internet connection or try QR Mode.';

  @override
  String get jadePinServerBlockstream =>
      'Cannot reach Blockstream PIN server. Check your internet connection or use QR Mode instead.';

  @override
  String get betConfirmedAppearing =>
      'Confirmed. Appearing in your predictions…';

  @override
  String get hlDepositArrivedPricesMoved =>
      'Your deposit arrived. Prices moved since you confirmed. Open the order again to place it.';

  @override
  String get hlFundsTimeout => 'Funds didn\'t arrive in time. Try again.';

  @override
  String get betAutofireFundsTimeout =>
      'The prediction couldn\'t be placed automatically. Your money stays available in Dollars, and placing it again uses it first. It should be instant.';

  @override
  String get betAutofireBookUnavailable =>
      'Could not reach Polymarket to place the prediction. Your money stays available in Dollars, and trying again uses it first.';

  @override
  String get moveInvestingDepositsUnavailable =>
      'Investing deposits are temporarily unavailable.';

  @override
  String get movePredictionsWalletNotReady =>
      'Predictions wallet is not ready yet.';

  @override
  String get predictionsUnreachableNothingSent =>
      'Predictions couldn\'t be reached right now. Nothing was sent. Check your connection and try again.';

  @override
  String get moveDepositRouteUnavailable =>
      'This deposit route is temporarily unavailable. Try again later.';

  @override
  String get moveWalletNotReady =>
      'Wallet not ready yet. Try again in a moment.';

  @override
  String get moveSelectCurrency => 'Select currency';

  @override
  String get moveLedgerMakeFundsAvailable =>
      'Open Predictions and choose Make funds available to confirm on your Ledger.';

  @override
  String get moveEstimatedConversionCost => 'Estimated conversion cost';

  @override
  String get moveNotQuoted => 'Not quoted';

  @override
  String get moveCashAppMayCharge => 'Cash App may charge additional fees.';

  @override
  String get moveAvailableCaption => 'available';

  @override
  String moveFeeAbout(String amount) {
    return 'Fee about $amount';
  }

  @override
  String moveActionWithAmount(String action, String amount) {
    return '$action $amount';
  }

  @override
  String moveAmountFrom(String amount, String source) {
    return '$amount from $source';
  }

  @override
  String moveAmountTo(String amount, String destination) {
    return '$amount to $destination';
  }

  @override
  String get moveBankComingSoon => 'Bank transfers are coming soon.';

  @override
  String get moveShownBeforeSigning => 'Shown before signing';

  @override
  String get movePurchaseFee => 'Purchase fee';

  @override
  String get moveAddFunds => 'Add funds';

  @override
  String get moveHintAWallet => 'a wallet';

  @override
  String moveHintTwo(String first, String second) {
    return '$first or $second';
  }

  @override
  String moveHintFrom(String list) {
    return 'Pick where the money comes from: $list.';
  }

  @override
  String get moveBuyFrom => 'Buy from';

  @override
  String get moveMoveFrom => 'Move from';

  @override
  String get moveMoveTo => 'Move to';

  @override
  String get moveSelectedBadge => 'SELECTED';

  @override
  String durationShortMinutes(int count) {
    return '${count}m';
  }

  @override
  String get predictLiveRound => 'Live round';

  @override
  String predictUpOrDown(String asset, int minutes) {
    return '$asset Up or Down ${minutes}m';
  }

  @override
  String predictTargetPrice(String price) {
    return 'Target $price';
  }

  @override
  String get predictPastRounds => 'Past rounds';

  @override
  String get predictNoOpenMarketsCategory =>
      'No open markets in this category right now';

  @override
  String predictSharesCount(String count) {
    return '$count shares';
  }

  @override
  String predictStartsIn(String time) {
    return 'Starts in $time';
  }

  @override
  String predictLiveEndsIn(String time) {
    return 'Live · Ends in $time';
  }

  @override
  String predictEndsIn(String time) {
    return 'Ends in $time';
  }

  @override
  String get predictYesChance => 'Yes chance';

  @override
  String predictOutcomeLeading(String outcome) {
    return '$outcome leading';
  }

  @override
  String get betSlipBalanceUpdating => 'Updating balance…';

  @override
  String betSlipAvailableAmount(String amount) {
    return 'Available $amount';
  }

  @override
  String get betSlipAdvancedTitle => 'Advanced prediction';

  @override
  String betSlipLimitAt(String price) {
    return 'Limit · $price';
  }

  @override
  String get betSlipLimitExplainer =>
      'Rests at your price until it fills or you cancel it. It may never fill.';

  @override
  String betSlipMarketExplainer(String slippage) {
    return 'Fills right away at the current market price, paying up to $slippage% more if the price moves before it lands.';
  }

  @override
  String get slipExpertSettings => 'Expert settings';

  @override
  String get betSlipEstimatedShares => 'Estimated shares';

  @override
  String get betSlipFromPredictions => 'From Predictions';

  @override
  String marketCardStartsIn(String time) {
    return 'Starts in $time';
  }

  @override
  String marketCardStartsOn(String date) {
    return 'Starts $date';
  }

  @override
  String get marketCardSoon => 'soon';

  @override
  String get pmOrdersConnectLedger =>
      'Connect Predictions trading for this Ledger to load orders.';

  @override
  String get pmOrdersCancelAllFailed =>
      'Could not cancel all orders. Try again.';

  @override
  String get ordersCancelAll => 'Cancel all';

  @override
  String get betHistoryTitle => 'Prediction history';

  @override
  String get betHistoryEmpty => 'No predictions yet';

  @override
  String get betHistoryEmptyBody =>
      'Your placed, won and lost predictions will show here.';

  @override
  String groupNoMatchesIn(String title) {
    return 'No matches in $title';
  }

  @override
  String groupSearchIn(String title) {
    return 'Search $title';
  }

  @override
  String get clearRulesTitle => 'Market rules';

  @override
  String get clearRulesUnavailable =>
      'The full resolution rules could not be loaded right now. You can still clear this position.';

  @override
  String get marketResolved => 'Market resolved';

  @override
  String get slipDependsOnPosition => 'Depends on your open position';

  @override
  String get slipEnterLimitPrice => 'Enter a limit price.';

  @override
  String get slipEnterStartEndPrices => 'Enter start and end prices.';

  @override
  String get slipScaleMinOrders => 'Scale needs at least 2 orders.';

  @override
  String get slipTwapDurationRange =>
      'Duration must be between 5 minutes and 7 days.';

  @override
  String get slipEnterTriggerPrice => 'Enter a trigger price.';

  @override
  String get slipTpAboveEntry => 'Take-profit must be above entry.';

  @override
  String get slipTpBelowEntry => 'Take-profit must be below entry.';

  @override
  String get slipSlBelowEntry => 'Stop-loss must be below entry.';

  @override
  String get slipSlAboveEntry => 'Stop-loss must be above entry.';

  @override
  String get slipTrailingBelow100 => 'Enter a trailing distance below 100%.';

  @override
  String get slipEnterTrailingDistance => 'Enter a trailing distance.';

  @override
  String get slipEnterActivationPrice => 'Enter an activation price.';

  @override
  String slipYouHold(String size, String coin, String value) {
    return 'You hold $size $coin ($value).';
  }

  @override
  String slipYouHoldNone(String coin) {
    return 'You don\'t hold any $coin to sell.';
  }

  @override
  String get slipWaitingForPrice => 'Waiting for a price…';

  @override
  String slipAdvancedTitle(String side, String coin) {
    return '$side $coin · Advanced';
  }

  @override
  String get slipMarketOrder => 'Market order';

  @override
  String get slipLimitOrder => 'Limit order';

  @override
  String get slipReduceOnly => 'Reduce only';

  @override
  String get slipTakeProfitStopLoss => 'Take profit / stop loss';

  @override
  String get slipPostOnly => 'Post only';

  @override
  String slipMaxSlippageSummary(String percent) {
    return '$percent% max slippage';
  }

  @override
  String get slipScaleOrder => 'Scale order';

  @override
  String get slipStopLimit => 'Stop limit';

  @override
  String get slipStopMarket => 'Stop market';

  @override
  String get slipTakeLimit => 'Take limit';

  @override
  String get slipTakeMarket => 'Take market';

  @override
  String get slipTwapOrder => 'TWAP order';

  @override
  String get slipScale => 'Scale';

  @override
  String get slipProtectPosition => 'Protect this position';

  @override
  String get slipAttachTrailing => 'Attach trailing stop';

  @override
  String get slipTrailingExplainLong =>
      'Follows the high and sells the position when the price falls by your distance. Placed as soon as the order fills.';

  @override
  String get slipTrailingExplainShort =>
      'Follows the low and buys the position back when the price rises by your distance. Placed as soon as the order fills.';

  @override
  String get slipPercent => 'Percent';

  @override
  String get slipDistancePercent => 'Distance (%)';

  @override
  String get slipDistance => 'Distance';

  @override
  String get slipActivationPrice => 'Activation price';

  @override
  String get slipStartFollowingAtPrice => 'Start following at a price';

  @override
  String slipTrailingNotPlaced(String reason) {
    return 'The order filled, but the trailing stop was not placed: $reason';
  }

  @override
  String get slipCross => 'Cross';

  @override
  String get slipIsolated => 'Isolated';

  @override
  String slipMaxLeverage(String leverage) {
    return 'Max ${leverage}x';
  }

  @override
  String get slipIsolatedOnly =>
      'Isolated margin only. This market doesn\'t support cross margin.';

  @override
  String slipHeld(String amount) {
    return 'Held: $amount';
  }

  @override
  String get slipTotalMargin => 'Total margin';

  @override
  String get slipStartPrice => 'Start price';

  @override
  String get slipEndPrice => 'End price';

  @override
  String get slipNumberOfOrders => 'Number of orders';

  @override
  String get slipTwapMinutes => 'Duration (minutes, min 5)';

  @override
  String get slipRandomizeTiming => 'Randomize sub-order timing';

  @override
  String get slipTriggerPrice => 'Trigger price';

  @override
  String get slipPostOnlyOption => 'Post-only (maker, ALO)';

  @override
  String get slipReduceOnlyOption => 'Reduce-only (never opens a new position)';

  @override
  String get slipTimeInForce => 'Time in force';

  @override
  String get slipAttachTpSl => 'Attach take-profit / stop-loss';

  @override
  String get slipTakeProfitPrice => 'Take-profit price';

  @override
  String get slipStopLossPrice => 'Stop-loss price';

  @override
  String get slipVerbBuys => 'buys';

  @override
  String get slipVerbSells => 'sells';

  @override
  String get slipVerbGoesLong => 'goes long';

  @override
  String get slipVerbGoesShort => 'goes short';

  @override
  String get slipMarginCross => 'cross';

  @override
  String get slipMarginIsolated => 'isolated';

  @override
  String slipLeverageSuffix(String leverage, String mode) {
    return ' at ${leverage}x $mode margin';
  }

  @override
  String get slipReduceSentence =>
      ' It can only reduce your position, never open one.';

  @override
  String get slipTpSlSentence =>
      ' A take-profit and stop-loss are attached and close the position when hit.';

  @override
  String slipAction(String verb, String coin, String leverage) {
    return '$verb $coin$leverage';
  }

  @override
  String slipSliceAction(String verb, String coin, String leverage) {
    return '$verb a slice of $coin$leverage';
  }

  @override
  String slipExplainMarket(String slippage, String action, String extra) {
    return 'Executes now at the best available price, up to $slippage% from the current price; it $action.$extra';
  }

  @override
  String get slipTifIoc => ' Anything not filled immediately is cancelled.';

  @override
  String get slipTifAlo =>
      ' It only ever rests on the book (post-only), so it pays the maker fee.';

  @override
  String get slipTifGtc => ' It rests on the book until filled or cancelled.';

  @override
  String slipExplainLimit(String price, String action, String extra) {
    return 'Rests at $price and fills only at that price or better; it $action.$extra';
  }

  @override
  String slipExplainScale(
      int count, String start, String end, String action, String extra) {
    return 'Places $count limit orders spread between $start and $end; each $action.$extra';
  }

  @override
  String slipExplainTwap(int minutes, String action, String extra) {
    return 'Splits the order into small market orders over $minutes minutes to track the average price; it $action.$extra';
  }

  @override
  String slipExplainStopMarket(
      String coin, String trigger, String action, String extra) {
    return 'Waits until $coin trades at $trigger, then sends a market order that $action.$extra';
  }

  @override
  String slipExplainStopLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return 'Waits until $coin trades at $trigger, then places a limit order at $limit that $action.$extra';
  }

  @override
  String slipExplainTakeMarket(
      String coin, String trigger, String action, String extra) {
    return 'Takes profit: once $coin reaches $trigger, a market order $action.$extra';
  }

  @override
  String slipExplainTakeLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return 'Takes profit: once $coin reaches $trigger, a limit order at $limit $action.$extra';
  }

  @override
  String get slipPositionValue => 'Position value';

  @override
  String get slipEstLiquidation => 'Est. liquidation';

  @override
  String get slipNotional => 'Notional';

  @override
  String get slipEstEntry => 'Est. entry';

  @override
  String get slipRange => 'Range';

  @override
  String slipLegsCount(int count) {
    return '$count legs';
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
      'Estimated from your account equity, your leverage and Hyperliquid\'s maintenance margin (half the initial margin at max leverage). Other positions, fees and funding move it; the venue sets the final figure after execution.';

  @override
  String get slipLiqNoteIsolated =>
      'Estimated from your margin, your leverage and Hyperliquid\'s maintenance margin (half the initial margin at max leverage). Fees, funding and large-position tiers move it; the venue sets the final figure after execution.';

  @override
  String slipWideSpread(String percent) {
    return 'Wide spread: $percent%. Market orders here can fill noticeably away from the mid price.';
  }

  @override
  String slipCtaLimit(String side, String coin) {
    return 'Place $side $coin limit';
  }

  @override
  String slipCtaScale(int count, String side) {
    return 'Place $count scaled $side orders';
  }

  @override
  String slipCtaTwap(int minutes) {
    return 'Start TWAP · ${minutes}m';
  }

  @override
  String get slipCtaStop => 'Place stop order';

  @override
  String get slipCtaTakeProfit => 'Place take-profit';

  @override
  String get closeMarketUnavailable => 'Market unavailable. Try again later.';

  @override
  String get closeOrderDetailsUnavailable =>
      'Order details unavailable for this market.';

  @override
  String closeTitle(String coin) {
    return 'Close $coin';
  }

  @override
  String closeNowPercent(int percent) {
    return 'Close $percent% now';
  }

  @override
  String get closeMarketCta => 'Place market close';

  @override
  String get closeLimitCta => 'Place limit close';

  @override
  String get closeStopMarketCta => 'Place stop market close';

  @override
  String get closeStopLimitCta => 'Place stop limit close';

  @override
  String get closeTakeMarketCta => 'Place take market close';

  @override
  String get closeTakeLimitCta => 'Place take limit close';

  @override
  String get closeTwapCta => 'Place twap close';

  @override
  String get closeTwapMinutes => 'Duration (minutes, 5–10080)';

  @override
  String get trailingClose => 'Close';

  @override
  String get trailingFollowsLowBuys =>
      'Follows the low, then buys when the price rises by your trailing distance.';

  @override
  String get trailingFollowsHighSells =>
      'Follows the high, then sells when the price falls by your trailing distance.';

  @override
  String get trailingDistance => 'Trailing distance';

  @override
  String get trailingDistanceUsd => 'Distance (USD)';

  @override
  String get trailingActivationPriceUsd => 'Activation price (USD)';

  @override
  String get trailingPlace => 'Place trailing stop';

  @override
  String get hlOrdersEmpty =>
      'No resting orders.\nOrders that don\'t fill immediately show up here.';

  @override
  String get hlOrdersStop => 'Stop';

  @override
  String get hlOrdersReduceOnly => 'Reduce-only';

  @override
  String get hlOrdersTrailingStopMarket => 'Trailing stop market';

  @override
  String get hlNoHistoryYet => 'No history yet';

  @override
  String get hlClosePosition => 'Close position';

  @override
  String get hlLongsPayShorts => 'Longs pay shorts';

  @override
  String get hlShortsPayLongs => 'Shorts pay longs';

  @override
  String get hlChartEntry => 'Entry';

  @override
  String get hlChartLiq => 'Liq';

  @override
  String hlChartYourEntry(String price) {
    return 'Your entry $price';
  }

  @override
  String hlChartLiquidationCaption(String price) {
    return 'Liquidation $price';
  }

  @override
  String get hlPositionYouPutIn => 'You put in';

  @override
  String hlPositionLeverage(String leverage) {
    return '${leverage}x leverage';
  }

  @override
  String get hlPositionNoLeverage => 'No leverage';

  @override
  String hlPositionWorthNow(String amount) {
    return 'Worth $amount now';
  }

  @override
  String hlPositionProfit(String amount, String percent) {
    return 'Profit $amount ($percent)';
  }

  @override
  String hlPositionLoss(String amount, String percent) {
    return 'Loss $amount ($percent)';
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
  String get hlBuyLimit => 'Buy limit';

  @override
  String get hlSellLimit => 'Sell limit';

  @override
  String get hlOrderBookUnavailable => 'Order book unavailable';

  @override
  String get hlOrderBook => 'Order book';

  @override
  String get hlEmptyBook => 'Empty book';

  @override
  String get hlSpread => 'Spread';

  @override
  String get hlRecentTrades => 'Recent trades';

  @override
  String get hlWaitingNextTrade => 'Waiting for the next trade';

  @override
  String get hlMark => 'Mark';

  @override
  String get hlOpenInterest => 'Open interest';

  @override
  String get hlFunding => 'Funding';

  @override
  String hlChartBoughtSize(String size) {
    return 'Bought $size';
  }

  @override
  String hlChartSoldSize(String size) {
    return 'Sold $size';
  }

  @override
  String get hlChartYouTraded => 'You traded here';

  @override
  String get hlChartYouBought => 'You bought here';

  @override
  String get hlChartYouSold => 'You sold here';

  @override
  String hlChartOpenedLong(String size) {
    return 'Opened long $size';
  }

  @override
  String hlChartOpenedShort(String size) {
    return 'Opened short $size';
  }

  @override
  String hlChartAddedLong(String size) {
    return 'Added to long $size';
  }

  @override
  String hlChartAddedShort(String size) {
    return 'Added to short $size';
  }

  @override
  String hlChartReducedLong(String size) {
    return 'Reduced long $size';
  }

  @override
  String hlChartReducedShort(String size) {
    return 'Reduced short $size';
  }

  @override
  String hlChartClosedLong(String size) {
    return 'Closed long $size';
  }

  @override
  String hlChartClosedShort(String size) {
    return 'Closed short $size';
  }

  @override
  String hlChartFlippedLong(String size) {
    return 'Flipped to long $size';
  }

  @override
  String hlChartFlippedShort(String size) {
    return 'Flipped to short $size';
  }

  @override
  String hlChartLiquidatedSize(String size) {
    return 'Liquidated $size';
  }

  @override
  String get hlChartYouWentLong => 'You went long here';

  @override
  String get hlChartYouWentShort => 'You went short here';

  @override
  String get hlChartYouClosedHere => 'You closed here';

  @override
  String get hlWithdrawalsUnavailable =>
      'Withdrawals are temporarily unavailable. Try again later.';

  @override
  String get hlNoMarketsNow => 'No markets to show right now';

  @override
  String hlChartFillTitle(String action, String coin, String price) {
    return '$action$coin at $price';
  }

  @override
  String get ledgerSummaryOrder => 'Order';

  @override
  String get ledgerSummaryReduceOnly => 'Reduce only';

  @override
  String get ledgerSummaryTrailingDistance => 'Trailing distance';

  @override
  String get ledgerSummaryActivation => 'Activation';

  @override
  String get ledgerSummaryImmediately => 'Immediately';

  @override
  String get ledgerSummaryActivationFeeMax =>
      'Network activation fee (maximum)';

  @override
  String get ledgerActionMakeFundsAvailable =>
      'Make funds available for withdrawal';

  @override
  String get ledgerActionWithdrawToBitcoin =>
      'Withdraw to your Ledger Bitcoin wallet';

  @override
  String ledgerTrailingStopSubtitle(String side, String size) {
    return '$side · Trailing stop · $size';
  }

  @override
  String get ledgerFiveMinuteMarkets => '5 Minute Markets';

  @override
  String get builderSetAmount => 'Set amount';

  @override
  String get builderOrderNotPlaced => 'The order could not be placed.';

  @override
  String get builderBetNotPlaced => 'The prediction could not be placed.';

  @override
  String get builderMarketGone => 'This market is no longer available.';

  @override
  String get builderStepBuild => 'Build portfolio';

  @override
  String get builderStepAmounts => 'Set amounts';

  @override
  String get builderStepReview => 'Review and place';

  @override
  String get builderClearSearch => 'Clear search';

  @override
  String get builderSearchCoinsStocks => 'Search coins and stocks';

  @override
  String get builderNoMarketsNow => 'No markets right now.';

  @override
  String get builderNoMarketsFound => 'No markets found.';

  @override
  String get builderMarketsLoadFailed =>
      'Markets could not be loaded. Try again later.';

  @override
  String get builderSelectMarkets => 'Select markets';

  @override
  String builderContinueSelected(int count) {
    return 'Continue · $count selected';
  }

  @override
  String get builderChooseMarkets => 'Choose markets to build your portfolio.';

  @override
  String get builderReviewPortfolio => 'Review portfolio';

  @override
  String builderEditAmountSemantics(String amount) {
    return 'Edit amount, $amount';
  }

  @override
  String builderBuySpot(String coin) {
    return 'Buy $coin · Spot';
  }

  @override
  String get builderRemoveMarket => 'Remove market';

  @override
  String builderFailedCount(int count) {
    return '$count failed. See details above.';
  }

  @override
  String get builderAllPlaced => 'Everything was placed.';

  @override
  String builderAddToContinue(String amount) {
    return 'Add $amount to continue.';
  }

  @override
  String builderPlacingProgress(int done, int total) {
    return 'Placing $done of $total';
  }

  @override
  String builderDoneOfTotal(int done, int total) {
    return '$done of $total';
  }

  @override
  String builderDepositTo(String pool) {
    return 'Deposit to $pool';
  }

  @override
  String builderPlacePredictions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Place $count predictions',
      one: 'Place 1 prediction',
    );
    return '$_temp0';
  }

  @override
  String builderPlaceOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Place $count orders',
      one: 'Place 1 order',
    );
    return '$_temp0';
  }

  @override
  String builderAvailableIn(String amount, String pool) {
    return '$amount available in $pool';
  }

  @override
  String get importEnterXpub => 'Please enter an xPub';

  @override
  String get importInvalidXpub => 'Invalid Extended Public Key format';

  @override
  String importAlreadyImported(String name) {
    return 'This wallet is already imported as \"$name\"';
  }

  @override
  String get importEnterAddress => 'Please enter a Bitcoin address';

  @override
  String get importInvalidAddress => 'Invalid Bitcoin address format';

  @override
  String get pdfNotTaxShort =>
      'Not a tax document. For personal orientation only.';

  @override
  String pdfPage(String number) {
    return 'Page $number';
  }

  @override
  String pdfPageOf(String number, String count) {
    return 'Page $number of $count';
  }

  @override
  String get pdfTotalReceived => 'Total received';

  @override
  String get pdfTotalSent => 'Total sent';

  @override
  String get pdfNetFlow => 'Net flow';

  @override
  String get pdfOpeningBalance => 'Opening balance';

  @override
  String pdfBefore(String date) {
    return 'Before $date';
  }

  @override
  String get pdfStartOfHistory => 'Start of history';

  @override
  String get pdfClosingBalance => 'Closing balance';

  @override
  String get pdfOpeningPlusNet => 'Opening plus net flow';

  @override
  String get pdfFeesPaid => 'Fees paid';

  @override
  String pdfPlusVenueFees(String amount) {
    return 'Plus $amount venue fees';
  }

  @override
  String get pdfInvestingRealizedPnl => 'Investing realized PnL';

  @override
  String get pdfPredictionsNet => 'Predictions net';

  @override
  String get pdfSellsClaimsMinusBets =>
      'Sells and claims minus predictions placed';

  @override
  String get pdfPredictionsClaimed => 'Predictions claimed';

  @override
  String pdfPlacedInBets(String amount) {
    return '$amount placed in predictions';
  }

  @override
  String get pdfLargestTransaction => 'Largest transaction';

  @override
  String get pdfSummary => 'Summary';

  @override
  String get pdfSummaryDesc =>
      'Period totals, balances, fees and realized results';

  @override
  String get pdfYearlyBreakdown => 'Yearly breakdown';

  @override
  String get pdfYearlyDesc => 'Annual and quarterly totals by category';

  @override
  String get pdfPortfolioOverview => 'Portfolio overview';

  @override
  String get pdfPortfolioDesc =>
      'Wallet allocation and transaction type distribution';

  @override
  String get pdfActivityAnalysis => 'Activity analysis';

  @override
  String get pdfActivityDesc => 'Volume patterns and key metrics';

  @override
  String get pdfActivityLedger => 'Activity ledger';

  @override
  String get pdfLedgerDesc => 'Per-venue tables of every entry in the period';

  @override
  String get pdfActivityReport => 'Activity report';

  @override
  String pdfPeriodRange(String from, String to) {
    return '$from to $to';
  }

  @override
  String get pdfGenerated => 'Generated';

  @override
  String get pdfWallets => 'Wallets';

  @override
  String get pdfTransactions => 'Transactions';

  @override
  String get pdfDays => 'Days';

  @override
  String get pdfBtcPrice => 'BTC price';

  @override
  String get pdfExecutiveSummary => 'Executive summary';

  @override
  String get pdfContents => 'Contents';

  @override
  String pdfCoversOne(String venue) {
    return 'Covers $venue.';
  }

  @override
  String pdfCoversMany(String list, String last) {
    return 'Covers $list and $last.';
  }

  @override
  String get pdfYear => 'Year';

  @override
  String get pdfReceived => 'Received';

  @override
  String get pdfReceivedUsd => 'Received (USD)';

  @override
  String get pdfSent => 'Sent';

  @override
  String get pdfSentUsd => 'Sent (USD)';

  @override
  String get pdfTxs => 'Txs';

  @override
  String get pdfCategory => 'Category';

  @override
  String get pdfValueUsd => 'Value (USD)';

  @override
  String get pdfShare => 'Share';

  @override
  String get pdfAnnualSummary => 'Annual summary';

  @override
  String pdfQuarterlyBreakdown(String year) {
    return 'Quarterly breakdown ($year)';
  }

  @override
  String get pdfCategoryBreakdown => 'Category breakdown';

  @override
  String get pdfNotTaxTitle => 'Not a tax document';

  @override
  String get pdfTaxAdvice =>
      'Consult a qualified tax professional for guidance on reporting requirements in your jurisdiction. Transaction values shown may not reflect the exact fiat value at the time of each transaction.';

  @override
  String get pdfNoActivity => 'No activity';

  @override
  String get pdfNet => 'Net';

  @override
  String get pdfWallet => 'Wallet';

  @override
  String pdfAsOf(String date) {
    return 'As of $date';
  }

  @override
  String get pdfWalletAllocation => 'Wallet allocation';

  @override
  String get pdfTransactionTypes => 'Transaction types';

  @override
  String get pdfWalletBreakdown => 'Wallet breakdown';

  @override
  String get pdfType => 'Type';

  @override
  String get pdfBalance => 'Balance';

  @override
  String get pdfAllocation => 'Allocation';

  @override
  String get pdfWalletTracked => 'Tracked';

  @override
  String get pdfWalletHardware => 'Hardware';

  @override
  String get pdfWalletWatchOnly => 'Watch-Only';

  @override
  String get pdfWalletStandard => 'Standard';

  @override
  String get pdfKeyMetrics => 'Key metrics';

  @override
  String get pdfMostActiveWallet => 'Most active wallet';

  @override
  String get pdfMostActiveMonth => 'Most active month';

  @override
  String get pdfLargestReceive => 'Largest receive';

  @override
  String get pdfLargestSend => 'Largest send';

  @override
  String get pdfMedianTx => 'Median tx size';

  @override
  String get pdfActiveMonths => 'Active months';

  @override
  String get pdfActivityByDay => 'Activity by day';

  @override
  String pdfLedgerIntro(String from, String to) {
    return '$from to $to. Swap and bank orders show both assets; their settlement transfers appear separately.';
  }

  @override
  String get pdfLedgerContinued => 'Activity ledger (continued)';

  @override
  String get pdfDate => 'Date';

  @override
  String get pdfMarket => 'Market';

  @override
  String get pdfDetails => 'Details';

  @override
  String get pdfAmountUsd => 'Amount (USD)';

  @override
  String get pdfAmount => 'Amount';

  @override
  String get pdfRealizedPnl => 'Realized PnL';

  @override
  String get pdfFiatUsd => 'Fiat (USD)';

  @override
  String get pdfFee => 'Fee';

  @override
  String get pdfStatus => 'Status';

  @override
  String get pdfNoBalanceData => 'No balance data';

  @override
  String get pdfWeekdaysShort => 'Mon,Tue,Wed,Thu,Fri,Sat,Sun';

  @override
  String get pdfVenueInvesting => 'Investing (Hyperliquid)';

  @override
  String get pdfVenuePredictions => 'Predictions (Polymarket)';

  @override
  String get pdfOther => 'Other';

  @override
  String pdfRowSent(String rail) {
    return '$rail Sent';
  }

  @override
  String pdfRowReceived(String rail) {
    return '$rail Received';
  }

  @override
  String pdfRowPurchase(String provider) {
    return '$provider Purchase';
  }

  @override
  String pdfRowSwap(String provider) {
    return '$provider Swap';
  }

  @override
  String get pdfRowUnclaimedDeposit => 'Unclaimed Deposit';

  @override
  String get pdfRowBankPurchase => 'Bank Purchase';

  @override
  String get pdfRowBankWithdrawal => 'Bank Withdrawal';

  @override
  String get pdfRowBitcoinDeposit => 'Bitcoin Deposit';

  @override
  String get pdfRowPredictionsReceived => 'Predictions Received';

  @override
  String get pdfRowPredictionsDeposit => 'Predictions Deposit';

  @override
  String get pdfRowPredictionsWithdrawal => 'Predictions Withdrawal';

  @override
  String get pdfRowPredictionsBuy => 'Predictions Buy';

  @override
  String get pdfRowPredictionsSell => 'Predictions Sell';

  @override
  String get pdfRowPredictionsClaim => 'Predictions Claim';

  @override
  String get pdfCatExchange => 'Exchange';

  @override
  String get pdfStatusConfirmed => 'Confirmed';

  @override
  String get pdfStatusPending => 'Pending';

  @override
  String get pdfStatusUnclaimed => 'Unclaimed';

  @override
  String get pdfStatusCompleted => 'Completed';

  @override
  String get pdfStatusFilled => 'Filled';

  @override
  String get pdfStatusFailed => 'Failed';

  @override
  String pdfFillsFees(int count, String fees) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fills',
      one: '1 fill',
    );
    return '$_temp0, $fees fees';
  }

  @override
  String pdfEntriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entries',
      one: '1 entry',
    );
    return '$_temp0';
  }

  @override
  String pdfBtcPriceSuffix(String price) {
    return '. BTC price $price';
  }

  @override
  String pdfTxCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count txs',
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
      'This report is for personal orientation only. It is not a tax document and may be incomplete or inaccurate.';

  @override
  String pdfShareSubject(String disclaimer) {
    return 'kute activity report. $disclaimer';
  }

  @override
  String get hlChartRangeMax => 'Max';

  @override
  String get hlBookPrice => 'Price';

  @override
  String get hlBookSize => 'Size';

  @override
  String get hl24hHigh => '24h High';

  @override
  String get hl24hLow => '24h Low';

  @override
  String get hl24hVolume => '24h Volume';

  @override
  String hlFundingIn(int minutes) {
    return 'in ${minutes}m';
  }

  @override
  String hlFundingRateLine(String payer, String hourly, String annual) {
    return '$payer $hourly/hr (≈ $annual annualized)';
  }

  @override
  String get chartIndFundingNote => 'What longs and shorts pay each other';

  @override
  String chartFundingNow(String hourly, String annual, String countdown) {
    return '$hourly/hr (≈ $annual annualized) · $countdown';
  }

  @override
  String chartFundingCumulative(String value) {
    return 'Cumulative $value';
  }

  @override
  String get chartFundingEmpty => 'No funding for these dates';

  @override
  String get chartFundingError => 'Couldn\'t load funding';

  @override
  String get hlWideSpreadAck =>
      'I understand this market has a very wide spread right now.';

  @override
  String hlTwapOver(String size, int minutes) {
    return 'TWAP · $size over ${minutes}m';
  }

  @override
  String get ledgerNoPositionsYet => 'No positions yet';

  @override
  String get pdfFooterTagline => 'kute. Self-custodial Bitcoin wallet.';

  @override
  String get psbtShareText => 'Sign this transaction';

  @override
  String get usdSendAddressUnsupported =>
      'Dollars can\'t be sent to this address.';

  @override
  String get usdSendConvertedFromDollars => 'Converted from your dollars';

  @override
  String get polyPillTrending => 'Trending';

  @override
  String get polyPillBreaking => 'Breaking';

  @override
  String get polyPillNew => 'New';

  @override
  String get polyPillLive => 'Live';

  @override
  String get polyPillPolitics => 'Politics';

  @override
  String get polyPillSports => 'Sports';

  @override
  String get polyPillCrypto => 'Crypto';

  @override
  String get polyPillEconomy => 'Economy';

  @override
  String get polyPillWorld => 'World';

  @override
  String get polyPillMore => 'More';

  @override
  String get polySubAll => 'All';

  @override
  String get polySub5m => '5 Min';

  @override
  String get polySub15m => '15 Min';

  @override
  String get polySub1h => '1 Hour';

  @override
  String get polySub4h => '4 Hours';

  @override
  String get polySubDaily => 'Daily';

  @override
  String get polySubWeekly => 'Weekly';

  @override
  String get polySubMonthly => 'Monthly';

  @override
  String get polySubYearly => 'Yearly';

  @override
  String get polySubPreMarket => 'Pre-Market';

  @override
  String get polySubFutures => 'Futures';

  @override
  String get polySubFinance => 'Finance';

  @override
  String get polyPillEsports => 'Esports';

  @override
  String get polyPillGeopolitics => 'Geopolitics';

  @override
  String get polyPillTech => 'Tech';

  @override
  String get polyPillCulture => 'Culture';

  @override
  String get polyPillWeather => 'Weather';

  @override
  String get polyPillMentions => 'Mentions';

  @override
  String get polyPillElections => 'Elections';

  @override
  String get polyPillArt => 'Art';

  @override
  String get polySubTargets => 'Targets';

  @override
  String get polySubInstitutions => 'Institutions';

  @override
  String get polySubIndustry => 'Industry';

  @override
  String get polySubProtocolMetrics => 'Protocol Metrics';

  @override
  String get polySubStocks => 'Stocks';

  @override
  String get polySubEarnings => 'Earnings';

  @override
  String get polySubIndices => 'Indices';

  @override
  String get polySubCommodities => 'Commodities';

  @override
  String get polySubForex => 'Forex';

  @override
  String get polySubPrivates => 'Privates';

  @override
  String get polySubAcquisitions => 'Acquisitions';

  @override
  String get polySubIpos => 'IPOs';

  @override
  String get polySubFedRates => 'Fed Rates';

  @override
  String get polySubPredictionMarkets => 'Prediction Markets';

  @override
  String get polySubTreasuries => 'Treasuries';

  @override
  String get polySubKpis => 'KPIs';

  @override
  String get polySubTemperature => 'Temperature';

  @override
  String get polySubPrecipitation => 'Precipitation';

  @override
  String get polySubDrought => 'Drought';

  @override
  String get polySubGlobal => 'Global';

  @override
  String get polySubTornadoes => 'Tornadoes';

  @override
  String get polySubHurricanes => 'Hurricanes';

  @override
  String get polySubEarthquakes => 'Earthquakes';

  @override
  String get polySubVolcanoes => 'Volcanoes';

  @override
  String get polySubPandemics => 'Pandemics';

  @override
  String get polySportSoccer => 'Soccer';

  @override
  String get polySportTennis => 'Tennis';

  @override
  String get polySportCricket => 'Cricket';

  @override
  String get polySportBasketball => 'Basketball';

  @override
  String get polySportBaseball => 'Baseball';

  @override
  String get polySportFootball => 'Football';

  @override
  String get polySportHockey => 'Hockey';

  @override
  String get polySportRugby => 'Rugby';

  @override
  String get polySportTableTennis => 'Table Tennis';

  @override
  String get polySportDarts => 'Darts';

  @override
  String get polySportVolleyball => 'Volleyball';

  @override
  String get polySportHandball => 'Handball';

  @override
  String get polySportGolf => 'Golf';

  @override
  String get polySportCombat => 'Combat';

  @override
  String get polySportMotorsports => 'Motorsports';

  @override
  String get polySportCycling => 'Cycling';

  @override
  String get polySportChess => 'Chess';

  @override
  String get polyDayTomorrow => 'Tomorrow';

  @override
  String get polyMoreTitle => 'All categories';

  @override
  String get polyStatsTitle => 'Stats';

  @override
  String get polyStatEnds => 'Ends';

  @override
  String get polyStatEnded => 'Ended';

  @override
  String get polyRulesAndResolution => 'Rules and resolution';

  @override
  String polyCardMoveToday(String move) {
    return '$move today';
  }

  @override
  String polyCardMoreOutcomes(int count) {
    return '+$count more';
  }

  @override
  String polyCardMarkets(int count) {
    return '$count markets';
  }

  @override
  String polyCardVolume(String amount) {
    return '$amount vol';
  }

  @override
  String get polyCountSoFar => 'Count so far';

  @override
  String get polyCountNow => 'Now';

  @override
  String get polyMapRepublican => 'Republican';

  @override
  String get polyMapDemocratic => 'Democratic';

  @override
  String get polyMapIndependent => 'Independent';

  @override
  String get polyMapNotRepublican => 'Not Republican';

  @override
  String get polyMapNotDemocratic => 'Not Democratic';

  @override
  String polyMapRepublicansFavoured(int count, int total) {
    return 'Republicans favoured in $count of $total states';
  }

  @override
  String polyMapDemocratsFavoured(int count, int total) {
    return 'Democrats favoured in $count of $total states';
  }

  @override
  String polyMapYesLeads(int count, int total) {
    return 'Yes leads in $count of $total states';
  }

  @override
  String get polyMapNoMarket => 'No open market';

  @override
  String get polyMapChanceOfYes => 'Chance of Yes';

  @override
  String get polyMapTapToBuild => 'Tap the states to build your map';

  @override
  String get polyMapMostLikely => 'Most likely map';

  @override
  String get polyMapYourMap => 'Your map';

  @override
  String get polyMapNoSuchMap => 'No market for this map';

  @override
  String get polyMapBackToMostLikely => 'Back to the most likely map';

  @override
  String polyMapStatePick(String state, String side) {
    return '$state: $side on your map';
  }

  @override
  String get polyPillWatchlist => 'Watchlist';

  @override
  String get polyWatchlistAdd => 'Add to watchlist';

  @override
  String get polyWatchlistRemove => 'Remove from watchlist';

  @override
  String get hlWatchlistCreate => 'Create a watchlist';

  @override
  String get hlWatchlistCreateHint =>
      'Pick the markets you follow. Investing opens on them.';

  @override
  String get livestreamInMiniPlayer => 'Playing in the mini player';

  @override
  String polyLivePossession(String team) {
    return '$team has the ball';
  }

  @override
  String get polyMomentumTitle => 'Momentum';

  @override
  String polyPressureLabel(String team) {
    return 'Pressure: $team';
  }

  @override
  String polyPressureCaption(String points, String minutes) {
    return 'Read from market prices only: win chance up $points points in $minutes min with no change in the score.';
  }

  @override
  String polyPressureCaptionTotals(String points, String minutes) {
    return 'Read from market prices only: win chance up $points points in $minutes min with no change in the score, and the Over price is rising too.';
  }

  @override
  String polyMapsEarlier(String score) {
    return 'Earlier maps $score';
  }

  @override
  String get polyGameMoneyline => 'Winner';

  @override
  String get polyGameSpread => 'Spread';

  @override
  String get polyGameTotal => 'Total';

  @override
  String get polyMoreMarkets => 'More markets';

  @override
  String get polyGroupHalves => 'Halves';

  @override
  String get polyGroupQuarters => 'Quarters';

  @override
  String get polySubStreams => 'Streams';

  @override
  String polyGameInPlayDelay(String seconds) {
    return 'While the game is live, orders wait ${seconds}s before they reach the book.';
  }

  @override
  String get polyMarkerGoal => 'Goal';

  @override
  String get polyMarkerTouchdown => 'TD';

  @override
  String get polyMarkerFieldGoal => 'FG';

  @override
  String get polyMarkerScore => 'Score';

  @override
  String get polyMarkerCorrection => 'Score corrected';

  @override
  String get polyMarkerFinal => 'Final';

  @override
  String polyMarkerFinalOn(String date) {
    return 'Final · $date';
  }

  @override
  String polyKickoffToday(String time) {
    return 'Today $time';
  }

  @override
  String polyKickoffTomorrow(String time) {
    return 'Tomorrow $time';
  }

  @override
  String polyPosEndsTodayAt(String time) {
    return 'Ends today at $time';
  }

  @override
  String polyPosEndsTomorrowAt(String time) {
    return 'Ends tomorrow at $time';
  }

  @override
  String polyKickoffStartsInMinutes(int minutes) {
    return 'Starts in $minutes min';
  }

  @override
  String get polyMarkerHalfTime => 'Half-time';

  @override
  String get polyMarkerSecondHalf => '2nd half';

  @override
  String get polyMarkerFullTime => 'Full time';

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
    return 'Map $number won';
  }

  @override
  String polyMarkerMapWonBy(String number, String team) {
    return 'Map $number to $team';
  }

  @override
  String polyMarkerApprox(String label) {
    return '$label (time approximate)';
  }

  @override
  String get livestreamMiniPlayer => 'Mini player';

  @override
  String livestreamOnHost(String host) {
    return 'Live on $host';
  }

  @override
  String livestreamNowPlaying(String title) {
    return 'Now playing: $title';
  }

  @override
  String get hlPillTrending => 'Trending';

  @override
  String get hlKindAll => 'All';

  @override
  String get comboCombineTitle => 'Combine into one prediction';

  @override
  String get comboCombineSubtitle =>
      'One amount. Every leg must win, for a bigger payout.';

  @override
  String get comboStake => 'Amount';

  @override
  String get comboGettingPrice => 'Getting a price';

  @override
  String get comboPaysIfAllWin => 'Pays if every leg wins';

  @override
  String get comboMultiplier => 'Multiplier';

  @override
  String comboPriceValidFor(int seconds) {
    return 'Price valid for ${seconds}s';
  }

  @override
  String get comboRefreshingPrice => 'Refreshing the price';

  @override
  String get comboGetNewPrice => 'Get a new price';

  @override
  String get comboNoPrice =>
      'No price for this combo right now. Try another amount or other legs.';

  @override
  String get comboPriceFailed => 'Could not get a price. Try again.';

  @override
  String get comboTooManyPrices =>
      'Too many prices asked. Wait a minute and try again.';

  @override
  String get comboPlace => 'Place combo';

  @override
  String get comboPlaced => 'Combo placed';

  @override
  String comboPlacedBody(String amount) {
    return 'Pays $amount if every leg wins.';
  }

  @override
  String get comboSettling => 'Your combo is settling. We will keep checking.';

  @override
  String get comboDeclined =>
      'The price was withdrawn before your combo filled. Nothing was spent.';

  @override
  String get comboPriceChanged =>
      'The price changed. Check the new price and confirm again.';

  @override
  String get comboStillSettling =>
      'An earlier combo is still settling. Try again in a moment.';

  @override
  String comboLegsLabel(int count) {
    return 'Combo · $count legs';
  }

  @override
  String stepUpReasonCombo(int count) {
    return 'Confirm your combo of $count legs';
  }

  @override
  String get stepUpReasonComboClose => 'Confirm closing your combo';

  @override
  String get combosTitle => 'Combos';

  @override
  String get comboPotentialPayout => 'Potential payout';

  @override
  String get comboEstimatedValue => 'Est. value';

  @override
  String get comboEstimateNote =>
      'Estimate from the legs\' prices. The exact price shows when you close.';

  @override
  String comboLegsSettled(int settled, int total) {
    return '$settled of $total legs settled';
  }

  @override
  String get comboLegWon => 'Won';

  @override
  String get comboLegLost => 'Lost';

  @override
  String get comboLegOpen => 'Open';

  @override
  String get comboLegVoid => 'Void';

  @override
  String get comboLegs => 'Legs';

  @override
  String get comboChartEstimate => 'Estimated value over time';

  @override
  String get comboChartUnavailable => 'No chart for this combo yet';

  @override
  String get comboClose => 'Close combo';

  @override
  String comboCloseFor(String amount) {
    return 'You receive $amount';
  }

  @override
  String get comboCloseExact => 'Exact amount after fees';

  @override
  String comboClosed(String amount) {
    return 'Combo closed for $amount';
  }

  @override
  String get comboNoBuyers =>
      'No one is buying this combo right now. Try again later.';

  @override
  String comboClaim(String amount) {
    return 'Claim $amount';
  }

  @override
  String get comboLost => 'This combo lost';

  @override
  String get hlOrdersEndedTitle => 'Ended by Hyperliquid';

  @override
  String get hlOrderEndedMargin =>
      'Cancelled: there wasn\'t enough margin to keep it open.';

  @override
  String get hlOrderEndedReduceOnly =>
      'Cancelled: it could only shrink a position that is no longer there.';

  @override
  String get hlOrderEndedSibling =>
      'Cancelled: its take-profit or stop-loss partner was filled.';

  @override
  String get hlOrderEndedOiCap =>
      'Cancelled: this market reached its open-interest limit.';

  @override
  String get hlOrderEndedDelisted => 'Cancelled: this market was delisted.';

  @override
  String get hlOrderEndedLiquidated =>
      'Cancelled: the position was liquidated.';

  @override
  String get hlOrderEndedSelfTrade =>
      'Cancelled: it would have traded against another of your orders.';

  @override
  String get hlOrderEndedScheduled => 'Cancelled by a scheduled cancel.';

  @override
  String get hlOrderEndedTriggered =>
      'Triggered: the price was reached and the order was sent.';

  @override
  String get hlOrderEndedRejected => 'Rejected by Hyperliquid.';

  @override
  String get hlOrderEndedOther => 'Ended by Hyperliquid.';

  @override
  String hlBannerFilled(String coin) {
    return '$coin order filled';
  }

  @override
  String hlBannerTakeProfit(String coin) {
    return '$coin take-profit triggered';
  }

  @override
  String hlBannerStopLoss(String coin) {
    return '$coin stop-loss triggered';
  }

  @override
  String hlBannerTriggered(String coin) {
    return '$coin trigger order sent';
  }

  @override
  String hlBannerLiquidated(String coin) {
    return 'Your $coin position was liquidated';
  }

  @override
  String hlBannerLiquidationRisk(String coin, String distance, String price) {
    return '$coin is $distance from its liquidation price ($price). Add margin or reduce the position.';
  }

  @override
  String hlBannerFunding(String coin, String amount) {
    return '$coin funding is high: your position pays about $amount a day.';
  }

  @override
  String hlBannerOrderCancelled(String coin, String reason) {
    return '$coin order: $reason';
  }

  @override
  String hlNextFundingPay(String time, String amount) {
    return 'Next funding in $time: you pay about $amount';
  }

  @override
  String hlNextFundingReceive(String time, String amount) {
    return 'Next funding in $time: you receive about $amount';
  }

  @override
  String hlMinutesShort(int count) {
    return '$count min';
  }

  @override
  String hlBannerTakeProfitNear(String coin, String distance, String price) {
    return '$coin is $distance from your take-profit price ($price).';
  }

  @override
  String hlBannerStopLossNear(String coin, String distance, String price) {
    return '$coin is $distance from your stop-loss price ($price).';
  }

  @override
  String get hlLayerPressure => 'Buy/sell pressure';

  @override
  String get hlLayerPressureNote =>
      'Share bought and sold over the last 5 minutes';

  @override
  String get hlLayerBigTrades => 'Big trades';

  @override
  String get hlLayerBigTradesNote =>
      'Unusually large trades since you opened the chart';

  @override
  String get hlLayerOi => 'Open interest signal';

  @override
  String get hlLayerOiNote =>
      'Shown after 10 minutes on the chart, when it moves sharply';

  @override
  String get hlLayerCrowd => 'Predictions levels';

  @override
  String get hlLayerCrowdNote => 'Chance of reaching a price, from Predictions';

  @override
  String get hlLayerMacro => 'Fed and inflation dates';

  @override
  String get hlLayerMacroNote => 'Next Fed decision and US inflation report';

  @override
  String hlChartCrowdLevel(String percent, String date) {
    return '$percent by $date';
  }

  @override
  String get hlChartFedDecision => 'Fed decision';

  @override
  String get hlChartUsInflation => 'US inflation';

  @override
  String hlChartOiRising(String percent, int minutes) {
    return 'Open interest rising: $percent in $minutes min';
  }

  @override
  String hlChartOiFalling(String percent, int minutes) {
    return 'Open interest falling: $percent in $minutes min';
  }

  @override
  String get hlMarginAdd => 'Add margin';

  @override
  String get hlMarginRemove => 'Remove margin';

  @override
  String get hlMarginAddExplain =>
      'More margin moves the liquidation price further away. It comes from your available cash.';

  @override
  String get hlMarginRemoveExplain =>
      'Less margin brings the liquidation price closer. It goes back to your available cash.';

  @override
  String hlMarginCanAdd(String amount) {
    return 'Available: $amount';
  }

  @override
  String hlMarginCanRemove(String amount) {
    return 'Can remove: $amount';
  }

  @override
  String get hlMarginLeverageAfter => 'Leverage after';

  @override
  String get hlMarginTooMuch => 'That\'s more than you can move.';

  @override
  String get hlMarginAdded => 'Margin added';

  @override
  String get hlMarginRemoved => 'Margin removed';

  @override
  String hlMarginStepUp(String coin) {
    return 'Change margin on $coin';
  }

  @override
  String get hlPositionMoney => 'Your money in it';

  @override
  String get hlIfYouCloseNow => 'If you close now';

  @override
  String get hlMargin => 'Margin';

  @override
  String get hlPositionSizeExplain =>
      'Position size is what your leverage controls, not your money. Closing gives you back your margin plus the profit or loss.';

  @override
  String get hlLiquidation => 'Liquidation';

  @override
  String hlLiqAway(String percent) {
    return '$percent away';
  }

  @override
  String get hlNoLiquidationPrice => 'No liquidation price';

  @override
  String get hlMarginModeAdd => 'Add';

  @override
  String get hlMarginModeRemove => 'Remove';

  @override
  String hlMarginAddTitle(String coin) {
    return 'Add margin to $coin';
  }

  @override
  String hlMarginRemoveTitle(String coin) {
    return 'Remove margin from $coin';
  }

  @override
  String hlMarginAddSummary(String amount) {
    return 'Adds $amount from your Investing balance to this position.';
  }

  @override
  String hlMarginRemoveSummary(String amount) {
    return 'Takes $amount out of this position back to your Investing balance.';
  }

  @override
  String hlMarginLiqMoves(String from, String to) {
    return 'Liquidation price moves from $from to $to.';
  }

  @override
  String hlMarginCashMoves(String from, String to) {
    return 'Your Investing balance goes from $from to $to.';
  }

  @override
  String hlSlipChangesPosition(String coin) {
    return 'This also changes the leverage and margin mode of your open $coin position.';
  }

  @override
  String hlSlipOiCapWarning(String coin) {
    return '$coin is at its open-interest limit. Orders that grow a position may be rejected; reducing or closing still works.';
  }

  @override
  String get hlRejectTick =>
      'The price doesn\'t fit this market\'s price steps. Try a rounder price.';

  @override
  String get hlRejectMinNotional => 'Orders must be worth at least \$10.';

  @override
  String get hlRejectReduceOnly =>
      'This order can only shrink your position, and it would have grown it. The position may already be closed.';

  @override
  String get hlRejectPostOnly =>
      'A post-only order can\'t trade straight away. Move the price away from the market.';

  @override
  String get hlRejectNoLiquidity =>
      'There was nobody to trade with at that price. Try again or allow more slippage.';

  @override
  String get hlRejectTpsl =>
      'The take-profit or stop-loss price is on the wrong side of the current price.';

  @override
  String get hlRejectOiCap =>
      'This market is at its open-interest limit, so growing a position is paused. You can still reduce or close.';

  @override
  String get hlRejectOracle => 'That price is too far from the market price.';

  @override
  String amountMinimumInline(String amount) {
    return 'Minimum $amount';
  }

  @override
  String get salSource => 'Source';

  @override
  String get portfolioStatVolume => 'Volume traded';

  @override
  String get portfolioStatTrades => 'Trades';

  @override
  String get investingDeposit => 'Investing deposit';

  @override
  String get predictionsDeposit => 'Predictions deposit';

  @override
  String get walletActionsTitle => 'Financial hub';

  @override
  String portfolioCategoryShare(String percent) {
    return '$percent of total';
  }

  @override
  String get shareHeaderLabel => 'Send to a friend';

  @override
  String get bragPositionAction => 'Show off this position';

  @override
  String get bragPositionActionSub => 'A card with your result';

  @override
  String get bragPortfolioAction => 'Show off your portfolio';

  @override
  String get bragBarLabel => 'Share and brag';

  @override
  String get bragPortfolioBarLabel => 'Share portfolio';

  @override
  String get bragPnlBarLabel => 'Share profits';

  @override
  String get bragMyPnl => 'My profits';

  @override
  String bragShareText(String title, String link) {
    return '$title on Kute $link';
  }

  @override
  String get bragMyPortfolio => 'My portfolio';

  @override
  String bragHoldingsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count more',
      one: '+$count more',
    );
    return '$_temp0';
  }

  @override
  String get bragCodeLabel => 'Code';

  @override
  String get bragSinceYouBought => 'Since you bought';

  @override
  String get bragAboutIt => 'Brag about it';

  @override
  String get positionShareCardSub => 'Send the market or show off your result';

  @override
  String get recoverYourAccountTitle => 'Recover your account';

  @override
  String get barNeedAmount => 'Enter an amount';

  @override
  String get barNeedLowerAmount => 'Lower the amount';

  @override
  String get barNeedRaiseAmount => 'Raise the amount';

  @override
  String get barNeedRecipient => 'Add who to send to';

  @override
  String get barNeedNetwork => 'Pick a network';

  @override
  String get barNeedCoin => 'Pick a coin';

  @override
  String get barNeedAddress => 'Paste an address';

  @override
  String get barNeedValidAddress => 'Check the address';

  @override
  String get barNeedTick => 'Tick the box to continue';

  @override
  String get barNeedPin => 'Enter your 6-digit PIN';

  @override
  String get barNeedPinAgain => 'Enter the PIN again';

  @override
  String get barNeedPinCreate => 'Create';

  @override
  String get barNeedName => 'Enter a name';

  @override
  String get barNeedCode => 'Enter a code';

  @override
  String get barNeedPhrase => 'Enter your 12 words';

  @override
  String get passkeyChoiceHaveWallet => 'I already have a wallet';

  @override
  String get startLogIn => 'Log in';

  @override
  String get logInChoiceDescription => 'Choose how you open your wallet.';

  @override
  String get logInWithWords => 'Use your 12 words';

  @override
  String get barNeedPublicKey => 'Paste a public key';

  @override
  String get barNeedNote => 'Write a note';

  @override
  String get barNeedFee => 'Pick a fee';

  @override
  String get barNeedPrice => 'Getting a price…';

  @override
  String get barNeedOption => 'Pick an option';

  @override
  String get barNeedWallet => 'Pick a wallet';

  @override
  String get barNeedCheckAmount => 'Check the amount';

  @override
  String get barNeedWait => 'One moment…';

  @override
  String get searchPredictionsOrManageAi =>
      'Search predictions or Manage with AI';

  @override
  String get searchInvestmentsOrManageAi =>
      'Search investments or Manage with AI';

  @override
  String get searchOrManageAi => 'Search or Manage with AI';

  @override
  String get connectOwnAiTitle => 'Connect your own AI';

  @override
  String get connectOwnAiSubtitle =>
      'Let Claude, ChatGPT or Grok manage your wallet';

  @override
  String get financialHubAndSettings => 'Financial hub and settings';

  @override
  String get portfolioStatsActive => 'Active';

  @override
  String get portfolioStatsHistoric => 'Historic';

  @override
  String get portfolioStatAtStake => 'Amount at stake';

  @override
  String get portfolioProfitLoss => 'Profits';

  @override
  String slipCtaAddTo(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Add to long · $amount',
        'other': 'Add to short · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaReduce(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Reduce long · $amount',
        'other': 'Reduce short · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaClose(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Close long',
        'other': 'Close short',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaFlip(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Flip to long · $amount',
        'other': 'Flip to short · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionAdds(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'You hold a long of $size $coin — this adds to it',
        'other': 'You hold a short of $size $coin — this adds to it',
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
            'You hold a long of $size $coin — this reduces it to $remaining $coin',
        'other':
            'You hold a short of $size $coin — this reduces it to $remaining $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionCloses(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'You hold a long of $size $coin — this closes it',
        'other': 'You hold a short of $size $coin — this closes it',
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
            'You hold a long of $size $coin — this closes it and opens a short of $remainder $coin',
        'other':
            'You hold a short of $size $coin — this closes it and opens a long of $remainder $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptAddedTo(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Added to long',
        'other': 'Added to short',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptReduced(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Reduced long · $size $coin',
        'other': 'Reduced short · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptClosed(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Closed long',
        'other': 'Closed short',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptFlipped(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Flipped to long · $size $coin',
        'other': 'Flipped to short · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String get investmentsTotal => 'Investments total';

  @override
  String oneBalanceMovingTo(String amount, String venue) {
    return '$amount moving to $venue';
  }

  @override
  String oneBalanceComingBack(String amount, String venue) {
    return '$amount coming back from $venue';
  }

  @override
  String oneBalanceWaitingToWithdraw(String amount) {
    return '$amount unavailable until balancing completes';
  }

  @override
  String oneBalanceIncoming(String amount) {
    return 'Incoming $amount';
  }

  @override
  String slipAddToInvestments(String amount) {
    return 'Add $amount to Dollars';
  }

  @override
  String slipCtaSideCoin(String side, String coin) {
    return '$side $coin';
  }

  @override
  String slipCtaSideMinimum(String side, String coin) {
    return '$side minimum on $coin';
  }

  @override
  String slipCtaSideAmount(String side, String amount) {
    return '$side $amount';
  }

  @override
  String betPlaceOnSide(String side) {
    return 'Place minimum on $side';
  }

  @override
  String betAmountOnSide(String amount, String side) {
    return '$amount on $side';
  }

  @override
  String slipAddThenOrder(String amount, String order) {
    return 'Add $amount · $order';
  }

  @override
  String slipShortOfMinimum(String amount) {
    return '$amount short of the minimum';
  }

  @override
  String slipAddsToYourPosition(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Adds to your Long',
        'other': 'Adds to your Short',
      },
    );
    return '$_temp0';
  }

  @override
  String betSlipPaysIfYouWin(String side, String amount) {
    return '$side · pays $amount if you win';
  }

  @override
  String get slipMoveFee => 'Move fee';

  @override
  String get slipMoveFromDollars => 'Move from Dollars';

  @override
  String get slipMoveFromBitcoin => 'Move from Bitcoin';

  @override
  String get slipMoveFromInvesting => 'Move from Investing';

  @override
  String get slipMoveFromPredictions => 'Move from Predictions';

  @override
  String get addMoneyToInvestments => 'Add money to Dollars';

  @override
  String get depositFromSpendingWallet => 'Your spending wallet';

  @override
  String depositFromSpendingWalletWithBalance(String amount) {
    return 'Your spending wallet · $amount';
  }

  @override
  String get depositFromAnotherWalletSubtitle =>
      'Get an address to send dollars to';

  @override
  String get portfolioStatOpenPnl => 'Open profits';

  @override
  String multiMoveSendTitle(String amount) {
    return 'Send $amount';
  }

  @override
  String multiMoveTitle(String amount, String destination) {
    return 'Move $amount to $destination';
  }

  @override
  String multiMoveDeliveredRemaining(String delivered, String remaining) {
    return '$delivered delivered · $remaining remaining';
  }

  @override
  String get activityPartlyDone => 'Partly done';

  @override
  String multiMoveStillIn(String amount, String place) {
    return '$amount is still in $place';
  }

  @override
  String multiMovePurchaseWaiting(String amount, String balance) {
    return 'Your $amount is in $balance. Tap to move it to Bitcoin';
  }

  @override
  String multiMoveSendWaiting(String amount, String balance) {
    return 'Your $amount is in $balance. The send didn\'t go through';
  }

  @override
  String get usdReceiveDepositNow => 'Deposit now';

  @override
  String get usdReceiveFromYourWallet => 'From your wallet';

  @override
  String get usdReceiveFromAnotherWallet => 'From another wallet or exchange';

  @override
  String get receiveAnotherCrypto => 'Another crypto';

  @override
  String anotherCryptoCoinsAndMore(String coins) {
    return '$coins and more';
  }

  @override
  String anotherCryptoCoinsPair(String first, String second) {
    return '$first and $second';
  }

  @override
  String get usdWithdrawToYourWallet => 'To your wallet';

  @override
  String get usdWithdrawToAnotherWallet => 'To another wallet or exchange';

  @override
  String get usdWithdrawNow => 'Withdraw now';

  @override
  String slipStepAddingToInvestments(String amount) {
    return 'Adding $amount to Dollars';
  }

  @override
  String get slipStepPreparingPrediction => 'Getting your prediction ready';

  @override
  String get slipStepPreparingOrder => 'Preparing your order';

  @override
  String slipStepPlacingBet(String amount, String side) {
    return 'Placing $amount on $side';
  }

  @override
  String slipStepOpeningOrder(String amount, String side, String market) {
    return 'Opening $amount $side $market';
  }

  @override
  String get slipStepTakingLonger =>
      'Taking longer than expected. Hang tight, almost done.';

  @override
  String slipFundingReadyToPlace(String amount) {
    return 'Your $amount is in Dollars. Tap to place.';
  }

  @override
  String get slipFundingBitcoinBack =>
      'Adding to Dollars didn\'t go through. Your bitcoin is coming back.';

  @override
  String get slipFundingPriceMoved => 'Price moved too fast.';

  @override
  String get slipFundingRoundClosed =>
      'This round closed before your money arrived.';

  @override
  String slipFundingRoundPriceMoved(String price) {
    return 'Price changed to $price while your money was moving.';
  }

  @override
  String slipFundingRoundEnded(String amount) {
    return 'This round ended while your money was moving. Your $amount is in Predictions.';
  }

  @override
  String slipFundingInPredictions(String amount) {
    return 'Your $amount is in Predictions. Tap to try again.';
  }

  @override
  String slipFundingInInvesting(String amount) {
    return 'Your $amount is in Investing. Tap to try again.';
  }

  @override
  String hlMarginStepAdding(String amount, String coin) {
    return 'Adding $amount margin to $coin';
  }

  @override
  String hlMarginFundingReady(String amount) {
    return 'Your $amount is in Dollars. Tap to add margin.';
  }

  @override
  String get positionProtectIt => 'Protect it';

  @override
  String hlRiskLiquidationLong(String market, String price, String amount) {
    return 'If $market falls to $price, this position closes and you lose $amount.';
  }

  @override
  String hlRiskLiquidationShort(String market, String price, String amount) {
    return 'If $market rises to $price, this position closes and you lose $amount.';
  }

  @override
  String polyRiskOutcome(String outcome, String cost, String payout) {
    return 'If $outcome loses, you lose $cost; if it wins, you get $payout.';
  }

  @override
  String moneyStepMovingFrom(String amount, String source) {
    return 'Moving $amount from $source';
  }

  @override
  String moneyStepMovedFrom(String amount, String source) {
    return 'Moved $amount from $source';
  }

  @override
  String moneyStepMovingFromTo(
      String amount, String source, String destination) {
    return 'Moving $amount from $source → $destination';
  }

  @override
  String moneyStepMovedFromTo(
      String amount, String source, String destination) {
    return 'Moved $amount from $source → $destination';
  }

  @override
  String moneyStepMoveFailed(String amount, String source) {
    return '$amount from $source didn\'t move';
  }

  @override
  String moneyStepFellBack(String source, String via) {
    return '$source route busy, going via $via';
  }

  @override
  String moneyStepViaDollars(String source, String via) {
    return '$source going via $via';
  }

  @override
  String moneyStepRouteUnavailable(String source, String via) {
    return '$source route unavailable, going via $via';
  }

  @override
  String moneyStepTooSmallDirect(String source, String via) {
    return 'Too small to go straight from $source, going via $via';
  }

  @override
  String multiMoveOrderWaiting(String amount, String balance) {
    return 'Your $amount is in $balance. The order didn\'t go through';
  }

  @override
  String get moneyStepConverting => 'Converting to pUSD';

  @override
  String get moneyStepConverted => 'Converted to pUSD';

  @override
  String moneyStepGathering(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Waiting for all of it to arrive',
      two: 'Waiting for both to arrive',
    );
    return '$_temp0';
  }

  @override
  String moneyStepGathered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'All of it arrived',
      two: 'Both arrived',
    );
    return '$_temp0';
  }

  @override
  String moneyStepMovingTwo(
      String amount1, String source1, String amount2, String source2) {
    return 'Moving $amount1 from $source1 and $amount2 from $source2';
  }

  @override
  String moneyStepMovingMany(String amount, int count) {
    return 'Moving $amount from $count balances';
  }

  @override
  String get moneyStepApproving => 'Approving spend';

  @override
  String get moneyStepApproved => 'Spend approved';

  @override
  String get moneyStepConfirming => 'Confirming balance';

  @override
  String get moneyStepConfirmed => 'Balance confirmed';

  @override
  String get moneyStepCrediting => 'Crediting to trading balance';

  @override
  String get moneyStepCredited => 'Credited to trading balance';

  @override
  String moneyStepBuying(String amount) {
    return 'Moving $amount to Bitcoin';
  }

  @override
  String moneyStepBought(String amount) {
    return 'Moved $amount to Bitcoin';
  }

  @override
  String get moneyStepArriving => 'Arriving in Bitcoin';

  @override
  String get moneyStepArrived => 'Arrived in Bitcoin';

  @override
  String moneyStepSending(String amount) {
    return 'Sending $amount';
  }

  @override
  String moneyStepSent(String amount) {
    return 'Sent $amount';
  }

  @override
  String moneyStepCompact(String source, String destination, String amount) {
    return '$source → $destination · $amount';
  }

  @override
  String moneyJourneyAt(String place) {
    return 'At $place';
  }

  @override
  String moneyJourneyArrived(int count, int total) {
    return '$count of $total arrived';
  }

  @override
  String get moneyJourneyPlaced => 'Placed!';

  @override
  String cctpRefundReturnedTo(String network, String address) {
    return 'Refunded to your $network address $address.';
  }

  @override
  String get cctpRefundMoveWithWallet =>
      'To move it, use a wallet like MetaMask with the same recovery phrase.';

  @override
  String get cctpRefundContactSupport => 'To move it, contact Support.';

  @override
  String get portfolioSectionPnlCharts => 'Profits';

  @override
  String get portfolioSectionBalances => 'Positions';

  @override
  String balanceChangePastWeek(String change) {
    return '$change past week';
  }

  @override
  String balanceChangePastMonth(String change) {
    return '$change past month';
  }

  @override
  String balanceChangePast3Months(String change) {
    return '$change past 3 months';
  }

  @override
  String balanceChangePastYear(String change) {
    return '$change past year';
  }

  @override
  String balanceChangeAllTime(String change) {
    return '$change all time';
  }

  @override
  String balanceChangeSince(String change, String date) {
    return '$change since $date';
  }

  @override
  String balanceChangeBetween(String change, String start, String end) {
    return '$change, $start – $end';
  }

  @override
  String get balanceNoChangePastWeek => 'No change in the past week';

  @override
  String get balanceNoChangePastMonth => 'No change in the past month';

  @override
  String get balanceNoChangePast3Months => 'No change in the past 3 months';

  @override
  String get balanceNoChangePastYear => 'No change in the past year';

  @override
  String balanceNoChangeSince(String date) {
    return 'No change since $date';
  }

  @override
  String balanceNoChangeBetween(String start, String end) {
    return 'No change, $start – $end';
  }

  @override
  String get balanceChartEmptyBitcoin =>
      'Your balance over time shows here once you hold bitcoin';

  @override
  String get balanceChartEmptyDollars =>
      'Your balance over time shows here once you hold dollars';

  @override
  String get chartPeriodPastDay => 'Past day';

  @override
  String get chartPeriodPastWeek => 'Past week';

  @override
  String get chartPeriodPastMonth => 'Past month';

  @override
  String get chartPeriodPast3Months => 'Past 3 months';

  @override
  String get chartPeriodPastYear => 'Past year';

  @override
  String get chartPeriodAllTime => 'All time';

  @override
  String get chartNoChange => 'No change';

  @override
  String get pnlChartNoHistory =>
      'Your profits show up after your first position.';

  @override
  String get balanceChartNoHistory =>
      'Your balance history starts with your first transaction.';

  @override
  String get pnlChartEmpty =>
      'Your profits show here once you trade or predict';

  @override
  String portfolioPositionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count positions',
      one: '1 position',
    );
    return '$_temp0';
  }

  @override
  String get portfolioBuyingPower => 'Available to invest';

  @override
  String get portfolioNoOpenPositions => 'No open positions';

  @override
  String portfolioRowShares(String shares, String price) {
    return '$shares shares · avg $price';
  }

  @override
  String portfolioRowEntry(String price) {
    return 'entry $price';
  }

  @override
  String get activityOnItsWay => 'On its way';

  @override
  String get investingTradfi => 'Stocks and shares';

  @override
  String get purchaseShort => 'Purchase';

  @override
  String get categoryGroupDiscover => 'Discover';

  @override
  String get categoryGroupMarkets => 'Markets';

  @override
  String get categoryGroupTopics => 'Topics';

  @override
  String get categoryGroupTrendingNow => 'Trending now';

  @override
  String categoryStatMarkets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count markets',
      one: '1 market',
    );
    return '$_temp0';
  }

  @override
  String get categoryStatMostActive => 'Most active';

  @override
  String get categoryStatToday => 'today';

  @override
  String categoryStatVolToday(String amount) {
    return '$amount vol today';
  }

  @override
  String categoryAllOf(String group) {
    return 'All $group';
  }

  @override
  String get searchHomeMovingNow => 'Moving now';

  @override
  String get searchHomeTrendingPredictions => 'Trending predictions';

  @override
  String get barPickMarketGroup => 'Pick a market group';

  @override
  String get barPickMarketGroupSub => 'or ask Sal to find one';

  @override
  String get barShareWithFriends => 'Send to a friend';

  @override
  String get barShareMarketSub => 'Send the market or a prediction';

  @override
  String get barSharePositionSub => 'Send the market or your position';

  @override
  String get shareTheMarket => 'Send the market';

  @override
  String get shareTheMarketSub => 'They get a link to look at it';

  @override
  String get shareThisPosition => 'Send this position';

  @override
  String get shareThisPositionSub => 'The market and how you\'re doing';

  @override
  String get sendThisPrediction => 'Send this prediction';

  @override
  String get sendThisInvestment => 'Send this investment';

  @override
  String get sendThisPickSub => 'They get your pick, ready to place';

  @override
  String sharePickOn(String outcome, String title) {
    return '$outcome on $title';
  }

  @override
  String get portfolioInvestedLabel => 'Invested';

  @override
  String get portfolioAvailableLabel => 'Available';

  @override
  String get balanceNoHistoryTitle => 'No balance history yet';

  @override
  String get balanceNoHistorySub => 'It starts with your first transaction.';

  @override
  String balanceGoalLevel(int level) {
    return 'Level $level';
  }

  @override
  String get balanceLevelName0 => 'Kute Nap';

  @override
  String get balanceLevelName1 => 'Kute Coin';

  @override
  String get balanceLevelName2 => 'Kute Stack';

  @override
  String get balanceLevelName3 => 'Kute Podium';

  @override
  String get balanceLevelName4 => 'Kute Briefcase';

  @override
  String get balanceLevelName5 => 'Kute Vault';

  @override
  String get balanceLevelName6 => 'Kute Tower';

  @override
  String get balanceLevelName7 => 'Kute Bars';

  @override
  String get balanceLevelName8 => 'Kute Heap';

  @override
  String get balanceLevelName9 => 'Kute Crown';

  @override
  String get balanceLevelName10 => 'Kute Legend';

  @override
  String get balanceLevelName11 => 'Off the Kute charts';

  @override
  String balanceGoalProgress(int percent, String goal) {
    return '$percent% to $goal';
  }

  @override
  String get balanceGoalsHeading => 'Goals';

  @override
  String get balanceGoalsTab => 'Goals';

  @override
  String get balanceLadderTitle => 'Levels';

  @override
  String balanceLadderFrom(String amount) {
    return 'From $amount';
  }

  @override
  String balanceLadderUnder(String amount) {
    return 'Under $amount';
  }

  @override
  String get balanceGoalNext => 'Next goal';

  @override
  String balanceGoalToGo(String amount) {
    return '$amount to go';
  }

  @override
  String balanceGoalChartLabel(String goal) {
    return 'Next $goal';
  }

  @override
  String balanceGoalMove(String amount) {
    return 'Move $amount to Dollars';
  }

  @override
  String get balanceGoalMovePlain => 'Move to Dollars';

  @override
  String balanceMilestonePassed(String amount) {
    return 'You passed $amount';
  }

  @override
  String get balanceMilestonePassedLine =>
      'Bitcoin and Dollars together. Sal is acting like it\'s nothing.';

  @override
  String get pnlNoHistoryTitle => 'No profits yet';

  @override
  String get pnlByVenue => 'By venue';

  @override
  String get portfolioPnlAllVenues => 'All';

  @override
  String portfolioOpenPnlNotCharted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count positions not charted (history unavailable)',
      one: '1 position not charted (history unavailable)',
    );
    return '$_temp0';
  }

  @override
  String portfolioHeroUp(String amount) {
    return 'Up $amount';
  }

  @override
  String portfolioHeroDown(String amount) {
    return 'Down $amount';
  }

  @override
  String portfolioPnlYoureUp(String amount) {
    return 'You\'re up $amount';
  }

  @override
  String portfolioPnlYoureDown(String amount) {
    return 'You\'re down $amount';
  }

  @override
  String get portfolioPnlFromClosed => 'From closed positions';

  @override
  String get portfolioPnlOnOpen => 'On open positions';

  @override
  String get portfolioPnlByProduct => 'By product';

  @override
  String get portfolioClosedPositions => 'Closed positions';

  @override
  String get portfolioBrowseInvesting => 'Browse Investing';

  @override
  String get dollarsStartInvesting => 'Start investing';

  @override
  String get activityFilterTrades => 'Trades';

  @override
  String get activityFilterPayouts => 'Payouts';

  @override
  String get activityFilterTransfers => 'Transfers';

  @override
  String activityRowClosedLong(String coin) {
    return 'Closed $coin long';
  }

  @override
  String activityRowClosedShort(String coin) {
    return 'Closed $coin short';
  }

  @override
  String get pnlStatRealisedAllTime => 'All time realised';

  @override
  String get pnlStatUnrealisedAllTime => 'All time unrealised';

  @override
  String portfolioInvestedInVenue(String venue) {
    return 'Invested in $venue';
  }

  @override
  String get pnlStatWinRate => 'Win rate';

  @override
  String get portfolioAllTime => 'All time';

  @override
  String get barWhatIsThis => 'What is this?';

  @override
  String get barReceiveExplainSub => 'Sal explains how receiving works';

  @override
  String get barReceiveQuestion =>
      'Explain this receive screen: the QR, the Lightning address, Unified vs Bitcoin only vs Lightning only, and what \'Also accepts\' means';

  @override
  String get barScannerLabel => 'What can I scan?';

  @override
  String get barScannerQuestion =>
      'What can I scan with Kute\'s scanner: addresses, invoices, QR codes, and what happens after a scan?';

  @override
  String get barBackupLabel => 'Why back up?';

  @override
  String get barBackupQuestion =>
      'Why should I back up my wallet, what is the recovery phrase, and how do I keep it safe?';

  @override
  String get barReceiptLabel => 'What happened here?';

  @override
  String get barReceiptQuestion =>
      'Explain this transaction receipt: what moved, the fees, the status and what each line means';

  @override
  String get barAskSalSub => 'Ask Sal about this screen';

  @override
  String get barMoveMoney => 'Move money';

  @override
  String get barMoveMoneySub => 'ask Sal where it should go';

  @override
  String get barAskWhatNext => 'Ask Sal what happens next';

  @override
  String get barAskAboutKute => 'Ask Sal about Kute';

  @override
  String get searchHomeRecent => 'Recent';

  @override
  String get searchHomeClear => 'Clear';

  @override
  String get searchScopeTitle => 'Search in';

  @override
  String get searchShowMore => 'Show more';

  @override
  String get shareSendToAnyone => 'Send to anyone';

  @override
  String get shareSendToAnyoneSubtitle => 'A link they claim with Kute';

  @override
  String get shareWhoIsItFor => 'Who is it for?';

  @override
  String get shareFirstNameHint => 'First name (optional)';

  @override
  String get shareCreateLink => 'Create link';

  @override
  String get shareCreatingLink => 'Creating link';

  @override
  String get shareCreateFailed => 'Could not create the link. Try again.';

  @override
  String shareAmountInBitcoin(String amount) {
    return '$amount in Bitcoin';
  }

  @override
  String shareMessageNamed(String name, String amount, String url) {
    return '$name, I sent you $amount with Kute. Claim it here: $url';
  }

  @override
  String shareMessageUnnamed(String amount, String url) {
    return 'I sent you $amount with Kute. Claim it here: $url';
  }

  @override
  String shareMessagePredictionNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, I sent you a prediction on Kute: $outcome on $title, $amount. Claim it: $url';
  }

  @override
  String shareMessagePredictionUnnamed(
      String outcome, String title, String amount, String url) {
    return 'I sent you a prediction on Kute: $outcome on $title, $amount. Claim it: $url';
  }

  @override
  String shareMessageInvestmentNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, I sent you an investment on Kute: $outcome on $title, $amount. Claim it: $url';
  }

  @override
  String shareMessageInvestmentUnnamed(
      String outcome, String title, String amount, String url) {
    return 'I sent you an investment on Kute: $outcome on $title, $amount. Claim it: $url';
  }

  @override
  String shareLinkSentWaiting(String name) {
    return 'Link sent · waiting for $name to claim';
  }

  @override
  String get shareLinkSentWaitingUnnamed => 'Link sent · waiting to be claimed';

  @override
  String get shareLinkClaimedReady => 'Claimed · ready to send';

  @override
  String get shareLinkPaid => 'Sent';

  @override
  String get shareLinkCancelled => 'Cancelled';

  @override
  String get shareLinkExpired => 'Expired';

  @override
  String get shareLinkCancel => 'Cancel link';

  @override
  String get shareLinkCancelFailed => 'Could not cancel the link. Try again.';

  @override
  String get shareLinkShareAgain => 'Share again';

  @override
  String get sharePendingLinksTitle => 'Links you sent';

  @override
  String shareClaimedPromptTitle(String name, String amount) {
    return '$name claimed your $amount';
  }

  @override
  String shareClaimedPromptTitleUnnamed(String amount) {
    return 'Your $amount was claimed';
  }

  @override
  String get shareClaimedPromptBody =>
      'Send it now to finish. It leaves your wallet only when you confirm.';

  @override
  String get shareSendNow => 'Send now';

  @override
  String get shareLater => 'Later';

  @override
  String get storageWarningBackupTitle => 'Write down your 12 words';

  @override
  String get storageWarningBackupBody =>
      'This wallet lives in this browser. The browser can erase a site\'s data if you don\'t open it for 7 days. Your 12 words are the only way to get it back.';

  @override
  String get storageWarningHomeScreenTitle => 'Add Kute to your Home Screen';

  @override
  String get storageWarningHomeScreenBody =>
      'On your Home Screen, Kute keeps its data even when you don\'t open it for a while. Open the Share menu, then choose Add to Home Screen. Kute there starts empty: tap Log in and enter your 12 words.';

  @override
  String get storageWarningDockTitle => 'Add Kute to your Dock';

  @override
  String get storageWarningDockBody =>
      'In Safari, choose File, then Add to Dock. Kute then opens from your Dock as its own app, apart from Safari. It starts empty: choose Log in and enter your 12 words.';

  @override
  String get shareSendFailed =>
      'Could not send. Kute will ask again next time it opens.';

  @override
  String claimTitle(String sender, String amount) {
    return '$sender sent you $amount';
  }

  @override
  String get claimSomeone => 'Someone';

  @override
  String claimMarketLine(String market) {
    return 'for a prediction on $market';
  }

  @override
  String get claimButton => 'Claim';

  @override
  String get claimClaiming => 'Claiming';

  @override
  String get claimOnItsWay => 'On its way';

  @override
  String claimArrivesWhenOpens(String sender) {
    return 'It arrives when $sender opens Kute.';
  }

  @override
  String claimSentPrediction(String sender) {
    return '$sender sent you a prediction';
  }

  @override
  String claimSentInvestment(String sender) {
    return '$sender sent you an investment';
  }

  @override
  String claimPickAmount(String outcome, String amount) {
    return '$outcome · $amount';
  }

  @override
  String claimWaitingForSender(String sender) {
    return 'Waiting for $sender to send it';
  }

  @override
  String claimArrivedInDollars(String amount) {
    return '$amount is in your Dollars';
  }

  @override
  String get claimPlacePrediction => 'Place the prediction';

  @override
  String get claimPlaceInvestment => 'Place the investment';

  @override
  String get claimOpenMarket => 'Open the market';

  @override
  String get claimAlreadyClaimed => 'This link was already claimed.';

  @override
  String get claimExpired => 'This link has expired.';

  @override
  String get claimUnavailable => 'This link is not available.';

  @override
  String get claimFailed => 'Could not claim. Try again.';

  @override
  String get claimNeedsWallet =>
      'Your wallet is still getting ready. Try again in a moment.';

  @override
  String get shareMarketShareLink => 'Send the link';

  @override
  String shareMarketLookAt(String title, String link) {
    return 'Look at this on Kute: $title $link';
  }

  @override
  String shareMarketChance(String chance) {
    return '$chance% chance';
  }

  @override
  String get sendRecipientSearchHint => 'Name, phone or any crypto address';

  @override
  String get sendRecipientSearchHintNoPhone => 'Name or any crypto address';

  @override
  String get sendMoveToYourDollars => 'Move to your Dollars';

  @override
  String get sendMoveToYourBitcoin => 'Move to your Bitcoin';

  @override
  String sendWhatTitle(String name) {
    return 'Send to $name';
  }

  @override
  String get sendWhatSubtitle => 'What are you sending?';

  @override
  String get sendWhatGift => 'A prediction or investment';

  @override
  String get sendDollarsTitle => 'Send dollars';

  @override
  String sendCoinTitle(String coin) {
    return 'Send $coin';
  }

  @override
  String get sendContacts => 'Contacts';

  @override
  String get sendToAFriend => 'Send to a friend';

  @override
  String get sendToAFriendSub => 'They claim it with Kute, no wallet needed';

  @override
  String get sendDollarsToAFriend => 'Send dollars to a friend';

  @override
  String get sendSomeoneElse => 'Someone else';

  @override
  String get sendAllowContactsInSettings => 'Allow contacts in Settings';

  @override
  String get sendAllowContactsInSettingsSub =>
      'Kute can only show contacts you allow';

  @override
  String get sendNoContactsMatch => 'No contacts match';

  @override
  String get sendContactsSearchHint => 'Search contacts';

  @override
  String get sendContactsSeeYours => 'See your contacts';

  @override
  String get sendContactsSeeYoursSub => 'Send to friends from your phone book';

  @override
  String sendLinkToPhone(String phone) {
    return 'Send a link to $phone';
  }

  @override
  String get sendBadgeKute => 'On Kute';

  @override
  String get sendBadgeLightning => 'Lightning address';

  @override
  String get usdReceiveFromYourBitcoin => 'From your Bitcoin';

  @override
  String get receiveFromYourDollars => 'From your Dollars';

  @override
  String usdDollarsBalanceLine(String amount) {
    return '$amount in Dollars';
  }

  @override
  String get receiveBitcoinAndLightning => 'Bitcoin and Lightning';

  @override
  String get sendRailBitcoinOnchain => 'Bitcoin · on-chain';

  @override
  String get sendRailLightning => 'Lightning';

  @override
  String get sendRailSpark => 'Spark';

  @override
  String usdSendNotNetworkAddress(String network) {
    return 'Not an $network address';
  }

  @override
  String usdSendResolvedRail(String network, String asset) {
    return '$network · $asset';
  }

  @override
  String get sendPickMarket => 'Send a prediction or investment';

  @override
  String get sendPickMarketSub => 'Search a market, then pick the side';

  @override
  String get sendPickMarketSearchHint => 'Search predictions and investing';

  @override
  String get sendPickMarketNoResults => 'Nothing matches';

  @override
  String get sendPickSideSub => 'Pick the side they get';

  @override
  String get shareSendAgainWhatsApp => 'Send again via WhatsApp';

  @override
  String get shareSendAgainSms => 'Send again via SMS';

  @override
  String get sendToLabel => 'Send to';

  @override
  String get predictionsChance => 'chance';

  @override
  String get actionSoon => 'Soon';

  @override
  String get sendDollarsCaption => '\$ · stocks · ₿';

  @override
  String get buyDollarsAction => 'Buy dollars';

  @override
  String get passkeyPrfUnsupportedTitle =>
      'This password manager can\'t hold your Kute wallet';

  @override
  String get passkeyPrfUnsupportedBody =>
      'It doesn\'t support the key Kute needs, so nothing was created.';

  @override
  String get passkeyPrfUseApplePasswords => 'Use Apple Passwords';

  @override
  String get passkeyPrfUseGooglePasswordManager =>
      'Use Google Password Manager';

  @override
  String get passkeyPrfPickApplePasswords => 'Pick Passwords when asked';

  @override
  String get passkeyPrfPickGooglePasswordManager =>
      'Pick Google Password Manager when asked';

  @override
  String get passkeyPrfUsePhraseInstead => 'Use a recovery phrase instead';

  @override
  String get passkeyPrfTryAgain => 'Try again';

  @override
  String get passkeyPrfSignInTitle =>
      'This password manager didn\'t return your Kute key';

  @override
  String get passkeyPrfSignInBody =>
      'Nothing was changed. Try again and pick the password manager that holds your Kute passkey.';

  @override
  String get passkeyPrfRestoreBody =>
      'It doesn\'t support the key Kute needs to open your wallet. Restore with your recovery phrase instead.';

  @override
  String get passkeyPrfRestoreWithPhrase => 'Restore with your recovery phrase';

  @override
  String get passkeyChoiceWorksWithApple => 'Works with Apple Passwords';

  @override
  String get passkeyChoiceWorksWithGoogle =>
      'Works with Google Password Manager';

  @override
  String get sendRecipientSendingTo => 'Sending to';

  @override
  String get sendRecipientChange => 'Change';

  @override
  String get sendOtherContacts => 'Other contacts';

  @override
  String get chartSheetTitle => 'Chart';

  @override
  String get chartIndEmaNote => 'Short-term trend, quick to turn';

  @override
  String get chartIndBb => 'Bollinger bands';

  @override
  String get chartIndBbNote => 'How far the price usually swings';

  @override
  String get chartIndRsiNote => 'Whether buying or selling is overstretched';

  @override
  String get chartIndMacdNote => 'Momentum turning up or down';

  @override
  String get chartIndVwapNote => 'Average price paid, weighted by volume';

  @override
  String get chartIndVolumeNote => 'How much traded each bar';

  @override
  String get chartReset => 'Reset';

  @override
  String chartPaneLimit(String name) {
    return '$name is off: two fit below the chart';
  }

  @override
  String get chartToolCursor => 'Cursor';

  @override
  String get chartToolHorizontalLine => 'Horizontal line';

  @override
  String get chartToolPriceLine => 'Price line';

  @override
  String get chartPriceLines => 'Price lines';

  @override
  String get chartPriceLineNew => 'New line';

  @override
  String get chartPriceLineNewNote => 'Checked only while Kute is open';

  @override
  String get chartPriceLineAbove => 'Above the price';

  @override
  String get chartPriceLineBelow => 'Below the price';

  @override
  String chartPriceLineReachedOn(String when) {
    return 'Reached $when';
  }

  @override
  String chartPriceLineReachedToast(String coin, String price) {
    return '$coin reached $price';
  }

  @override
  String chartPriceLineLimit(int count) {
    return 'You have $count price lines. Remove one to add another.';
  }

  @override
  String get chartPriceLineAtPrice =>
      'That is the price now. Pick a level above or below it.';

  @override
  String get chartPriceLineTooFar =>
      'That is too far from the price. Pick a closer level.';

  @override
  String get chartPriceLineRemoveTitle => 'Remove this price line?';

  @override
  String chartPriceLineRemoveBody(String coin, String price) {
    return '$coin at $price';
  }

  @override
  String get chartPriceLineRemoveCta => 'Remove';

  @override
  String get chartMoreTools => 'More';

  @override
  String get chartColor => 'Color';

  @override
  String get chartBlueColor => 'Blue';

  @override
  String get chartLineSolid => 'Solid line';

  @override
  String get chartLineDashed => 'Dashed line';

  @override
  String get chartExtendLine => 'Extend to the right';

  @override
  String get chartLock => 'Lock';

  @override
  String get chartUnlock => 'Unlock';

  @override
  String get chartDuplicate => 'Duplicate';

  @override
  String chartHintTapFirstPoint(String tool) {
    return 'Tap the first point: $tool';
  }

  @override
  String get chartHintTapSecondPoint => 'Now tap the second point.';

  @override
  String chartHintToolKept(String tool) {
    return '$tool stays on. Tap it to stop.';
  }

  @override
  String get chartHintLocked => 'Locked. Unlock it to move it.';

  @override
  String get chartHintPickToolKeep =>
      'Pick a tool. Double-tap one to keep it on.';

  @override
  String hlAboutTradedOn(String venue, String kind) {
    return 'Traded on $venue · $kind';
  }

  @override
  String hlAboutMarketLabel(String name, String ticker) {
    return '$name ($ticker)';
  }

  @override
  String hlAboutFallbackBuilder(String market, String kind, String venue) {
    return '$market · $kind traded on $venue via Hyperliquid.';
  }

  @override
  String hlAboutFallbackMain(String market, String kind) {
    return '$market · $kind traded on Hyperliquid.';
  }

  @override
  String get hlAboutKindCryptoPerp => 'a perpetual on a crypto token';

  @override
  String get hlAboutKindStockPerp => 'a stock-linked perpetual';

  @override
  String get hlAboutKindCommodityPerp => 'a commodity-linked perpetual';

  @override
  String get hlAboutKindIndexPerp => 'an index-linked perpetual';

  @override
  String get hlAboutKindFxPerp => 'a currency-pair perpetual';

  @override
  String get hlAboutKindPreIpoPerp =>
      'a perpetual on a private company before its IPO';

  @override
  String get hlAboutKindRatesPerp => 'an interest-rate perpetual';

  @override
  String get hlAboutKindPerp => 'a perpetual';

  @override
  String get hlAboutKindSpot => 'a spot token';

  @override
  String get hlAboutKindStockSpot => 'a spot token tracking a stock';

  @override
  String get hlAboutKindCommoditySpot => 'a spot token tracking a commodity';

  @override
  String get hlAboutKindIndexSpot => 'a spot token tracking an index';

  @override
  String get receiptAskWhatHappened => 'What happened here?';

  @override
  String receiptCardOnSide(String side) {
    return 'I\'m on $side';
  }

  @override
  String get receiptCardEntryChance => 'Chance when I got in';

  @override
  String get receiptCardCashedOut => 'Cashed out';

  @override
  String receiptCardSoldFor(String amount) {
    return 'Sold for $amount';
  }

  @override
  String get receiptCardNotThisTime => 'Not this time';

  @override
  String get receiptCardPaidOut => 'Paid out';

  @override
  String get receiptCardMoved => 'Moved';

  @override
  String get receiptEdgeNoBank => 'No bank was harmed in this payment.';

  @override
  String get receiptEdgeSentNext => 'Sent. Next.';

  @override
  String get receiptEdgeLanded => 'Landed. No forms were filled.';

  @override
  String get receiptEdgeIncoming => 'On its way. Patience is a feature.';

  @override
  String get receiptEdgeMoved => 'Same money. Better spot.';

  @override
  String get receiptEdgeStacked => 'Stacked a little more.';

  @override
  String get receiptEdgeTookSome => 'Took some off the table.';

  @override
  String get receiptEdgeLockedIn => 'Locked in. Now we wait.';

  @override
  String get receiptEdgeOnRecord => 'My call. On the record.';

  @override
  String get receiptEdgeTookWin => 'Took the win and left.';

  @override
  String get receiptEdgeCutIt => 'Cut it. Moved on.';

  @override
  String get receiptEdgeInAndOut => 'In and out.';

  @override
  String get receiptEdgeWrongToday => 'Wrong today. Back tomorrow.';

  @override
  String get receiptEdgeLesson => 'Lesson paid in full.';

  @override
  String get receiptEdgeCollected => 'Called it. Collected it.';

  @override
  String get receiptEdgeOpened => 'In. Now it\'s up to the market.';

  @override
  String get receiptResult => 'Result';

  @override
  String get categoryFilterPrompt => 'Filter';

  @override
  String activityPaidFrom(String source) {
    return 'Paid from $source';
  }

  @override
  String activityPaidFromBoth(String first, String second) {
    return 'Paid from $first and $second';
  }

  @override
  String predictNextWindow(String time) {
    return 'Next · $time';
  }

  @override
  String predictRoundWindow(String asset, String start, String end) {
    return '$asset up or down · $start–$end';
  }

  @override
  String predictUpOrDownCompact(String asset, int minutes) {
    return '$asset up or down · ${minutes}m';
  }

  @override
  String get sendFrequent => 'Frequent';

  @override
  String get sendAllContacts => 'All contacts';

  @override
  String get shareCardReadyTitle => 'Your card is ready';

  @override
  String shareCardToday(String change) {
    return '$change today';
  }

  @override
  String shareCardForNamed(String name) {
    return 'For $name';
  }

  @override
  String get shareCardForYou => 'For you';

  @override
  String shareCardPickForNamed(String name) {
    return '$name, a pick for you';
  }

  @override
  String get shareCardPickForYou => 'A pick for you';

  @override
  String get shareCardInvestmentForYou => 'An investment for you';

  @override
  String shareCardInvestmentForNamed(String name) {
    return '$name, an investment for you';
  }

  @override
  String shareCardPositionInvest(String side, String asset) {
    return '$side $asset';
  }

  @override
  String shareCardOutcomeToWin(String outcome) {
    return '$outcome to win';
  }

  @override
  String shareCardInBitcoin(String amount) {
    return 'in bitcoin · $amount';
  }

  @override
  String get shareCardClaimOnKute => 'Claim it on Kute';

  @override
  String get shareEdgeStockEarly => 'Some of us buy before the headlines.';

  @override
  String shareEdgeStockWelcome(String change) {
    return 'Up $change. You\'re welcome.';
  }

  @override
  String shareEdgeStockToldYou(String name) {
    return 'Told you $name.';
  }

  @override
  String get shareEdgeStockDiscount => 'Discount, not disaster.';

  @override
  String get shareEdgeStockPanic => 'Buying while you panic.';

  @override
  String shareEdgePredictionEarly(String chance) {
    return '$chance says I\'m early, not wrong.';
  }

  @override
  String shareEdgePredictionCrowd(String chance) {
    return 'The crowd is $chance wrong.';
  }

  @override
  String get shareEdgePredictionDare => 'Take the other side. I dare you.';

  @override
  String get shareEdgePredictionPolitics =>
      'Polls are opinions. This is money.';

  @override
  String shareEdgePredictionSports(String outcome) {
    return '$outcome or bust.';
  }

  @override
  String get shareEdgeMoneyWisely => 'Spend it wisely. Or don\'t.';

  @override
  String get shareEdgeMoneyFlex => 'Consider this a flex.';

  @override
  String get shareEdgeMoneyBitcoin => 'Free bitcoin. Rare sight.';

  @override
  String get shareEdgeBragPattern => 'Not luck. Pattern recognition.';

  @override
  String shareEdgeBragScrolling(String amount) {
    return '$amount while you were scrolling.';
  }

  @override
  String get shareEdgeBragStillTrading => 'Down bad, still trading.';

  @override
  String shareEdgeBragCharacter(String amount) {
    return 'Character building, $amount at a time.';
  }

  @override
  String get shareEdgePatience => 'Patience is a position.';

  @override
  String shareCardChanceOf(String outcome) {
    return 'Chance of $outcome';
  }

  @override
  String shareCardAmountOn(String amount, String outcome) {
    return '$amount on $outcome';
  }

  @override
  String get bragMyPosition => 'My position';

  @override
  String get shareCardOutcomeYes => 'Yes';

  @override
  String get shareCardOutcomeNo => 'No';

  @override
  String shareCardHeadlineUp(String name, String price, String change) {
    return '$name is $price, up $change today';
  }

  @override
  String shareCardHeadlineDown(String name, String price, String change) {
    return '$name is $price, down $change today';
  }

  @override
  String shareCardHeadlineIs(String name, String price) {
    return '$name is $price';
  }

  @override
  String shareCardHeadlinePreIpo(String name, String price) {
    return '$name trades at an implied $price';
  }

  @override
  String shareCardHeadlineBarrel(String name, String price) {
    return '$name at $price a barrel';
  }

  @override
  String shareCardHeadlineOunce(String name, String price) {
    return '$name at $price an ounce';
  }

  @override
  String shareCardHeadlineAt(String name, String price) {
    return '$name at $price';
  }

  @override
  String shareCardHeadlinePoliticsNamed(String outcome, String chance) {
    return 'Markets give $outcome a $chance chance';
  }

  @override
  String shareCardHeadlinePoliticsBinary(String chance) {
    return 'Markets give it a $chance chance';
  }

  @override
  String shareCardHeadlineSportsVs(
      String outcome, String chance, String opponent) {
    return '$outcome are $chance favourites vs $opponent';
  }

  @override
  String shareCardHeadlineSportsFav(String outcome, String chance) {
    return '$outcome are $chance favourites';
  }

  @override
  String shareCardHeadlineSportsToWin(String outcome, String chance) {
    return '$outcome: $chance to win';
  }

  @override
  String shareCardHeadlineCryptoBinary(String chance) {
    return '$chance odds it happens';
  }

  @override
  String shareCardHeadlineCryptoNamed(String chance, String outcome) {
    return '$chance odds on $outcome';
  }

  @override
  String shareCardHeadlineEconomyBinary(String chance) {
    return '$chance chance it happens';
  }

  @override
  String shareCardHeadlineEconomyNamed(String chance, String outcome) {
    return '$chance chance of $outcome';
  }

  @override
  String shareCardHeadlineSayYes(String chance) {
    return '$chance say yes';
  }

  @override
  String shareCardHeadlineSayNo(String chance) {
    return '$chance say no';
  }

  @override
  String shareCardHeadlineFallback(String outcome, String chance) {
    return '$outcome: $chance chance';
  }

  @override
  String claimCardFromFriendNamed(String name) {
    return '$name, a friend sent you';
  }

  @override
  String get claimCardFromFriend => 'A friend sent you';

  @override
  String claimCardPickNamed(String name) {
    return '$name, a friend sent you a pick';
  }

  @override
  String get claimCardPick => 'A friend sent you a pick';

  @override
  String get claimCardTapClaim => 'It\'s yours. Tap claim.';

  @override
  String get bragWonCaps => 'Called it';

  @override
  String bragWonFrom(String entry) {
    return 'Won from $entry';
  }

  @override
  String bragWonPaidPayout(String paid, String payout) {
    return 'Paid $paid · Paid out $payout';
  }

  @override
  String get bragWonAction => 'Show off this win';

  @override
  String get bragEdgeWonReceipts => 'Resolved. Receipts attached.';

  @override
  String bragEdgeWonAgedWell(String entry) {
    return 'In at $entry. Aged well.';
  }

  @override
  String bragEdgeWonRight(String amount) {
    return '$amount for being right.';
  }

  @override
  String get challengeToggle => 'Challenge them';

  @override
  String get challengeToggleSub => 'Dare them to take the other side';

  @override
  String get challengeCaps => 'I dare you';

  @override
  String challengeCapsNamed(String name) {
    return '$name, I dare you';
  }

  @override
  String get challengeCapsRecipient => 'A friend dares you';

  @override
  String challengeCapsRecipientNamed(String name) {
    return '$name, a friend dares you';
  }

  @override
  String get challengeMySide => 'My side';

  @override
  String get challengeFriendSide => 'Friend\'s side';

  @override
  String get challengeYourSide => 'Your side?';

  @override
  String challengeStake(String amount) {
    return '$amount to play, on me';
  }

  @override
  String challengeEdgeWrong(String side) {
    return 'I\'m on $side. Think I\'m wrong? Take the other side.';
  }

  @override
  String challengeEdgeFight(String side) {
    return 'I say $side. Wanna fight me?';
  }

  @override
  String challengeEdgeProve(String side) {
    return '$side. Prove me wrong.';
  }

  @override
  String challengeEdgeMove(String side) {
    return 'I picked $side. Your move.';
  }

  @override
  String get shareEdgeMoneyNoStrings => 'No strings attached. I checked.';

  @override
  String get shareEdgeMoneyMakeItText => 'Money, but make it a text.';

  @override
  String get shareEdgeMoneyLowBar => 'Faster than a bank. Low bar.';

  @override
  String get shareEdgeMoneyNoForms => 'No forms. No small talk.';

  @override
  String get shareEdgeMoneyActNatural => 'Surprise. Act natural.';

  @override
  String get shareEdgeMoneyInAdvance => 'You\'re welcome, in advance.';

  @override
  String shareEdgeMoneyNoQuestions(String amount) {
    return '$amount, no questions asked.';
  }

  @override
  String get shareEdgeMoneyNotALoan => 'A gift. Not a loan. Probably.';

  @override
  String get shareEdgeMoneyAllAtOnce => 'Don\'t spend it all at once.';

  @override
  String get shareEdgeMoneyGetUsed => 'Don\'t get used to this.';

  @override
  String get shareEdgeMoneyLittleEgo => 'Sent with love. And a little ego.';

  @override
  String get shareEdgeMoneyNoBank => 'No bank was consulted.';

  @override
  String get shareEdgeMoneyHandlePatience => 'Bitcoin. Handle with patience.';

  @override
  String get shareEdgeMoneyStackResponsibly => 'Stack responsibly.';

  @override
  String get shareEdgeMoneyNoLecture => 'Bitcoin. No lecture included.';

  @override
  String get shareEdgeMoneyTinySats => 'Small sats. Big responsibility.';

  @override
  String get shareEdgeMoneySameDollars => 'Digital dollars. Same dollars.';

  @override
  String get shareEdgeMoneyNoEnvelope => 'Cash, minus the envelope.';

  @override
  String get shareEdgeMoneyNoExchange => 'Dollars. No airport exchange rate.';

  @override
  String get shareEdgePickScreenshot => 'My call. Screenshot this.';

  @override
  String get shareEdgePickSaidFirst => 'Filed under: things I said first.';

  @override
  String shareEdgePickFinalAnswer(String side) {
    return '$side. Final answer.';
  }

  @override
  String get shareEdgePickStrongOpinion => 'Not advice. Just a strong opinion.';

  @override
  String get shareEdgePickDidReading => 'I did the reading. Mostly.';

  @override
  String get shareEdgePickToldYouSo => 'Saving this for the told-you-so.';

  @override
  String get shareEdgePickConviction => 'Conviction looks good on me.';

  @override
  String get shareEdgePickNotFree => 'Opinions are free. This one isn\'t.';

  @override
  String shareEdgePickAmountSays(String amount, String side) {
    return '$amount says $side.';
  }

  @override
  String get shareEdgePickLowDrama => 'Low drama. High conviction.';

  @override
  String get shareEdgePickInsufferable => 'I\'ll be insufferable if this hits.';

  @override
  String get shareEdgePickRevolutionary =>
      'Backing the favourite. Revolutionary.';

  @override
  String shareEdgePickSmartCrowd(String chance) {
    return '$chance agree. Smart crowd.';
  }

  @override
  String get shareEdgePickSafePick => 'Safe pick. Still a pick.';

  @override
  String get shareEdgePickWithOdds => 'Went with the odds. Shocking.';

  @override
  String get shareEdgePickOnPurpose => 'Underdog. On purpose.';

  @override
  String shareEdgePickOnlySee(String chance) {
    return 'Only $chance see it. Fine by me.';
  }

  @override
  String get shareEdgePickLongShot => 'Long shot. Short explanation.';

  @override
  String get shareEdgePickContrarian => 'Contrarian, not confused.';

  @override
  String get shareEdgeTopicDebates => 'Debates are noise. Odds aren\'t.';

  @override
  String get shareEdgeTopicCoach => 'Everyone\'s a coach today.';

  @override
  String get shareEdgeTopicVolatility =>
      'Volatility included. No extra charge.';

  @override
  String get shareEdgeTopicMinutes => 'Read the minutes. All of them.';

  @override
  String get shareEdgeMarketPickOrWatch => 'Pick a side. Or just watch.';

  @override
  String get shareEdgeMarketHasOdds => 'Opinions are free. This one has odds.';

  @override
  String get shareEdgeMarketUntilResolves =>
      'Everyone\'s an expert until it resolves.';

  @override
  String get shareEdgeMarketGroupChat => 'Group chat, meet the odds.';

  @override
  String get shareEdgeMarketHotTakes => 'Hot takes welcome. Odds attached.';

  @override
  String get shareEdgeMarketJustMarket => 'Not advice. Just the market.';

  @override
  String get shareEdgeMarketOddsMove => 'The odds move. The question doesn\'t.';

  @override
  String get shareEdgeMarketYourCall => 'Your call. No pressure.';

  @override
  String get shareEdgeMarketDiscuss => 'Discuss. Calmly.';

  @override
  String get shareEdgeMarketWhereLand => 'Where do you land?';

  @override
  String shareEdgeMarketSayDiscuss(String chance, String side) {
    return '$chance say $side. Discuss.';
  }

  @override
  String get shareEdgeMarketHarder => 'Yes or no. Harder than it sounds.';

  @override
  String get shareEdgeMarketTwoAnswers => 'One question. Two answers.';

  @override
  String shareEdgeMarketNotGuarantee(String chance) {
    return '$chance isn\'t a guarantee.';
  }

  @override
  String get shareEdgeMarketFeelings =>
      'Simple question. Complicated feelings.';

  @override
  String get shareEdgeMarketLikely => 'Likely isn\'t certain.';

  @override
  String shareEdgeMarketLeads(String leader) {
    return '$leader leads. Nothing\'s settled.';
  }

  @override
  String shareEdgeMarketCoronation(String chance) {
    return '$chance isn\'t a coronation.';
  }

  @override
  String shareEdgeMarketHistoryWait(String leader) {
    return 'The chart says $leader. History says wait.';
  }

  @override
  String get shareEdgeMarketAskTomorrow =>
      'Front-runner today. Ask again tomorrow.';

  @override
  String get shareEdgeMarketCrowdedField => 'Crowded field. One answer.';

  @override
  String shareEdgeMarketStayTuned(String leader, String chance) {
    return '$leader at $chance. Stay tuned.';
  }

  @override
  String get shareEdgeMarketLeadingNotWinning => 'Leading isn\'t winning.';

  @override
  String get shareEdgeMarketNotSureThing => 'Favourite, not a sure thing.';

  @override
  String get shareEdgeMarketUpsets => 'Upsets happen. So do favourites.';

  @override
  String get shareEdgeMarketGameDecides =>
      'The game decides. Not the comments.';

  @override
  String get shareEdgeMarketOddsDontPlay => 'Odds don\'t play the match.';

  @override
  String get shareEdgeMarketScoreboard => 'Talk now. Scoreboard later.';

  @override
  String challengeEdgeComeAtMe(String side) {
    return '$side. Come at me.';
  }

  @override
  String challengeEdgeOnNotice(String side) {
    return 'I\'m on $side. You\'re on notice.';
  }

  @override
  String challengeEdgeTalkCheap(String side) {
    return '$side. Talk is cheap. Pick a side.';
  }

  @override
  String challengeEdgeScared(String side) {
    return '$side. Scared? Understandable.';
  }

  @override
  String challengeEdgeKnowBetter(String side) {
    return '$side. Unless you know better.';
  }

  @override
  String challengeEdgeTurnWrong(String side) {
    return 'I\'m on $side. Your turn to be wrong.';
  }

  @override
  String challengeEdgeNotSorry(String side) {
    return '$side, and I\'m not sorry.';
  }

  @override
  String challengeEdgeAllYours(String side) {
    return 'I took $side. The other side\'s all yours.';
  }

  @override
  String challengeEdgeConvince(String side) {
    return '$side. Convince me otherwise.';
  }

  @override
  String challengeEdgeSeeYou(String side) {
    return '$side. See you at resolution.';
  }

  @override
  String challengeEdgeReceipts(String side) {
    return 'I\'m on $side. Bring receipts.';
  }

  @override
  String get shareEdgeStockJustChart => 'Not advice. Just a chart.';

  @override
  String get shareEdgeStockFeelings => 'Charts don\'t care about feelings.';

  @override
  String shareEdgeStockHeardOfIt(String name) {
    return '$name. You might\'ve heard of it.';
  }

  @override
  String get shareEdgeStockActNormal => 'Green day. Act normal.';

  @override
  String shareEdgeStockJustChange(String change) {
    return 'Calm down. It\'s only $change.';
  }

  @override
  String get shareEdgeStockIKnew => 'Not saying I knew. But I knew.';

  @override
  String get shareEdgeStockTomorrow => 'Up today. Tomorrow\'s not my problem.';

  @override
  String shareEdgeStockGreenLooks(String name) {
    return 'Green looks good on $name.';
  }

  @override
  String get shareEdgeStockEgoSteady => 'Chart up. Ego steady.';

  @override
  String get shareEdgeStockDontClap => 'Don\'t clap. Just look.';

  @override
  String get shareEdgeStockDoubleDigits => 'Double digits. I\'ll allow it.';

  @override
  String shareEdgeStockCheckShorts(String change) {
    return 'Up $change. Someone check on the shorts.';
  }

  @override
  String get shareEdgeStockCalmAsEver => 'Red day. Calm as ever.';

  @override
  String shareEdgeStockZoomOut(String change) {
    return 'Down $change. Zoom out.';
  }

  @override
  String get shareEdgeStockPanicOptional => 'Dips happen. Panic is optional.';

  @override
  String shareEdgeStockCharacterArc(String change) {
    return 'Down $change. Character arc.';
  }

  @override
  String get shareEdgeStockPlotTwist => 'A dip, not a plot twist.';

  @override
  String get shareEdgeStockStillHere => 'Down today. Still here.';

  @override
  String get shareEdgeStockAsIntended => 'Volatility: working as intended.';

  @override
  String get shareEdgeStockBadDay => 'Every chart has a bad day.';

  @override
  String shareEdgeStockDeepBreaths(String change) {
    return 'Down $change. Deep breaths.';
  }

  @override
  String get shareEdgeStockRiveting => 'Nothing happened. Riveting.';

  @override
  String get shareEdgeStockBoringUnderrated =>
      'Flat day. Boring is underrated.';

  @override
  String get shareEdgeStockSideways => 'Sideways is a direction.';

  @override
  String get shareEdgeStockSuspicious => 'No drama today. Suspicious.';

  @override
  String get shareEdgeStockNap => 'The chart took a nap.';

  @override
  String get shareEdgeStockPaintDry => 'Watching paint dry, professionally.';

  @override
  String get shareEdgeStockUnchanged => 'Unchanged. Unbothered.';

  @override
  String get shareEdgeStockShortUnbothered => 'Short and unbothered.';

  @override
  String get shareEdgeStockNotEverythingUp => 'Not everything goes up.';

  @override
  String get shareEdgeStockGravity => 'Gravity is a strategy too.';

  @override
  String get shareEdgeStockShortHype => 'Shorting the hype. Politely.';

  @override
  String get shareEdgeStockShortContrarian => 'Contrarian, with a chart.';

  @override
  String get shareEdgeStockFlipSide => 'Someone has to take the other side.';

  @override
  String shareEdgeStockAsPlanned(String change) {
    return 'Down $change. As planned.';
  }

  @override
  String get shareEdgeStockICanWait => 'Up today. I can wait.';

  @override
  String get shareEdgeBragQuietlyGreen => 'Quietly in the green.';

  @override
  String get shareEdgeBragGreenSuits => 'Green suits me.';

  @override
  String get shareEdgeBragCopyMe => 'I\'d explain, but you\'d copy me.';

  @override
  String get shareEdgeBragHumbleWorking => 'Humble? Working on it.';

  @override
  String get shareEdgeBragNotVibes => 'Results, not vibes.';

  @override
  String get shareEdgeBragMildlyPleased => 'Not surprised. Mildly pleased.';

  @override
  String get shareEdgeBragNotAPromise => 'Past results. Not a promise.';

  @override
  String get shareEdgeBragBeforeItChanges => 'Screenshot before it changes.';

  @override
  String get shareEdgeBragMainCharacter => 'Main character energy.';

  @override
  String shareEdgeBragUnbearable(String amount) {
    return '$amount. I\'ll be unbearable now.';
  }

  @override
  String get shareEdgeBragBeingCalm => 'This is me being calm.';

  @override
  String get shareEdgeBragAllegedly => 'Big number. Small ego. Allegedly.';

  @override
  String get shareEdgeBragStillAWin => 'Small win. Still a win.';

  @override
  String shareEdgeBragRome(String amount) {
    return '$amount. Rome wasn\'t built in a day.';
  }

  @override
  String get shareEdgeBragModest => 'Modest. Like me.';

  @override
  String get shareEdgeBragHumbled => 'Temporarily humbled.';

  @override
  String get shareEdgeBragRedPhase => 'Red is a phase.';

  @override
  String shareEdgeBragLessons(String amount) {
    return 'Down $amount. Lessons included.';
  }

  @override
  String get shareEdgeBragNotOut => 'Down, not out.';

  @override
  String get shareEdgeBragGrowth => 'Posting my losses. Growth.';

  @override
  String get shareEdgeBragHumbleEra => 'This is my humble era.';

  @override
  String get shareEdgeBragOnTheChin => 'Took it on the chin. Gracefully.';

  @override
  String get shareEdgeBragNotMyBest => 'Not my best. Not my last.';

  @override
  String get shareEdgeBragDignified => 'Red, but make it dignified.';

  @override
  String get shareEdgeBragTuition => 'Losses are tuition.';

  @override
  String get shareEdgeBragNetCalm => 'Net zero. Net calm.';

  @override
  String get shareEdgeBragBalanced => 'Flat. Perfectly balanced.';

  @override
  String get shareEdgeBragDidntPanic =>
      'Didn\'t win. Didn\'t lose. Didn\'t panic.';

  @override
  String get shareEdgeBragUndefeated => 'Break-even is undefeated.';

  @override
  String get shareEdgeBragWithStyle => 'Sideways, with style.';

  @override
  String get shareEdgeBragSharedAnyway => 'Nothing to see. Shared anyway.';

  @override
  String get shareEdgeBragSteadyHands => 'Flat line. Steady hands.';

  @override
  String get shareEdgeBragBlinked => 'The market blinked. I didn\'t.';

  @override
  String get shareEdgeBragEvenTemper => 'Even. Like my temper.';

  @override
  String get shareEdgeBragNoDrama => 'Zero drama. Zero change.';

  @override
  String get bragEdgeWonToldPolitely => 'Told you. Politely.';

  @override
  String get bragEdgeWonNormal => 'I was right. I\'ll be normal about it.';

  @override
  String get bragEdgeWonMyFavour => 'Resolved in my favour.';

  @override
  String get bragEdgeWonPaysSometimes => 'Being right pays. Sometimes.';

  @override
  String get bragEdgeWonAgreed => 'The market agreed. Eventually.';

  @override
  String get bragEdgeWonMySide => 'My side came through.';

  @override
  String get bragEdgeWonThenPayout => 'Patience, then payout.';

  @override
  String get bragEdgeWonNoNotes => 'No notes.';

  @override
  String get bragEdgeWonFutureSelf => 'Screenshot for my future self.';

  @override
  String get bragEdgeWonEarlyThenRight => 'Early, then right.';

  @override
  String get bragEdgeWonCollecting => 'Quietly collecting.';

  @override
  String get bragEdgeWonNotSurprised => 'I\'d act surprised. I\'m not.';

  @override
  String get receiptEdgeSentNoHold => 'Sent. No hold music.';

  @override
  String get receiptEdgeSentBeforeBank => 'Done before the bank opened.';

  @override
  String get receiptEdgeSentDrama => 'Money moved. Drama didn\'t.';

  @override
  String get receiptEdgeSentBusinessDays => 'Seconds, not business days.';

  @override
  String get receiptEdgeSentThankLater => 'Sent. Thank me later.';

  @override
  String get receiptEdgeSentEfficient => 'Generous and efficient.';

  @override
  String get receiptEdgeSentOneTap => 'One tap. No forms.';

  @override
  String get receiptEdgeSentPaidUp => 'Paid up. Moving on.';

  @override
  String get receiptEdgeSentAdult => 'Settled. Like an adult.';

  @override
  String receiptEdgeSentGone(String amount) {
    return '$amount, gone in seconds.';
  }

  @override
  String get receiptEdgeSentSaga => 'Sending money shouldn\'t be a saga.';

  @override
  String get receiptEdgeReceivedCasual => 'Got paid. Acting casual.';

  @override
  String get receiptEdgeReceivedNoted => 'Received. Noted. Appreciated.';

  @override
  String receiptEdgeReceivedRicher(String amount) {
    return '$amount richer. Unbothered.';
  }

  @override
  String get receiptEdgeReceivedThankYou => 'Landed before the thank-you text.';

  @override
  String get receiptEdgeReceivedMoodUp => 'Money in. Mood up.';

  @override
  String get receiptEdgeReceivedGrace => 'Received with grace.';

  @override
  String get receiptEdgeReceivedAskTwice => 'Didn\'t even have to ask twice.';

  @override
  String get receiptEdgeReceivedUnscheduled => 'Payday, unscheduled.';

  @override
  String get receiptEdgeReceivedNoMiddle => 'Arrived. No bank in the middle.';

  @override
  String get receiptEdgeReceivedCompliments =>
      'Accepting compliments and transfers.';

  @override
  String get receiptEdgeIncomingAlmost => 'Almost here. Don\'t hover.';

  @override
  String get receiptEdgeIncomingLoading => 'Loading. Stay calm.';

  @override
  String get receiptEdgeIncomingRefreshing =>
      'On its way. Refreshing won\'t help.';

  @override
  String get receiptEdgeIncomingNotChecking =>
      'It\'s on its way. I\'m not checking.';

  @override
  String get receiptEdgeIncomingPending => 'Pending. Like most good things.';

  @override
  String get receiptEdgeIncomingPatienceMode => 'Inbound. Patience mode on.';

  @override
  String get receiptEdgeIncomingSnacks => 'En route. Snacks not included.';

  @override
  String get receiptEdgeIncomingMinute => 'Good things take a minute.';

  @override
  String get receiptEdgeIncomingMotion => 'Money in motion.';

  @override
  String get receiptEdgeIncomingWatched => 'A watched transfer never lands.';

  @override
  String get receiptEdgeMovedFurniture => 'Rearranging the furniture.';

  @override
  String get receiptEdgeMovedDidntLose => 'Moved it. Didn\'t lose it.';

  @override
  String get receiptEdgeMovedPockets => 'Left pocket, right pocket.';

  @override
  String get receiptEdgeMovedRelocated => 'Money, relocated.';

  @override
  String get receiptEdgeMovedNewRoom => 'Same owner. New room.';

  @override
  String get receiptEdgeMovedHousekeeping => 'Housekeeping, but for money.';

  @override
  String get receiptEdgeMovedShuffle => 'A strategic shuffle.';

  @override
  String get receiptEdgeMovedGrownUp => 'Moving money like a grown-up.';

  @override
  String get receiptEdgeMovedOrganised => 'Organised. Briefly.';

  @override
  String get receiptEdgeMovedTidying => 'Just tidying up.';

  @override
  String get receiptEdgeMovedAllocating => 'Allocating. Very calmly.';

  @override
  String get receiptEdgeBoughtOverthink => 'Didn\'t overthink it.';

  @override
  String get receiptEdgeBoughtPile => 'Added to the pile.';

  @override
  String get receiptEdgeBoughtAccumulation => 'Quiet accumulation.';

  @override
  String get receiptEdgeBoughtToldNoOne => 'Told no one. Until now.';

  @override
  String get receiptEdgeBoughtNotTiming => 'Buying, not timing.';

  @override
  String receiptEdgeBoughtConviction(String amount) {
    return '$amount of conviction.';
  }

  @override
  String get receiptEdgeBoughtPatience => 'Step one: buy. Step two: patience.';

  @override
  String get receiptEdgeBoughtNoise => 'Buying. Ignoring the noise.';

  @override
  String get receiptEdgeBoughtBackToDay => 'Bought it. Back to my day.';

  @override
  String get receiptEdgeBoughtShoes => 'Some people buy shoes.';

  @override
  String get receiptEdgeSoldKeptCool => 'Sold some. Kept my cool.';

  @override
  String get receiptEdgeSoldNoRegrets => 'Converted. No regrets. Yet.';

  @override
  String get receiptEdgeSoldDidntCheck => 'Sold. Not checking the price again.';

  @override
  String get receiptEdgeSoldLiquidity => 'Liquidity, acquired.';

  @override
  String get receiptEdgeSoldLeftDrama => 'Took the money. Left the drama.';

  @override
  String get receiptEdgeSoldSleeping => 'Sold. Sleeping fine.';

  @override
  String get receiptEdgeSoldCashPosition => 'Cash is a position too.';

  @override
  String get receiptEdgeSoldDeliberately => 'Moved to cash. Deliberately.';

  @override
  String get receiptEdgeSoldPressed => 'Sell button: pressed. Calmly.';

  @override
  String get receiptEdgeSoldLittleCash => 'A little cash never hurt.';

  @override
  String get receiptEdgePredictedCommitted => 'Committed. Mostly.';

  @override
  String get receiptEdgePredictedHardPart => 'Waiting is the hard part.';

  @override
  String get receiptEdgePredictedSkin => 'An opinion, now with skin in it.';

  @override
  String get receiptEdgePredictedNails => 'Placed. Nails intact.';

  @override
  String get receiptEdgePredictedTookSide => 'Took a side. Kept my cool.';

  @override
  String get receiptEdgePredictedJustMySide => 'Not advice. Just my side.';

  @override
  String get receiptEdgePredictedResolution => 'See you at resolution.';

  @override
  String receiptEdgePredictedThatsThePost(String amount, String side) {
    return '$amount on $side. That\'s the post.';
  }

  @override
  String get receiptEdgeUpInUpOut => 'In. Up. Out.';

  @override
  String get receiptEdgeUpEgo => 'Profit taken. Ego left behind.';

  @override
  String get receiptEdgeUpWhileGreen => 'Left while it was green.';

  @override
  String get receiptEdgeUpWhenToLeave => 'Knowing when to leave is a skill.';

  @override
  String receiptEdgeUpDoneHere(String amount) {
    return '$amount. Done here.';
  }

  @override
  String get receiptEdgeUpBooked => 'Booked it.';

  @override
  String get receiptEdgeUpNoEncore => 'Green exit. No encore.';

  @override
  String get receiptEdgeUpGreed => 'Greed is not a strategy.';

  @override
  String get receiptEdgeUpDiscipline => 'Walked away up. Rare discipline.';

  @override
  String get receiptEdgeUpWinIsWin => 'A win is a win.';

  @override
  String get receiptEdgeDownDignity => 'Cut the loss. Kept the dignity.';

  @override
  String get receiptEdgeDownExits => 'Exits are a skill too.';

  @override
  String get receiptEdgeDownQuick => 'Wrong, then quick about it.';

  @override
  String get receiptEdgeDownLessonKept => 'Out early. Lesson kept.';

  @override
  String get receiptEdgeDownStubborn => 'Better out than stubborn.';

  @override
  String get receiptEdgeDownTookL => 'Took the L. Kept the receipt.';

  @override
  String get receiptEdgeDownNotMyDay => 'Closed it. Not my day.';

  @override
  String get receiptEdgeDownZeroTears => 'Red exit. Zero tears.';

  @override
  String get receiptEdgeDownHalfSkill => 'Admitting it is half the skill.';

  @override
  String receiptEdgeDownTuition(String amount) {
    return '$amount. Tuition paid.';
  }

  @override
  String get receiptEdgeFlatRoundTrip => 'Round trip. No souvenirs.';

  @override
  String get receiptEdgeFlatWiser => 'Back where I started. Wiser.';

  @override
  String get receiptEdgeFlatZeroStress => 'Zero sum. Zero stress.';

  @override
  String get receiptEdgeFlatNoHarm => 'No harm. No foul.';

  @override
  String get receiptEdgeFlatShrugged => 'The market shrugged. So did I.';

  @override
  String get receiptEdgeFlatStory => 'Net result: a story.';

  @override
  String get receiptEdgeLostNextQuestion => 'Next question.';

  @override
  String get receiptEdgeLostRudely => 'The market disagreed. Rudely.';

  @override
  String get receiptEdgeLostHumour => 'Lost one. Kept my sense of humour.';

  @override
  String get receiptEdgeLostCompany => 'Wrong, but in good company.';

  @override
  String get receiptEdgeLostOnMe => 'That one\'s on me.';

  @override
  String get receiptEdgeLostConfidence => 'Lighter wallet. Same confidence.';

  @override
  String get receiptEdgeLostWrongly => 'Called it. Wrongly.';

  @override
  String get receiptEdgeLostGraceful => 'Losing gracefully is a flex.';

  @override
  String get receiptEdgeLostOddsWereOdds => 'The odds were the odds.';

  @override
  String get receiptEdgeLostAlreadyMoved => 'Moving on. Already moved.';

  @override
  String get receiptEdgeLostUpLesson => 'Down one prediction. Up one lesson.';

  @override
  String get receiptEdgePaidResolved => 'Resolved. Received.';

  @override
  String get receiptEdgePaidNormal => 'Payout landed. Acting normal.';

  @override
  String receiptEdgePaidInFull(String amount) {
    return '$amount, paid in full.';
  }

  @override
  String get receiptEdgePaidCourtesy => 'Payday, courtesy of being right.';

  @override
  String get receiptEdgeOpenedPulse => 'Position open. Pulse normal.';

  @override
  String get receiptEdgeOpenedCalmly => 'Entered calmly. Will exit calmly.';

  @override
  String receiptEdgeOpenedInAt(String price) {
    return 'In at $price. Noted.';
  }

  @override
  String get receiptEdgeOpenedNotRefreshing =>
      'In. Not refreshing every minute.';

  @override
  String get receiptEdgeOpenedSized => 'Conviction, sized responsibly.';

  @override
  String get receiptEdgeOpenedJustMine => 'Not advice. Just my trade.';

  @override
  String get receiptEdgeOpenedUnderstanding =>
      'The chart and I have an understanding.';

  @override
  String get receiptEdgeOpenedMyProblem => 'My entry. My problem.';

  @override
  String get receiptEdgeOpenedEither => 'Ready for either direction.';

  @override
  String shareMessageChallengeNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, my pick: $outcome on $title. Take the other side or join me. $amount on me: $url';
  }

  @override
  String shareMessageChallengeUnnamed(
      String outcome, String title, String amount, String url) {
    return 'My pick: $outcome on $title. Take the other side or join me. $amount on me: $url';
  }

  @override
  String get claimChallengeOtherSide => 'Take the other side';

  @override
  String get claimChallengeSameSide => 'Same side as your friend';

  @override
  String claimChallengeFriendOn(String outcome) {
    return 'Your friend is on $outcome';
  }

  @override
  String get activityLatest => 'Latest';

  @override
  String get activityEarlier => 'Earlier';

  @override
  String polyRowLeads(String leader, String chance) {
    return '$leader leads · $chance';
  }

  @override
  String get predictAboveTarget => 'above target';

  @override
  String get predictBelowTarget => 'below target';

  @override
  String get sendAPrediction => 'Send a prediction';

  @override
  String get sendAnInvestment => 'Send an investment';

  @override
  String get sendAPredictionSub => 'They get the prediction you pick';

  @override
  String get sendAnInvestmentSub => 'They get the investment you pick';

  @override
  String get sendPickOutcomeSub => 'Pick the outcome they get';

  @override
  String get sendPickAmountSub => 'How much do they get?';

  @override
  String get sendToAFriendLabel => 'To a friend';

  @override
  String get sendPickRowSub =>
      'Or an investment. Search a market, pick the side';

  @override
  String get chartSheetChartType => 'Chart type';

  @override
  String get chartGroupTrend => 'Trend';

  @override
  String get chartGroupMomentum => 'Momentum';

  @override
  String get chartGroupVolatility => 'Volatility';

  @override
  String get chartGroupDisplay => 'Display';

  @override
  String get chartLogScaleNote => 'Equal percent moves look equal';

  @override
  String get chartYourTrades => 'Your trades';

  @override
  String get chartYourTradesNote => 'Your buys and sells on this market';

  @override
  String get chartIndSmaNote => 'Long-term trend, slow to turn';

  @override
  String get chartIndStNote => 'A trailing stop that flips with the trend';

  @override
  String get chartIndSrsiNote => 'Fast overbought and oversold swings';

  @override
  String get chartIndAtrNote => 'How far a bar usually moves';

  @override
  String get chartIndIchimokuNote => 'Trend and key levels in one cloud';

  @override
  String get chartIndPivotNote => 'Today\'s levels, from yesterday\'s range';

  @override
  String get chartIndAdxNote => 'How strong the trend is';

  @override
  String get chartIndObvNote => 'Whether volume is backing the move';

  @override
  String get chartIndVp => 'Volume profile';

  @override
  String get chartIndVpNote => 'Prices where the most was traded';

  @override
  String chartPriceLimit(String name) {
    return '$name is off: four fit on the price';
  }

  @override
  String chartIndSettingsTitle(String name) {
    return '$name settings';
  }

  @override
  String get chartParamLength => 'Length';

  @override
  String get chartParamFast => 'Fast';

  @override
  String get chartParamSlow => 'Slow';

  @override
  String get chartParamSignal => 'Signal';

  @override
  String get chartParamMultiplier => 'Multiplier';

  @override
  String get chartParamRsiLength => 'RSI length';

  @override
  String get chartParamStochLength => 'Stochastic length';

  @override
  String get chartParamSmoothK => '%K smoothing';

  @override
  String get chartParamSmoothD => '%D smoothing';

  @override
  String get chartParamRows => 'Rows';

  @override
  String get chartParamSmoothing => 'Smoothing';

  @override
  String get chartParamConversion => 'Conversion line';

  @override
  String get chartParamBase => 'Base line';

  @override
  String get chartParamSpanB => 'Span B';

  @override
  String get chartParamDisplacement => 'Displacement';

  @override
  String get polyPeriodMatch => 'Match';

  @override
  String get polyPeriodFullGame => 'Full game';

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
  String get polyPeriodFirstHalf => '1st half';

  @override
  String get polyPeriodSecondHalf => '2nd half';

  @override
  String polyPeriodQuarter(int number) {
    return 'Q$number';
  }

  @override
  String polyPeriodPeriod(int number) {
    return 'Period $number';
  }

  @override
  String get polyPeriodFirstFive => 'First 5 innings';

  @override
  String get polyPeriodFirstInning => '1st inning';

  @override
  String get polyLineSetHandicap => 'Set handicap';

  @override
  String get polyLineTotalGames => 'Total games';

  @override
  String get polyLineTotalSets => 'Total sets';

  @override
  String get polyLineTotalKills => 'Total kills';

  @override
  String get polyLineTotalRounds => 'Total rounds';

  @override
  String get polyLineDuration => 'Duration';

  @override
  String get polyLineTeamTotals => 'Team totals';

  @override
  String get polyLinePlayers => 'Players';

  @override
  String polyLinesNotTrading(int count) {
    return 'Not trading yet · $count';
  }

  @override
  String polyLinesSettled(int count) {
    return 'Settled · $count';
  }

  @override
  String get polySideOver => 'Over';

  @override
  String get polySideUnder => 'Under';

  @override
  String get sendPickCardSub => 'Pick a market, side and amount';

  @override
  String get sendPredictionCta => 'Send prediction';

  @override
  String get sendInvestmentCta => 'Send investment';

  @override
  String get sendPickYourFriend => 'Your friend';

  @override
  String sendPickGets(String who, String amount, String market, String side) {
    return '$who gets $amount on $market — $side';
  }

  @override
  String sendPickSideAtChance(String side, String chance) {
    return '$side at $chance';
  }

  @override
  String get sendPickHowItWorks => 'They claim it, then place it with one tap';

  @override
  String get shareCardPredictionForYou => 'A prediction for you';

  @override
  String shareCardPredictionForNamed(String name) {
    return '$name, a prediction for you';
  }

  @override
  String get slipShareEnterAmount => 'Enter an amount to send';

  @override
  String slipShareMinimum(String amount) {
    return 'Enter at least $amount to send';
  }

  @override
  String slipShareYesOnly(String outcome) {
    return 'Only Yes on $outcome can be sent. Switch to Yes to send it.';
  }

  @override
  String get sendPickMarketHow =>
      'Find a market, pick a side and amount, then tap Sal to send it';

  @override
  String slipSendCta(String amount, String side) {
    return 'Send $amount · $side';
  }

  @override
  String slipSendYesOnly(String outcome) {
    return 'Only Yes on $outcome can be sent';
  }

  @override
  String get sendPickChipFriend => 'Sending to a friend';

  @override
  String get sendPickSearchHint => 'Search predictions and investments';

  @override
  String get sendPickSheetTitle => 'Pick a gift';

  @override
  String sendPickSheetTitleNamed(String name) {
    return 'Pick a gift for $name';
  }

  @override
  String sendPickChipForNamed(String name) {
    return 'For $name';
  }

  @override
  String sendPickTradeSide(String side) {
    return 'Send $side';
  }

  @override
  String get sendPickBarPickOutcome => 'Pick an outcome';

  @override
  String sendPickBarBuyingFor(String name) {
    return 'You\'re buying it for $name';
  }

  @override
  String get sendPickBarBuyingForFriend => 'You\'re buying it for your friend';

  @override
  String get inviteCardCaps => 'You\'re invited';

  @override
  String inviteCardDiscount(String discount) {
    return '$discount off';
  }

  @override
  String get inviteCardFees => 'Kute fees';

  @override
  String get inviteCardJoin => 'Join me on Kute';

  @override
  String get inviteCardUseCode => 'Use my code when you join';

  @override
  String get shareEdgeInviteWelcome => 'I brought you here. You\'re welcome.';

  @override
  String get shareEdgeInviteGroupChat => 'Your group chat needed this.';

  @override
  String get shareEdgeInviteSurprised =>
      'You\'ve been referred. Act surprised.';

  @override
  String get shareEdgeInviteTwice => 'Don\'t make me ask twice.';

  @override
  String get shareEdgeInviteChainLetter =>
      'Not a chain letter. Slightly better.';

  @override
  String get shareEdgeInviteCut =>
      'I get a cut. You get a discount. Everyone\'s fine.';

  @override
  String get shareEdgeInviteFees => 'Lower fees. Same number of opinions.';

  @override
  String get shareEdgeInviteDog =>
      'The discount is real. The dog is unbothered.';

  @override
  String get balanceGoalShareMyLevel => 'Share my level';

  @override
  String get goalCardCaps => 'My level';

  @override
  String get shareEdgeGoalNotFlex => 'Not a flex. Just a level.';

  @override
  String get shareEdgeGoalUnimpressed => 'Sal checked. Still unimpressed.';

  @override
  String get shareEdgeGoalNoRush => 'One level at a time. No rush.';

  @override
  String get shareEdgeGoalNobodyAsked => 'Nobody asked. Sharing anyway.';

  @override
  String get shareEdgeGoalSaysNothing =>
      'Sal says it\'s nothing. Sal says that a lot.';

  @override
  String get shareEdgeGoalOnPurpose => 'Slow climb. On purpose.';

  @override
  String get shareEdgeGoalNoTrophy => 'No trophy. Just a dog and a level.';

  @override
  String get shareEdgeGoalYourTurn => 'Your turn. Sal will wait.';

  @override
  String get receiveArrivesAsBitcoin => 'Arrives as bitcoin';

  @override
  String get sendEmailNoLightning => 'Email, no Lightning address';

  @override
  String get barNeedLightningAddress => 'No Lightning address';

  @override
  String get orderNoticePlacingPrediction => 'Placing your prediction';

  @override
  String get orderNoticePlacingOrder => 'Placing your order';

  @override
  String get orderNoticeWaitingMoney => 'Waiting for your money to arrive';

  @override
  String get orderNoticeConverting => 'Converting your dollars';

  @override
  String get orderNoticeSettingUp => 'Setting up your account';

  @override
  String get orderNoticeSending => 'Sending your order';

  @override
  String get orderNoticeConfirming => 'Confirming with the venue';

  @override
  String get orderNoticePredictionPlaced => 'Prediction placed';

  @override
  String get orderNoticeOrderPlaced => 'Order placed';

  @override
  String get orderNoticePredictionNotPlaced => 'Prediction not placed';

  @override
  String get orderNoticeOrderNotPlaced => 'Order not placed';

  @override
  String get orderNoticeNotConfirmed => 'Not confirmed yet';

  @override
  String get orderNoticeOpenToSee => 'Open Kute to see what happened.';

  @override
  String get orderNoticeProgressChannel => 'Orders being placed';

  @override
  String get orderNoticeProgressChannelDescription =>
      'The progress of a prediction or order while Kute is in the background.';

  @override
  String get orderNoticeResultChannel => 'Order results';

  @override
  String get orderNoticeResultChannelDescription =>
      'Whether a prediction or order placed while Kute was in the background went through.';

  @override
  String get predictionsInstant => 'Instant';

  @override
  String get categoryInstantLengths => '5 min · 15 min · 1 hour · 4 hours';

  @override
  String get categoryFiveMinuteMarkets => '5 minute markets';

  @override
  String predictRoundNow(String time) {
    return 'Now · $time';
  }

  @override
  String get predictRoundNoPricesYet => 'No prices yet';

  @override
  String predictQuickWin(String amount, String payout) {
    return '$amount · win $payout';
  }

  @override
  String predictUpOrDownLength(String asset, String length) {
    return '$asset up or down · $length';
  }

  @override
  String get standingPlacingPrediction => 'Placing your prediction';

  @override
  String get standingPlacingOrder => 'Placing your order';

  @override
  String get standingPlacingInvestment => 'Placing your investment';

  @override
  String get standingPredictionPlaced => 'Prediction placed';

  @override
  String get standingOrderPlaced => 'Order placed';

  @override
  String get standingPredictionFailed =>
      'Your prediction wasn\'t placed. The money is in Predictions, available.';

  @override
  String get standingOrderFailed =>
      'Your order wasn\'t placed. The money is in Investing, available.';

  @override
  String get standingPredictionCancelled =>
      'Cancelled. The money stays in Predictions, available.';

  @override
  String get standingOrderCancelled =>
      'Cancelled. The money stays in Investing, available.';

  @override
  String standingPriceMoved(String price) {
    return 'Price moved to $price. Tap to place at the new price.';
  }

  @override
  String get standingStagePlacing => 'Placing';

  @override
  String get standingStageApproval => 'Needs your approval';

  @override
  String get activityDollarsYield => 'Dollars yield';

  @override
  String chartHintPointOf(int current, int total) {
    return 'Point $current of $total: tap the chart.';
  }

  @override
  String get chartHintFinishShape => 'Tap the last point again to finish.';

  @override
  String get chartToolGroupChannels => 'Channels';

  @override
  String get chartToolGroupFibonacci => 'Fibonacci';

  @override
  String get chartToolGroupPositionsMeasure => 'Positions and measure';

  @override
  String chartToolGroupShowAll(String group) {
    return 'All $group tools';
  }

  @override
  String get chartLineWidth => 'Line width';

  @override
  String get chartFillOpacity => 'Fill';

  @override
  String get chartDrawingLabels => 'Labels';

  @override
  String get chartTextSize => 'Text size';

  @override
  String get chartFibLevels => 'Levels';

  @override
  String chartPositionTarget(String price, String change) {
    return 'Target $price  $change';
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
      other: '$count bars',
      one: '1 bar',
    );
    return '$_temp0 · $duration';
  }

  @override
  String get hlAdvTpNotPlaced => 'The take-profit was not placed.';

  @override
  String get hlAdvSlNotPlaced => 'The stop-loss was not placed.';

  @override
  String get hlAdvTpSlNotPlaced =>
      'The take-profit and stop-loss were not placed.';

  @override
  String hlAdvScaleLegsPlaced(int placed, int total) {
    return 'Only $placed of $total orders were placed.';
  }

  @override
  String get hlAdvPartlyFilled => 'Order partly filled';

  @override
  String get hlAdvStillOpen => 'Still open';

  @override
  String get hlAdvRestStillOpen => 'The rest of the order is still open.';

  @override
  String hlAdvTwapMinimum(String amount) {
    return 'A TWAP order needs at least $amount.';
  }

  @override
  String hlAdvTwapRunning(int minutes) {
    return 'Your TWAP order is running for $minutes min.';
  }

  @override
  String hlAdvScaleCountRange(int min, int max) {
    return 'Scale takes $min to $max orders.';
  }

  @override
  String get hlAdvScaleSamePrice => 'Start and end prices must differ.';

  @override
  String get hlAdvScaleBelowPrice =>
      'Both prices must be below the current price.';

  @override
  String get hlAdvScaleAbovePrice =>
      'Both prices must be above the current price.';

  @override
  String get hlAdvSlPastLiquidation =>
      'This stop-loss is past the estimated liquidation price, so the position could be liquidated first.';

  @override
  String get hlAdvTrailingNotApproved =>
      'The order filled, but the trailing stop was not placed because it was not approved.';

  @override
  String get getAppBannerTitle => 'Get the Kute app';

  @override
  String get getAppBannerSubtitle => 'Available for iPhone and Android';

  @override
  String get chartPriceScale => 'Price scale';

  @override
  String get shareOpenInBrowserSafari =>
      'This page is open inside another app. For Face ID and to keep your wallet, open it in Safari.';

  @override
  String get shareOpenInBrowserChrome =>
      'This page is open inside another app. To use a passkey and keep your wallet, open it in Chrome.';

  @override
  String get shareOpenInAppBody => 'Have the Kute app? Open this there.';

  @override
  String get shareOpenInApp => 'Open in the app';

  @override
  String get hlLeftLedgerStopsOpen =>
      'Closing on a Ledger does not cancel the position\'s stop and take-profit orders: each cancel needs your Ledger. Cancel them in Orders so they cannot close a new position.';

  @override
  String get maxChoiceDollars => 'Dollars';

  @override
  String get maxChoiceWallet => 'Dollars and Bitcoin';

  @override
  String get maxChoiceWalletNote =>
      'Your Bitcoin is swapped to dollars for this order.';

  @override
  String get passkeyFoundTitleOne => 'We found your wallet';

  @override
  String get passkeyFoundTitleMany => 'We found your wallets';

  @override
  String passkeyFoundBodyOne(String method) {
    return 'It is saved with your $method. Restore it, or create a new wallet.';
  }

  @override
  String passkeyFoundBodyMany(String method) {
    return 'They are saved with your $method. Restore one, or create a new wallet.';
  }

  @override
  String get passkeyFoundRestore => 'Restore';

  @override
  String get passkeyFoundCreateNew => 'Create a new wallet';

  @override
  String get passkeyFoundFindOlder => 'Find older wallets';

  @override
  String get passkeyFoundFindNewer => 'Find newer wallets';

  @override
  String get passkeyReadyTitle => 'Create your wallet';

  @override
  String passkeyReadyBody(String method) {
    return 'Your $method is ready. Create your wallet with it?';
  }

  @override
  String get orderWaiting => 'Waiting';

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
    return 'Buy $outcome · at $price or less';
  }

  @override
  String waitingPolySellLine(String outcome, String price) {
    return 'Sell $outcome · at $price or more';
  }

  @override
  String waitingNowFillsAt(String now, String price) {
    return 'Now $now · fills at $price';
  }

  @override
  String waitingFillsAt(String price) {
    return 'Fills at $price';
  }

  @override
  String waitingBuyAt(String price) {
    return 'buy at $price';
  }

  @override
  String waitingSellAt(String price) {
    return 'sell at $price';
  }

  @override
  String waitingNowAbove(String now, String percent) {
    return 'Now $now · $percent above your price';
  }

  @override
  String waitingNowBelow(String now, String percent) {
    return 'Now $now · $percent below your price';
  }

  @override
  String waitingNowAtPrice(String now) {
    return 'Now $now · at your price';
  }

  @override
  String waitingTwapElapsed(String percent) {
    return '$percent% elapsed';
  }

  @override
  String get orderScreenYourPrice => 'Your price';

  @override
  String get orderScreenNow => 'Now';

  @override
  String orderScreenAbove(String percent) {
    return '$percent above';
  }

  @override
  String orderScreenBelow(String percent) {
    return '$percent below';
  }

  @override
  String get orderScreenFilledSoFar => 'Filled so far';

  @override
  String get orderScreenChangePrice => 'Change price';

  @override
  String get orderScreenChangePriceSub => 'Drag your price line on the chart';

  @override
  String get orderScreenCancel => 'Cancel order';

  @override
  String get orderScreenEnded => 'No longer waiting';

  @override
  String get webMovedTitle => 'Kute Money has moved';

  @override
  String webMovedBodyPasskey(String address, String method) {
    return 'Kute Money is now at $address. Log in there with $method.';
  }

  @override
  String webMovedBodyPhrase(String address) {
    return 'Kute Money is now at $address. Write down your 12 words, then log in there with them.';
  }

  @override
  String webMovedOpen(String address) {
    return 'Open $address';
  }

  @override
  String get passkeyChoiceFooterWeb =>
      'Your login is saved as a passkey by your browser or password manager. Keep that passkey and you can always sign back in.';

  @override
  String get restoreUsePasskeyWeb => 'Use your passkey';

  @override
  String get restorePasskeyFailedWeb =>
      'Kute couldn\'t restore this wallet with your passkey. Try again.';
}
