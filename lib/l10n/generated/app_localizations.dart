import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_bg.dart';
import 'app_localizations_cs.dart';
import 'app_localizations_da.dart';
import 'app_localizations_de.dart';
import 'app_localizations_el.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_et.dart';
import 'app_localizations_fi.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hr.dart';
import 'app_localizations_hu.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_lt.dart';
import 'app_localizations_lv.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_sk.dart';
import 'app_localizations_sl.dart';
import 'app_localizations_sv.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('bg'),
    Locale('cs'),
    Locale('da'),
    Locale('de'),
    Locale('el'),
    Locale('en'),
    Locale('es'),
    Locale('et'),
    Locale('fi'),
    Locale('fr'),
    Locale('hr'),
    Locale('hu'),
    Locale('it'),
    Locale('ja'),
    Locale('lt'),
    Locale('lv'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('ro'),
    Locale('sk'),
    Locale('sl'),
    Locale('sv')
  ];

  /// No description provided for @slipFundingInInvestingNormalTicket.
  ///
  /// In en, this message translates to:
  /// **'Your {amount} is in Investing. The ticket is back to a normal 1x order.'**
  String slipFundingInInvestingNormalTicket(String amount);

  /// No description provided for @slipFundingInDollarsNormalTicket.
  ///
  /// In en, this message translates to:
  /// **'Your {amount} is in Dollars. The ticket is back to a normal 1x order.'**
  String slipFundingInDollarsNormalTicket(String amount);

  /// No description provided for @slipAdvancedOrderOnItsWay.
  ///
  /// In en, this message translates to:
  /// **'Your order from Advanced is still on its way. A new order can be placed once it is done.'**
  String get slipAdvancedOrderOnItsWay;

  /// No description provided for @hlNoOrderMoneyInInvesting.
  ///
  /// In en, this message translates to:
  /// **'No order was placed. The money is in your Investing balance.'**
  String get hlNoOrderMoneyInInvesting;

  /// No description provided for @hlExpoMoveNotReduceOnly.
  ///
  /// In en, this message translates to:
  /// **'This order isn\'t reduce-only, so it can\'t be moved while your position here uses leverage or a shared balance. Cancel it and place a reduce-only order instead.'**
  String get hlExpoMoveNotReduceOnly;

  /// No description provided for @slipLiqDependsOnShared.
  ///
  /// In en, this message translates to:
  /// **'Depends on the other positions sharing this balance'**
  String get slipLiqDependsOnShared;

  /// No description provided for @slipLiqNoteTiers.
  ///
  /// In en, this message translates to:
  /// **'Large positions are liquidated earlier (the venue\'s margin tiers).'**
  String get slipLiqNoteTiers;

  /// No description provided for @hlExpoReductionNoBracket.
  ///
  /// In en, this message translates to:
  /// **'An order that reduces this position goes out reduce-only, so it can\'t carry a take profit or stop loss. Remove them to place it.'**
  String get hlExpoReductionNoBracket;

  /// No description provided for @hlLeverageNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Leverage isn\'t available right now.'**
  String get hlLeverageNotAvailable;

  /// No description provided for @hlExpoAboveOffer.
  ///
  /// In en, this message translates to:
  /// **'This position uses more leverage than is offered here, so you can only reduce or close it.'**
  String get hlExpoAboveOffer;

  /// No description provided for @hlExpoCloseFirst.
  ///
  /// In en, this message translates to:
  /// **'This position uses leverage or a shared balance. Close it before opening the other side.'**
  String get hlExpoCloseFirst;

  /// No description provided for @hlLeverageSettingGone.
  ///
  /// In en, this message translates to:
  /// **'The position or orders this order was sized for are gone. Review the order again.'**
  String get hlLeverageSettingGone;

  /// No description provided for @hlSimpleTicketPosition.
  ///
  /// In en, this message translates to:
  /// **'Your position on this market uses {setting}. Adding to it is done from Advanced.'**
  String hlSimpleTicketPosition(String setting);

  /// No description provided for @hlSimpleTicketOrders.
  ///
  /// In en, this message translates to:
  /// **'Your open orders on this market use {setting}. New orders here are placed from Advanced.'**
  String hlSimpleTicketOrders(String setting);

  /// No description provided for @slipLiqNotEstimated.
  ///
  /// In en, this message translates to:
  /// **'Not estimated'**
  String get slipLiqNotEstimated;

  /// No description provided for @hlExpoCrossPosition.
  ///
  /// In en, this message translates to:
  /// **'This position uses a shared balance, so here you can only reduce or close it.'**
  String get hlExpoCrossPosition;

  /// No description provided for @hlLeverageAboveMarketMax.
  ///
  /// In en, this message translates to:
  /// **'This market allows up to {max}× leverage.'**
  String hlLeverageAboveMarketMax(int max);

  /// No description provided for @hlCrossMarginUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Shared balance isn\'t available for this order.'**
  String get hlCrossMarginUnavailable;

  /// No description provided for @hlLeverageSetByPosition.
  ///
  /// In en, this message translates to:
  /// **'Your position on this market uses {setting}. An order here has to use the same.'**
  String hlLeverageSetByPosition(String setting);

  /// No description provided for @hlLeverageSetByOrders.
  ///
  /// In en, this message translates to:
  /// **'Your open orders on this market use {setting}. An order here has to use the same.'**
  String hlLeverageSetByOrders(String setting);

  /// No description provided for @hlLeverageSettingUnreadable.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t check this market\'s leverage. Try again in a moment.'**
  String get hlLeverageSettingUnreadable;

  /// No description provided for @hlLeverageSettingChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking this market\'s leverage.'**
  String get hlLeverageSettingChecking;

  /// No description provided for @hlLeverageLossLine.
  ///
  /// In en, this message translates to:
  /// **'At {leverage}× a move of about {pct}% against you loses the whole amount.'**
  String hlLeverageLossLine(String leverage, String pct);

  /// No description provided for @hlLeverageSharedLine.
  ///
  /// In en, this message translates to:
  /// **'With a shared balance, a loss on this position can take the rest of your cash in Investing, not only this amount.'**
  String get hlLeverageSharedLine;

  /// No description provided for @hlLeverageLockedPosition.
  ///
  /// In en, this message translates to:
  /// **'Set by your open position on this market.'**
  String get hlLeverageLockedPosition;

  /// No description provided for @hlLeverageLockedOrders.
  ///
  /// In en, this message translates to:
  /// **'Set by your open orders on this market.'**
  String get hlLeverageLockedOrders;

  /// No description provided for @hlExpoLeveragedPosition.
  ///
  /// In en, this message translates to:
  /// **'This position uses leverage, so here you can only reduce or close it.'**
  String get hlExpoLeveragedPosition;

  /// No description provided for @webBiometricOfferBody.
  ///
  /// In en, this message translates to:
  /// **'Next time, open Kute without typing your PIN. Your PIN still works.'**
  String get webBiometricOfferBody;

  /// No description provided for @webBiometricOfferFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t turn it on in this browser. Your PIN still opens Kute.'**
  String get webBiometricOfferFailed;

  /// No description provided for @webBiometricOfferWalletTitle.
  ///
  /// In en, this message translates to:
  /// **'Open Kute with {method}'**
  String webBiometricOfferWalletTitle(String method);

  /// No description provided for @webBiometricOfferWalletBody.
  ///
  /// In en, this message translates to:
  /// **'Use the same {method} as your wallet in place of your PIN. No new passkey is created.'**
  String webBiometricOfferWalletBody(String method);

  /// No description provided for @webBiometricBrowserPasskeyTitle.
  ///
  /// In en, this message translates to:
  /// **'Save a passkey for this browser?'**
  String get webBiometricBrowserPasskeyTitle;

  /// No description provided for @webBiometricBrowserPasskeyBody.
  ///
  /// In en, this message translates to:
  /// **'Turning this on saves a passkey for this browser in your password manager. It only opens Kute here, and your PIN still works.'**
  String get webBiometricBrowserPasskeyBody;

  /// No description provided for @hlExpoNothingToReduce.
  ///
  /// In en, this message translates to:
  /// **'There is no position here for this order to reduce.'**
  String get hlExpoNothingToReduce;

  /// No description provided for @hlRejectNoAccount.
  ///
  /// In en, this message translates to:
  /// **'There is no money to trade with yet. Add money before placing this order.'**
  String get hlRejectNoAccount;

  /// No description provided for @hlExpoPositionUnknown.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t check your position on this market. Try again in a moment.'**
  String get hlExpoPositionUnknown;

  /// No description provided for @hlProtectStopBelowPrice.
  ///
  /// In en, this message translates to:
  /// **'Set the stop loss below the current price, or it closes the position at once.'**
  String get hlProtectStopBelowPrice;

  /// No description provided for @hlProtectStopAbovePrice.
  ///
  /// In en, this message translates to:
  /// **'Set the stop loss above the current price, or it closes the position at once.'**
  String get hlProtectStopAbovePrice;

  /// No description provided for @hlProtectTakeAbovePrice.
  ///
  /// In en, this message translates to:
  /// **'Set the take profit above the current price, or it closes the position at once.'**
  String get hlProtectTakeAbovePrice;

  /// No description provided for @hlProtectTakeBelowPrice.
  ///
  /// In en, this message translates to:
  /// **'Set the take profit below the current price, or it closes the position at once.'**
  String get hlProtectTakeBelowPrice;

  /// No description provided for @hlProtectLimitAtOrBelowTrigger.
  ///
  /// In en, this message translates to:
  /// **'Set the limit price at or below the trigger price.'**
  String get hlProtectLimitAtOrBelowTrigger;

  /// No description provided for @hlProtectLimitAtOrAboveTrigger.
  ///
  /// In en, this message translates to:
  /// **'Set the limit price at or above the trigger price.'**
  String get hlProtectLimitAtOrAboveTrigger;

  /// No description provided for @hlProtectStopPastLiquidation.
  ///
  /// In en, this message translates to:
  /// **'This stop is past the liquidation price: the position would be liquidated before it fires.'**
  String get hlProtectStopPastLiquidation;

  /// No description provided for @hlProtectLimitFillsNow.
  ///
  /// In en, this message translates to:
  /// **'This price is past the market price: it fills now, at the higher taker fee.'**
  String get hlProtectLimitFillsNow;

  /// No description provided for @hlProtectCloseCancelsOrders.
  ///
  /// In en, this message translates to:
  /// **'Closing all of it also cancels its stop and take-profit orders ({count}).'**
  String hlProtectCloseCancelsOrders(int count);

  /// No description provided for @hlProtectOrdersCancelledRow.
  ///
  /// In en, this message translates to:
  /// **'Protective orders cancelled'**
  String get hlProtectOrdersCancelledRow;

  /// No description provided for @hlProtectOrdersNotCancelledRow.
  ///
  /// In en, this message translates to:
  /// **'Protective orders still open'**
  String get hlProtectOrdersNotCancelledRow;

  /// No description provided for @hlProtectCancelAfterCloseFailed.
  ///
  /// In en, this message translates to:
  /// **'Its stop and take-profit orders could not be cancelled. Cancel them in Orders so they cannot close a new position.'**
  String get hlProtectCancelAfterCloseFailed;

  /// No description provided for @hlProtectReplaceCancelFailed.
  ///
  /// In en, this message translates to:
  /// **'Your new stop loss is placed, but the old one could not be cancelled. Cancel it in Orders.'**
  String get hlProtectReplaceCancelFailed;

  /// No description provided for @hlProtectExistingStop.
  ///
  /// In en, this message translates to:
  /// **'This position already has a stop loss at {price}. Replacing it cancels the old one only once the new one is placed.'**
  String hlProtectExistingStop(String price);

  /// No description provided for @hlProtectExistingStops.
  ///
  /// In en, this message translates to:
  /// **'This position already has {count} stop losses. Replacing them cancels the old ones only once the new one is placed.'**
  String hlProtectExistingStops(int count);

  /// No description provided for @hlProtectReplaceStop.
  ///
  /// In en, this message translates to:
  /// **'Replace it'**
  String get hlProtectReplaceStop;

  /// No description provided for @hlProtectAddStop.
  ///
  /// In en, this message translates to:
  /// **'Add another'**
  String get hlProtectAddStop;

  /// No description provided for @hlProtectCancelAllTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel all orders?'**
  String get hlProtectCancelAllTitle;

  /// No description provided for @hlProtectCancelAllCount.
  ///
  /// In en, this message translates to:
  /// **'This cancels every open order ({count}).'**
  String hlProtectCancelAllCount(int count);

  /// No description provided for @hlProtectCancelAllWithStops.
  ///
  /// In en, this message translates to:
  /// **'This cancels every open order ({count}), the stops protecting a position included ({stops}).'**
  String hlProtectCancelAllWithStops(int count, int stops);

  /// No description provided for @hlProtectCancelAllPredictionsToo.
  ///
  /// In en, this message translates to:
  /// **'Your Predictions orders are cancelled too.'**
  String get hlProtectCancelAllPredictionsToo;

  /// No description provided for @hlProtectSizeLeft.
  ///
  /// In en, this message translates to:
  /// **'{left} of {total} left'**
  String hlProtectSizeLeft(String left, String total);

  /// No description provided for @hlProtectPercentFilled.
  ///
  /// In en, this message translates to:
  /// **'{percent}% filled'**
  String hlProtectPercentFilled(String percent);

  /// No description provided for @hlProtectTrailPending.
  ///
  /// In en, this message translates to:
  /// **'Your last trailing stop on this market is not confirmed yet. Check your open orders. No second order was sent.'**
  String get hlProtectTrailPending;

  /// No description provided for @hlProtectStopAt.
  ///
  /// In en, this message translates to:
  /// **'Stop at {price}'**
  String hlProtectStopAt(String price);

  /// No description provided for @hlProtectCancelOrderTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel this order?'**
  String get hlProtectCancelOrderTitle;

  /// No description provided for @totalBalance.
  ///
  /// In en, this message translates to:
  /// **'Total Balance'**
  String get totalBalance;

  /// No description provided for @or.
  ///
  /// In en, this message translates to:
  /// **'or'**
  String get or;

  /// No description provided for @recoverAccount.
  ///
  /// In en, this message translates to:
  /// **'Recover Account'**
  String get recoverAccount;

  /// Title of the passkey restore picker when exactly one wallet was found.
  ///
  /// In en, this message translates to:
  /// **'Restore this wallet?'**
  String get recoverPickWalletOne;

  /// Title of the passkey restore picker when several wallets were found.
  ///
  /// In en, this message translates to:
  /// **'Pick a wallet to restore'**
  String get recoverPickWalletMany;

  /// No description provided for @setPin.
  ///
  /// In en, this message translates to:
  /// **'Set PIN'**
  String get setPin;

  /// No description provided for @unlock.
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get unlock;

  /// No description provided for @exchange.
  ///
  /// In en, this message translates to:
  /// **'Exchange'**
  String get exchange;

  /// No description provided for @pay.
  ///
  /// In en, this message translates to:
  /// **'Pay'**
  String get pay;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @analytics.
  ///
  /// In en, this message translates to:
  /// **'Analytics'**
  String get analytics;

  /// No description provided for @currency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get currency;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @bitcoinUnit.
  ///
  /// In en, this message translates to:
  /// **'Bitcoin unit'**
  String get bitcoinUnit;

  /// No description provided for @deleteWallet.
  ///
  /// In en, this message translates to:
  /// **'Delete Wallet'**
  String get deleteWallet;

  /// No description provided for @receiving.
  ///
  /// In en, this message translates to:
  /// **'Receiving'**
  String get receiving;

  /// No description provided for @sending.
  ///
  /// In en, this message translates to:
  /// **'Sending'**
  String get sending;

  /// No description provided for @portuguese.
  ///
  /// In en, this message translates to:
  /// **'Portuguese'**
  String get portuguese;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @assets.
  ///
  /// In en, this message translates to:
  /// **'Assets'**
  String get assets;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming Soon'**
  String get comingSoon;

  /// The Dollars home's action button and the title of the two-way sheet that moves the person's own money between Bitcoin and Dollars (reversible with its swap circle). Founder, 7 November 2026: "Move money or swap money whatever is more common in crypto lingo. or just 'swap'". Keep the crypto wallets' own word for Swap in each language, short enough for the action-button label; do not revert to Move money.
  ///
  /// In en, this message translates to:
  /// **'Swap'**
  String get swap;

  /// No description provided for @receive.
  ///
  /// In en, this message translates to:
  /// **'Receive'**
  String get receive;

  /// No description provided for @fastest.
  ///
  /// In en, this message translates to:
  /// **'Fastest'**
  String get fastest;

  /// No description provided for @paste.
  ///
  /// In en, this message translates to:
  /// **'Paste'**
  String get paste;

  /// No description provided for @flash.
  ///
  /// In en, this message translates to:
  /// **'Flash'**
  String get flash;

  /// No description provided for @sent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get sent;

  /// No description provided for @received.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get received;

  /// No description provided for @fee.
  ///
  /// In en, this message translates to:
  /// **'Fee'**
  String get fee;

  /// No description provided for @allTransactions.
  ///
  /// In en, this message translates to:
  /// **'All Transactions'**
  String get allTransactions;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @outgoing.
  ///
  /// In en, this message translates to:
  /// **'Outgoing'**
  String get outgoing;

  /// No description provided for @incoming.
  ///
  /// In en, this message translates to:
  /// **'Incoming'**
  String get incoming;

  /// No description provided for @multiple.
  ///
  /// In en, this message translates to:
  /// **'Multiple'**
  String get multiple;

  /// No description provided for @amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amount;

  /// No description provided for @type.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get type;

  /// No description provided for @invoice.
  ///
  /// In en, this message translates to:
  /// **'Invoice'**
  String get invoice;

  /// No description provided for @pleaseAuthenticateToOpenTheApp.
  ///
  /// In en, this message translates to:
  /// **'Please authenticate to open the app'**
  String get pleaseAuthenticateToOpenTheApp;

  /// No description provided for @invalidAddress.
  ///
  /// In en, this message translates to:
  /// **'Invalid address'**
  String get invalidAddress;

  /// No description provided for @transactionSent.
  ///
  /// In en, this message translates to:
  /// **'Transaction Sent'**
  String get transactionSent;

  /// No description provided for @transactionReceived.
  ///
  /// In en, this message translates to:
  /// **'Transaction Received'**
  String get transactionReceived;

  /// No description provided for @unconfirmed.
  ///
  /// In en, this message translates to:
  /// **'Unconfirmed'**
  String get unconfirmed;

  /// No description provided for @confirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get confirmed;

  /// No description provided for @unknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get unknown;

  /// No description provided for @burn.
  ///
  /// In en, this message translates to:
  /// **'Burn'**
  String get burn;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @swaps.
  ///
  /// In en, this message translates to:
  /// **'Swaps'**
  String get swaps;

  /// No description provided for @orderId.
  ///
  /// In en, this message translates to:
  /// **'Order ID'**
  String get orderId;

  /// No description provided for @receivedAt.
  ///
  /// In en, this message translates to:
  /// **'Received at'**
  String get receivedAt;

  /// No description provided for @sendTransaction.
  ///
  /// In en, this message translates to:
  /// **'Send Transaction'**
  String get sendTransaction;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @confirmations.
  ///
  /// In en, this message translates to:
  /// **'Confirmations'**
  String get confirmations;

  /// No description provided for @needed.
  ///
  /// In en, this message translates to:
  /// **'Needed'**
  String get needed;

  /// No description provided for @processing.
  ///
  /// In en, this message translates to:
  /// **'Processing'**
  String get processing;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  /// No description provided for @details.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get details;

  /// No description provided for @days.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get days;

  /// No description provided for @weeks.
  ///
  /// In en, this message translates to:
  /// **'Weeks'**
  String get weeks;

  /// No description provided for @amountIsTooSmall.
  ///
  /// In en, this message translates to:
  /// **'Amount is too small'**
  String get amountIsTooSmall;

  /// No description provided for @deleted.
  ///
  /// In en, this message translates to:
  /// **'Deleted'**
  String get deleted;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @claimed.
  ///
  /// In en, this message translates to:
  /// **'Claimed'**
  String get claimed;

  /// No description provided for @claim.
  ///
  /// In en, this message translates to:
  /// **'Claim'**
  String get claim;

  /// No description provided for @currentBalance.
  ///
  /// In en, this message translates to:
  /// **'Current Balance'**
  String get currentBalance;

  /// No description provided for @addressCopiedToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Address copied to clipboard'**
  String get addressCopiedToClipboard;

  /// No description provided for @refund.
  ///
  /// In en, this message translates to:
  /// **'Refund'**
  String get refund;

  /// No description provided for @custom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get custom;

  /// No description provided for @spending.
  ///
  /// In en, this message translates to:
  /// **'Spending'**
  String get spending;

  /// No description provided for @income.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get income;

  /// No description provided for @words.
  ///
  /// In en, this message translates to:
  /// **'words'**
  String get words;

  /// No description provided for @word.
  ///
  /// In en, this message translates to:
  /// **'Word'**
  String get word;

  /// No description provided for @backupWallet.
  ///
  /// In en, this message translates to:
  /// **'Backup Wallet'**
  String get backupWallet;

  /// No description provided for @verify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verify;

  /// No description provided for @incorrectSelectionsPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Incorrect selections. Please try again.'**
  String get incorrectSelectionsPleaseTryAgain;

  /// No description provided for @balance.
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get balance;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **' today'**
  String get today;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @change.
  ///
  /// In en, this message translates to:
  /// **'change'**
  String get change;

  /// No description provided for @services.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get services;

  /// No description provided for @wallets.
  ///
  /// In en, this message translates to:
  /// **'Wallets'**
  String get wallets;

  /// No description provided for @security.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get security;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @networkFee.
  ///
  /// In en, this message translates to:
  /// **'Network Fee'**
  String get networkFee;

  /// No description provided for @failed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get failed;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @createWallet.
  ///
  /// In en, this message translates to:
  /// **'Create wallet'**
  String get createWallet;

  /// No description provided for @dashboards.
  ///
  /// In en, this message translates to:
  /// **'Dashboards'**
  String get dashboards;

  /// No description provided for @charts.
  ///
  /// In en, this message translates to:
  /// **'Charts'**
  String get charts;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'history'**
  String get history;

  /// No description provided for @transactionDetails.
  ///
  /// In en, this message translates to:
  /// **'Transaction Details'**
  String get transactionDetails;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pending;

  /// No description provided for @origin.
  ///
  /// In en, this message translates to:
  /// **'Origin'**
  String get origin;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// No description provided for @instant.
  ///
  /// In en, this message translates to:
  /// **'Instant'**
  String get instant;

  /// No description provided for @openSupportChat.
  ///
  /// In en, this message translates to:
  /// **'Open support chat'**
  String get openSupportChat;

  /// No description provided for @paymentId.
  ///
  /// In en, this message translates to:
  /// **'Payment ID'**
  String get paymentId;

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome,'**
  String get welcome;

  /// No description provided for @dailyLimit.
  ///
  /// In en, this message translates to:
  /// **'Daily limit'**
  String get dailyLimit;

  /// No description provided for @recover.
  ///
  /// In en, this message translates to:
  /// **'Recover'**
  String get recover;

  /// No description provided for @affiliate.
  ///
  /// In en, this message translates to:
  /// **'Affiliate'**
  String get affiliate;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @silver.
  ///
  /// In en, this message translates to:
  /// **'Silver'**
  String get silver;

  /// No description provided for @gold.
  ///
  /// In en, this message translates to:
  /// **'Gold'**
  String get gold;

  /// No description provided for @registered.
  ///
  /// In en, this message translates to:
  /// **'Registered:'**
  String get registered;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @affiliateCode.
  ///
  /// In en, this message translates to:
  /// **'Affiliate Code'**
  String get affiliateCode;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @insufficientFunds.
  ///
  /// In en, this message translates to:
  /// **'Insufficient funds'**
  String get insufficientFunds;

  /// No description provided for @waiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get waiting;

  /// No description provided for @amounts.
  ///
  /// In en, this message translates to:
  /// **'Amounts'**
  String get amounts;

  /// No description provided for @fees.
  ///
  /// In en, this message translates to:
  /// **'Fees'**
  String get fees;

  /// No description provided for @awaitingPayment.
  ///
  /// In en, this message translates to:
  /// **'Awaiting payment'**
  String get awaitingPayment;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About '**
  String get about;

  /// No description provided for @paymentReceived.
  ///
  /// In en, this message translates to:
  /// **'Payment received'**
  String get paymentReceived;

  /// No description provided for @totalFees.
  ///
  /// In en, this message translates to:
  /// **'Total fees'**
  String get totalFees;

  /// No description provided for @confirmPin.
  ///
  /// In en, this message translates to:
  /// **'Confirm PIN'**
  String get confirmPin;

  /// No description provided for @pinsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'PINs do not match'**
  String get pinsDoNotMatch;

  /// No description provided for @attemptsRemaining.
  ///
  /// In en, this message translates to:
  /// **'attempts remaining'**
  String get attemptsRemaining;

  /// No description provided for @support.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get support;

  /// No description provided for @price.
  ///
  /// In en, this message translates to:
  /// **'Price: '**
  String get price;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get register;

  /// No description provided for @bitcoin.
  ///
  /// In en, this message translates to:
  /// **'Bitcoin'**
  String get bitcoin;

  /// No description provided for @username.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get username;

  /// No description provided for @payments.
  ///
  /// In en, this message translates to:
  /// **'payments'**
  String get payments;

  /// No description provided for @migrate.
  ///
  /// In en, this message translates to:
  /// **'Migrate'**
  String get migrate;

  /// No description provided for @invalidInput.
  ///
  /// In en, this message translates to:
  /// **'Invalid Input'**
  String get invalidInput;

  /// No description provided for @warning.
  ///
  /// In en, this message translates to:
  /// **'Warning'**
  String get warning;

  /// No description provided for @information.
  ///
  /// In en, this message translates to:
  /// **'Information'**
  String get information;

  /// No description provided for @fromAsset.
  ///
  /// In en, this message translates to:
  /// **'From Asset'**
  String get fromAsset;

  /// No description provided for @toAsset.
  ///
  /// In en, this message translates to:
  /// **'To Asset'**
  String get toAsset;

  /// No description provided for @providerFee.
  ///
  /// In en, this message translates to:
  /// **'Provider fee'**
  String get providerFee;

  /// No description provided for @networkFee2.
  ///
  /// In en, this message translates to:
  /// **'Network fee'**
  String get networkFee2;

  /// No description provided for @minAmount.
  ///
  /// In en, this message translates to:
  /// **'Min amount'**
  String get minAmount;

  /// No description provided for @price2.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get price2;

  /// No description provided for @feeRate.
  ///
  /// In en, this message translates to:
  /// **'Fee rate'**
  String get feeRate;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// No description provided for @buy.
  ///
  /// In en, this message translates to:
  /// **'Buy'**
  String get buy;

  /// No description provided for @sell.
  ///
  /// In en, this message translates to:
  /// **'Sell'**
  String get sell;

  /// No description provided for @deposit.
  ///
  /// In en, this message translates to:
  /// **'Deposit'**
  String get deposit;

  /// No description provided for @serviceFee.
  ///
  /// In en, this message translates to:
  /// **'Service Fee'**
  String get serviceFee;

  /// No description provided for @store.
  ///
  /// In en, this message translates to:
  /// **'Store'**
  String get store;

  /// No description provided for @paymentStatus.
  ///
  /// In en, this message translates to:
  /// **'Payment Status'**
  String get paymentStatus;

  /// No description provided for @paid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get paid;

  /// No description provided for @asset.
  ///
  /// In en, this message translates to:
  /// **'Asset'**
  String get asset;

  /// No description provided for @recipient.
  ///
  /// In en, this message translates to:
  /// **'Recipient'**
  String get recipient;

  /// No description provided for @confirmation.
  ///
  /// In en, this message translates to:
  /// **'Confirmation'**
  String get confirmation;

  /// No description provided for @transactionId.
  ///
  /// In en, this message translates to:
  /// **'Transaction ID'**
  String get transactionId;

  /// No description provided for @copied.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get copied;

  /// No description provided for @blocks.
  ///
  /// In en, this message translates to:
  /// **'blocks'**
  String get blocks;

  /// No description provided for @purchase.
  ///
  /// In en, this message translates to:
  /// **'Purchase'**
  String get purchase;

  /// The door that funds the bitcoin balance, always shown beside the bitcoin mark. Mirrors dollarDeposit on the Dollars screen.
  ///
  /// In en, this message translates to:
  /// **'Purchase Bitcoin'**
  String get purchaseBitcoin;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @accounts.
  ///
  /// In en, this message translates to:
  /// **'Accounts'**
  String get accounts;

  /// No description provided for @searchAction.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get searchAction;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'ALL'**
  String get all;

  /// No description provided for @confirmTransaction.
  ///
  /// In en, this message translates to:
  /// **'Confirm Transaction'**
  String get confirmTransaction;

  /// No description provided for @syncing.
  ///
  /// In en, this message translates to:
  /// **'Syncing'**
  String get syncing;

  /// No description provided for @online.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get online;

  /// No description provided for @offline.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get offline;

  /// No description provided for @transactions.
  ///
  /// In en, this message translates to:
  /// **'Transactions'**
  String get transactions;

  /// No description provided for @optional.
  ///
  /// In en, this message translates to:
  /// **'(Optional)'**
  String get optional;

  /// No description provided for @recipientAddress.
  ///
  /// In en, this message translates to:
  /// **'Recipient Address'**
  String get recipientAddress;

  /// No description provided for @variation.
  ///
  /// In en, this message translates to:
  /// **'Variation'**
  String get variation;

  /// No description provided for @chatWithSupport.
  ///
  /// In en, this message translates to:
  /// **'Chat with support'**
  String get chatWithSupport;

  /// No description provided for @id.
  ///
  /// In en, this message translates to:
  /// **'ID'**
  String get id;

  /// No description provided for @from.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get from;

  /// No description provided for @to.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get to;

  /// No description provided for @paymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Payment Method'**
  String get paymentMethod;

  /// No description provided for @provider.
  ///
  /// In en, this message translates to:
  /// **'Provider'**
  String get provider;

  /// No description provided for @sync.
  ///
  /// In en, this message translates to:
  /// **'Sync'**
  String get sync;

  /// No description provided for @min.
  ///
  /// In en, this message translates to:
  /// **'Min'**
  String get min;

  /// No description provided for @max.
  ///
  /// In en, this message translates to:
  /// **'Max'**
  String get max;

  /// Screen-reader label of the Max chip beside an amount: fills the largest amount allowed.
  ///
  /// In en, this message translates to:
  /// **'Use maximum'**
  String get amountUseMaximum;

  /// No description provided for @serviceFee2.
  ///
  /// In en, this message translates to:
  /// **'Service fee'**
  String get serviceFee2;

  /// No description provided for @backupCompleted.
  ///
  /// In en, this message translates to:
  /// **'Backup Completed'**
  String get backupCompleted;

  /// No description provided for @waitingForDeposit.
  ///
  /// In en, this message translates to:
  /// **'Waiting for deposit'**
  String get waitingForDeposit;

  /// No description provided for @refundInProgress.
  ///
  /// In en, this message translates to:
  /// **'Refund in progress'**
  String get refundInProgress;

  /// No description provided for @shift.
  ///
  /// In en, this message translates to:
  /// **'Shift'**
  String get shift;

  /// No description provided for @expiresAt.
  ///
  /// In en, this message translates to:
  /// **'Expires At'**
  String get expiresAt;

  /// No description provided for @coin.
  ///
  /// In en, this message translates to:
  /// **'Coin'**
  String get coin;

  /// No description provided for @network.
  ///
  /// In en, this message translates to:
  /// **'Network'**
  String get network;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @memo.
  ///
  /// In en, this message translates to:
  /// **'Memo'**
  String get memo;

  /// No description provided for @networkFeeUsd.
  ///
  /// In en, this message translates to:
  /// **'Network Fee USD'**
  String get networkFeeUsd;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @copiedToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard'**
  String get copiedToClipboard;

  /// No description provided for @expired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get expired;

  /// No description provided for @receiveAddress.
  ///
  /// In en, this message translates to:
  /// **'Receive Address'**
  String get receiveAddress;

  /// No description provided for @mandatory.
  ///
  /// In en, this message translates to:
  /// **'(Mandatory)'**
  String get mandatory;

  /// No description provided for @refreshing.
  ///
  /// In en, this message translates to:
  /// **'Refreshing'**
  String get refreshing;

  /// No description provided for @release.
  ///
  /// In en, this message translates to:
  /// **'Release'**
  String get release;

  /// No description provided for @insufficientBalance.
  ///
  /// In en, this message translates to:
  /// **'Insufficient balance'**
  String get insufficientBalance;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome Back'**
  String get welcomeBack;

  /// No description provided for @forgotPin2.
  ///
  /// In en, this message translates to:
  /// **'Forgot PIN?'**
  String get forgotPin2;

  /// No description provided for @biometricUnlock.
  ///
  /// In en, this message translates to:
  /// **'Biometric unlock'**
  String get biometricUnlock;

  /// No description provided for @createAPin.
  ///
  /// In en, this message translates to:
  /// **'Create a PIN'**
  String get createAPin;

  /// No description provided for @confirmYourPin.
  ///
  /// In en, this message translates to:
  /// **'Confirm Your PIN'**
  String get confirmYourPin;

  /// No description provided for @depositAddress.
  ///
  /// In en, this message translates to:
  /// **'Deposit address'**
  String get depositAddress;

  /// No description provided for @rate.
  ///
  /// In en, this message translates to:
  /// **'Rate'**
  String get rate;

  /// No description provided for @marketData.
  ///
  /// In en, this message translates to:
  /// **'Market Data'**
  String get marketData;

  /// No description provided for @swapInitiated.
  ///
  /// In en, this message translates to:
  /// **'Swap Initiated'**
  String get swapInitiated;

  /// No description provided for @reverse.
  ///
  /// In en, this message translates to:
  /// **'Reverse'**
  String get reverse;

  /// No description provided for @refunded.
  ///
  /// In en, this message translates to:
  /// **'Refunded'**
  String get refunded;

  /// No description provided for @comment.
  ///
  /// In en, this message translates to:
  /// **'Comment'**
  String get comment;

  /// No description provided for @pleaseEnterAValidAmount.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid amount'**
  String get pleaseEnterAValidAmount;

  /// No description provided for @usernameUpdatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Username updated successfully!'**
  String get usernameUpdatedSuccessfully;

  /// No description provided for @editUsername.
  ///
  /// In en, this message translates to:
  /// **'Edit Username'**
  String get editUsername;

  /// No description provided for @editLightningAddress.
  ///
  /// In en, this message translates to:
  /// **'Edit Lightning Address'**
  String get editLightningAddress;

  /// No description provided for @pleaseEnterAUsername.
  ///
  /// In en, this message translates to:
  /// **'Please enter a username.'**
  String get pleaseEnterAUsername;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get saveChanges;

  /// No description provided for @usernameAlreadyExists.
  ///
  /// In en, this message translates to:
  /// **'Username already exists'**
  String get usernameAlreadyExists;

  /// No description provided for @anErrorOccurredPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'An error occurred. Please try again.'**
  String get anErrorOccurredPleaseTryAgain;

  /// No description provided for @paymentPending.
  ///
  /// In en, this message translates to:
  /// **'Payment Pending'**
  String get paymentPending;

  /// No description provided for @expires.
  ///
  /// In en, this message translates to:
  /// **'Expires'**
  String get expires;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @onChainTxid.
  ///
  /// In en, this message translates to:
  /// **'On-chain TXID'**
  String get onChainTxid;

  /// No description provided for @paymentHash.
  ///
  /// In en, this message translates to:
  /// **'Payment Hash'**
  String get paymentHash;

  /// No description provided for @sendTx.
  ///
  /// In en, this message translates to:
  /// **'Send TX'**
  String get sendTx;

  /// No description provided for @verifyBackup.
  ///
  /// In en, this message translates to:
  /// **'Verify Backup'**
  String get verifyBackup;

  /// No description provided for @slow.
  ///
  /// In en, this message translates to:
  /// **'Slow'**
  String get slow;

  /// No description provided for @fast.
  ///
  /// In en, this message translates to:
  /// **'Fast'**
  String get fast;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @transactionIdCopied.
  ///
  /// In en, this message translates to:
  /// **'Transaction ID copied'**
  String get transactionIdCopied;

  /// No description provided for @quoting.
  ///
  /// In en, this message translates to:
  /// **'Quoting'**
  String get quoting;

  /// No description provided for @valuation.
  ///
  /// In en, this message translates to:
  /// **'Valuation'**
  String get valuation;

  /// No description provided for @allocation.
  ///
  /// In en, this message translates to:
  /// **'Allocation'**
  String get allocation;

  /// No description provided for @checking.
  ///
  /// In en, this message translates to:
  /// **'Checking...'**
  String get checking;

  /// No description provided for @comingSoon2.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get comingSoon2;

  /// No description provided for @sendTo.
  ///
  /// In en, this message translates to:
  /// **'Send to'**
  String get sendTo;

  /// No description provided for @quoteExpired.
  ///
  /// In en, this message translates to:
  /// **'Quote expired'**
  String get quoteExpired;

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// No description provided for @actionRequired.
  ///
  /// In en, this message translates to:
  /// **'Action Required'**
  String get actionRequired;

  /// No description provided for @activeWallet.
  ///
  /// In en, this message translates to:
  /// **'Active wallet'**
  String get activeWallet;

  /// No description provided for @activity.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get activity;

  /// No description provided for @addressCopied.
  ///
  /// In en, this message translates to:
  /// **'Address copied'**
  String get addressCopied;

  /// No description provided for @addressMismatchTheAddressOnYourJadeDoesNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Address mismatch! The address on your Jade does not match.'**
  String get addressMismatchTheAddressOnYourJadeDoesNotMatch;

  /// No description provided for @addressMismatchTheAddressOnYourLedgerDoesNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Address mismatch! The address on your Ledger does not match.'**
  String get addressMismatchTheAddressOnYourLedgerDoesNotMatch;

  /// No description provided for @addressVerifiedOnJade.
  ///
  /// In en, this message translates to:
  /// **'Address verified on Jade'**
  String get addressVerifiedOnJade;

  /// No description provided for @addressVerifiedOnLedger.
  ///
  /// In en, this message translates to:
  /// **'Address verified on Ledger'**
  String get addressVerifiedOnLedger;

  /// No description provided for @afterYourDeviceSignsTheTransactionScanTheSignedQrCodeItDisplays.
  ///
  /// In en, this message translates to:
  /// **'After your device signs the transaction, scan the signed QR code it displays.'**
  String get afterYourDeviceSignsTheTransactionScanTheSignedQrCodeItDisplays;

  /// No description provided for @appPin.
  ///
  /// In en, this message translates to:
  /// **'App PIN'**
  String get appPin;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @available.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get available;

  /// No description provided for @avg.
  ///
  /// In en, this message translates to:
  /// **'Avg'**
  String get avg;

  /// No description provided for @btc.
  ///
  /// In en, this message translates to:
  /// **'BTC'**
  String get btc;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @bitcoinAddress.
  ///
  /// In en, this message translates to:
  /// **'Bitcoin Address'**
  String get bitcoinAddress;

  /// No description provided for @bitcoinNetwork.
  ///
  /// In en, this message translates to:
  /// **'Bitcoin Network'**
  String get bitcoinNetwork;

  /// No description provided for @bitcoinLightningSpark.
  ///
  /// In en, this message translates to:
  /// **'Bitcoin, Lightning & Spark'**
  String get bitcoinLightningSpark;

  /// No description provided for @blockHeight.
  ///
  /// In en, this message translates to:
  /// **'Block Height'**
  String get blockHeight;

  /// No description provided for @buys.
  ///
  /// In en, this message translates to:
  /// **'Buys'**
  String get buys;

  /// No description provided for @changeUnlockCode.
  ///
  /// In en, this message translates to:
  /// **'Change unlock code'**
  String get changeUnlockCode;

  /// No description provided for @chooseWhichWalletsToIncludeInTheReport.
  ///
  /// In en, this message translates to:
  /// **'Choose which wallets to include in the report.'**
  String get chooseWhichWalletsToIncludeInTheReport;

  /// No description provided for @claimDeposit.
  ///
  /// In en, this message translates to:
  /// **'Claim Deposit'**
  String get claimDeposit;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @confirmClaim.
  ///
  /// In en, this message translates to:
  /// **'Confirm Claim'**
  String get confirmClaim;

  /// No description provided for @connectSign.
  ///
  /// In en, this message translates to:
  /// **'Connect & Sign'**
  String get connectSign;

  /// No description provided for @continueLabel.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// No description provided for @createdAt.
  ///
  /// In en, this message translates to:
  /// **'Created At'**
  String get createdAt;

  /// No description provided for @creatingWallet.
  ///
  /// In en, this message translates to:
  /// **'Creating wallet...'**
  String get creatingWallet;

  /// No description provided for @currentWallet.
  ///
  /// In en, this message translates to:
  /// **'Current Wallet'**
  String get currentWallet;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get darkMode;

  /// No description provided for @deselectAll.
  ///
  /// In en, this message translates to:
  /// **'Deselect All'**
  String get deselectAll;

  /// No description provided for @destinationNetwork.
  ///
  /// In en, this message translates to:
  /// **'Destination Network'**
  String get destinationNetwork;

  /// No description provided for @displayCurrency.
  ///
  /// In en, this message translates to:
  /// **'Display currency'**
  String get displayCurrency;

  /// No description provided for @electrumNode.
  ///
  /// In en, this message translates to:
  /// **'Bitcoin server'**
  String get electrumNode;

  /// No description provided for @encrypted.
  ///
  /// In en, this message translates to:
  /// **'Encrypted'**
  String get encrypted;

  /// No description provided for @ensureTheNodeIsActiveIncorrectNodesMayShowIncorrectBalances.
  ///
  /// In en, this message translates to:
  /// **'Ensure the node is active. Incorrect nodes may show incorrect balances.'**
  String get ensureTheNodeIsActiveIncorrectNodesMayShowIncorrectBalances;

  /// No description provided for @enterAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount.'**
  String get enterAmount;

  /// No description provided for @enterAAssetCodeAddress.
  ///
  /// In en, this message translates to:
  /// **'Enter a {assetCode} address'**
  String enterAAssetCodeAddress(String assetCode);

  /// No description provided for @enterYourPinOnTheJadeDevice.
  ///
  /// In en, this message translates to:
  /// **'Enter your PIN on the Jade device...'**
  String get enterYourPinOnTheJadeDevice;

  /// No description provided for @errorLoadingUtxos.
  ///
  /// In en, this message translates to:
  /// **'Could not load coins'**
  String get errorLoadingUtxos;

  /// No description provided for @errorLoadingData.
  ///
  /// In en, this message translates to:
  /// **'Error loading data'**
  String get errorLoadingData;

  /// No description provided for @errorLoadingPriceData.
  ///
  /// In en, this message translates to:
  /// **'Error loading price data'**
  String get errorLoadingPriceData;

  /// No description provided for @export.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get export;

  /// No description provided for @exportPeriod.
  ///
  /// In en, this message translates to:
  /// **'Period'**
  String get exportPeriod;

  /// No description provided for @exportPeriodAllTime.
  ///
  /// In en, this message translates to:
  /// **'All time'**
  String get exportPeriodAllTime;

  /// No description provided for @exportPeriodThisYear.
  ///
  /// In en, this message translates to:
  /// **'This year'**
  String get exportPeriodThisYear;

  /// No description provided for @exportPeriodLastYear.
  ///
  /// In en, this message translates to:
  /// **'Last year'**
  String get exportPeriodLastYear;

  /// No description provided for @exportPeriodLast90Days.
  ///
  /// In en, this message translates to:
  /// **'Last 90 days'**
  String get exportPeriodLast90Days;

  /// No description provided for @exportOrientationOnly.
  ///
  /// In en, this message translates to:
  /// **'This report is for personal orientation only. It is not a tax document and may be incomplete or inaccurate.'**
  String get exportOrientationOnly;

  /// No description provided for @exportActivitySubtitle.
  ///
  /// In en, this message translates to:
  /// **'PDF report or CSV spreadsheet of your wallet, investing and predictions activity'**
  String get exportActivitySubtitle;

  /// No description provided for @exportTransactionsSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Export transactions'**
  String get exportTransactionsSheetTitle;

  /// No description provided for @exported.
  ///
  /// In en, this message translates to:
  /// **'Exported'**
  String get exported;

  /// No description provided for @failedToGetAddress.
  ///
  /// In en, this message translates to:
  /// **'Failed to get Address'**
  String get failedToGetAddress;

  /// No description provided for @failedToLoadUtxos.
  ///
  /// In en, this message translates to:
  /// **'Could not load coins'**
  String get failedToLoadUtxos;

  /// No description provided for @fasterIsMoreExpensiveSlowerIsCheaperButTakesLonger.
  ///
  /// In en, this message translates to:
  /// **'Faster is more expensive, slower is cheaper but takes longer.'**
  String get fasterIsMoreExpensiveSlowerIsCheaperButTakesLonger;

  /// No description provided for @feeRate2.
  ///
  /// In en, this message translates to:
  /// **'Fee Rate'**
  String get feeRate2;

  /// No description provided for @hlMarketInvestCta.
  ///
  /// In en, this message translates to:
  /// **'Invest'**
  String get hlMarketInvestCta;

  /// No description provided for @financials.
  ///
  /// In en, this message translates to:
  /// **'Financials'**
  String get financials;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccount;

  /// First half of the welcome screen headline. The accent lands on the second half, so the two are separate strings and the lead keeps its trailing space.
  ///
  /// In en, this message translates to:
  /// **'Change starts with '**
  String get startTaglineLead;

  /// Second half of the welcome screen headline, drawn in the accent colour.
  ///
  /// In en, this message translates to:
  /// **'you.'**
  String get startTaglineAccent;

  /// No description provided for @goBack.
  ///
  /// In en, this message translates to:
  /// **'Go Back'**
  String get goBack;

  /// No description provided for @gotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get gotIt;

  /// No description provided for @howItWorks2.
  ///
  /// In en, this message translates to:
  /// **'How it works'**
  String get howItWorks2;

  /// No description provided for @importSignedFile.
  ///
  /// In en, this message translates to:
  /// **'Import Signed File'**
  String get importSignedFile;

  /// No description provided for @importTheSignedFileBackFromYourSdCard.
  ///
  /// In en, this message translates to:
  /// **'Import the signed file back from your SD card.'**
  String get importTheSignedFileBackFromYourSdCard;

  /// No description provided for @incorrectPin.
  ///
  /// In en, this message translates to:
  /// **'Incorrect PIN'**
  String get incorrectPin;

  /// No description provided for @inputsOutputs.
  ///
  /// In en, this message translates to:
  /// **'Inputs / Outputs'**
  String get inputsOutputs;

  /// No description provided for @insufficientBalanceForFees.
  ///
  /// In en, this message translates to:
  /// **'Insufficient balance for fees'**
  String get insufficientBalanceForFees;

  /// No description provided for @invalidAddressOrAmount.
  ///
  /// In en, this message translates to:
  /// **'Invalid address or amount'**
  String get invalidAddressOrAmount;

  /// No description provided for @liquidity.
  ///
  /// In en, this message translates to:
  /// **'LIQUIDITY'**
  String get liquidity;

  /// No description provided for @lastUpdated.
  ///
  /// In en, this message translates to:
  /// **'Last Updated'**
  String get lastUpdated;

  /// No description provided for @lastAttemptWalletWillBeErased.
  ///
  /// In en, this message translates to:
  /// **'Last attempt. Wallet will be erased.'**
  String get lastAttemptWalletWillBeErased;

  /// No description provided for @lightMode.
  ///
  /// In en, this message translates to:
  /// **'Light Mode'**
  String get lightMode;

  /// No description provided for @lightningBitcoin.
  ///
  /// In en, this message translates to:
  /// **'Lightning Bitcoin'**
  String get lightningBitcoin;

  /// No description provided for @loadTheFileOnYourSigningDeviceAndApproveTheTransaction.
  ///
  /// In en, this message translates to:
  /// **'Load the file on your signing device and approve the transaction.'**
  String get loadTheFileOnYourSigningDeviceAndApproveTheTransaction;

  /// No description provided for @mustBe6Digits.
  ///
  /// In en, this message translates to:
  /// **'Must be 6 digits'**
  String get mustBe6Digits;

  /// No description provided for @netFlow.
  ///
  /// In en, this message translates to:
  /// **'Net Flow'**
  String get netFlow;

  /// No description provided for @networkSpeed.
  ///
  /// In en, this message translates to:
  /// **'Network Speed'**
  String get networkSpeed;

  /// No description provided for @feeEstimateUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Fee estimate unavailable. Retry or set a custom fee.'**
  String get feeEstimateUnavailable;

  /// No description provided for @feeRatesStale.
  ///
  /// In en, this message translates to:
  /// **'Live fee rates are unavailable right now. These are recent estimates.'**
  String get feeRatesStale;

  /// No description provided for @feeSpeedTimeRate.
  ///
  /// In en, this message translates to:
  /// **'{time}  ·  {rate} sat/vB'**
  String feeSpeedTimeRate(String time, String rate);

  /// No description provided for @advanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get advanced;

  /// No description provided for @customFeeActive.
  ///
  /// In en, this message translates to:
  /// **'Custom fee: {rate} sat/vB'**
  String customFeeActive(String rate);

  /// No description provided for @coinSelectionCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 coin selected} other{{count} coins selected}}'**
  String coinSelectionCount(int count);

  /// No description provided for @coinSelectionToSend.
  ///
  /// In en, this message translates to:
  /// **'To send'**
  String get coinSelectionToSend;

  /// No description provided for @coinSelectionEstimatedFee.
  ///
  /// In en, this message translates to:
  /// **'Estimated fee'**
  String get coinSelectionEstimatedFee;

  /// No description provided for @coinSelectionEnough.
  ///
  /// In en, this message translates to:
  /// **'Enough to cover the payment and the network fee.'**
  String get coinSelectionEnough;

  /// No description provided for @coinSelectionNotEnough.
  ///
  /// In en, this message translates to:
  /// **'Not enough yet. Select more coins.'**
  String get coinSelectionNotEnough;

  /// No description provided for @coinSelectionAutomaticHint.
  ///
  /// In en, this message translates to:
  /// **'Automatic selection picks the coins for you.'**
  String get coinSelectionAutomaticHint;

  /// No description provided for @coinSelectionDrainHint.
  ///
  /// In en, this message translates to:
  /// **'Every selected coin will be sent in full.'**
  String get coinSelectionDrainHint;

  /// No description provided for @noUtxosAvailable.
  ///
  /// In en, this message translates to:
  /// **'No coins available'**
  String get noUtxosAvailable;

  /// No description provided for @noActiveWalletFound.
  ///
  /// In en, this message translates to:
  /// **'No active wallet found.'**
  String get noActiveWalletFound;

  /// No description provided for @noPriceDataForThisRange.
  ///
  /// In en, this message translates to:
  /// **'No price data for this range'**
  String get noPriceDataForThisRange;

  /// No description provided for @noResults.
  ///
  /// In en, this message translates to:
  /// **'No results'**
  String get noResults;

  /// No description provided for @noTransactionSelected.
  ///
  /// In en, this message translates to:
  /// **'No transaction selected'**
  String get noTransactionSelected;

  /// No description provided for @noTransactionsToExport.
  ///
  /// In en, this message translates to:
  /// **'No transactions to export'**
  String get noTransactionsToExport;

  /// No description provided for @noWalletSelected.
  ///
  /// In en, this message translates to:
  /// **'No wallet selected'**
  String get noWalletSelected;

  /// No description provided for @nodeId.
  ///
  /// In en, this message translates to:
  /// **'Node ID'**
  String get nodeId;

  /// No description provided for @notAvailable.
  ///
  /// In en, this message translates to:
  /// **'Not Available'**
  String get notAvailable;

  /// No description provided for @onlyLowercaseLettersNumbersAndAreAllowed2.
  ///
  /// In en, this message translates to:
  /// **'Only lowercase letters, numbers, and \"._-\" are allowed.'**
  String get onlyLowercaseLettersNumbersAndAreAllowed2;

  /// No description provided for @out.
  ///
  /// In en, this message translates to:
  /// **'Out'**
  String get out;

  /// No description provided for @overview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get overview;

  /// No description provided for @pasteSignedTransactionHere.
  ///
  /// In en, this message translates to:
  /// **'Paste signed transaction here...'**
  String get pasteSignedTransactionHere;

  /// No description provided for @pasteTheSignedTransactionBelowAndSubmit.
  ///
  /// In en, this message translates to:
  /// **'Paste the signed transaction below and submit.'**
  String get pasteTheSignedTransactionBelowAndSubmit;

  /// No description provided for @pleaseEnterAWalletName.
  ///
  /// In en, this message translates to:
  /// **'Please enter a wallet name'**
  String get pleaseEnterAWalletName;

  /// No description provided for @pleaseEnterAnAddress.
  ///
  /// In en, this message translates to:
  /// **'Please enter an address.'**
  String get pleaseEnterAnAddress;

  /// No description provided for @pleaseSetUpYourPinFirst.
  ///
  /// In en, this message translates to:
  /// **'Please set up your PIN first'**
  String get pleaseSetUpYourPinFirst;

  /// No description provided for @popular.
  ///
  /// In en, this message translates to:
  /// **'Popular'**
  String get popular;

  /// No description provided for @preferences.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get preferences;

  /// No description provided for @preimage.
  ///
  /// In en, this message translates to:
  /// **'Preimage'**
  String get preimage;

  /// No description provided for @private.
  ///
  /// In en, this message translates to:
  /// **'Private'**
  String get private;

  /// No description provided for @receiveBitcoin.
  ///
  /// In en, this message translates to:
  /// **'Receive Bitcoin'**
  String get receiveBitcoin;

  /// No description provided for @refunding.
  ///
  /// In en, this message translates to:
  /// **'Refunding'**
  String get refunding;

  /// No description provided for @refundingDeposit.
  ///
  /// In en, this message translates to:
  /// **'Refunding Deposit'**
  String get refundingDeposit;

  /// No description provided for @rename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get rename;

  /// No description provided for @renameWallet.
  ///
  /// In en, this message translates to:
  /// **'Rename Wallet'**
  String get renameWallet;

  /// No description provided for @requirements.
  ///
  /// In en, this message translates to:
  /// **'Requirements:'**
  String get requirements;

  /// No description provided for @scan.
  ///
  /// In en, this message translates to:
  /// **'Scan'**
  String get scan;

  /// No description provided for @scanSignedQr.
  ///
  /// In en, this message translates to:
  /// **'Scan Signed QR'**
  String get scanSignedQr;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// No description provided for @selectAll.
  ///
  /// In en, this message translates to:
  /// **'Select All'**
  String get selectAll;

  /// No description provided for @selectADateRange.
  ///
  /// In en, this message translates to:
  /// **'Select a date range.'**
  String get selectADateRange;

  /// No description provided for @selectTheCorrectWordForEachPosition2.
  ///
  /// In en, this message translates to:
  /// **'Select the correct word for each position'**
  String get selectTheCorrectWordForEachPosition2;

  /// No description provided for @sells.
  ///
  /// In en, this message translates to:
  /// **'Sells'**
  String get sells;

  /// No description provided for @signedTransactionDoesNotMatchOriginalBroadcastAborted.
  ///
  /// In en, this message translates to:
  /// **'Signed transaction does not match the original. Broadcast aborted for safety.'**
  String get signedTransactionDoesNotMatchOriginalBroadcastAborted;

  /// No description provided for @showThisQrCodeToYourSigningDeviceAndLetItScanAllFrames.
  ///
  /// In en, this message translates to:
  /// **'Show this QR code to your signing device and let it scan all frames.'**
  String get showThisQrCodeToYourSigningDeviceAndLetItScanAllFrames;

  /// No description provided for @signTheTransactionWithYourExternalToolOrDevice.
  ///
  /// In en, this message translates to:
  /// **'Sign the transaction with your external tool or device.'**
  String get signTheTransactionWithYourExternalToolOrDevice;

  /// No description provided for @sparkTransfer.
  ///
  /// In en, this message translates to:
  /// **'Spark Transfer'**
  String get sparkTransfer;

  /// No description provided for @split.
  ///
  /// In en, this message translates to:
  /// **'Split'**
  String get split;

  /// No description provided for @tapBelowToConnectYouLlBePromptedToOpenTheBitcoinAppIfNeeded.
  ///
  /// In en, this message translates to:
  /// **'Tap below to connect. You\'ll be prompted to open the Bitcoin app if needed.'**
  String get tapBelowToConnectYouLlBePromptedToOpenTheBitcoinAppIfNeeded;

  /// No description provided for @technicalDetails.
  ///
  /// In en, this message translates to:
  /// **'Technical Details'**
  String get technicalDetails;

  /// No description provided for @timestamp.
  ///
  /// In en, this message translates to:
  /// **'Timestamp'**
  String get timestamp;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @totalFee.
  ///
  /// In en, this message translates to:
  /// **'Total Fee'**
  String get totalFee;

  /// No description provided for @hlYieldAvailableLine.
  ///
  /// In en, this message translates to:
  /// **'{amount} available'**
  String hlYieldAvailableLine(String amount);

  /// No description provided for @trackAddress.
  ///
  /// In en, this message translates to:
  /// **'Track Address'**
  String get trackAddress;

  /// No description provided for @trading.
  ///
  /// In en, this message translates to:
  /// **'Investing'**
  String get trading;

  /// No description provided for @turnOnYourJadeAndEnableBluetooth.
  ///
  /// In en, this message translates to:
  /// **'Turn on your Jade and enable Bluetooth.'**
  String get turnOnYourJadeAndEnableBluetooth;

  /// No description provided for @txId.
  ///
  /// In en, this message translates to:
  /// **'Tx ID'**
  String get txId;

  /// No description provided for @unclaimedDeposit.
  ///
  /// In en, this message translates to:
  /// **'Unclaimed Deposit'**
  String get unclaimedDeposit;

  /// No description provided for @verifyYourBackup.
  ///
  /// In en, this message translates to:
  /// **'Verify Your Backup'**
  String get verifyYourBackup;

  /// No description provided for @verifyOnJade.
  ///
  /// In en, this message translates to:
  /// **'Verify on Jade'**
  String get verifyOnJade;

  /// No description provided for @verifyOnLedger.
  ///
  /// In en, this message translates to:
  /// **'Verify on Ledger'**
  String get verifyOnLedger;

  /// No description provided for @verifying.
  ///
  /// In en, this message translates to:
  /// **'Verifying...'**
  String get verifying;

  /// No description provided for @viewInMempool.
  ///
  /// In en, this message translates to:
  /// **'View in Mempool'**
  String get viewInMempool;

  /// No description provided for @viewOnSparkScan.
  ///
  /// In en, this message translates to:
  /// **'View on Spark Scan'**
  String get viewOnSparkScan;

  /// No description provided for @volume.
  ///
  /// In en, this message translates to:
  /// **'Volume'**
  String get volume;

  /// No description provided for @vout.
  ///
  /// In en, this message translates to:
  /// **'Vout'**
  String get vout;

  /// No description provided for @walletCreated.
  ///
  /// In en, this message translates to:
  /// **'Wallet Created'**
  String get walletCreated;

  /// No description provided for @walletName.
  ///
  /// In en, this message translates to:
  /// **'Wallet Name'**
  String get walletName;

  /// No description provided for @watchOnly.
  ///
  /// In en, this message translates to:
  /// **'Watch Only'**
  String get watchOnly;

  /// No description provided for @withdraw.
  ///
  /// In en, this message translates to:
  /// **'Withdraw'**
  String get withdraw;

  /// No description provided for @youReceive.
  ///
  /// In en, this message translates to:
  /// **'You receive'**
  String get youReceive;

  /// No description provided for @youSend.
  ///
  /// In en, this message translates to:
  /// **'You send'**
  String get youSend;

  /// No description provided for @k10Min.
  ///
  /// In en, this message translates to:
  /// **'~10 min'**
  String get k10Min;

  /// No description provided for @k30Min.
  ///
  /// In en, this message translates to:
  /// **'~30 min'**
  String get k30Min;

  /// No description provided for @k60Min.
  ///
  /// In en, this message translates to:
  /// **'~60 min'**
  String get k60Min;

  /// No description provided for @predictions.
  ///
  /// In en, this message translates to:
  /// **'Predictions'**
  String get predictions;

  /// No description provided for @enterPinToContinue.
  ///
  /// In en, this message translates to:
  /// **'Enter PIN to continue'**
  String get enterPinToContinue;

  /// No description provided for @verifyYourIdentity.
  ///
  /// In en, this message translates to:
  /// **'Verify your identity'**
  String get verifyYourIdentity;

  /// No description provided for @restoreSecretsTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore your wallets on this phone'**
  String get restoreSecretsTitle;

  /// No description provided for @restoreSecretsBody.
  ///
  /// In en, this message translates to:
  /// **'Your wallet key stays on your old phone for your safety, so it did not move with your data. Restore each wallet to keep going here.'**
  String get restoreSecretsBody;

  /// No description provided for @restoreNeedsRecovery.
  ///
  /// In en, this message translates to:
  /// **'Needs recovery'**
  String get restoreNeedsRecovery;

  /// No description provided for @restoreWalletRestored.
  ///
  /// In en, this message translates to:
  /// **'Restored'**
  String get restoreWalletRestored;

  /// No description provided for @restoreEnterPhrase.
  ///
  /// In en, this message translates to:
  /// **'Enter recovery phrase'**
  String get restoreEnterPhrase;

  /// No description provided for @restorePhraseMatch.
  ///
  /// In en, this message translates to:
  /// **'These words match {walletName}.'**
  String restorePhraseMatch(String walletName);

  /// No description provided for @restorePhraseMismatch.
  ///
  /// In en, this message translates to:
  /// **'These words belong to a different wallet. Check them and try again.'**
  String get restorePhraseMismatch;

  /// No description provided for @restorePhraseUnverified.
  ///
  /// In en, this message translates to:
  /// **'{walletName} has no saved check. These words hold {amount} on the Bitcoin network. Use them for this wallet?'**
  String restorePhraseUnverified(String walletName, String amount);

  /// No description provided for @restoreBalanceUnknown.
  ///
  /// In en, this message translates to:
  /// **'an unknown amount'**
  String get restoreBalanceUnknown;

  /// No description provided for @restoreAddAsNewWallet.
  ///
  /// In en, this message translates to:
  /// **'Add as a new wallet'**
  String get restoreAddAsNewWallet;

  /// No description provided for @restoreUseLegacyCopy.
  ///
  /// In en, this message translates to:
  /// **'Use saved recovery copy'**
  String get restoreUseLegacyCopy;

  /// Button that restores a wallet with the passkey held by the platform account. Names the account because that is where the person has to still have access.
  ///
  /// In en, this message translates to:
  /// **'Use your {account}'**
  String restoreUsePasskey(String account);

  /// Shown when a passkey restore fails. Names the platform account so the person knows which one to check.
  ///
  /// In en, this message translates to:
  /// **'Kute couldn\'t restore this wallet with your {account}. Try again.'**
  String restorePasskeyFailed(String account);

  /// No description provided for @restoreUsePhraseInstead.
  ///
  /// In en, this message translates to:
  /// **'Use your 12 words instead'**
  String get restoreUsePhraseInstead;

  /// No description provided for @restoreStartFresh.
  ///
  /// In en, this message translates to:
  /// **'Start fresh'**
  String get restoreStartFresh;

  /// No description provided for @restoreStartFreshConfirm.
  ///
  /// In en, this message translates to:
  /// **'Type {word} to remove every wallet from this phone.'**
  String restoreStartFreshConfirm(String word);

  /// No description provided for @restoreStartFreshWord.
  ///
  /// In en, this message translates to:
  /// **'DELETE'**
  String get restoreStartFreshWord;

  /// No description provided for @restoreWalletsAction.
  ///
  /// In en, this message translates to:
  /// **'Restore wallets'**
  String get restoreWalletsAction;

  /// No description provided for @seedUnavailableBanner.
  ///
  /// In en, this message translates to:
  /// **'This wallet needs to be restored on this phone.'**
  String get seedUnavailableBanner;

  /// No description provided for @seedUnavailableAction.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get seedUnavailableAction;

  /// No description provided for @storageUnavailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Kute can\'t reach your phone\'s secure storage right now.'**
  String get storageUnavailableTitle;

  /// No description provided for @storageUnavailableBody.
  ///
  /// In en, this message translates to:
  /// **'Your wallets are safe. Try again in a moment.'**
  String get storageUnavailableBody;

  /// No description provided for @storageUnavailableRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get storageUnavailableRetry;

  /// No description provided for @pinSheetLocked.
  ///
  /// In en, this message translates to:
  /// **'Too many wrong PINs. Kute is locked for now.'**
  String get pinSheetLocked;

  /// No description provided for @changePinBlocked.
  ///
  /// In en, this message translates to:
  /// **'Kute can\'t change your PIN while a wallet can\'t be read. Try again later.'**
  String get changePinBlocked;

  /// No description provided for @backupDoneDeviceBound.
  ///
  /// In en, this message translates to:
  /// **'Your 12 words are how you restore this wallet on a new phone. Phone backups and transfers don\'t carry your wallet key.'**
  String get backupDoneDeviceBound;

  /// No description provided for @walletsShowQr.
  ///
  /// In en, this message translates to:
  /// **'Show QR code'**
  String get walletsShowQr;

  /// No description provided for @seedHiddenWhileRecording.
  ///
  /// In en, this message translates to:
  /// **'Your recovery phrase is hidden while your screen is being recorded.'**
  String get seedHiddenWhileRecording;

  /// No description provided for @seedScreenshotWarning.
  ///
  /// In en, this message translates to:
  /// **'You took a screenshot of your recovery phrase. Delete it from your photos to keep your wallet safe.'**
  String get seedScreenshotWarning;

  /// No description provided for @lockedForTime.
  ///
  /// In en, this message translates to:
  /// **'Locked for {time}'**
  String lockedForTime(String time);

  /// No description provided for @customFee.
  ///
  /// In en, this message translates to:
  /// **'Custom Fee'**
  String get customFee;

  /// No description provided for @setLabel.
  ///
  /// In en, this message translates to:
  /// **'Set'**
  String get setLabel;

  /// No description provided for @standard.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get standard;

  /// No description provided for @sendRouteDetails.
  ///
  /// In en, this message translates to:
  /// **'Route details'**
  String get sendRouteDetails;

  /// No description provided for @sendRouteDetailsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Who moves the money and where it goes'**
  String get sendRouteDetailsSubtitle;

  /// No description provided for @sendAssetOnNetwork.
  ///
  /// In en, this message translates to:
  /// **'{asset} on {network}'**
  String sendAssetOnNetwork(String asset, String network);

  /// No description provided for @sendWhichNetworkIsThisAddressOn.
  ///
  /// In en, this message translates to:
  /// **'Which network is this address on?'**
  String get sendWhichNetworkIsThisAddressOn;

  /// No description provided for @sendTapToChoose.
  ///
  /// In en, this message translates to:
  /// **'Tap to choose'**
  String get sendTapToChoose;

  /// No description provided for @sendThisWalletCanOnlySendBitcoin.
  ///
  /// In en, this message translates to:
  /// **'This wallet can only send Bitcoin.'**
  String get sendThisWalletCanOnlySendBitcoin;

  /// No description provided for @sendWhereTo.
  ///
  /// In en, this message translates to:
  /// **'Where to?'**
  String get sendWhereTo;

  /// No description provided for @sendNetworkFeeFor.
  ///
  /// In en, this message translates to:
  /// **'{speed} network fee'**
  String sendNetworkFeeFor(String speed);

  /// No description provided for @scanOnlyFromSpendingWallet.
  ///
  /// In en, this message translates to:
  /// **'This code can only be paid from your spending wallet.'**
  String get scanOnlyFromSpendingWallet;

  /// No description provided for @scanAddressOnAnotherNetwork.
  ///
  /// In en, this message translates to:
  /// **'This address is on another network. Choose which one next.'**
  String get scanAddressOnAnotherNetwork;

  /// No description provided for @hwUnsignedTransactionCopied.
  ///
  /// In en, this message translates to:
  /// **'Unsigned transaction copied'**
  String get hwUnsignedTransactionCopied;

  /// No description provided for @hwApproveOnLedger.
  ///
  /// In en, this message translates to:
  /// **'Approve on your Ledger'**
  String get hwApproveOnLedger;

  /// No description provided for @hwApproveOnJade.
  ///
  /// In en, this message translates to:
  /// **'Approve on your Jade'**
  String get hwApproveOnJade;

  /// No description provided for @hwOtherWaysToSign.
  ///
  /// In en, this message translates to:
  /// **'Other ways to sign'**
  String get hwOtherWaysToSign;

  /// No description provided for @hwExportUnsignedTransactionStep.
  ///
  /// In en, this message translates to:
  /// **'Save the unsigned transaction file to your SD card or device storage.'**
  String get hwExportUnsignedTransactionStep;

  /// No description provided for @hwSaveUnsignedTransaction.
  ///
  /// In en, this message translates to:
  /// **'Save unsigned transaction'**
  String get hwSaveUnsignedTransaction;

  /// No description provided for @hwCopyUnsignedTransactionStep.
  ///
  /// In en, this message translates to:
  /// **'Copy the unsigned transaction and paste it into your signing tool.'**
  String get hwCopyUnsignedTransactionStep;

  /// No description provided for @hwCopyUnsignedTransaction.
  ///
  /// In en, this message translates to:
  /// **'Copy unsigned transaction'**
  String get hwCopyUnsignedTransaction;

  /// No description provided for @hwNerdFormat.
  ///
  /// In en, this message translates to:
  /// **'Format'**
  String get hwNerdFormat;

  /// No description provided for @hwNerdSize.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get hwNerdSize;

  /// No description provided for @hwNerdBytes.
  ///
  /// In en, this message translates to:
  /// **'{count} bytes'**
  String hwNerdBytes(String count);

  /// No description provided for @hwNerdFingerprint.
  ///
  /// In en, this message translates to:
  /// **'Wallet fingerprint'**
  String get hwNerdFingerprint;

  /// No description provided for @hwNerdUnsignedTransaction.
  ///
  /// In en, this message translates to:
  /// **'Unsigned transaction'**
  String get hwNerdUnsignedTransaction;

  /// No description provided for @qrHavingTroubleScanning.
  ///
  /// In en, this message translates to:
  /// **'Having trouble scanning?'**
  String get qrHavingTroubleScanning;

  /// No description provided for @qrCouldNotBuild.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t build the QR code for this transaction.'**
  String get qrCouldNotBuild;

  /// No description provided for @qrTooLargeSwitchAnimated.
  ///
  /// In en, this message translates to:
  /// **'This transaction is too large for a single QR code. Switch to Animated and your signing device scans all {count} frames on its own.'**
  String qrTooLargeSwitchAnimated(String count);

  /// No description provided for @qrTooLargeUseAnimated.
  ///
  /// In en, this message translates to:
  /// **'This transaction is too large for a single QR code. Use Animated instead.'**
  String get qrTooLargeUseAnimated;

  /// No description provided for @sendApproveOnYourDeviceNext.
  ///
  /// In en, this message translates to:
  /// **'You approve it on your device next'**
  String get sendApproveOnYourDeviceNext;

  /// No description provided for @sendPreparingTransaction.
  ///
  /// In en, this message translates to:
  /// **'Preparing the transaction…'**
  String get sendPreparingTransaction;

  /// No description provided for @sendDetectedLightningPayment.
  ///
  /// In en, this message translates to:
  /// **'Lightning payment'**
  String get sendDetectedLightningPayment;

  /// No description provided for @sendDetectedLightningAddress.
  ///
  /// In en, this message translates to:
  /// **'Lightning address'**
  String get sendDetectedLightningAddress;

  /// Under the payee name on Send's recipient card and Review when Branta (a payment-code registry, a brand name: keep it) vouches for the address.
  ///
  /// In en, this message translates to:
  /// **'Verified by Branta'**
  String get sendVerifiedByBranta;

  /// Warning on Send when Branta reports the address in a scanned or pasted payment code was swapped (tampered). Branta is a brand name: keep it.
  ///
  /// In en, this message translates to:
  /// **'Branta says this address was swapped. Check it with the recipient before you send.'**
  String get sendBrantaTampered;

  /// No description provided for @sendDetectedBitcoinAddress.
  ///
  /// In en, this message translates to:
  /// **'Bitcoin address'**
  String get sendDetectedBitcoinAddress;

  /// No description provided for @sendDetectedSpendingWalletAddress.
  ///
  /// In en, this message translates to:
  /// **'Spending wallet address'**
  String get sendDetectedSpendingWalletAddress;

  /// No description provided for @sendDetectedEthereumStyleAddress.
  ///
  /// In en, this message translates to:
  /// **'Ethereum style address'**
  String get sendDetectedEthereumStyleAddress;

  /// No description provided for @sendDetectedSolanaAddress.
  ///
  /// In en, this message translates to:
  /// **'Solana address'**
  String get sendDetectedSolanaAddress;

  /// No description provided for @walletImportedWithOthers.
  ///
  /// In en, this message translates to:
  /// **'{wallet} now appears with your other wallets.'**
  String walletImportedWithOthers(String wallet);

  /// No description provided for @sendCouldNotSend.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t send. Nothing left your wallet.'**
  String get sendCouldNotSend;

  /// No description provided for @sendCouldNotComplete.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t complete this send. Check your activity before trying again.'**
  String get sendCouldNotComplete;

  /// No description provided for @sendCouldNotEstimateFee.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t estimate the fee. Try again.'**
  String get sendCouldNotEstimateFee;

  /// No description provided for @sendCouldNotPrepare.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t prepare this payment. Check the amount and address, then try again.'**
  String get sendCouldNotPrepare;

  /// No description provided for @scanCouldNotRead.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t read that code. Try again.'**
  String get scanCouldNotRead;

  /// Scanner: the code scanned is a recovery phrase or a private key, never an address; nothing is put into Send.
  ///
  /// In en, this message translates to:
  /// **'This code looks like a recovery phrase or private key, not an address. Keep it private.'**
  String get scanSecretRefused;

  /// No description provided for @walletImportCouldNotImport.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t import this wallet. Try again.'**
  String get walletImportCouldNotImport;

  /// No description provided for @receiveWithdrawalCouldNotClaim.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t claim this withdrawal. Try again.'**
  String get receiveWithdrawalCouldNotClaim;

  /// No description provided for @hwCouldNotReadSignedFile.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t read that file. Pick the signed transaction file and try again.'**
  String get hwCouldNotReadSignedFile;

  /// No description provided for @hwCouldNotSignWithJade.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t sign with your Jade. Check the device and try again.'**
  String get hwCouldNotSignWithJade;

  /// No description provided for @jadeErrorWrongDevice.
  ///
  /// In en, this message translates to:
  /// **'This Jade isn\'t the one paired with this wallet. Nothing was signed. Connect the paired Jade, or re-pair this one by updating the wallet\'s master fingerprint.'**
  String get jadeErrorWrongDevice;

  /// No description provided for @medium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get medium;

  /// No description provided for @claimFeeWarning.
  ///
  /// In en, this message translates to:
  /// **'Fee is more than half the deposit value'**
  String get claimFeeWarning;

  /// No description provided for @claimFeeExceedsDeposit.
  ///
  /// In en, this message translates to:
  /// **'Fee exceeds deposit value'**
  String get claimFeeExceedsDeposit;

  /// No description provided for @btcUsd.
  ///
  /// In en, this message translates to:
  /// **'BTC/USD'**
  String get btcUsd;

  /// No description provided for @longLabel.
  ///
  /// In en, this message translates to:
  /// **'Long'**
  String get longLabel;

  /// No description provided for @shortLabel.
  ///
  /// In en, this message translates to:
  /// **'Short'**
  String get shortLabel;

  /// No description provided for @upLabel.
  ///
  /// In en, this message translates to:
  /// **'Up'**
  String get upLabel;

  /// No description provided for @downLabel.
  ///
  /// In en, this message translates to:
  /// **'Down'**
  String get downLabel;

  /// No description provided for @backUpBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'Back up your wallet'**
  String get backUpBannerTitle;

  /// No description provided for @backUpBannerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'In case you lose your phone'**
  String get backUpBannerSubtitle;

  /// No description provided for @backUpBannerAction.
  ///
  /// In en, this message translates to:
  /// **'Back up'**
  String get backUpBannerAction;

  /// No description provided for @cancelOrder.
  ///
  /// In en, this message translates to:
  /// **'Cancel Order'**
  String get cancelOrder;

  /// No description provided for @requestRefund.
  ///
  /// In en, this message translates to:
  /// **'Request Refund'**
  String get requestRefund;

  /// No description provided for @unspent.
  ///
  /// In en, this message translates to:
  /// **'UNSPENT'**
  String get unspent;

  /// No description provided for @scanQrCode.
  ///
  /// In en, this message translates to:
  /// **'Scan QR Code'**
  String get scanQrCode;

  /// No description provided for @importFile.
  ///
  /// In en, this message translates to:
  /// **'Import File'**
  String get importFile;

  /// No description provided for @confirmImport.
  ///
  /// In en, this message translates to:
  /// **'Confirm Import'**
  String get confirmImport;

  /// No description provided for @openBitcoinApp.
  ///
  /// In en, this message translates to:
  /// **'Open Bitcoin App'**
  String get openBitcoinApp;

  /// No description provided for @addWallet.
  ///
  /// In en, this message translates to:
  /// **'Add account'**
  String get addWallet;

  /// No description provided for @recoveryPhrase.
  ///
  /// In en, this message translates to:
  /// **'Recovery phrase'**
  String get recoveryPhrase;

  /// No description provided for @qrError.
  ///
  /// In en, this message translates to:
  /// **'QR Error'**
  String get qrError;

  /// No description provided for @satVb.
  ///
  /// In en, this message translates to:
  /// **'sat/vB'**
  String get satVb;

  /// No description provided for @method.
  ///
  /// In en, this message translates to:
  /// **'Method'**
  String get method;

  /// No description provided for @payout.
  ///
  /// In en, this message translates to:
  /// **'Payout'**
  String get payout;

  /// No description provided for @maxSlippage.
  ///
  /// In en, this message translates to:
  /// **'Max slippage'**
  String get maxSlippage;

  /// No description provided for @tapToRetry.
  ///
  /// In en, this message translates to:
  /// **'Tap to retry'**
  String get tapToRetry;

  /// No description provided for @resolved.
  ///
  /// In en, this message translates to:
  /// **'Resolved'**
  String get resolved;

  /// No description provided for @bid.
  ///
  /// In en, this message translates to:
  /// **'Bid'**
  String get bid;

  /// No description provided for @ask.
  ///
  /// In en, this message translates to:
  /// **'Ask'**
  String get ask;

  /// No description provided for @feeAmountSats.
  ///
  /// In en, this message translates to:
  /// **'{fee} sats'**
  String feeAmountSats(String fee);

  /// No description provided for @errorMessage.
  ///
  /// In en, this message translates to:
  /// **'Error: {err}'**
  String errorMessage(String err);

  /// No description provided for @ledgerBitcoinAppNotOpenMessage.
  ///
  /// In en, this message translates to:
  /// **'Your Ledger is connected, but the Bitcoin app isn\\\'t open yet.\\n\\nPlease open the Bitcoin app on your Ledger device, then tap Retry.'**
  String get ledgerBitcoinAppNotOpenMessage;

  /// No description provided for @selectWalletType.
  ///
  /// In en, this message translates to:
  /// **'Select Wallet Type'**
  String get selectWalletType;

  /// No description provided for @chooseDeviceForXpub.
  ///
  /// In en, this message translates to:
  /// **'Choose the device that generated this xpub'**
  String get chooseDeviceForXpub;

  /// No description provided for @connectViaBluetooth.
  ///
  /// In en, this message translates to:
  /// **'Connect to {device} via Bluetooth'**
  String connectViaBluetooth(String device);

  /// No description provided for @scanBitcoinAddressQr.
  ///
  /// In en, this message translates to:
  /// **'Scan a Bitcoin address QR code'**
  String get scanBitcoinAddressQr;

  /// No description provided for @findBitcoinAddressToTrack.
  ///
  /// In en, this message translates to:
  /// **'Find the Bitcoin address you want to track.'**
  String get findBitcoinAddressToTrack;

  /// No description provided for @tapToScanQrCode.
  ///
  /// In en, this message translates to:
  /// **'Tap below to scan the QR code.'**
  String get tapToScanQrCode;

  /// No description provided for @pasteBitcoinAddressFromClipboard.
  ///
  /// In en, this message translates to:
  /// **'Paste a Bitcoin address from clipboard'**
  String get pasteBitcoinAddressFromClipboard;

  /// No description provided for @searchPredictions.
  ///
  /// In en, this message translates to:
  /// **'Search predictions...'**
  String get searchPredictions;

  /// No description provided for @labelOptional.
  ///
  /// In en, this message translates to:
  /// **'Label (optional)'**
  String get labelOptional;

  /// No description provided for @bluetooth.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth'**
  String get bluetooth;

  /// No description provided for @connectJade.
  ///
  /// In en, this message translates to:
  /// **'Connect Jade'**
  String get connectJade;

  /// No description provided for @connectLedger.
  ///
  /// In en, this message translates to:
  /// **'Connect Ledger'**
  String get connectLedger;

  /// No description provided for @target.
  ///
  /// In en, this message translates to:
  /// **'Target'**
  String get target;

  /// No description provided for @attention.
  ///
  /// In en, this message translates to:
  /// **'Attention'**
  String get attention;

  /// No description provided for @sdCard.
  ///
  /// In en, this message translates to:
  /// **'SD Card'**
  String get sdCard;

  /// No description provided for @utxoDust.
  ///
  /// In en, this message translates to:
  /// **'Dust'**
  String get utxoDust;

  /// No description provided for @coinMapAgeTitle.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get coinMapAgeTitle;

  /// No description provided for @coinMapAgeDay.
  ///
  /// In en, this message translates to:
  /// **'Under a day'**
  String get coinMapAgeDay;

  /// No description provided for @coinMapAgeMonth.
  ///
  /// In en, this message translates to:
  /// **'Under a month'**
  String get coinMapAgeMonth;

  /// No description provided for @coinMapAgeYear.
  ///
  /// In en, this message translates to:
  /// **'Under a year'**
  String get coinMapAgeYear;

  /// No description provided for @coinMapAgeOlder.
  ///
  /// In en, this message translates to:
  /// **'Over a year'**
  String get coinMapAgeOlder;

  /// No description provided for @coinMapDustLegend.
  ///
  /// In en, this message translates to:
  /// **'Dust under {sats} sats'**
  String coinMapDustLegend(String sats);

  /// No description provided for @coinMapDustCoins.
  ///
  /// In en, this message translates to:
  /// **'Dust coins'**
  String get coinMapDustCoins;

  /// No description provided for @coinMapSmallCoins.
  ///
  /// In en, this message translates to:
  /// **'Smaller coins'**
  String get coinMapSmallCoins;

  /// No description provided for @coinMapAgeShortHours.
  ///
  /// In en, this message translates to:
  /// **'{count}h'**
  String coinMapAgeShortHours(int count);

  /// No description provided for @coinMapAgeShortDays.
  ///
  /// In en, this message translates to:
  /// **'{count}d'**
  String coinMapAgeShortDays(int count);

  /// No description provided for @coinMapAgeShortMonths.
  ///
  /// In en, this message translates to:
  /// **'{count}mo'**
  String coinMapAgeShortMonths(int count);

  /// No description provided for @coinMapAgeShortYears.
  ///
  /// In en, this message translates to:
  /// **'{count}y'**
  String coinMapAgeShortYears(int count);

  /// Shown in place of the instruction on the confirm PIN screen when the two entries differ.
  ///
  /// In en, this message translates to:
  /// **'That did not match. Enter it again.'**
  String get pinsDoNotMatchRetry;

  /// No description provided for @referrerFriendInvitedYou.
  ///
  /// In en, this message translates to:
  /// **'A friend invited you'**
  String get referrerFriendInvitedYou;

  /// No description provided for @accountInviteMoreForRate.
  ///
  /// In en, this message translates to:
  /// **'Invite {count} more friends to earn {rate}%'**
  String accountInviteMoreForRate(int count, String rate);

  /// No description provided for @restoreReconnectDeviceRow.
  ///
  /// In en, this message translates to:
  /// **'Connect your device again'**
  String get restoreReconnectDeviceRow;

  /// No description provided for @restoreAddAddressAgainRow.
  ///
  /// In en, this message translates to:
  /// **'Add the address again'**
  String get restoreAddAddressAgainRow;

  /// No description provided for @restoreImportWalletAgainRow.
  ///
  /// In en, this message translates to:
  /// **'Import the wallet again'**
  String get restoreImportWalletAgainRow;

  /// No description provided for @removeWalletTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove {name} from this phone?'**
  String removeWalletTitle(String name);

  /// No description provided for @removeWalletHardwareBody.
  ///
  /// In en, this message translates to:
  /// **'Your bitcoin stays on your device. You can add it again any time.'**
  String get removeWalletHardwareBody;

  /// No description provided for @removeWalletViewOnlyBody.
  ///
  /// In en, this message translates to:
  /// **'Kute stops showing this wallet. Nothing is spent or moved.'**
  String get removeWalletViewOnlyBody;

  /// No description provided for @removeWalletTrackedBody.
  ///
  /// In en, this message translates to:
  /// **'Kute stops watching this address. Nothing is spent or moved.'**
  String get removeWalletTrackedBody;

  /// No description provided for @removeWalletHotBody.
  ///
  /// In en, this message translates to:
  /// **'You can only get it back with its recovery phrase. Make sure you have it written down.'**
  String get removeWalletHotBody;

  /// No description provided for @removeWalletPasskeyBody.
  ///
  /// In en, this message translates to:
  /// **'You can add it back later with the account you created it with.'**
  String get removeWalletPasskeyBody;

  /// No description provided for @removeWalletAction.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get removeWalletAction;

  /// No description provided for @forgotPinTitle.
  ///
  /// In en, this message translates to:
  /// **'Forgot your PIN?'**
  String get forgotPinTitle;

  /// No description provided for @forgotPinBody.
  ///
  /// In en, this message translates to:
  /// **'Add it back with your passkey or 12 words.'**
  String get forgotPinBody;

  /// No description provided for @forgotPinAction.
  ///
  /// In en, this message translates to:
  /// **'Remove and start over'**
  String get forgotPinAction;

  /// No description provided for @walletTypeHardware.
  ///
  /// In en, this message translates to:
  /// **'Hardware wallet'**
  String get walletTypeHardware;

  /// No description provided for @walletTypeViewOnly.
  ///
  /// In en, this message translates to:
  /// **'View only'**
  String get walletTypeViewOnly;

  /// No description provided for @walletTypeTracked.
  ///
  /// In en, this message translates to:
  /// **'Tracked address'**
  String get walletTypeTracked;

  /// No description provided for @walletTypeBitcoin.
  ///
  /// In en, this message translates to:
  /// **'Bitcoin wallet'**
  String get walletTypeBitcoin;

  /// No description provided for @walletTypeKute.
  ///
  /// In en, this message translates to:
  /// **'Kute wallet'**
  String get walletTypeKute;

  /// No description provided for @walletPublicKey.
  ///
  /// In en, this message translates to:
  /// **'Wallet public key'**
  String get walletPublicKey;

  /// No description provided for @walletPublicKeyShowFull.
  ///
  /// In en, this message translates to:
  /// **'Show full key'**
  String get walletPublicKeyShowFull;

  /// No description provided for @sparkRecoveryNote.
  ///
  /// In en, this message translates to:
  /// **'Spark is a fast layer on top of Bitcoin where Kute keeps your balance. Only you control it. A regular Bitcoin wallet won\'t show this balance from these words. To recover it, restore them in a wallet that supports Spark, like Kute, Wallet of Satoshi or Glow by Breez.'**
  String get sparkRecoveryNote;

  /// No description provided for @walletsNeverShareWordsPlain.
  ///
  /// In en, this message translates to:
  /// **'Never share these words. Anyone who has them can take everything in this wallet.'**
  String get walletsNeverShareWordsPlain;

  /// No description provided for @viewOnlyWalletTitle.
  ///
  /// In en, this message translates to:
  /// **'View only wallet'**
  String get viewOnlyWalletTitle;

  /// No description provided for @seedWordsViewOnlyNote.
  ///
  /// In en, this message translates to:
  /// **'This wallet is view only. Its keys are not on this phone, so there is no recovery phrase to show.'**
  String get seedWordsViewOnlyNote;

  /// No description provided for @exportCollectingActivity.
  ///
  /// In en, this message translates to:
  /// **'Collecting your activity'**
  String get exportCollectingActivity;

  /// No description provided for @exportBuildingReport.
  ///
  /// In en, this message translates to:
  /// **'Building your report'**
  String get exportBuildingReport;

  /// No description provided for @exportFormatPdf.
  ///
  /// In en, this message translates to:
  /// **'PDF'**
  String get exportFormatPdf;

  /// No description provided for @exportFormatCsv.
  ///
  /// In en, this message translates to:
  /// **'CSV'**
  String get exportFormatCsv;

  /// No description provided for @settingsAdvancedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Support info and technical options'**
  String get settingsAdvancedSubtitle;

  /// No description provided for @settingsServerDefault.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get settingsServerDefault;

  /// No description provided for @settingsServerCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get settingsServerCustom;

  /// No description provided for @settingsServerCustomSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your own server'**
  String get settingsServerCustomSubtitle;

  /// No description provided for @settingsMoreServers.
  ///
  /// In en, this message translates to:
  /// **'More servers'**
  String get settingsMoreServers;

  /// No description provided for @settingsServerAddress.
  ///
  /// In en, this message translates to:
  /// **'Server address'**
  String get settingsServerAddress;

  /// No description provided for @settingsServerAddressExample.
  ///
  /// In en, this message translates to:
  /// **'For example electrum.example.com:50002'**
  String get settingsServerAddressExample;

  /// No description provided for @settingsServerFormatError.
  ///
  /// In en, this message translates to:
  /// **'Enter a server address like electrum.example.com:50002 or an https address.'**
  String get settingsServerFormatError;

  /// No description provided for @importScanQrDescription.
  ///
  /// In en, this message translates to:
  /// **'Scan the QR code shown on your device'**
  String get importScanQrDescription;

  /// No description provided for @importFileDescription.
  ///
  /// In en, this message translates to:
  /// **'Load the file your device exported'**
  String get importFileDescription;

  /// No description provided for @importPasteDescription.
  ///
  /// In en, this message translates to:
  /// **'Paste the key here'**
  String get importPasteDescription;

  /// No description provided for @importPasteHint.
  ///
  /// In en, this message translates to:
  /// **'Paste the public key from your device'**
  String get importPasteHint;

  /// No description provided for @importKeyLooksGood.
  ///
  /// In en, this message translates to:
  /// **'Looks good'**
  String get importKeyLooksGood;

  /// No description provided for @importCustomPath.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get importCustomPath;

  /// No description provided for @importWhereIsQr.
  ///
  /// In en, this message translates to:
  /// **'Where do I find the QR code?'**
  String get importWhereIsQr;

  /// No description provided for @scannerKeepInFrame.
  ///
  /// In en, this message translates to:
  /// **'Keep the code in the frame'**
  String get scannerKeepInFrame;

  /// No description provided for @trackAddressPasteHint.
  ///
  /// In en, this message translates to:
  /// **'Paste a Bitcoin address'**
  String get trackAddressPasteHint;

  /// No description provided for @trackAddressWatchOnlyNote.
  ///
  /// In en, this message translates to:
  /// **'You can watch this address, but you can\'t send from it.'**
  String get trackAddressWatchOnlyNote;

  /// No description provided for @trackAddressHeroTitle.
  ///
  /// In en, this message translates to:
  /// **'Watch a Bitcoin address'**
  String get trackAddressHeroTitle;

  /// No description provided for @trackAddressHeroSubtitle.
  ///
  /// In en, this message translates to:
  /// **'See its balance and activity in Kute.'**
  String get trackAddressHeroSubtitle;

  /// No description provided for @settingsBackupAndRecovery.
  ///
  /// In en, this message translates to:
  /// **'Backup and recovery'**
  String get settingsBackupAndRecovery;

  /// No description provided for @settingsBackupAndRecoverySubtitle.
  ///
  /// In en, this message translates to:
  /// **'View your recovery phrase'**
  String get settingsBackupAndRecoverySubtitle;

  /// No description provided for @recoveryPhraseCopied.
  ///
  /// In en, this message translates to:
  /// **'Recovery phrase copied. The clipboard clears in 60 seconds.'**
  String get recoveryPhraseCopied;

  /// No description provided for @recoveryPhraseLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t show the recovery phrase for {walletName}. Please try again.'**
  String recoveryPhraseLoadFailed(String walletName);

  /// No description provided for @recoveryPhraseLoadFailedGeneric.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your recovery phrase. Please try again.'**
  String get recoveryPhraseLoadFailedGeneric;

  /// No description provided for @enterPinToViewRecoveryPhrase.
  ///
  /// In en, this message translates to:
  /// **'Enter your PIN to view the recovery phrase'**
  String get enterPinToViewRecoveryPhrase;

  /// No description provided for @recoveryPhraseInvalid.
  ///
  /// In en, this message translates to:
  /// **'These words don\'t form a valid recovery phrase. Check each word and try again.'**
  String get recoveryPhraseInvalid;

  /// No description provided for @recoverWithRecoveryPhrase.
  ///
  /// In en, this message translates to:
  /// **'Enter your recovery phrase to bring your wallet back.'**
  String get recoverWithRecoveryPhrase;

  /// No description provided for @recoveryPhraseSectionLabel.
  ///
  /// In en, this message translates to:
  /// **'Recovery phrase'**
  String get recoveryPhraseSectionLabel;

  /// No description provided for @recoverChoicePasskeyLookupFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t find your wallet. Try again, or log in with your 12 words.'**
  String get recoverChoicePasskeyLookupFailed;

  /// No description provided for @recoverChoicePasskeyRestoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open that wallet. Try again, or log in with your 12 words.'**
  String get recoverChoicePasskeyRestoreFailed;

  /// No description provided for @recoverChoiceNoPasskeyWallet.
  ///
  /// In en, this message translates to:
  /// **'No wallet was found. Log in with your 12 words instead.'**
  String get recoverChoiceNoPasskeyWallet;

  /// No description provided for @passkeyChoiceTitle.
  ///
  /// In en, this message translates to:
  /// **'Unlock with {method}'**
  String passkeyChoiceTitle(String method);

  /// No description provided for @passkeyChoiceTitleNoBiometrics.
  ///
  /// In en, this message translates to:
  /// **'Set up your wallet'**
  String get passkeyChoiceTitleNoBiometrics;

  /// No description provided for @passkeyChoiceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Kute uses {method} to protect your wallet. There is nothing to write down.'**
  String passkeyChoiceSubtitle(String method);

  /// No description provided for @passkeyChoiceToggle.
  ///
  /// In en, this message translates to:
  /// **'Use {method}'**
  String passkeyChoiceToggle(String method);

  /// No description provided for @passkeyChoiceFooter.
  ///
  /// In en, this message translates to:
  /// **'Your login is saved with your {account}. Keep that account and you can get back in on a new phone.'**
  String passkeyChoiceFooter(String account);

  /// No description provided for @passkeyChoiceAppleAccount.
  ///
  /// In en, this message translates to:
  /// **'Apple account'**
  String get passkeyChoiceAppleAccount;

  /// No description provided for @passkeyChoiceGoogleAccount.
  ///
  /// In en, this message translates to:
  /// **'Google account'**
  String get passkeyChoiceGoogleAccount;

  /// No description provided for @passkeyChoiceCancelled.
  ///
  /// In en, this message translates to:
  /// **'Setup cancelled. Nothing was created.'**
  String get passkeyChoiceCancelled;

  /// Quiet note on the onboarding screens after a passkey wallet was created, while its backup label is still being published in the background.
  ///
  /// In en, this message translates to:
  /// **'Syncing your backup…'**
  String get passkeyBackupSyncing;

  /// Backup reminder title for a passkey wallet whose label is not yet published, so it cannot be restored by passkey on a new phone yet.
  ///
  /// In en, this message translates to:
  /// **'Finish saving this wallet'**
  String get passkeyFinishBackupTitle;

  /// One-line backup reminder subtitle under passkeyFinishBackupTitle. 'it' is the wallet.
  ///
  /// In en, this message translates to:
  /// **'Saves its name, never your keys'**
  String get passkeyFinishBackupSubtitle;

  /// Shown after the user dismissed the passkey sheet the reminder opened: why the confirmation is needed.
  ///
  /// In en, this message translates to:
  /// **'Confirm with your passkey to save this wallet\'s name, so a new phone can find it. Your keys are never shared.'**
  String get passkeyFinishBackupBody;

  /// Error after the passkey confirmation when the backup label could not be published (usually offline).
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save this wallet\'s name. Check your connection and try again.'**
  String get passkeyFinishBackupFailed;

  /// No description provided for @passkeyCreateNewTitle.
  ///
  /// In en, this message translates to:
  /// **'No passkey found'**
  String get passkeyCreateNewTitle;

  /// Offered when the user dismissed the sign-in sheet on a device that holds no passkey.
  ///
  /// In en, this message translates to:
  /// **'Nothing was created. Create a new passkey for this wallet with {method} instead?'**
  String passkeyCreateNewBody(String method);

  /// No description provided for @passkeyCreateNewAction.
  ///
  /// In en, this message translates to:
  /// **'Create a new passkey'**
  String get passkeyCreateNewAction;

  /// No description provided for @passkeyChoiceFallbackWords.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t set up {method}. Your wallet was created with recovery words instead.'**
  String passkeyChoiceFallbackWords(String method);

  /// No description provided for @biometricFaceId.
  ///
  /// In en, this message translates to:
  /// **'Face ID'**
  String get biometricFaceId;

  /// No description provided for @biometricTouchId.
  ///
  /// In en, this message translates to:
  /// **'Touch ID'**
  String get biometricTouchId;

  /// No description provided for @biometricFingerprint.
  ///
  /// In en, this message translates to:
  /// **'fingerprint'**
  String get biometricFingerprint;

  /// No description provided for @biometricFaceUnlock.
  ///
  /// In en, this message translates to:
  /// **'face unlock'**
  String get biometricFaceUnlock;

  /// No description provided for @confirmationAddressTracked.
  ///
  /// In en, this message translates to:
  /// **'Address added'**
  String get confirmationAddressTracked;

  /// No description provided for @errorCopyCreateWallet.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t create your wallet. Please try again.'**
  String get errorCopyCreateWallet;

  /// No description provided for @errorCopySetPin.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save your PIN. Please try again.'**
  String get errorCopySetPin;

  /// No description provided for @errorCopyUnlock.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t unlock Kute. Please try again.'**
  String get errorCopyUnlock;

  /// No description provided for @errorCopyRecoverWallet.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t recover this wallet. Check the words and try again.'**
  String get errorCopyRecoverWallet;

  /// No description provided for @errorCopyImportWallet.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t add this wallet. Please try again.'**
  String get errorCopyImportWallet;

  /// No description provided for @errorCopyTrackAddress.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t add this address. Please try again.'**
  String get errorCopyTrackAddress;

  /// No description provided for @errorCopyReadFile.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t read that file. Please try again.'**
  String get errorCopyReadFile;

  /// No description provided for @errorCopyExport.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t build your report. Please try again.'**
  String get errorCopyExport;

  /// No description provided for @errorCopyChangePin.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t update your PIN. Please try again.'**
  String get errorCopyChangePin;

  /// No description provided for @restoreWriteFailedPlain.
  ///
  /// In en, this message translates to:
  /// **'Kute couldn\'t save this wallet on this phone. Nothing was deleted. Try again.'**
  String get restoreWriteFailedPlain;

  /// No description provided for @swapRouteTemporarilyUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This route is temporarily unavailable. Please try again later.'**
  String get swapRouteTemporarilyUnavailable;

  /// No description provided for @pleaseSetUpPINFirst.
  ///
  /// In en, this message translates to:
  /// **'Please set up your PIN first'**
  String get pleaseSetUpPINFirst;

  /// No description provided for @connectingToDevice.
  ///
  /// In en, this message translates to:
  /// **'Connecting to {device}...'**
  String connectingToDevice(String device);

  /// No description provided for @failedToRetrieveWalletData.
  ///
  /// In en, this message translates to:
  /// **'Failed to retrieve wallet data.'**
  String get failedToRetrieveWalletData;

  /// No description provided for @enterPINOnJadeDevice.
  ///
  /// In en, this message translates to:
  /// **'Enter your PIN on the Jade device...'**
  String get enterPINOnJadeDevice;

  /// No description provided for @orderCancelled.
  ///
  /// In en, this message translates to:
  /// **'Order cancelled'**
  String get orderCancelled;

  /// No description provided for @cannotSellTokenUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Cannot sell: token ID unavailable'**
  String get cannotSellTokenUnavailable;

  /// No description provided for @soldShares.
  ///
  /// In en, this message translates to:
  /// **'Sold {shares} shares of {outcome}'**
  String soldShares(String shares, String outcome);

  /// No description provided for @loadingAccount.
  ///
  /// In en, this message translates to:
  /// **'Loading your account...'**
  String get loadingAccount;

  /// No description provided for @outcomeNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'This outcome is not available for trading yet.'**
  String get outcomeNotAvailable;

  /// No description provided for @orderPlaced.
  ///
  /// In en, this message translates to:
  /// **'Order placed: {shares} shares of {outcome}'**
  String orderPlaced(String shares, String outcome);

  /// No description provided for @tradingUnavailableRegion.
  ///
  /// In en, this message translates to:
  /// **'Trading is restricted in the region your internet connection appears to be in. If this isn\'t where you are, check your VPN settings.'**
  String get tradingUnavailableRegion;

  /// No description provided for @ohlcOpen.
  ///
  /// In en, this message translates to:
  /// **'Open: '**
  String get ohlcOpen;

  /// No description provided for @ohlcHigh.
  ///
  /// In en, this message translates to:
  /// **'High: '**
  String get ohlcHigh;

  /// No description provided for @ohlcLow.
  ///
  /// In en, this message translates to:
  /// **'Low: '**
  String get ohlcLow;

  /// No description provided for @ohlcClose.
  ///
  /// In en, this message translates to:
  /// **'Close: '**
  String get ohlcClose;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @betaSurveyTitle.
  ///
  /// In en, this message translates to:
  /// **'Tell us a bit about you'**
  String get betaSurveyTitle;

  /// No description provided for @betaSurveySubtitle.
  ///
  /// In en, this message translates to:
  /// **'This helps us tailor Kute to people like you. Totally optional.'**
  String get betaSurveySubtitle;

  /// No description provided for @betaSurveyGender.
  ///
  /// In en, this message translates to:
  /// **'GENDER'**
  String get betaSurveyGender;

  /// No description provided for @betaSurveyMale.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get betaSurveyMale;

  /// No description provided for @betaSurveyFemale.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get betaSurveyFemale;

  /// No description provided for @betaSurveyAge.
  ///
  /// In en, this message translates to:
  /// **'AGE RANGE'**
  String get betaSurveyAge;

  /// No description provided for @betaSurveyContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get betaSurveyContinue;

  /// No description provided for @betaSurveySkip.
  ///
  /// In en, this message translates to:
  /// **'Skip this step'**
  String get betaSurveySkip;

  /// No description provided for @cashAppMinPerOrder.
  ///
  /// In en, this message translates to:
  /// **'The minimum is {amount} per order.'**
  String cashAppMinPerOrder(String amount);

  /// No description provided for @cashAppMaxPerOrder.
  ///
  /// In en, this message translates to:
  /// **'The maximum is {amount} per order.'**
  String cashAppMaxPerOrder(String amount);

  /// No description provided for @cashAppWaitingPayment.
  ///
  /// In en, this message translates to:
  /// **'Waiting for your payment'**
  String get cashAppWaitingPayment;

  /// No description provided for @cashAppScanInvoice.
  ///
  /// In en, this message translates to:
  /// **'Or scan the invoice with any Lightning wallet.'**
  String get cashAppScanInvoice;

  /// No description provided for @cashAppCopyInvoice.
  ///
  /// In en, this message translates to:
  /// **'Copy invoice'**
  String get cashAppCopyInvoice;

  /// No description provided for @cashAppInvoiceCopied.
  ///
  /// In en, this message translates to:
  /// **'Invoice copied'**
  String get cashAppInvoiceCopied;

  /// No description provided for @cashAppWaitingForApp.
  ///
  /// In en, this message translates to:
  /// **'Waiting for Cash App'**
  String get cashAppWaitingForApp;

  /// No description provided for @cashAppOpenAgain.
  ///
  /// In en, this message translates to:
  /// **'Open Cash App again'**
  String get cashAppOpenAgain;

  /// No description provided for @cashAppRefundNote.
  ///
  /// In en, this message translates to:
  /// **'If you already paid, the amount will be refunded.'**
  String get cashAppRefundNote;

  /// No description provided for @cashAppPaymentWindowEnded.
  ///
  /// In en, this message translates to:
  /// **'Payment window ended'**
  String get cashAppPaymentWindowEnded;

  /// No description provided for @cashAppPaymentWindowEndedChecking.
  ///
  /// In en, this message translates to:
  /// **'Payment window ended. Checking final status.'**
  String get cashAppPaymentWindowEndedChecking;

  /// No description provided for @cashAppCheckStatus.
  ///
  /// In en, this message translates to:
  /// **'Check status'**
  String get cashAppCheckStatus;

  /// No description provided for @cashAppCreateNewPurchase.
  ///
  /// In en, this message translates to:
  /// **'Create new purchase'**
  String get cashAppCreateNewPurchase;

  /// No description provided for @cashAppPreviousPurchaseTracked.
  ///
  /// In en, this message translates to:
  /// **'The previous purchase stays in Activity. Any payment already sent will still be tracked.'**
  String get cashAppPreviousPurchaseTracked;

  /// No description provided for @cashAppCancelPurchase.
  ///
  /// In en, this message translates to:
  /// **'Cancel purchase'**
  String get cashAppCancelPurchase;

  /// No description provided for @cashAppCancelPurchaseTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel this purchase?'**
  String get cashAppCancelPurchaseTitle;

  /// No description provided for @cashAppCancelPurchaseBody.
  ///
  /// In en, this message translates to:
  /// **'The invoice is removed from Activity and nothing more is expected from it. Only cancel if you have not sent the payment in Cash App. A payment already sent still arrives.'**
  String get cashAppCancelPurchaseBody;

  /// No description provided for @cashAppKeepPurchase.
  ///
  /// In en, this message translates to:
  /// **'Keep'**
  String get cashAppKeepPurchase;

  /// No description provided for @cashAppPurchaseCancelled.
  ///
  /// In en, this message translates to:
  /// **'Purchase cancelled'**
  String get cashAppPurchaseCancelled;

  /// No description provided for @cashAppInvoice.
  ///
  /// In en, this message translates to:
  /// **'Cash App invoice'**
  String get cashAppInvoice;

  /// No description provided for @cashAppBitcoinPurchased.
  ///
  /// In en, this message translates to:
  /// **'Bitcoin purchased'**
  String get cashAppBitcoinPurchased;

  /// No description provided for @cashAppDollarsPurchased.
  ///
  /// In en, this message translates to:
  /// **'Dollars purchased'**
  String get cashAppDollarsPurchased;

  /// No description provided for @coldWalletAddressUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Could not get a receive address for {name}. Try again.'**
  String coldWalletAddressUnavailable(String name);

  /// No description provided for @openCashApp.
  ///
  /// In en, this message translates to:
  /// **'Open Cash App'**
  String get openCashApp;

  /// No description provided for @purchaseProcessing.
  ///
  /// In en, this message translates to:
  /// **'Processing your purchase...'**
  String get purchaseProcessing;

  /// No description provided for @purchaseFailed.
  ///
  /// In en, this message translates to:
  /// **'Purchase failed'**
  String get purchaseFailed;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get tryAgain;

  /// No description provided for @shareLink.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get shareLink;

  /// No description provided for @deletePayLink.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deletePayLink;

  /// No description provided for @receiveInto.
  ///
  /// In en, this message translates to:
  /// **'Receive into'**
  String get receiveInto;

  /// No description provided for @receiveScanOrShareSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Scan or share this code to get paid.'**
  String get receiveScanOrShareSubtitle;

  /// No description provided for @receiveSyncingWalletCaption.
  ///
  /// In en, this message translates to:
  /// **'Syncing your wallet. The address will appear in a moment.'**
  String get receiveSyncingWalletCaption;

  /// No description provided for @receiveBeneficiary.
  ///
  /// In en, this message translates to:
  /// **'Beneficiary'**
  String get receiveBeneficiary;

  /// No description provided for @receiveFailedToGetRate.
  ///
  /// In en, this message translates to:
  /// **'Failed to get rate'**
  String get receiveFailedToGetRate;

  /// No description provided for @receiveNetworkErrorTapToRetry.
  ///
  /// In en, this message translates to:
  /// **'Network error. Tap to retry.'**
  String get receiveNetworkErrorTapToRetry;

  /// No description provided for @receiveUsdcWalletNotReady.
  ///
  /// In en, this message translates to:
  /// **'Your Predictions account is still setting up. Try again in a moment.'**
  String get receiveUsdcWalletNotReady;

  /// No description provided for @receiveConnectionFailed.
  ///
  /// In en, this message translates to:
  /// **'Connection failed.'**
  String get receiveConnectionFailed;

  /// No description provided for @receiveAuthenticationFailed.
  ///
  /// In en, this message translates to:
  /// **'Authentication failed.'**
  String get receiveAuthenticationFailed;

  /// No description provided for @receiveFailedToVerifyAddressOnJade.
  ///
  /// In en, this message translates to:
  /// **'Failed to verify address on Jade.'**
  String get receiveFailedToVerifyAddressOnJade;

  /// No description provided for @receivePickANewHandle.
  ///
  /// In en, this message translates to:
  /// **'Pick a new handle people will use to pay you.'**
  String get receivePickANewHandle;

  /// No description provided for @receiveQrFormatUnified.
  ///
  /// In en, this message translates to:
  /// **'Unified'**
  String get receiveQrFormatUnified;

  /// No description provided for @receiveQrFormatBitcoinOnly.
  ///
  /// In en, this message translates to:
  /// **'Bitcoin only'**
  String get receiveQrFormatBitcoinOnly;

  /// No description provided for @receiveQrFormatLightningOnly.
  ///
  /// In en, this message translates to:
  /// **'Lightning only'**
  String get receiveQrFormatLightningOnly;

  /// No description provided for @receiveQrCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'QR Code'**
  String get receiveQrCodeLabel;

  /// No description provided for @receiveCopyAndPaste.
  ///
  /// In en, this message translates to:
  /// **'Copy & Paste'**
  String get receiveCopyAndPaste;

  /// No description provided for @receiveSigningCancelledOrFailed.
  ///
  /// In en, this message translates to:
  /// **'Signing was cancelled or failed.'**
  String get receiveSigningCancelledOrFailed;

  /// No description provided for @receiveVerifyDetailsMatchDevice.
  ///
  /// In en, this message translates to:
  /// **'Verify these details match what your device displays.'**
  String get receiveVerifyDetailsMatchDevice;

  /// No description provided for @receiveSendingBitcoinTo.
  ///
  /// In en, this message translates to:
  /// **'Sending {amount} {unit} of Bitcoin to {address}'**
  String receiveSendingBitcoinTo(String amount, String unit, String address);

  /// No description provided for @receiveUsingQrPinUnlockJade.
  ///
  /// In en, this message translates to:
  /// **'Using QR PIN? Unlock your Jade here first'**
  String get receiveUsingQrPinUnlockJade;

  /// No description provided for @receiveConnecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting...'**
  String get receiveConnecting;

  /// No description provided for @receiveVerifyOnJadeScreenBeforeConfirming.
  ///
  /// In en, this message translates to:
  /// **'Verify the address and amount on your Jade screen before confirming.'**
  String get receiveVerifyOnJadeScreenBeforeConfirming;

  /// No description provided for @receiveVerifyOnLedgerScreenBeforeConfirming.
  ///
  /// In en, this message translates to:
  /// **'Verify the address and amount on your Ledger screen before confirming.'**
  String get receiveVerifyOnLedgerScreenBeforeConfirming;

  /// No description provided for @receiveWithdrawalNoBalance.
  ///
  /// In en, this message translates to:
  /// **'This withdrawal request has no available balance.'**
  String get receiveWithdrawalNoBalance;

  /// No description provided for @receiveLightningWithdrawal.
  ///
  /// In en, this message translates to:
  /// **'Lightning withdrawal'**
  String get receiveLightningWithdrawal;

  /// No description provided for @receiveWithdrawalLinkAlreadyUsed.
  ///
  /// In en, this message translates to:
  /// **'This withdrawal link has already been used.'**
  String get receiveWithdrawalLinkAlreadyUsed;

  /// No description provided for @receiveWithdrawalLinkExpired.
  ///
  /// In en, this message translates to:
  /// **'This withdrawal link has expired.'**
  String get receiveWithdrawalLinkExpired;

  /// No description provided for @receiveWithdrawalServiceUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reach the withdrawal service. Check your connection and try again.'**
  String get receiveWithdrawalServiceUnreachable;

  /// No description provided for @receiveNoQrCodeFoundInImage.
  ///
  /// In en, this message translates to:
  /// **'No QR code found in that image.'**
  String get receiveNoQrCodeFoundInImage;

  /// No description provided for @receiveCameraUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Camera unavailable'**
  String get receiveCameraUnavailable;

  /// No description provided for @receiveProcessing.
  ///
  /// In en, this message translates to:
  /// **'Processing...'**
  String get receiveProcessing;

  /// No description provided for @receiveGallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get receiveGallery;

  /// No description provided for @walletsSpendingAccountSection.
  ///
  /// In en, this message translates to:
  /// **'Spending account'**
  String get walletsSpendingAccountSection;

  /// No description provided for @walletsHardwareWalletsSection.
  ///
  /// In en, this message translates to:
  /// **'Hardware wallets'**
  String get walletsHardwareWalletsSection;

  /// No description provided for @walletsWatchAnAddressSection.
  ///
  /// In en, this message translates to:
  /// **'Watch an address'**
  String get walletsWatchAnAddressSection;

  /// No description provided for @walletsBank.
  ///
  /// In en, this message translates to:
  /// **'Bank'**
  String get walletsBank;

  /// No description provided for @walletsBankConnectionsComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Bank connections. Coming soon.'**
  String get walletsBankConnectionsComingSoon;

  /// No description provided for @walletsExchange.
  ///
  /// In en, this message translates to:
  /// **'Exchange'**
  String get walletsExchange;

  /// No description provided for @walletsExchangeImportComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Exchange import. Coming soon.'**
  String get walletsExchangeImportComingSoon;

  /// No description provided for @walletsWalletConnect.
  ///
  /// In en, this message translates to:
  /// **'WalletConnect'**
  String get walletsWalletConnect;

  /// No description provided for @walletsWalletConnectComingSoon.
  ///
  /// In en, this message translates to:
  /// **'WalletConnect. Coming soon.'**
  String get walletsWalletConnectComingSoon;

  /// No description provided for @walletsNostrWalletConnect.
  ///
  /// In en, this message translates to:
  /// **'Nostr Wallet Connect'**
  String get walletsNostrWalletConnect;

  /// No description provided for @walletsNostrWalletConnectComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Nostr Wallet Connect. Coming soon.'**
  String get walletsNostrWalletConnectComingSoon;

  /// No description provided for @walletsSoon.
  ///
  /// In en, this message translates to:
  /// **'Soon'**
  String get walletsSoon;

  /// No description provided for @walletsCouldntConnectToDevice.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t connect to your {device}.'**
  String walletsCouldntConnectToDevice(String device);

  /// No description provided for @walletsConnectionFailed.
  ///
  /// In en, this message translates to:
  /// **'Connection failed'**
  String get walletsConnectionFailed;

  /// No description provided for @walletsAuthenticationFailed.
  ///
  /// In en, this message translates to:
  /// **'Authentication failed'**
  String get walletsAuthenticationFailed;

  /// No description provided for @walletsJadeUnlockExportXpub.
  ///
  /// In en, this message translates to:
  /// **'Unlock your Jade and navigate to Options > Wallet > Export Xpub.'**
  String get walletsJadeUnlockExportXpub;

  /// No description provided for @walletsUsingQrPinUnlockJade.
  ///
  /// In en, this message translates to:
  /// **'Using QR PIN? Unlock your Jade here first'**
  String get walletsUsingQrPinUnlockJade;

  /// No description provided for @walletsJadeQrAppearScan.
  ///
  /// In en, this message translates to:
  /// **'A QR code will appear on the Jade screen. Tap below to scan it.'**
  String get walletsJadeQrAppearScan;

  /// No description provided for @walletsNavigateExportXpubQr.
  ///
  /// In en, this message translates to:
  /// **'On your {device}, navigate to Export Xpub and display the QR code.'**
  String walletsNavigateExportXpubQr(String device);

  /// No description provided for @walletsTapToScanQrFromDevice.
  ///
  /// In en, this message translates to:
  /// **'Tap below to scan the QR code from your device.'**
  String get walletsTapToScanQrFromDevice;

  /// No description provided for @walletsTurnOnJadeBluetoothEnabled.
  ///
  /// In en, this message translates to:
  /// **'Turn on your Jade and make sure Bluetooth is enabled.'**
  String get walletsTurnOnJadeBluetoothEnabled;

  /// No description provided for @walletsTapConnectEnterPinJade.
  ///
  /// In en, this message translates to:
  /// **'Tap below to connect. Enter your PIN when prompted on the Jade.'**
  String get walletsTapConnectEnterPinJade;

  /// No description provided for @walletsCloseLedgerLiveCompletely.
  ///
  /// In en, this message translates to:
  /// **'Close Ledger Live completely on your computer and phone.'**
  String get walletsCloseLedgerLiveCompletely;

  /// No description provided for @walletsTurnOnUnlockLedger.
  ///
  /// In en, this message translates to:
  /// **'Turn on and unlock your Ledger device.'**
  String get walletsTurnOnUnlockLedger;

  /// No description provided for @walletsAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get walletsAdvanced;

  /// No description provided for @walletsAddressType.
  ///
  /// In en, this message translates to:
  /// **'Address Type'**
  String get walletsAddressType;

  /// No description provided for @walletsAddressTypeHelper.
  ///
  /// In en, this message translates to:
  /// **'Most modern wallets use Native SegWit. Only change this if your device tells you to.'**
  String get walletsAddressTypeHelper;

  /// No description provided for @walletsDerivationPath.
  ///
  /// In en, this message translates to:
  /// **'Derivation Path'**
  String get walletsDerivationPath;

  /// No description provided for @walletsUsingCustomPathWarning.
  ///
  /// In en, this message translates to:
  /// **'Using custom path. Make sure it matches your hardware wallet.'**
  String get walletsUsingCustomPathWarning;

  /// No description provided for @walletsConnect.
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get walletsConnect;

  /// No description provided for @walletsImportXpubExplainer.
  ///
  /// In en, this message translates to:
  /// **'Connect your device to import its public key. Kute can show balances and receive funds while your keys stay on the device.'**
  String get walletsImportXpubExplainer;

  /// No description provided for @walletsInvalidKeyHint.
  ///
  /// In en, this message translates to:
  /// **'This does not look like a valid public key yet'**
  String get walletsInvalidKeyHint;

  /// No description provided for @walletsInvalidAddressHint.
  ///
  /// In en, this message translates to:
  /// **'This does not look like a valid Bitcoin address yet'**
  String get walletsInvalidAddressHint;

  /// No description provided for @walletsOtherWaysToImport.
  ///
  /// In en, this message translates to:
  /// **'Other ways to import'**
  String get walletsOtherWaysToImport;

  /// No description provided for @walletsFixTurnOnJadeUnlockPin.
  ///
  /// In en, this message translates to:
  /// **'Turn on your Jade and unlock it with your PIN.'**
  String get walletsFixTurnOnJadeUnlockPin;

  /// No description provided for @walletsFixBluetoothOnBothDevices.
  ///
  /// In en, this message translates to:
  /// **'Make sure Bluetooth is on for both devices.'**
  String get walletsFixBluetoothOnBothDevices;

  /// No description provided for @walletsFixKeepJadeClose.
  ///
  /// In en, this message translates to:
  /// **'Keep the Jade close to your phone.'**
  String get walletsFixKeepJadeClose;

  /// No description provided for @walletsFixCloseLedgerLive.
  ///
  /// In en, this message translates to:
  /// **'Close Ledger Live on your computer and phone.'**
  String get walletsFixCloseLedgerLive;

  /// No description provided for @walletsFixUnlockLedgerOpenBitcoinApp.
  ///
  /// In en, this message translates to:
  /// **'Unlock your Ledger and open the Bitcoin app.'**
  String get walletsFixUnlockLedgerOpenBitcoinApp;

  /// No description provided for @walletsTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get walletsTryAgain;

  /// No description provided for @walletsSupportedModels.
  ///
  /// In en, this message translates to:
  /// **'Supported models'**
  String get walletsSupportedModels;

  /// No description provided for @walletsExportWalletToFile.
  ///
  /// In en, this message translates to:
  /// **'On your {device}, export your wallet to a file (SD card or storage).'**
  String walletsExportWalletToFile(String device);

  /// No description provided for @walletsTapToImportFile.
  ///
  /// In en, this message translates to:
  /// **'Tap below to import the file.'**
  String get walletsTapToImportFile;

  /// No description provided for @walletsTrackedAddress.
  ///
  /// In en, this message translates to:
  /// **'Tracked address'**
  String get walletsTrackedAddress;

  /// No description provided for @walletsNoRecoveryPhraseStored.
  ///
  /// In en, this message translates to:
  /// **'No recovery phrase stored for this wallet.'**
  String get walletsNoRecoveryPhraseStored;

  /// No description provided for @walletsNoAddressStored.
  ///
  /// In en, this message translates to:
  /// **'No address stored for this wallet.'**
  String get walletsNoAddressStored;

  /// No description provided for @walletsSafeToShareViewOnly.
  ///
  /// In en, this message translates to:
  /// **'Safe to share. Anyone with this can see this wallet\'s balance and history but cannot spend.'**
  String get walletsSafeToShareViewOnly;

  /// No description provided for @walletsNoXpubStored.
  ///
  /// In en, this message translates to:
  /// **'No xpub stored for this wallet.'**
  String get walletsNoXpubStored;

  /// No description provided for @walletsXpubSafeToShare.
  ///
  /// In en, this message translates to:
  /// **'Safe to share for watch-only apps. Does not grant spending access.'**
  String get walletsXpubSafeToShare;

  /// No description provided for @accountName.
  ///
  /// In en, this message translates to:
  /// **'Account name'**
  String get accountName;

  /// No description provided for @walletsCheckingYourDevice.
  ///
  /// In en, this message translates to:
  /// **'Checking your device…'**
  String get walletsCheckingYourDevice;

  /// No description provided for @walletsNotAvailableOnDevice.
  ///
  /// In en, this message translates to:
  /// **'Not available on this device.'**
  String get walletsNotAvailableOnDevice;

  /// No description provided for @walletsNoRecoveryPhraseToManage.
  ///
  /// In en, this message translates to:
  /// **'No recovery phrase to manage.'**
  String get walletsNoRecoveryPhraseToManage;

  /// No description provided for @walletsWriteDown12WordsInstead.
  ///
  /// In en, this message translates to:
  /// **'You\'ll write down a 12-word recovery phrase instead.'**
  String get walletsWriteDown12WordsInstead;

  /// No description provided for @walletsShown12WordsWarning.
  ///
  /// In en, this message translates to:
  /// **'You\'ll be shown a 12-word recovery phrase. Anyone who has it can access your wallet. Write it down somewhere safe.'**
  String get walletsShown12WordsWarning;

  /// No description provided for @walletsShareCodeEarnDescription.
  ///
  /// In en, this message translates to:
  /// **'Share your code and earn up to {rate} of what Kute makes from friends you invite.'**
  String walletsShareCodeEarnDescription(String rate);

  /// No description provided for @walletsShareCodeEarnDescriptionNoRate.
  ///
  /// In en, this message translates to:
  /// **'Share your code and earn a share of what Kute makes from friends you invite.'**
  String get walletsShareCodeEarnDescriptionNoRate;

  /// No description provided for @walletsShareTextWithLink.
  ///
  /// In en, this message translates to:
  /// **'I\'m using Kute. Join with my link and get {discount} off Kute fees: {link}'**
  String walletsShareTextWithLink(String link, String discount);

  /// No description provided for @walletsShareTextWithLinkNoDiscount.
  ///
  /// In en, this message translates to:
  /// **'I\'m using Kute. Join with my link: {link}'**
  String walletsShareTextWithLinkNoDiscount(String link);

  /// No description provided for @walletsShareTextWithCodeNoDiscount.
  ///
  /// In en, this message translates to:
  /// **'I\'m using Kute. Join with my code {code}.'**
  String walletsShareTextWithCodeNoDiscount(String code);

  /// No description provided for @walletsShareTextWithCode.
  ///
  /// In en, this message translates to:
  /// **'I\'m using Kute. Join with my code {code} and get {discount} off Kute fees.'**
  String walletsShareTextWithCode(String code, String discount);

  /// No description provided for @walletsConfirmFriendInvite.
  ///
  /// In en, this message translates to:
  /// **'Confirm your friend\'s invite to get {discount} off Kute fees.'**
  String walletsConfirmFriendInvite(String discount);

  /// No description provided for @walletsConfirmFriendInviteNoDiscount.
  ///
  /// In en, this message translates to:
  /// **'Confirm your friend\'s invite.'**
  String get walletsConfirmFriendInviteNoDiscount;

  /// No description provided for @walletsEnterFriendCodeDescription.
  ///
  /// In en, this message translates to:
  /// **'If a friend invited you, enter their code to get {discount} off Kute fees.'**
  String walletsEnterFriendCodeDescription(String discount);

  /// No description provided for @walletsEnterFriendCodeDescriptionNoDiscount.
  ///
  /// In en, this message translates to:
  /// **'If a friend invited you, enter their code.'**
  String get walletsEnterFriendCodeDescriptionNoDiscount;

  /// No description provided for @accountInviteFriendsEarnShare.
  ///
  /// In en, this message translates to:
  /// **'Invite friends and earn a share of what Kute makes from them.'**
  String get accountInviteFriendsEarnShare;

  /// No description provided for @accountCouldntLoadEarnData.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your Earn data'**
  String get accountCouldntLoadEarnData;

  /// No description provided for @accountTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get accountTryAgain;

  /// No description provided for @accountCopyLink.
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get accountCopyLink;

  /// No description provided for @accountLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Link copied'**
  String get accountLinkCopied;

  /// No description provided for @accountCodeCopied.
  ///
  /// In en, this message translates to:
  /// **'Code copied'**
  String get accountCodeCopied;

  /// No description provided for @accountShareTextWithLink.
  ///
  /// In en, this message translates to:
  /// **'I\'m using Kute. Join with my link and get {discount} off Kute fees: {link}'**
  String accountShareTextWithLink(String link, String discount);

  /// No description provided for @accountShareTextWithCode.
  ///
  /// In en, this message translates to:
  /// **'I\'m using Kute. Join with my code {code} and get {discount} off Kute fees.'**
  String accountShareTextWithCode(String code, String discount);

  /// No description provided for @accountPendingPayout.
  ///
  /// In en, this message translates to:
  /// **'Pending payout'**
  String get accountPendingPayout;

  /// No description provided for @accountPaidToDate.
  ///
  /// In en, this message translates to:
  /// **'Paid to date'**
  String get accountPaidToDate;

  /// No description provided for @accountEarnings.
  ///
  /// In en, this message translates to:
  /// **'Earnings'**
  String get accountEarnings;

  /// No description provided for @accountNotEnoughDataYet.
  ///
  /// In en, this message translates to:
  /// **'Not enough data yet'**
  String get accountNotEnoughDataYet;

  /// No description provided for @accountDaysAbbrev.
  ///
  /// In en, this message translates to:
  /// **'{days}d'**
  String accountDaysAbbrev(int days);

  /// No description provided for @accountRuleEarningsStep.
  ///
  /// In en, this message translates to:
  /// **'{rate} at {count} friends'**
  String accountRuleEarningsStep(String rate, int count);

  /// No description provided for @accountRuleFriendDiscount.
  ///
  /// In en, this message translates to:
  /// **'Friends get {discount} off Kute fees while they\'re with you.'**
  String accountRuleFriendDiscount(String discount);

  /// Referral program screen: the hero headline, what the person earns. {rate} is the person's commission rate, formatted with its percent sign (e.g. '5%').
  ///
  /// In en, this message translates to:
  /// **'Earn {rate} of your friends\' fees'**
  String referralHeroTitle(String rate);

  /// Referral program screen: the line under the hero headline, what an invited friend gets. {discount} is the friend's discount on Kute fees, formatted with its percent sign (e.g. '20%').
  ///
  /// In en, this message translates to:
  /// **'They get {discount} off Kute fees'**
  String referralHeroLine(String discount);

  /// Referral program screen: the Sal bar's primary button, opening the share sheet with the invite link.
  ///
  /// In en, this message translates to:
  /// **'Share invite'**
  String get referralShareInvite;

  /// Referral program screen: the label over the number of friends who joined with the person's code.
  ///
  /// In en, this message translates to:
  /// **'Friends joined'**
  String get referralFriendsJoined;

  /// Referral program screen: the label over the person's current commission rate.
  ///
  /// In en, this message translates to:
  /// **'Your rate'**
  String get referralYourRate;

  /// Referral program screen: shown in the progress card once nothing on the ladder pays more than the person's rate.
  ///
  /// In en, this message translates to:
  /// **'You\'re on the top rate'**
  String get referralTopRate;

  /// Referral program screen: the caption under each rate on the ladder, the friends that rate needs (e.g. '50 friends').
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 friend} other{{count} friends}}'**
  String referralTierFriends(int count);

  /// Referral program screen, How it works: step 1's title.
  ///
  /// In en, this message translates to:
  /// **'Share your link'**
  String get referralStepShare;

  /// Referral program screen, How it works: the line under step 1.
  ///
  /// In en, this message translates to:
  /// **'Send your link or code to friends.'**
  String get referralStepShareLine;

  /// Referral program screen, How it works: step 2's title (the friend's discount sentence goes under it).
  ///
  /// In en, this message translates to:
  /// **'They join and trade'**
  String get referralStepJoin;

  /// Referral program screen, How it works: step 3's title. {rate} is the program's base commission rate with its percent sign (e.g. '5%'); the higher rates follow under it.
  ///
  /// In en, this message translates to:
  /// **'You earn {rate} of their fees'**
  String referralStepEarn(String rate);

  /// No description provided for @accountPayments.
  ///
  /// In en, this message translates to:
  /// **'Payments'**
  String get accountPayments;

  /// No description provided for @accountYourFriends.
  ///
  /// In en, this message translates to:
  /// **'Your friends'**
  String get accountYourFriends;

  /// No description provided for @accountUserNumber.
  ///
  /// In en, this message translates to:
  /// **'User #{number}'**
  String accountUserNumber(int number);

  /// No description provided for @accountGotAFriendsCode.
  ///
  /// In en, this message translates to:
  /// **'Got a friend\'s code?'**
  String get accountGotAFriendsCode;

  /// No description provided for @accountEnterFriendCode.
  ///
  /// In en, this message translates to:
  /// **'Enter it to give your friend credit and get {discount} off Kute fees.'**
  String accountEnterFriendCode(String discount);

  /// No description provided for @accountEnterFriendCodeNoDiscount.
  ///
  /// In en, this message translates to:
  /// **'Enter it to give your friend credit.'**
  String get accountEnterFriendCodeNoDiscount;

  /// No description provided for @accountCodeHint.
  ///
  /// In en, this message translates to:
  /// **'CODE'**
  String get accountCodeHint;

  /// No description provided for @accountApplyCode.
  ///
  /// In en, this message translates to:
  /// **'Apply code'**
  String get accountApplyCode;

  /// No description provided for @accountCodeApplied.
  ///
  /// In en, this message translates to:
  /// **'Code applied. You now get {discount} off Kute fees.'**
  String accountCodeApplied(String discount);

  /// No description provided for @accountCodeAppliedNoDiscount.
  ///
  /// In en, this message translates to:
  /// **'Code applied.'**
  String get accountCodeAppliedNoDiscount;

  /// No description provided for @accountCodeDoesntExist.
  ///
  /// In en, this message translates to:
  /// **'That code doesn\'t exist.'**
  String get accountCodeDoesntExist;

  /// No description provided for @accountFriendCodeAlreadySet.
  ///
  /// In en, this message translates to:
  /// **'You already have a friend code set.'**
  String get accountFriendCodeAlreadySet;

  /// No description provided for @accountCodeEntryClosed.
  ///
  /// In en, this message translates to:
  /// **'Code entry is closed after 7 days.'**
  String get accountCodeEntryClosed;

  /// No description provided for @accountCantUseOwnCode.
  ///
  /// In en, this message translates to:
  /// **'You can\'t use your own code.'**
  String get accountCantUseOwnCode;

  /// No description provided for @accountSomethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Try again.'**
  String get accountSomethingWentWrong;

  /// No description provided for @accountFollowSystemTheme.
  ///
  /// In en, this message translates to:
  /// **'Follow system theme'**
  String get accountFollowSystemTheme;

  /// No description provided for @accountThemeMatchesDevice.
  ///
  /// In en, this message translates to:
  /// **'Theme matches your device'**
  String get accountThemeMatchesDevice;

  /// No description provided for @accountPreparingExport.
  ///
  /// In en, this message translates to:
  /// **'Preparing export...'**
  String get accountPreparingExport;

  /// No description provided for @accountLoadingWallet.
  ///
  /// In en, this message translates to:
  /// **'Loading {walletName}...'**
  String accountLoadingWallet(String walletName);

  /// No description provided for @accountWalletNumber.
  ///
  /// In en, this message translates to:
  /// **'Wallet {number}'**
  String accountWalletNumber(int number);

  /// No description provided for @accountSats.
  ///
  /// In en, this message translates to:
  /// **'Sats'**
  String get accountSats;

  /// No description provided for @accountCouldntReachNode.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reach {input}. Check the host and port, or pick a preset server.'**
  String accountCouldntReachNode(String input);

  /// No description provided for @accountWallet.
  ///
  /// In en, this message translates to:
  /// **'Wallet'**
  String get accountWallet;

  /// No description provided for @accountHardwareWallets.
  ///
  /// In en, this message translates to:
  /// **'Hardware wallets'**
  String get accountHardwareWallets;

  /// No description provided for @accountWatchOnly.
  ///
  /// In en, this message translates to:
  /// **'Watch-only'**
  String get accountWatchOnly;

  /// No description provided for @accountOpenPositions.
  ///
  /// In en, this message translates to:
  /// **'Open positions'**
  String get accountOpenPositions;

  /// No description provided for @accountSpendableBalance.
  ///
  /// In en, this message translates to:
  /// **'Spendable balance'**
  String get accountSpendableBalance;

  /// No description provided for @betCouldNotLoadTopic.
  ///
  /// In en, this message translates to:
  /// **'Could not load this topic. Pull to retry.'**
  String get betCouldNotLoadTopic;

  /// No description provided for @betNoOpenMarketsInTopic.
  ///
  /// In en, this message translates to:
  /// **'No open markets in this topic right now.'**
  String get betNoOpenMarketsInTopic;

  /// No description provided for @betMinimumBetIs.
  ///
  /// In en, this message translates to:
  /// **'Minimum is {amount}.'**
  String betMinimumBetIs(String amount);

  /// No description provided for @betOrderTypeSpot.
  ///
  /// In en, this message translates to:
  /// **'Spot'**
  String get betOrderTypeSpot;

  /// No description provided for @betOrderTypeLimit.
  ///
  /// In en, this message translates to:
  /// **'Limit'**
  String get betOrderTypeLimit;

  /// No description provided for @betLimitPrice.
  ///
  /// In en, this message translates to:
  /// **'Limit price'**
  String get betLimitPrice;

  /// No description provided for @betMarketPrice.
  ///
  /// In en, this message translates to:
  /// **'Market {price}'**
  String betMarketPrice(String price);

  /// No description provided for @betLimitRestsOnBook.
  ///
  /// In en, this message translates to:
  /// **'May fill immediately at your price or better. Any unfilled shares stay in Open orders until filled or cancelled.'**
  String get betLimitRestsOnBook;

  /// No description provided for @betPlaceLimitCta.
  ///
  /// In en, this message translates to:
  /// **'Place {amount} limit at {price}'**
  String betPlaceLimitCta(String price, String amount);

  /// No description provided for @betPredictSide.
  ///
  /// In en, this message translates to:
  /// **'Place {amount} on {side}'**
  String betPredictSide(String side, String amount);

  /// No description provided for @betPredictAmount.
  ///
  /// In en, this message translates to:
  /// **'Place {amount}'**
  String betPredictAmount(String amount);

  /// No description provided for @betPredictionPlaced.
  ///
  /// In en, this message translates to:
  /// **'Prediction placed'**
  String get betPredictionPlaced;

  /// No description provided for @betCouldNotPlacePrediction.
  ///
  /// In en, this message translates to:
  /// **'Could not place prediction'**
  String get betCouldNotPlacePrediction;

  /// No description provided for @betFundsSafeRetryOrClose.
  ///
  /// In en, this message translates to:
  /// **'Your funds are safe. Retry the flow or close. Nothing is stuck.'**
  String get betFundsSafeRetryOrClose;

  /// No description provided for @betPlacingOrder.
  ///
  /// In en, this message translates to:
  /// **'Placing order'**
  String get betPlacingOrder;

  /// No description provided for @betSendingBitcoin.
  ///
  /// In en, this message translates to:
  /// **'Sending bitcoin'**
  String get betSendingBitcoin;

  /// No description provided for @betContactingPolymarket.
  ///
  /// In en, this message translates to:
  /// **'Contacting Polymarket'**
  String get betContactingPolymarket;

  /// No description provided for @betSwitchToSpendingWallet.
  ///
  /// In en, this message translates to:
  /// **'Switch to your spending wallet'**
  String get betSwitchToSpendingWallet;

  /// No description provided for @betAddSpendingWallet.
  ///
  /// In en, this message translates to:
  /// **'Add a spending wallet'**
  String get betAddSpendingWallet;

  /// No description provided for @betSigningOnlyCantPlaceOrders.
  ///
  /// In en, this message translates to:
  /// **'Predictions are placed from your spending wallet. Your current account is signing-only and can\'t place orders.'**
  String get betSigningOnlyCantPlaceOrders;

  /// No description provided for @betNeedSpendingWallet.
  ///
  /// In en, this message translates to:
  /// **'You need a spending wallet to place predictions. Hardware, watch-only and tracked accounts can\'t sign orders.'**
  String get betNeedSpendingWallet;

  /// No description provided for @betSwitchWallet.
  ///
  /// In en, this message translates to:
  /// **'Switch wallet'**
  String get betSwitchWallet;

  /// No description provided for @betCreateSpendingWallet.
  ///
  /// In en, this message translates to:
  /// **'Create spending wallet'**
  String get betCreateSpendingWallet;

  /// No description provided for @betYesPrice.
  ///
  /// In en, this message translates to:
  /// **'Yes {price}'**
  String betYesPrice(String price);

  /// No description provided for @betNoPrice.
  ///
  /// In en, this message translates to:
  /// **'No {price}'**
  String betNoPrice(String price);

  /// No description provided for @betPlacingOrderEllipsis.
  ///
  /// In en, this message translates to:
  /// **'Placing order...'**
  String get betPlacingOrderEllipsis;

  /// No description provided for @betCurrentValue.
  ///
  /// In en, this message translates to:
  /// **'Current value'**
  String get betCurrentValue;

  /// No description provided for @betPercentChance.
  ///
  /// In en, this message translates to:
  /// **'{percent}% chance'**
  String betPercentChance(String percent);

  /// No description provided for @betShares.
  ///
  /// In en, this message translates to:
  /// **'Shares'**
  String get betShares;

  /// No description provided for @betInvested.
  ///
  /// In en, this message translates to:
  /// **'Invested'**
  String get betInvested;

  /// No description provided for @betEndsDate.
  ///
  /// In en, this message translates to:
  /// **'Ends {date}'**
  String betEndsDate(String date);

  /// No description provided for @betNoHistoryYet.
  ///
  /// In en, this message translates to:
  /// **'No history yet'**
  String get betNoHistoryYet;

  /// No description provided for @betClosingConditions.
  ///
  /// In en, this message translates to:
  /// **'Closing Conditions'**
  String get betClosingConditions;

  /// No description provided for @betMarketCategory.
  ///
  /// In en, this message translates to:
  /// **'Market'**
  String get betMarketCategory;

  /// No description provided for @betLiveUpper.
  ///
  /// In en, this message translates to:
  /// **'LIVE'**
  String get betLiveUpper;

  /// No description provided for @betVersus.
  ///
  /// In en, this message translates to:
  /// **'vs'**
  String get betVersus;

  /// No description provided for @betEndsIn.
  ///
  /// In en, this message translates to:
  /// **'Ends in'**
  String get betEndsIn;

  /// No description provided for @betYesChance.
  ///
  /// In en, this message translates to:
  /// **'Yes chance'**
  String get betYesChance;

  /// No description provided for @betAwaitingLiquidity.
  ///
  /// In en, this message translates to:
  /// **'Not open yet'**
  String get betAwaitingLiquidity;

  /// No description provided for @betNoPricesYet.
  ///
  /// In en, this message translates to:
  /// **'No prices yet'**
  String get betNoPricesYet;

  /// No description provided for @betTapMarketToPredict.
  ///
  /// In en, this message translates to:
  /// **'Tap a market to predict'**
  String get betTapMarketToPredict;

  /// No description provided for @betMarketsSuffix.
  ///
  /// In en, this message translates to:
  /// **'markets'**
  String get betMarketsSuffix;

  /// No description provided for @betNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get betNo;

  /// No description provided for @betDraw.
  ///
  /// In en, this message translates to:
  /// **'Draw'**
  String get betDraw;

  /// No description provided for @bet24hVolume.
  ///
  /// In en, this message translates to:
  /// **'24h Volume'**
  String get bet24hVolume;

  /// No description provided for @betTotalVolume.
  ///
  /// In en, this message translates to:
  /// **'Total volume'**
  String get betTotalVolume;

  /// No description provided for @betLiquidity.
  ///
  /// In en, this message translates to:
  /// **'Liquidity'**
  String get betLiquidity;

  /// No description provided for @betMarketInfo.
  ///
  /// In en, this message translates to:
  /// **'Market info'**
  String get betMarketInfo;

  /// No description provided for @betLivestream.
  ///
  /// In en, this message translates to:
  /// **'Livestream'**
  String get betLivestream;

  /// No description provided for @betAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get betAbout;

  /// No description provided for @betResolution.
  ///
  /// In en, this message translates to:
  /// **'Resolution'**
  String get betResolution;

  /// No description provided for @betMarketCreated.
  ///
  /// In en, this message translates to:
  /// **'Market created'**
  String get betMarketCreated;

  /// No description provided for @betTradingIsOpen.
  ///
  /// In en, this message translates to:
  /// **'Trading is open'**
  String get betTradingIsOpen;

  /// No description provided for @betTradingActive.
  ///
  /// In en, this message translates to:
  /// **'Trading active'**
  String get betTradingActive;

  /// No description provided for @betBuyAndSellShares.
  ///
  /// In en, this message translates to:
  /// **'Buy and sell shares'**
  String get betBuyAndSellShares;

  /// No description provided for @betMarketCloses.
  ///
  /// In en, this message translates to:
  /// **'Market closes'**
  String get betMarketCloses;

  /// No description provided for @betDateTbd.
  ///
  /// In en, this message translates to:
  /// **'Date TBD'**
  String get betDateTbd;

  /// No description provided for @betWinnersPaid.
  ///
  /// In en, this message translates to:
  /// **'Winners paid \$1.00 per share'**
  String get betWinnersPaid;

  /// No description provided for @betGroupMoneyline.
  ///
  /// In en, this message translates to:
  /// **'Winner'**
  String get betGroupMoneyline;

  /// No description provided for @betGroupSpread.
  ///
  /// In en, this message translates to:
  /// **'Handicap'**
  String get betGroupSpread;

  /// No description provided for @betGroupTotals.
  ///
  /// In en, this message translates to:
  /// **'Over-Under'**
  String get betGroupTotals;

  /// No description provided for @betGroupProps.
  ///
  /// In en, this message translates to:
  /// **'Other predictions'**
  String get betGroupProps;

  /// No description provided for @betGroupOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get betGroupOther;

  /// No description provided for @betLimitSellPlaced.
  ///
  /// In en, this message translates to:
  /// **'Limit sell submitted at {price}. Track any unfilled shares in Open orders.'**
  String betLimitSellPlaced(String price);

  /// No description provided for @betPositionSold.
  ///
  /// In en, this message translates to:
  /// **'Position sold'**
  String get betPositionSold;

  /// No description provided for @betCouldNotSell.
  ///
  /// In en, this message translates to:
  /// **'Could not sell'**
  String get betCouldNotSell;

  /// No description provided for @betSharesSafeRetryOrClose.
  ///
  /// In en, this message translates to:
  /// **'Your shares are safe. Retry, or close. Nothing is stuck.'**
  String get betSharesSafeRetryOrClose;

  /// No description provided for @betSellAt.
  ///
  /// In en, this message translates to:
  /// **'Sell at'**
  String get betSellAt;

  /// No description provided for @betSharesCount.
  ///
  /// In en, this message translates to:
  /// **'{count} shares'**
  String betSharesCount(String count);

  /// No description provided for @betAvgNowPrice.
  ///
  /// In en, this message translates to:
  /// **'Avg {avg}  ·  Now {now}'**
  String betAvgNowPrice(String avg, String now);

  /// No description provided for @betSellingEllipsis.
  ///
  /// In en, this message translates to:
  /// **'Selling...'**
  String get betSellingEllipsis;

  /// No description provided for @betPlaceLimitAtPrice.
  ///
  /// In en, this message translates to:
  /// **'Sell at {price} · limit'**
  String betPlaceLimitAtPrice(String price);

  /// No description provided for @betPlaceLimit.
  ///
  /// In en, this message translates to:
  /// **'Set a limit price'**
  String get betPlaceLimit;

  /// No description provided for @sellNow.
  ///
  /// In en, this message translates to:
  /// **'Sell now'**
  String get sellNow;

  /// No description provided for @betPositionCleared.
  ///
  /// In en, this message translates to:
  /// **'Position cleared'**
  String get betPositionCleared;

  /// No description provided for @predictDustSellError.
  ///
  /// In en, this message translates to:
  /// **'No one is buying this outcome anymore. It\'s trading at effectively \$0, so these shares can\'t be sold. Once the market resolves you can clear the position.'**
  String get predictDustSellError;

  /// No description provided for @betAlreadyClaimedRefreshing.
  ///
  /// In en, this message translates to:
  /// **'Already claimed. Refreshing…'**
  String get betAlreadyClaimedRefreshing;

  /// Shown when a claim is tapped on a prediction whose shares are no longer in the account (sold, or claimed already), so nothing was sent.
  ///
  /// In en, this message translates to:
  /// **'Already sold or claimed. Nothing is left to claim on this prediction.'**
  String get betClaimNothingHeld;

  /// Shown when a claim is tapped before the market's result is reported on chain, so nothing was sent.
  ///
  /// In en, this message translates to:
  /// **'Polymarket is still recording this result. Your {amount} will be ready to claim in a few minutes.'**
  String betClaimResultRecording(String amount);

  /// No description provided for @betNoPayout.
  ///
  /// In en, this message translates to:
  /// **'No payout'**
  String get betNoPayout;

  /// No description provided for @betClaimAmount.
  ///
  /// In en, this message translates to:
  /// **'Claim {amount}'**
  String betClaimAmount(String amount);

  /// No description provided for @betClearPosition.
  ///
  /// In en, this message translates to:
  /// **'Clear position'**
  String get betClearPosition;

  /// No description provided for @betOpenOrders.
  ///
  /// In en, this message translates to:
  /// **'Open orders'**
  String get betOpenOrders;

  /// No description provided for @betLoadingEllipsis.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get betLoadingEllipsis;

  /// No description provided for @betNoRestingOrders.
  ///
  /// In en, this message translates to:
  /// **'No resting orders.\nLimit orders you place show up here.'**
  String get betNoRestingOrders;

  /// No description provided for @betCouldNotCancel.
  ///
  /// In en, this message translates to:
  /// **'Could not cancel. Try again.'**
  String get betCouldNotCancel;

  /// No description provided for @betBuyUpper.
  ///
  /// In en, this message translates to:
  /// **'BUY'**
  String get betBuyUpper;

  /// No description provided for @betSellUpper.
  ///
  /// In en, this message translates to:
  /// **'SELL'**
  String get betSellUpper;

  /// No description provided for @betOrder.
  ///
  /// In en, this message translates to:
  /// **'Order'**
  String get betOrder;

  /// No description provided for @betLimitPending.
  ///
  /// In en, this message translates to:
  /// **'Limit · pending'**
  String get betLimitPending;

  /// No description provided for @betExecutesAt.
  ///
  /// In en, this message translates to:
  /// **'Executes at {price}'**
  String betExecutesAt(String price);

  /// No description provided for @betBuysWhenPriceDrops.
  ///
  /// In en, this message translates to:
  /// **'Buys when the price drops to {price}'**
  String betBuysWhenPriceDrops(String price);

  /// No description provided for @betBuysWhenPriceReaches.
  ///
  /// In en, this message translates to:
  /// **'Buys when the price reaches {price}'**
  String betBuysWhenPriceReaches(String price);

  /// No description provided for @betSellsWhenPriceRises.
  ///
  /// In en, this message translates to:
  /// **'Sells when the price rises to {price}'**
  String betSellsWhenPriceRises(String price);

  /// No description provided for @betSellsWhenPriceReaches.
  ///
  /// In en, this message translates to:
  /// **'Sells when the price reaches {price}'**
  String betSellsWhenPriceReaches(String price);

  /// No description provided for @betBuySharesCost.
  ///
  /// In en, this message translates to:
  /// **'Buy {count} shares · {cost}'**
  String betBuySharesCost(String count, String cost);

  /// No description provided for @betSellSharesCost.
  ///
  /// In en, this message translates to:
  /// **'Sell {count} shares · {cost}'**
  String betSellSharesCost(String count, String cost);

  /// No description provided for @betPercentFilled.
  ///
  /// In en, this message translates to:
  /// **'{percent}% filled, partially matched'**
  String betPercentFilled(String percent);

  /// No description provided for @betRestingBuyNote.
  ///
  /// In en, this message translates to:
  /// **'Resting on the book. It won\'t show in your positions until it fills.'**
  String get betRestingBuyNote;

  /// No description provided for @betRestingSellNote.
  ///
  /// In en, this message translates to:
  /// **'Resting on the book. Your shares stay held until it fills.'**
  String get betRestingSellNote;

  /// No description provided for @betRoutingToBitcoinWallet.
  ///
  /// In en, this message translates to:
  /// **'Routing to your Bitcoin wallet…'**
  String get betRoutingToBitcoinWallet;

  /// No description provided for @betEndsCountdown.
  ///
  /// In en, this message translates to:
  /// **'ENDS {time}'**
  String betEndsCountdown(String time);

  /// No description provided for @depositToPickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Deposit to'**
  String get depositToPickerTitle;

  /// No description provided for @depositPickHowYouWantToPay.
  ///
  /// In en, this message translates to:
  /// **'Pick how you want to pay.'**
  String get depositPickHowYouWantToPay;

  /// No description provided for @homeNavConversionStarted.
  ///
  /// In en, this message translates to:
  /// **'Conversion started'**
  String get homeNavConversionStarted;

  /// No description provided for @sendBitcoinLightningOrSparkAddressHint.
  ///
  /// In en, this message translates to:
  /// **'Bitcoin, Lightning or Spark address'**
  String get sendBitcoinLightningOrSparkAddressHint;

  /// Bitcoin Send, under a picked coin and network (USDC · Base): the coin is paid for from the user's own Bitcoin. Never the word swap.
  ///
  /// In en, this message translates to:
  /// **'From your Bitcoin'**
  String get sendAutoSwapFromBitcoin;

  /// No description provided for @sendAddressNotIdentified.
  ///
  /// In en, this message translates to:
  /// **'Address not identified'**
  String get sendAddressNotIdentified;

  /// No description provided for @sendChooseANetworkFromTheSheetToContinue.
  ///
  /// In en, this message translates to:
  /// **'Choose a network from the sheet to continue'**
  String get sendChooseANetworkFromTheSheetToContinue;

  /// No description provided for @sendOtherCrypto.
  ///
  /// In en, this message translates to:
  /// **'Other crypto'**
  String get sendOtherCrypto;

  /// No description provided for @sendFeeTimeTotal.
  ///
  /// In en, this message translates to:
  /// **'{time}  ·  ₿{total}'**
  String sendFeeTimeTotal(String time, String total);

  /// No description provided for @sendWhereShouldTheMoneyLand.
  ///
  /// In en, this message translates to:
  /// **'Where should the money land?'**
  String get sendWhereShouldTheMoneyLand;

  /// No description provided for @sendWalletChangedMidPrepare.
  ///
  /// In en, this message translates to:
  /// **'Wallet changed mid-prepare. Tap Try again to rebuild against the current wallet.'**
  String get sendWalletChangedMidPrepare;

  /// No description provided for @sendAmountBelowNetworkMinimumOnChain.
  ///
  /// In en, this message translates to:
  /// **'This amount is below the network\'s minimum for an on-chain transaction. Try a larger amount or pick a lower fee.'**
  String get sendAmountBelowNetworkMinimumOnChain;

  /// No description provided for @sendNotEnoughBalanceCoverFee.
  ///
  /// In en, this message translates to:
  /// **'Not enough balance to cover the amount plus the network fee. Lower the amount, or tap 100% to send everything.'**
  String get sendNotEnoughBalanceCoverFee;

  /// No description provided for @sendFeeChangedTryAgain.
  ///
  /// In en, this message translates to:
  /// **'The network fee changed since you reviewed. Nothing left your wallet. Try again to see the new amount.'**
  String get sendFeeChangedTryAgain;

  /// No description provided for @sendTheDestinationAddressIsInvalid.
  ///
  /// In en, this message translates to:
  /// **'The destination address is invalid.'**
  String get sendTheDestinationAddressIsInvalid;

  /// No description provided for @sendWalletCantSignLightningDestinationPicker.
  ///
  /// In en, this message translates to:
  /// **'This wallet sends on-chain Bitcoin. Switch to your spending wallet to pay Lightning.'**
  String get sendWalletCantSignLightningDestinationPicker;

  /// No description provided for @sendFromPickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Send from'**
  String get sendFromPickerTitle;

  /// No description provided for @sendHowMuchBitcoin.
  ///
  /// In en, this message translates to:
  /// **'How much Bitcoin?'**
  String get sendHowMuchBitcoin;

  /// No description provided for @sendHowMuch.
  ///
  /// In en, this message translates to:
  /// **'How much?'**
  String get sendHowMuch;

  /// No description provided for @sendWhereShouldItLand.
  ///
  /// In en, this message translates to:
  /// **'Where should it land?'**
  String get sendWhereShouldItLand;

  /// No description provided for @sendReview.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get sendReview;

  /// No description provided for @sendConfirmTheDetails.
  ///
  /// In en, this message translates to:
  /// **'Confirm the details.'**
  String get sendConfirmTheDetails;

  /// No description provided for @sendSign.
  ///
  /// In en, this message translates to:
  /// **'Sign'**
  String get sendSign;

  /// No description provided for @sendSignTheTransactionOnYourDevice.
  ///
  /// In en, this message translates to:
  /// **'Sign the transaction on your device.'**
  String get sendSignTheTransactionOnYourDevice;

  /// No description provided for @sendCalculatingEllipsis.
  ///
  /// In en, this message translates to:
  /// **'Calculating…'**
  String get sendCalculatingEllipsis;

  /// No description provided for @sendLiveQuoteProvider.
  ///
  /// In en, this message translates to:
  /// **'Live quote · {provider}'**
  String sendLiveQuoteProvider(String provider);

  /// No description provided for @sendLiveQuoteProviderWithFee.
  ///
  /// In en, this message translates to:
  /// **'Live quote · {provider} · {fee} fee'**
  String sendLiveQuoteProviderWithFee(String provider, String fee);

  /// No description provided for @sendAvailableBalanceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Available · {balance}'**
  String sendAvailableBalanceSubtitle(String balance);

  /// No description provided for @sendEstimatedTime.
  ///
  /// In en, this message translates to:
  /// **'Estimated time'**
  String get sendEstimatedTime;

  /// No description provided for @sendNetworkSpeed.
  ///
  /// In en, this message translates to:
  /// **'Network speed'**
  String get sendNetworkSpeed;

  /// No description provided for @sendNeedHaveBalance.
  ///
  /// In en, this message translates to:
  /// **'Need ₿{needed} · have ₿{available}'**
  String sendNeedHaveBalance(String needed, String available);

  /// No description provided for @sendAmountTooSmallForOnChainSend.
  ///
  /// In en, this message translates to:
  /// **'Amount too small for an on-chain send. Increase the amount.'**
  String get sendAmountTooSmallForOnChainSend;

  /// No description provided for @sendAmountBelowNetworkMinimum.
  ///
  /// In en, this message translates to:
  /// **'Amount is below the network minimum. Increase the amount.'**
  String get sendAmountBelowNetworkMinimum;

  /// No description provided for @sendDestinationAddressIsInvalid.
  ///
  /// In en, this message translates to:
  /// **'Destination address is invalid.'**
  String get sendDestinationAddressIsInvalid;

  /// No description provided for @sendFeeSatsWithFiat.
  ///
  /// In en, this message translates to:
  /// **'{sats} sats · {fiat}'**
  String sendFeeSatsWithFiat(String sats, String fiat);

  /// No description provided for @sendRoutingFee.
  ///
  /// In en, this message translates to:
  /// **'Routing fee'**
  String get sendRoutingFee;

  /// No description provided for @sendPaymentRequestOnlySupportsLightning.
  ///
  /// In en, this message translates to:
  /// **'This payment request only supports Lightning. Switch to a Lightning-capable wallet to pay.'**
  String get sendPaymentRequestOnlySupportsLightning;

  /// No description provided for @sendPasteBitcoinAddress.
  ///
  /// In en, this message translates to:
  /// **'Paste Bitcoin address'**
  String get sendPasteBitcoinAddress;

  /// No description provided for @sendPasteAddressOrLightning.
  ///
  /// In en, this message translates to:
  /// **'Paste address or @lightning'**
  String get sendPasteAddressOrLightning;

  /// No description provided for @sendWalletCantSignLightningOtherNetwork.
  ///
  /// In en, this message translates to:
  /// **'This wallet sends on-chain Bitcoin. Switch to your spending wallet to pay Lightning.'**
  String get sendWalletCantSignLightningOtherNetwork;

  /// No description provided for @sendSendingEllipsis.
  ///
  /// In en, this message translates to:
  /// **'Sending…'**
  String get sendSendingEllipsis;

  /// No description provided for @sendFundsLeaveYourWalletImmediately.
  ///
  /// In en, this message translates to:
  /// **'Funds leave your wallet immediately'**
  String get sendFundsLeaveYourWalletImmediately;

  /// No description provided for @sendBuildingUnsignedTransaction.
  ///
  /// In en, this message translates to:
  /// **'Building unsigned transaction…'**
  String get sendBuildingUnsignedTransaction;

  /// No description provided for @sendCouldntPrepareTheTransaction.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t prepare the transaction'**
  String get sendCouldntPrepareTheTransaction;

  /// No description provided for @sendUnknownError.
  ///
  /// In en, this message translates to:
  /// **'Unknown error'**
  String get sendUnknownError;

  /// No description provided for @sendSendFailed.
  ///
  /// In en, this message translates to:
  /// **'Send failed'**
  String get sendSendFailed;

  /// No description provided for @sendReadyToSend.
  ///
  /// In en, this message translates to:
  /// **'Ready to send'**
  String get sendReadyToSend;

  /// No description provided for @sendSteps.
  ///
  /// In en, this message translates to:
  /// **'Steps'**
  String get sendSteps;

  /// No description provided for @sendProgress.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get sendProgress;

  /// No description provided for @sendDontCloseTheAppWhileThisFinishes.
  ///
  /// In en, this message translates to:
  /// **'Don\'t close the app while this finishes.'**
  String get sendDontCloseTheAppWhileThisFinishes;

  /// No description provided for @activityTracked.
  ///
  /// In en, this message translates to:
  /// **'Tracked'**
  String get activityTracked;

  /// No description provided for @activitySignerDevices.
  ///
  /// In en, this message translates to:
  /// **'Signer devices'**
  String get activitySignerDevices;

  /// No description provided for @activityNoAccountsMatchAction.
  ///
  /// In en, this message translates to:
  /// **'No accounts match this action.'**
  String get activityNoAccountsMatchAction;

  /// No description provided for @activityUtxos.
  ///
  /// In en, this message translates to:
  /// **'Coins'**
  String get activityUtxos;

  /// No description provided for @activityBitcoinWaiting.
  ///
  /// In en, this message translates to:
  /// **'Bitcoin waiting'**
  String get activityBitcoinWaiting;

  /// No description provided for @activityTapToAddToWallet.
  ///
  /// In en, this message translates to:
  /// **'Tap to add to wallet'**
  String get activityTapToAddToWallet;

  /// No description provided for @activityDepositWaiting.
  ///
  /// In en, this message translates to:
  /// **'Deposit waiting'**
  String get activityDepositWaiting;

  /// No description provided for @activityTapToAddToBalance.
  ///
  /// In en, this message translates to:
  /// **'Tap to add it to your balance'**
  String get activityTapToAddToBalance;

  /// No description provided for @activityAddingToBalance.
  ///
  /// In en, this message translates to:
  /// **'Adding to your balance…'**
  String get activityAddingToBalance;

  /// No description provided for @depositStatusConfirming.
  ///
  /// In en, this message translates to:
  /// **'Confirming · {current} of 3'**
  String depositStatusConfirming(String current);

  /// No description provided for @depositStatusWaitingFee.
  ///
  /// In en, this message translates to:
  /// **'Waiting for a lower fee'**
  String get depositStatusWaitingFee;

  /// No description provided for @depositStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t add it yet'**
  String get depositStatusFailed;

  /// No description provided for @depositAutoAfterConfirmations.
  ///
  /// In en, this message translates to:
  /// **'Added automatically, often within minutes and at the latest after 3 confirmations. From the first confirmation you may be able to claim it sooner, for a fee.'**
  String get depositAutoAfterConfirmations;

  /// No description provided for @activityClaimNowAvailable.
  ///
  /// In en, this message translates to:
  /// **'Claim now available'**
  String get activityClaimNowAvailable;

  /// No description provided for @depositReasonFeeHigh.
  ///
  /// In en, this message translates to:
  /// **'The fee to add this right now is unusually high. It\'s added automatically when it drops, or you can claim it now.'**
  String get depositReasonFeeHigh;

  /// No description provided for @depositReasonFailed.
  ///
  /// In en, this message translates to:
  /// **'It couldn\'t be added yet. Try again.'**
  String get depositReasonFailed;

  /// No description provided for @depositClaimNowFee.
  ///
  /// In en, this message translates to:
  /// **'Claim now · {fee} fee'**
  String depositClaimNowFee(String fee);

  /// No description provided for @depositFeeToClaimNow.
  ///
  /// In en, this message translates to:
  /// **'Fee to claim now'**
  String get depositFeeToClaimNow;

  /// No description provided for @depositWaitForLowerFee.
  ///
  /// In en, this message translates to:
  /// **'Wait for a lower fee'**
  String get depositWaitForLowerFee;

  /// No description provided for @depositHomeWaiting.
  ///
  /// In en, this message translates to:
  /// **'{amount} is waiting to be added to your balance'**
  String depositHomeWaiting(String amount);

  /// No description provided for @stepUpReasonClaimDeposit.
  ///
  /// In en, this message translates to:
  /// **'Confirm a fee of up to {fee}'**
  String stepUpReasonClaimDeposit(String fee);

  /// No description provided for @depositClaimFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t add your bitcoin'**
  String get depositClaimFailedTitle;

  /// No description provided for @activityAddToWallet.
  ///
  /// In en, this message translates to:
  /// **'Add to wallet'**
  String get activityAddToWallet;

  /// No description provided for @activityArriving.
  ///
  /// In en, this message translates to:
  /// **'Arriving'**
  String get activityArriving;

  /// No description provided for @activityConfirmationsOfThree.
  ///
  /// In en, this message translates to:
  /// **'{current} of 3 confirmations'**
  String activityConfirmationsOfThree(String current);

  /// No description provided for @activityReadyAfterConfirmations.
  ///
  /// In en, this message translates to:
  /// **'{current} of 3 confirmations. Your bitcoin is ready to use by the third, often sooner.'**
  String activityReadyAfterConfirmations(String current);

  /// No description provided for @activityFeeLimit.
  ///
  /// In en, this message translates to:
  /// **'Fee limit'**
  String get activityFeeLimit;

  /// No description provided for @activityUpToAmount.
  ///
  /// In en, this message translates to:
  /// **'Up to {amount}'**
  String activityUpToAmount(String amount);

  /// No description provided for @activityFeeQuotedWhenAdded.
  ///
  /// In en, this message translates to:
  /// **'Quoted when you add it'**
  String get activityFeeQuotedWhenAdded;

  /// No description provided for @activityBitcoinAdded.
  ///
  /// In en, this message translates to:
  /// **'Bitcoin added to your wallet'**
  String get activityBitcoinAdded;

  /// No description provided for @activityBitcoinAddedPending.
  ///
  /// In en, this message translates to:
  /// **'It can take a few minutes to show in your balance.'**
  String get activityBitcoinAddedPending;

  /// No description provided for @depositAddFeeAboveLimit.
  ///
  /// In en, this message translates to:
  /// **'Adding this bitcoin needs a network fee of {amount}, above your limit. Raise the limit under Advanced and try again.'**
  String depositAddFeeAboveLimit(String amount);

  /// No description provided for @receiveMoreOptions.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get receiveMoreOptions;

  /// No description provided for @investingTrailingStop.
  ///
  /// In en, this message translates to:
  /// **'Trailing stop'**
  String get investingTrailingStop;

  /// No description provided for @receiveCreateRequest.
  ///
  /// In en, this message translates to:
  /// **'Create request'**
  String get receiveCreateRequest;

  /// No description provided for @receiveSendUsdcOnPolygonAutoConvert.
  ///
  /// In en, this message translates to:
  /// **'Send USDC on Polygon. It converts to bitcoin once it lands.'**
  String get receiveSendUsdcOnPolygonAutoConvert;

  /// No description provided for @receiveSendUsdcOnPolygon.
  ///
  /// In en, this message translates to:
  /// **'Send USDC on Polygon.'**
  String get receiveSendUsdcOnPolygon;

  /// No description provided for @receiveBridgedUsdcAccepted.
  ///
  /// In en, this message translates to:
  /// **'Bridged USDC (USDC.e) is also accepted.'**
  String get receiveBridgedUsdcAccepted;

  /// No description provided for @activityChangeOutput.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get activityChangeOutput;

  /// No description provided for @activityNetworkFee.
  ///
  /// In en, this message translates to:
  /// **'Network fee'**
  String get activityNetworkFee;

  /// No description provided for @activityOtherOutputs.
  ///
  /// In en, this message translates to:
  /// **'Others'**
  String get activityOtherOutputs;

  /// No description provided for @activityNeedsAttention.
  ///
  /// In en, this message translates to:
  /// **'Needs attention'**
  String get activityNeedsAttention;

  /// No description provided for @activityStatusCode.
  ///
  /// In en, this message translates to:
  /// **'Status code'**
  String get activityStatusCode;

  /// No description provided for @activityNoLongerTracked.
  ///
  /// In en, this message translates to:
  /// **'No longer tracked'**
  String get activityNoLongerTracked;

  /// No description provided for @activityLegacyOrderNote.
  ///
  /// In en, this message translates to:
  /// **'Kute no longer supports this provider, so this order is not updated. The details show the last status Kute saw.'**
  String get activityLegacyOrderNote;

  /// No description provided for @activityTrackExchange.
  ///
  /// In en, this message translates to:
  /// **'Track this exchange'**
  String get activityTrackExchange;

  /// No description provided for @activityViewOnBlockchain.
  ///
  /// In en, this message translates to:
  /// **'View on the blockchain'**
  String get activityViewOnBlockchain;

  /// No description provided for @searchIdlePrompt.
  ///
  /// In en, this message translates to:
  /// **'Search transactions, Predictions and Investing'**
  String get searchIdlePrompt;

  /// No description provided for @searchInvestingMarket.
  ///
  /// In en, this message translates to:
  /// **'Investing market'**
  String get searchInvestingMarket;

  /// No description provided for @searchCryptoMarkets.
  ///
  /// In en, this message translates to:
  /// **'Crypto markets'**
  String get searchCryptoMarkets;

  /// No description provided for @activitySender.
  ///
  /// In en, this message translates to:
  /// **'Sender'**
  String get activitySender;

  /// No description provided for @depositAddFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t add this bitcoin to your wallet. Try again.'**
  String get depositAddFailed;

  /// No description provided for @receiveRequestFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t create the payment request. Try again.'**
  String get receiveRequestFailed;

  /// No description provided for @receiveDepositAddressFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t create a deposit address. Try again.'**
  String get receiveDepositAddressFailed;

  /// Shown when a cross-chain receive is attempted into a wallet that cannot be delivered to, which is any wallet other than the Spark spending one.
  ///
  /// In en, this message translates to:
  /// **'Other coins can only arrive in your spending wallet. Switch to it and try again.'**
  String get receiveOtherCoinsSpendingOnly;

  /// Shown when the provider refuses to create a reusable deposit address for the picked coin and network. It is about the pair, not about the wallet, so it must never be confused with receiveOtherCoinsSpendingOnly.
  ///
  /// In en, this message translates to:
  /// **'This coin and network are not available for deposits yet. Pick another one.'**
  String get receiveCoinNetworkUnavailable;

  /// No description provided for @activityStables.
  ///
  /// In en, this message translates to:
  /// **'Stables'**
  String get activityStables;

  /// No description provided for @activityBitcoinWallet.
  ///
  /// In en, this message translates to:
  /// **'Bitcoin wallet'**
  String get activityBitcoinWallet;

  /// No description provided for @activityNoBalancesYet.
  ///
  /// In en, this message translates to:
  /// **'No balances yet'**
  String get activityNoBalancesYet;

  /// No description provided for @activityUtxoCountLabel.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 coin} other{{count} coins}}'**
  String activityUtxoCountLabel(int count);

  /// No description provided for @activityLiveLine.
  ///
  /// In en, this message translates to:
  /// **'live line'**
  String get activityLiveLine;

  /// No description provided for @activityToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get activityToday;

  /// No description provided for @activityYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get activityYesterday;

  /// Activity row title for a purchase: Bitcoin bought with a card or bank, or an Investing spot token bought. name is the asset.
  ///
  /// In en, this message translates to:
  /// **'Bought · {name}'**
  String activityRowBought(String name);

  /// Activity row title for a sale: a prediction sold before the result (name is the outcome or a short market label), Bitcoin or an Investing spot token sold. Never says the market's result.
  ///
  /// In en, this message translates to:
  /// **'Sold · {name}'**
  String activityRowSold(String name);

  /// Activity row title for a prediction that paid out. name is the outcome predicted.
  ///
  /// In en, this message translates to:
  /// **'Won · {name}'**
  String activityRowWon(String name);

  /// Activity row title for a prediction that settled with no payout. name is the outcome predicted.
  ///
  /// In en, this message translates to:
  /// **'Lost · {name}'**
  String activityRowLost(String name);

  /// Activity row title for a prediction the person made (a purchase of outcome shares). name is the outcome. Never 'bet'.
  ///
  /// In en, this message translates to:
  /// **'Prediction · {name}'**
  String activityRowPrediction(String name);

  /// Activity row title for an Investing fill that opened or added to a long position. coin is the symbol.
  ///
  /// In en, this message translates to:
  /// **'Long {coin}'**
  String activityRowLong(String coin);

  /// Activity row title for an Investing fill that opened or added to a short position. coin is the symbol.
  ///
  /// In en, this message translates to:
  /// **'Short {coin}'**
  String activityRowShort(String coin);

  /// Activity row title for an Investing fill that made a position smaller without closing it. coin is the symbol.
  ///
  /// In en, this message translates to:
  /// **'Reduced {coin}'**
  String activityRowReduced(String coin);

  /// Activity row title for an Investing position the venue liquidated. coin is the symbol.
  ///
  /// In en, this message translates to:
  /// **'Liquidated {coin}'**
  String activityRowLiquidated(String coin);

  /// Context line under a Deposit or conversion row: where the money went (Predictions, Investing, Dollars, Bitcoin). Lowercase, followed by the time.
  ///
  /// In en, this message translates to:
  /// **'to {name}'**
  String activityRowTo(String name);

  /// Context line under a Withdraw row: the balance the money left (Predictions, Investing, Dollars). Lowercase, followed by the time.
  ///
  /// In en, this message translates to:
  /// **'from {name}'**
  String activityRowFrom(String name);

  /// Activity row title for money moved into one of the person's balances (Predictions, Investing, Dollars). A noun, short.
  ///
  /// In en, this message translates to:
  /// **'Deposit'**
  String get activityRowDeposit;

  /// Activity row title for money moved out of one of the person's balances (Predictions, Investing, Dollars). Short.
  ///
  /// In en, this message translates to:
  /// **'Withdraw'**
  String get activityRowWithdraw;

  /// No description provided for @activityNoTransactionsYet.
  ///
  /// In en, this message translates to:
  /// **'No transactions yet'**
  String get activityNoTransactionsYet;

  /// No description provided for @activityDollar.
  ///
  /// In en, this message translates to:
  /// **'Dollar'**
  String get activityDollar;

  /// No description provided for @activityBlock.
  ///
  /// In en, this message translates to:
  /// **'Block'**
  String get activityBlock;

  /// No description provided for @activityTxHash.
  ///
  /// In en, this message translates to:
  /// **'Tx Hash'**
  String get activityTxHash;

  /// No description provided for @activityOnChain.
  ///
  /// In en, this message translates to:
  /// **'On-chain'**
  String get activityOnChain;

  /// No description provided for @activityAwaitingDeposit.
  ///
  /// In en, this message translates to:
  /// **'Awaiting Deposit'**
  String get activityAwaitingDeposit;

  /// No description provided for @activityDepositReceived.
  ///
  /// In en, this message translates to:
  /// **'Deposit Received'**
  String get activityDepositReceived;

  /// No description provided for @activityApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get activityApproved;

  /// No description provided for @activityProcessingEllipsis.
  ///
  /// In en, this message translates to:
  /// **'Processing…'**
  String get activityProcessingEllipsis;

  /// No description provided for @usdAccountTab.
  ///
  /// In en, this message translates to:
  /// **'Dollars'**
  String get usdAccountTab;

  /// No description provided for @activityFromAmount.
  ///
  /// In en, this message translates to:
  /// **'from {amount}'**
  String activityFromAmount(String amount);

  /// No description provided for @activityUnclaimed.
  ///
  /// In en, this message translates to:
  /// **'Unclaimed'**
  String get activityUnclaimed;

  /// Activity detail of a move between the user's own accounts: from where to where, e.g. "Dollars → Bitcoin". Never the word swap.
  ///
  /// In en, this message translates to:
  /// **'{from} → {to}'**
  String activitySwapLegs(String from, String to);

  /// No description provided for @activityYourWallet.
  ///
  /// In en, this message translates to:
  /// **'Your wallet'**
  String get activityYourWallet;

  /// No description provided for @activityReference.
  ///
  /// In en, this message translates to:
  /// **'Reference'**
  String get activityReference;

  /// No description provided for @activityDepositNetwork.
  ///
  /// In en, this message translates to:
  /// **'Deposit Network'**
  String get activityDepositNetwork;

  /// No description provided for @activityReceiveNetwork.
  ///
  /// In en, this message translates to:
  /// **'Receive Network'**
  String get activityReceiveNetwork;

  /// No description provided for @activityWithdrawalAddress.
  ///
  /// In en, this message translates to:
  /// **'Withdrawal Address'**
  String get activityWithdrawalAddress;

  /// No description provided for @activityExchangeId.
  ///
  /// In en, this message translates to:
  /// **'Exchange ID'**
  String get activityExchangeId;

  /// No description provided for @activityInvoicePaidByCashApp.
  ///
  /// In en, this message translates to:
  /// **'Invoice paid by Cash App'**
  String get activityInvoicePaidByCashApp;

  /// No description provided for @activityDeliveredTo.
  ///
  /// In en, this message translates to:
  /// **'Delivered to'**
  String get activityDeliveredTo;

  /// No description provided for @activityRefundAddress.
  ///
  /// In en, this message translates to:
  /// **'Refund Address'**
  String get activityRefundAddress;

  /// No description provided for @predictionsCryptoMarkets.
  ///
  /// In en, this message translates to:
  /// **'Crypto markets'**
  String get predictionsCryptoMarkets;

  /// No description provided for @activitySettling.
  ///
  /// In en, this message translates to:
  /// **'Settling'**
  String get activitySettling;

  /// No description provided for @activitySettled.
  ///
  /// In en, this message translates to:
  /// **'Settled'**
  String get activitySettled;

  /// No description provided for @activityAmountProfit.
  ///
  /// In en, this message translates to:
  /// **'{amount} profit'**
  String activityAmountProfit(String amount);

  /// No description provided for @activityAmountLoss.
  ///
  /// In en, this message translates to:
  /// **'{amount} loss'**
  String activityAmountLoss(String amount);

  /// No description provided for @activitySharesLowercase.
  ///
  /// In en, this message translates to:
  /// **'shares'**
  String get activitySharesLowercase;

  /// No description provided for @activityTrade.
  ///
  /// In en, this message translates to:
  /// **'Trade'**
  String get activityTrade;

  /// No description provided for @activityOutcome.
  ///
  /// In en, this message translates to:
  /// **'Outcome'**
  String get activityOutcome;

  /// No description provided for @activityBacked.
  ///
  /// In en, this message translates to:
  /// **'Predicted'**
  String get activityBacked;

  /// No description provided for @activityProfit.
  ///
  /// In en, this message translates to:
  /// **'Profit'**
  String get activityProfit;

  /// No description provided for @activityLoss.
  ///
  /// In en, this message translates to:
  /// **'Loss'**
  String get activityLoss;

  /// No description provided for @activityValueThen.
  ///
  /// In en, this message translates to:
  /// **'Value then'**
  String get activityValueThen;

  /// No description provided for @activityChangeSince.
  ///
  /// In en, this message translates to:
  /// **'Change since'**
  String get activityChangeSince;

  /// No description provided for @activityNerdData.
  ///
  /// In en, this message translates to:
  /// **'Nerd data'**
  String get activityNerdData;

  /// No description provided for @activityInputIndex.
  ///
  /// In en, this message translates to:
  /// **'Input #{index}'**
  String activityInputIndex(String index);

  /// No description provided for @activityOutputIndex.
  ///
  /// In en, this message translates to:
  /// **'Output #{index}'**
  String activityOutputIndex(String index);

  /// No description provided for @activityOnChainDeposit.
  ///
  /// In en, this message translates to:
  /// **'On-Chain Deposit'**
  String get activityOnChainDeposit;

  /// No description provided for @predictOrderBookUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Order book unavailable'**
  String get predictOrderBookUnavailable;

  /// No description provided for @predictTradeYes.
  ///
  /// In en, this message translates to:
  /// **'Trade Yes {price}'**
  String predictTradeYes(String price);

  /// No description provided for @predictTradeNo.
  ///
  /// In en, this message translates to:
  /// **'Trade No {price}'**
  String predictTradeNo(String price);

  /// No description provided for @predictInfoTab.
  ///
  /// In en, this message translates to:
  /// **'Info'**
  String get predictInfoTab;

  /// No description provided for @predictNewsTab.
  ///
  /// In en, this message translates to:
  /// **'News'**
  String get predictNewsTab;

  /// No description provided for @predictEndDate.
  ///
  /// In en, this message translates to:
  /// **'End Date'**
  String get predictEndDate;

  /// No description provided for @predictTbd.
  ///
  /// In en, this message translates to:
  /// **'TBD'**
  String get predictTbd;

  /// No description provided for @predictPayoutPerShare.
  ///
  /// In en, this message translates to:
  /// **'\$1.00 / share'**
  String get predictPayoutPerShare;

  /// No description provided for @predictJustNow.
  ///
  /// In en, this message translates to:
  /// **'just now'**
  String get predictJustNow;

  /// No description provided for @predictMinutesAgoShort.
  ///
  /// In en, this message translates to:
  /// **'{minutes}m ago'**
  String predictMinutesAgoShort(String minutes);

  /// No description provided for @predictHoursAgoShort.
  ///
  /// In en, this message translates to:
  /// **'{hours}h ago'**
  String predictHoursAgoShort(String hours);

  /// No description provided for @predictDaysAgoShort.
  ///
  /// In en, this message translates to:
  /// **'{days}d ago'**
  String predictDaysAgoShort(String days);

  /// No description provided for @predictNoCommentsYet.
  ///
  /// In en, this message translates to:
  /// **'No comments yet'**
  String get predictNoCommentsYet;

  /// No description provided for @predictAnonymousUser.
  ///
  /// In en, this message translates to:
  /// **'Anon'**
  String get predictAnonymousUser;

  /// No description provided for @betPlacedJustNow.
  ///
  /// In en, this message translates to:
  /// **'placed just now'**
  String get betPlacedJustNow;

  /// No description provided for @betPlacedMinutesAgo.
  ///
  /// In en, this message translates to:
  /// **'placed {minutes}m ago'**
  String betPlacedMinutesAgo(int minutes);

  /// No description provided for @betPlacedHoursAgo.
  ///
  /// In en, this message translates to:
  /// **'placed {hours}h ago'**
  String betPlacedHoursAgo(int hours);

  /// No description provided for @betPlacedDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'placed {days}d ago'**
  String betPlacedDaysAgo(int days);

  /// Tag on the Predictions chart's dashed line at the user's average price; the price follows it, e.g. Bought · 32¢.
  ///
  /// In en, this message translates to:
  /// **'Bought'**
  String get polyChartBought;

  /// Predictions chart summary: the change over the visible span, e.g. +2.1% past 4d.
  ///
  /// In en, this message translates to:
  /// **'{change} past {span}'**
  String polyChartChangePast(String change, String span);

  /// No description provided for @betTbd.
  ///
  /// In en, this message translates to:
  /// **'TBD'**
  String get betTbd;

  /// No description provided for @betClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get betClosed;

  /// No description provided for @betNow.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get betNow;

  /// No description provided for @homeNavPredictionsWalletNotReadyYet.
  ///
  /// In en, this message translates to:
  /// **'Predictions wallet not ready yet. Try again in a moment.'**
  String get homeNavPredictionsWalletNotReadyYet;

  /// No description provided for @homeNavPredictionsBalance.
  ///
  /// In en, this message translates to:
  /// **'Predictions balance'**
  String get homeNavPredictionsBalance;

  /// No description provided for @homeNavMasterFingerprint.
  ///
  /// In en, this message translates to:
  /// **'Master fingerprint'**
  String get homeNavMasterFingerprint;

  /// No description provided for @homeNavPasteYourHardwareWalletFingerprint.
  ///
  /// In en, this message translates to:
  /// **'Paste your hardware wallet\'s 8-character fingerprint. You can find it in your device\'s settings or identity menu.'**
  String get homeNavPasteYourHardwareWalletFingerprint;

  /// No description provided for @homeNavDerivationPath.
  ///
  /// In en, this message translates to:
  /// **'Derivation path'**
  String get homeNavDerivationPath;

  /// No description provided for @homeNavEnter8HexCharacters.
  ///
  /// In en, this message translates to:
  /// **'Enter 8 hex characters'**
  String get homeNavEnter8HexCharacters;

  /// No description provided for @homeNavMustBeExactly8HexCharacters.
  ///
  /// In en, this message translates to:
  /// **'Must be exactly 8 hex characters (0-9, a-f)'**
  String get homeNavMustBeExactly8HexCharacters;

  /// No description provided for @homeNavBankAccount.
  ///
  /// In en, this message translates to:
  /// **'Bank account'**
  String get homeNavBankAccount;

  /// No description provided for @homeNavPredictionsUnavailableHere.
  ///
  /// In en, this message translates to:
  /// **'Predictions unavailable here'**
  String get homeNavPredictionsUnavailableHere;

  /// No description provided for @hwScanningForDevices.
  ///
  /// In en, this message translates to:
  /// **'Scanning for devices...'**
  String get hwScanningForDevices;

  /// No description provided for @hwNoDevicesFound.
  ///
  /// In en, this message translates to:
  /// **'No devices found'**
  String get hwNoDevicesFound;

  /// No description provided for @hwDevicesFound.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 device found} other{{count} devices found}}'**
  String hwDevicesFound(int count);

  /// No description provided for @hwLookingForDevices.
  ///
  /// In en, this message translates to:
  /// **'Looking for {brand} devices...'**
  String hwLookingForDevices(String brand);

  /// No description provided for @hwNoBrandDevicesFound.
  ///
  /// In en, this message translates to:
  /// **'No {brand} devices found'**
  String hwNoBrandDevicesFound(String brand);

  /// No description provided for @hwMakeSureJadeOn.
  ///
  /// In en, this message translates to:
  /// **'Make sure your Jade is powered on with Bluetooth enabled.'**
  String get hwMakeSureJadeOn;

  /// No description provided for @hwMakeSureLedgerUnlocked.
  ///
  /// In en, this message translates to:
  /// **'Make sure your Ledger is unlocked with Bluetooth enabled.'**
  String get hwMakeSureLedgerUnlocked;

  /// No description provided for @hwJadeDevice.
  ///
  /// In en, this message translates to:
  /// **'Jade device'**
  String get hwJadeDevice;

  /// No description provided for @hwLedgerDevice.
  ///
  /// In en, this message translates to:
  /// **'Ledger device'**
  String get hwLedgerDevice;

  /// No description provided for @hwUsb.
  ///
  /// In en, this message translates to:
  /// **'USB'**
  String get hwUsb;

  /// No description provided for @qrModeAnimated.
  ///
  /// In en, this message translates to:
  /// **'Animated'**
  String get qrModeAnimated;

  /// No description provided for @qrModeStatic.
  ///
  /// In en, this message translates to:
  /// **'Static'**
  String get qrModeStatic;

  /// No description provided for @qrSingleCode.
  ///
  /// In en, this message translates to:
  /// **'Single QR code'**
  String get qrSingleCode;

  /// No description provided for @qrDensityBytes.
  ///
  /// In en, this message translates to:
  /// **'Density: {bytes} bytes'**
  String qrDensityBytes(int bytes);

  /// No description provided for @qrFrameCount.
  ///
  /// In en, this message translates to:
  /// **'{count} QR codes'**
  String qrFrameCount(int count);

  /// No description provided for @milestones.
  ///
  /// In en, this message translates to:
  /// **'Milestones'**
  String get milestones;

  /// No description provided for @milestoneFirstSatTitle.
  ///
  /// In en, this message translates to:
  /// **'Your first sat'**
  String get milestoneFirstSatTitle;

  /// No description provided for @milestoneFirstSatSubtitle.
  ///
  /// In en, this message translates to:
  /// **'You received your first bitcoin.'**
  String get milestoneFirstSatSubtitle;

  /// No description provided for @milestoneHundredKSatsTitle.
  ///
  /// In en, this message translates to:
  /// **'100k sats'**
  String get milestoneHundredKSatsTitle;

  /// No description provided for @milestoneHundredKSatsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your balance passed 100,000 sats.'**
  String get milestoneHundredKSatsSubtitle;

  /// No description provided for @milestoneOneMSatsTitle.
  ///
  /// In en, this message translates to:
  /// **'1M sats'**
  String get milestoneOneMSatsTitle;

  /// No description provided for @milestoneOneMSatsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your balance passed 1,000,000 sats.'**
  String get milestoneOneMSatsSubtitle;

  /// No description provided for @milestoneFirstLightningTitle.
  ///
  /// In en, this message translates to:
  /// **'First Lightning payment'**
  String get milestoneFirstLightningTitle;

  /// No description provided for @milestoneFirstLightningSubtitle.
  ///
  /// In en, this message translates to:
  /// **'You paid over Lightning for the first time.'**
  String get milestoneFirstLightningSubtitle;

  /// No description provided for @milestoneFirstSavingsDepositTitle.
  ///
  /// In en, this message translates to:
  /// **'First savings deposit'**
  String get milestoneFirstSavingsDepositTitle;

  /// No description provided for @milestoneFirstSavingsDepositSubtitle.
  ///
  /// In en, this message translates to:
  /// **'You made your first savings deposit.'**
  String get milestoneFirstSavingsDepositSubtitle;

  /// No description provided for @milestoneFirstPredictionTitle.
  ///
  /// In en, this message translates to:
  /// **'First prediction'**
  String get milestoneFirstPredictionTitle;

  /// No description provided for @milestoneFirstPredictionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'You made your first prediction.'**
  String get milestoneFirstPredictionSubtitle;

  /// No description provided for @milestoneFirstWinTitle.
  ///
  /// In en, this message translates to:
  /// **'First winning prediction'**
  String get milestoneFirstWinTitle;

  /// No description provided for @milestoneFirstWinSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your first prediction paid out.'**
  String get milestoneFirstWinSubtitle;

  /// No description provided for @accountYourCode.
  ///
  /// In en, this message translates to:
  /// **'Your code'**
  String get accountYourCode;

  /// No description provided for @revealYourRecoveryPhrase.
  ///
  /// In en, this message translates to:
  /// **'Reveal your recovery phrase'**
  String get revealYourRecoveryPhrase;

  /// No description provided for @recoveryPhraseTitle.
  ///
  /// In en, this message translates to:
  /// **'Recovery phrase'**
  String get recoveryPhraseTitle;

  /// No description provided for @writeTheseDown.
  ///
  /// In en, this message translates to:
  /// **'Write these down'**
  String get writeTheseDown;

  /// No description provided for @wordsInOrderWarning.
  ///
  /// In en, this message translates to:
  /// **'{count} words in order. Anyone who has them controls your wallet.'**
  String wordsInOrderWarning(int count);

  /// No description provided for @iHaveWrittenDownMyRecoveryPhrase.
  ///
  /// In en, this message translates to:
  /// **'I have written down my recovery phrase.'**
  String get iHaveWrittenDownMyRecoveryPhrase;

  /// No description provided for @selectWallet.
  ///
  /// In en, this message translates to:
  /// **'Select wallet'**
  String get selectWallet;

  /// No description provided for @couldNotLoadRecoveryPhrase.
  ///
  /// In en, this message translates to:
  /// **'Could not load your recovery phrase.'**
  String get couldNotLoadRecoveryPhrase;

  /// No description provided for @settingsSupportAndFeedback.
  ///
  /// In en, this message translates to:
  /// **'Support and feedback'**
  String get settingsSupportAndFeedback;

  /// No description provided for @settingsRateTheApp.
  ///
  /// In en, this message translates to:
  /// **'Rate the app'**
  String get settingsRateTheApp;

  /// No description provided for @settingsLeaveAReview.
  ///
  /// In en, this message translates to:
  /// **'Leave a review'**
  String get settingsLeaveAReview;

  /// No description provided for @getHelpFromKuteTeam.
  ///
  /// In en, this message translates to:
  /// **'Get help from the Kute team'**
  String get getHelpFromKuteTeam;

  /// No description provided for @settingsUnlockWithFaceIdOrTouchId.
  ///
  /// In en, this message translates to:
  /// **'Unlock with Face ID or Touch ID'**
  String get settingsUnlockWithFaceIdOrTouchId;

  /// No description provided for @settingsShareUsageAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Share usage analytics'**
  String get settingsShareUsageAnalytics;

  /// No description provided for @settingsShareUsageAnalyticsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Help improve Kute with data on how you use the app'**
  String get settingsShareUsageAnalyticsSubtitle;

  /// No description provided for @settingsPickLightOrDarkBelow.
  ///
  /// In en, this message translates to:
  /// **'Pick light or dark below'**
  String get settingsPickLightOrDarkBelow;

  /// No description provided for @settingsReferralProgram.
  ///
  /// In en, this message translates to:
  /// **'Referral program'**
  String get settingsReferralProgram;

  /// Financial hub: the title of the referral program card (one of its three big cards, with Support and Settings).
  ///
  /// In en, this message translates to:
  /// **'Referrals'**
  String get hubReferrals;

  /// Financial hub: the line under "Referrals" on its card. Short: one line on a card half the screen wide.
  ///
  /// In en, this message translates to:
  /// **'Invite friends'**
  String get hubReferralsSubtitle;

  /// Financial hub: the line under "Support" on its card, which opens the support chat. Short: one line on a card half the screen wide.
  ///
  /// In en, this message translates to:
  /// **'Get help'**
  String get hubSupportSubtitle;

  /// Financial hub: the line under "Settings" on its card (backup, PIN, security, preferences and the rest of Settings). Short: one line.
  ///
  /// In en, this message translates to:
  /// **'Security and more'**
  String get hubSettingsSubtitle;

  /// No description provided for @settingsEarnAShareOfFees.
  ///
  /// In en, this message translates to:
  /// **'Earn a share of what Kute makes from your friends'**
  String get settingsEarnAShareOfFees;

  /// No description provided for @settingsExportTransactions.
  ///
  /// In en, this message translates to:
  /// **'Export transactions'**
  String get settingsExportTransactions;

  /// No description provided for @settingsGeneratingReport.
  ///
  /// In en, this message translates to:
  /// **'Generating report'**
  String get settingsGeneratingReport;

  /// No description provided for @settingsDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get settingsDone;

  /// No description provided for @autoLock.
  ///
  /// In en, this message translates to:
  /// **'Auto-lock'**
  String get autoLock;

  /// No description provided for @autoLockImmediately.
  ///
  /// In en, this message translates to:
  /// **'Immediately'**
  String get autoLockImmediately;

  /// No description provided for @autoLockAfterOneMinute.
  ///
  /// In en, this message translates to:
  /// **'After 1 minute'**
  String get autoLockAfterOneMinute;

  /// No description provided for @autoLockAfterFiveMinutes.
  ///
  /// In en, this message translates to:
  /// **'After 5 minutes'**
  String get autoLockAfterFiveMinutes;

  /// No description provided for @changePinEnterCurrent.
  ///
  /// In en, this message translates to:
  /// **'Enter your current PIN'**
  String get changePinEnterCurrent;

  /// No description provided for @changePinCreateNew.
  ///
  /// In en, this message translates to:
  /// **'Create a 6-digit PIN'**
  String get changePinCreateNew;

  /// No description provided for @changePinConfirmNew.
  ///
  /// In en, this message translates to:
  /// **'Confirm your 6-digit PIN'**
  String get changePinConfirmNew;

  /// No description provided for @settingsCustomElectrumNode.
  ///
  /// In en, this message translates to:
  /// **'Custom Bitcoin server'**
  String get settingsCustomElectrumNode;

  /// No description provided for @maximumClaimFee.
  ///
  /// In en, this message translates to:
  /// **'Maximum claim fee'**
  String get maximumClaimFee;

  /// No description provided for @maximumClaimFeeExplanation.
  ///
  /// In en, this message translates to:
  /// **'Set the most you allow this claim to cost, in sats. This is a fee limit, not a confirmation speed. If the required fee is higher, the claim will stop.'**
  String get maximumClaimFeeExplanation;

  /// No description provided for @depositActionWalletChanged.
  ///
  /// In en, this message translates to:
  /// **'The wallet changed. Reopen the deposit to continue.'**
  String get depositActionWalletChanged;

  /// No description provided for @depositActionBusy.
  ///
  /// In en, this message translates to:
  /// **'This deposit already has an action in progress.'**
  String get depositActionBusy;

  /// No description provided for @depositActionWalletUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The wallet is not ready. Unlock the app, wait a moment and try again.'**
  String get depositActionWalletUnavailable;

  /// No description provided for @depositActionInvalidDeposit.
  ///
  /// In en, this message translates to:
  /// **'This deposit could not be read. Refresh and try again.'**
  String get depositActionInvalidDeposit;

  /// No description provided for @depositActionImmature.
  ///
  /// In en, this message translates to:
  /// **'This deposit is still waiting for confirmations.'**
  String get depositActionImmature;

  /// No description provided for @depositActionRefundInProgress.
  ///
  /// In en, this message translates to:
  /// **'This deposit already has a refund in progress.'**
  String get depositActionRefundInProgress;

  /// No description provided for @depositActionInvalidFee.
  ///
  /// In en, this message translates to:
  /// **'The maximum claim fee must be above zero and less than the deposit.'**
  String get depositActionInvalidFee;

  /// No description provided for @depositAlreadyReceived.
  ///
  /// In en, this message translates to:
  /// **'This deposit was already received. Updating your balance.'**
  String get depositAlreadyReceived;

  /// No description provided for @depositNoLongerPending.
  ///
  /// In en, this message translates to:
  /// **'This deposit is no longer pending. Refreshing its status.'**
  String get depositNoLongerPending;

  /// No description provided for @claimFeeLastQuote.
  ///
  /// In en, this message translates to:
  /// **'Suggested from the last quote of {sats} sats, plus some headroom.'**
  String claimFeeLastQuote(String sats);

  /// No description provided for @claimFeeQuoteExceedsDeposit.
  ///
  /// In en, this message translates to:
  /// **'The last claim quote was {sats} sats, which would use up this deposit. You can wait for lower fees or refund it.'**
  String claimFeeQuoteExceedsDeposit(String sats);

  /// No description provided for @depositClaimStatusUnknown.
  ///
  /// In en, this message translates to:
  /// **'Your claim may have been submitted. Checking the deposit status.'**
  String get depositClaimStatusUnknown;

  /// No description provided for @confirmationBitcoinSent.
  ///
  /// In en, this message translates to:
  /// **'Bitcoin sent'**
  String get confirmationBitcoinSent;

  /// Context line on the send result sheet, under the amount: who the payment went to (a shortened address, a Lightning address or a name).
  ///
  /// In en, this message translates to:
  /// **'To {recipient}'**
  String confirmationSentToRecipient(String recipient);

  /// No description provided for @confirmationWalletBackedUp.
  ///
  /// In en, this message translates to:
  /// **'Wallet backed up'**
  String get confirmationWalletBackedUp;

  /// No description provided for @confirmationPinUpdated.
  ///
  /// In en, this message translates to:
  /// **'PIN updated'**
  String get confirmationPinUpdated;

  /// No description provided for @confirmationWalletRecovered.
  ///
  /// In en, this message translates to:
  /// **'Wallet recovered'**
  String get confirmationWalletRecovered;

  /// No description provided for @confirmationSentToWallet.
  ///
  /// In en, this message translates to:
  /// **'Sent to {walletName}'**
  String confirmationSentToWallet(String walletName);

  /// The confirmation after Move money: the money went between the person's own accounts. {walletName} is the account it landed in (Dollars, Bitcoin, Predictions...).
  ///
  /// In en, this message translates to:
  /// **'Moved to {walletName}'**
  String confirmationMovedToWallet(String walletName);

  /// The confirmation after Swap, the two-way screen between the person's own Bitcoin and Dollars (the Dollars home's Swap button). {walletName} is the account it landed in (Bitcoin or Dollars). Founder, 7 November 2026: "Move money or swap money whatever is more common in crypto lingo. or just 'swap'". Use the same word as the 'swap' label in each language.
  ///
  /// In en, this message translates to:
  /// **'Swapped to {walletName}'**
  String confirmationSwappedToWallet(String walletName);

  /// No description provided for @confirmationOrderFilled.
  ///
  /// In en, this message translates to:
  /// **'Order filled'**
  String get confirmationOrderFilled;

  /// No description provided for @confirmationWinningsClaimed.
  ///
  /// In en, this message translates to:
  /// **'Winnings claimed'**
  String get confirmationWinningsClaimed;

  /// No description provided for @guardQuoteRejected.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t verify this transfer, so nothing was sent. Please try again.'**
  String get guardQuoteRejected;

  /// No description provided for @guardAmountTooSmall.
  ///
  /// In en, this message translates to:
  /// **'This transfer would lose too much to fees, so nothing was sent. Try a larger amount.'**
  String get guardAmountTooSmall;

  /// No description provided for @guardQuoteExpired.
  ///
  /// In en, this message translates to:
  /// **'This price expired. Check the updated amount and confirm again.'**
  String get guardQuoteExpired;

  /// No description provided for @guardDepositTermsRejected.
  ///
  /// In en, this message translates to:
  /// **'Investing deposits are unavailable right now. Nothing was sent.'**
  String get guardDepositTermsRejected;

  /// No description provided for @guardWithdrawDestinationRejected.
  ///
  /// In en, this message translates to:
  /// **'This withdrawal address couldn\'t be verified, so nothing was withdrawn.'**
  String get guardWithdrawDestinationRejected;

  /// No description provided for @investingAccountNotReady.
  ///
  /// In en, this message translates to:
  /// **'Your Investing account isn\'t ready yet. Open Investing once, then try again.'**
  String get investingAccountNotReady;

  /// No description provided for @invalidRecipientNothingSent.
  ///
  /// In en, this message translates to:
  /// **'Invalid recipient address. Nothing was sent.'**
  String get invalidRecipientNothingSent;

  /// No description provided for @walletSessionUnavailable.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t verify your wallet right now, so nothing was sent. Please try again in a moment.'**
  String get walletSessionUnavailable;

  /// No description provided for @ledgerErrorLocked.
  ///
  /// In en, this message translates to:
  /// **'Your Ledger is locked. Unlock it and try again.'**
  String get ledgerErrorLocked;

  /// No description provided for @ledgerErrorOpenApp.
  ///
  /// In en, this message translates to:
  /// **'Open the {app} app on your Ledger and try again.'**
  String ledgerErrorOpenApp(String app);

  /// No description provided for @ledgerErrorInstallApp.
  ///
  /// In en, this message translates to:
  /// **'Install the {app} app on your Ledger with Ledger Live.'**
  String ledgerErrorInstallApp(String app);

  /// No description provided for @ledgerErrorUpdateApp.
  ///
  /// In en, this message translates to:
  /// **'Update the {app} app on your Ledger with Ledger Live.'**
  String ledgerErrorUpdateApp(String app);

  /// No description provided for @ledgerErrorRejected.
  ///
  /// In en, this message translates to:
  /// **'You rejected the request on your Ledger. Nothing was sent.'**
  String get ledgerErrorRejected;

  /// No description provided for @ledgerErrorDataRejected.
  ///
  /// In en, this message translates to:
  /// **'Your Ledger rejected this data. Check the wallet address type or the app settings on your Ledger.'**
  String get ledgerErrorDataRejected;

  /// No description provided for @ledgerErrorPayloadTooLarge.
  ///
  /// In en, this message translates to:
  /// **'This request is too large for your Ledger.'**
  String get ledgerErrorPayloadTooLarge;

  /// No description provided for @ledgerErrorDisconnected.
  ///
  /// In en, this message translates to:
  /// **'Your Ledger disconnected before approving. Nothing was sent.'**
  String get ledgerErrorDisconnected;

  /// No description provided for @ledgerErrorWrongDevice.
  ///
  /// In en, this message translates to:
  /// **'This Ledger does not match this account.'**
  String get ledgerErrorWrongDevice;

  /// No description provided for @ledgerErrorWrongSigner.
  ///
  /// In en, this message translates to:
  /// **'The signature from your Ledger does not match this account. Nothing was sent.'**
  String get ledgerErrorWrongSigner;

  /// No description provided for @ledgerErrorTimeout.
  ///
  /// In en, this message translates to:
  /// **'Your Ledger did not respond in time. Try again.'**
  String get ledgerErrorTimeout;

  /// No description provided for @ledgerErrorBusy.
  ///
  /// In en, this message translates to:
  /// **'Your Ledger is still handling another request. Finish it first.'**
  String get ledgerErrorBusy;

  /// No description provided for @ledgerErrorPermission.
  ///
  /// In en, this message translates to:
  /// **'Allow Bluetooth access for Kute in Settings to connect your Ledger.'**
  String get ledgerErrorPermission;

  /// No description provided for @ledgerErrorUnknown.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong with your Ledger. Try again.'**
  String get ledgerErrorUnknown;

  /// No description provided for @ledgerErrorUnknownCode.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong with your Ledger (code {code}). Try again.'**
  String ledgerErrorUnknownCode(String code);

  /// No description provided for @ledgerTransportLabel.
  ///
  /// In en, this message translates to:
  /// **'Connect with'**
  String get ledgerTransportLabel;

  /// No description provided for @ledgerMakeSureUnlockedUsb.
  ///
  /// In en, this message translates to:
  /// **'Make sure your Ledger is unlocked and connected with a USB cable.'**
  String get ledgerMakeSureUnlockedUsb;

  /// No description provided for @ledgerVenueIconsLabel.
  ///
  /// In en, this message translates to:
  /// **'Works with Hyperliquid and Polymarket'**
  String get ledgerVenueIconsLabel;

  /// No description provided for @ledgerConnectTitle.
  ///
  /// In en, this message translates to:
  /// **'Connect Ledger'**
  String get ledgerConnectTitle;

  /// No description provided for @ledgerTabBitcoin.
  ///
  /// In en, this message translates to:
  /// **'Bitcoin'**
  String get ledgerTabBitcoin;

  /// No description provided for @ledgerTabInvesting.
  ///
  /// In en, this message translates to:
  /// **'Investing'**
  String get ledgerTabInvesting;

  /// No description provided for @ledgerTabInvestingSemantics.
  ///
  /// In en, this message translates to:
  /// **'Investing, Hyperliquid'**
  String get ledgerTabInvestingSemantics;

  /// No description provided for @ledgerTabPredictions.
  ///
  /// In en, this message translates to:
  /// **'Predictions'**
  String get ledgerTabPredictions;

  /// No description provided for @ledgerTabPredictionsSemantics.
  ///
  /// In en, this message translates to:
  /// **'Predictions, Polymarket'**
  String get ledgerTabPredictionsSemantics;

  /// No description provided for @ledgerEnableInvestingTitle.
  ///
  /// In en, this message translates to:
  /// **'Use this Ledger for investing'**
  String get ledgerEnableInvestingTitle;

  /// No description provided for @ledgerPartialLoad.
  ///
  /// In en, this message translates to:
  /// **'Some balances could not load'**
  String get ledgerPartialLoad;

  /// No description provided for @ledgerRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get ledgerRetry;

  /// No description provided for @ledgerBalanceUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get ledgerBalanceUnavailable;

  /// No description provided for @ledgerInvestCta.
  ///
  /// In en, this message translates to:
  /// **'Connect Ledger to invest'**
  String get ledgerInvestCta;

  /// No description provided for @ledgerSetupTurnOnCta.
  ///
  /// In en, this message translates to:
  /// **'Turn on investing'**
  String get ledgerSetupTurnOnCta;

  /// No description provided for @ledgerSetupTurnedOnTitle.
  ///
  /// In en, this message translates to:
  /// **'Investing turned on'**
  String get ledgerSetupTurnedOnTitle;

  /// No description provided for @ledgerSetupBodyPlain.
  ///
  /// In en, this message translates to:
  /// **'Your Ledger can also hold your Investing and Predictions accounts. Confirm it once on the device. After that, every investment and prediction needs your approval there.'**
  String get ledgerSetupBodyPlain;

  /// No description provided for @ledgerSetupStepCheck.
  ///
  /// In en, this message translates to:
  /// **'Check this Ledger'**
  String get ledgerSetupStepCheck;

  /// No description provided for @ledgerSetupStepConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm on Ledger'**
  String get ledgerSetupStepConfirm;

  /// No description provided for @ledgerEnableInvestingBodyPlain.
  ///
  /// In en, this message translates to:
  /// **'Confirm once on your Ledger to see Investing and Predictions here. Every action still needs your approval on the device.'**
  String get ledgerEnableInvestingBodyPlain;

  /// No description provided for @ledgerTurnOnInvestingFirst.
  ///
  /// In en, this message translates to:
  /// **'Turn on investing for this Ledger first.'**
  String get ledgerTurnOnInvestingFirst;

  /// No description provided for @ledgerTransferSubtitlePlain.
  ///
  /// In en, this message translates to:
  /// **'Move money between cash and your investing balance.'**
  String get ledgerTransferSubtitlePlain;

  /// No description provided for @ledgerTransferToInvesting.
  ///
  /// In en, this message translates to:
  /// **'To investing balance'**
  String get ledgerTransferToInvesting;

  /// No description provided for @ledgerTransferToCash.
  ///
  /// In en, this message translates to:
  /// **'To cash'**
  String get ledgerTransferToCash;

  /// No description provided for @ledgerHlCash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get ledgerHlCash;

  /// No description provided for @ledgerHlInvestingBalance.
  ///
  /// In en, this message translates to:
  /// **'Investing balance'**
  String get ledgerHlInvestingBalance;

  /// No description provided for @ledgerActivityMergedShares.
  ///
  /// In en, this message translates to:
  /// **'Merged shares'**
  String get ledgerActivityMergedShares;

  /// No description provided for @ledgerActivitySplitShares.
  ///
  /// In en, this message translates to:
  /// **'Split shares'**
  String get ledgerActivitySplitShares;

  /// No description provided for @ledgerFeeFree.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get ledgerFeeFree;

  /// No description provided for @ledgerFeeRelayerNote.
  ///
  /// In en, this message translates to:
  /// **'Kute\'s relayer pays the Polygon network fee. Nothing is taken from this amount.'**
  String get ledgerFeeRelayerNote;

  /// No description provided for @ledgerHowThisWorks.
  ///
  /// In en, this message translates to:
  /// **'How this works'**
  String get ledgerHowThisWorks;

  /// No description provided for @ledgerFundIntroLine.
  ///
  /// In en, this message translates to:
  /// **'You approve twice on your Ledger. Funds are ready after the network confirms, usually within an hour.'**
  String get ledgerFundIntroLine;

  /// No description provided for @ledgerPmFundIntroLine.
  ///
  /// In en, this message translates to:
  /// **'You approve twice on your Ledger now, and once more when the bitcoin arrives.'**
  String get ledgerPmFundIntroLine;

  /// No description provided for @ledgerWithdrawIntroLine.
  ///
  /// In en, this message translates to:
  /// **'You confirm the receiving address and the withdrawal on your Ledger. Bitcoin arrives after the network confirms.'**
  String get ledgerWithdrawIntroLine;

  /// No description provided for @ledgerWithdrawExplainSteps.
  ///
  /// In en, this message translates to:
  /// **'Confirm your receiving Bitcoin address and the withdrawal on your Ledger. Moving money out of your investing balance may need one more confirmation.'**
  String get ledgerWithdrawExplainSteps;

  /// No description provided for @ledgerFundArrivalPlain.
  ///
  /// In en, this message translates to:
  /// **'Bitcoin arrives at your Ledger after the network confirms.'**
  String get ledgerFundArrivalPlain;

  /// No description provided for @ledgerFundExplainCashSeparate.
  ///
  /// In en, this message translates to:
  /// **'The money lands as cash in your Investing account. Moving it to your investing balance is a separate step.'**
  String get ledgerFundExplainCashSeparate;

  /// No description provided for @ledgerArrivesAfterNetwork.
  ///
  /// In en, this message translates to:
  /// **'Arrives after the network confirms.'**
  String get ledgerArrivesAfterNetwork;

  /// No description provided for @ledgerSubmitPendingPlain.
  ///
  /// In en, this message translates to:
  /// **'Sent. We are still confirming it.'**
  String get ledgerSubmitPendingPlain;

  /// No description provided for @ledgerFundReviewProvider.
  ///
  /// In en, this message translates to:
  /// **'Provider'**
  String get ledgerFundReviewProvider;

  /// No description provided for @ledgerPmFundGasTitlePlain.
  ///
  /// In en, this message translates to:
  /// **'Network fees are covered'**
  String get ledgerPmFundGasTitlePlain;

  /// No description provided for @ledgerPmFundGasBodyPlain.
  ///
  /// In en, this message translates to:
  /// **'Kute pays the network fee for this step. The conversion fee is shown in the quote before you approve.'**
  String get ledgerPmFundGasBodyPlain;

  /// No description provided for @ledgerPmFundSheetGasPlain.
  ///
  /// In en, this message translates to:
  /// **'Kute pays the network fee for this step.'**
  String get ledgerPmFundSheetGasPlain;

  /// No description provided for @ledgerPmWithdrawArrivalBodyPlain.
  ///
  /// In en, this message translates to:
  /// **'Bitcoin arrives after the network confirms. This can take up to an hour.'**
  String get ledgerPmWithdrawArrivalBodyPlain;

  /// No description provided for @ledgerWithdrawSentPlain.
  ///
  /// In en, this message translates to:
  /// **'Sent. Arrives after the network confirms.'**
  String get ledgerWithdrawSentPlain;

  /// No description provided for @ledgerFailureCodeDetail.
  ///
  /// In en, this message translates to:
  /// **'Ledger code {code}'**
  String ledgerFailureCodeDetail(String code);

  /// No description provided for @ledgerAdvancedTitle.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get ledgerAdvancedTitle;

  /// No description provided for @ledgerActivityEmpty.
  ///
  /// In en, this message translates to:
  /// **'No activity yet'**
  String get ledgerActivityEmpty;

  /// No description provided for @ledgerSetupStepSave.
  ///
  /// In en, this message translates to:
  /// **'Save the account'**
  String get ledgerSetupStepSave;

  /// No description provided for @ledgerSetupCompareAddress.
  ///
  /// In en, this message translates to:
  /// **'Compare this address with the one on your Ledger screen. Approve on the device only if they match.'**
  String get ledgerSetupCompareAddress;

  /// No description provided for @ledgerSetupWhyBothApps.
  ///
  /// In en, this message translates to:
  /// **'The Bitcoin checks before and after confirm that the same Ledger and passphrase hold both accounts.'**
  String get ledgerSetupWhyBothApps;

  /// No description provided for @ledgerFundBalanceLabel.
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get ledgerFundBalanceLabel;

  /// No description provided for @ledgerPositionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Positions'**
  String get ledgerPositionsTitle;

  /// No description provided for @ledgerInvestingEmpty.
  ///
  /// In en, this message translates to:
  /// **'No investments yet'**
  String get ledgerInvestingEmpty;

  /// No description provided for @ledgerSideBuy.
  ///
  /// In en, this message translates to:
  /// **'Buy'**
  String get ledgerSideBuy;

  /// No description provided for @ledgerSideSell.
  ///
  /// In en, this message translates to:
  /// **'Sell'**
  String get ledgerSideSell;

  /// No description provided for @ledgerOrderSummary.
  ///
  /// In en, this message translates to:
  /// **'{side} {size} at {price}'**
  String ledgerOrderSummary(String side, String size, String price);

  /// No description provided for @ledgerClaimCta.
  ///
  /// In en, this message translates to:
  /// **'Connect Ledger to claim'**
  String get ledgerClaimCta;

  /// No description provided for @ledgerSellCta.
  ///
  /// In en, this message translates to:
  /// **'Connect Ledger to sell'**
  String get ledgerSellCta;

  /// No description provided for @ledgerPmLegacyReadOnly.
  ///
  /// In en, this message translates to:
  /// **'This Predictions account is not supported in Kute yet. You can see it here but not act on it.'**
  String get ledgerPmLegacyReadOnly;

  /// No description provided for @ledgerPmClaimable.
  ///
  /// In en, this message translates to:
  /// **'Ready to claim'**
  String get ledgerPmClaimable;

  /// Caption of a Predictions position whose market has ended but whose result is not claimable yet (Polymarket resolves it within minutes).
  ///
  /// In en, this message translates to:
  /// **'Ended · Result in a few minutes'**
  String get polyAwaitingResult;

  /// Caption of an ended Predictions position whose side is at ~100%: it won; the win is claimed automatically, so no claim or timing is mentioned.
  ///
  /// In en, this message translates to:
  /// **'You won'**
  String get polyAwaitingWon;

  /// Caption of an ended Predictions position whose side is at ~0%.
  ///
  /// In en, this message translates to:
  /// **'Ended · Lost'**
  String get polyAwaitingLost;

  /// Caption of a Predictions position whose game or market has ended but whose result is not claimable yet (a game usually resolves 15 minutes to 2 hours after it ends).
  ///
  /// In en, this message translates to:
  /// **'Ended · Waiting for the result'**
  String get polyAwaitingResultSoon;

  /// Caption of an ended game or market position whose side is at ~100%: it won; the win is claimed automatically, so no claim or timing is mentioned.
  ///
  /// In en, this message translates to:
  /// **'You won'**
  String get polyAwaitingWonSoon;

  /// Caption of an ended Predictions position whose result is not in yet, when Polymarket publishes when the proposed result settles. minutes is the time left, rounded up, under an hour.
  ///
  /// In en, this message translates to:
  /// **'Ended · Result in about {minutes} min'**
  String polyAwaitingResultInMinutes(int minutes);

  /// Same caption when an hour or more is left. hours is the time left, rounded.
  ///
  /// In en, this message translates to:
  /// **'Ended · Result in about {hours} h'**
  String polyAwaitingResultInHours(int hours);

  /// Same caption when less than a minute is left.
  ///
  /// In en, this message translates to:
  /// **'Ended · Result in under a minute'**
  String get polyAwaitingResultUnderMinute;

  /// Caption of an ended Predictions position whose side is at ~100%, when Polymarket publishes when the result settles (it becomes claimable then). minutes is the time left, rounded up, under an hour.
  ///
  /// In en, this message translates to:
  /// **'You won · Ready to claim in about {minutes} min'**
  String polyAwaitingWonInMinutes(int minutes);

  /// Same caption when an hour or more is left. hours is the time left, rounded.
  ///
  /// In en, this message translates to:
  /// **'You won · Ready to claim in about {hours} h'**
  String polyAwaitingWonInHours(int hours);

  /// Same caption when less than a minute is left.
  ///
  /// In en, this message translates to:
  /// **'You won · Ready to claim in under a minute'**
  String get polyAwaitingWonUnderMinute;

  /// No description provided for @ledgerSetupTitle.
  ///
  /// In en, this message translates to:
  /// **'Invest with your Ledger'**
  String get ledgerSetupTitle;

  /// No description provided for @ledgerSetupTryAgainCta.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get ledgerSetupTryAgainCta;

  /// No description provided for @ledgerSetupBitcoinOnlyCta.
  ///
  /// In en, this message translates to:
  /// **'Keep Bitcoin only'**
  String get ledgerSetupBitcoinOnlyCta;

  /// No description provided for @ledgerSetupStepConnecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting to your Ledger'**
  String get ledgerSetupStepConnecting;

  /// No description provided for @ledgerSetupStepOpenBitcoinApp.
  ///
  /// In en, this message translates to:
  /// **'Open the Bitcoin app on your Ledger'**
  String get ledgerSetupStepOpenBitcoinApp;

  /// No description provided for @ledgerSetupStepCheckingAccount.
  ///
  /// In en, this message translates to:
  /// **'Checking account'**
  String get ledgerSetupStepCheckingAccount;

  /// No description provided for @ledgerSetupStepOpenEthereumApp.
  ///
  /// In en, this message translates to:
  /// **'Open the Ethereum app on your Ledger'**
  String get ledgerSetupStepOpenEthereumApp;

  /// No description provided for @ledgerSetupStepApproveAddress.
  ///
  /// In en, this message translates to:
  /// **'Check the address on your Ledger and approve'**
  String get ledgerSetupStepApproveAddress;

  /// No description provided for @ledgerSetupStepSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving'**
  String get ledgerSetupStepSaving;

  /// No description provided for @ledgerAppAuthReason.
  ///
  /// In en, this message translates to:
  /// **'Confirm it is you to approve with your Ledger'**
  String get ledgerAppAuthReason;

  /// No description provided for @ledgerApprovalConnectTitle.
  ///
  /// In en, this message translates to:
  /// **'Connect your Ledger'**
  String get ledgerApprovalConnectTitle;

  /// No description provided for @ledgerApprovalConnectBody.
  ///
  /// In en, this message translates to:
  /// **'Choose how your Ledger connects to this phone.'**
  String get ledgerApprovalConnectBody;

  /// No description provided for @ledgerApprovalBluetooth.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth'**
  String get ledgerApprovalBluetooth;

  /// No description provided for @ledgerApprovalUsb.
  ///
  /// In en, this message translates to:
  /// **'USB cable'**
  String get ledgerApprovalUsb;

  /// No description provided for @ledgerApprovalScanningTitle.
  ///
  /// In en, this message translates to:
  /// **'Looking for your Ledger'**
  String get ledgerApprovalScanningTitle;

  /// No description provided for @ledgerApprovalScanningBody.
  ///
  /// In en, this message translates to:
  /// **'Turn on your Ledger, unlock it and keep it close to your phone.'**
  String get ledgerApprovalScanningBody;

  /// No description provided for @ledgerApprovalNoDevices.
  ///
  /// In en, this message translates to:
  /// **'No Ledger found yet'**
  String get ledgerApprovalNoDevices;

  /// No description provided for @ledgerApprovalScanAgain.
  ///
  /// In en, this message translates to:
  /// **'Search again'**
  String get ledgerApprovalScanAgain;

  /// No description provided for @ledgerApprovalConnectingTitle.
  ///
  /// In en, this message translates to:
  /// **'Connecting'**
  String get ledgerApprovalConnectingTitle;

  /// No description provided for @ledgerApprovalConnectingBody.
  ///
  /// In en, this message translates to:
  /// **'Keep your Ledger unlocked and nearby.'**
  String get ledgerApprovalConnectingBody;

  /// No description provided for @ledgerUnlockStep.
  ///
  /// In en, this message translates to:
  /// **'Unlock your Ledger'**
  String get ledgerUnlockStep;

  /// No description provided for @ledgerUnlockStepBody.
  ///
  /// In en, this message translates to:
  /// **'Enter your PIN on the Ledger, then tap Try again.'**
  String get ledgerUnlockStepBody;

  /// No description provided for @ledgerOpenAppStep.
  ///
  /// In en, this message translates to:
  /// **'Open the Ethereum app on your Ledger'**
  String get ledgerOpenAppStep;

  /// No description provided for @ledgerOpenAppStepBody.
  ///
  /// In en, this message translates to:
  /// **'Confirm on your Ledger if it asks to open the app.'**
  String get ledgerOpenAppStepBody;

  /// No description provided for @ledgerOpenAppRetryBody.
  ///
  /// In en, this message translates to:
  /// **'Open the Ethereum app on your Ledger, then tap Try again.'**
  String get ledgerOpenAppRetryBody;

  /// No description provided for @ledgerInstallAppStep.
  ///
  /// In en, this message translates to:
  /// **'Install the Ethereum app on your Ledger with Ledger Live'**
  String get ledgerInstallAppStep;

  /// No description provided for @ledgerUpdateAppStep.
  ///
  /// In en, this message translates to:
  /// **'Update the Ethereum app on your Ledger with Ledger Live'**
  String get ledgerUpdateAppStep;

  /// No description provided for @ledgerAppStoreRetryBody.
  ///
  /// In en, this message translates to:
  /// **'When it is done, tap Try again.'**
  String get ledgerAppStoreRetryBody;

  /// No description provided for @ledgerCheckingAccountStep.
  ///
  /// In en, this message translates to:
  /// **'Checking account'**
  String get ledgerCheckingAccountStep;

  /// No description provided for @ledgerCheckingAccountBody.
  ///
  /// In en, this message translates to:
  /// **'Making sure this Ledger matches this account.'**
  String get ledgerCheckingAccountBody;

  /// No description provided for @ledgerReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get ledgerReviewTitle;

  /// No description provided for @ledgerReviewBody.
  ///
  /// In en, this message translates to:
  /// **'Check the details. Nothing happens until you approve on your Ledger.'**
  String get ledgerReviewBody;

  /// No description provided for @ledgerReadableNote.
  ///
  /// In en, this message translates to:
  /// **'Your Ledger shows these details. Check they match before you approve.'**
  String get ledgerReadableNote;

  /// No description provided for @ledgerOpaqueNote.
  ///
  /// In en, this message translates to:
  /// **'Your Ledger shows a code, not the details. Check the details here before you approve.'**
  String get ledgerOpaqueNote;

  /// No description provided for @ledgerApproveStep.
  ///
  /// In en, this message translates to:
  /// **'Approve on Ledger'**
  String get ledgerApproveStep;

  /// No description provided for @ledgerApproveStepBody.
  ///
  /// In en, this message translates to:
  /// **'Check the request on your Ledger and approve it there.'**
  String get ledgerApproveStepBody;

  /// No description provided for @ledgerSubmittingStep.
  ///
  /// In en, this message translates to:
  /// **'Submitting'**
  String get ledgerSubmittingStep;

  /// No description provided for @ledgerSubmittingBody.
  ///
  /// In en, this message translates to:
  /// **'Your Ledger approved. Sending the request now.'**
  String get ledgerSubmittingBody;

  /// No description provided for @ledgerPendingStatus.
  ///
  /// In en, this message translates to:
  /// **'Submitted. Waiting for confirmation.'**
  String get ledgerPendingStatus;

  /// No description provided for @ledgerPendingBody.
  ///
  /// In en, this message translates to:
  /// **'You can close this. We keep checking and never send it twice.'**
  String get ledgerPendingBody;

  /// No description provided for @ledgerCheckStatus.
  ///
  /// In en, this message translates to:
  /// **'Check status'**
  String get ledgerCheckStatus;

  /// No description provided for @ledgerApprovalFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Not completed'**
  String get ledgerApprovalFailedTitle;

  /// No description provided for @ledgerApproveAgain.
  ///
  /// In en, this message translates to:
  /// **'Approve again'**
  String get ledgerApproveAgain;

  /// No description provided for @ledgerApprovalClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get ledgerApprovalClose;

  /// No description provided for @ledgerRejectedAfterSignature.
  ///
  /// In en, this message translates to:
  /// **'You rejected a request on your Ledger. Check your activity before trying again.'**
  String get ledgerRejectedAfterSignature;

  /// No description provided for @ledgerDisconnectedAfterSignature.
  ///
  /// In en, this message translates to:
  /// **'Your Ledger disconnected after approving. Check your activity before trying again.'**
  String get ledgerDisconnectedAfterSignature;

  /// No description provided for @ledgerErrorCheckActivity.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong after your Ledger approved. Check your activity before trying again.'**
  String get ledgerErrorCheckActivity;

  /// No description provided for @ledgerErrorAppAuthDeclined.
  ///
  /// In en, this message translates to:
  /// **'Confirm it is you to continue.'**
  String get ledgerErrorAppAuthDeclined;

  /// No description provided for @ledgerErrorActionBlocked.
  ///
  /// In en, this message translates to:
  /// **'This action is not available for Ledger accounts yet.'**
  String get ledgerErrorActionBlocked;

  /// No description provided for @ledgerErrorGeoBlocked.
  ///
  /// In en, this message translates to:
  /// **'Investing is restricted in the region your internet connection appears to be in. If this isn\'t where you are, check your VPN settings.'**
  String get ledgerErrorGeoBlocked;

  /// No description provided for @ledgerErrorTradingDisabled.
  ///
  /// In en, this message translates to:
  /// **'Investing is temporarily unavailable. Try again later.'**
  String get ledgerErrorTradingDisabled;

  /// No description provided for @ledgerErrorAccountUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This predictions account is not supported in Kute yet.'**
  String get ledgerErrorAccountUnsupported;

  /// No description provided for @ledgerErrorDetailsChanged.
  ///
  /// In en, this message translates to:
  /// **'The details changed. Review again before approving.'**
  String get ledgerErrorDetailsChanged;

  /// No description provided for @ledgerErrorNonceRejected.
  ///
  /// In en, this message translates to:
  /// **'The request expired before it was accepted. Approve again to retry.'**
  String get ledgerErrorNonceRejected;

  /// No description provided for @ledgerErrorVenueRejected.
  ///
  /// In en, this message translates to:
  /// **'The request was not accepted. Nothing changed in your account.'**
  String get ledgerErrorVenueRejected;

  /// No description provided for @ledgerPriceUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Price unavailable'**
  String get ledgerPriceUnavailable;

  /// No description provided for @ledgerAvailableAmount.
  ///
  /// In en, this message translates to:
  /// **'Available: {amount}'**
  String ledgerAvailableAmount(String amount);

  /// No description provided for @ledgerSummaryAction.
  ///
  /// In en, this message translates to:
  /// **'Action'**
  String get ledgerSummaryAction;

  /// No description provided for @ledgerSummaryAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get ledgerSummaryAmount;

  /// No description provided for @ledgerSummaryMarket.
  ///
  /// In en, this message translates to:
  /// **'Market'**
  String get ledgerSummaryMarket;

  /// No description provided for @ledgerSummaryOutcome.
  ///
  /// In en, this message translates to:
  /// **'Outcome'**
  String get ledgerSummaryOutcome;

  /// No description provided for @ledgerSummaryShares.
  ///
  /// In en, this message translates to:
  /// **'Shares'**
  String get ledgerSummaryShares;

  /// No description provided for @ledgerSummaryMinProceeds.
  ///
  /// In en, this message translates to:
  /// **'You receive at least'**
  String get ledgerSummaryMinProceeds;

  /// No description provided for @ledgerSummaryDestination.
  ///
  /// In en, this message translates to:
  /// **'Destination'**
  String get ledgerSummaryDestination;

  /// No description provided for @ledgerSummaryFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get ledgerSummaryFrom;

  /// No description provided for @ledgerSummaryTo.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get ledgerSummaryTo;

  /// No description provided for @ledgerSummarySide.
  ///
  /// In en, this message translates to:
  /// **'Side'**
  String get ledgerSummarySide;

  /// No description provided for @ledgerSummarySize.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get ledgerSummarySize;

  /// No description provided for @ledgerSummaryLeverage.
  ///
  /// In en, this message translates to:
  /// **'Leverage'**
  String get ledgerSummaryLeverage;

  /// No description provided for @ledgerSummaryPriceType.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get ledgerSummaryPriceType;

  /// No description provided for @ledgerSummaryLimitPrice.
  ///
  /// In en, this message translates to:
  /// **'Worst price'**
  String get ledgerSummaryLimitPrice;

  /// No description provided for @ledgerSummaryFeeRate.
  ///
  /// In en, this message translates to:
  /// **'Fee rate'**
  String get ledgerSummaryFeeRate;

  /// No description provided for @ledgerSummaryBuilder.
  ///
  /// In en, this message translates to:
  /// **'Fee recipient'**
  String get ledgerSummaryBuilder;

  /// No description provided for @ledgerSellSlippageNote.
  ///
  /// In en, this message translates to:
  /// **'Sells now at the best available price, at most 5% below the current bid.'**
  String get ledgerSellSlippageNote;

  /// No description provided for @ledgerSellTooSmall.
  ///
  /// In en, this message translates to:
  /// **'This amount is too small to sell.'**
  String get ledgerSellTooSmall;

  /// No description provided for @ledgerSold.
  ///
  /// In en, this message translates to:
  /// **'Sold'**
  String get ledgerSold;

  /// No description provided for @ledgerClaimTitle.
  ///
  /// In en, this message translates to:
  /// **'Claim winnings'**
  String get ledgerClaimTitle;

  /// No description provided for @ledgerClaimSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Each claim is approved on your Ledger.'**
  String get ledgerClaimSubtitle;

  /// No description provided for @ledgerClaimOneAtATime.
  ///
  /// In en, this message translates to:
  /// **'Claims are approved one market at a time.'**
  String get ledgerClaimOneAtATime;

  /// No description provided for @ledgerClaimNotReady.
  ///
  /// In en, this message translates to:
  /// **'This result is not final yet. Try again later.'**
  String get ledgerClaimNotReady;

  /// No description provided for @ledgerClaimRowSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Submitted'**
  String get ledgerClaimRowSubmitted;

  /// No description provided for @ledgerClaimRowPending.
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get ledgerClaimRowPending;

  /// No description provided for @ledgerClaimSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Claim submitted. Funds arrive after the network confirms.'**
  String get ledgerClaimSubmitted;

  /// No description provided for @ledgerWithdrawTitle.
  ///
  /// In en, this message translates to:
  /// **'Withdraw to Bitcoin'**
  String get ledgerWithdrawTitle;

  /// No description provided for @ledgerWithdrawSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sends your predictions cash to your Ledger Bitcoin account.'**
  String get ledgerWithdrawSubtitle;

  /// No description provided for @ledgerWithdrawDestination.
  ///
  /// In en, this message translates to:
  /// **'Your Ledger Bitcoin account'**
  String get ledgerWithdrawDestination;

  /// No description provided for @ledgerWithdrawCta.
  ///
  /// In en, this message translates to:
  /// **'Connect Ledger to withdraw'**
  String get ledgerWithdrawCta;

  /// No description provided for @ledgerWithdrawUnwrapFirst.
  ///
  /// In en, this message translates to:
  /// **'First make these funds withdrawable. This is a separate approval on your Ledger.'**
  String get ledgerWithdrawUnwrapFirst;

  /// No description provided for @ledgerWithdrawUnwrapCta.
  ///
  /// In en, this message translates to:
  /// **'Make funds withdrawable'**
  String get ledgerWithdrawUnwrapCta;

  /// No description provided for @ledgerWithdrawNotEnough.
  ///
  /// In en, this message translates to:
  /// **'There is not enough cash in this account for this amount.'**
  String get ledgerWithdrawNotEnough;

  /// No description provided for @ledgerUnwrapSummary.
  ///
  /// In en, this message translates to:
  /// **'Make funds withdrawable'**
  String get ledgerUnwrapSummary;

  /// No description provided for @ledgerUnwrapDone.
  ///
  /// In en, this message translates to:
  /// **'Funds are ready to withdraw'**
  String get ledgerUnwrapDone;

  /// No description provided for @ledgerTransferTitle.
  ///
  /// In en, this message translates to:
  /// **'Move funds'**
  String get ledgerTransferTitle;

  /// No description provided for @ledgerMoveCta.
  ///
  /// In en, this message translates to:
  /// **'Connect Ledger to move'**
  String get ledgerMoveCta;

  /// No description provided for @ledgerTransferDone.
  ///
  /// In en, this message translates to:
  /// **'Funds moved'**
  String get ledgerTransferDone;

  /// No description provided for @ledgerOpaqueActionsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Investing with a Ledger is not available yet. Your Ledger would show a code instead of the details, so we keep this off for now.'**
  String get ledgerOpaqueActionsUnavailable;

  /// No description provided for @depositToTrade.
  ///
  /// In en, this message translates to:
  /// **'Deposit to invest'**
  String get depositToTrade;

  /// No description provided for @depositToPredict.
  ///
  /// In en, this message translates to:
  /// **'Deposit to predict'**
  String get depositToPredict;

  /// A Predictions or Investing slip's disabled button while a deposit into that venue is on its way. amount is the estimated dollars arriving.
  ///
  /// In en, this message translates to:
  /// **'Deposit incoming · {amount}'**
  String slipDepositIncoming(String amount);

  /// Small line under the Deposit incoming button. States no arrival time, because the app is not told one.
  ///
  /// In en, this message translates to:
  /// **'Your money is on its way. This button unlocks when it lands.'**
  String get slipDepositIncomingNote;

  /// Note above the order button of a second Investing order while another one is still being placed (one order at a time). Tapping it opens the order being placed.
  ///
  /// In en, this message translates to:
  /// **'Your other order is still being placed. You can place this one when it\'s done.'**
  String get slipOtherOrderPlacingNote;

  /// Note above the bet button of a second prediction while another one is still being placed (one prediction at a time). Tapping it opens the prediction being placed.
  ///
  /// In en, this message translates to:
  /// **'Your other prediction is still being placed. You can place this one when it\'s done.'**
  String get betOtherPredictionPlacingNote;

  /// Small link under Deposit incoming when the deposit on its way does not cover the order; opens a deposit prefilled with the rest.
  ///
  /// In en, this message translates to:
  /// **'Add more'**
  String get slipDepositAddMore;

  /// Line above the slip's deposit button after a deposit the slip was waiting on failed or was cancelled.
  ///
  /// In en, this message translates to:
  /// **'Your deposit didn\'t go through. You can deposit again.'**
  String get slipDepositFailedNote;

  /// No description provided for @ledgerOrderStepsNote.
  ///
  /// In en, this message translates to:
  /// **'Your Ledger may ask for up to three approvals: a one time fee approval, the leverage and the order.'**
  String get ledgerOrderStepsNote;

  /// No description provided for @ledgerOrderMarketPrice.
  ///
  /// In en, this message translates to:
  /// **'Market'**
  String get ledgerOrderMarketPrice;

  /// No description provided for @ledgerOrderTooSmall.
  ///
  /// In en, this message translates to:
  /// **'This amount is below the minimum order size.'**
  String get ledgerOrderTooSmall;

  /// No description provided for @ledgerOrderFilled.
  ///
  /// In en, this message translates to:
  /// **'Filled'**
  String get ledgerOrderFilled;

  /// No description provided for @ledgerOrderPlaced.
  ///
  /// In en, this message translates to:
  /// **'Order placed'**
  String get ledgerOrderPlaced;

  /// No description provided for @ledgerOrderCancelled.
  ///
  /// In en, this message translates to:
  /// **'Order cancelled'**
  String get ledgerOrderCancelled;

  /// No description provided for @ledgerCancelOrderSummary.
  ///
  /// In en, this message translates to:
  /// **'Cancel order'**
  String get ledgerCancelOrderSummary;

  /// No description provided for @ledgerCancelOrderCta.
  ///
  /// In en, this message translates to:
  /// **'Connect Ledger to cancel'**
  String get ledgerCancelOrderCta;

  /// No description provided for @ledgerVerifyAddressTitle.
  ///
  /// In en, this message translates to:
  /// **'Check the address on your Ledger'**
  String get ledgerVerifyAddressTitle;

  /// No description provided for @ledgerVerifyAddressSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your bitcoin goes to this address on {name}. Approve on your Ledger only if it shows the same address.'**
  String ledgerVerifyAddressSubtitle(String name);

  /// No description provided for @ledgerVerifyAddressLabel.
  ///
  /// In en, this message translates to:
  /// **'Delivery address'**
  String get ledgerVerifyAddressLabel;

  /// No description provided for @ledgerVerifyAddressButton.
  ///
  /// In en, this message translates to:
  /// **'Verify on Ledger'**
  String get ledgerVerifyAddressButton;

  /// No description provided for @ledgerVerifyAddressWaiting.
  ///
  /// In en, this message translates to:
  /// **'Check your Ledger. Approve only if the address matches.'**
  String get ledgerVerifyAddressWaiting;

  /// No description provided for @ledgerVerifyAddressMismatch.
  ///
  /// In en, this message translates to:
  /// **'The address on your Ledger does not match. Nothing was bought.'**
  String get ledgerVerifyAddressMismatch;

  /// No description provided for @ledgerVerifyAddressUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This Ledger account cannot show its address. Nothing was bought.'**
  String get ledgerVerifyAddressUnavailable;

  /// No description provided for @ledgerCashAppAddressNotVerified.
  ///
  /// In en, this message translates to:
  /// **'Confirm the address on your Ledger to buy with Cash App.'**
  String get ledgerCashAppAddressNotVerified;

  /// No description provided for @routeUnavailableNothingSent.
  ///
  /// In en, this message translates to:
  /// **'This transfer isn\'t available right now. Nothing was sent.'**
  String get routeUnavailableNothingSent;

  /// No description provided for @routeAmountTooSmall.
  ///
  /// In en, this message translates to:
  /// **'The minimum for this transfer is {minimum}.'**
  String routeAmountTooSmall(String minimum);

  /// No description provided for @routeAmountTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The maximum for this transfer is {maximum}.'**
  String routeAmountTooLarge(String maximum);

  /// No description provided for @routeAmountTooSmallGeneric.
  ///
  /// In en, this message translates to:
  /// **'This amount is below the minimum for this transfer.'**
  String get routeAmountTooSmallGeneric;

  /// No description provided for @routeAmountTooLargeGeneric.
  ///
  /// In en, this message translates to:
  /// **'This amount is above the maximum for this transfer.'**
  String get routeAmountTooLargeGeneric;

  /// No description provided for @routeAmountLiquidity.
  ///
  /// In en, this message translates to:
  /// **'This amount is more than the route can take right now. Try a smaller amount.'**
  String get routeAmountLiquidity;

  /// No description provided for @settlementExpiredNothingSent.
  ///
  /// In en, this message translates to:
  /// **'This price expired before anything was sent. Nothing left your account.'**
  String get settlementExpiredNothingSent;

  /// No description provided for @settlementLedgerExpiredDuringApproval.
  ///
  /// In en, this message translates to:
  /// **'The price expired while you approved on your Ledger. Nothing was sent. Review the new price and approve again.'**
  String get settlementLedgerExpiredDuringApproval;

  /// No description provided for @settlementRegistering.
  ///
  /// In en, this message translates to:
  /// **'Sent. Registering your transfer.'**
  String get settlementRegistering;

  /// No description provided for @settlementFundingUnknownBody.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t confirm whether your transfer left. We\'re checking and won\'t send it again.'**
  String get settlementFundingUnknownBody;

  /// The withdrawal reached the relayer and has a transaction, but has not confirmed yet. Distinct from an outcome nobody can account for.
  ///
  /// In en, this message translates to:
  /// **'Your withdrawal was sent and is still settling. We are tracking it and will not send it again.'**
  String get withdrawalStillSettlingBody;

  /// A new withdrawal was refused because a previous one has not resolved. Nothing was sent this time.
  ///
  /// In en, this message translates to:
  /// **'An earlier withdrawal is still settling, so nothing new was sent. Try again once it is done.'**
  String get withdrawalEarlierStillSettlingBody;

  /// No description provided for @settlementBlockedPending.
  ///
  /// In en, this message translates to:
  /// **'A previous transfer on this route is still being checked. Try again once it\'s resolved.'**
  String get settlementBlockedPending;

  /// No description provided for @settlementQuoteChangedConfirmAgain.
  ///
  /// In en, this message translates to:
  /// **'The price changed before anything was sent. Nothing left your account. Confirm again to continue.'**
  String get settlementQuoteChangedConfirmAgain;

  /// No description provided for @ledgerFundInvestingTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Bitcoin to Investing'**
  String get ledgerFundInvestingTitle;

  /// No description provided for @ledgerFundInvestingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'From your Ledger'**
  String get ledgerFundInvestingSubtitle;

  /// No description provided for @ledgerFundExplainConfirmations.
  ///
  /// In en, this message translates to:
  /// **'Your Ledger will ask you to confirm {count} times: first the refund address, then the Bitcoin transaction.'**
  String ledgerFundExplainConfirmations(int count);

  /// No description provided for @ledgerFundExplainUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The funds cannot be used until the Bitcoin network confirms the transaction. This can take an hour or more.'**
  String get ledgerFundExplainUnavailable;

  /// No description provided for @ledgerFundAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount to send'**
  String get ledgerFundAmountLabel;

  /// No description provided for @ledgerFundConnectCta.
  ///
  /// In en, this message translates to:
  /// **'Connect Ledger to invest'**
  String get ledgerFundConnectCta;

  /// No description provided for @ledgerFundApproveCta.
  ///
  /// In en, this message translates to:
  /// **'Approve on Ledger'**
  String get ledgerFundApproveCta;

  /// No description provided for @ledgerFundStepConnect.
  ///
  /// In en, this message translates to:
  /// **'Connect your Ledger and open the Bitcoin app'**
  String get ledgerFundStepConnect;

  /// No description provided for @ledgerFundStepConfirmRefund.
  ///
  /// In en, this message translates to:
  /// **'Check the refund address on your Ledger and approve it'**
  String get ledgerFundStepConfirmRefund;

  /// No description provided for @ledgerFundStepQuote.
  ///
  /// In en, this message translates to:
  /// **'Getting a price'**
  String get ledgerFundStepQuote;

  /// No description provided for @ledgerFundStepPrepare.
  ///
  /// In en, this message translates to:
  /// **'Preparing the transaction'**
  String get ledgerFundStepPrepare;

  /// No description provided for @ledgerFundStepSign.
  ///
  /// In en, this message translates to:
  /// **'Check the amount and address on your Ledger and approve'**
  String get ledgerFundStepSign;

  /// No description provided for @ledgerFundStepBroadcast.
  ///
  /// In en, this message translates to:
  /// **'Sending to the Bitcoin network'**
  String get ledgerFundStepBroadcast;

  /// No description provided for @ledgerFundReviewRefund.
  ///
  /// In en, this message translates to:
  /// **'Refund address'**
  String get ledgerFundReviewRefund;

  /// No description provided for @ledgerFundReviewExpires.
  ///
  /// In en, this message translates to:
  /// **'Price valid for'**
  String get ledgerFundReviewExpires;

  /// No description provided for @ledgerFundReviewSecondsLeft.
  ///
  /// In en, this message translates to:
  /// **'{seconds} s'**
  String ledgerFundReviewSecondsLeft(int seconds);

  /// No description provided for @ledgerFundReviewDeviceNote.
  ///
  /// In en, this message translates to:
  /// **'Check that the address and amount on your Ledger match this screen before you approve.'**
  String get ledgerFundReviewDeviceNote;

  /// No description provided for @ledgerFundSentMessage.
  ///
  /// In en, this message translates to:
  /// **'Bitcoin sent'**
  String get ledgerFundSentMessage;

  /// No description provided for @ledgerFundSentDetail.
  ///
  /// In en, this message translates to:
  /// **'Waiting for confirmations.'**
  String get ledgerFundSentDetail;

  /// No description provided for @ledgerFundInvalidAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid amount.'**
  String get ledgerFundInvalidAmount;

  /// No description provided for @ledgerFundGenericError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Nothing was sent. Try again.'**
  String get ledgerFundGenericError;

  /// No description provided for @ledgerFundQuoteFailed.
  ///
  /// In en, this message translates to:
  /// **'We could not get a price. Nothing was sent. Try again.'**
  String get ledgerFundQuoteFailed;

  /// No description provided for @ledgerFundBuildFailed.
  ///
  /// In en, this message translates to:
  /// **'We could not prepare this transaction. Nothing was sent.'**
  String get ledgerFundBuildFailed;

  /// No description provided for @ledgerFundSignedTxMismatch.
  ///
  /// In en, this message translates to:
  /// **'The signed transaction does not match what you reviewed. Nothing was sent.'**
  String get ledgerFundSignedTxMismatch;

  /// No description provided for @ledgerFundAddressMismatch.
  ///
  /// In en, this message translates to:
  /// **'The address on your Ledger does not match this account. Nothing was sent.'**
  String get ledgerFundAddressMismatch;

  /// No description provided for @ledgerFundFingerprintMissing.
  ///
  /// In en, this message translates to:
  /// **'Import this Ledger again before moving funds with it.'**
  String get ledgerFundFingerprintMissing;

  /// No description provided for @ledgerFundRouteUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This transfer is not available right now. Nothing was sent.'**
  String get ledgerFundRouteUnavailable;

  /// No description provided for @ledgerFundOutcomeUnknown.
  ///
  /// In en, this message translates to:
  /// **'We could not confirm whether this was sent. Check your Ledger account before trying again.'**
  String get ledgerFundOutcomeUnknown;

  /// No description provided for @ledgerWithdrawInvestingTitle.
  ///
  /// In en, this message translates to:
  /// **'Withdraw to Ledger Bitcoin'**
  String get ledgerWithdrawInvestingTitle;

  /// No description provided for @ledgerWithdrawNotAvailableYet.
  ///
  /// In en, this message translates to:
  /// **'Withdrawals to your Ledger are not available yet.'**
  String get ledgerWithdrawNotAvailableYet;

  /// No description provided for @ledgerWithdrawAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount to withdraw'**
  String get ledgerWithdrawAmountLabel;

  /// No description provided for @ledgerWithdrawBalanceUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Your balance could not load.'**
  String get ledgerWithdrawBalanceUnavailable;

  /// No description provided for @ledgerWithdrawExceedsAvailable.
  ///
  /// In en, this message translates to:
  /// **'This is more than you have available.'**
  String get ledgerWithdrawExceedsAvailable;

  /// No description provided for @ledgerWithdrawConnectCta.
  ///
  /// In en, this message translates to:
  /// **'Connect Ledger to withdraw'**
  String get ledgerWithdrawConnectCta;

  /// No description provided for @ledgerWithdrawStepConfirmRecipient.
  ///
  /// In en, this message translates to:
  /// **'Check the receiving address on your Ledger and approve it'**
  String get ledgerWithdrawStepConfirmRecipient;

  /// No description provided for @ledgerWithdrawStepSend.
  ///
  /// In en, this message translates to:
  /// **'Approve the transfer on your Ledger'**
  String get ledgerWithdrawStepSend;

  /// No description provided for @ledgerWithdrawReviewSend.
  ///
  /// In en, this message translates to:
  /// **'You withdraw'**
  String get ledgerWithdrawReviewSend;

  /// No description provided for @ledgerWithdrawReviewReceive.
  ///
  /// In en, this message translates to:
  /// **'You receive about'**
  String get ledgerWithdrawReviewReceive;

  /// No description provided for @ledgerWithdrawReviewTo.
  ///
  /// In en, this message translates to:
  /// **'To your Ledger'**
  String get ledgerWithdrawReviewTo;

  /// No description provided for @ledgerWithdrawSentMessage.
  ///
  /// In en, this message translates to:
  /// **'Withdrawal sent'**
  String get ledgerWithdrawSentMessage;

  /// No description provided for @ledgerPmFundExplainerTitle.
  ///
  /// In en, this message translates to:
  /// **'Add bitcoin to Predictions'**
  String get ledgerPmFundExplainerTitle;

  /// No description provided for @ledgerPmFundExplainerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Before you start, here is how this works with your Ledger.'**
  String get ledgerPmFundExplainerSubtitle;

  /// No description provided for @ledgerPmFundApprovalsTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 approval on your Ledger} other{{count} approvals on your Ledger}}'**
  String ledgerPmFundApprovalsTitle(int count);

  /// No description provided for @ledgerPmFundApprovalsBody.
  ///
  /// In en, this message translates to:
  /// **'First you approve the bitcoin transaction. After it arrives, you approve once more to make the funds available.'**
  String get ledgerPmFundApprovalsBody;

  /// No description provided for @ledgerPmFundConfirmationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Bitcoin needs confirmations'**
  String get ledgerPmFundConfirmationsTitle;

  /// No description provided for @ledgerPmFundConfirmationsBody.
  ///
  /// In en, this message translates to:
  /// **'Your bitcoin arrives after the network confirms it. This usually takes 10 to 60 minutes.'**
  String get ledgerPmFundConfirmationsBody;

  /// No description provided for @ledgerPmFundUnavailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Funds are not usable right away'**
  String get ledgerPmFundUnavailableTitle;

  /// No description provided for @ledgerPmFundUnavailableBody.
  ///
  /// In en, this message translates to:
  /// **'Until you make them available on your Ledger, the funds cannot be used for predictions.'**
  String get ledgerPmFundUnavailableBody;

  /// No description provided for @ledgerPmDeployConfirmLabel.
  ///
  /// In en, this message translates to:
  /// **'Create my predictions account'**
  String get ledgerPmDeployConfirmLabel;

  /// No description provided for @ledgerPmDeployConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This Ledger has no predictions account yet. Kute creates one linked to your Ledger. No approval or fee is needed.'**
  String get ledgerPmDeployConfirmBody;

  /// No description provided for @ledgerPmDeployConfirmHint.
  ///
  /// In en, this message translates to:
  /// **'Tick the box above to continue.'**
  String get ledgerPmDeployConfirmHint;

  /// No description provided for @ledgerPmExplainerContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get ledgerPmExplainerContinue;

  /// No description provided for @ledgerPmWithdrawExplainerTitle.
  ///
  /// In en, this message translates to:
  /// **'Withdraw to your Ledger'**
  String get ledgerPmWithdrawExplainerTitle;

  /// No description provided for @ledgerPmWithdrawExplainerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your available cash is converted to bitcoin and sent to a Ledger address you confirm on the device.'**
  String get ledgerPmWithdrawExplainerSubtitle;

  /// No description provided for @ledgerPmWithdrawUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Withdrawals to your Ledger are not available yet.'**
  String get ledgerPmWithdrawUnavailable;

  /// No description provided for @ledgerPmWithdrawPositionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Open predictions stay put'**
  String get ledgerPmWithdrawPositionsTitle;

  /// No description provided for @ledgerPmWithdrawPositionsBody.
  ///
  /// In en, this message translates to:
  /// **'Only available cash can be withdrawn. Sell or claim a prediction first to include it.'**
  String get ledgerPmWithdrawPositionsBody;

  /// No description provided for @ledgerPmWithdrawPositionsOpenBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{You have 1 open prediction. It cannot be withdrawn. Sell or claim it first.} other{You have {count} open predictions. They cannot be withdrawn. Sell or claim them first.}}'**
  String ledgerPmWithdrawPositionsOpenBody(int count);

  /// No description provided for @ledgerPmWithdrawApprovalsTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 approval on your Ledger} other{{count} approvals on your Ledger}}'**
  String ledgerPmWithdrawApprovalsTitle(int count);

  /// No description provided for @ledgerPmWithdrawApprovalsBody.
  ///
  /// In en, this message translates to:
  /// **'If part of your cash is in use for predictions, you first approve releasing it. Then you approve the transfer.'**
  String get ledgerPmWithdrawApprovalsBody;

  /// No description provided for @ledgerPmWithdrawOpaqueTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Ledger shows a code'**
  String get ledgerPmWithdrawOpaqueTitle;

  /// No description provided for @ledgerPmWithdrawArrivalTitle.
  ///
  /// In en, this message translates to:
  /// **'Arrives after confirmations'**
  String get ledgerPmWithdrawArrivalTitle;

  /// No description provided for @ledgerPmFundSentHeadline.
  ///
  /// In en, this message translates to:
  /// **'Bitcoin sent'**
  String get ledgerPmFundSentHeadline;

  /// No description provided for @ledgerPmFundSentDetail.
  ///
  /// In en, this message translates to:
  /// **'Waiting for confirmations.'**
  String get ledgerPmFundSentDetail;

  /// No description provided for @ledgerPmFundsAvailableHeadline.
  ///
  /// In en, this message translates to:
  /// **'Conversion submitted'**
  String get ledgerPmFundsAvailableHeadline;

  /// No description provided for @ledgerPmFundsAvailableDetail.
  ///
  /// In en, this message translates to:
  /// **'Your funds are available after the network confirms.'**
  String get ledgerPmFundsAvailableDetail;

  /// No description provided for @ledgerPmWithdrawSentHeadline.
  ///
  /// In en, this message translates to:
  /// **'Withdrawal sent'**
  String get ledgerPmWithdrawSentHeadline;

  /// No description provided for @ledgerPmWithdrawSentDetail.
  ///
  /// In en, this message translates to:
  /// **'Arrives after Orchestra and the network confirm.'**
  String get ledgerPmWithdrawSentDetail;

  /// No description provided for @ledgerPmFundSheetConfirmations.
  ///
  /// In en, this message translates to:
  /// **'Your Ledger asks you to approve twice now: the refund address, then the bitcoin transaction. After the bitcoin arrives, you approve once more to make the funds available.'**
  String get ledgerPmFundSheetConfirmations;

  /// No description provided for @ledgerPmFundSheetUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The funds cannot be used for predictions until the bitcoin confirms and you make them available.'**
  String get ledgerPmFundSheetUnavailable;

  /// No description provided for @ledgerPmFundSheetDeploy.
  ///
  /// In en, this message translates to:
  /// **'Your predictions account is created first. No approval or fee is needed.'**
  String get ledgerPmFundSheetDeploy;

  /// No description provided for @ledgerPmFundConnectCta.
  ///
  /// In en, this message translates to:
  /// **'Connect Ledger to continue'**
  String get ledgerPmFundConnectCta;

  /// No description provided for @ledgerPmFundStepPlan.
  ///
  /// In en, this message translates to:
  /// **'Checking your predictions account'**
  String get ledgerPmFundStepPlan;

  /// No description provided for @ledgerPmFundStepQuote.
  ///
  /// In en, this message translates to:
  /// **'Check the refund address on your Ledger and approve it. We then get a price.'**
  String get ledgerPmFundStepQuote;

  /// No description provided for @ledgerPmFundReviewAccount.
  ///
  /// In en, this message translates to:
  /// **'Predictions account'**
  String get ledgerPmFundReviewAccount;

  /// No description provided for @ledgerPmFundReviewNextStep.
  ///
  /// In en, this message translates to:
  /// **'After the bitcoin arrives, make the funds available in Predictions with one more Ledger approval.'**
  String get ledgerPmFundReviewNextStep;

  /// No description provided for @ledgerPmFundErrorAccountUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This predictions account cannot receive funds from your Ledger. Nothing was sent.'**
  String get ledgerPmFundErrorAccountUnsupported;

  /// No description provided for @ledgerPmFundErrorDeployNotConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirm creating your predictions account first. Nothing was sent.'**
  String get ledgerPmFundErrorDeployNotConfirmed;

  /// No description provided for @ledgerPmFundErrorAccountPending.
  ///
  /// In en, this message translates to:
  /// **'Your predictions account is still being created. Try again in a minute. Nothing was sent.'**
  String get ledgerPmFundErrorAccountPending;

  /// No description provided for @ledgerPmFundErrorAddressNotOwned.
  ///
  /// In en, this message translates to:
  /// **'An address did not match this Ledger. Nothing was sent.'**
  String get ledgerPmFundErrorAddressNotOwned;

  /// No description provided for @ledgerPmFundErrorBalanceUnknown.
  ///
  /// In en, this message translates to:
  /// **'We could not read your predictions account. Nothing was sent. Try again.'**
  String get ledgerPmFundErrorBalanceUnknown;

  /// No description provided for @ledgerPmMakeAvailableCta.
  ///
  /// In en, this message translates to:
  /// **'Make funds available'**
  String get ledgerPmMakeAvailableCta;

  /// No description provided for @ledgerPmMakeAvailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Make funds available'**
  String get ledgerPmMakeAvailableTitle;

  /// No description provided for @ledgerPmMakeAvailableSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Use the funds that arrived for predictions'**
  String get ledgerPmMakeAvailableSubtitle;

  /// No description provided for @ledgerPmMakeAvailableTabNote.
  ///
  /// In en, this message translates to:
  /// **'Some funds arrived and are not usable for predictions yet.'**
  String get ledgerPmMakeAvailableTabNote;

  /// No description provided for @ledgerPmMakeAvailableBody.
  ///
  /// In en, this message translates to:
  /// **'Your bitcoin arrived in your predictions account. One more step converts it into the cash predictions use.'**
  String get ledgerPmMakeAvailableBody;

  /// No description provided for @ledgerPmMakeAvailableApproval.
  ///
  /// In en, this message translates to:
  /// **'Your Ledger asks you to approve once. It shows a code, not the details, so check the amount here first.'**
  String get ledgerPmMakeAvailableApproval;

  /// No description provided for @ledgerPmMakeAvailableAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount to make available'**
  String get ledgerPmMakeAvailableAmountLabel;

  /// No description provided for @ledgerPmMakeAvailableNothing.
  ///
  /// In en, this message translates to:
  /// **'No arrived funds are waiting to be made available.'**
  String get ledgerPmMakeAvailableNothing;

  /// No description provided for @ledgerPmMakeAvailablePending.
  ///
  /// In en, this message translates to:
  /// **'We are still checking this conversion. You do not need to approve it again.'**
  String get ledgerPmMakeAvailablePending;

  /// No description provided for @settlementOpenLedgerAccount.
  ///
  /// In en, this message translates to:
  /// **'Open Ledger account'**
  String get settlementOpenLedgerAccount;

  /// No description provided for @routePausedBody.
  ///
  /// In en, this message translates to:
  /// **'This action is paused for now. Your balances and pending transfers are not affected.'**
  String get routePausedBody;

  /// No description provided for @stepUpBiometricUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Face ID isn\'t available right now. Enter your Kute PIN to continue.'**
  String get stepUpBiometricUnavailable;

  /// No description provided for @stepUpBiometricUnavailableAndroid.
  ///
  /// In en, this message translates to:
  /// **'Your fingerprint isn\'t available right now. Enter your Kute PIN to continue.'**
  String get stepUpBiometricUnavailableAndroid;

  /// No description provided for @stepUpBiometricChanged.
  ///
  /// In en, this message translates to:
  /// **'Face ID changed on this phone. Enter your Kute PIN to continue.'**
  String get stepUpBiometricChanged;

  /// No description provided for @stepUpDetailsChanged.
  ///
  /// In en, this message translates to:
  /// **'The amount, price or destination changed after you confirmed. Check the details and confirm again.'**
  String get stepUpDetailsChanged;

  /// No description provided for @stepUpReviewAgain.
  ///
  /// In en, this message translates to:
  /// **'Review again'**
  String get stepUpReviewAgain;

  /// No description provided for @stepUpReasonSend.
  ///
  /// In en, this message translates to:
  /// **'Confirm sending {amount}'**
  String stepUpReasonSend(String amount);

  /// No description provided for @stepUpReasonBet.
  ///
  /// In en, this message translates to:
  /// **'Confirm a {amount} prediction'**
  String stepUpReasonBet(String amount);

  /// No description provided for @stepUpReasonSell.
  ///
  /// In en, this message translates to:
  /// **'Confirm selling your position'**
  String get stepUpReasonSell;

  /// No description provided for @stepUpReasonOrder.
  ///
  /// In en, this message translates to:
  /// **'Confirm your {market} order'**
  String stepUpReasonOrder(String market);

  /// No description provided for @stepUpReasonDeposit.
  ///
  /// In en, this message translates to:
  /// **'Confirm your deposit of {amount}'**
  String stepUpReasonDeposit(String amount);

  /// No description provided for @stepUpReasonWithdraw.
  ///
  /// In en, this message translates to:
  /// **'Confirm your withdrawal of {amount}'**
  String stepUpReasonWithdraw(String amount);

  /// No description provided for @stepUpReasonRevealSeed.
  ///
  /// In en, this message translates to:
  /// **'Show your recovery phrase'**
  String get stepUpReasonRevealSeed;

  /// No description provided for @stepUpReasonSwitchWallet.
  ///
  /// In en, this message translates to:
  /// **'Switch to {name}'**
  String stepUpReasonSwitchWallet(String name);

  /// No description provided for @stepUpReasonRemoveWallet.
  ///
  /// In en, this message translates to:
  /// **'Remove this wallet'**
  String get stepUpReasonRemoveWallet;

  /// No description provided for @stepUpReasonBiometrics.
  ///
  /// In en, this message translates to:
  /// **'Change biometric unlock'**
  String get stepUpReasonBiometrics;

  /// No description provided for @removeWalletNotBackedUpTitle.
  ///
  /// In en, this message translates to:
  /// **'This wallet isn\'t backed up'**
  String get removeWalletNotBackedUpTitle;

  /// No description provided for @removeWalletNotBackedUpBody.
  ///
  /// In en, this message translates to:
  /// **'If you remove it without your 12 words, you can\'t get it back.'**
  String get removeWalletNotBackedUpBody;

  /// No description provided for @removeWalletBackUpFirst.
  ///
  /// In en, this message translates to:
  /// **'Back up first'**
  String get removeWalletBackUpFirst;

  /// No description provided for @removeWalletAnyway.
  ///
  /// In en, this message translates to:
  /// **'Remove anyway'**
  String get removeWalletAnyway;

  /// No description provided for @pendingIntentExpired.
  ///
  /// In en, this message translates to:
  /// **'Your queued order expired. Confirm it again to place it.'**
  String get pendingIntentExpired;

  /// Step-up prompt reason for placing a Hyperliquid portfolio Builder run with one approval.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Confirm your portfolio order} other{Confirm your {count} portfolio orders}}'**
  String stepUpReasonBuilderOrders(int count);

  /// Portfolio Builder leg row when the one-time approval for the run expired before this leg was placed.
  ///
  /// In en, this message translates to:
  /// **'Your approval expired. Place this order again.'**
  String get builderLegApprovalExpired;

  /// Predictions bet, sell or withdrawal stopped because its one-time approval expired or was already used before anything was sent.
  ///
  /// In en, this message translates to:
  /// **'Your approval expired. Confirm again to continue.'**
  String get stepUpApprovalExpired;

  /// No description provided for @feeUiEstimatedFee.
  ///
  /// In en, this message translates to:
  /// **'Estimated fee'**
  String get feeUiEstimatedFee;

  /// No description provided for @feeUiYouReceiveAtLeast.
  ///
  /// In en, this message translates to:
  /// **'You receive at least'**
  String get feeUiYouReceiveAtLeast;

  /// No description provided for @feeUiShownBeforeYouConfirm.
  ///
  /// In en, this message translates to:
  /// **'Shown before you confirm'**
  String get feeUiShownBeforeYouConfirm;

  /// No description provided for @feeUiIncludedInTheAmountYouReceive.
  ///
  /// In en, this message translates to:
  /// **'Included in the amount you receive'**
  String get feeUiIncludedInTheAmountYouReceive;

  /// No description provided for @feeUiEstimateExactFeesShownBeforeYouConfirm.
  ///
  /// In en, this message translates to:
  /// **'Estimate. The exact fees are shown before you confirm.'**
  String get feeUiEstimateExactFeesShownBeforeYouConfirm;

  /// No description provided for @feeUiTakenFromTheAmountYouSend.
  ///
  /// In en, this message translates to:
  /// **'Taken from the amount you send.'**
  String get feeUiTakenFromTheAmountYouSend;

  /// Fee row label with the Kute rate, for example 0.50%.
  ///
  /// In en, this message translates to:
  /// **'Kute fee ({rate})'**
  String feeUiKuteFeeWithRate(String rate);

  /// No description provided for @feeUiFriendDiscountIncluded.
  ///
  /// In en, this message translates to:
  /// **'Includes your {discount} friend discount.'**
  String feeUiFriendDiscountIncluded(String discount);

  /// No description provided for @feeUiUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get feeUiUnavailable;

  /// No description provided for @feeUiEnterAnAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount'**
  String get feeUiEnterAnAmount;

  /// No description provided for @feeUiCalculating.
  ///
  /// In en, this message translates to:
  /// **'Calculating…'**
  String get feeUiCalculating;

  /// No description provided for @feeUiUnavailableRetry.
  ///
  /// In en, this message translates to:
  /// **'Unavailable · Retry'**
  String get feeUiUnavailableRetry;

  /// No description provided for @feeUiTotalUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Total unavailable'**
  String get feeUiTotalUnavailable;

  /// No description provided for @feeUiExchangeFeeEstimate.
  ///
  /// In en, this message translates to:
  /// **'Exchange fee estimate'**
  String get feeUiExchangeFeeEstimate;

  /// No description provided for @feeUiKuteFee.
  ///
  /// In en, this message translates to:
  /// **'Kute fee'**
  String get feeUiKuteFee;

  /// No description provided for @feeUiPolymarketFee.
  ///
  /// In en, this message translates to:
  /// **'Polymarket fee'**
  String get feeUiPolymarketFee;

  /// No description provided for @feeUiEstimatedProceedsAfterFees.
  ///
  /// In en, this message translates to:
  /// **'Estimated proceeds after fees'**
  String get feeUiEstimatedProceedsAfterFees;

  /// No description provided for @feeUiConversionFeeEstimate.
  ///
  /// In en, this message translates to:
  /// **'Conversion fee estimate'**
  String get feeUiConversionFeeEstimate;

  /// No description provided for @feeUiBridgeWithdrawalFee.
  ///
  /// In en, this message translates to:
  /// **'Bridge withdrawal fee'**
  String get feeUiBridgeWithdrawalFee;

  /// No description provided for @feeUiNetworkFee.
  ///
  /// In en, this message translates to:
  /// **'Network fee'**
  String get feeUiNetworkFee;

  /// No description provided for @feeUiBitcoinNetworkFee.
  ///
  /// In en, this message translates to:
  /// **'Bitcoin network fee'**
  String get feeUiBitcoinNetworkFee;

  /// No description provided for @feeUiShownOnLedgerBeforeSigning.
  ///
  /// In en, this message translates to:
  /// **'Shown on Ledger before signing'**
  String get feeUiShownOnLedgerBeforeSigning;

  /// No description provided for @feeUiCoveredByRelayer.
  ///
  /// In en, this message translates to:
  /// **'Covered by relayer'**
  String get feeUiCoveredByRelayer;

  /// No description provided for @feeUiPaidFee.
  ///
  /// In en, this message translates to:
  /// **'Paid fee'**
  String get feeUiPaidFee;

  /// No description provided for @feeUiFeeRebate.
  ///
  /// In en, this message translates to:
  /// **'Fee rebate'**
  String get feeUiFeeRebate;

  /// No description provided for @feeUiPaidTradingFee.
  ///
  /// In en, this message translates to:
  /// **'Paid trading fee'**
  String get feeUiPaidTradingFee;

  /// No description provided for @feeUiNotReportedInActivity.
  ///
  /// In en, this message translates to:
  /// **'Not reported in activity'**
  String get feeUiNotReportedInActivity;

  /// No description provided for @feeUiProviderQuote.
  ///
  /// In en, this message translates to:
  /// **'Provider quote'**
  String get feeUiProviderQuote;

  /// No description provided for @feeUiEntryHistoryUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Entry history unavailable'**
  String get feeUiEntryHistoryUnavailable;

  /// No description provided for @feeUiEntryCapitalUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Entry capital unavailable'**
  String get feeUiEntryCapitalUnavailable;

  /// No description provided for @feeUiAvailableAfterSelling.
  ///
  /// In en, this message translates to:
  /// **'Available after selling'**
  String get feeUiAvailableAfterSelling;

  /// No description provided for @feeUiVsHoldingBitcoin.
  ///
  /// In en, this message translates to:
  /// **'vs holding Bitcoin'**
  String get feeUiVsHoldingBitcoin;

  /// No description provided for @feeUiPositionVsHoldingBitcoin.
  ///
  /// In en, this message translates to:
  /// **'Position vs holding Bitcoin'**
  String get feeUiPositionVsHoldingBitcoin;

  /// No description provided for @feeUiEstimatedDailyBitcoinPricesBeforeFees.
  ///
  /// In en, this message translates to:
  /// **'Estimated · daily Bitcoin prices · before fees'**
  String get feeUiEstimatedDailyBitcoinPricesBeforeFees;

  /// No description provided for @feeUiCurrentPositionDailyEntryBitcoinPricesBeforeFees.
  ///
  /// In en, this message translates to:
  /// **'Current position · daily entry Bitcoin prices · before fees'**
  String get feeUiCurrentPositionDailyEntryBitcoinPricesBeforeFees;

  /// No description provided for @feeUiAheadOfHoldingBitcoin.
  ///
  /// In en, this message translates to:
  /// **'Ahead of holding Bitcoin.'**
  String get feeUiAheadOfHoldingBitcoin;

  /// No description provided for @feeUiBehindHoldingBitcoin.
  ///
  /// In en, this message translates to:
  /// **'Behind holding Bitcoin.'**
  String get feeUiBehindHoldingBitcoin;

  /// No description provided for @feeUiIncludedInTheConversionNetworkFeesAndExchangeRateSpreadMayAlsoApply.
  ///
  /// In en, this message translates to:
  /// **'Included in the conversion. Network fees and exchange-rate spread may also apply.'**
  String
      get feeUiIncludedInTheConversionNetworkFeesAndExchangeRateSpreadMayAlsoApply;

  /// No description provided for @feeUiIfFilledAsATakerMakerFeesMayBeLower.
  ///
  /// In en, this message translates to:
  /// **'If filled as a taker. Maker fees may be lower.'**
  String get feeUiIfFilledAsATakerMakerFeesMayBeLower;

  /// No description provided for @feeUiFinalFeeDependsOnTheFillPrice.
  ///
  /// In en, this message translates to:
  /// **'Final fee depends on the fill price.'**
  String get feeUiFinalFeeDependsOnTheFillPrice;

  /// No description provided for @feeUiOnFilledTradeValueFinalFeesMayVaryRebatesAreNotDeducted.
  ///
  /// In en, this message translates to:
  /// **'On filled trade value. Final fees may vary; rebates are not deducted.'**
  String get feeUiOnFilledTradeValueFinalFeesMayVaryRebatesAreNotDeducted;

  /// No description provided for @feeUiVenueFeeVariesByMarketKuteFeeShownBelow.
  ///
  /// In en, this message translates to:
  /// **'Venue fee varies by market. Kute fee shown below.'**
  String get feeUiVenueFeeVariesByMarketKuteFeeShownBelow;

  /// No description provided for @feeUiIncludesAnyKuteBuilderFee.
  ///
  /// In en, this message translates to:
  /// **'Includes any Kute builder fee.'**
  String get feeUiIncludesAnyKuteBuilderFee;

  /// No description provided for @feeUiTransferFee.
  ///
  /// In en, this message translates to:
  /// **'Transfer fee'**
  String get feeUiTransferFee;

  /// No description provided for @feeUiNotQuotedByVenue.
  ///
  /// In en, this message translates to:
  /// **'Not quoted by venue'**
  String get feeUiNotQuotedByVenue;

  /// No description provided for @coinLabelHint.
  ///
  /// In en, this message translates to:
  /// **'Give this a name'**
  String get coinLabelHint;

  /// No description provided for @coinBlockHeight.
  ///
  /// In en, this message translates to:
  /// **'Block height'**
  String get coinBlockHeight;

  /// No description provided for @coinsEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Coins show up here once this wallet has synced.'**
  String get coinsEmptyHint;

  /// No description provided for @coinLabelsLocal.
  ///
  /// In en, this message translates to:
  /// **'Labels stay on this device. Your recovery phrase does not restore them.'**
  String get coinLabelsLocal;

  /// No description provided for @coinLabelInheritedHint.
  ///
  /// In en, this message translates to:
  /// **'Leave blank to use the transaction label.'**
  String get coinLabelInheritedHint;

  /// No description provided for @coinLabelSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the label. Please try again.'**
  String get coinLabelSaveFailed;

  /// No description provided for @coinAddTransactionLabel.
  ///
  /// In en, this message translates to:
  /// **'Label transaction'**
  String get coinAddTransactionLabel;

  /// No description provided for @coinTransactionLabel.
  ///
  /// In en, this message translates to:
  /// **'Transaction label'**
  String get coinTransactionLabel;

  /// No description provided for @coinDetails.
  ///
  /// In en, this message translates to:
  /// **'Coin details'**
  String get coinDetails;

  /// No description provided for @coinAddLabel.
  ///
  /// In en, this message translates to:
  /// **'Label coin'**
  String get coinAddLabel;

  /// No description provided for @coinLabel.
  ///
  /// In en, this message translates to:
  /// **'Coin label'**
  String get coinLabel;

  /// No description provided for @coinOutput.
  ///
  /// In en, this message translates to:
  /// **'Output'**
  String get coinOutput;

  /// No description provided for @coinSelection.
  ///
  /// In en, this message translates to:
  /// **'Coin selection'**
  String get coinSelection;

  /// No description provided for @coinSelectionAutomatic.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get coinSelectionAutomatic;

  /// No description provided for @coinSelectionHelp.
  ///
  /// In en, this message translates to:
  /// **'Choose the coins to spend. Leave all unselected for automatic selection.'**
  String get coinSelectionHelp;

  /// No description provided for @coinSelectionInsufficient.
  ///
  /// In en, this message translates to:
  /// **'Selected coins must cover the payment and network fee.'**
  String get coinSelectionInsufficient;

  /// No description provided for @feeUiAddFundsToContinue.
  ///
  /// In en, this message translates to:
  /// **'Add funds to continue'**
  String get feeUiAddFundsToContinue;

  /// No description provided for @feeUiPriceUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Price unavailable'**
  String get feeUiPriceUnavailable;

  /// No description provided for @feeUiEstimateUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Estimate unavailable'**
  String get feeUiEstimateUnavailable;

  /// No description provided for @feeUiVariesByMarket.
  ///
  /// In en, this message translates to:
  /// **'Varies by market'**
  String get feeUiVariesByMarket;

  /// No description provided for @feeUiAvailableAfterAccountSetup.
  ///
  /// In en, this message translates to:
  /// **'Available after account setup'**
  String get feeUiAvailableAfterAccountSetup;

  /// No description provided for @feeUiChooseALargerAmount.
  ///
  /// In en, this message translates to:
  /// **'Choose a larger amount'**
  String get feeUiChooseALargerAmount;

  /// No description provided for @feeUiShownInCashApp.
  ///
  /// In en, this message translates to:
  /// **'Shown in Cash App'**
  String get feeUiShownInCashApp;

  /// No description provided for @feeUiInsufficientBalance.
  ///
  /// In en, this message translates to:
  /// **'Insufficient balance'**
  String get feeUiInsufficientBalance;

  /// No description provided for @feeUiUpdatingBalance.
  ///
  /// In en, this message translates to:
  /// **'Updating balance'**
  String get feeUiUpdatingBalance;

  /// No description provided for @feeUiBalanceUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Balance unavailable'**
  String get feeUiBalanceUnavailable;

  /// No description provided for @walletImportedConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Wallet imported'**
  String get walletImportedConfirmation;

  /// No description provided for @errorCopyGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errorCopyGeneric;

  /// No description provided for @errorCopyOffline.
  ///
  /// In en, this message translates to:
  /// **'You seem to be offline. Check your connection and try again.'**
  String get errorCopyOffline;

  /// No description provided for @errorCopyTimeout.
  ///
  /// In en, this message translates to:
  /// **'That took too long. Please try again.'**
  String get errorCopyTimeout;

  /// No description provided for @errorCopyLocked.
  ///
  /// In en, this message translates to:
  /// **'Unlock Kute first, then try again.'**
  String get errorCopyLocked;

  /// No description provided for @errorCopyBusy.
  ///
  /// In en, this message translates to:
  /// **'Your wallet is still syncing. Try again in a moment.'**
  String get errorCopyBusy;

  /// No description provided for @errorCopyInsufficientFunds.
  ///
  /// In en, this message translates to:
  /// **'Not enough funds to cover this amount and the network fee.'**
  String get errorCopyInsufficientFunds;

  /// No description provided for @errorCopyInvalidInput.
  ///
  /// In en, this message translates to:
  /// **'Check what you entered and try again.'**
  String get errorCopyInvalidInput;

  /// No description provided for @sendAmountUnitTitle.
  ///
  /// In en, this message translates to:
  /// **'Amount in'**
  String get sendAmountUnitTitle;

  /// No description provided for @sendAmountUnitSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose the unit you want to type the amount in.'**
  String get sendAmountUnitSubtitle;

  /// No description provided for @sendUnitSats.
  ///
  /// In en, this message translates to:
  /// **'Bitcoin, in sats'**
  String get sendUnitSats;

  /// No description provided for @sendUnitBtc.
  ///
  /// In en, this message translates to:
  /// **'Bitcoin'**
  String get sendUnitBtc;

  /// No description provided for @currencyNameUsd.
  ///
  /// In en, this message translates to:
  /// **'US dollar'**
  String get currencyNameUsd;

  /// No description provided for @currencyNameEur.
  ///
  /// In en, this message translates to:
  /// **'Euro'**
  String get currencyNameEur;

  /// No description provided for @currencyNameBrl.
  ///
  /// In en, this message translates to:
  /// **'Brazilian real'**
  String get currencyNameBrl;

  /// No description provided for @currencyNameGbp.
  ///
  /// In en, this message translates to:
  /// **'British pound'**
  String get currencyNameGbp;

  /// No description provided for @currencyNameChf.
  ///
  /// In en, this message translates to:
  /// **'Swiss franc'**
  String get currencyNameChf;

  /// No description provided for @chartToolTrendLine.
  ///
  /// In en, this message translates to:
  /// **'Trend line'**
  String get chartToolTrendLine;

  /// No description provided for @chartToolLevel.
  ///
  /// In en, this message translates to:
  /// **'Horizontal level'**
  String get chartToolLevel;

  /// No description provided for @chartToolRay.
  ///
  /// In en, this message translates to:
  /// **'Ray'**
  String get chartToolRay;

  /// No description provided for @chartToolRectangle.
  ///
  /// In en, this message translates to:
  /// **'Rectangle'**
  String get chartToolRectangle;

  /// No description provided for @chartToolFibonacci.
  ///
  /// In en, this message translates to:
  /// **'Fibonacci retracement'**
  String get chartToolFibonacci;

  /// No description provided for @chartToolText.
  ///
  /// In en, this message translates to:
  /// **'Text note'**
  String get chartToolText;

  /// No description provided for @chartToolHorizontalRay.
  ///
  /// In en, this message translates to:
  /// **'Horizontal ray'**
  String get chartToolHorizontalRay;

  /// No description provided for @chartToolVerticalLine.
  ///
  /// In en, this message translates to:
  /// **'Vertical line'**
  String get chartToolVerticalLine;

  /// No description provided for @chartToolExtendedLine.
  ///
  /// In en, this message translates to:
  /// **'Extended line'**
  String get chartToolExtendedLine;

  /// No description provided for @chartToolParallelChannel.
  ///
  /// In en, this message translates to:
  /// **'Parallel channel'**
  String get chartToolParallelChannel;

  /// No description provided for @chartToolLongPosition.
  ///
  /// In en, this message translates to:
  /// **'Long position'**
  String get chartToolLongPosition;

  /// No description provided for @chartToolShortPosition.
  ///
  /// In en, this message translates to:
  /// **'Short position'**
  String get chartToolShortPosition;

  /// No description provided for @chartToolPriceRange.
  ///
  /// In en, this message translates to:
  /// **'Price range'**
  String get chartToolPriceRange;

  /// No description provided for @chartToolDateRange.
  ///
  /// In en, this message translates to:
  /// **'Date range'**
  String get chartToolDateRange;

  /// No description provided for @chartToolDateAndPriceRange.
  ///
  /// In en, this message translates to:
  /// **'Date and price range'**
  String get chartToolDateAndPriceRange;

  /// No description provided for @chartToolsButton.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get chartToolsButton;

  /// No description provided for @chartStyleTitle.
  ///
  /// In en, this message translates to:
  /// **'Chart style'**
  String get chartStyleTitle;

  /// Option card under a Hyperliquid chart (market screen, beside About; position screen, beside Details) that opens the chart in its editing mode: drawing tools and indicators.
  ///
  /// In en, this message translates to:
  /// **'Advanced chart'**
  String get hlAdvancedChart;

  /// Option card under an Investing chart (market and position screens): the line under 'Advanced chart', what that mode has. Short, one line.
  ///
  /// In en, this message translates to:
  /// **'Drawings and indicators'**
  String get optionAdvancedChartSub;

  /// Option card under an Investing market's chart: the line under 'About Bitcoin', what its sheet holds. Short, one line.
  ///
  /// In en, this message translates to:
  /// **'Stats and order book'**
  String get optionAboutMarketSub;

  /// Option card on an Investing position screen: the line under 'Add margin'; adding margin moves the liquidation price further away. Short, one line.
  ///
  /// In en, this message translates to:
  /// **'Further from liquidation'**
  String get optionAddMarginSub;

  /// Option card on an Investing position screen: the line under 'Details', what its sheet holds (position size, entry price, funding). Short, one line.
  ///
  /// In en, this message translates to:
  /// **'Size, entry and funding'**
  String get optionPositionDetailsSub;

  /// Option card under a Predictions market's chart: the line under 'Rules and resolution' when the market is still open. {date} is a short date, e.g. 'Nov 5'. Short, one line.
  ///
  /// In en, this message translates to:
  /// **'Ends {date}'**
  String optionEndsOn(String date);

  /// Option card under a Predictions market's chart: the line under 'Rules and resolution' once the market has ended. {date} is a short date, e.g. 'Nov 5'. Short, one line.
  ///
  /// In en, this message translates to:
  /// **'Ended {date}'**
  String optionEndedOn(String date);

  /// Option card on Predictions screens: the line under 'Rules and resolution' (no end date known) and under 'Closing conditions' on a position. Short, one line.
  ///
  /// In en, this message translates to:
  /// **'How it resolves'**
  String get optionHowItResolves;

  /// Option card on a Predictions position screen: the line under 'View market' (the market's screen, with its chart and the chances). Short, one line.
  ///
  /// In en, this message translates to:
  /// **'Chart and odds'**
  String get optionViewMarketSub;

  /// Option card on a Predictions position screen: the line under 'Details', what its sheet holds (shares, the price paid). Short, one line.
  ///
  /// In en, this message translates to:
  /// **'Shares and price paid'**
  String get optionPredictionDetailsSub;

  /// Option card on a Predictions position screen: the line under 'Protect it', which opens a limit sell at a price the user picks. Short, one line.
  ///
  /// In en, this message translates to:
  /// **'Sell at your price'**
  String get optionProtectSellSub;

  /// No description provided for @chartStyleCandles.
  ///
  /// In en, this message translates to:
  /// **'Candles'**
  String get chartStyleCandles;

  /// No description provided for @chartStyleHollow.
  ///
  /// In en, this message translates to:
  /// **'Hollow candles'**
  String get chartStyleHollow;

  /// No description provided for @chartStyleBars.
  ///
  /// In en, this message translates to:
  /// **'Bars'**
  String get chartStyleBars;

  /// No description provided for @chartStyleHeikinAshi.
  ///
  /// In en, this message translates to:
  /// **'Heikin Ashi'**
  String get chartStyleHeikinAshi;

  /// No description provided for @chartStyleLine.
  ///
  /// In en, this message translates to:
  /// **'Line'**
  String get chartStyleLine;

  /// No description provided for @chartStyleArea.
  ///
  /// In en, this message translates to:
  /// **'Area'**
  String get chartStyleArea;

  /// No description provided for @chartStyleBaseline.
  ///
  /// In en, this message translates to:
  /// **'Baseline'**
  String get chartStyleBaseline;

  /// No description provided for @chartToolGroupLines.
  ///
  /// In en, this message translates to:
  /// **'Lines'**
  String get chartToolGroupLines;

  /// No description provided for @chartToolGroupShapes.
  ///
  /// In en, this message translates to:
  /// **'Shapes'**
  String get chartToolGroupShapes;

  /// No description provided for @chartToolGroupPositions.
  ///
  /// In en, this message translates to:
  /// **'Positions'**
  String get chartToolGroupPositions;

  /// No description provided for @chartToolGroupMeasure.
  ///
  /// In en, this message translates to:
  /// **'Measure'**
  String get chartToolGroupMeasure;

  /// No description provided for @chartToolGroupNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get chartToolGroupNotes;

  /// No description provided for @chartHintTapToPlace.
  ///
  /// In en, this message translates to:
  /// **'Tap the chart to place: {tool}'**
  String chartHintTapToPlace(String tool);

  /// No description provided for @chartHintDragToPlace.
  ///
  /// In en, this message translates to:
  /// **'Drag on the chart to draw: {tool}'**
  String chartHintDragToPlace(String tool);

  /// No description provided for @chartHintAdjust.
  ///
  /// In en, this message translates to:
  /// **'Drag a handle to adjust, drag the line to move it.'**
  String get chartHintAdjust;

  /// No description provided for @chartHintPickTool.
  ///
  /// In en, this message translates to:
  /// **'Pick a tool, or tap a drawing to edit it.'**
  String get chartHintPickTool;

  /// No description provided for @chartMoveOrderTitle.
  ///
  /// In en, this message translates to:
  /// **'Move order'**
  String get chartMoveOrderTitle;

  /// No description provided for @chartMoveOrderCta.
  ///
  /// In en, this message translates to:
  /// **'Move order'**
  String get chartMoveOrderCta;

  /// No description provided for @chartOrderMoved.
  ///
  /// In en, this message translates to:
  /// **'Order moved to {price}'**
  String chartOrderMoved(String price);

  /// No description provided for @chartOrderMoveFailed.
  ///
  /// In en, this message translates to:
  /// **'The order could not be moved. It is still where it was.'**
  String get chartOrderMoveFailed;

  /// No description provided for @chartUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get chartUndo;

  /// No description provided for @chartRedo.
  ///
  /// In en, this message translates to:
  /// **'Redo'**
  String get chartRedo;

  /// No description provided for @chartDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete drawing'**
  String get chartDelete;

  /// No description provided for @chartMagnet.
  ///
  /// In en, this message translates to:
  /// **'Snap to candle prices'**
  String get chartMagnet;

  /// No description provided for @chartNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Add a note to this chart'**
  String get chartNoteHint;

  /// No description provided for @chartEditNote.
  ///
  /// In en, this message translates to:
  /// **'Edit note'**
  String get chartEditNote;

  /// No description provided for @chartNeutralColor.
  ///
  /// In en, this message translates to:
  /// **'Neutral color'**
  String get chartNeutralColor;

  /// No description provided for @chartUpColor.
  ///
  /// In en, this message translates to:
  /// **'Green'**
  String get chartUpColor;

  /// No description provided for @chartDownColor.
  ///
  /// In en, this message translates to:
  /// **'Red'**
  String get chartDownColor;

  /// No description provided for @chartHighlightColor.
  ///
  /// In en, this message translates to:
  /// **'Amber'**
  String get chartHighlightColor;

  /// No description provided for @chartVolume.
  ///
  /// In en, this message translates to:
  /// **'Volume'**
  String get chartVolume;

  /// No description provided for @chartLogScale.
  ///
  /// In en, this message translates to:
  /// **'Log scale'**
  String get chartLogScale;

  /// No description provided for @chartVwapWindow.
  ///
  /// In en, this message translates to:
  /// **'VWAP across the displayed candles'**
  String get chartVwapWindow;

  /// No description provided for @chartIndicators.
  ///
  /// In en, this message translates to:
  /// **'Indicators'**
  String get chartIndicators;

  /// No description provided for @chartInterval.
  ///
  /// In en, this message translates to:
  /// **'Interval'**
  String get chartInterval;

  /// Advanced chart Interval sheet: what one bar of the 1m interval spans (under the big "1m").
  ///
  /// In en, this message translates to:
  /// **'1 minute'**
  String get chartIntervalMinute;

  /// Advanced chart Interval sheet: what the 1m interval is good for (one short line, its chart opens on the last ~2 hours).
  ///
  /// In en, this message translates to:
  /// **'Live moves'**
  String get chartIntervalMinuteHint;

  /// Advanced chart Interval sheet: what one bar of the 5m interval spans (under the big "5m").
  ///
  /// In en, this message translates to:
  /// **'5 minutes'**
  String get chartIntervalFiveMinutes;

  /// Advanced chart Interval sheet: what the 5m interval is good for (one short line, its chart opens on the last ~8 hours).
  ///
  /// In en, this message translates to:
  /// **'Today\'s swings'**
  String get chartIntervalFiveMinutesHint;

  /// Advanced chart Interval sheet: what one bar of the 15m interval spans (under the big "15m").
  ///
  /// In en, this message translates to:
  /// **'15 minutes'**
  String get chartIntervalFifteenMinutes;

  /// Advanced chart Interval sheet: what the 15m interval is good for (one short line, its chart opens on the last ~25 hours).
  ///
  /// In en, this message translates to:
  /// **'The last day'**
  String get chartIntervalFifteenMinutesHint;

  /// Advanced chart Interval sheet: what one bar of the 1h interval spans (under the big "1h").
  ///
  /// In en, this message translates to:
  /// **'1 hour'**
  String get chartIntervalHour;

  /// Advanced chart Interval sheet: what the 1h interval is good for (one short line, its chart opens on the last ~4 days).
  ///
  /// In en, this message translates to:
  /// **'The last few days'**
  String get chartIntervalHourHint;

  /// Advanced chart Interval sheet: what one bar of the 4h interval spans (under the big "4h").
  ///
  /// In en, this message translates to:
  /// **'4 hours'**
  String get chartIntervalFourHours;

  /// Advanced chart Interval sheet: what the 4h interval is good for (one short line, its chart opens on the last ~2 weeks).
  ///
  /// In en, this message translates to:
  /// **'The last few weeks'**
  String get chartIntervalFourHoursHint;

  /// Advanced chart Interval sheet: what one bar of the 1D interval spans (under the big "1D").
  ///
  /// In en, this message translates to:
  /// **'1 day'**
  String get chartIntervalDay;

  /// Advanced chart Interval sheet: what the 1D interval is good for (one short line, its chart opens on the last ~3 months).
  ///
  /// In en, this message translates to:
  /// **'The last months'**
  String get chartIntervalDayHint;

  /// Advanced chart Interval sheet: what one bar of the 1W interval spans (under the big "1W").
  ///
  /// In en, this message translates to:
  /// **'1 week'**
  String get chartIntervalWeek;

  /// Advanced chart Interval sheet: what the 1W interval is good for (one short line, its chart opens on the last ~2 years).
  ///
  /// In en, this message translates to:
  /// **'The long run'**
  String get chartIntervalWeekHint;

  /// No description provided for @chartSelectTool.
  ///
  /// In en, this message translates to:
  /// **'Select and edit drawings'**
  String get chartSelectTool;

  /// No description provided for @chartStopDrawing.
  ///
  /// In en, this message translates to:
  /// **'Stop drawing'**
  String get chartStopDrawing;

  /// No description provided for @chartRemoveAllTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove all drawings'**
  String get chartRemoveAllTitle;

  /// No description provided for @chartRemoveAllBody.
  ///
  /// In en, this message translates to:
  /// **'Every drawing on this chart is removed. Undo brings them back while the chart stays open.'**
  String get chartRemoveAllBody;

  /// No description provided for @chartRemoveAllCta.
  ///
  /// In en, this message translates to:
  /// **'Remove all'**
  String get chartRemoveAllCta;

  /// Earn and portfolio presentation copy.
  ///
  /// In en, this message translates to:
  /// **'Performance unavailable'**
  String get portfolioPerformanceUnavailable;

  /// Predictions statistics tile: realized profit or loss over the selected range (sold, claimed or resolved predictions).
  ///
  /// In en, this message translates to:
  /// **'Realized profits'**
  String get portfolioStatRealized;

  /// Predictions statistics tile: total amount put on the predictions made in the selected range.
  ///
  /// In en, this message translates to:
  /// **'Amount predicted'**
  String get portfolioStatAmountPredicted;

  /// Predictions statistics tile: number of predictions made in the selected range.
  ///
  /// In en, this message translates to:
  /// **'Predictions'**
  String get portfolioStatCount;

  /// Earn and portfolio presentation copy.
  ///
  /// In en, this message translates to:
  /// **'{shares} shares at {price}'**
  String portfolioPredictionEntry(String shares, String price);

  /// No description provided for @ledgerBetReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Review prediction'**
  String get ledgerBetReviewTitle;

  /// No description provided for @ledgerBetMaxSpend.
  ///
  /// In en, this message translates to:
  /// **'Maximum spend'**
  String get ledgerBetMaxSpend;

  /// No description provided for @ledgerBetMinShares.
  ///
  /// In en, this message translates to:
  /// **'Minimum shares before fees'**
  String get ledgerBetMinShares;

  /// No description provided for @ledgerBetWorstPrice.
  ///
  /// In en, this message translates to:
  /// **'Maximum price'**
  String get ledgerBetWorstPrice;

  /// No description provided for @ledgerBetVerifyCash.
  ///
  /// In en, this message translates to:
  /// **'Connect Ledger to verify your Predictions balance and open orders.'**
  String get ledgerBetVerifyCash;

  /// No description provided for @ledgerBetCashUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Your Predictions balance and open orders could not be verified. Try again.'**
  String get ledgerBetCashUnavailable;

  /// No description provided for @ledgerBetInsufficientCash.
  ///
  /// In en, this message translates to:
  /// **'This prediction exceeds your available cash. Deposit or make arrived funds available first.'**
  String get ledgerBetInsufficientCash;

  /// No description provided for @ledgerBetPending.
  ///
  /// In en, this message translates to:
  /// **'A previous prediction is still being confirmed. Check its status before placing another.'**
  String get ledgerBetPending;

  /// No description provided for @ledgerBetSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Prediction submitted'**
  String get ledgerBetSubmitted;

  /// No description provided for @ledgerBetDetailsChanged.
  ///
  /// In en, this message translates to:
  /// **'The market or account details changed. Review the prediction again.'**
  String get ledgerBetDetailsChanged;

  /// No description provided for @ledgerBetUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This Ledger account cannot place predictions yet.'**
  String get ledgerBetUnavailable;

  /// No description provided for @ledgerBetCheckStatus.
  ///
  /// In en, this message translates to:
  /// **'Check prediction status'**
  String get ledgerBetCheckStatus;

  /// No description provided for @chartPriceDelayed.
  ///
  /// In en, this message translates to:
  /// **'Price delayed'**
  String get chartPriceDelayed;

  /// No description provided for @chartMaxLeverage.
  ///
  /// In en, this message translates to:
  /// **'Maximum leverage'**
  String get chartMaxLeverage;

  /// No description provided for @chartInstrument.
  ///
  /// In en, this message translates to:
  /// **'Instrument'**
  String get chartInstrument;

  /// No description provided for @chartYourInvestment.
  ///
  /// In en, this message translates to:
  /// **'Your investment'**
  String get chartYourInvestment;

  /// No description provided for @chartBoughtAt.
  ///
  /// In en, this message translates to:
  /// **'Bought at'**
  String get chartBoughtAt;

  /// No description provided for @chartSoldAt.
  ///
  /// In en, this message translates to:
  /// **'Sold at'**
  String get chartSoldAt;

  /// No description provided for @chartManage.
  ///
  /// In en, this message translates to:
  /// **'Manage'**
  String get chartManage;

  /// No description provided for @chartPositionSize.
  ///
  /// In en, this message translates to:
  /// **'Position size'**
  String get chartPositionSize;

  /// No description provided for @chartLeverage.
  ///
  /// In en, this message translates to:
  /// **'Leverage'**
  String get chartLeverage;

  /// No description provided for @chartLiquidationPrice.
  ///
  /// In en, this message translates to:
  /// **'Liquidation price'**
  String get chartLiquidationPrice;

  /// No description provided for @chartYouHold.
  ///
  /// In en, this message translates to:
  /// **'You hold'**
  String get chartYouHold;

  /// Predictions open-position speedometer, while the user drags the needle to explore: small line above the hypothetical chance ('If No reaches' / '72%'). {side} is the held outcome (Yes, No, a candidate, a team).
  ///
  /// In en, this message translates to:
  /// **'If {side} reaches'**
  String polyPosIfReaches(String side);

  /// Predictions open-position screen: label of the tile with what the position is worth at the live price.
  ///
  /// In en, this message translates to:
  /// **'Worth now'**
  String get polyPosWorthNow;

  /// Predictions open-position screen, while the user drags the speedometer needle: label of the tile with what the position would be worth at the hypothetical chance.
  ///
  /// In en, this message translates to:
  /// **'Worth then'**
  String get polyPosWorthThen;

  /// Predictions open-position screen: 'Now' — the tile with the live value while exploring, and the right end of the journey chart's time axis.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get polyPosNow;

  /// Predictions open-position screen: label of the tile with the payout if the held side wins. {side} is the held outcome (Yes, No, a candidate, a team).
  ///
  /// In en, this message translates to:
  /// **'If {side} wins'**
  String polyPosIfWins(String side);

  /// Predictions open-position screen: quiet button shown after the user drags the speedometer needle; opens a limit sell at that chance. {percent} is the chance without the percent sign.
  ///
  /// In en, this message translates to:
  /// **'Set a sell at {percent}%'**
  String polyPosSetSellAt(String percent);

  /// Predictions open-position screen: quiet second line under the result ('▲ $9.40 · +247%'). {price} is the average price paid in cents, e.g. 'since you bought at 19¢'. Lowercase.
  ///
  /// In en, this message translates to:
  /// **'since you bought at {price}'**
  String polyPosSinceBoughtAt(String price);

  /// Predictions open-position screen: quiet hint under the result line, shown until the user first drags the dial's needle (the needle sets a hypothetical chance and the tiles show what the position would be worth then). Short; 'it' is the position.
  ///
  /// In en, this message translates to:
  /// **'Drag the needle to see what it\'d be worth'**
  String get polyPosDragHint;

  /// Predictions open-position screen: small line under the profit at the top left, e.g. '+31% since 36¢'. {percent} is the signed change in percent ('+31%', '-0.3%'), {price} the average price paid in cents. Short.
  ///
  /// In en, this message translates to:
  /// **'{percent} since {price}'**
  String polyPosChangeSince(String percent, String price);

  /// Predictions open-position screen: small label at the left of the chart's dashed line at the user's average price, e.g. 'Your avg 19¢'. {price} is in cents; abbreviate 'average' as is natural.
  ///
  /// In en, this message translates to:
  /// **'Your avg {price}'**
  String polyPosYourAvg(String price);

  /// No description provided for @chartNoData.
  ///
  /// In en, this message translates to:
  /// **'No chart data'**
  String get chartNoData;

  /// No description provided for @ledgerBetPrepared.
  ///
  /// In en, this message translates to:
  /// **'Spending enabled. Review your prediction to continue.'**
  String get ledgerBetPrepared;

  /// No description provided for @moveAddPredictions.
  ///
  /// In en, this message translates to:
  /// **'Add to Predictions'**
  String get moveAddPredictions;

  /// No description provided for @moveAddInvesting.
  ///
  /// In en, this message translates to:
  /// **'Add to Investing'**
  String get moveAddInvesting;

  /// No description provided for @moveWithdrawPredictions.
  ///
  /// In en, this message translates to:
  /// **'Withdraw from Predictions'**
  String get moveWithdrawPredictions;

  /// No description provided for @moveWithdrawInvesting.
  ///
  /// In en, this message translates to:
  /// **'Withdraw from Investing'**
  String get moveWithdrawInvesting;

  /// No description provided for @moveBuyBitcoin.
  ///
  /// In en, this message translates to:
  /// **'Buy bitcoin'**
  String get moveBuyBitcoin;

  /// The ONE label for the door that funds the dollar balance (the Investments balance): the button on the Investments screen, the Move sheet title, and the payment method's second line. Shown beside the Investments arrow, the Home deposit button's icon.
  ///
  /// In en, this message translates to:
  /// **'Dollars deposit'**
  String get dollarDeposit;

  /// The other side of dollarDeposit: money leaving the dollar balance. Same mark.
  ///
  /// In en, this message translates to:
  /// **'Dollar withdrawal'**
  String get dollarWithdrawal;

  /// No description provided for @moveSellBitcoin.
  ///
  /// In en, this message translates to:
  /// **'Sell bitcoin'**
  String get moveSellBitcoin;

  /// No description provided for @moveTransfer.
  ///
  /// In en, this message translates to:
  /// **'Move money'**
  String get moveTransfer;

  /// The Move money button's verb, before the amount ("Move $50"): money between the person's own accounts (Bitcoin, Dollars, Investing, Predictions). Never "Buy": buying is only for money from outside (Cash App, a card, a bank).
  ///
  /// In en, this message translates to:
  /// **'Move'**
  String get moveVerb;

  /// Activity: the button that finishes a move of Dollars into Bitcoin waiting on the person (the money is in Dollars; one tap moves it into Bitcoin). Bitcoin is the account name.
  ///
  /// In en, this message translates to:
  /// **'Move to Bitcoin'**
  String get moveToBitcoin;

  /// No description provided for @moveAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get moveAdd;

  /// No description provided for @moveWithdraw.
  ///
  /// In en, this message translates to:
  /// **'Withdraw'**
  String get moveWithdraw;

  /// No description provided for @moveBuy.
  ///
  /// In en, this message translates to:
  /// **'Buy'**
  String get moveBuy;

  /// No description provided for @moveSell.
  ///
  /// In en, this message translates to:
  /// **'Sell'**
  String get moveSell;

  /// No description provided for @moveFailure.
  ///
  /// In en, this message translates to:
  /// **'The move could not be completed. Check its status before trying again.'**
  String get moveFailure;

  /// No description provided for @moveInvestingBalance.
  ///
  /// In en, this message translates to:
  /// **'Your Investing balance'**
  String get moveInvestingBalance;

  /// No description provided for @moveAmountArrived.
  ///
  /// In en, this message translates to:
  /// **'{amount} arrived in your Spending account'**
  String moveAmountArrived(String amount);

  /// No description provided for @moveAmountSentWallet.
  ///
  /// In en, this message translates to:
  /// **'{amount} sent to {name}. Waiting for confirmation.'**
  String moveAmountSentWallet(String amount, String name);

  /// No description provided for @recoveryCandidateBalance.
  ///
  /// In en, this message translates to:
  /// **'{amount} · {count, plural, =1{1 transaction} other{{count} transactions}}'**
  String recoveryCandidateBalance(String amount, int count);

  /// No description provided for @ledgerBetEnableSpending.
  ///
  /// In en, this message translates to:
  /// **'Allow predictions spending'**
  String get ledgerBetEnableSpending;

  /// No description provided for @ledgerSummaryContracts.
  ///
  /// In en, this message translates to:
  /// **'Contracts allowed'**
  String get ledgerSummaryContracts;

  /// No description provided for @ledgerPmEnableShareTrading.
  ///
  /// In en, this message translates to:
  /// **'Allow selling and claiming'**
  String get ledgerPmEnableShareTrading;

  /// No description provided for @feeBitcoinNetwork.
  ///
  /// In en, this message translates to:
  /// **'Bitcoin network'**
  String get feeBitcoinNetwork;

  /// No description provided for @feeLightningNetwork.
  ///
  /// In en, this message translates to:
  /// **'Lightning payment'**
  String get feeLightningNetwork;

  /// No description provided for @feePredictions.
  ///
  /// In en, this message translates to:
  /// **'Prediction trading'**
  String get feePredictions;

  /// No description provided for @feeConversion.
  ///
  /// In en, this message translates to:
  /// **'Currency conversion'**
  String get feeConversion;

  /// No description provided for @feeApp.
  ///
  /// In en, this message translates to:
  /// **'App fee'**
  String get feeApp;

  /// No description provided for @feeNoHistory.
  ///
  /// In en, this message translates to:
  /// **'No fees in this period'**
  String get feeNoHistory;

  /// No description provided for @feeTotalPaid.
  ///
  /// In en, this message translates to:
  /// **'Total fees'**
  String get feeTotalPaid;

  /// No description provided for @feeShareOfTotal.
  ///
  /// In en, this message translates to:
  /// **'{share}% of total'**
  String feeShareOfTotal(String share);

  /// No description provided for @feeTransactionCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 transaction} other{{count} transactions}}'**
  String feeTransactionCount(int count);

  /// No description provided for @chartLastMinutes.
  ///
  /// In en, this message translates to:
  /// **'Last {count} minutes'**
  String chartLastMinutes(int count);

  /// No description provided for @investingMinimumOrderUnknown.
  ///
  /// In en, this message translates to:
  /// **'Below the minimum order size.'**
  String get investingMinimumOrderUnknown;

  /// No description provided for @investingMinimumOrder.
  ///
  /// In en, this message translates to:
  /// **'Minimum is {amount}.'**
  String investingMinimumOrder(String amount);

  /// No description provided for @investingMinimumScaleOrder.
  ///
  /// In en, this message translates to:
  /// **'Each order must be at least {amount}.'**
  String investingMinimumScaleOrder(String amount);

  /// No description provided for @investingFundingFromBalance.
  ///
  /// In en, this message translates to:
  /// **'{amount} will be taken from your Investing balance.'**
  String investingFundingFromBalance(String amount);

  /// No description provided for @investingThinMarket.
  ///
  /// In en, this message translates to:
  /// **'This market is thin right now. You may get a worse price than shown.'**
  String get investingThinMarket;

  /// No description provided for @investingFeeApprovalFailed.
  ///
  /// In en, this message translates to:
  /// **'Fee approval was not completed. Please try again.'**
  String get investingFeeApprovalFailed;

  /// No description provided for @investingFeeSettingsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Investing fee settings could not be verified. Try again.'**
  String get investingFeeSettingsUnavailable;

  /// Secondary button on a resting order's confirmation (Investing order placed, Predictions limit sell, a partly filled limit buy): opens Investments, Portfolio, P&L charts, where the open orders are listed.
  ///
  /// In en, this message translates to:
  /// **'View orders'**
  String get investingViewOrders;

  /// No description provided for @investingViewPositions.
  ///
  /// In en, this message translates to:
  /// **'View positions'**
  String get investingViewPositions;

  /// No description provided for @investingBought.
  ///
  /// In en, this message translates to:
  /// **'Bought'**
  String get investingBought;

  /// No description provided for @investingSold.
  ///
  /// In en, this message translates to:
  /// **'Sold'**
  String get investingSold;

  /// No description provided for @investingBalanceUpdating.
  ///
  /// In en, this message translates to:
  /// **'Your balance will update in a moment.'**
  String get investingBalanceUpdating;

  /// No description provided for @investingNoFillConfirmed.
  ///
  /// In en, this message translates to:
  /// **'No fill confirmed'**
  String get investingNoFillConfirmed;

  /// No description provided for @investingPartiallyClosed.
  ///
  /// In en, this message translates to:
  /// **'Partially closed'**
  String get investingPartiallyClosed;

  /// No description provided for @investingPositionClosed.
  ///
  /// In en, this message translates to:
  /// **'Position closed'**
  String get investingPositionClosed;

  /// No description provided for @investingAmountClosed.
  ///
  /// In en, this message translates to:
  /// **'Amount closed'**
  String get investingAmountClosed;

  /// No description provided for @investingExitPrice.
  ///
  /// In en, this message translates to:
  /// **'Exit price'**
  String get investingExitPrice;

  /// No description provided for @investingProfitBeforeCosts.
  ///
  /// In en, this message translates to:
  /// **'Profit / loss (before fees and funding)'**
  String get investingProfitBeforeCosts;

  /// No description provided for @investingStillOpen.
  ///
  /// In en, this message translates to:
  /// **'Still open'**
  String get investingStillOpen;

  /// No description provided for @investingOrderAccepted.
  ///
  /// In en, this message translates to:
  /// **'Order placed'**
  String get investingOrderAccepted;

  /// No description provided for @investingCloseOrderAccepted.
  ///
  /// In en, this message translates to:
  /// **'Close order placed'**
  String get investingCloseOrderAccepted;

  /// No description provided for @investingOrderPendingFill.
  ///
  /// In en, this message translates to:
  /// **'Your order was accepted. It may fill over time. You can review or cancel it in Investing.'**
  String get investingOrderPendingFill;

  /// No description provided for @investingCurrentPrice.
  ///
  /// In en, this message translates to:
  /// **'Current price'**
  String get investingCurrentPrice;

  /// No description provided for @investingInsufficientBalance.
  ///
  /// In en, this message translates to:
  /// **'Not enough balance for this trade.'**
  String get investingInsufficientBalance;

  /// No description provided for @investingTradeRejected.
  ///
  /// In en, this message translates to:
  /// **'The exchange rejected this request. Review your orders before trying again.'**
  String get investingTradeRejected;

  /// No description provided for @investingSubmissionUnknown.
  ///
  /// In en, this message translates to:
  /// **'The exchange has not confirmed the result. Check your orders and balance before trying again.'**
  String get investingSubmissionUnknown;

  /// Prediction slip button and Portfolio card while the app looks the order up with Polymarket after an answer that proved nothing (a timeout, a dropped connection) or after the card waited a long time. Never a failure.
  ///
  /// In en, this message translates to:
  /// **'Confirming with Polymarket…'**
  String get betConfirmingWithVenue;

  /// Investing order slip button while the app looks the order up with the exchange (by its client order id) after an answer that proved nothing (a timeout, a dropped connection, a gateway error).
  ///
  /// In en, this message translates to:
  /// **'Confirming with the exchange…'**
  String get investingConfirmingWithExchange;

  /// Investing order slip notice when the order's answer never came and the app then read the account for long enough to know the exchange took nothing: no fill, no resting order.
  ///
  /// In en, this message translates to:
  /// **'This order did not go through. Nothing was placed.'**
  String get investingOrderNotPlaced;

  /// No description provided for @investingApprovalExpired.
  ///
  /// In en, this message translates to:
  /// **'Approval expired. Review the trade and approve it again.'**
  String get investingApprovalExpired;

  /// No description provided for @investingLeverageCapped.
  ///
  /// In en, this message translates to:
  /// **'Kute limits leverage to {max}x in your region.'**
  String investingLeverageCapped(int max);

  /// No description provided for @investingMarginMode.
  ///
  /// In en, this message translates to:
  /// **'Margin mode'**
  String get investingMarginMode;

  /// No description provided for @investingCrossMargin.
  ///
  /// In en, this message translates to:
  /// **'Shared balance'**
  String get investingCrossMargin;

  /// No description provided for @investingIsolatedMargin.
  ///
  /// In en, this message translates to:
  /// **'Separate balance'**
  String get investingIsolatedMargin;

  /// No description provided for @investingReturnOnInvestment.
  ///
  /// In en, this message translates to:
  /// **'Return on investment'**
  String get investingReturnOnInvestment;

  /// No description provided for @investingCollateral.
  ///
  /// In en, this message translates to:
  /// **'Collateral'**
  String get investingCollateral;

  /// No description provided for @investingFundingPaid.
  ///
  /// In en, this message translates to:
  /// **'Funding paid'**
  String get investingFundingPaid;

  /// No description provided for @investingFundingReceived.
  ///
  /// In en, this message translates to:
  /// **'Funding received'**
  String get investingFundingReceived;

  /// No description provided for @investingDepositsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Investing deposits are temporarily unavailable'**
  String get investingDepositsUnavailable;

  /// No description provided for @investingWithdrawalsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Investing withdrawals are temporarily unavailable'**
  String get investingWithdrawalsUnavailable;

  /// No description provided for @betReceiptCost.
  ///
  /// In en, this message translates to:
  /// **'Cost'**
  String get betReceiptCost;

  /// No description provided for @betReceiptPayout.
  ///
  /// In en, this message translates to:
  /// **'Payout if you win'**
  String get betReceiptPayout;

  /// No description provided for @betReceiptUpdating.
  ///
  /// In en, this message translates to:
  /// **'Final amounts are updating.'**
  String get betReceiptUpdating;

  /// No description provided for @betViewPrediction.
  ///
  /// In en, this message translates to:
  /// **'View prediction'**
  String get betViewPrediction;

  /// No description provided for @betSaleProceeds.
  ///
  /// In en, this message translates to:
  /// **'Proceeds before fees'**
  String get betSaleProceeds;

  /// No description provided for @betSaleReturn.
  ///
  /// In en, this message translates to:
  /// **'Estimated profit / loss before fees'**
  String get betSaleReturn;

  /// No description provided for @betAddFundsToPredict.
  ///
  /// In en, this message translates to:
  /// **'Add funds to predict'**
  String get betAddFundsToPredict;

  /// No description provided for @betMarketNotReady.
  ///
  /// In en, this message translates to:
  /// **'This market is not open yet. Try again in a moment.'**
  String get betMarketNotReady;

  /// No description provided for @betSaleNoBuyers.
  ///
  /// In en, this message translates to:
  /// **'No one is buying this outcome right now. You can wait or keep your shares.'**
  String get betSaleNoBuyers;

  /// No description provided for @betSaleTooThin.
  ///
  /// In en, this message translates to:
  /// **'There are not enough buyers at this price. Try a smaller amount or wait.'**
  String get betSaleTooThin;

  /// No description provided for @betSaleBalanceChanged.
  ///
  /// In en, this message translates to:
  /// **'Your available shares changed. Refresh your position and review again.'**
  String get betSaleBalanceChanged;

  /// No description provided for @betMarketEndedReview.
  ///
  /// In en, this message translates to:
  /// **'This market has ended. Refresh your position to see the available actions.'**
  String get betMarketEndedReview;

  /// No description provided for @betApprovalRefresh.
  ///
  /// In en, this message translates to:
  /// **'Your approval could not be verified. Review the action again.'**
  String get betApprovalRefresh;

  /// No description provided for @betActionNotCompleted.
  ///
  /// In en, this message translates to:
  /// **'This action did not complete. Check your balance and activity before trying again.'**
  String get betActionNotCompleted;

  /// No description provided for @investingPerps.
  ///
  /// In en, this message translates to:
  /// **'Perps'**
  String get investingPerps;

  /// No description provided for @investingCrypto.
  ///
  /// In en, this message translates to:
  /// **'Crypto'**
  String get investingCrypto;

  /// No description provided for @investingSpot.
  ///
  /// In en, this message translates to:
  /// **'Spot'**
  String get investingSpot;

  /// No description provided for @investingStocks.
  ///
  /// In en, this message translates to:
  /// **'Stocks'**
  String get investingStocks;

  /// No description provided for @investingCommodities.
  ///
  /// In en, this message translates to:
  /// **'Commodities'**
  String get investingCommodities;

  /// No description provided for @investingIndices.
  ///
  /// In en, this message translates to:
  /// **'Indices'**
  String get investingIndices;

  /// No description provided for @investingPrelaunch.
  ///
  /// In en, this message translates to:
  /// **'Pre-launch'**
  String get investingPrelaunch;

  /// No description provided for @investingHip3.
  ///
  /// In en, this message translates to:
  /// **'HIP-3'**
  String get investingHip3;

  /// No description provided for @investingKindOwn.
  ///
  /// In en, this message translates to:
  /// **'Spot'**
  String get investingKindOwn;

  /// No description provided for @investingLowLiquidity.
  ///
  /// In en, this message translates to:
  /// **'Low liquidity'**
  String get investingLowLiquidity;

  /// No description provided for @investingStats.
  ///
  /// In en, this message translates to:
  /// **'Stats'**
  String get investingStats;

  /// No description provided for @investingAboutMarket.
  ///
  /// In en, this message translates to:
  /// **'About {name}'**
  String investingAboutMarket(String name);

  /// No description provided for @investingKindLeveraged.
  ///
  /// In en, this message translates to:
  /// **'Perp'**
  String get investingKindLeveraged;

  /// No description provided for @investingSlipHoldingCost.
  ///
  /// In en, this message translates to:
  /// **'Holding this costs about {amount} a day at the current rate.'**
  String investingSlipHoldingCost(String amount);

  /// No description provided for @investingSlipHoldingPaid.
  ///
  /// In en, this message translates to:
  /// **'At the current rate this position is paid about {amount} a day, and that can turn into a cost.'**
  String investingSlipHoldingPaid(String amount);

  /// No description provided for @investingCancelled.
  ///
  /// In en, this message translates to:
  /// **'Order cancelled'**
  String get investingCancelled;

  /// No description provided for @investingAllCancelled.
  ///
  /// In en, this message translates to:
  /// **'Orders cancelled'**
  String get investingAllCancelled;

  /// No description provided for @investingRecurringStopped.
  ///
  /// In en, this message translates to:
  /// **'Order stopped'**
  String get investingRecurringStopped;

  /// No description provided for @investingCancelUnconfirmed.
  ///
  /// In en, this message translates to:
  /// **'Cancellation is not confirmed. Check your open orders before trying again.'**
  String get investingCancelUnconfirmed;

  /// No description provided for @investingOrderType.
  ///
  /// In en, this message translates to:
  /// **'Order type'**
  String get investingOrderType;

  /// No description provided for @investingReference.
  ///
  /// In en, this message translates to:
  /// **'Order reference'**
  String get investingReference;

  /// No description provided for @investingCloseRemainderNote.
  ///
  /// In en, this message translates to:
  /// **'Your balance will update in a moment. Check open orders for any remaining close order.'**
  String get investingCloseRemainderNote;

  /// No description provided for @betSalePending.
  ///
  /// In en, this message translates to:
  /// **'Sale status pending'**
  String get betSalePending;

  /// No description provided for @betSalePendingDetail.
  ///
  /// In en, this message translates to:
  /// **'No fill is confirmed yet. Check your positions and open orders before trying again.'**
  String get betSalePendingDetail;

  /// No description provided for @betClaimUpdating.
  ///
  /// In en, this message translates to:
  /// **'Claim confirmed. The credited amount is updating.'**
  String get betClaimUpdating;

  /// No description provided for @betClaimAdded.
  ///
  /// In en, this message translates to:
  /// **'Added to your Predictions balance.'**
  String get betClaimAdded;

  /// No description provided for @investingCancellationIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Some orders could not be identified. Nothing was cancelled. Refresh your orders and try again.'**
  String get investingCancellationIncomplete;

  /// No description provided for @investingOrderCount.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get investingOrderCount;

  /// No description provided for @investingCancellationDetails.
  ///
  /// In en, this message translates to:
  /// **'Any amounts already filled remain in your account.'**
  String get investingCancellationDetails;

  /// No description provided for @betPreviousOrderChecked.
  ///
  /// In en, this message translates to:
  /// **'Previous order checked. Review your orders and balance before continuing.'**
  String get betPreviousOrderChecked;

  /// No description provided for @walletPortfolioAction.
  ///
  /// In en, this message translates to:
  /// **'Portfolio'**
  String get walletPortfolioAction;

  /// Dollars tab, Overview pill: the floating bar's primary button, which opens the Portfolio screen with every position and the full activity. One line on a 375 pt phone.
  ///
  /// In en, this message translates to:
  /// **'See full portfolio and activity'**
  String get seeFullPortfolioAndActivity;

  /// No description provided for @walletActionsWalletChanged.
  ///
  /// In en, this message translates to:
  /// **'The wallet changed. Reopen the actions menu to continue.'**
  String get walletActionsWalletChanged;

  /// No description provided for @ledgerBuilderReviewEach.
  ///
  /// In en, this message translates to:
  /// **'Review each prediction on your Ledger. Setup or an uncertain submission pauses the portfolio.'**
  String get ledgerBuilderReviewEach;

  /// No description provided for @ledgerBuilderCashUnknown.
  ///
  /// In en, this message translates to:
  /// **'Connect your Ledger to verify available funds.'**
  String get ledgerBuilderCashUnknown;

  /// No description provided for @builderRunPaused.
  ///
  /// In en, this message translates to:
  /// **'Portfolio paused. Review the status above before continuing.'**
  String get builderRunPaused;

  /// No description provided for @builderRunReviewRemaining.
  ///
  /// In en, this message translates to:
  /// **'Review remaining predictions'**
  String get builderRunReviewRemaining;

  /// No description provided for @builderRunSummary.
  ///
  /// In en, this message translates to:
  /// **'Portfolio submissions'**
  String get builderRunSummary;

  /// No description provided for @builderOrderStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Order status pending. Check its status before continuing.'**
  String get builderOrderStatusPending;

  /// No description provided for @investingTwapPending.
  ///
  /// In en, this message translates to:
  /// **'Your previous timed order may already be running. New timed orders are blocked until its status is known. Check your Hyperliquid account before continuing.'**
  String get investingTwapPending;

  /// No description provided for @investingTwapPreviouslyAccepted.
  ///
  /// In en, this message translates to:
  /// **'The previous timed order was accepted. No new order was sent. Review your account before placing another.'**
  String get investingTwapPreviouslyAccepted;

  /// No description provided for @investingTwapPreviouslyRejected.
  ///
  /// In en, this message translates to:
  /// **'The previous timed order was not accepted. No new order was sent. Review the order before trying again.'**
  String get investingTwapPreviouslyRejected;

  /// No description provided for @investingTwapPreviouslyExpired.
  ///
  /// In en, this message translates to:
  /// **'The previous timed order\'s window has ended and its result was never confirmed. No new order was sent. Check your Hyperliquid account for fills before placing another.'**
  String get investingTwapPreviouslyExpired;

  /// No description provided for @investingTotal.
  ///
  /// In en, this message translates to:
  /// **'Investing total'**
  String get investingTotal;

  /// No description provided for @predictionsTotal.
  ///
  /// In en, this message translates to:
  /// **'Predictions total'**
  String get predictionsTotal;

  /// No description provided for @investingInOpenOrders.
  ///
  /// In en, this message translates to:
  /// **'{amount} in open orders'**
  String investingInOpenOrders(String amount);

  /// No description provided for @portfolioTabOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get portfolioTabOpen;

  /// No description provided for @portfolioTabOrders.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get portfolioTabOrders;

  /// No description provided for @portfolioTabStatistics.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get portfolioTabStatistics;

  /// Title of the Dollars (USDB) row in the Portfolio's balance breakdown, above the Investing (Hyperliquid) and Predictions (Polymarket) rows. Also the title of the money card on the Send's "What are you sending?" sheet and of the large top card on the Dollars Receive sheet (dollars received from any wallet or exchange as USDC or USDT).
  ///
  /// In en, this message translates to:
  /// **'Dollars'**
  String get portfolioBalanceDollars;

  /// Button on the Portfolio's balance breakdown that moves all movable Investing and Predictions cash home to Dollars (USDB) now.
  ///
  /// In en, this message translates to:
  /// **'Rebalance'**
  String get portfolioRebalance;

  /// Line under a venue row in the Portfolio's balance breakdown while its cash is on its way to Dollars (USDB).
  ///
  /// In en, this message translates to:
  /// **'Moving to USDB…'**
  String get portfolioRebalanceMoving;

  /// Line under the Investing row while its cash is on its way to Dollars (USDB); this route takes a few minutes.
  ///
  /// In en, this message translates to:
  /// **'Moving to USDB… takes a few minutes'**
  String get portfolioRebalanceMovingMinutes;

  /// Line under a venue row after Rebalance: its cash stayed because open orders hold it.
  ///
  /// In en, this message translates to:
  /// **'Held by open orders'**
  String get portfolioRebalanceHeldOrders;

  /// Line under the Investing row after Rebalance: its cash stayed because it is margin for open (cross) positions.
  ///
  /// In en, this message translates to:
  /// **'Kept as margin for open positions'**
  String get portfolioRebalanceHeldMargin;

  /// Line under a venue row after Rebalance: its cash stayed because it is below the smallest amount that can be moved.
  ///
  /// In en, this message translates to:
  /// **'Below the minimum to move'**
  String get portfolioRebalanceBelowMinimum;

  /// Line under a venue row after Rebalance: the cash could not move right now (a trade or claim settling, the route busy); the app retries by itself.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t move now. Tap Rebalance to try again.'**
  String get portfolioRebalanceNotNow;

  /// No description provided for @sendMoreThanAvailable.
  ///
  /// In en, this message translates to:
  /// **'That is more than you have available.'**
  String get sendMoreThanAvailable;

  /// No description provided for @receiveRequestAmount.
  ///
  /// In en, this message translates to:
  /// **'Request amount'**
  String get receiveRequestAmount;

  /// No description provided for @sendRecentRecipients.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get sendRecentRecipients;

  /// No description provided for @sendClipboardAddressFound.
  ///
  /// In en, this message translates to:
  /// **'Address found in clipboard. Use it?'**
  String get sendClipboardAddressFound;

  /// No description provided for @useIt.
  ///
  /// In en, this message translates to:
  /// **'Use'**
  String get useIt;

  /// No description provided for @sendFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment not sent'**
  String get sendFailedTitle;

  /// No description provided for @scannerCameraAccessOff.
  ///
  /// In en, this message translates to:
  /// **'Camera access is off. Open Settings to allow it.'**
  String get scannerCameraAccessOff;

  /// No description provided for @openSettings.
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get openSettings;

  /// No description provided for @sendChooseAccountFirst.
  ///
  /// In en, this message translates to:
  /// **'Choose an available account before sending.'**
  String get sendChooseAccountFirst;

  /// No description provided for @sendWaitForFee.
  ///
  /// In en, this message translates to:
  /// **'Wait for the network fee, then review the payment.'**
  String get sendWaitForFee;

  /// No description provided for @sendFeeEstimateFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not estimate the network fee.'**
  String get sendFeeEstimateFailed;

  /// No description provided for @lightningInvoiceMemo.
  ///
  /// In en, this message translates to:
  /// **'Payment to a Kute user'**
  String get lightningInvoiceMemo;

  /// No description provided for @sendEstimatedNetworkFee.
  ///
  /// In en, this message translates to:
  /// **'Estimated network fee'**
  String get sendEstimatedNetworkFee;

  /// No description provided for @searchInvestmentsHint.
  ///
  /// In en, this message translates to:
  /// **'Search investments'**
  String get searchInvestmentsHint;

  /// No description provided for @searchPredictionsHint.
  ///
  /// In en, this message translates to:
  /// **'Search predictions'**
  String get searchPredictionsHint;

  /// Name of the dollar balance (Investments) as a source or destination row: the cross asset pickers, the Move route card, the move overlays. Its row wears the Investments arrow, never the USDB coin.
  ///
  /// In en, this message translates to:
  /// **'Dollars'**
  String get assetDollars;

  /// Second line on the Investments row in the move sheet source picker, where the dollar balance funds a venue deposit or a bitcoin buy.
  ///
  /// In en, this message translates to:
  /// **'Pay with your Dollars balance'**
  String get moveSourceDollarsSubtitle;

  /// Body line while the signing screen is connecting to a Bluetooth signing device.
  ///
  /// In en, this message translates to:
  /// **'Keep {device} nearby and unlocked.'**
  String hwSignKeepDeviceNearby(String device);

  /// Title of the signing stage while the Jade waits for its PIN.
  ///
  /// In en, this message translates to:
  /// **'Unlock your Jade'**
  String get hwSignUnlockJadeTitle;

  /// Body of the signing stage while the Jade waits for its PIN.
  ///
  /// In en, this message translates to:
  /// **'Enter your PIN on the device.'**
  String get hwSignUnlockJadeBody;

  /// Title once the hardware device has signed and the payment can be broadcast.
  ///
  /// In en, this message translates to:
  /// **'Ready to send'**
  String get hwSignReadyTitle;

  /// Body once the hardware device has signed and the payment can be broadcast.
  ///
  /// In en, this message translates to:
  /// **'Your device signed it. Nothing leaves your wallet until you send.'**
  String get hwSignReadyBody;

  /// Title while the signed transaction is being broadcast.
  ///
  /// In en, this message translates to:
  /// **'Sending your payment'**
  String get hwSignSendingTitle;

  /// Body while the signed transaction is being broadcast.
  ///
  /// In en, this message translates to:
  /// **'This takes a few seconds. Keep the app open.'**
  String get hwSignSendingBody;

  /// Title of the screen that sends the dollar balance to an outside address.
  ///
  /// In en, this message translates to:
  /// **'Send dollars'**
  String get usdSendTitle;

  /// Hint above the searchable coin list on the dollar send screen.
  ///
  /// In en, this message translates to:
  /// **'Pick what they receive. Your dollars are converted on the way out.'**
  String get usdSendPickCoin;

  /// Placeholder in the recipient address field of the dollar send screen.
  ///
  /// In en, this message translates to:
  /// **'Paste the recipient address'**
  String get usdSendAddressHint;

  /// Inline error when the typed recipient does not belong to the picked network.
  ///
  /// In en, this message translates to:
  /// **'That is not a {network} address.'**
  String usdSendAddressWrongNetwork(String network);

  /// Empty state when the live route catalogue has not landed, so the dollar send has no destinations to offer.
  ///
  /// In en, this message translates to:
  /// **'Destinations are still loading. Try again in a moment.'**
  String get usdSendRoutesUnavailable;

  /// Empty state after the route catalogue has finished loading and the dollar send still has no destinations.
  ///
  /// In en, this message translates to:
  /// **'No destinations available right now. Check your connection and try again.'**
  String get usdSendDestinationsUnavailable;

  /// Inline error when the typed dollar amount is under the route minimum.
  ///
  /// In en, this message translates to:
  /// **'The smallest you can send is {amount}.'**
  String usdSendMinimum(String amount);

  /// Inline error when the typed dollar amount is more than the balance.
  ///
  /// In en, this message translates to:
  /// **'You do not have that many dollars.'**
  String get usdSendNotEnough;

  /// Error shown when a dollar send fails, making clear the balance is untouched.
  ///
  /// In en, this message translates to:
  /// **'Could not send. Your dollars did not move.'**
  String get usdSendFailed;

  /// No description provided for @receiveOneOffTag.
  ///
  /// In en, this message translates to:
  /// **'one payment'**
  String get receiveOneOffTag;

  /// No description provided for @receiveOneOffExpiresIn.
  ///
  /// In en, this message translates to:
  /// **'Expires in {time}'**
  String receiveOneOffExpiresIn(String time);

  /// No description provided for @receiveOneOffLateDepositRepriced.
  ///
  /// In en, this message translates to:
  /// **'Late deposits may get a different price.'**
  String get receiveOneOffLateDepositRepriced;

  /// The safety line on the one-time receive address sheet, under the squares that name the coin and the network to send. Sending anything else to this address can lose the money.
  ///
  /// In en, this message translates to:
  /// **'Wrong coin or network? Your money may be lost.'**
  String get quotedReceiveWrongCoinWarning;

  /// No description provided for @receiveOneOffNewAddress.
  ///
  /// In en, this message translates to:
  /// **'Get a new address'**
  String get receiveOneOffNewAddress;

  /// No description provided for @usdFlowStepCoin.
  ///
  /// In en, this message translates to:
  /// **'Pick a coin'**
  String get usdFlowStepCoin;

  /// No description provided for @usdSendAmountSubtitle.
  ///
  /// In en, this message translates to:
  /// **'How many dollars are you sending?'**
  String get usdSendAmountSubtitle;

  /// No description provided for @usdReceiveTitle.
  ///
  /// In en, this message translates to:
  /// **'Receive dollars'**
  String get usdReceiveTitle;

  /// No description provided for @usdReceivePickCoin.
  ///
  /// In en, this message translates to:
  /// **'Pick what is being sent to you. It lands in your dollars.'**
  String get usdReceivePickCoin;

  /// No description provided for @usdReceiveRoutesUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Coins are still loading. Try again in a moment.'**
  String get usdReceiveRoutesUnavailable;

  /// Empty state after the route catalogue has finished loading and the dollar receive still has no coins.
  ///
  /// In en, this message translates to:
  /// **'No coins available right now. Check your connection and try again.'**
  String get usdReceiveCoinsUnavailable;

  /// No description provided for @usdReceiveShareStep.
  ///
  /// In en, this message translates to:
  /// **'Share this'**
  String get usdReceiveShareStep;

  /// No description provided for @usdReceiveShareSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Send only {asset} on {network} to this address.'**
  String usdReceiveShareSubtitle(String asset, String network);

  /// No description provided for @usdReceiveCreating.
  ///
  /// In en, this message translates to:
  /// **'Setting up your address.'**
  String get usdReceiveCreating;

  /// Quiet line under the bitcoin receive address, followed by a few coin marks. It states a property of the address, not a mode to enter.
  ///
  /// In en, this message translates to:
  /// **'Also accepts'**
  String get receiveAlsoAccepts;

  /// Trailing count of the coins that did not fit as marks on the Also accepts line.
  ///
  /// In en, this message translates to:
  /// **'+{count}'**
  String receiveAlsoAcceptsMore(int count);

  /// Shown in place of the coin grid while the route catalogue's first load is still in flight.
  ///
  /// In en, this message translates to:
  /// **'Coins are still loading. Try again in a moment.'**
  String get receiveCoinsLoading;

  /// Subtitle of the Also accepts sheet.
  ///
  /// In en, this message translates to:
  /// **'Pick what is being sent to you. It arrives as bitcoin.'**
  String get receiveAlsoAcceptsSubtitle;

  /// Subtitle of the second pane of the Also accepts sheet, once a coin is picked and it lives on more than one network.
  ///
  /// In en, this message translates to:
  /// **'Which network?'**
  String get receivePickNetwork;

  /// No description provided for @betAdvancedSale.
  ///
  /// In en, this message translates to:
  /// **'Advanced sale'**
  String get betAdvancedSale;

  /// No description provided for @betSaleStatusChecked.
  ///
  /// In en, this message translates to:
  /// **'Sale status checked'**
  String get betSaleStatusChecked;

  /// No description provided for @betSaleStatusCheckedDetail.
  ///
  /// In en, this message translates to:
  /// **'Review your positions and open orders to see where the sale landed.'**
  String get betSaleStatusCheckedDetail;

  /// Sell ticket CTA once a prediction sale matched and its trade is being confirmed on chain (a second or two).
  ///
  /// In en, this message translates to:
  /// **'Sold · confirming'**
  String get betSoldConfirming;

  /// Sell ticket notice when the venue accepted a market sell but nothing matched (e.g. killed when a live game's order delay ended).
  ///
  /// In en, this message translates to:
  /// **'No buyers were left at your price, so nothing was sold. Your shares are safe.'**
  String get betSaleNotMatched;

  /// Sell ticket notice when a matched prediction sale's trade failed on chain (rare).
  ///
  /// In en, this message translates to:
  /// **'The sale matched but did not go through on the network. Your shares are still yours.'**
  String get betSaleFailedOnChain;

  /// Confirmation when a limit sell of a prediction filled in part on arrival; the rest stays under Open orders.
  ///
  /// In en, this message translates to:
  /// **'Sold {sold} of {total} shares at {price}. {remaining} shares are still for sale at your price.'**
  String betLimitSellPartial(
      String sold, String total, String price, String remaining);

  /// Quiet line on the Position sold receipt when the sale matched but the chain had not shown it yet within the wait.
  ///
  /// In en, this message translates to:
  /// **'Settling on the network. Your balance updates in a moment.'**
  String get betSaleSettlingNote;

  /// Prediction slip button (and Portfolio card) while the order is on its way to the venue.
  ///
  /// In en, this message translates to:
  /// **'Placing prediction…'**
  String get betPlacingPrediction;

  /// Prediction slip button (and Portfolio card) once the order matched and its trade is being confirmed on chain (a second or two).
  ///
  /// In en, this message translates to:
  /// **'Matched · confirming'**
  String get betMatchedConfirming;

  /// Prediction slip button while the account's one-time setup (wallet deployment, approvals) runs before or during a placement.
  ///
  /// In en, this message translates to:
  /// **'Setting up your Predictions wallet…'**
  String get betSettingUpWallet;

  /// Prediction slip notice when the Predictions account's one-time setup (wallet deployment, approvals) is still running after the slip's wait. Nothing was sent; Retry joins the running setup.
  ///
  /// In en, this message translates to:
  /// **'Your Predictions account is still being set up. This can take a minute. Try again shortly.'**
  String get betSetupSlow;

  /// Prediction slip notice when the Predictions account's one-time setup failed before the order. Nothing was sent; Retry runs it again.
  ///
  /// In en, this message translates to:
  /// **'Your Predictions account could not finish setting up. Your money is safe. Try again.'**
  String get betSetupFailed;

  /// Prediction slip notice when Polymarket refused the order for balance or allowance again after the app refreshed the balance once. Nothing was placed.
  ///
  /// In en, this message translates to:
  /// **'Not enough balance or allowance for this market. Your money is safe. Try a smaller amount.'**
  String get betVenueBalanceRefused;

  /// Prediction slip notice when Polymarket refused the order because it still reserves earlier matched trades against a balance that covers the order (a venue-side delay, not a shortage). Nothing was placed.
  ///
  /// In en, this message translates to:
  /// **'Polymarket is still settling an earlier trade on your balance. Your money is safe. Try again in a moment.'**
  String get betVenueSettling;

  /// Prediction slip notice when a fresh deposit was still being converted for trading when the order was ready. Nothing was sent.
  ///
  /// In en, this message translates to:
  /// **'Your deposit is still being made ready to use. Try again in a moment.'**
  String get betDepositStillConverting;

  /// Result screen when an earlier prediction on the account is still being placed in the app, so this one was not sent.
  ///
  /// In en, this message translates to:
  /// **'Your last prediction is still being placed. Check its status in a moment.'**
  String get betPreviousStillPlacing;

  /// Prediction slip button while the venue's allowance for the Predictions balance is refreshed during a placement.
  ///
  /// In en, this message translates to:
  /// **'Approving…'**
  String get betApprovingSpend;

  /// Line on the Prediction placed receipt when a market order filled in part (the rest was cancelled, not resting).
  ///
  /// In en, this message translates to:
  /// **'Bought {bought} of {total} shares at {price}. No more sellers were at your price, so the rest was not bought.'**
  String betBuyPartialMarket(String bought, String total, String price);

  /// Line on the Position sold receipt when a market (fill-and-kill) sell filled in part: the rest was killed, not resting, and stays held.
  ///
  /// In en, this message translates to:
  /// **'Sold {sold} of {total} shares at {price}. No more buyers were at your price, so the rest was not sold.'**
  String betSellPartialMarket(String sold, String total, String price);

  /// Confirmation when a limit prediction filled in part on arrival; the rest rests on the book under Open orders.
  ///
  /// In en, this message translates to:
  /// **'Bought {bought} of {total} shares at {price}. The rest is waiting at your price in Open orders.'**
  String betBuyPartialLimit(String bought, String total, String price);

  /// Prediction slip notice when the venue accepted the order but nothing matched (e.g. killed when a live game's order delay ended).
  ///
  /// In en, this message translates to:
  /// **'No sellers were left at your price, so nothing was bought. Your money was not spent.'**
  String get betBuyNotMatched;

  /// Prediction slip notice when a matched order's trade failed on chain (rare).
  ///
  /// In en, this message translates to:
  /// **'The prediction matched but did not go through on the network. Your money was not spent.'**
  String get betBuyFailedOnChain;

  /// The quiet line on the Send to step stating which coins this money can be sent to. Opens the coin picker.
  ///
  /// In en, this message translates to:
  /// **'Also sends to'**
  String get sendAlsoSendsTo;

  /// Label on the Ledger sell ticket's Advanced page for the kind of order the device will sign.
  ///
  /// In en, this message translates to:
  /// **'Order type'**
  String get ledgerSellOrderType;

  /// Note under the Ledger sell ticket's Advanced page explaining that nothing on it can be changed.
  ///
  /// In en, this message translates to:
  /// **'These terms are fixed. Your Ledger reviews and signs exactly this order.'**
  String get ledgerSellAdvancedFixedNote;

  /// No description provided for @betSharesToSell.
  ///
  /// In en, this message translates to:
  /// **'Shares to sell'**
  String get betSharesToSell;

  /// No description provided for @betPricePerShare.
  ///
  /// In en, this message translates to:
  /// **'Price per share'**
  String get betPricePerShare;

  /// No description provided for @betOrderDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get betOrderDuration;

  /// No description provided for @betUntilCanceled.
  ///
  /// In en, this message translates to:
  /// **'Until canceled'**
  String get betUntilCanceled;

  /// Short label over the limit price on the Advanced page's odds rail: at this price the order buys at once from sellers already there.
  ///
  /// In en, this message translates to:
  /// **'Fills now'**
  String get advancedFillsNow;

  /// Short label over the limit price on the odds rail: at this price the order waits on the order book until the market reaches it.
  ///
  /// In en, this message translates to:
  /// **'Rests on the book'**
  String get advancedRests;

  /// Sal toast title when a resting Predictions limit order fills (all or part) while the app is open.
  ///
  /// In en, this message translates to:
  /// **'Limit order filled'**
  String get betLimitOrderFilled;

  /// Toast detail for a fully filled limit buy.
  ///
  /// In en, this message translates to:
  /// **'Bought {shares} shares of {outcome} at {price}'**
  String betLimitBoughtShares(String shares, String outcome, String price);

  /// Inline error under a limit price that is not on the market's price increment, e.g. 'in steps of 1¢'.
  ///
  /// In en, this message translates to:
  /// **'Pick a price in steps of {step}.'**
  String betLimitPriceSteps(String step);

  /// Inline error under a limit price outside the market's range.
  ///
  /// In en, this message translates to:
  /// **'Pick a price from {low} to {high}.'**
  String betLimitPriceRange(String low, String high);

  /// Inline error: the venue's minimum order size in shares.
  ///
  /// In en, this message translates to:
  /// **'The smallest order here is {count} shares.'**
  String betLimitMinimumShares(String count);

  /// Sell ticket: shares of this position already offered in resting sell orders.
  ///
  /// In en, this message translates to:
  /// **'{count} shares in open orders'**
  String betSharesInOpenOrders(String count);

  /// Sell ticket error: more shares than are free (the rest are locked in resting sells).
  ///
  /// In en, this message translates to:
  /// **'Only {count} shares are free to sell. The rest are in your open orders.'**
  String betSellFreeShares(String count);

  /// Title of the confirm sheet before cancelling every open order.
  ///
  /// In en, this message translates to:
  /// **'Cancel all orders?'**
  String get ordersCancelAllTitle;

  /// Confirm sheet subtitle, followed by one line per order.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{This removes 1 open order:} other{This removes {count} open orders:}}'**
  String ordersCancelAllBody(int count);

  /// Confirm sheet's dismiss button: keep the open orders.
  ///
  /// In en, this message translates to:
  /// **'Keep orders'**
  String get ordersKeep;

  /// Receipt row label: the kind of order (Limit).
  ///
  /// In en, this message translates to:
  /// **'Order type'**
  String get betOrderTypeRow;

  /// Receipt row label: the cash a resting limit buy holds (stake plus the most it can pay in fees).
  ///
  /// In en, this message translates to:
  /// **'Reserved'**
  String get betReservedRow;

  /// No description provided for @betProceedsToPredictions.
  ///
  /// In en, this message translates to:
  /// **'To Predictions'**
  String get betProceedsToPredictions;

  /// No description provided for @betYourPosition.
  ///
  /// In en, this message translates to:
  /// **'Your position'**
  String get betYourPosition;

  /// No description provided for @betAdvancedSaleSellingAll.
  ///
  /// In en, this message translates to:
  /// **'Selling your whole position'**
  String get betAdvancedSaleSellingAll;

  /// Hint under the title of the two-entry picker that chooses what a venue withdrawal delivers: bitcoin or dollars.
  ///
  /// In en, this message translates to:
  /// **'Pick what lands in your spending account.'**
  String get moveWithdrawDestinationHint;

  /// Second line on the Investments row of the withdrawal destination picker.
  ///
  /// In en, this message translates to:
  /// **'Into your Dollars balance'**
  String get moveDestDollarsSubtitle;

  /// Note on the confirmation overlay after a transfer that has to convert. Deliberately states no arrival time, because the app is not told one.
  ///
  /// In en, this message translates to:
  /// **'Conversion ongoing'**
  String get moveConversionOngoing;

  /// No description provided for @quotedReceiveExpired.
  ///
  /// In en, this message translates to:
  /// **'This address has expired. Do not send another payment. Check Activity if you already paid.'**
  String get quotedReceiveExpired;

  /// No description provided for @quotedReceiveExpectedOutput.
  ///
  /// In en, this message translates to:
  /// **'Expected to receive {amount}'**
  String quotedReceiveExpectedOutput(String amount);

  /// No description provided for @quotedReceiveWalletChanged.
  ///
  /// In en, this message translates to:
  /// **'Your account changed. Close this and start again.'**
  String get quotedReceiveWalletChanged;

  /// Title of the optional return-address step of a one-time receive of another coin: where a deposit that cannot be completed is sent back.
  ///
  /// In en, this message translates to:
  /// **'Return address'**
  String get onetimeRefundAddressTitle;

  /// The word Optional on its own, starting a short subtitle such as 'Optional · USDC on HyperEVM' (the return-address step).
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get optionalLabel;

  /// Label of the review line on the one-time receive address screen showing the return address (shortened) for a failed deposit.
  ///
  /// In en, this message translates to:
  /// **'Returns to'**
  String get quotedReceiveReturnsTo;

  /// Line in a one-time receive's Activity detail once its deposit was sent back. {address} is the shortened return address, {network} the network.
  ///
  /// In en, this message translates to:
  /// **'Returned to {address} on {network}'**
  String activityReturnedTo(String address, String network);

  /// No description provided for @stepUpReasonWithdrawWithSourceFee.
  ///
  /// In en, this message translates to:
  /// **'Confirm withdrawal of {amount}, with up to {fee} network fee. Maximum debit: {total}.'**
  String stepUpReasonWithdrawWithSourceFee(
      String amount, String fee, String total);

  /// No description provided for @errorCopyActivationFeeUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t check the network activation fee. Try again.'**
  String get errorCopyActivationFeeUnavailable;

  /// No description provided for @errorCopyActivationFeeChanged.
  ///
  /// In en, this message translates to:
  /// **'The network activation fee changed. Review this withdrawal again.'**
  String get errorCopyActivationFeeChanged;

  /// No description provided for @errorCopyActivationFeeBalanceRequired.
  ///
  /// In en, this message translates to:
  /// **'Leave 1 USDC available for the network activation fee, then try again.'**
  String get errorCopyActivationFeeBalanceRequired;

  /// No description provided for @salProgressPreparing.
  ///
  /// In en, this message translates to:
  /// **'Preparing your answer…'**
  String get salProgressPreparing;

  /// No description provided for @salProgressReading.
  ///
  /// In en, this message translates to:
  /// **'Reading your question…'**
  String get salProgressReading;

  /// No description provided for @salProgressConnecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting the details…'**
  String get salProgressConnecting;

  /// No description provided for @salProgressWriting.
  ///
  /// In en, this message translates to:
  /// **'Putting it into words…'**
  String get salProgressWriting;

  /// No description provided for @salProgressChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking the details…'**
  String get salProgressChecking;

  /// No description provided for @receiveOwnRefundAddress.
  ///
  /// In en, this message translates to:
  /// **'Use your own wallet address that does not require a memo or tag for refunds.'**
  String get receiveOwnRefundAddress;

  /// No description provided for @standingDepositsRefund.
  ///
  /// In en, this message translates to:
  /// **'Request refund'**
  String get standingDepositsRefund;

  /// No description provided for @standingDepositsRefundRequested.
  ///
  /// In en, this message translates to:
  /// **'Refund requested. It has not been sent yet.'**
  String get standingDepositsRefundRequested;

  /// No description provided for @standingDepositsRefundNote.
  ///
  /// In en, this message translates to:
  /// **'Return this deposit to an address you control on the source network. Network fees may apply.'**
  String get standingDepositsRefundNote;

  /// No description provided for @standingDepositsOperatorRefund.
  ///
  /// In en, this message translates to:
  /// **'This deposit needs provider support to return it.'**
  String get standingDepositsOperatorRefund;

  /// No description provided for @standingDepositsUnknownRefund.
  ///
  /// In en, this message translates to:
  /// **'Refund status is being checked. Do not submit another request.'**
  String get standingDepositsUnknownRefund;

  /// No description provided for @activityNeedsReturn.
  ///
  /// In en, this message translates to:
  /// **'Needs return'**
  String get activityNeedsReturn;

  /// No description provided for @activityReturnRequested.
  ///
  /// In en, this message translates to:
  /// **'Return requested'**
  String get activityReturnRequested;

  /// No description provided for @betOrderAcceptedPendingFill.
  ///
  /// In en, this message translates to:
  /// **'Order accepted. Check your positions and open orders for the fill.'**
  String get betOrderAcceptedPendingFill;

  /// No description provided for @betAccountUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Could not verify your Predictions account. Refresh Predictions and try again.'**
  String get betAccountUnavailable;

  /// No description provided for @betConnectionUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Could not reach Polymarket. Check your connection and try again.'**
  String get betConnectionUnavailable;

  /// No description provided for @betConnectionSlowNotSent.
  ///
  /// In en, this message translates to:
  /// **'Your connection is slow and this order did not go through.'**
  String get betConnectionSlowNotSent;

  /// No description provided for @betFeesUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Could not verify the trading fees. Refresh the estimate and try again.'**
  String get betFeesUnavailable;

  /// No description provided for @betMarketUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This market is not ready to accept this order. Refresh the market and try again.'**
  String get betMarketUnavailable;

  /// No description provided for @betOrderFormatRejected.
  ///
  /// In en, this message translates to:
  /// **'Polymarket rejected the order format. No order was placed.'**
  String get betOrderFormatRejected;

  /// No description provided for @betBuyLiquidityUnavailable.
  ///
  /// In en, this message translates to:
  /// **'There are not enough shares available at this price. Try a smaller amount or wait.'**
  String get betBuyLiquidityUnavailable;

  /// No description provided for @betSideMismatchStopped.
  ///
  /// In en, this message translates to:
  /// **'The order did not match the side you picked, so nothing was placed. Check your pick and try again.'**
  String get betSideMismatchStopped;

  /// No description provided for @betBuyFillsUpTo.
  ///
  /// In en, this message translates to:
  /// **'Up to {amount} fills now at this price. Nothing was bought. Try that amount or less.'**
  String betBuyFillsUpTo(String amount);

  /// No description provided for @betBuyPriceMoved.
  ///
  /// In en, this message translates to:
  /// **'The price moved to {price}, past your limit of {limit}, so nothing was bought. Try again at the new price.'**
  String betBuyPriceMoved(String price, String limit);

  /// Chip under the amount on a market bet: the most it pays per share (the approved maximum price), e.g. 'Up to 1¢ a share'.
  ///
  /// In en, this message translates to:
  /// **'Up to {price} a share'**
  String betSlipMaxAt(String price);

  /// The retry button after the price moved past the approved maximum: the new maximum it asks to approve.
  ///
  /// In en, this message translates to:
  /// **'Retry at {price}'**
  String betRetryAtPrice(String price);

  /// No description provided for @betSellPriceMoved.
  ///
  /// In en, this message translates to:
  /// **'The price moved to {price}, under your limit of {limit}, so nothing was sold. Try again at the new price.'**
  String betSellPriceMoved(String price, String limit);

  /// No description provided for @walletsInvestingAndPredictions.
  ///
  /// In en, this message translates to:
  /// **'Investing and Predictions'**
  String get walletsInvestingAndPredictions;

  /// No description provided for @walletsEvmKey.
  ///
  /// In en, this message translates to:
  /// **'Investing & Predictions key'**
  String get walletsEvmKey;

  /// No description provided for @walletsInvestingAccount.
  ///
  /// In en, this message translates to:
  /// **'Investing account'**
  String get walletsInvestingAccount;

  /// No description provided for @walletsInvestingAccountNote.
  ///
  /// In en, this message translates to:
  /// **'Your Investing funds on Hyperliquid live at this address. It is the address of your Investing & Predictions key. Safe to share. It does not give access to your funds.'**
  String get walletsInvestingAccountNote;

  /// No description provided for @walletsPredictionsWallet.
  ///
  /// In en, this message translates to:
  /// **'Predictions wallet'**
  String get walletsPredictionsWallet;

  /// No description provided for @walletsPredictionsWalletNote.
  ///
  /// In en, this message translates to:
  /// **'Your Predictions funds live in this smart wallet on Polymarket, controlled by your Investing & Predictions key. Safe to share. It does not give access to your funds.'**
  String get walletsPredictionsWalletNote;

  /// No description provided for @walletsEvmNotSetUp.
  ///
  /// In en, this message translates to:
  /// **'Not set up yet'**
  String get walletsEvmNotSetUp;

  /// Caption under the Investing & Predictions key row on Backup and recovery: the wallet's EVM key comes from the recovery phrase in the standard format (the one MetaMask uses).
  ///
  /// In en, this message translates to:
  /// **'Standard format'**
  String get walletsEvmFormatStandard;

  /// Caption under the Investing & Predictions key row on Backup and recovery: the wallet's EVM key comes from the recovery phrase in the legacy format, which other wallets don't reproduce; the private key export still works.
  ///
  /// In en, this message translates to:
  /// **'Legacy format'**
  String get walletsEvmFormatLegacy;

  /// No description provided for @walletsPrivateKey.
  ///
  /// In en, this message translates to:
  /// **'Private key'**
  String get walletsPrivateKey;

  /// No description provided for @walletsPrivateKeyWarning.
  ///
  /// In en, this message translates to:
  /// **'Anyone with this key controls your Investing and Predictions funds. Never share it.'**
  String get walletsPrivateKeyWarning;

  /// No description provided for @walletsShowPrivateKey.
  ///
  /// In en, this message translates to:
  /// **'Show key'**
  String get walletsShowPrivateKey;

  /// No description provided for @walletsPrivateKeyCopied.
  ///
  /// In en, this message translates to:
  /// **'Key copied. The clipboard clears in 60 seconds.'**
  String get walletsPrivateKeyCopied;

  /// No description provided for @walletsPrivateKeyUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t read this key. Try again.'**
  String get walletsPrivateKeyUnavailable;

  /// No description provided for @settingsNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get settingsNotifications;

  /// No description provided for @settingsNotificationsOn.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get settingsNotificationsOn;

  /// No description provided for @settingsNotificationsOffTapToTurnOn.
  ///
  /// In en, this message translates to:
  /// **'Off · Tap to turn on'**
  String get settingsNotificationsOffTapToTurnOn;

  /// No description provided for @settingsNotificationsOffOpenSystemSettings.
  ///
  /// In en, this message translates to:
  /// **'Off · Turn on in your device\'s Settings'**
  String get settingsNotificationsOffOpenSystemSettings;

  /// No description provided for @settingsNotificationsSystemSettingsHint.
  ///
  /// In en, this message translates to:
  /// **'Turn on notifications for Kute in your device\'s Settings app.'**
  String get settingsNotificationsSystemSettingsHint;

  /// No description provided for @buyUnavailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Buy unavailable'**
  String get buyUnavailableTitle;

  /// No description provided for @buyUnavailableBody.
  ///
  /// In en, this message translates to:
  /// **'No purchase providers are available at the moment.'**
  String get buyUnavailableBody;

  /// No description provided for @capabilityComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming soon.'**
  String get capabilityComingSoon;

  /// No description provided for @capabilityRegionRestricted.
  ///
  /// In en, this message translates to:
  /// **'This feature is restricted in the region your internet connection appears to be in. If this isn\'t where you are, check your VPN settings.'**
  String get capabilityRegionRestricted;

  /// No description provided for @capabilityUpdateRequired.
  ///
  /// In en, this message translates to:
  /// **'Update Kute to the latest version to use this feature.'**
  String get capabilityUpdateRequired;

  /// No description provided for @capabilityDeviceRestricted.
  ///
  /// In en, this message translates to:
  /// **'This feature is not available on this device.'**
  String get capabilityDeviceRestricted;

  /// No description provided for @capabilityAccountRestricted.
  ///
  /// In en, this message translates to:
  /// **'This feature is not available for your account yet.'**
  String get capabilityAccountRestricted;

  /// No description provided for @capabilityCountryUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unable to verify your region with Kute. Please try again.'**
  String get capabilityCountryUnknown;

  /// No description provided for @capabilityPolicyUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unable to check availability with Kute. Please try again.'**
  String get capabilityPolicyUnavailable;

  /// No description provided for @capabilityOfflineGrace.
  ///
  /// In en, this message translates to:
  /// **'Kute can\'t be reached right now. This is still available from your last check.'**
  String get capabilityOfflineGrace;

  /// No description provided for @capabilityUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This feature is currently unavailable in Kute.'**
  String get capabilityUnavailable;

  /// No description provided for @leverageCapExceeded.
  ///
  /// In en, this message translates to:
  /// **'Leverage above {maxLeverage}x is not available in your region.'**
  String leverageCapExceeded(int maxLeverage);

  /// provider is a venue brand name such as Polymarket or Hyperliquid.
  ///
  /// In en, this message translates to:
  /// **'{provider} is restricted in the region your internet connection appears to be in. If this isn\'t where you are, check your VPN settings.'**
  String providerRegionRestricted(String provider);

  /// provider is a venue brand name such as Polymarket or Hyperliquid.
  ///
  /// In en, this message translates to:
  /// **'Unable to verify availability with {provider}. Please try again.'**
  String providerAvailabilityUnknown(String provider);

  /// No description provided for @tradingNotAvailableInRegion.
  ///
  /// In en, this message translates to:
  /// **'Trading is not available in your region.'**
  String get tradingNotAvailableInRegion;

  /// No description provided for @gateNotAvailableFromConnection.
  ///
  /// In en, this message translates to:
  /// **'Not available from this connection'**
  String get gateNotAvailableFromConnection;

  /// No description provided for @gatePredictionsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Predictions unavailable'**
  String get gatePredictionsUnavailable;

  /// No description provided for @gateInvestingUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Investing unavailable'**
  String get gateInvestingUnavailable;

  /// No description provided for @capabilityRegionTitle.
  ///
  /// In en, this message translates to:
  /// **'Not available in your region'**
  String get capabilityRegionTitle;

  /// Title of the unavailable sheet, and the inline note, when a feature is offered only in certain places and the person is not in one of them (an allow-list rule, e.g. Cash App is US only). Names no place and says nothing about a VPN (founder, 7 November 2026).
  ///
  /// In en, this message translates to:
  /// **'Not available right now'**
  String get capabilityNotAvailableNow;

  /// Title of a region block whose regions the backend policy names, e.g. Not available in the European Union, the UK and Switzerland. {regions} is the backend's own phrase for this language.
  ///
  /// In en, this message translates to:
  /// **'Not available in {regions}'**
  String capabilityRegionTitleNamed(String regions);

  /// The only VPN sentence the app may show under a named region block (founder decision, October 2026). It never tells anyone to use a VPN.
  ///
  /// In en, this message translates to:
  /// **'If this isn\'t where you are, check your VPN settings.'**
  String get capabilityRegionCheckVpn;

  /// The button on a region restriction (slip, ticket, Builder, unavailable sheet): asks the venues and Kute's policy again, as after a network or VPN change.
  ///
  /// In en, this message translates to:
  /// **'Check connection'**
  String get checkConnection;

  /// No description provided for @gateUnavailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get gateUnavailableTitle;

  /// No description provided for @ledgerInvestingUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Investing with Ledger is currently unavailable.'**
  String get ledgerInvestingUnavailable;

  /// No description provided for @ledgerPredictionsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Predictions with Ledger is currently unavailable.'**
  String get ledgerPredictionsUnavailable;

  /// No description provided for @salActionUnavailable.
  ///
  /// In en, this message translates to:
  /// **'That action is not available.'**
  String get salActionUnavailable;

  /// No description provided for @salPredictionMarketUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This prediction market is unavailable.'**
  String get salPredictionMarketUnavailable;

  /// No description provided for @salMarketUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This market is unavailable.'**
  String get salMarketUnavailable;

  /// No description provided for @salOpenFromOrder.
  ///
  /// In en, this message translates to:
  /// **'Open Ask Sal from the order to use that control.'**
  String get salOpenFromOrder;

  /// No description provided for @salCouldNotOpenMarket.
  ///
  /// In en, this message translates to:
  /// **'Could not open that market. Please try again.'**
  String get salCouldNotOpenMarket;

  /// No description provided for @sendUnsupportedAddressFormat.
  ///
  /// In en, this message translates to:
  /// **'Unsupported or invalid address format'**
  String get sendUnsupportedAddressFormat;

  /// No description provided for @errorCopyDepositTermsChanged.
  ///
  /// In en, this message translates to:
  /// **'Deposit terms changed. Please try again.'**
  String get errorCopyDepositTermsChanged;

  /// No description provided for @errorCopyReusableDepositTermsChanged.
  ///
  /// In en, this message translates to:
  /// **'Reusable deposit terms changed. Use a one-time deposit address.'**
  String get errorCopyReusableDepositTermsChanged;

  /// No description provided for @errorCopyFeesUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load fees. Try again.'**
  String get errorCopyFeesUnavailable;

  /// No description provided for @errorCopyWalletNameLength.
  ///
  /// In en, this message translates to:
  /// **'Enter a wallet name of up to 60 characters.'**
  String get errorCopyWalletNameLength;

  /// No description provided for @errorCopyUnsupportedAddressType.
  ///
  /// In en, this message translates to:
  /// **'Choose a supported Bitcoin address type.'**
  String get errorCopyUnsupportedAddressType;

  /// No description provided for @errorCopyInvalidTwelveWords.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid 12-word recovery phrase.'**
  String get errorCopyInvalidTwelveWords;

  /// No description provided for @feeUiEstimatedFees.
  ///
  /// In en, this message translates to:
  /// **'Estimated fees'**
  String get feeUiEstimatedFees;

  /// No description provided for @feeUiNetworkActivation.
  ///
  /// In en, this message translates to:
  /// **'Network activation'**
  String get feeUiNetworkActivation;

  /// No description provided for @feeUiNetworkActivationUpTo.
  ///
  /// In en, this message translates to:
  /// **'Network activation (up to)'**
  String get feeUiNetworkActivationUpTo;

  /// No description provided for @feeUiFeeSettingsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Fee settings unavailable'**
  String get feeUiFeeSettingsUnavailable;

  /// No description provided for @fillExecutionPrice.
  ///
  /// In en, this message translates to:
  /// **'Execution price'**
  String get fillExecutionPrice;

  /// No description provided for @fillDirection.
  ///
  /// In en, this message translates to:
  /// **'Direction'**
  String get fillDirection;

  /// No description provided for @fillId.
  ///
  /// In en, this message translates to:
  /// **'Fill ID'**
  String get fillId;

  /// No description provided for @ledgerTotalWithdrawal.
  ///
  /// In en, this message translates to:
  /// **'Total withdrawal'**
  String get ledgerTotalWithdrawal;

  /// No description provided for @hlFillLiquidated.
  ///
  /// In en, this message translates to:
  /// **'Position liquidated'**
  String get hlFillLiquidated;

  /// No description provided for @hlFillBoughtAsset.
  ///
  /// In en, this message translates to:
  /// **'Bought asset'**
  String get hlFillBoughtAsset;

  /// No description provided for @hlFillSoldAsset.
  ///
  /// In en, this message translates to:
  /// **'Sold asset'**
  String get hlFillSoldAsset;

  /// No description provided for @hlFillOpened.
  ///
  /// In en, this message translates to:
  /// **'Opened position'**
  String get hlFillOpened;

  /// No description provided for @hlFillClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed position'**
  String get hlFillClosed;

  /// No description provided for @hlFillReversed.
  ///
  /// In en, this message translates to:
  /// **'Reversed position'**
  String get hlFillReversed;

  /// No description provided for @hlFillAdded.
  ///
  /// In en, this message translates to:
  /// **'Added to position'**
  String get hlFillAdded;

  /// No description provided for @hlFillReduced.
  ///
  /// In en, this message translates to:
  /// **'Reduced position'**
  String get hlFillReduced;

  /// No description provided for @hlFillTradeFilled.
  ///
  /// In en, this message translates to:
  /// **'Trade filled'**
  String get hlFillTradeFilled;

  /// No description provided for @notificationsNewCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 new notification} other{{count} new notifications}}'**
  String notificationsNewCount(int count);

  /// No description provided for @notificationsSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Your notifications'**
  String get notificationsSheetTitle;

  /// No description provided for @notificationsLoadFailedRetry.
  ///
  /// In en, this message translates to:
  /// **'Could not load notifications. Retry'**
  String get notificationsLoadFailedRetry;

  /// No description provided for @notificationsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Settled predictions and closing trades appear here.'**
  String get notificationsEmpty;

  /// No description provided for @hlActivityRefreshFailedRetry.
  ///
  /// In en, this message translates to:
  /// **'Could not refresh trades. Retry'**
  String get hlActivityRefreshFailedRetry;

  /// No description provided for @poweredByProvider.
  ///
  /// In en, this message translates to:
  /// **'Powered by {provider}'**
  String poweredByProvider(String provider);

  /// No description provided for @comingSoonWorkingOn.
  ///
  /// In en, this message translates to:
  /// **'We\'re working hard to bring {title} to Kute. Stay tuned!'**
  String comingSoonWorkingOn(String title);

  /// No description provided for @pendingDepositArriving.
  ///
  /// In en, this message translates to:
  /// **'≈ {amount} arriving · deposit processing'**
  String pendingDepositArriving(String amount);

  /// No description provided for @pendingWithdrawalLeaving.
  ///
  /// In en, this message translates to:
  /// **'≈ {amount} leaving · withdrawal processing'**
  String pendingWithdrawalLeaving(String amount);

  /// No description provided for @btcPredictPriceToBeat.
  ///
  /// In en, this message translates to:
  /// **'Price to beat'**
  String get btcPredictPriceToBeat;

  /// No description provided for @liveBadge.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get liveBadge;

  /// No description provided for @addWalletCreateNew.
  ///
  /// In en, this message translates to:
  /// **'Create New Wallet'**
  String get addWalletCreateNew;

  /// No description provided for @addWalletCreateNewSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Instant setup for daily spending.'**
  String get addWalletCreateNewSubtitle;

  /// No description provided for @addWalletRecover.
  ///
  /// In en, this message translates to:
  /// **'Recover Wallet'**
  String get addWalletRecover;

  /// No description provided for @addWalletRecoverSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Restore using 12/24 seed words.'**
  String get addWalletRecoverSubtitle;

  /// No description provided for @addWalletSeedSignerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Air-gapped DIY signer'**
  String get addWalletSeedSignerSubtitle;

  /// No description provided for @addWalletKruxSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Open-source air-gapped signer'**
  String get addWalletKruxSubtitle;

  /// No description provided for @addWalletOther.
  ///
  /// In en, this message translates to:
  /// **'Other Wallet'**
  String get addWalletOther;

  /// Add wallet, Hardware wallets: the line under the Other Wallet card (after Ledger and Blockstream Jade), the ways it imports any other signer's public key: scan its QR code, load its exported file, or paste the key.
  ///
  /// In en, this message translates to:
  /// **'QR code, file or paste'**
  String get addWalletOtherSubtitle;

  /// No description provided for @addWalletTrackSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Monitor any Bitcoin address (view only).'**
  String get addWalletTrackSubtitle;

  /// No description provided for @addWalletImportDevice.
  ///
  /// In en, this message translates to:
  /// **'Import {device}'**
  String addWalletImportDevice(String device);

  /// No description provided for @addWalletImportWallet.
  ///
  /// In en, this message translates to:
  /// **'Import Wallet'**
  String get addWalletImportWallet;

  /// No description provided for @btcSetupSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Create a new wallet or restore one you already have.'**
  String get btcSetupSubtitle;

  /// No description provided for @btcSetupCreateSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A separate wallet with a new 12-word recovery phrase.'**
  String get btcSetupCreateSubtitle;

  /// No description provided for @btcSetupRecoverTitle.
  ///
  /// In en, this message translates to:
  /// **'Recover with 12 words'**
  String get btcSetupRecoverTitle;

  /// No description provided for @btcSetupRecoverSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Restore your Bitcoin wallet with its recovery phrase.'**
  String get btcSetupRecoverSubtitle;

  /// No description provided for @btcSetupUnlockFirst.
  ///
  /// In en, this message translates to:
  /// **'Unlock Kute before adding a wallet.'**
  String get btcSetupUnlockFirst;

  /// No description provided for @btcSetupCreateFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not create the Bitcoin wallet. Check the name and try again.'**
  String get btcSetupCreateFailed;

  /// No description provided for @btcSetupCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'Create Bitcoin wallet'**
  String get btcSetupCreateTitle;

  /// No description provided for @btcSetupCreateBody.
  ///
  /// In en, this message translates to:
  /// **'Send and receive Bitcoin with a separate 12-word recovery phrase.'**
  String get btcSetupCreateBody;

  /// No description provided for @btcSetupBackupTitle.
  ///
  /// In en, this message translates to:
  /// **'Back up your 12 words'**
  String get btcSetupBackupTitle;

  /// No description provided for @btcSetupBackupBody.
  ///
  /// In en, this message translates to:
  /// **'Write them down somewhere safe. You need them to recover this wallet.'**
  String get btcSetupBackupBody;

  /// No description provided for @btcSetupCreateOrRecover.
  ///
  /// In en, this message translates to:
  /// **'Create or recover with 12 words'**
  String get btcSetupCreateOrRecover;

  /// No description provided for @kuteTagline01.
  ///
  /// In en, this message translates to:
  /// **'The old system wasn’t built for you. So we built a new one.'**
  String get kuteTagline01;

  /// No description provided for @kuteTagline02.
  ///
  /// In en, this message translates to:
  /// **'They made money complicated. We made it simple.'**
  String get kuteTagline02;

  /// No description provided for @kuteTagline03.
  ///
  /// In en, this message translates to:
  /// **'You don’t need permission to build wealth.'**
  String get kuteTagline03;

  /// No description provided for @kuteTagline04.
  ///
  /// In en, this message translates to:
  /// **'Your money. Your future. Your terms.'**
  String get kuteTagline04;

  /// No description provided for @kuteTagline05.
  ///
  /// In en, this message translates to:
  /// **'Own a little today. Own your future tomorrow.'**
  String get kuteTagline05;

  /// No description provided for @kuteTagline06.
  ///
  /// In en, this message translates to:
  /// **'Stop renting your future. Start owning it.'**
  String get kuteTagline06;

  /// No description provided for @kuteTagline07.
  ///
  /// In en, this message translates to:
  /// **'The future belongs to the people who build it.'**
  String get kuteTagline07;

  /// No description provided for @kuteTagline08.
  ///
  /// In en, this message translates to:
  /// **'You’re not behind. You’re just getting started.'**
  String get kuteTagline08;

  /// No description provided for @kuteTagline09.
  ///
  /// In en, this message translates to:
  /// **'Big things start small.'**
  String get kuteTagline09;

  /// No description provided for @kuteTagline10.
  ///
  /// In en, this message translates to:
  /// **'The hardest part is starting. You already did.'**
  String get kuteTagline10;

  /// No description provided for @kuteTagline11.
  ///
  /// In en, this message translates to:
  /// **'Brighter days aren’t coming on their own. You’re building them.'**
  String get kuteTagline11;

  /// No description provided for @kuteTagline12.
  ///
  /// In en, this message translates to:
  /// **'The best time to start was yesterday. The second best is now.'**
  String get kuteTagline12;

  /// No description provided for @splashTagline.
  ///
  /// In en, this message translates to:
  /// **'Change starts with you'**
  String get splashTagline;

  /// No description provided for @shareCodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Invite friends, earn together'**
  String get shareCodeTitle;

  /// No description provided for @shareCodeStartUsing.
  ///
  /// In en, this message translates to:
  /// **'Start using Kute'**
  String get shareCodeStartUsing;

  /// No description provided for @shareCodeSettingUp.
  ///
  /// In en, this message translates to:
  /// **'Setting up your code…'**
  String get shareCodeSettingUp;

  /// No description provided for @shareCodeTimedOut.
  ///
  /// In en, this message translates to:
  /// **'Your code is being created. You can find it any time in Settings → Referral program.'**
  String get shareCodeTimedOut;

  /// No description provided for @referrerCaptureInvalid.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t verify your invite code. Enter it manually if you have one.'**
  String get referrerCaptureInvalid;

  /// No description provided for @referrerCodeNotFound.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t find that code. Double-check with your friend.'**
  String get referrerCodeNotFound;

  /// No description provided for @referrerCodeNetwork.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t verify the code. Check your connection and try again.'**
  String get referrerCodeNetwork;

  /// No description provided for @referrerPartnerInvite.
  ///
  /// In en, this message translates to:
  /// **'{tier} partner invite'**
  String referrerPartnerInvite(String tier);

  /// No description provided for @referrerGotCode.
  ///
  /// In en, this message translates to:
  /// **'Got a friend\'s code?'**
  String get referrerGotCode;

  /// No description provided for @referrerCodeAdded.
  ///
  /// In en, this message translates to:
  /// **'Code added'**
  String get referrerCodeAdded;

  /// No description provided for @referrerAddLater.
  ///
  /// In en, this message translates to:
  /// **'You can also add it later from Settings → Referral program (within 7 days).'**
  String get referrerAddLater;

  /// No description provided for @referrerSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip, I don\'t have a code'**
  String get referrerSkip;

  /// No description provided for @recoverBtcFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not recover the Bitcoin wallet. Check the 12 words and try again.'**
  String get recoverBtcFailed;

  /// No description provided for @recoverOriginalAddressType.
  ///
  /// In en, this message translates to:
  /// **'Original address type'**
  String get recoverOriginalAddressType;

  /// No description provided for @recoverOriginalAddressTypeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose the type used by the wallet you are restoring.'**
  String get recoverOriginalAddressTypeSubtitle;

  /// No description provided for @recoverAddressesStartWith.
  ///
  /// In en, this message translates to:
  /// **'Addresses start with {prefix}'**
  String recoverAddressesStartWith(String prefix);

  /// No description provided for @recoverPasskeyCreated.
  ///
  /// In en, this message translates to:
  /// **'Created {date}'**
  String recoverPasskeyCreated(String date);

  /// No description provided for @recoverFoundOnDevice.
  ///
  /// In en, this message translates to:
  /// **'Found on this device. Check the balance looks right before you restore.'**
  String get recoverFoundOnDevice;

  /// Heading in the restore picker above wallets whose copies an older version of the app left on this phone.
  ///
  /// In en, this message translates to:
  /// **'From an older version on this phone'**
  String get recoverOlderVersionSection;

  /// Row title for an old wallet copy whose wallet record no longer exists on the phone.
  ///
  /// In en, this message translates to:
  /// **'Wallet from an older version'**
  String get recoverOlderVersionWallet;

  /// Row subtitle for an old copy that is encrypted with the PIN that version used.
  ///
  /// In en, this message translates to:
  /// **'Opens with the PIN that version used'**
  String get recoverOlderVersionNeedsPin;

  /// Row subtitle for an old copy that lives in iCloud Keychain.
  ///
  /// In en, this message translates to:
  /// **'Saved in iCloud Keychain'**
  String get recoverOlderVersionIcloud;

  /// Title of the PIN sheet that opens an old PIN-encrypted copy.
  ///
  /// In en, this message translates to:
  /// **'Enter the PIN that version used'**
  String get recoverOlderVersionEnterPin;

  /// Error shown when an old copy could not be read or saved.
  ///
  /// In en, this message translates to:
  /// **'This copy couldn\'t be restored.'**
  String get recoverOlderVersionFailed;

  /// Body of the sheet shown instead of Start over when old copies were found on the phone.
  ///
  /// In en, this message translates to:
  /// **'Copies of your wallets from an older version of Kute are still on this phone. Use them instead of starting over?'**
  String get restoreRescueOfferBody;

  /// Confirm button of that sheet: re-saves the old copies.
  ///
  /// In en, this message translates to:
  /// **'Use the saved copies'**
  String get restoreRescueOfferConfirm;

  /// Shown on the recover screen while the passkey prompt confirms the chosen wallet.
  ///
  /// In en, this message translates to:
  /// **'Confirm to open {wallet}.'**
  String recoverConfirmWallet(String wallet);

  /// No description provided for @btcSetupCreateTitleShort.
  ///
  /// In en, this message translates to:
  /// **'Create new wallet'**
  String get btcSetupCreateTitleShort;

  /// No description provided for @btcSetupWalletNameHint.
  ///
  /// In en, this message translates to:
  /// **'Wallet name'**
  String get btcSetupWalletNameHint;

  /// No description provided for @salControlUnavailable.
  ///
  /// In en, this message translates to:
  /// **'That control is not available on this screen.'**
  String get salControlUnavailable;

  /// No description provided for @salChatWith.
  ///
  /// In en, this message translates to:
  /// **'Chat with Sal'**
  String get salChatWith;

  /// No description provided for @salUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Sal is unavailable right now.'**
  String get salUnavailable;

  /// No description provided for @salDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Factual AI information. Not investment advice.'**
  String get salDisclaimer;

  /// No description provided for @salAskQuestionHint.
  ///
  /// In en, this message translates to:
  /// **'Ask a question'**
  String get salAskQuestionHint;

  /// No description provided for @salStopResponse.
  ///
  /// In en, this message translates to:
  /// **'Stop response'**
  String get salStopResponse;

  /// No description provided for @salSendQuestion.
  ///
  /// In en, this message translates to:
  /// **'Send question'**
  String get salSendQuestion;

  /// No description provided for @salPrivateDetailsRemoved.
  ///
  /// In en, this message translates to:
  /// **'Private details removed'**
  String get salPrivateDetailsRemoved;

  /// No description provided for @salPrivateInputBlocked.
  ///
  /// In en, this message translates to:
  /// **'Please remove private details such as wallet addresses, recovery phrases, email addresses or personal account amounts, then ask a general question.'**
  String get salPrivateInputBlocked;

  /// No description provided for @salAlreadyAccepted.
  ///
  /// In en, this message translates to:
  /// **'This question was already accepted. It has not used another question from your daily allowance.'**
  String get salAlreadyAccepted;

  /// No description provided for @salResponseStopped.
  ///
  /// In en, this message translates to:
  /// **'Response stopped.'**
  String get salResponseStopped;

  /// No description provided for @salResponseStoppedEarly.
  ///
  /// In en, this message translates to:
  /// **'Response stopped before completion.'**
  String get salResponseStoppedEarly;

  /// No description provided for @salResetNextDaily.
  ///
  /// In en, this message translates to:
  /// **'at the next daily reset'**
  String get salResetNextDaily;

  /// No description provided for @salResetAt.
  ///
  /// In en, this message translates to:
  /// **'at {time} on {day}/{month}'**
  String salResetAt(String time, String day, String month);

  /// No description provided for @salDailyLimit.
  ///
  /// In en, this message translates to:
  /// **'You\'ve used today\'s questions. Your allowance resets {reset}. You can still search markets.'**
  String salDailyLimit(String reset);

  /// No description provided for @salRetryInMinutes.
  ///
  /// In en, this message translates to:
  /// **'in about {minutes} minutes'**
  String salRetryInMinutes(int minutes);

  /// No description provided for @salRetryInAMinute.
  ///
  /// In en, this message translates to:
  /// **'in about a minute'**
  String get salRetryInAMinute;

  /// No description provided for @salRetryInAMoment.
  ///
  /// In en, this message translates to:
  /// **'in a moment'**
  String get salRetryInAMoment;

  /// No description provided for @salRateLimited.
  ///
  /// In en, this message translates to:
  /// **'You\'ve reached your question limit for now. Please ask again {when}.'**
  String salRateLimited(String when);

  /// No description provided for @salCouldNotCompose.
  ///
  /// In en, this message translates to:
  /// **'Sorry, I couldn\'t put that together just now. Mind rephrasing?'**
  String get salCouldNotCompose;

  /// No description provided for @salStubReceiveLightning.
  ///
  /// In en, this message translates to:
  /// **'In Kute, tap Receive and select the spending wallet. You can share its Lightning address or QR. To ask for a specific amount, open “More options”, choose “Request a specific amount”, enter the amount and tap “Create request”. Share the request or QR with the sender. A normal Bitcoin, hardware or watch-only account receives on-chain; select the spending wallet to receive over Lightning.'**
  String get salStubReceiveLightning;

  /// No description provided for @salStubReceiveBitcoin.
  ///
  /// In en, this message translates to:
  /// **'In Kute, tap Receive and select the account that should receive the Bitcoin. Share its Bitcoin address or QR with the sender. The spending wallet also supports Lightning. A normal Bitcoin account receives directly on-chain.'**
  String get salStubReceiveBitcoin;

  /// No description provided for @salStubSendBuy.
  ///
  /// In en, this message translates to:
  /// **'In Kute, tap Receive to get Bitcoin from another wallet. To buy, tap Purchase on Home and follow the Cash App buying flow. To send, tap Send, select the source account, enter the amount, then scan or paste the recipient in “Send to”. Review the destination and fee, then confirm the payment. Normal Bitcoin accounts send on-chain; the spending wallet also supports Lightning. Opening an Investing position on bitcoin does not put Bitcoin into a wallet.'**
  String get salStubSendBuy;

  /// No description provided for @salStubWallets.
  ///
  /// In en, this message translates to:
  /// **'Kute has a spending wallet for Bitcoin and Lightning. In Add wallet, “Bitcoin wallet” creates a separate on-chain account with a new 12-word recovery phrase, or recovers an existing phrase. Its backup appears separately in Seeds. Watch-only accounts monitor Bitcoin without storing signing keys. Keep all recovery words private and enter them only in the wallet recovery screen, never in Sal.'**
  String get salStubWallets;

  /// No description provided for @salStubLimitOrder.
  ///
  /// In en, this message translates to:
  /// **'A limit order sets the highest price you will pay when buying or the lowest price you will accept when selling. It may fill partly or remain unfilled if the market does not reach that price.'**
  String get salStubLimitOrder;

  /// No description provided for @salStubLeverage.
  ///
  /// In en, this message translates to:
  /// **'Leverage creates exposure larger than the margin supporting a position. It magnifies gains and losses. Liquidation can occur when the margin no longer meets the market’s maintenance requirement.'**
  String get salStubLeverage;

  /// No description provided for @salStubFunding.
  ///
  /// In en, this message translates to:
  /// **'Perpetual contracts have no expiry. Funding payments between long and short positions help keep the contract price near its reference price. The rate and who pays can change.'**
  String get salStubFunding;

  /// No description provided for @salStubRecoveryPhrase.
  ///
  /// In en, this message translates to:
  /// **'A recovery phrase can restore access to a wallet. Anyone who has it may be able to control the wallet. Keep it private and never paste it into Sal or a support chat.'**
  String get salStubRecoveryPhrase;

  /// No description provided for @salStubApy.
  ///
  /// In en, this message translates to:
  /// **'APY describes an annualised return that includes compounding. A displayed rate can change and does not guarantee future returns.'**
  String get salStubApy;

  /// No description provided for @salStubPredictionMarket.
  ///
  /// In en, this message translates to:
  /// **'A prediction market trades contracts tied to a stated event. The market’s published resolution rules determine the result. Prices reflect trading activity and are not a guarantee of the outcome.'**
  String get salStubPredictionMarket;

  /// No description provided for @salStubStocksPerps.
  ///
  /// In en, this message translates to:
  /// **'A stock represents ownership in a company. A perpetual contract is a derivative with no expiry and may involve funding and liquidation risk. A stock-linked perpetual does not give ownership of the company’s shares.'**
  String get salStubStocksPerps;

  /// No description provided for @salStubOffline.
  ///
  /// In en, this message translates to:
  /// **'Sal cannot retrieve current public information right now. Please try again shortly. You can still ask a general question about order types, leverage or prediction markets.'**
  String get salStubOffline;

  /// No description provided for @salStubLiveUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Live information is unavailable.'**
  String get salStubLiveUnavailable;

  /// No description provided for @searchNoResultsFor.
  ///
  /// In en, this message translates to:
  /// **'No results for “{query}”'**
  String searchNoResultsFor(String query);

  /// No description provided for @searchTypeToSearchMarkets.
  ///
  /// In en, this message translates to:
  /// **'Type to search markets'**
  String get searchTypeToSearchMarkets;

  /// No description provided for @searchMarketsHint.
  ///
  /// In en, this message translates to:
  /// **'Search markets'**
  String get searchMarketsHint;

  /// No description provided for @searchYourWallet.
  ///
  /// In en, this message translates to:
  /// **'Search your wallet'**
  String get searchYourWallet;

  /// No description provided for @searchNoMatchingActivity.
  ///
  /// In en, this message translates to:
  /// **'No matching activity'**
  String get searchNoMatchingActivity;

  /// No description provided for @searchYourPosition.
  ///
  /// In en, this message translates to:
  /// **'Your position · {outcome}'**
  String searchYourPosition(String outcome);

  /// Search, Investing results: a quiet line under a market that trades more than one way (the same stock on another exchange, or a token that holds it). Tapped, the other listings open under it. {ticker} is the market's ticker, e.g. 'NVDA'.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 more way to trade {ticker}} other{{count} more ways to trade {ticker}}}'**
  String searchMoreWaysToTrade(int count, String ticker);

  /// No description provided for @searchSearchingMarkets.
  ///
  /// In en, this message translates to:
  /// **'Searching markets…'**
  String get searchSearchingMarkets;

  /// No description provided for @searchFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get searchFilterAll;

  /// No description provided for @searchSearching.
  ///
  /// In en, this message translates to:
  /// **'Searching…'**
  String get searchSearching;

  /// No description provided for @salViewMarket.
  ///
  /// In en, this message translates to:
  /// **'View market'**
  String get salViewMarket;

  /// No description provided for @salPredictionsMarket.
  ///
  /// In en, this message translates to:
  /// **'Predictions market'**
  String get salPredictionsMarket;

  /// No description provided for @salMarket.
  ///
  /// In en, this message translates to:
  /// **'Market'**
  String get salMarket;

  /// No description provided for @salStockLinkedInvestingMarket.
  ///
  /// In en, this message translates to:
  /// **'Stock-linked Investing market'**
  String get salStockLinkedInvestingMarket;

  /// No description provided for @salCryptoInvestingMarket.
  ///
  /// In en, this message translates to:
  /// **'Crypto Investing market'**
  String get salCryptoInvestingMarket;

  /// No description provided for @salSpotMarket.
  ///
  /// In en, this message translates to:
  /// **'Spot market'**
  String get salSpotMarket;

  /// No description provided for @salStockLinkedSpotMarket.
  ///
  /// In en, this message translates to:
  /// **'Stock-linked spot market'**
  String get salStockLinkedSpotMarket;

  /// No description provided for @salInvestingMarket.
  ///
  /// In en, this message translates to:
  /// **'Investing market'**
  String get salInvestingMarket;

  /// No description provided for @salSemanticsLabel.
  ///
  /// In en, this message translates to:
  /// **'Sal. {label}'**
  String salSemanticsLabel(String label);

  /// No description provided for @salSectionPublicActivity.
  ///
  /// In en, this message translates to:
  /// **'Public activity'**
  String get salSectionPublicActivity;

  /// No description provided for @salMarkPrice.
  ///
  /// In en, this message translates to:
  /// **'Mark price'**
  String get salMarkPrice;

  /// No description provided for @salResolutionRules.
  ///
  /// In en, this message translates to:
  /// **'Resolution rules'**
  String get salResolutionRules;

  /// No description provided for @salStockLinkedDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Stock-linked product, not ownership of the underlying shares.'**
  String get salStockLinkedDisclaimer;

  /// No description provided for @salAsOf.
  ///
  /// In en, this message translates to:
  /// **'As of {date}'**
  String salAsOf(String date);

  /// No description provided for @salShowLess.
  ///
  /// In en, this message translates to:
  /// **'Show less'**
  String get salShowLess;

  /// No description provided for @salShowMore.
  ///
  /// In en, this message translates to:
  /// **'Show {count} more'**
  String salShowMore(int count);

  /// No description provided for @salTransactionDate.
  ///
  /// In en, this message translates to:
  /// **'Transaction: {date}'**
  String salTransactionDate(String date);

  /// No description provided for @salDisclosedDate.
  ///
  /// In en, this message translates to:
  /// **'Disclosed: {date}'**
  String salDisclosedDate(String date);

  /// No description provided for @salCouldNotOpenSource.
  ///
  /// In en, this message translates to:
  /// **'Could not open this source.'**
  String get salCouldNotOpenSource;

  /// No description provided for @tnPredictionWon.
  ///
  /// In en, this message translates to:
  /// **'Prediction won'**
  String get tnPredictionWon;

  /// No description provided for @tnPredictionLost.
  ///
  /// In en, this message translates to:
  /// **'Prediction lost'**
  String get tnPredictionLost;

  /// No description provided for @tnPredictionSettled.
  ///
  /// In en, this message translates to:
  /// **'Prediction settled'**
  String get tnPredictionSettled;

  /// No description provided for @tnPredictionBought.
  ///
  /// In en, this message translates to:
  /// **'Prediction bought'**
  String get tnPredictionBought;

  /// No description provided for @tnPredictionSold.
  ///
  /// In en, this message translates to:
  /// **'Prediction sold'**
  String get tnPredictionSold;

  /// No description provided for @tnTradeClosedProfit.
  ///
  /// In en, this message translates to:
  /// **'Trade closed in profit'**
  String get tnTradeClosedProfit;

  /// No description provided for @tnTradeClosed.
  ///
  /// In en, this message translates to:
  /// **'Trade closed'**
  String get tnTradeClosed;

  /// No description provided for @tnClosingFill.
  ///
  /// In en, this message translates to:
  /// **'Closing fill'**
  String get tnClosingFill;

  /// No description provided for @tnSettlementPayout.
  ///
  /// In en, this message translates to:
  /// **'Settlement payout'**
  String get tnSettlementPayout;

  /// No description provided for @tnPositionCostBasis.
  ///
  /// In en, this message translates to:
  /// **'Position cost basis'**
  String get tnPositionCostBasis;

  /// No description provided for @tnReturnLessCost.
  ///
  /// In en, this message translates to:
  /// **'Return less cost basis'**
  String get tnReturnLessCost;

  /// No description provided for @tnProfitDetails.
  ///
  /// In en, this message translates to:
  /// **'Profit details'**
  String get tnProfitDetails;

  /// No description provided for @tnFeesMayAffect.
  ///
  /// In en, this message translates to:
  /// **'Additional fees may affect net profit'**
  String get tnFeesMayAffect;

  /// No description provided for @tnResult.
  ///
  /// In en, this message translates to:
  /// **'Result'**
  String get tnResult;

  /// No description provided for @tnCheckClaimStatus.
  ///
  /// In en, this message translates to:
  /// **'Open Positions to check claim status'**
  String get tnCheckClaimStatus;

  /// No description provided for @tnNetProfit.
  ///
  /// In en, this message translates to:
  /// **'Net profit'**
  String get tnNetProfit;

  /// No description provided for @tnTradingPnl.
  ///
  /// In en, this message translates to:
  /// **'Trading profits'**
  String get tnTradingPnl;

  /// No description provided for @tnAllTradingFees.
  ///
  /// In en, this message translates to:
  /// **'All trading fees'**
  String get tnAllTradingFees;

  /// No description provided for @tnFunding.
  ///
  /// In en, this message translates to:
  /// **'Funding received / paid'**
  String get tnFunding;

  /// No description provided for @tnIncludes.
  ///
  /// In en, this message translates to:
  /// **'Includes'**
  String get tnIncludes;

  /// No description provided for @tnIncludesAllCloses.
  ///
  /// In en, this message translates to:
  /// **'Opening, partial closes and final close'**
  String get tnIncludesAllCloses;

  /// No description provided for @tnClosedPnlExchange.
  ///
  /// In en, this message translates to:
  /// **'Closed profits (exchange)'**
  String get tnClosedPnlExchange;

  /// No description provided for @tnFillFee.
  ///
  /// In en, this message translates to:
  /// **'Fill fee'**
  String get tnFillFee;

  /// No description provided for @tnFilledSize.
  ///
  /// In en, this message translates to:
  /// **'Filled size'**
  String get tnFilledSize;

  /// No description provided for @tnFillPrice.
  ///
  /// In en, this message translates to:
  /// **'Fill price'**
  String get tnFillPrice;

  /// No description provided for @tnAccounting.
  ///
  /// In en, this message translates to:
  /// **'Accounting'**
  String get tnAccounting;

  /// No description provided for @tnSeeTradeHistory.
  ///
  /// In en, this message translates to:
  /// **'See trade history for all fees and funding'**
  String get tnSeeTradeHistory;

  /// No description provided for @tnClaimCredited.
  ///
  /// In en, this message translates to:
  /// **'Claim credited'**
  String get tnClaimCredited;

  /// No description provided for @tnAverageFillPrice.
  ///
  /// In en, this message translates to:
  /// **'Average fill price'**
  String get tnAverageFillPrice;

  /// No description provided for @tnTransaction.
  ///
  /// In en, this message translates to:
  /// **'Transaction'**
  String get tnTransaction;

  /// No description provided for @tnFullPosition.
  ///
  /// In en, this message translates to:
  /// **'Full position'**
  String get tnFullPosition;

  /// No description provided for @tnPrediction.
  ///
  /// In en, this message translates to:
  /// **'Prediction'**
  String get tnPrediction;

  /// No description provided for @txValueAtTx.
  ///
  /// In en, this message translates to:
  /// **'Value at tx: {value}  ({change}%)'**
  String txValueAtTx(String value, String change);

  /// No description provided for @txTypeToken.
  ///
  /// In en, this message translates to:
  /// **'Token'**
  String get txTypeToken;

  /// No description provided for @txTypeOnChainWithdrawal.
  ///
  /// In en, this message translates to:
  /// **'On-Chain Withdrawal'**
  String get txTypeOnChainWithdrawal;

  /// No description provided for @txTypeOnChain.
  ///
  /// In en, this message translates to:
  /// **'On-Chain'**
  String get txTypeOnChain;

  /// No description provided for @txTypeUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get txTypeUnknown;

  /// No description provided for @openInvestPlacementFailed.
  ///
  /// In en, this message translates to:
  /// **'Placement failed'**
  String get openInvestPlacementFailed;

  /// No description provided for @openInvestUpdatingPosition.
  ///
  /// In en, this message translates to:
  /// **'Updating position…'**
  String get openInvestUpdatingPosition;

  /// No description provided for @openInvestOpenPredictions.
  ///
  /// In en, this message translates to:
  /// **'Open predictions'**
  String get openInvestOpenPredictions;

  /// No description provided for @openInvestPositionsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Positions unavailable'**
  String get openInvestPositionsUnavailable;

  /// No description provided for @openInvestNoOpenPredictions.
  ///
  /// In en, this message translates to:
  /// **'No open predictions'**
  String get openInvestNoOpenPredictions;

  /// No description provided for @openInvestNoOpenInvestments.
  ///
  /// In en, this message translates to:
  /// **'No open investments'**
  String get openInvestNoOpenInvestments;

  /// No description provided for @openInvestHeld.
  ///
  /// In en, this message translates to:
  /// **'{amount} held'**
  String openInvestHeld(String amount);

  /// No description provided for @walletNotFound.
  ///
  /// In en, this message translates to:
  /// **'Wallet not found'**
  String get walletNotFound;

  /// No description provided for @settingsSupportInfo.
  ///
  /// In en, this message translates to:
  /// **'Support info'**
  String get settingsSupportInfo;

  /// No description provided for @settingsAppVersion.
  ///
  /// In en, this message translates to:
  /// **'App version'**
  String get settingsAppVersion;

  /// No description provided for @settingsAffiliateId.
  ///
  /// In en, this message translates to:
  /// **'User number'**
  String get settingsAffiliateId;

  /// No description provided for @settingsAffiliateIdNotRegistered.
  ///
  /// In en, this message translates to:
  /// **'Not registered yet'**
  String get settingsAffiliateIdNotRegistered;

  /// No description provided for @feeVendorLightningRouting.
  ///
  /// In en, this message translates to:
  /// **'Lightning routing'**
  String get feeVendorLightningRouting;

  /// No description provided for @liveSince.
  ///
  /// In en, this message translates to:
  /// **'since {time}'**
  String liveSince(String time);

  /// No description provided for @jadeBluetoothPermission.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth permission denied. Please enable it in Settings.'**
  String get jadeBluetoothPermission;

  /// No description provided for @jadeBluetoothOff.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth is unavailable. Please turn on Bluetooth and try again.'**
  String get jadeBluetoothOff;

  /// No description provided for @jadeScanFailed.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth scan failed. Please try again.'**
  String get jadeScanFailed;

  /// No description provided for @jadeDisconnected.
  ///
  /// In en, this message translates to:
  /// **'Jade disconnected. Please reconnect and try again.'**
  String get jadeDisconnected;

  /// No description provided for @jadePinAuthFailed.
  ///
  /// In en, this message translates to:
  /// **'PIN authentication failed. Please try again.'**
  String get jadePinAuthFailed;

  /// No description provided for @jadeNotConnected.
  ///
  /// In en, this message translates to:
  /// **'Jade not connected or authenticated'**
  String get jadeNotConnected;

  /// No description provided for @jadeCancelledOnDevice.
  ///
  /// In en, this message translates to:
  /// **'Operation was cancelled on the Jade device.'**
  String get jadeCancelledOnDevice;

  /// No description provided for @jadeBadParams.
  ///
  /// In en, this message translates to:
  /// **'Invalid parameters sent to Jade. Please try again.'**
  String get jadeBadParams;

  /// No description provided for @jadeCommunicationError.
  ///
  /// In en, this message translates to:
  /// **'Communication error with Jade. Please reconnect.'**
  String get jadeCommunicationError;

  /// No description provided for @jadeLocked.
  ///
  /// In en, this message translates to:
  /// **'Jade is not unlocked. Please enter your PIN.'**
  String get jadeLocked;

  /// No description provided for @jadeWrongPin.
  ///
  /// In en, this message translates to:
  /// **'Wrong PIN entered. Note: 3 failed attempts will reset the device.'**
  String get jadeWrongPin;

  /// No description provided for @jadeNotAJade.
  ///
  /// In en, this message translates to:
  /// **'Device is not a Blockstream Jade. Please check your device.'**
  String get jadeNotAJade;

  /// No description provided for @jadeNotFound.
  ///
  /// In en, this message translates to:
  /// **'No Jade found. Please check:\n1. Jade is powered on\n2. Bluetooth is enabled on Jade and your phone\n\nTip: You can also use QR Mode to scan your xpub.'**
  String get jadeNotFound;

  /// No description provided for @jadePinServerUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Cannot reach PIN server. Check your internet or use QR Mode.'**
  String get jadePinServerUnreachable;

  /// No description provided for @jadePinServerEmpty.
  ///
  /// In en, this message translates to:
  /// **'PIN server returned an empty response. Check your internet connection or try QR Mode.'**
  String get jadePinServerEmpty;

  /// No description provided for @jadePinServerBlockstream.
  ///
  /// In en, this message translates to:
  /// **'Cannot reach Blockstream PIN server. Check your internet connection or use QR Mode instead.'**
  String get jadePinServerBlockstream;

  /// No description provided for @betConfirmedAppearing.
  ///
  /// In en, this message translates to:
  /// **'Confirmed. Appearing in your predictions…'**
  String get betConfirmedAppearing;

  /// No description provided for @hlDepositArrivedPricesMoved.
  ///
  /// In en, this message translates to:
  /// **'Your deposit arrived. Prices moved since you confirmed. Open the order again to place it.'**
  String get hlDepositArrivedPricesMoved;

  /// No description provided for @hlFundsTimeout.
  ///
  /// In en, this message translates to:
  /// **'Funds didn\'t arrive in time. Try again.'**
  String get hlFundsTimeout;

  /// No description provided for @betAutofireFundsTimeout.
  ///
  /// In en, this message translates to:
  /// **'The prediction couldn\'t be placed automatically. Your money stays available in Dollars, and placing it again uses it first. It should be instant.'**
  String get betAutofireFundsTimeout;

  /// No description provided for @betAutofireBookUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Could not reach Polymarket to place the prediction. Your money stays available in Dollars, and trying again uses it first.'**
  String get betAutofireBookUnavailable;

  /// No description provided for @moveInvestingDepositsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Investing deposits are temporarily unavailable.'**
  String get moveInvestingDepositsUnavailable;

  /// No description provided for @movePredictionsWalletNotReady.
  ///
  /// In en, this message translates to:
  /// **'Predictions wallet is not ready yet.'**
  String get movePredictionsWalletNotReady;

  /// Move sheet: setup of the Predictions account failed on a Polygon read or the network before anything was quoted or sent.
  ///
  /// In en, this message translates to:
  /// **'Predictions couldn\'t be reached right now. Nothing was sent. Check your connection and try again.'**
  String get predictionsUnreachableNothingSent;

  /// No description provided for @moveDepositRouteUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This deposit route is temporarily unavailable. Try again later.'**
  String get moveDepositRouteUnavailable;

  /// No description provided for @moveWalletNotReady.
  ///
  /// In en, this message translates to:
  /// **'Wallet not ready yet. Try again in a moment.'**
  String get moveWalletNotReady;

  /// No description provided for @moveSelectCurrency.
  ///
  /// In en, this message translates to:
  /// **'Select currency'**
  String get moveSelectCurrency;

  /// No description provided for @moveLedgerMakeFundsAvailable.
  ///
  /// In en, this message translates to:
  /// **'Open Predictions and choose Make funds available to confirm on your Ledger.'**
  String get moveLedgerMakeFundsAvailable;

  /// No description provided for @moveEstimatedConversionCost.
  ///
  /// In en, this message translates to:
  /// **'Estimated conversion cost'**
  String get moveEstimatedConversionCost;

  /// No description provided for @moveNotQuoted.
  ///
  /// In en, this message translates to:
  /// **'Not quoted'**
  String get moveNotQuoted;

  /// No description provided for @moveCashAppMayCharge.
  ///
  /// In en, this message translates to:
  /// **'Cash App may charge additional fees.'**
  String get moveCashAppMayCharge;

  /// No description provided for @moveAvailableCaption.
  ///
  /// In en, this message translates to:
  /// **'available'**
  String get moveAvailableCaption;

  /// No description provided for @moveFeeAbout.
  ///
  /// In en, this message translates to:
  /// **'Fee about {amount}'**
  String moveFeeAbout(String amount);

  /// No description provided for @moveActionWithAmount.
  ///
  /// In en, this message translates to:
  /// **'{action} {amount}'**
  String moveActionWithAmount(String action, String amount);

  /// No description provided for @moveAmountFrom.
  ///
  /// In en, this message translates to:
  /// **'{amount} from {source}'**
  String moveAmountFrom(String amount, String source);

  /// No description provided for @moveAmountTo.
  ///
  /// In en, this message translates to:
  /// **'{amount} to {destination}'**
  String moveAmountTo(String amount, String destination);

  /// No description provided for @moveBankComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Bank transfers are coming soon.'**
  String get moveBankComingSoon;

  /// No description provided for @moveShownBeforeSigning.
  ///
  /// In en, this message translates to:
  /// **'Shown before signing'**
  String get moveShownBeforeSigning;

  /// No description provided for @movePurchaseFee.
  ///
  /// In en, this message translates to:
  /// **'Purchase fee'**
  String get movePurchaseFee;

  /// No description provided for @moveAddFunds.
  ///
  /// In en, this message translates to:
  /// **'Add funds'**
  String get moveAddFunds;

  /// No description provided for @moveHintAWallet.
  ///
  /// In en, this message translates to:
  /// **'a wallet'**
  String get moveHintAWallet;

  /// No description provided for @moveHintTwo.
  ///
  /// In en, this message translates to:
  /// **'{first} or {second}'**
  String moveHintTwo(String first, String second);

  /// No description provided for @moveHintFrom.
  ///
  /// In en, this message translates to:
  /// **'Pick where the money comes from: {list}.'**
  String moveHintFrom(String list);

  /// No description provided for @moveBuyFrom.
  ///
  /// In en, this message translates to:
  /// **'Buy from'**
  String get moveBuyFrom;

  /// No description provided for @moveMoveFrom.
  ///
  /// In en, this message translates to:
  /// **'Move from'**
  String get moveMoveFrom;

  /// No description provided for @moveMoveTo.
  ///
  /// In en, this message translates to:
  /// **'Move to'**
  String get moveMoveTo;

  /// No description provided for @moveSelectedBadge.
  ///
  /// In en, this message translates to:
  /// **'SELECTED'**
  String get moveSelectedBadge;

  /// No description provided for @durationShortMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count}m'**
  String durationShortMinutes(int count);

  /// No description provided for @predictLiveRound.
  ///
  /// In en, this message translates to:
  /// **'Live round'**
  String get predictLiveRound;

  /// No description provided for @predictUpOrDown.
  ///
  /// In en, this message translates to:
  /// **'{asset} Up or Down {minutes}m'**
  String predictUpOrDown(String asset, int minutes);

  /// No description provided for @predictTargetPrice.
  ///
  /// In en, this message translates to:
  /// **'Target {price}'**
  String predictTargetPrice(String price);

  /// Label before the up/down marks showing how the last few windows of a crypto Up or Down market ended.
  ///
  /// In en, this message translates to:
  /// **'Past rounds'**
  String get predictPastRounds;

  /// No description provided for @predictNoOpenMarketsCategory.
  ///
  /// In en, this message translates to:
  /// **'No open markets in this category right now'**
  String get predictNoOpenMarketsCategory;

  /// No description provided for @predictSharesCount.
  ///
  /// In en, this message translates to:
  /// **'{count} shares'**
  String predictSharesCount(String count);

  /// No description provided for @predictStartsIn.
  ///
  /// In en, this message translates to:
  /// **'Starts in {time}'**
  String predictStartsIn(String time);

  /// No description provided for @predictLiveEndsIn.
  ///
  /// In en, this message translates to:
  /// **'Live · Ends in {time}'**
  String predictLiveEndsIn(String time);

  /// No description provided for @predictEndsIn.
  ///
  /// In en, this message translates to:
  /// **'Ends in {time}'**
  String predictEndsIn(String time);

  /// No description provided for @predictYesChance.
  ///
  /// In en, this message translates to:
  /// **'Yes chance'**
  String get predictYesChance;

  /// No description provided for @predictOutcomeLeading.
  ///
  /// In en, this message translates to:
  /// **'{outcome} leading'**
  String predictOutcomeLeading(String outcome);

  /// No description provided for @betSlipBalanceUpdating.
  ///
  /// In en, this message translates to:
  /// **'Updating balance…'**
  String get betSlipBalanceUpdating;

  /// No description provided for @betSlipAvailableAmount.
  ///
  /// In en, this message translates to:
  /// **'Available {amount}'**
  String betSlipAvailableAmount(String amount);

  /// No description provided for @betSlipAdvancedTitle.
  ///
  /// In en, this message translates to:
  /// **'Advanced prediction'**
  String get betSlipAdvancedTitle;

  /// No description provided for @betSlipLimitAt.
  ///
  /// In en, this message translates to:
  /// **'Limit · {price}'**
  String betSlipLimitAt(String price);

  /// No description provided for @betSlipLimitExplainer.
  ///
  /// In en, this message translates to:
  /// **'Rests at your price until it fills or you cancel it. It may never fill.'**
  String get betSlipLimitExplainer;

  /// No description provided for @betSlipMarketExplainer.
  ///
  /// In en, this message translates to:
  /// **'Fills right away at the current market price, paying up to {slippage}% more if the price moves before it lands.'**
  String betSlipMarketExplainer(String slippage);

  /// No description provided for @slipExpertSettings.
  ///
  /// In en, this message translates to:
  /// **'Expert settings'**
  String get slipExpertSettings;

  /// No description provided for @betSlipEstimatedShares.
  ///
  /// In en, this message translates to:
  /// **'Estimated shares'**
  String get betSlipEstimatedShares;

  /// No description provided for @betSlipFromPredictions.
  ///
  /// In en, this message translates to:
  /// **'From Predictions'**
  String get betSlipFromPredictions;

  /// No description provided for @marketCardStartsIn.
  ///
  /// In en, this message translates to:
  /// **'Starts in {time}'**
  String marketCardStartsIn(String time);

  /// No description provided for @marketCardStartsOn.
  ///
  /// In en, this message translates to:
  /// **'Starts {date}'**
  String marketCardStartsOn(String date);

  /// No description provided for @marketCardSoon.
  ///
  /// In en, this message translates to:
  /// **'soon'**
  String get marketCardSoon;

  /// No description provided for @pmOrdersConnectLedger.
  ///
  /// In en, this message translates to:
  /// **'Connect Predictions trading for this Ledger to load orders.'**
  String get pmOrdersConnectLedger;

  /// No description provided for @pmOrdersCancelAllFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not cancel all orders. Try again.'**
  String get pmOrdersCancelAllFailed;

  /// No description provided for @ordersCancelAll.
  ///
  /// In en, this message translates to:
  /// **'Cancel all'**
  String get ordersCancelAll;

  /// No description provided for @betHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Prediction history'**
  String get betHistoryTitle;

  /// No description provided for @betHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No predictions yet'**
  String get betHistoryEmpty;

  /// No description provided for @betHistoryEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Your placed, won and lost predictions will show here.'**
  String get betHistoryEmptyBody;

  /// No description provided for @groupNoMatchesIn.
  ///
  /// In en, this message translates to:
  /// **'No matches in {title}'**
  String groupNoMatchesIn(String title);

  /// No description provided for @groupSearchIn.
  ///
  /// In en, this message translates to:
  /// **'Search {title}'**
  String groupSearchIn(String title);

  /// No description provided for @clearRulesTitle.
  ///
  /// In en, this message translates to:
  /// **'Market rules'**
  String get clearRulesTitle;

  /// No description provided for @clearRulesUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The full resolution rules could not be loaded right now. You can still clear this position.'**
  String get clearRulesUnavailable;

  /// No description provided for @marketResolved.
  ///
  /// In en, this message translates to:
  /// **'Market resolved'**
  String get marketResolved;

  /// No description provided for @slipDependsOnPosition.
  ///
  /// In en, this message translates to:
  /// **'Depends on your open position'**
  String get slipDependsOnPosition;

  /// No description provided for @slipEnterLimitPrice.
  ///
  /// In en, this message translates to:
  /// **'Enter a limit price.'**
  String get slipEnterLimitPrice;

  /// No description provided for @slipEnterStartEndPrices.
  ///
  /// In en, this message translates to:
  /// **'Enter start and end prices.'**
  String get slipEnterStartEndPrices;

  /// No description provided for @slipScaleMinOrders.
  ///
  /// In en, this message translates to:
  /// **'Scale needs at least 2 orders.'**
  String get slipScaleMinOrders;

  /// No description provided for @slipTwapDurationRange.
  ///
  /// In en, this message translates to:
  /// **'Duration must be between 5 minutes and 7 days.'**
  String get slipTwapDurationRange;

  /// No description provided for @slipEnterTriggerPrice.
  ///
  /// In en, this message translates to:
  /// **'Enter a trigger price.'**
  String get slipEnterTriggerPrice;

  /// No description provided for @slipTpAboveEntry.
  ///
  /// In en, this message translates to:
  /// **'Take-profit must be above entry.'**
  String get slipTpAboveEntry;

  /// No description provided for @slipTpBelowEntry.
  ///
  /// In en, this message translates to:
  /// **'Take-profit must be below entry.'**
  String get slipTpBelowEntry;

  /// No description provided for @slipSlBelowEntry.
  ///
  /// In en, this message translates to:
  /// **'Stop-loss must be below entry.'**
  String get slipSlBelowEntry;

  /// No description provided for @slipSlAboveEntry.
  ///
  /// In en, this message translates to:
  /// **'Stop-loss must be above entry.'**
  String get slipSlAboveEntry;

  /// No description provided for @slipTrailingBelow100.
  ///
  /// In en, this message translates to:
  /// **'Enter a trailing distance below 100%.'**
  String get slipTrailingBelow100;

  /// No description provided for @slipEnterTrailingDistance.
  ///
  /// In en, this message translates to:
  /// **'Enter a trailing distance.'**
  String get slipEnterTrailingDistance;

  /// No description provided for @slipEnterActivationPrice.
  ///
  /// In en, this message translates to:
  /// **'Enter an activation price.'**
  String get slipEnterActivationPrice;

  /// No description provided for @slipYouHold.
  ///
  /// In en, this message translates to:
  /// **'You hold {size} {coin} ({value}).'**
  String slipYouHold(String size, String coin, String value);

  /// No description provided for @slipYouHoldNone.
  ///
  /// In en, this message translates to:
  /// **'You don\'t hold any {coin} to sell.'**
  String slipYouHoldNone(String coin);

  /// No description provided for @slipWaitingForPrice.
  ///
  /// In en, this message translates to:
  /// **'Waiting for a price…'**
  String get slipWaitingForPrice;

  /// No description provided for @slipAdvancedTitle.
  ///
  /// In en, this message translates to:
  /// **'{side} {coin} · Advanced'**
  String slipAdvancedTitle(String side, String coin);

  /// No description provided for @slipMarketOrder.
  ///
  /// In en, this message translates to:
  /// **'Market order'**
  String get slipMarketOrder;

  /// No description provided for @slipLimitOrder.
  ///
  /// In en, this message translates to:
  /// **'Limit order'**
  String get slipLimitOrder;

  /// No description provided for @slipReduceOnly.
  ///
  /// In en, this message translates to:
  /// **'Reduce only'**
  String get slipReduceOnly;

  /// No description provided for @slipTakeProfitStopLoss.
  ///
  /// In en, this message translates to:
  /// **'Take profit / stop loss'**
  String get slipTakeProfitStopLoss;

  /// No description provided for @slipPostOnly.
  ///
  /// In en, this message translates to:
  /// **'Post only'**
  String get slipPostOnly;

  /// No description provided for @slipMaxSlippageSummary.
  ///
  /// In en, this message translates to:
  /// **'{percent}% max slippage'**
  String slipMaxSlippageSummary(String percent);

  /// No description provided for @slipScaleOrder.
  ///
  /// In en, this message translates to:
  /// **'Scale order'**
  String get slipScaleOrder;

  /// No description provided for @slipStopLimit.
  ///
  /// In en, this message translates to:
  /// **'Stop limit'**
  String get slipStopLimit;

  /// No description provided for @slipStopMarket.
  ///
  /// In en, this message translates to:
  /// **'Stop market'**
  String get slipStopMarket;

  /// No description provided for @slipTakeLimit.
  ///
  /// In en, this message translates to:
  /// **'Take limit'**
  String get slipTakeLimit;

  /// No description provided for @slipTakeMarket.
  ///
  /// In en, this message translates to:
  /// **'Take market'**
  String get slipTakeMarket;

  /// No description provided for @slipTwapOrder.
  ///
  /// In en, this message translates to:
  /// **'TWAP order'**
  String get slipTwapOrder;

  /// No description provided for @slipScale.
  ///
  /// In en, this message translates to:
  /// **'Scale'**
  String get slipScale;

  /// No description provided for @slipProtectPosition.
  ///
  /// In en, this message translates to:
  /// **'Protect this position'**
  String get slipProtectPosition;

  /// No description provided for @slipAttachTrailing.
  ///
  /// In en, this message translates to:
  /// **'Attach trailing stop'**
  String get slipAttachTrailing;

  /// No description provided for @slipTrailingExplainLong.
  ///
  /// In en, this message translates to:
  /// **'Follows the high and sells the position when the price falls by your distance. Placed as soon as the order fills.'**
  String get slipTrailingExplainLong;

  /// No description provided for @slipTrailingExplainShort.
  ///
  /// In en, this message translates to:
  /// **'Follows the low and buys the position back when the price rises by your distance. Placed as soon as the order fills.'**
  String get slipTrailingExplainShort;

  /// No description provided for @slipPercent.
  ///
  /// In en, this message translates to:
  /// **'Percent'**
  String get slipPercent;

  /// No description provided for @slipDistancePercent.
  ///
  /// In en, this message translates to:
  /// **'Distance (%)'**
  String get slipDistancePercent;

  /// No description provided for @slipDistance.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get slipDistance;

  /// No description provided for @slipActivationPrice.
  ///
  /// In en, this message translates to:
  /// **'Activation price'**
  String get slipActivationPrice;

  /// No description provided for @slipStartFollowingAtPrice.
  ///
  /// In en, this message translates to:
  /// **'Start following at a price'**
  String get slipStartFollowingAtPrice;

  /// No description provided for @slipTrailingNotPlaced.
  ///
  /// In en, this message translates to:
  /// **'The order filled, but the trailing stop was not placed: {reason}'**
  String slipTrailingNotPlaced(String reason);

  /// No description provided for @slipCross.
  ///
  /// In en, this message translates to:
  /// **'Cross'**
  String get slipCross;

  /// No description provided for @slipIsolated.
  ///
  /// In en, this message translates to:
  /// **'Isolated'**
  String get slipIsolated;

  /// No description provided for @slipMaxLeverage.
  ///
  /// In en, this message translates to:
  /// **'Max {leverage}x'**
  String slipMaxLeverage(String leverage);

  /// No description provided for @slipIsolatedOnly.
  ///
  /// In en, this message translates to:
  /// **'Isolated margin only. This market doesn\'t support cross margin.'**
  String get slipIsolatedOnly;

  /// No description provided for @slipHeld.
  ///
  /// In en, this message translates to:
  /// **'Held: {amount}'**
  String slipHeld(String amount);

  /// No description provided for @slipTotalMargin.
  ///
  /// In en, this message translates to:
  /// **'Total margin'**
  String get slipTotalMargin;

  /// No description provided for @slipStartPrice.
  ///
  /// In en, this message translates to:
  /// **'Start price'**
  String get slipStartPrice;

  /// No description provided for @slipEndPrice.
  ///
  /// In en, this message translates to:
  /// **'End price'**
  String get slipEndPrice;

  /// No description provided for @slipNumberOfOrders.
  ///
  /// In en, this message translates to:
  /// **'Number of orders'**
  String get slipNumberOfOrders;

  /// No description provided for @slipTwapMinutes.
  ///
  /// In en, this message translates to:
  /// **'Duration (minutes, min 5)'**
  String get slipTwapMinutes;

  /// No description provided for @slipRandomizeTiming.
  ///
  /// In en, this message translates to:
  /// **'Randomize sub-order timing'**
  String get slipRandomizeTiming;

  /// No description provided for @slipTriggerPrice.
  ///
  /// In en, this message translates to:
  /// **'Trigger price'**
  String get slipTriggerPrice;

  /// No description provided for @slipPostOnlyOption.
  ///
  /// In en, this message translates to:
  /// **'Post-only (maker, ALO)'**
  String get slipPostOnlyOption;

  /// No description provided for @slipReduceOnlyOption.
  ///
  /// In en, this message translates to:
  /// **'Reduce-only (never opens a new position)'**
  String get slipReduceOnlyOption;

  /// No description provided for @slipTimeInForce.
  ///
  /// In en, this message translates to:
  /// **'Time in force'**
  String get slipTimeInForce;

  /// No description provided for @slipAttachTpSl.
  ///
  /// In en, this message translates to:
  /// **'Attach take-profit / stop-loss'**
  String get slipAttachTpSl;

  /// No description provided for @slipTakeProfitPrice.
  ///
  /// In en, this message translates to:
  /// **'Take-profit price'**
  String get slipTakeProfitPrice;

  /// No description provided for @slipStopLossPrice.
  ///
  /// In en, this message translates to:
  /// **'Stop-loss price'**
  String get slipStopLossPrice;

  /// No description provided for @slipVerbBuys.
  ///
  /// In en, this message translates to:
  /// **'buys'**
  String get slipVerbBuys;

  /// No description provided for @slipVerbSells.
  ///
  /// In en, this message translates to:
  /// **'sells'**
  String get slipVerbSells;

  /// No description provided for @slipVerbGoesLong.
  ///
  /// In en, this message translates to:
  /// **'goes long'**
  String get slipVerbGoesLong;

  /// No description provided for @slipVerbGoesShort.
  ///
  /// In en, this message translates to:
  /// **'goes short'**
  String get slipVerbGoesShort;

  /// No description provided for @slipMarginCross.
  ///
  /// In en, this message translates to:
  /// **'cross'**
  String get slipMarginCross;

  /// No description provided for @slipMarginIsolated.
  ///
  /// In en, this message translates to:
  /// **'isolated'**
  String get slipMarginIsolated;

  /// No description provided for @slipLeverageSuffix.
  ///
  /// In en, this message translates to:
  /// **' at {leverage}x {mode} margin'**
  String slipLeverageSuffix(String leverage, String mode);

  /// No description provided for @slipReduceSentence.
  ///
  /// In en, this message translates to:
  /// **' It can only reduce your position, never open one.'**
  String get slipReduceSentence;

  /// No description provided for @slipTpSlSentence.
  ///
  /// In en, this message translates to:
  /// **' A take-profit and stop-loss are attached and close the position when hit.'**
  String get slipTpSlSentence;

  /// No description provided for @slipAction.
  ///
  /// In en, this message translates to:
  /// **'{verb} {coin}{leverage}'**
  String slipAction(String verb, String coin, String leverage);

  /// No description provided for @slipSliceAction.
  ///
  /// In en, this message translates to:
  /// **'{verb} a slice of {coin}{leverage}'**
  String slipSliceAction(String verb, String coin, String leverage);

  /// No description provided for @slipExplainMarket.
  ///
  /// In en, this message translates to:
  /// **'Executes now at the best available price, up to {slippage}% from the current price; it {action}.{extra}'**
  String slipExplainMarket(String slippage, String action, String extra);

  /// No description provided for @slipTifIoc.
  ///
  /// In en, this message translates to:
  /// **' Anything not filled immediately is cancelled.'**
  String get slipTifIoc;

  /// No description provided for @slipTifAlo.
  ///
  /// In en, this message translates to:
  /// **' It only ever rests on the book (post-only), so it pays the maker fee.'**
  String get slipTifAlo;

  /// No description provided for @slipTifGtc.
  ///
  /// In en, this message translates to:
  /// **' It rests on the book until filled or cancelled.'**
  String get slipTifGtc;

  /// No description provided for @slipExplainLimit.
  ///
  /// In en, this message translates to:
  /// **'Rests at {price} and fills only at that price or better; it {action}.{extra}'**
  String slipExplainLimit(String price, String action, String extra);

  /// No description provided for @slipExplainScale.
  ///
  /// In en, this message translates to:
  /// **'Places {count} limit orders spread between {start} and {end}; each {action}.{extra}'**
  String slipExplainScale(
      int count, String start, String end, String action, String extra);

  /// No description provided for @slipExplainTwap.
  ///
  /// In en, this message translates to:
  /// **'Splits the order into small market orders over {minutes} minutes to track the average price; it {action}.{extra}'**
  String slipExplainTwap(int minutes, String action, String extra);

  /// No description provided for @slipExplainStopMarket.
  ///
  /// In en, this message translates to:
  /// **'Waits until {coin} trades at {trigger}, then sends a market order that {action}.{extra}'**
  String slipExplainStopMarket(
      String coin, String trigger, String action, String extra);

  /// No description provided for @slipExplainStopLimit.
  ///
  /// In en, this message translates to:
  /// **'Waits until {coin} trades at {trigger}, then places a limit order at {limit} that {action}.{extra}'**
  String slipExplainStopLimit(
      String coin, String trigger, String limit, String action, String extra);

  /// No description provided for @slipExplainTakeMarket.
  ///
  /// In en, this message translates to:
  /// **'Takes profit: once {coin} reaches {trigger}, a market order {action}.{extra}'**
  String slipExplainTakeMarket(
      String coin, String trigger, String action, String extra);

  /// No description provided for @slipExplainTakeLimit.
  ///
  /// In en, this message translates to:
  /// **'Takes profit: once {coin} reaches {trigger}, a limit order at {limit} {action}.{extra}'**
  String slipExplainTakeLimit(
      String coin, String trigger, String limit, String action, String extra);

  /// No description provided for @slipPositionValue.
  ///
  /// In en, this message translates to:
  /// **'Position value'**
  String get slipPositionValue;

  /// No description provided for @slipEstLiquidation.
  ///
  /// In en, this message translates to:
  /// **'Est. liquidation'**
  String get slipEstLiquidation;

  /// No description provided for @slipNotional.
  ///
  /// In en, this message translates to:
  /// **'Notional'**
  String get slipNotional;

  /// No description provided for @slipEstEntry.
  ///
  /// In en, this message translates to:
  /// **'Est. entry'**
  String get slipEstEntry;

  /// No description provided for @slipRange.
  ///
  /// In en, this message translates to:
  /// **'Range'**
  String get slipRange;

  /// No description provided for @slipLegsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} legs'**
  String slipLegsCount(int count);

  /// No description provided for @slipOver.
  ///
  /// In en, this message translates to:
  /// **'Over'**
  String get slipOver;

  /// No description provided for @slipMinutesValue.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String slipMinutesValue(int minutes);

  /// No description provided for @slipTrigger.
  ///
  /// In en, this message translates to:
  /// **'Trigger'**
  String get slipTrigger;

  /// No description provided for @slipLiqNoteCross.
  ///
  /// In en, this message translates to:
  /// **'Estimated from your account equity, your leverage and Hyperliquid\'s maintenance margin (half the initial margin at max leverage). Other positions, fees and funding move it; the venue sets the final figure after execution.'**
  String get slipLiqNoteCross;

  /// No description provided for @slipLiqNoteIsolated.
  ///
  /// In en, this message translates to:
  /// **'Estimated from your margin, your leverage and Hyperliquid\'s maintenance margin (half the initial margin at max leverage). Fees, funding and large-position tiers move it; the venue sets the final figure after execution.'**
  String get slipLiqNoteIsolated;

  /// No description provided for @slipWideSpread.
  ///
  /// In en, this message translates to:
  /// **'Wide spread: {percent}%. Market orders here can fill noticeably away from the mid price.'**
  String slipWideSpread(String percent);

  /// No description provided for @slipCtaLimit.
  ///
  /// In en, this message translates to:
  /// **'Place {side} {coin} limit'**
  String slipCtaLimit(String side, String coin);

  /// No description provided for @slipCtaScale.
  ///
  /// In en, this message translates to:
  /// **'Place {count} scaled {side} orders'**
  String slipCtaScale(int count, String side);

  /// No description provided for @slipCtaTwap.
  ///
  /// In en, this message translates to:
  /// **'Start TWAP · {minutes}m'**
  String slipCtaTwap(int minutes);

  /// No description provided for @slipCtaStop.
  ///
  /// In en, this message translates to:
  /// **'Place stop order'**
  String get slipCtaStop;

  /// No description provided for @slipCtaTakeProfit.
  ///
  /// In en, this message translates to:
  /// **'Place take-profit'**
  String get slipCtaTakeProfit;

  /// No description provided for @closeMarketUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Market unavailable. Try again later.'**
  String get closeMarketUnavailable;

  /// No description provided for @closeOrderDetailsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Order details unavailable for this market.'**
  String get closeOrderDetailsUnavailable;

  /// No description provided for @closeTitle.
  ///
  /// In en, this message translates to:
  /// **'Close {coin}'**
  String closeTitle(String coin);

  /// No description provided for @closeNowPercent.
  ///
  /// In en, this message translates to:
  /// **'Close {percent}% now'**
  String closeNowPercent(int percent);

  /// No description provided for @closeMarketCta.
  ///
  /// In en, this message translates to:
  /// **'Place market close'**
  String get closeMarketCta;

  /// No description provided for @closeLimitCta.
  ///
  /// In en, this message translates to:
  /// **'Place limit close'**
  String get closeLimitCta;

  /// No description provided for @closeStopMarketCta.
  ///
  /// In en, this message translates to:
  /// **'Place stop market close'**
  String get closeStopMarketCta;

  /// No description provided for @closeStopLimitCta.
  ///
  /// In en, this message translates to:
  /// **'Place stop limit close'**
  String get closeStopLimitCta;

  /// No description provided for @closeTakeMarketCta.
  ///
  /// In en, this message translates to:
  /// **'Place take market close'**
  String get closeTakeMarketCta;

  /// No description provided for @closeTakeLimitCta.
  ///
  /// In en, this message translates to:
  /// **'Place take limit close'**
  String get closeTakeLimitCta;

  /// No description provided for @closeTwapCta.
  ///
  /// In en, this message translates to:
  /// **'Place twap close'**
  String get closeTwapCta;

  /// No description provided for @closeTwapMinutes.
  ///
  /// In en, this message translates to:
  /// **'Duration (minutes, 5–10080)'**
  String get closeTwapMinutes;

  /// No description provided for @trailingClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get trailingClose;

  /// No description provided for @trailingFollowsLowBuys.
  ///
  /// In en, this message translates to:
  /// **'Follows the low, then buys when the price rises by your trailing distance.'**
  String get trailingFollowsLowBuys;

  /// No description provided for @trailingFollowsHighSells.
  ///
  /// In en, this message translates to:
  /// **'Follows the high, then sells when the price falls by your trailing distance.'**
  String get trailingFollowsHighSells;

  /// No description provided for @trailingDistance.
  ///
  /// In en, this message translates to:
  /// **'Trailing distance'**
  String get trailingDistance;

  /// No description provided for @trailingDistanceUsd.
  ///
  /// In en, this message translates to:
  /// **'Distance (USD)'**
  String get trailingDistanceUsd;

  /// No description provided for @trailingActivationPriceUsd.
  ///
  /// In en, this message translates to:
  /// **'Activation price (USD)'**
  String get trailingActivationPriceUsd;

  /// No description provided for @trailingPlace.
  ///
  /// In en, this message translates to:
  /// **'Place trailing stop'**
  String get trailingPlace;

  /// No description provided for @hlOrdersEmpty.
  ///
  /// In en, this message translates to:
  /// **'No resting orders.\nOrders that don\'t fill immediately show up here.'**
  String get hlOrdersEmpty;

  /// No description provided for @hlOrdersStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get hlOrdersStop;

  /// No description provided for @hlOrdersReduceOnly.
  ///
  /// In en, this message translates to:
  /// **'Reduce-only'**
  String get hlOrdersReduceOnly;

  /// No description provided for @hlOrdersTrailingStopMarket.
  ///
  /// In en, this message translates to:
  /// **'Trailing stop market'**
  String get hlOrdersTrailingStopMarket;

  /// No description provided for @hlNoHistoryYet.
  ///
  /// In en, this message translates to:
  /// **'No history yet'**
  String get hlNoHistoryYet;

  /// No description provided for @hlClosePosition.
  ///
  /// In en, this message translates to:
  /// **'Close position'**
  String get hlClosePosition;

  /// No description provided for @hlLongsPayShorts.
  ///
  /// In en, this message translates to:
  /// **'Longs pay shorts'**
  String get hlLongsPayShorts;

  /// No description provided for @hlShortsPayLongs.
  ///
  /// In en, this message translates to:
  /// **'Shorts pay longs'**
  String get hlShortsPayLongs;

  /// No description provided for @hlChartEntry.
  ///
  /// In en, this message translates to:
  /// **'Entry'**
  String get hlChartEntry;

  /// No description provided for @hlChartLiq.
  ///
  /// In en, this message translates to:
  /// **'Liq'**
  String get hlChartLiq;

  /// Investing open-position chart: small caption at the left of the dashed line at the position's entry price, e.g. 'Your entry $64,000'. Mirrors the Predictions position chart's 'Your avg 19¢'. {price} is the formatted price.
  ///
  /// In en, this message translates to:
  /// **'Your entry {price}'**
  String hlChartYourEntry(String price);

  /// Investing market chart: small caption at the left of the dashed line at the position's liquidation price, e.g. 'Liquidation $58,000'. {price} is the formatted price.
  ///
  /// In en, this message translates to:
  /// **'Liquidation {price}'**
  String hlChartLiquidationCaption(String price);

  /// Investing open-position screen: label of the tile with the money the user put into the position (its margin), e.g. 'You put in $6,400.00'. Plain words, no trading jargon.
  ///
  /// In en, this message translates to:
  /// **'You put in'**
  String get hlPositionYouPutIn;

  /// Investing open-position screen: subline under the 'You put in' amount with the position's leverage, e.g. '2x leverage' or '3.5x leverage'. Display only.
  ///
  /// In en, this message translates to:
  /// **'{leverage}x leverage'**
  String hlPositionLeverage(String leverage);

  /// Investing open-position screen: subline under the 'You put in' amount when the position has no leverage (1x).
  ///
  /// In en, this message translates to:
  /// **'No leverage'**
  String get hlPositionNoLeverage;

  /// Investing open-position screen: subline under 'You put in': what that money is worth now (margin plus the open profit or loss), e.g. 'Worth $7,400.00 now'.
  ///
  /// In en, this message translates to:
  /// **'Worth {amount} now'**
  String hlPositionWorthNow(String amount);

  /// Investing open-position screen: the open result in plain words when it is a gain, e.g. 'Profit +$1,000.00 (+15.6%)'. {amount} is signed money, {percent} the signed return on what was put in.
  ///
  /// In en, this message translates to:
  /// **'Profit {amount} ({percent})'**
  String hlPositionProfit(String amount, String percent);

  /// Investing open-position screen: the open result in plain words when it is a loss, e.g. 'Loss −$500.00 (−7.8%)'. {amount} is signed money, {percent} the signed return on what was put in.
  ///
  /// In en, this message translates to:
  /// **'Loss {amount} ({percent})'**
  String hlPositionLoss(String amount, String percent);

  /// No description provided for @hlChartTrail.
  ///
  /// In en, this message translates to:
  /// **'Trail'**
  String get hlChartTrail;

  /// No description provided for @hlChartStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get hlChartStop;

  /// No description provided for @hlTakeProfit.
  ///
  /// In en, this message translates to:
  /// **'Take profit'**
  String get hlTakeProfit;

  /// No description provided for @hlStopLoss.
  ///
  /// In en, this message translates to:
  /// **'Stop loss'**
  String get hlStopLoss;

  /// No description provided for @hlBuyLimit.
  ///
  /// In en, this message translates to:
  /// **'Buy limit'**
  String get hlBuyLimit;

  /// No description provided for @hlSellLimit.
  ///
  /// In en, this message translates to:
  /// **'Sell limit'**
  String get hlSellLimit;

  /// No description provided for @hlOrderBookUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Order book unavailable'**
  String get hlOrderBookUnavailable;

  /// No description provided for @hlOrderBook.
  ///
  /// In en, this message translates to:
  /// **'Order book'**
  String get hlOrderBook;

  /// No description provided for @hlEmptyBook.
  ///
  /// In en, this message translates to:
  /// **'Empty book'**
  String get hlEmptyBook;

  /// No description provided for @hlSpread.
  ///
  /// In en, this message translates to:
  /// **'Spread'**
  String get hlSpread;

  /// No description provided for @hlRecentTrades.
  ///
  /// In en, this message translates to:
  /// **'Recent trades'**
  String get hlRecentTrades;

  /// No description provided for @hlWaitingNextTrade.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the next trade'**
  String get hlWaitingNextTrade;

  /// No description provided for @hlMark.
  ///
  /// In en, this message translates to:
  /// **'Mark'**
  String get hlMark;

  /// No description provided for @hlOpenInterest.
  ///
  /// In en, this message translates to:
  /// **'Open interest'**
  String get hlOpenInterest;

  /// No description provided for @hlFunding.
  ///
  /// In en, this message translates to:
  /// **'Funding'**
  String get hlFunding;

  /// No description provided for @hlChartBoughtSize.
  ///
  /// In en, this message translates to:
  /// **'Bought {size}'**
  String hlChartBoughtSize(String size);

  /// No description provided for @hlChartSoldSize.
  ///
  /// In en, this message translates to:
  /// **'Sold {size}'**
  String hlChartSoldSize(String size);

  /// No description provided for @hlChartYouTraded.
  ///
  /// In en, this message translates to:
  /// **'You traded here'**
  String get hlChartYouTraded;

  /// No description provided for @hlChartYouBought.
  ///
  /// In en, this message translates to:
  /// **'You bought here'**
  String get hlChartYouBought;

  /// No description provided for @hlChartYouSold.
  ///
  /// In en, this message translates to:
  /// **'You sold here'**
  String get hlChartYouSold;

  /// Investing chart fill tooltip headline: a fill that opened a long position. {size} is the size with the symbol, e.g. '0.5 ETH'.
  ///
  /// In en, this message translates to:
  /// **'Opened long {size}'**
  String hlChartOpenedLong(String size);

  /// No description provided for @hlChartOpenedShort.
  ///
  /// In en, this message translates to:
  /// **'Opened short {size}'**
  String hlChartOpenedShort(String size);

  /// No description provided for @hlChartAddedLong.
  ///
  /// In en, this message translates to:
  /// **'Added to long {size}'**
  String hlChartAddedLong(String size);

  /// No description provided for @hlChartAddedShort.
  ///
  /// In en, this message translates to:
  /// **'Added to short {size}'**
  String hlChartAddedShort(String size);

  /// No description provided for @hlChartReducedLong.
  ///
  /// In en, this message translates to:
  /// **'Reduced long {size}'**
  String hlChartReducedLong(String size);

  /// No description provided for @hlChartReducedShort.
  ///
  /// In en, this message translates to:
  /// **'Reduced short {size}'**
  String hlChartReducedShort(String size);

  /// No description provided for @hlChartClosedLong.
  ///
  /// In en, this message translates to:
  /// **'Closed long {size}'**
  String hlChartClosedLong(String size);

  /// No description provided for @hlChartClosedShort.
  ///
  /// In en, this message translates to:
  /// **'Closed short {size}'**
  String hlChartClosedShort(String size);

  /// No description provided for @hlChartFlippedLong.
  ///
  /// In en, this message translates to:
  /// **'Flipped to long {size}'**
  String hlChartFlippedLong(String size);

  /// No description provided for @hlChartFlippedShort.
  ///
  /// In en, this message translates to:
  /// **'Flipped to short {size}'**
  String hlChartFlippedShort(String size);

  /// Investing chart fill tooltip headline: a liquidation fill. {size} is the size with the symbol.
  ///
  /// In en, this message translates to:
  /// **'Liquidated {size}'**
  String hlChartLiquidatedSize(String size);

  /// Investing chart: caption over a bar where the user opened or added to a long.
  ///
  /// In en, this message translates to:
  /// **'You went long here'**
  String get hlChartYouWentLong;

  /// Investing chart: caption over a bar where the user opened or added to a short.
  ///
  /// In en, this message translates to:
  /// **'You went short here'**
  String get hlChartYouWentShort;

  /// Investing chart: caption over a bar where the user closed or reduced a position.
  ///
  /// In en, this message translates to:
  /// **'You closed here'**
  String get hlChartYouClosedHere;

  /// No description provided for @hlWithdrawalsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Withdrawals are temporarily unavailable. Try again later.'**
  String get hlWithdrawalsUnavailable;

  /// No description provided for @hlNoMarketsNow.
  ///
  /// In en, this message translates to:
  /// **'No markets to show right now'**
  String get hlNoMarketsNow;

  /// No description provided for @hlChartFillTitle.
  ///
  /// In en, this message translates to:
  /// **'{action}{coin} at {price}'**
  String hlChartFillTitle(String action, String coin, String price);

  /// No description provided for @ledgerSummaryOrder.
  ///
  /// In en, this message translates to:
  /// **'Order'**
  String get ledgerSummaryOrder;

  /// No description provided for @ledgerSummaryReduceOnly.
  ///
  /// In en, this message translates to:
  /// **'Reduce only'**
  String get ledgerSummaryReduceOnly;

  /// No description provided for @ledgerSummaryTrailingDistance.
  ///
  /// In en, this message translates to:
  /// **'Trailing distance'**
  String get ledgerSummaryTrailingDistance;

  /// No description provided for @ledgerSummaryActivation.
  ///
  /// In en, this message translates to:
  /// **'Activation'**
  String get ledgerSummaryActivation;

  /// No description provided for @ledgerSummaryImmediately.
  ///
  /// In en, this message translates to:
  /// **'Immediately'**
  String get ledgerSummaryImmediately;

  /// No description provided for @ledgerSummaryActivationFeeMax.
  ///
  /// In en, this message translates to:
  /// **'Network activation fee (maximum)'**
  String get ledgerSummaryActivationFeeMax;

  /// No description provided for @ledgerActionMakeFundsAvailable.
  ///
  /// In en, this message translates to:
  /// **'Make funds available for withdrawal'**
  String get ledgerActionMakeFundsAvailable;

  /// No description provided for @ledgerActionWithdrawToBitcoin.
  ///
  /// In en, this message translates to:
  /// **'Withdraw to your Ledger Bitcoin wallet'**
  String get ledgerActionWithdrawToBitcoin;

  /// No description provided for @ledgerTrailingStopSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{side} · Trailing stop · {size}'**
  String ledgerTrailingStopSubtitle(String side, String size);

  /// No description provided for @ledgerFiveMinuteMarkets.
  ///
  /// In en, this message translates to:
  /// **'5 Minute Markets'**
  String get ledgerFiveMinuteMarkets;

  /// No description provided for @builderSetAmount.
  ///
  /// In en, this message translates to:
  /// **'Set amount'**
  String get builderSetAmount;

  /// No description provided for @builderOrderNotPlaced.
  ///
  /// In en, this message translates to:
  /// **'The order could not be placed.'**
  String get builderOrderNotPlaced;

  /// No description provided for @builderBetNotPlaced.
  ///
  /// In en, this message translates to:
  /// **'The prediction could not be placed.'**
  String get builderBetNotPlaced;

  /// No description provided for @builderMarketGone.
  ///
  /// In en, this message translates to:
  /// **'This market is no longer available.'**
  String get builderMarketGone;

  /// No description provided for @builderStepBuild.
  ///
  /// In en, this message translates to:
  /// **'Build portfolio'**
  String get builderStepBuild;

  /// No description provided for @builderStepAmounts.
  ///
  /// In en, this message translates to:
  /// **'Set amounts'**
  String get builderStepAmounts;

  /// No description provided for @builderStepReview.
  ///
  /// In en, this message translates to:
  /// **'Review and place'**
  String get builderStepReview;

  /// No description provided for @builderClearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get builderClearSearch;

  /// No description provided for @builderSearchCoinsStocks.
  ///
  /// In en, this message translates to:
  /// **'Search coins and stocks'**
  String get builderSearchCoinsStocks;

  /// No description provided for @builderNoMarketsNow.
  ///
  /// In en, this message translates to:
  /// **'No markets right now.'**
  String get builderNoMarketsNow;

  /// No description provided for @builderNoMarketsFound.
  ///
  /// In en, this message translates to:
  /// **'No markets found.'**
  String get builderNoMarketsFound;

  /// No description provided for @builderMarketsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Markets could not be loaded. Try again later.'**
  String get builderMarketsLoadFailed;

  /// No description provided for @builderSelectMarkets.
  ///
  /// In en, this message translates to:
  /// **'Select markets'**
  String get builderSelectMarkets;

  /// No description provided for @builderContinueSelected.
  ///
  /// In en, this message translates to:
  /// **'Continue · {count} selected'**
  String builderContinueSelected(int count);

  /// No description provided for @builderChooseMarkets.
  ///
  /// In en, this message translates to:
  /// **'Choose markets to build your portfolio.'**
  String get builderChooseMarkets;

  /// No description provided for @builderReviewPortfolio.
  ///
  /// In en, this message translates to:
  /// **'Review portfolio'**
  String get builderReviewPortfolio;

  /// No description provided for @builderEditAmountSemantics.
  ///
  /// In en, this message translates to:
  /// **'Edit amount, {amount}'**
  String builderEditAmountSemantics(String amount);

  /// No description provided for @builderBuySpot.
  ///
  /// In en, this message translates to:
  /// **'Buy {coin} · Spot'**
  String builderBuySpot(String coin);

  /// No description provided for @builderRemoveMarket.
  ///
  /// In en, this message translates to:
  /// **'Remove market'**
  String get builderRemoveMarket;

  /// No description provided for @builderFailedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} failed. See details above.'**
  String builderFailedCount(int count);

  /// No description provided for @builderAllPlaced.
  ///
  /// In en, this message translates to:
  /// **'Everything was placed.'**
  String get builderAllPlaced;

  /// No description provided for @builderAddToContinue.
  ///
  /// In en, this message translates to:
  /// **'Add {amount} to continue.'**
  String builderAddToContinue(String amount);

  /// No description provided for @builderPlacingProgress.
  ///
  /// In en, this message translates to:
  /// **'Placing {done} of {total}'**
  String builderPlacingProgress(int done, int total);

  /// No description provided for @builderDoneOfTotal.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total}'**
  String builderDoneOfTotal(int done, int total);

  /// No description provided for @builderDepositTo.
  ///
  /// In en, this message translates to:
  /// **'Deposit to {pool}'**
  String builderDepositTo(String pool);

  /// No description provided for @builderPlacePredictions.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Place 1 prediction} other{Place {count} predictions}}'**
  String builderPlacePredictions(int count);

  /// No description provided for @builderPlaceOrders.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Place 1 order} other{Place {count} orders}}'**
  String builderPlaceOrders(int count);

  /// No description provided for @builderAvailableIn.
  ///
  /// In en, this message translates to:
  /// **'{amount} available in {pool}'**
  String builderAvailableIn(String amount, String pool);

  /// No description provided for @importEnterXpub.
  ///
  /// In en, this message translates to:
  /// **'Please enter an xPub'**
  String get importEnterXpub;

  /// No description provided for @importInvalidXpub.
  ///
  /// In en, this message translates to:
  /// **'Invalid Extended Public Key format'**
  String get importInvalidXpub;

  /// No description provided for @importAlreadyImported.
  ///
  /// In en, this message translates to:
  /// **'This wallet is already imported as \"{name}\"'**
  String importAlreadyImported(String name);

  /// No description provided for @importEnterAddress.
  ///
  /// In en, this message translates to:
  /// **'Please enter a Bitcoin address'**
  String get importEnterAddress;

  /// No description provided for @importInvalidAddress.
  ///
  /// In en, this message translates to:
  /// **'Invalid Bitcoin address format'**
  String get importInvalidAddress;

  /// No description provided for @pdfNotTaxShort.
  ///
  /// In en, this message translates to:
  /// **'Not a tax document. For personal orientation only.'**
  String get pdfNotTaxShort;

  /// No description provided for @pdfPage.
  ///
  /// In en, this message translates to:
  /// **'Page {number}'**
  String pdfPage(String number);

  /// No description provided for @pdfPageOf.
  ///
  /// In en, this message translates to:
  /// **'Page {number} of {count}'**
  String pdfPageOf(String number, String count);

  /// No description provided for @pdfTotalReceived.
  ///
  /// In en, this message translates to:
  /// **'Total received'**
  String get pdfTotalReceived;

  /// No description provided for @pdfTotalSent.
  ///
  /// In en, this message translates to:
  /// **'Total sent'**
  String get pdfTotalSent;

  /// No description provided for @pdfNetFlow.
  ///
  /// In en, this message translates to:
  /// **'Net flow'**
  String get pdfNetFlow;

  /// No description provided for @pdfOpeningBalance.
  ///
  /// In en, this message translates to:
  /// **'Opening balance'**
  String get pdfOpeningBalance;

  /// No description provided for @pdfBefore.
  ///
  /// In en, this message translates to:
  /// **'Before {date}'**
  String pdfBefore(String date);

  /// No description provided for @pdfStartOfHistory.
  ///
  /// In en, this message translates to:
  /// **'Start of history'**
  String get pdfStartOfHistory;

  /// No description provided for @pdfClosingBalance.
  ///
  /// In en, this message translates to:
  /// **'Closing balance'**
  String get pdfClosingBalance;

  /// No description provided for @pdfOpeningPlusNet.
  ///
  /// In en, this message translates to:
  /// **'Opening plus net flow'**
  String get pdfOpeningPlusNet;

  /// No description provided for @pdfFeesPaid.
  ///
  /// In en, this message translates to:
  /// **'Fees paid'**
  String get pdfFeesPaid;

  /// No description provided for @pdfPlusVenueFees.
  ///
  /// In en, this message translates to:
  /// **'Plus {amount} venue fees'**
  String pdfPlusVenueFees(String amount);

  /// No description provided for @pdfInvestingRealizedPnl.
  ///
  /// In en, this message translates to:
  /// **'Investing realized PnL'**
  String get pdfInvestingRealizedPnl;

  /// No description provided for @pdfPredictionsNet.
  ///
  /// In en, this message translates to:
  /// **'Predictions net'**
  String get pdfPredictionsNet;

  /// No description provided for @pdfSellsClaimsMinusBets.
  ///
  /// In en, this message translates to:
  /// **'Sells and claims minus predictions placed'**
  String get pdfSellsClaimsMinusBets;

  /// No description provided for @pdfPredictionsClaimed.
  ///
  /// In en, this message translates to:
  /// **'Predictions claimed'**
  String get pdfPredictionsClaimed;

  /// No description provided for @pdfPlacedInBets.
  ///
  /// In en, this message translates to:
  /// **'{amount} placed in predictions'**
  String pdfPlacedInBets(String amount);

  /// No description provided for @pdfLargestTransaction.
  ///
  /// In en, this message translates to:
  /// **'Largest transaction'**
  String get pdfLargestTransaction;

  /// No description provided for @pdfSummary.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get pdfSummary;

  /// No description provided for @pdfSummaryDesc.
  ///
  /// In en, this message translates to:
  /// **'Period totals, balances, fees and realized results'**
  String get pdfSummaryDesc;

  /// No description provided for @pdfYearlyBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Yearly breakdown'**
  String get pdfYearlyBreakdown;

  /// No description provided for @pdfYearlyDesc.
  ///
  /// In en, this message translates to:
  /// **'Annual and quarterly totals by category'**
  String get pdfYearlyDesc;

  /// No description provided for @pdfPortfolioOverview.
  ///
  /// In en, this message translates to:
  /// **'Portfolio overview'**
  String get pdfPortfolioOverview;

  /// No description provided for @pdfPortfolioDesc.
  ///
  /// In en, this message translates to:
  /// **'Wallet allocation and transaction type distribution'**
  String get pdfPortfolioDesc;

  /// No description provided for @pdfActivityAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Activity analysis'**
  String get pdfActivityAnalysis;

  /// No description provided for @pdfActivityDesc.
  ///
  /// In en, this message translates to:
  /// **'Volume patterns and key metrics'**
  String get pdfActivityDesc;

  /// No description provided for @pdfActivityLedger.
  ///
  /// In en, this message translates to:
  /// **'Activity ledger'**
  String get pdfActivityLedger;

  /// No description provided for @pdfLedgerDesc.
  ///
  /// In en, this message translates to:
  /// **'Per-venue tables of every entry in the period'**
  String get pdfLedgerDesc;

  /// No description provided for @pdfActivityReport.
  ///
  /// In en, this message translates to:
  /// **'Activity report'**
  String get pdfActivityReport;

  /// No description provided for @pdfPeriodRange.
  ///
  /// In en, this message translates to:
  /// **'{from} to {to}'**
  String pdfPeriodRange(String from, String to);

  /// No description provided for @pdfGenerated.
  ///
  /// In en, this message translates to:
  /// **'Generated'**
  String get pdfGenerated;

  /// No description provided for @pdfWallets.
  ///
  /// In en, this message translates to:
  /// **'Wallets'**
  String get pdfWallets;

  /// No description provided for @pdfTransactions.
  ///
  /// In en, this message translates to:
  /// **'Transactions'**
  String get pdfTransactions;

  /// No description provided for @pdfDays.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get pdfDays;

  /// No description provided for @pdfBtcPrice.
  ///
  /// In en, this message translates to:
  /// **'BTC price'**
  String get pdfBtcPrice;

  /// No description provided for @pdfExecutiveSummary.
  ///
  /// In en, this message translates to:
  /// **'Executive summary'**
  String get pdfExecutiveSummary;

  /// No description provided for @pdfContents.
  ///
  /// In en, this message translates to:
  /// **'Contents'**
  String get pdfContents;

  /// No description provided for @pdfCoversOne.
  ///
  /// In en, this message translates to:
  /// **'Covers {venue}.'**
  String pdfCoversOne(String venue);

  /// No description provided for @pdfCoversMany.
  ///
  /// In en, this message translates to:
  /// **'Covers {list} and {last}.'**
  String pdfCoversMany(String list, String last);

  /// No description provided for @pdfYear.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get pdfYear;

  /// No description provided for @pdfReceived.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get pdfReceived;

  /// No description provided for @pdfReceivedUsd.
  ///
  /// In en, this message translates to:
  /// **'Received (USD)'**
  String get pdfReceivedUsd;

  /// No description provided for @pdfSent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get pdfSent;

  /// No description provided for @pdfSentUsd.
  ///
  /// In en, this message translates to:
  /// **'Sent (USD)'**
  String get pdfSentUsd;

  /// No description provided for @pdfTxs.
  ///
  /// In en, this message translates to:
  /// **'Txs'**
  String get pdfTxs;

  /// No description provided for @pdfCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get pdfCategory;

  /// No description provided for @pdfValueUsd.
  ///
  /// In en, this message translates to:
  /// **'Value (USD)'**
  String get pdfValueUsd;

  /// No description provided for @pdfShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get pdfShare;

  /// No description provided for @pdfAnnualSummary.
  ///
  /// In en, this message translates to:
  /// **'Annual summary'**
  String get pdfAnnualSummary;

  /// No description provided for @pdfQuarterlyBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Quarterly breakdown ({year})'**
  String pdfQuarterlyBreakdown(String year);

  /// No description provided for @pdfCategoryBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Category breakdown'**
  String get pdfCategoryBreakdown;

  /// No description provided for @pdfNotTaxTitle.
  ///
  /// In en, this message translates to:
  /// **'Not a tax document'**
  String get pdfNotTaxTitle;

  /// No description provided for @pdfTaxAdvice.
  ///
  /// In en, this message translates to:
  /// **'Consult a qualified tax professional for guidance on reporting requirements in your jurisdiction. Transaction values shown may not reflect the exact fiat value at the time of each transaction.'**
  String get pdfTaxAdvice;

  /// No description provided for @pdfNoActivity.
  ///
  /// In en, this message translates to:
  /// **'No activity'**
  String get pdfNoActivity;

  /// No description provided for @pdfNet.
  ///
  /// In en, this message translates to:
  /// **'Net'**
  String get pdfNet;

  /// No description provided for @pdfWallet.
  ///
  /// In en, this message translates to:
  /// **'Wallet'**
  String get pdfWallet;

  /// No description provided for @pdfAsOf.
  ///
  /// In en, this message translates to:
  /// **'As of {date}'**
  String pdfAsOf(String date);

  /// No description provided for @pdfWalletAllocation.
  ///
  /// In en, this message translates to:
  /// **'Wallet allocation'**
  String get pdfWalletAllocation;

  /// No description provided for @pdfTransactionTypes.
  ///
  /// In en, this message translates to:
  /// **'Transaction types'**
  String get pdfTransactionTypes;

  /// No description provided for @pdfWalletBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Wallet breakdown'**
  String get pdfWalletBreakdown;

  /// No description provided for @pdfType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get pdfType;

  /// No description provided for @pdfBalance.
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get pdfBalance;

  /// No description provided for @pdfAllocation.
  ///
  /// In en, this message translates to:
  /// **'Allocation'**
  String get pdfAllocation;

  /// No description provided for @pdfWalletTracked.
  ///
  /// In en, this message translates to:
  /// **'Tracked'**
  String get pdfWalletTracked;

  /// No description provided for @pdfWalletHardware.
  ///
  /// In en, this message translates to:
  /// **'Hardware'**
  String get pdfWalletHardware;

  /// No description provided for @pdfWalletWatchOnly.
  ///
  /// In en, this message translates to:
  /// **'Watch-Only'**
  String get pdfWalletWatchOnly;

  /// No description provided for @pdfWalletStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get pdfWalletStandard;

  /// No description provided for @pdfKeyMetrics.
  ///
  /// In en, this message translates to:
  /// **'Key metrics'**
  String get pdfKeyMetrics;

  /// No description provided for @pdfMostActiveWallet.
  ///
  /// In en, this message translates to:
  /// **'Most active wallet'**
  String get pdfMostActiveWallet;

  /// No description provided for @pdfMostActiveMonth.
  ///
  /// In en, this message translates to:
  /// **'Most active month'**
  String get pdfMostActiveMonth;

  /// No description provided for @pdfLargestReceive.
  ///
  /// In en, this message translates to:
  /// **'Largest receive'**
  String get pdfLargestReceive;

  /// No description provided for @pdfLargestSend.
  ///
  /// In en, this message translates to:
  /// **'Largest send'**
  String get pdfLargestSend;

  /// No description provided for @pdfMedianTx.
  ///
  /// In en, this message translates to:
  /// **'Median tx size'**
  String get pdfMedianTx;

  /// No description provided for @pdfActiveMonths.
  ///
  /// In en, this message translates to:
  /// **'Active months'**
  String get pdfActiveMonths;

  /// No description provided for @pdfActivityByDay.
  ///
  /// In en, this message translates to:
  /// **'Activity by day'**
  String get pdfActivityByDay;

  /// No description provided for @pdfLedgerIntro.
  ///
  /// In en, this message translates to:
  /// **'{from} to {to}. Swap and bank orders show both assets; their settlement transfers appear separately.'**
  String pdfLedgerIntro(String from, String to);

  /// No description provided for @pdfLedgerContinued.
  ///
  /// In en, this message translates to:
  /// **'Activity ledger (continued)'**
  String get pdfLedgerContinued;

  /// No description provided for @pdfDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get pdfDate;

  /// No description provided for @pdfMarket.
  ///
  /// In en, this message translates to:
  /// **'Market'**
  String get pdfMarket;

  /// No description provided for @pdfDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get pdfDetails;

  /// No description provided for @pdfAmountUsd.
  ///
  /// In en, this message translates to:
  /// **'Amount (USD)'**
  String get pdfAmountUsd;

  /// No description provided for @pdfAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get pdfAmount;

  /// No description provided for @pdfRealizedPnl.
  ///
  /// In en, this message translates to:
  /// **'Realized PnL'**
  String get pdfRealizedPnl;

  /// No description provided for @pdfFiatUsd.
  ///
  /// In en, this message translates to:
  /// **'Fiat (USD)'**
  String get pdfFiatUsd;

  /// No description provided for @pdfFee.
  ///
  /// In en, this message translates to:
  /// **'Fee'**
  String get pdfFee;

  /// No description provided for @pdfStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get pdfStatus;

  /// No description provided for @pdfNoBalanceData.
  ///
  /// In en, this message translates to:
  /// **'No balance data'**
  String get pdfNoBalanceData;

  /// No description provided for @pdfWeekdaysShort.
  ///
  /// In en, this message translates to:
  /// **'Mon,Tue,Wed,Thu,Fri,Sat,Sun'**
  String get pdfWeekdaysShort;

  /// No description provided for @pdfVenueInvesting.
  ///
  /// In en, this message translates to:
  /// **'Investing (Hyperliquid)'**
  String get pdfVenueInvesting;

  /// No description provided for @pdfVenuePredictions.
  ///
  /// In en, this message translates to:
  /// **'Predictions (Polymarket)'**
  String get pdfVenuePredictions;

  /// No description provided for @pdfOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get pdfOther;

  /// No description provided for @pdfRowSent.
  ///
  /// In en, this message translates to:
  /// **'{rail} Sent'**
  String pdfRowSent(String rail);

  /// No description provided for @pdfRowReceived.
  ///
  /// In en, this message translates to:
  /// **'{rail} Received'**
  String pdfRowReceived(String rail);

  /// No description provided for @pdfRowPurchase.
  ///
  /// In en, this message translates to:
  /// **'{provider} Purchase'**
  String pdfRowPurchase(String provider);

  /// No description provided for @pdfRowSwap.
  ///
  /// In en, this message translates to:
  /// **'{provider} Swap'**
  String pdfRowSwap(String provider);

  /// No description provided for @pdfRowUnclaimedDeposit.
  ///
  /// In en, this message translates to:
  /// **'Unclaimed Deposit'**
  String get pdfRowUnclaimedDeposit;

  /// No description provided for @pdfRowBankPurchase.
  ///
  /// In en, this message translates to:
  /// **'Bank Purchase'**
  String get pdfRowBankPurchase;

  /// No description provided for @pdfRowBankWithdrawal.
  ///
  /// In en, this message translates to:
  /// **'Bank Withdrawal'**
  String get pdfRowBankWithdrawal;

  /// No description provided for @pdfRowBitcoinDeposit.
  ///
  /// In en, this message translates to:
  /// **'Bitcoin Deposit'**
  String get pdfRowBitcoinDeposit;

  /// No description provided for @pdfRowPredictionsReceived.
  ///
  /// In en, this message translates to:
  /// **'Predictions Received'**
  String get pdfRowPredictionsReceived;

  /// No description provided for @pdfRowPredictionsDeposit.
  ///
  /// In en, this message translates to:
  /// **'Predictions Deposit'**
  String get pdfRowPredictionsDeposit;

  /// No description provided for @pdfRowPredictionsWithdrawal.
  ///
  /// In en, this message translates to:
  /// **'Predictions Withdrawal'**
  String get pdfRowPredictionsWithdrawal;

  /// No description provided for @pdfRowPredictionsBuy.
  ///
  /// In en, this message translates to:
  /// **'Predictions Buy'**
  String get pdfRowPredictionsBuy;

  /// No description provided for @pdfRowPredictionsSell.
  ///
  /// In en, this message translates to:
  /// **'Predictions Sell'**
  String get pdfRowPredictionsSell;

  /// No description provided for @pdfRowPredictionsClaim.
  ///
  /// In en, this message translates to:
  /// **'Predictions Claim'**
  String get pdfRowPredictionsClaim;

  /// No description provided for @pdfCatExchange.
  ///
  /// In en, this message translates to:
  /// **'Exchange'**
  String get pdfCatExchange;

  /// No description provided for @pdfStatusConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get pdfStatusConfirmed;

  /// No description provided for @pdfStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pdfStatusPending;

  /// No description provided for @pdfStatusUnclaimed.
  ///
  /// In en, this message translates to:
  /// **'Unclaimed'**
  String get pdfStatusUnclaimed;

  /// No description provided for @pdfStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get pdfStatusCompleted;

  /// No description provided for @pdfStatusFilled.
  ///
  /// In en, this message translates to:
  /// **'Filled'**
  String get pdfStatusFilled;

  /// No description provided for @pdfStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get pdfStatusFailed;

  /// No description provided for @pdfFillsFees.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 fill} other{{count} fills}}, {fees} fees'**
  String pdfFillsFees(int count, String fees);

  /// No description provided for @pdfEntriesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 entry} other{{count} entries}}'**
  String pdfEntriesCount(int count);

  /// No description provided for @pdfBtcPriceSuffix.
  ///
  /// In en, this message translates to:
  /// **'. BTC price {price}'**
  String pdfBtcPriceSuffix(String price);

  /// No description provided for @pdfTxCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 tx} other{{count} txs}}'**
  String pdfTxCount(int count);

  /// No description provided for @pdfEntriesNet.
  ///
  /// In en, this message translates to:
  /// **'{entries}, net {net}'**
  String pdfEntriesNet(String entries, String net);

  /// No description provided for @pdfDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'This report is for personal orientation only. It is not a tax document and may be incomplete or inaccurate.'**
  String get pdfDisclaimer;

  /// No description provided for @pdfShareSubject.
  ///
  /// In en, this message translates to:
  /// **'kute activity report. {disclaimer}'**
  String pdfShareSubject(String disclaimer);

  /// No description provided for @hlChartRangeMax.
  ///
  /// In en, this message translates to:
  /// **'Max'**
  String get hlChartRangeMax;

  /// No description provided for @hlBookPrice.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get hlBookPrice;

  /// No description provided for @hlBookSize.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get hlBookSize;

  /// No description provided for @hl24hHigh.
  ///
  /// In en, this message translates to:
  /// **'24h High'**
  String get hl24hHigh;

  /// No description provided for @hl24hLow.
  ///
  /// In en, this message translates to:
  /// **'24h Low'**
  String get hl24hLow;

  /// No description provided for @hl24hVolume.
  ///
  /// In en, this message translates to:
  /// **'24h Volume'**
  String get hl24hVolume;

  /// No description provided for @hlFundingIn.
  ///
  /// In en, this message translates to:
  /// **'in {minutes}m'**
  String hlFundingIn(int minutes);

  /// A perp's funding line in its About sheet. {payer} is 'Longs pay shorts' or 'Shorts pay longs'; {hourly} is the hourly rate such as 0.0013%; {annual} is that rate over a year such as 11.0%.
  ///
  /// In en, this message translates to:
  /// **'{payer} {hourly}/hr (≈ {annual} annualized)'**
  String hlFundingRateLine(String payer, String hourly, String annual);

  /// Chart sheet (Investing Advanced chart, perps only): the one-line note under the 'Funding' indicator card, which adds a pane of the market's funding rate under the price. Funding is what holders of long and short positions pay each other every hour. Short, at most two lines on a phone.
  ///
  /// In en, this message translates to:
  /// **'What longs and shorts pay each other'**
  String get chartIndFundingNote;

  /// Investing chart, Funding pane legend after the title 'Funding 1h': the market's current funding rate. {hourly} is the signed hourly rate such as +0.0013% (positive: longs pay shorts); {annual} is that rate over a year such as +11.4%; {countdown} is the time to the next hourly payment such as 'in 31m' (hlFundingIn). Match the wording of hlFundingRateLine. Keep short: it shares one line with the title on a phone.
  ///
  /// In en, this message translates to:
  /// **'{hourly}/hr (≈ {annual} annualized) · {countdown}'**
  String chartFundingNow(String hourly, String annual, String countdown);

  /// Investing chart, Funding pane legend: the running total of funding from the first bar on screen to the latest (or to the bar under the crosshair), i.e. what a long position would have paid over that stretch. {value} is a signed percent such as +0.31%. One or two words.
  ///
  /// In en, this message translates to:
  /// **'Cumulative {value}'**
  String chartFundingCumulative(String value);

  /// Investing chart, Funding pane: shown inside the pane when Hyperliquid has no funding history for the dates on screen (a new market, or scrolled further back than the history reaches). One short line.
  ///
  /// In en, this message translates to:
  /// **'No funding for these dates'**
  String get chartFundingEmpty;

  /// Investing chart, Funding pane: shown inside the pane when the funding history could not be read from Hyperliquid. The price chart above still works. One short line.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load funding'**
  String get chartFundingError;

  /// No description provided for @hlWideSpreadAck.
  ///
  /// In en, this message translates to:
  /// **'I understand this market has a very wide spread right now.'**
  String get hlWideSpreadAck;

  /// No description provided for @hlTwapOver.
  ///
  /// In en, this message translates to:
  /// **'TWAP · {size} over {minutes}m'**
  String hlTwapOver(String size, int minutes);

  /// No description provided for @ledgerNoPositionsYet.
  ///
  /// In en, this message translates to:
  /// **'No positions yet'**
  String get ledgerNoPositionsYet;

  /// No description provided for @pdfFooterTagline.
  ///
  /// In en, this message translates to:
  /// **'kute. Self-custodial Bitcoin wallet.'**
  String get pdfFooterTagline;

  /// No description provided for @psbtShareText.
  ///
  /// In en, this message translates to:
  /// **'Sign this transaction'**
  String get psbtShareText;

  /// Send dollars, recipient step: the entered address is recognised but no dollar send route or allowed network reaches it.
  ///
  /// In en, this message translates to:
  /// **'Dollars can\'t be sent to this address.'**
  String get usdSendAddressUnsupported;

  /// Send dollars, destination row subtitle when the recipient gets another coin.
  ///
  /// In en, this message translates to:
  /// **'Converted from your dollars'**
  String get usdSendConvertedFromDollars;

  /// No description provided for @polyPillTrending.
  ///
  /// In en, this message translates to:
  /// **'Trending'**
  String get polyPillTrending;

  /// No description provided for @polyPillBreaking.
  ///
  /// In en, this message translates to:
  /// **'Breaking'**
  String get polyPillBreaking;

  /// No description provided for @polyPillNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get polyPillNew;

  /// No description provided for @polyPillLive.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get polyPillLive;

  /// No description provided for @polyPillPolitics.
  ///
  /// In en, this message translates to:
  /// **'Politics'**
  String get polyPillPolitics;

  /// No description provided for @polyPillSports.
  ///
  /// In en, this message translates to:
  /// **'Sports'**
  String get polyPillSports;

  /// No description provided for @polyPillCrypto.
  ///
  /// In en, this message translates to:
  /// **'Crypto'**
  String get polyPillCrypto;

  /// No description provided for @polyPillEconomy.
  ///
  /// In en, this message translates to:
  /// **'Economy'**
  String get polyPillEconomy;

  /// No description provided for @polyPillWorld.
  ///
  /// In en, this message translates to:
  /// **'World'**
  String get polyPillWorld;

  /// No description provided for @polyPillMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get polyPillMore;

  /// No description provided for @polySubAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get polySubAll;

  /// No description provided for @polySub5m.
  ///
  /// In en, this message translates to:
  /// **'5 Min'**
  String get polySub5m;

  /// No description provided for @polySub15m.
  ///
  /// In en, this message translates to:
  /// **'15 Min'**
  String get polySub15m;

  /// No description provided for @polySub1h.
  ///
  /// In en, this message translates to:
  /// **'1 Hour'**
  String get polySub1h;

  /// No description provided for @polySub4h.
  ///
  /// In en, this message translates to:
  /// **'4 Hours'**
  String get polySub4h;

  /// No description provided for @polySubDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get polySubDaily;

  /// No description provided for @polySubWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get polySubWeekly;

  /// No description provided for @polySubMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get polySubMonthly;

  /// No description provided for @polySubYearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get polySubYearly;

  /// No description provided for @polySubPreMarket.
  ///
  /// In en, this message translates to:
  /// **'Pre-Market'**
  String get polySubPreMarket;

  /// No description provided for @polySubFutures.
  ///
  /// In en, this message translates to:
  /// **'Futures'**
  String get polySubFutures;

  /// No description provided for @polySubFinance.
  ///
  /// In en, this message translates to:
  /// **'Finance'**
  String get polySubFinance;

  /// No description provided for @polyPillEsports.
  ///
  /// In en, this message translates to:
  /// **'Esports'**
  String get polyPillEsports;

  /// No description provided for @polyPillGeopolitics.
  ///
  /// In en, this message translates to:
  /// **'Geopolitics'**
  String get polyPillGeopolitics;

  /// No description provided for @polyPillTech.
  ///
  /// In en, this message translates to:
  /// **'Tech'**
  String get polyPillTech;

  /// No description provided for @polyPillCulture.
  ///
  /// In en, this message translates to:
  /// **'Culture'**
  String get polyPillCulture;

  /// No description provided for @polyPillWeather.
  ///
  /// In en, this message translates to:
  /// **'Weather'**
  String get polyPillWeather;

  /// No description provided for @polyPillMentions.
  ///
  /// In en, this message translates to:
  /// **'Mentions'**
  String get polyPillMentions;

  /// No description provided for @polyPillElections.
  ///
  /// In en, this message translates to:
  /// **'Elections'**
  String get polyPillElections;

  /// Predictions category pill and tile: polymarket.com's Art topic (auctions, museums, artists).
  ///
  /// In en, this message translates to:
  /// **'Art'**
  String get polyPillArt;

  /// No description provided for @polySubTargets.
  ///
  /// In en, this message translates to:
  /// **'Targets'**
  String get polySubTargets;

  /// No description provided for @polySubInstitutions.
  ///
  /// In en, this message translates to:
  /// **'Institutions'**
  String get polySubInstitutions;

  /// No description provided for @polySubIndustry.
  ///
  /// In en, this message translates to:
  /// **'Industry'**
  String get polySubIndustry;

  /// No description provided for @polySubProtocolMetrics.
  ///
  /// In en, this message translates to:
  /// **'Protocol Metrics'**
  String get polySubProtocolMetrics;

  /// No description provided for @polySubStocks.
  ///
  /// In en, this message translates to:
  /// **'Stocks'**
  String get polySubStocks;

  /// No description provided for @polySubEarnings.
  ///
  /// In en, this message translates to:
  /// **'Earnings'**
  String get polySubEarnings;

  /// No description provided for @polySubIndices.
  ///
  /// In en, this message translates to:
  /// **'Indices'**
  String get polySubIndices;

  /// No description provided for @polySubCommodities.
  ///
  /// In en, this message translates to:
  /// **'Commodities'**
  String get polySubCommodities;

  /// No description provided for @polySubForex.
  ///
  /// In en, this message translates to:
  /// **'Forex'**
  String get polySubForex;

  /// No description provided for @polySubPrivates.
  ///
  /// In en, this message translates to:
  /// **'Privates'**
  String get polySubPrivates;

  /// No description provided for @polySubAcquisitions.
  ///
  /// In en, this message translates to:
  /// **'Acquisitions'**
  String get polySubAcquisitions;

  /// No description provided for @polySubIpos.
  ///
  /// In en, this message translates to:
  /// **'IPOs'**
  String get polySubIpos;

  /// No description provided for @polySubFedRates.
  ///
  /// In en, this message translates to:
  /// **'Fed Rates'**
  String get polySubFedRates;

  /// No description provided for @polySubPredictionMarkets.
  ///
  /// In en, this message translates to:
  /// **'Prediction Markets'**
  String get polySubPredictionMarkets;

  /// No description provided for @polySubTreasuries.
  ///
  /// In en, this message translates to:
  /// **'Treasuries'**
  String get polySubTreasuries;

  /// No description provided for @polySubKpis.
  ///
  /// In en, this message translates to:
  /// **'KPIs'**
  String get polySubKpis;

  /// No description provided for @polySubTemperature.
  ///
  /// In en, this message translates to:
  /// **'Temperature'**
  String get polySubTemperature;

  /// No description provided for @polySubPrecipitation.
  ///
  /// In en, this message translates to:
  /// **'Precipitation'**
  String get polySubPrecipitation;

  /// No description provided for @polySubDrought.
  ///
  /// In en, this message translates to:
  /// **'Drought'**
  String get polySubDrought;

  /// No description provided for @polySubGlobal.
  ///
  /// In en, this message translates to:
  /// **'Global'**
  String get polySubGlobal;

  /// No description provided for @polySubTornadoes.
  ///
  /// In en, this message translates to:
  /// **'Tornadoes'**
  String get polySubTornadoes;

  /// No description provided for @polySubHurricanes.
  ///
  /// In en, this message translates to:
  /// **'Hurricanes'**
  String get polySubHurricanes;

  /// No description provided for @polySubEarthquakes.
  ///
  /// In en, this message translates to:
  /// **'Earthquakes'**
  String get polySubEarthquakes;

  /// No description provided for @polySubVolcanoes.
  ///
  /// In en, this message translates to:
  /// **'Volcanoes'**
  String get polySubVolcanoes;

  /// No description provided for @polySubPandemics.
  ///
  /// In en, this message translates to:
  /// **'Pandemics'**
  String get polySubPandemics;

  /// No description provided for @polySportSoccer.
  ///
  /// In en, this message translates to:
  /// **'Soccer'**
  String get polySportSoccer;

  /// No description provided for @polySportTennis.
  ///
  /// In en, this message translates to:
  /// **'Tennis'**
  String get polySportTennis;

  /// No description provided for @polySportCricket.
  ///
  /// In en, this message translates to:
  /// **'Cricket'**
  String get polySportCricket;

  /// No description provided for @polySportBasketball.
  ///
  /// In en, this message translates to:
  /// **'Basketball'**
  String get polySportBasketball;

  /// No description provided for @polySportBaseball.
  ///
  /// In en, this message translates to:
  /// **'Baseball'**
  String get polySportBaseball;

  /// No description provided for @polySportFootball.
  ///
  /// In en, this message translates to:
  /// **'Football'**
  String get polySportFootball;

  /// No description provided for @polySportHockey.
  ///
  /// In en, this message translates to:
  /// **'Hockey'**
  String get polySportHockey;

  /// No description provided for @polySportRugby.
  ///
  /// In en, this message translates to:
  /// **'Rugby'**
  String get polySportRugby;

  /// No description provided for @polySportTableTennis.
  ///
  /// In en, this message translates to:
  /// **'Table Tennis'**
  String get polySportTableTennis;

  /// No description provided for @polySportDarts.
  ///
  /// In en, this message translates to:
  /// **'Darts'**
  String get polySportDarts;

  /// Predictions, Sports row: the Volleyball sport chip (polymarket.com's side list).
  ///
  /// In en, this message translates to:
  /// **'Volleyball'**
  String get polySportVolleyball;

  /// No description provided for @polySportHandball.
  ///
  /// In en, this message translates to:
  /// **'Handball'**
  String get polySportHandball;

  /// No description provided for @polySportGolf.
  ///
  /// In en, this message translates to:
  /// **'Golf'**
  String get polySportGolf;

  /// No description provided for @polySportCombat.
  ///
  /// In en, this message translates to:
  /// **'Combat'**
  String get polySportCombat;

  /// No description provided for @polySportMotorsports.
  ///
  /// In en, this message translates to:
  /// **'Motorsports'**
  String get polySportMotorsports;

  /// No description provided for @polySportCycling.
  ///
  /// In en, this message translates to:
  /// **'Cycling'**
  String get polySportCycling;

  /// No description provided for @polySportChess.
  ///
  /// In en, this message translates to:
  /// **'Chess'**
  String get polySportChess;

  /// Predictions, a sport's games: the heading over tomorrow's matches (Today and the weekday headings are beside it).
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get polyDayTomorrow;

  /// No description provided for @polyMoreTitle.
  ///
  /// In en, this message translates to:
  /// **'All categories'**
  String get polyMoreTitle;

  /// No description provided for @polyStatsTitle.
  ///
  /// In en, this message translates to:
  /// **'Stats'**
  String get polyStatsTitle;

  /// No description provided for @polyStatEnds.
  ///
  /// In en, this message translates to:
  /// **'Ends'**
  String get polyStatEnds;

  /// No description provided for @polyStatEnded.
  ///
  /// In en, this message translates to:
  /// **'Ended'**
  String get polyStatEnded;

  /// No description provided for @polyRulesAndResolution.
  ///
  /// In en, this message translates to:
  /// **'Rules and resolution'**
  String get polyRulesAndResolution;

  /// No description provided for @polyCardMoveToday.
  ///
  /// In en, this message translates to:
  /// **'{move} today'**
  String polyCardMoveToday(String move);

  /// No description provided for @polyCardMoreOutcomes.
  ///
  /// In en, this message translates to:
  /// **'+{count} more'**
  String polyCardMoreOutcomes(int count);

  /// No description provided for @polyCardMarkets.
  ///
  /// In en, this message translates to:
  /// **'{count} markets'**
  String polyCardMarkets(int count);

  /// No description provided for @polyCardVolume.
  ///
  /// In en, this message translates to:
  /// **'{amount} vol'**
  String polyCardVolume(String amount);

  /// No description provided for @polyCountSoFar.
  ///
  /// In en, this message translates to:
  /// **'Count so far'**
  String get polyCountSoFar;

  /// No description provided for @polyCountNow.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get polyCountNow;

  /// Predictions state map legend and a state's odds: the side of a state the Republican party wins.
  ///
  /// In en, this message translates to:
  /// **'Republican'**
  String get polyMapRepublican;

  /// Predictions state map legend and a state's odds: the side of a state the Democratic party wins.
  ///
  /// In en, this message translates to:
  /// **'Democratic'**
  String get polyMapDemocratic;

  /// Predictions state map legend and a state's odds: the side of a state an independent candidate wins.
  ///
  /// In en, this message translates to:
  /// **'Independent'**
  String get polyMapIndependent;

  /// Predictions 'Build your map' legend: a state the Republican party does not win (whoever else wins it).
  ///
  /// In en, this message translates to:
  /// **'Not Republican'**
  String get polyMapNotRepublican;

  /// Predictions 'Build your map' legend: a state the Democratic party does not win (whoever else wins it).
  ///
  /// In en, this message translates to:
  /// **'Not Democratic'**
  String get polyMapNotDemocratic;

  /// Predictions state map summary above the map: in how many of the market's states the Republican party is more likely than not to win.
  ///
  /// In en, this message translates to:
  /// **'Republicans favoured in {count} of {total} states'**
  String polyMapRepublicansFavoured(int count, int total);

  /// Predictions state map summary above the map: in how many of the market's states the Democratic party is more likely than not to win.
  ///
  /// In en, this message translates to:
  /// **'Democrats favoured in {count} of {total} states'**
  String polyMapDemocratsFavoured(int count, int total);

  /// Predictions state map summary above a map of one Yes/No market per state: how many states are more likely Yes than No.
  ///
  /// In en, this message translates to:
  /// **'Yes leads in {count} of {total} states'**
  String polyMapYesLeads(int count, int total);

  /// Predictions state map legend: the grey of a state with no open market in this event.
  ///
  /// In en, this message translates to:
  /// **'No open market'**
  String get polyMapNoMarket;

  /// Predictions state map legend: the colour scale of each state's chance of Yes, from 0% to 100%.
  ///
  /// In en, this message translates to:
  /// **'Chance of Yes'**
  String get polyMapChanceOfYes;

  /// Predictions 'Build your map': the hint under the map before a state is tapped. Tapping a state switches which side wins it on the user's map.
  ///
  /// In en, this message translates to:
  /// **'Tap the states to build your map'**
  String get polyMapTapToBuild;

  /// Predictions 'Build your map': the row naming the most likely combination of states, which opens that market.
  ///
  /// In en, this message translates to:
  /// **'Most likely map'**
  String get polyMapMostLikely;

  /// Predictions 'Build your map': the row naming the combination of states the user picked, which opens that market.
  ///
  /// In en, this message translates to:
  /// **'Your map'**
  String get polyMapYourMap;

  /// Predictions 'Build your map': the user's combination of states has no market to bet on in this event.
  ///
  /// In en, this message translates to:
  /// **'No market for this map'**
  String get polyMapNoSuchMap;

  /// Predictions 'Build your map': resets the user's map to the most likely combination.
  ///
  /// In en, this message translates to:
  /// **'Back to the most likely map'**
  String get polyMapBackToMostLikely;

  /// Predictions 'Build your map', read by a screen reader for a state: the side the user's map gives it, e.g. 'Texas: Republican on your map'.
  ///
  /// In en, this message translates to:
  /// **'{state}: {side} on your map'**
  String polyMapStatePick(String state, String side);

  /// No description provided for @polyPillWatchlist.
  ///
  /// In en, this message translates to:
  /// **'Watchlist'**
  String get polyPillWatchlist;

  /// No description provided for @polyWatchlistAdd.
  ///
  /// In en, this message translates to:
  /// **'Add to watchlist'**
  String get polyWatchlistAdd;

  /// No description provided for @polyWatchlistRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove from watchlist'**
  String get polyWatchlistRemove;

  /// Investing filter sheet: the Watchlist card before one exists (with a + glyph), and the title of the sheet that creates it.
  ///
  /// In en, this message translates to:
  /// **'Create a watchlist'**
  String get hlWatchlistCreate;

  /// Investing watchlist sheet, creating one: the line under the title. Once a watchlist holds a market, the Investing pill opens on it.
  ///
  /// In en, this message translates to:
  /// **'Pick the markets you follow. Investing opens on them.'**
  String get hlWatchlistCreateHint;

  /// No description provided for @livestreamInMiniPlayer.
  ///
  /// In en, this message translates to:
  /// **'Playing in the mini player'**
  String get livestreamInMiniPlayer;

  /// No description provided for @polyLivePossession.
  ///
  /// In en, this message translates to:
  /// **'{team} has the ball'**
  String polyLivePossession(String team);

  /// No description provided for @polyMomentumTitle.
  ///
  /// In en, this message translates to:
  /// **'Momentum'**
  String get polyMomentumTitle;

  /// No description provided for @polyPressureLabel.
  ///
  /// In en, this message translates to:
  /// **'Pressure: {team}'**
  String polyPressureLabel(String team);

  /// No description provided for @polyPressureCaption.
  ///
  /// In en, this message translates to:
  /// **'Read from market prices only: win chance up {points} points in {minutes} min with no change in the score.'**
  String polyPressureCaption(String points, String minutes);

  /// No description provided for @polyPressureCaptionTotals.
  ///
  /// In en, this message translates to:
  /// **'Read from market prices only: win chance up {points} points in {minutes} min with no change in the score, and the Over price is rising too.'**
  String polyPressureCaptionTotals(String points, String minutes);

  /// No description provided for @polyMapsEarlier.
  ///
  /// In en, this message translates to:
  /// **'Earlier maps {score}'**
  String polyMapsEarlier(String score);

  /// No description provided for @polyGameMoneyline.
  ///
  /// In en, this message translates to:
  /// **'Winner'**
  String get polyGameMoneyline;

  /// No description provided for @polyGameSpread.
  ///
  /// In en, this message translates to:
  /// **'Spread'**
  String get polyGameSpread;

  /// No description provided for @polyGameTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get polyGameTotal;

  /// No description provided for @polyMoreMarkets.
  ///
  /// In en, this message translates to:
  /// **'More markets'**
  String get polyMoreMarkets;

  /// No description provided for @polyGroupHalves.
  ///
  /// In en, this message translates to:
  /// **'Halves'**
  String get polyGroupHalves;

  /// No description provided for @polyGroupQuarters.
  ///
  /// In en, this message translates to:
  /// **'Quarters'**
  String get polyGroupQuarters;

  /// No description provided for @polySubStreams.
  ///
  /// In en, this message translates to:
  /// **'Streams'**
  String get polySubStreams;

  /// No description provided for @polyGameInPlayDelay.
  ///
  /// In en, this message translates to:
  /// **'While the game is live, orders wait {seconds}s before they reach the book.'**
  String polyGameInPlayDelay(String seconds);

  /// No description provided for @polyMarkerGoal.
  ///
  /// In en, this message translates to:
  /// **'Goal'**
  String get polyMarkerGoal;

  /// No description provided for @polyMarkerTouchdown.
  ///
  /// In en, this message translates to:
  /// **'TD'**
  String get polyMarkerTouchdown;

  /// No description provided for @polyMarkerFieldGoal.
  ///
  /// In en, this message translates to:
  /// **'FG'**
  String get polyMarkerFieldGoal;

  /// No description provided for @polyMarkerScore.
  ///
  /// In en, this message translates to:
  /// **'Score'**
  String get polyMarkerScore;

  /// No description provided for @polyMarkerCorrection.
  ///
  /// In en, this message translates to:
  /// **'Score corrected'**
  String get polyMarkerCorrection;

  /// No description provided for @polyMarkerFinal.
  ///
  /// In en, this message translates to:
  /// **'Final'**
  String get polyMarkerFinal;

  /// No description provided for @polyMarkerFinalOn.
  ///
  /// In en, this message translates to:
  /// **'Final · {date}'**
  String polyMarkerFinalOn(String date);

  /// No description provided for @polyKickoffToday.
  ///
  /// In en, this message translates to:
  /// **'Today {time}'**
  String polyKickoffToday(String time);

  /// No description provided for @polyKickoffTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow {time}'**
  String polyKickoffTomorrow(String time);

  /// Predictions open-position screen, the line under the chance: the market ends later today, {time} the local time ('Ends today at 21:00'). Starts the line, so capitalised.
  ///
  /// In en, this message translates to:
  /// **'Ends today at {time}'**
  String polyPosEndsTodayAt(String time);

  /// Predictions open-position screen, the line under the chance: the market ends tomorrow, {time} the local time ('Ends tomorrow at 09:00'). Starts the line, so capitalised.
  ///
  /// In en, this message translates to:
  /// **'Ends tomorrow at {time}'**
  String polyPosEndsTomorrowAt(String time);

  /// No description provided for @polyKickoffStartsInMinutes.
  ///
  /// In en, this message translates to:
  /// **'Starts in {minutes} min'**
  String polyKickoffStartsInMinutes(int minutes);

  /// No description provided for @polyMarkerHalfTime.
  ///
  /// In en, this message translates to:
  /// **'Half-time'**
  String get polyMarkerHalfTime;

  /// No description provided for @polyMarkerSecondHalf.
  ///
  /// In en, this message translates to:
  /// **'2nd half'**
  String get polyMarkerSecondHalf;

  /// No description provided for @polyMarkerFullTime.
  ///
  /// In en, this message translates to:
  /// **'Full time'**
  String get polyMarkerFullTime;

  /// No description provided for @polyMarkerSet.
  ///
  /// In en, this message translates to:
  /// **'Set {number}'**
  String polyMarkerSet(String number);

  /// No description provided for @polyMarkerMap.
  ///
  /// In en, this message translates to:
  /// **'Map {number}'**
  String polyMarkerMap(String number);

  /// No description provided for @polyMarkerMapWon.
  ///
  /// In en, this message translates to:
  /// **'Map {number} won'**
  String polyMarkerMapWon(String number);

  /// No description provided for @polyMarkerMapWonBy.
  ///
  /// In en, this message translates to:
  /// **'Map {number} to {team}'**
  String polyMarkerMapWonBy(String number, String team);

  /// No description provided for @polyMarkerApprox.
  ///
  /// In en, this message translates to:
  /// **'{label} (time approximate)'**
  String polyMarkerApprox(String label);

  /// No description provided for @livestreamMiniPlayer.
  ///
  /// In en, this message translates to:
  /// **'Mini player'**
  String get livestreamMiniPlayer;

  /// No description provided for @livestreamOnHost.
  ///
  /// In en, this message translates to:
  /// **'Live on {host}'**
  String livestreamOnHost(String host);

  /// No description provided for @livestreamNowPlaying.
  ///
  /// In en, this message translates to:
  /// **'Now playing: {title}'**
  String livestreamNowPlaying(String title);

  /// No description provided for @hlPillTrending.
  ///
  /// In en, this message translates to:
  /// **'Trending'**
  String get hlPillTrending;

  /// No description provided for @hlKindAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get hlKindAll;

  /// Portfolio Builder review: switch that turns 2+ prediction legs into one Polymarket combo (parlay).
  ///
  /// In en, this message translates to:
  /// **'Combine into one prediction'**
  String get comboCombineTitle;

  /// Under the combine switch: how a combo pays.
  ///
  /// In en, this message translates to:
  /// **'One amount. Every leg must win, for a bigger payout.'**
  String get comboCombineSubtitle;

  /// Combo stake label (what the user pays, fees included).
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get comboStake;

  /// Combo quote is loading.
  ///
  /// In en, this message translates to:
  /// **'Getting a price'**
  String get comboGettingPrice;

  /// Label for the combo's payout.
  ///
  /// In en, this message translates to:
  /// **'Pays if every leg wins'**
  String get comboPaysIfAllWin;

  /// Label for payout divided by stake.
  ///
  /// In en, this message translates to:
  /// **'Multiplier'**
  String get comboMultiplier;

  /// Countdown until the combo quote expires.
  ///
  /// In en, this message translates to:
  /// **'Price valid for {seconds}s'**
  String comboPriceValidFor(int seconds);

  /// The combo quote expired and a new one is being requested.
  ///
  /// In en, this message translates to:
  /// **'Refreshing the price'**
  String get comboRefreshingPrice;

  /// Button to request a fresh combo quote.
  ///
  /// In en, this message translates to:
  /// **'Get a new price'**
  String get comboGetNewPrice;

  /// No market maker quoted the combo.
  ///
  /// In en, this message translates to:
  /// **'No price for this combo right now. Try another amount or other legs.'**
  String get comboNoPrice;

  /// The combo quote request failed.
  ///
  /// In en, this message translates to:
  /// **'Could not get a price. Try again.'**
  String get comboPriceFailed;

  /// Combo quote rate limit (15 per minute).
  ///
  /// In en, this message translates to:
  /// **'Too many prices asked. Wait a minute and try again.'**
  String get comboTooManyPrices;

  /// Combo confirm button.
  ///
  /// In en, this message translates to:
  /// **'Place combo'**
  String get comboPlace;

  /// Combo filled on chain.
  ///
  /// In en, this message translates to:
  /// **'Combo placed'**
  String get comboPlaced;

  /// After a combo filled.
  ///
  /// In en, this message translates to:
  /// **'Pays {amount} if every leg wins.'**
  String comboPlacedBody(String amount);

  /// The combo was accepted but its outcome is not known yet.
  ///
  /// In en, this message translates to:
  /// **'Your combo is settling. We will keep checking.'**
  String get comboSettling;

  /// The maker declined on last look or execution failed.
  ///
  /// In en, this message translates to:
  /// **'The price was withdrawn before your combo filled. Nothing was spent.'**
  String get comboDeclined;

  /// The fresh quote costs more or pays less than the approved one.
  ///
  /// In en, this message translates to:
  /// **'The price changed. Check the new price and confirm again.'**
  String get comboPriceChanged;

  /// Another combo from this account has no outcome yet.
  ///
  /// In en, this message translates to:
  /// **'An earlier combo is still settling. Try again in a moment.'**
  String get comboStillSettling;

  /// Label of a combo position or activity row.
  ///
  /// In en, this message translates to:
  /// **'Combo · {count} legs'**
  String comboLegsLabel(int count);

  /// Step-up prompt reason for placing one combo.
  ///
  /// In en, this message translates to:
  /// **'Confirm your combo of {count} legs'**
  String stepUpReasonCombo(int count);

  /// Step-up prompt reason for closing a combo early.
  ///
  /// In en, this message translates to:
  /// **'Confirm closing your combo'**
  String get stepUpReasonComboClose;

  /// Section title for combo positions.
  ///
  /// In en, this message translates to:
  /// **'Combos'**
  String get combosTitle;

  /// Combo payout if every remaining leg wins.
  ///
  /// In en, this message translates to:
  /// **'Potential payout'**
  String get comboPotentialPayout;

  /// Estimated value of an open combo (product of the legs' prices).
  ///
  /// In en, this message translates to:
  /// **'Est. value'**
  String get comboEstimatedValue;

  /// Explains that the combo value is an estimate.
  ///
  /// In en, this message translates to:
  /// **'Estimate from the legs\' prices. The exact price shows when you close.'**
  String get comboEstimateNote;

  /// Combo leg progress.
  ///
  /// In en, this message translates to:
  /// **'{settled} of {total} legs settled'**
  String comboLegsSettled(int settled, int total);

  /// Combo leg status.
  ///
  /// In en, this message translates to:
  /// **'Won'**
  String get comboLegWon;

  /// Combo leg status.
  ///
  /// In en, this message translates to:
  /// **'Lost'**
  String get comboLegLost;

  /// Combo leg status.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get comboLegOpen;

  /// Combo leg status: the leg was voided and pays half.
  ///
  /// In en, this message translates to:
  /// **'Void'**
  String get comboLegVoid;

  /// Combo detail: the list of legs.
  ///
  /// In en, this message translates to:
  /// **'Legs'**
  String get comboLegs;

  /// Combo chart title: the product of the legs' price histories.
  ///
  /// In en, this message translates to:
  /// **'Estimated value over time'**
  String get comboChartEstimate;

  /// The legs' price histories could not be loaded.
  ///
  /// In en, this message translates to:
  /// **'No chart for this combo yet'**
  String get comboChartUnavailable;

  /// Button to sell a combo early.
  ///
  /// In en, this message translates to:
  /// **'Close combo'**
  String get comboClose;

  /// Exact proceeds of closing a combo, after fees.
  ///
  /// In en, this message translates to:
  /// **'You receive {amount}'**
  String comboCloseFor(String amount);

  /// Under the close proceeds.
  ///
  /// In en, this message translates to:
  /// **'Exact amount after fees'**
  String get comboCloseExact;

  /// Combo early close filled.
  ///
  /// In en, this message translates to:
  /// **'Combo closed for {amount}'**
  String comboClosed(String amount);

  /// No quote for selling the combo.
  ///
  /// In en, this message translates to:
  /// **'No one is buying this combo right now. Try again later.'**
  String get comboNoBuyers;

  /// Button to redeem a settled combo.
  ///
  /// In en, this message translates to:
  /// **'Claim {amount}'**
  String comboClaim(String amount);

  /// A combo with a losing leg.
  ///
  /// In en, this message translates to:
  /// **'This combo lost'**
  String get comboLost;

  /// No description provided for @hlOrdersEndedTitle.
  ///
  /// In en, this message translates to:
  /// **'Ended by Hyperliquid'**
  String get hlOrdersEndedTitle;

  /// No description provided for @hlOrderEndedMargin.
  ///
  /// In en, this message translates to:
  /// **'Cancelled: there wasn\'t enough margin to keep it open.'**
  String get hlOrderEndedMargin;

  /// No description provided for @hlOrderEndedReduceOnly.
  ///
  /// In en, this message translates to:
  /// **'Cancelled: it could only shrink a position that is no longer there.'**
  String get hlOrderEndedReduceOnly;

  /// No description provided for @hlOrderEndedSibling.
  ///
  /// In en, this message translates to:
  /// **'Cancelled: its take-profit or stop-loss partner was filled.'**
  String get hlOrderEndedSibling;

  /// No description provided for @hlOrderEndedOiCap.
  ///
  /// In en, this message translates to:
  /// **'Cancelled: this market reached its open-interest limit.'**
  String get hlOrderEndedOiCap;

  /// No description provided for @hlOrderEndedDelisted.
  ///
  /// In en, this message translates to:
  /// **'Cancelled: this market was delisted.'**
  String get hlOrderEndedDelisted;

  /// No description provided for @hlOrderEndedLiquidated.
  ///
  /// In en, this message translates to:
  /// **'Cancelled: the position was liquidated.'**
  String get hlOrderEndedLiquidated;

  /// No description provided for @hlOrderEndedSelfTrade.
  ///
  /// In en, this message translates to:
  /// **'Cancelled: it would have traded against another of your orders.'**
  String get hlOrderEndedSelfTrade;

  /// No description provided for @hlOrderEndedScheduled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled by a scheduled cancel.'**
  String get hlOrderEndedScheduled;

  /// No description provided for @hlOrderEndedTriggered.
  ///
  /// In en, this message translates to:
  /// **'Triggered: the price was reached and the order was sent.'**
  String get hlOrderEndedTriggered;

  /// No description provided for @hlOrderEndedRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected by Hyperliquid.'**
  String get hlOrderEndedRejected;

  /// No description provided for @hlOrderEndedOther.
  ///
  /// In en, this message translates to:
  /// **'Ended by Hyperliquid.'**
  String get hlOrderEndedOther;

  /// No description provided for @hlBannerFilled.
  ///
  /// In en, this message translates to:
  /// **'{coin} order filled'**
  String hlBannerFilled(String coin);

  /// No description provided for @hlBannerTakeProfit.
  ///
  /// In en, this message translates to:
  /// **'{coin} take-profit triggered'**
  String hlBannerTakeProfit(String coin);

  /// No description provided for @hlBannerStopLoss.
  ///
  /// In en, this message translates to:
  /// **'{coin} stop-loss triggered'**
  String hlBannerStopLoss(String coin);

  /// No description provided for @hlBannerTriggered.
  ///
  /// In en, this message translates to:
  /// **'{coin} trigger order sent'**
  String hlBannerTriggered(String coin);

  /// No description provided for @hlBannerLiquidated.
  ///
  /// In en, this message translates to:
  /// **'Your {coin} position was liquidated'**
  String hlBannerLiquidated(String coin);

  /// No description provided for @hlBannerLiquidationRisk.
  ///
  /// In en, this message translates to:
  /// **'{coin} is {distance} from its liquidation price ({price}). Add margin or reduce the position.'**
  String hlBannerLiquidationRisk(String coin, String distance, String price);

  /// No description provided for @hlBannerFunding.
  ///
  /// In en, this message translates to:
  /// **'{coin} funding is high: your position pays about {amount} a day.'**
  String hlBannerFunding(String coin, String amount);

  /// No description provided for @hlBannerOrderCancelled.
  ///
  /// In en, this message translates to:
  /// **'{coin} order: {reason}'**
  String hlBannerOrderCancelled(String coin, String reason);

  /// No description provided for @hlNextFundingPay.
  ///
  /// In en, this message translates to:
  /// **'Next funding in {time}: you pay about {amount}'**
  String hlNextFundingPay(String time, String amount);

  /// No description provided for @hlNextFundingReceive.
  ///
  /// In en, this message translates to:
  /// **'Next funding in {time}: you receive about {amount}'**
  String hlNextFundingReceive(String time, String amount);

  /// No description provided for @hlMinutesShort.
  ///
  /// In en, this message translates to:
  /// **'{count} min'**
  String hlMinutesShort(int count);

  /// No description provided for @hlBannerTakeProfitNear.
  ///
  /// In en, this message translates to:
  /// **'{coin} is {distance} from your take-profit price ({price}).'**
  String hlBannerTakeProfitNear(String coin, String distance, String price);

  /// No description provided for @hlBannerStopLossNear.
  ///
  /// In en, this message translates to:
  /// **'{coin} is {distance} from your stop-loss price ({price}).'**
  String hlBannerStopLossNear(String coin, String distance, String price);

  /// No description provided for @hlLayerPressure.
  ///
  /// In en, this message translates to:
  /// **'Buy/sell pressure'**
  String get hlLayerPressure;

  /// No description provided for @hlLayerPressureNote.
  ///
  /// In en, this message translates to:
  /// **'Share bought and sold over the last 5 minutes'**
  String get hlLayerPressureNote;

  /// No description provided for @hlLayerBigTrades.
  ///
  /// In en, this message translates to:
  /// **'Big trades'**
  String get hlLayerBigTrades;

  /// No description provided for @hlLayerBigTradesNote.
  ///
  /// In en, this message translates to:
  /// **'Unusually large trades since you opened the chart'**
  String get hlLayerBigTradesNote;

  /// No description provided for @hlLayerOi.
  ///
  /// In en, this message translates to:
  /// **'Open interest signal'**
  String get hlLayerOi;

  /// No description provided for @hlLayerOiNote.
  ///
  /// In en, this message translates to:
  /// **'Shown after 10 minutes on the chart, when it moves sharply'**
  String get hlLayerOiNote;

  /// No description provided for @hlLayerCrowd.
  ///
  /// In en, this message translates to:
  /// **'Predictions levels'**
  String get hlLayerCrowd;

  /// No description provided for @hlLayerCrowdNote.
  ///
  /// In en, this message translates to:
  /// **'Chance of reaching a price, from Predictions'**
  String get hlLayerCrowdNote;

  /// No description provided for @hlLayerMacro.
  ///
  /// In en, this message translates to:
  /// **'Fed and inflation dates'**
  String get hlLayerMacro;

  /// No description provided for @hlLayerMacroNote.
  ///
  /// In en, this message translates to:
  /// **'Next Fed decision and US inflation report'**
  String get hlLayerMacroNote;

  /// No description provided for @hlChartCrowdLevel.
  ///
  /// In en, this message translates to:
  /// **'{percent} by {date}'**
  String hlChartCrowdLevel(String percent, String date);

  /// No description provided for @hlChartFedDecision.
  ///
  /// In en, this message translates to:
  /// **'Fed decision'**
  String get hlChartFedDecision;

  /// No description provided for @hlChartUsInflation.
  ///
  /// In en, this message translates to:
  /// **'US inflation'**
  String get hlChartUsInflation;

  /// No description provided for @hlChartOiRising.
  ///
  /// In en, this message translates to:
  /// **'Open interest rising: {percent} in {minutes} min'**
  String hlChartOiRising(String percent, int minutes);

  /// No description provided for @hlChartOiFalling.
  ///
  /// In en, this message translates to:
  /// **'Open interest falling: {percent} in {minutes} min'**
  String hlChartOiFalling(String percent, int minutes);

  /// No description provided for @hlMarginAdd.
  ///
  /// In en, this message translates to:
  /// **'Add margin'**
  String get hlMarginAdd;

  /// No description provided for @hlMarginRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove margin'**
  String get hlMarginRemove;

  /// No description provided for @hlMarginAddExplain.
  ///
  /// In en, this message translates to:
  /// **'More margin moves the liquidation price further away. It comes from your available cash.'**
  String get hlMarginAddExplain;

  /// No description provided for @hlMarginRemoveExplain.
  ///
  /// In en, this message translates to:
  /// **'Less margin brings the liquidation price closer. It goes back to your available cash.'**
  String get hlMarginRemoveExplain;

  /// No description provided for @hlMarginCanAdd.
  ///
  /// In en, this message translates to:
  /// **'Available: {amount}'**
  String hlMarginCanAdd(String amount);

  /// No description provided for @hlMarginCanRemove.
  ///
  /// In en, this message translates to:
  /// **'Can remove: {amount}'**
  String hlMarginCanRemove(String amount);

  /// No description provided for @hlMarginLeverageAfter.
  ///
  /// In en, this message translates to:
  /// **'Leverage after'**
  String get hlMarginLeverageAfter;

  /// No description provided for @hlMarginTooMuch.
  ///
  /// In en, this message translates to:
  /// **'That\'s more than you can move.'**
  String get hlMarginTooMuch;

  /// No description provided for @hlMarginAdded.
  ///
  /// In en, this message translates to:
  /// **'Margin added'**
  String get hlMarginAdded;

  /// No description provided for @hlMarginRemoved.
  ///
  /// In en, this message translates to:
  /// **'Margin removed'**
  String get hlMarginRemoved;

  /// No description provided for @hlMarginStepUp.
  ///
  /// In en, this message translates to:
  /// **'Change margin on {coin}'**
  String hlMarginStepUp(String coin);

  /// No description provided for @hlPositionMoney.
  ///
  /// In en, this message translates to:
  /// **'Your money in it'**
  String get hlPositionMoney;

  /// Label over the big figure on an open Investing position screen: the money closing the position now gives back (its margin plus the profit or loss), before fees.
  ///
  /// In en, this message translates to:
  /// **'If you close now'**
  String get hlIfYouCloseNow;

  /// Row on an isolated Investing position: the margin the person put in, with any added since, without the profit or loss.
  ///
  /// In en, this message translates to:
  /// **'Margin'**
  String get hlMargin;

  /// One quiet line in the Details sheet of an open Investing position: the Position size row is the notional the leverage controls; the headline is what closing gives back.
  ///
  /// In en, this message translates to:
  /// **'Position size is what your leverage controls, not your money. Closing gives you back your margin plus the profit or loss.'**
  String get hlPositionSizeExplain;

  /// No description provided for @hlLiquidation.
  ///
  /// In en, this message translates to:
  /// **'Liquidation'**
  String get hlLiquidation;

  /// No description provided for @hlLiqAway.
  ///
  /// In en, this message translates to:
  /// **'{percent} away'**
  String hlLiqAway(String percent);

  /// No description provided for @hlNoLiquidationPrice.
  ///
  /// In en, this message translates to:
  /// **'No liquidation price'**
  String get hlNoLiquidationPrice;

  /// No description provided for @hlMarginModeAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get hlMarginModeAdd;

  /// No description provided for @hlMarginModeRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get hlMarginModeRemove;

  /// No description provided for @hlMarginAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Add margin to {coin}'**
  String hlMarginAddTitle(String coin);

  /// No description provided for @hlMarginRemoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove margin from {coin}'**
  String hlMarginRemoveTitle(String coin);

  /// No description provided for @hlMarginAddSummary.
  ///
  /// In en, this message translates to:
  /// **'Adds {amount} from your Investing balance to this position.'**
  String hlMarginAddSummary(String amount);

  /// No description provided for @hlMarginRemoveSummary.
  ///
  /// In en, this message translates to:
  /// **'Takes {amount} out of this position back to your Investing balance.'**
  String hlMarginRemoveSummary(String amount);

  /// No description provided for @hlMarginLiqMoves.
  ///
  /// In en, this message translates to:
  /// **'Liquidation price moves from {from} to {to}.'**
  String hlMarginLiqMoves(String from, String to);

  /// No description provided for @hlMarginCashMoves.
  ///
  /// In en, this message translates to:
  /// **'Your Investing balance goes from {from} to {to}.'**
  String hlMarginCashMoves(String from, String to);

  /// No description provided for @hlSlipChangesPosition.
  ///
  /// In en, this message translates to:
  /// **'This also changes the leverage and margin mode of your open {coin} position.'**
  String hlSlipChangesPosition(String coin);

  /// No description provided for @hlSlipOiCapWarning.
  ///
  /// In en, this message translates to:
  /// **'{coin} is at its open-interest limit. Orders that grow a position may be rejected; reducing or closing still works.'**
  String hlSlipOiCapWarning(String coin);

  /// No description provided for @hlRejectTick.
  ///
  /// In en, this message translates to:
  /// **'The price doesn\'t fit this market\'s price steps. Try a rounder price.'**
  String get hlRejectTick;

  /// No description provided for @hlRejectMinNotional.
  ///
  /// In en, this message translates to:
  /// **'Orders must be worth at least \$10.'**
  String get hlRejectMinNotional;

  /// No description provided for @hlRejectReduceOnly.
  ///
  /// In en, this message translates to:
  /// **'This order can only shrink your position, and it would have grown it. The position may already be closed.'**
  String get hlRejectReduceOnly;

  /// No description provided for @hlRejectPostOnly.
  ///
  /// In en, this message translates to:
  /// **'A post-only order can\'t trade straight away. Move the price away from the market.'**
  String get hlRejectPostOnly;

  /// No description provided for @hlRejectNoLiquidity.
  ///
  /// In en, this message translates to:
  /// **'There was nobody to trade with at that price. Try again or allow more slippage.'**
  String get hlRejectNoLiquidity;

  /// No description provided for @hlRejectTpsl.
  ///
  /// In en, this message translates to:
  /// **'The take-profit or stop-loss price is on the wrong side of the current price.'**
  String get hlRejectTpsl;

  /// No description provided for @hlRejectOiCap.
  ///
  /// In en, this message translates to:
  /// **'This market is at its open-interest limit, so growing a position is paused. You can still reduce or close.'**
  String get hlRejectOiCap;

  /// No description provided for @hlRejectOracle.
  ///
  /// In en, this message translates to:
  /// **'That price is too far from the market price.'**
  String get hlRejectOracle;

  /// Second half of the available line under the Invest and Predictions amounts, after a middle dot: the smallest amount the order takes. {amount} is formatted money.
  ///
  /// In en, this message translates to:
  /// **'Minimum {amount}'**
  String amountMinimumInline(String amount);

  /// No description provided for @salSource.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get salSource;

  /// Investing statistics tile: notional traded (price times size of every fill) in the selected range.
  ///
  /// In en, this message translates to:
  /// **'Volume traded'**
  String get portfolioStatVolume;

  /// Investing statistics tile: number of fills in the selected range, one per execution as the Activity tab counts them.
  ///
  /// In en, this message translates to:
  /// **'Trades'**
  String get portfolioStatTrades;

  /// The top Deposit button of an Investing (Hyperliquid) surface: Investing tab, Ledger Investing tab. Named like 'Dollar deposit' and shown beside the Hyperliquid mark; 'Investing' is the tab's name.
  ///
  /// In en, this message translates to:
  /// **'Investing deposit'**
  String get investingDeposit;

  /// The top Deposit button of a Predictions (Polymarket) surface: home Predictions card, Predictions tab, Ledger Predictions tab. Named like 'Dollar deposit' and shown beside the Polymarket mark; 'Predictions' is the tab's name.
  ///
  /// In en, this message translates to:
  /// **'Predictions deposit'**
  String get predictionsDeposit;

  /// Title of the Financial hub sheet opened from the + at the top right of the shell's top bar (and from a wallet screen's name): three big cards (Settings on top, then Referrals and Support), then the wallet list and Add account. Also the screen-reader label of a wallet screen's name, which opens it.
  ///
  /// In en, this message translates to:
  /// **'Financial hub'**
  String get walletActionsTitle;

  /// Portfolio Statistics tab, category donut centre under a picked category: its share of the all-time total (amount predicted or volume traded), e.g. "42% of total".
  ///
  /// In en, this message translates to:
  /// **'{percent} of total'**
  String portfolioCategoryShare(String percent);

  /// Market and position page headers (Predictions and Investing): the words on the compact Sal pill (Sal's share face + this), beside the headline figure, opening the Sal sheet with the send rows. Founder (1 November 2026): say "Send to a friend", never "Share".
  ///
  /// In en, this message translates to:
  /// **'Send to a friend'**
  String get shareHeaderLabel;

  /// Position pages (Predictions and Investing): the brag row in the Sal sheet and the title of the brag preview sheet: a shareable image card of the open position's result.
  ///
  /// In en, this message translates to:
  /// **'Show off this position'**
  String get bragPositionAction;

  /// Under bragPositionAction in the Sal sheet's action row.
  ///
  /// In en, this message translates to:
  /// **'A card with your result'**
  String get bragPositionActionSub;

  /// The title of the portfolio brag preview sheet (a shareable image card of the portfolio's P&L).
  ///
  /// In en, this message translates to:
  /// **'Show off your portfolio'**
  String get bragPortfolioAction;

  /// Portfolio screen: the floating bar as its primary button, opening the portfolio brag card preview.
  ///
  /// In en, this message translates to:
  /// **'Share and brag'**
  String get bragBarLabel;

  /// Portfolio screen, Portfolio section: the floating bar as its primary button, opening the portfolio share card preview.
  ///
  /// In en, this message translates to:
  /// **'Share portfolio'**
  String get bragPortfolioBarLabel;

  /// Portfolio screen, Profits section: the floating bar as its primary button, and the title of the sheet it opens: the profits share card for the range picked on the chart. The plain everyday word for profits, never an abbreviation like P&L; a loss shows as a negative figure.
  ///
  /// In en, this message translates to:
  /// **'Share profits'**
  String get bragPnlBarLabel;

  /// Profits share card: its small caps title (drawn uppercase, then the range, e.g. 'MY PROFITS · 1M'), and the title in the share text. The plain everyday word for profits, never an abbreviation like P&L.
  ///
  /// In en, this message translates to:
  /// **'My profits'**
  String get bragMyPnl;

  /// The text shared with the brag card image. {title} is the market or 'My portfolio', {link} the link with the referral code.
  ///
  /// In en, this message translates to:
  /// **'{title} on Kute {link}'**
  String bragShareText(String title, String link);

  /// Portfolio brag card: its title, and the title in the share text.
  ///
  /// In en, this message translates to:
  /// **'My portfolio'**
  String get bragMyPortfolio;

  /// Portfolio brag card: the quiet last row under the open positions it lists, counting the ones it does not list ('+2 more'). Positions (perps, holdings, predictions), never 'stocks' or 'shares'.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{+{count} more} other{+{count} more}}'**
  String bragHoldingsMore(int count);

  /// Share card footer: the word before the sharer's referral code, drawn uppercase ('CODE JOAO42').
  ///
  /// In en, this message translates to:
  /// **'Code'**
  String get bragCodeLabel;

  /// Position brag card: the line under the big P&L ('Since you bought · +42%'); the result is since the buy.
  ///
  /// In en, this message translates to:
  /// **'Since you bought'**
  String get bragSinceYouBought;

  /// Open position page in profit: the title of the share card under the value tiles, opening the position's brag card preview.
  ///
  /// In en, this message translates to:
  /// **'Brag about it'**
  String get bragAboutIt;

  /// Position pages: the quiet line under the share card's title (Send to a friend / Brag about it).
  ///
  /// In en, this message translates to:
  /// **'Send the market or show off your result'**
  String get positionShareCardSub;

  /// The Recover screen's title (sentence case, founder 1 November 2026), above the two ways back in: the Apple / Google account and the recovery phrase.
  ///
  /// In en, this message translates to:
  /// **'Recover your account'**
  String get recoverYourAccountTitle;

  /// The bar's primary button while no amount is typed yet (founder, 1 November 2026: a disabled button says the step to take, never the greyed action).
  ///
  /// In en, this message translates to:
  /// **'Enter an amount'**
  String get barNeedAmount;

  /// Disabled primary button: the typed amount is more than can be spent.
  ///
  /// In en, this message translates to:
  /// **'Lower the amount'**
  String get barNeedLowerAmount;

  /// Disabled primary button: the typed amount is under the minimum.
  ///
  /// In en, this message translates to:
  /// **'Raise the amount'**
  String get barNeedRaiseAmount;

  /// Disabled primary button on a send flow's first step, before a recipient is entered.
  ///
  /// In en, this message translates to:
  /// **'Add who to send to'**
  String get barNeedRecipient;

  /// Disabled primary button: the address needs a network picked before continuing.
  ///
  /// In en, this message translates to:
  /// **'Pick a network'**
  String get barNeedNetwork;

  /// Disabled primary button: a coin must be picked first.
  ///
  /// In en, this message translates to:
  /// **'Pick a coin'**
  String get barNeedCoin;

  /// Disabled primary button while the address field is empty.
  ///
  /// In en, this message translates to:
  /// **'Paste an address'**
  String get barNeedAddress;

  /// Disabled primary button: the address typed is not valid for this network.
  ///
  /// In en, this message translates to:
  /// **'Check the address'**
  String get barNeedValidAddress;

  /// Disabled primary button until the acknowledgement box is ticked.
  ///
  /// In en, this message translates to:
  /// **'Tick the box to continue'**
  String get barNeedTick;

  /// Disabled primary button until a 6-digit PIN is typed.
  ///
  /// In en, this message translates to:
  /// **'Enter your 6-digit PIN'**
  String get barNeedPin;

  /// Disabled primary button on the confirm-PIN step until the PIN is typed again.
  ///
  /// In en, this message translates to:
  /// **'Enter the PIN again'**
  String get barNeedPinAgain;

  /// Disabled primary button on the create-PIN step until six digits are typed. One short word: the bar is narrow.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get barNeedPinCreate;

  /// Disabled primary button until a name is typed.
  ///
  /// In en, this message translates to:
  /// **'Enter a name'**
  String get barNeedName;

  /// Disabled primary button until a code is typed.
  ///
  /// In en, this message translates to:
  /// **'Enter a code'**
  String get barNeedCode;

  /// Disabled primary button on recovery until the 12-word phrase is entered.
  ///
  /// In en, this message translates to:
  /// **'Enter your 12 words'**
  String get barNeedPhrase;

  /// No description provided for @passkeyChoiceHaveWallet.
  ///
  /// In en, this message translates to:
  /// **'I already have a wallet'**
  String get passkeyChoiceHaveWallet;

  /// Start screen: the second button, for someone who already has a wallet; also the title of the screen it opens.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get startLogIn;

  /// Log in screen: the line under the title, above the two ways in.
  ///
  /// In en, this message translates to:
  /// **'Choose how you open your wallet.'**
  String get logInChoiceDescription;

  /// Log in screen: the choice that opens the 12-word entry.
  ///
  /// In en, this message translates to:
  /// **'Use your 12 words'**
  String get logInWithWords;

  /// Disabled primary button on the watch-only import until a valid extended public key is pasted.
  ///
  /// In en, this message translates to:
  /// **'Paste a public key'**
  String get barNeedPublicKey;

  /// Disabled primary button on the chart note sheet while the note is empty.
  ///
  /// In en, this message translates to:
  /// **'Write a note'**
  String get barNeedNote;

  /// Disabled primary button on the claim fee picker until a valid fee is picked.
  ///
  /// In en, this message translates to:
  /// **'Pick a fee'**
  String get barNeedFee;

  /// Disabled primary button while a fresh price is fetched.
  ///
  /// In en, this message translates to:
  /// **'Getting a price…'**
  String get barNeedPrice;

  /// Disabled primary button until one option is picked.
  ///
  /// In en, this message translates to:
  /// **'Pick an option'**
  String get barNeedOption;

  /// Disabled primary button on the transactions export until at least one wallet is picked.
  ///
  /// In en, this message translates to:
  /// **'Pick a wallet'**
  String get barNeedWallet;

  /// Disabled primary button: the typed amount is outside what this request or move allows (the line above the keypad says why).
  ///
  /// In en, this message translates to:
  /// **'Check the amount'**
  String get barNeedCheckAmount;

  /// Disabled primary button while something it needs is still loading.
  ///
  /// In en, this message translates to:
  /// **'One moment…'**
  String get barNeedWait;

  /// The floating bar on the Dollars tab while Predictions is the picked half. One line on a 375 pt phone.
  ///
  /// In en, this message translates to:
  /// **'Search predictions or Manage with AI'**
  String get searchPredictionsOrManageAi;

  /// The floating bar on the Dollars tab while Investing is the picked half. One line on a 375 pt phone.
  ///
  /// In en, this message translates to:
  /// **'Search investments or Manage with AI'**
  String get searchInvestmentsOrManageAi;

  /// The floating bar's default label (over the tabs, pushed pages, the Portfolio, a send review), the tooltip and screen-reader label of the dock's square search button, and the placeholder of the search sheet's field. One line on a 375 pt phone.
  ///
  /// In en, this message translates to:
  /// **'Search or Manage with AI'**
  String get searchOrManageAi;

  /// Title of the big card on the search sheet's home: connect the wallet to the person's own AI assistant (not live yet; opens the Unavailable sheet).
  ///
  /// In en, this message translates to:
  /// **'Connect your own AI'**
  String get connectOwnAiTitle;

  /// Line under Connect your own AI on the search sheet's home. Claude, ChatGPT and Grok are product names, never translated.
  ///
  /// In en, this message translates to:
  /// **'Let Claude, ChatGPT or Grok manage your wallet'**
  String get connectOwnAiSubtitle;

  /// Screen-reader label of the top bar's right-hand button, whose glyph is a settings gear with a + in its centre. It opens the Financial hub: the accounts, Add account, Notifications in its header and a labelled Settings row last.
  ///
  /// In en, this message translates to:
  /// **'Financial hub and settings'**
  String get financialHubAndSettings;

  /// Statistics tab of the Predictions and Investing portfolios: the small pill for what is open now (open positions by category, open P&L, amount at stake, open positions).
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get portfolioStatsActive;

  /// Statistics tab of the Predictions and Investing portfolios: the small pill for the all-time figures (realized P&L, amount predicted or volume traded, count).
  ///
  /// In en, this message translates to:
  /// **'Historic'**
  String get portfolioStatsHistoric;

  /// Statistics tab, Active pill: tile label. Predictions: what the open positions cost. Investing: the margin the open positions use.
  ///
  /// In en, this message translates to:
  /// **'Amount at stake'**
  String get portfolioStatAtStake;

  /// Statistics tab: caption over the P&L chart's headline figure (the account's profit and loss, realised plus open).
  ///
  /// In en, this message translates to:
  /// **'Profits'**
  String get portfolioProfitLoss;

  /// The Investing order button when the person already holds a perp position on this side: the order adds to it. {side} is 'long' or 'short' (select), {amount} is formatted money.
  ///
  /// In en, this message translates to:
  /// **'{side, select, long{Add to long · {amount}} other{Add to short · {amount}}}'**
  String slipCtaAddTo(String side, String amount);

  /// The Investing order button when an opposite-side order is smaller than the held perp position (Hyperliquid nets one position per market, so it reduces it). {side} is the HELD side, 'long' or 'short' (select); {amount} is formatted money.
  ///
  /// In en, this message translates to:
  /// **'{side, select, long{Reduce long · {amount}} other{Reduce short · {amount}}}'**
  String slipCtaReduce(String side, String amount);

  /// The Investing order button when an opposite-side order equals the held perp position: it closes it. {side} is the HELD side, 'long' or 'short' (select).
  ///
  /// In en, this message translates to:
  /// **'{side, select, long{Close long} other{Close short}}'**
  String slipCtaClose(String side);

  /// The Investing order button when an opposite-side order is larger than the held perp position: it closes it and opens the rest on the new side. {side} is the NEW side, 'long' or 'short' (select); {amount} is formatted money.
  ///
  /// In en, this message translates to:
  /// **'{side, select, long{Flip to long · {amount}} other{Flip to short · {amount}}}'**
  String slipCtaFlip(String side, String amount);

  /// Quiet line under the Investing amount when the person holds a perp position on the same side. {side} is 'long' or 'short' (select), {size} the held size, {coin} the market's symbol.
  ///
  /// In en, this message translates to:
  /// **'{side, select, long{You hold a long of {size} {coin} — this adds to it} other{You hold a short of {size} {coin} — this adds to it}}'**
  String slipPositionAdds(String side, String size, String coin);

  /// Quiet line under the Investing amount when an opposite-side order reduces the held perp position. {side} is the HELD side (select), {size} the held size, {remaining} the size left after the order, {coin} the market's symbol.
  ///
  /// In en, this message translates to:
  /// **'{side, select, long{You hold a long of {size} {coin} — this reduces it to {remaining} {coin}} other{You hold a short of {size} {coin} — this reduces it to {remaining} {coin}}}'**
  String slipPositionReduces(
      String side, String size, String remaining, String coin);

  /// Quiet line under the Investing amount when an opposite-side order closes the held perp position. {side} is the HELD side (select), {size} the held size, {coin} the market's symbol.
  ///
  /// In en, this message translates to:
  /// **'{side, select, long{You hold a long of {size} {coin} — this closes it} other{You hold a short of {size} {coin} — this closes it}}'**
  String slipPositionCloses(String side, String size, String coin);

  /// Quiet line under the Investing amount when an opposite-side order is larger than the held perp position: it closes it and opens the rest on the other side. {side} is the HELD side (select), {size} the held size, {remainder} the size opened on the other side, {coin} the market's symbol.
  ///
  /// In en, this message translates to:
  /// **'{side, select, long{You hold a long of {size} {coin} — this closes it and opens a short of {remainder} {coin}} other{You hold a short of {size} {coin} — this closes it and opens a long of {remainder} {coin}}}'**
  String slipPositionFlips(
      String side, String size, String remainder, String coin);

  /// Chip on the Investing order-filled receipt when the order added to a perp position already held on its side. {side} is the side, 'long' or 'short' (select).
  ///
  /// In en, this message translates to:
  /// **'{side, select, long{Added to long} other{Added to short}}'**
  String hlReceiptAddedTo(String side);

  /// Chip on the Investing order-filled receipt when an opposite-side order reduced the held perp position. {side} is the HELD side, 'long' or 'short' (select); {size} is what is left of the position after the fill, {coin} the market's symbol.
  ///
  /// In en, this message translates to:
  /// **'{side, select, long{Reduced long · {size} {coin}} other{Reduced short · {size} {coin}}}'**
  String hlReceiptReduced(String side, String size, String coin);

  /// Chip on the Investing order-filled receipt when an opposite-side order closed the held perp position. {side} is the HELD side, 'long' or 'short' (select).
  ///
  /// In en, this message translates to:
  /// **'{side, select, long{Closed long} other{Closed short}}'**
  String hlReceiptClosed(String side);

  /// Chip on the Investing order-filled receipt when an opposite-side order closed the held perp position and opened the rest on the other side. {side} is the NEW side, 'long' or 'short' (select); {size} is the size of the new position, {coin} the market's symbol.
  ///
  /// In en, this message translates to:
  /// **'{side, select, long{Flipped to long · {size} {coin}} other{Flipped to short · {size} {coin}}}'**
  String hlReceiptFlipped(String side, String size, String coin);

  /// Label of the total of every venue's holdings on the one-balance home.
  ///
  /// In en, this message translates to:
  /// **'Investments total'**
  String get investmentsTotal;

  /// In-flight line on the one-balance home for dollars leaving the spending account for a venue. {amount} is a formatted dollar amount, {venue} the venue's display name.
  ///
  /// In en, this message translates to:
  /// **'{amount} moving to {venue}'**
  String oneBalanceMovingTo(String amount, String venue);

  /// In-flight line on the one-balance home for dollars leaving a venue for the spending account. {amount} is a formatted dollar amount, {venue} the venue's display name.
  ///
  /// In en, this message translates to:
  /// **'{amount} coming back from {venue}'**
  String oneBalanceComingBack(String amount, String venue);

  /// Line on the one-balance home for idle venue cash the sweeper has not brought home yet. {amount} is a formatted dollar amount.
  ///
  /// In en, this message translates to:
  /// **'{amount} unavailable until balancing completes'**
  String oneBalanceWaitingToWithdraw(String amount);

  /// Line on the one-balance home for a receive still confirming. {amount} is a formatted dollar amount.
  ///
  /// In en, this message translates to:
  /// **'Incoming {amount}'**
  String oneBalanceIncoming(String amount);

  /// Button on an order slip that moves the shortfall into the venue before placing the order. {amount} is a formatted dollar amount.
  ///
  /// In en, this message translates to:
  /// **'Add {amount} to Dollars'**
  String slipAddToInvestments(String amount);

  /// A buy slip's button before an amount is typed: the side and the market's coin ('Long ETH', 'Buy BTC').
  ///
  /// In en, this message translates to:
  /// **'{side} {coin}'**
  String slipCtaSideCoin(String side, String coin);

  /// A market slip's button before an amount is typed: a tap places the market's minimum on that side and coin ('Long minimum on ETH', 'Short minimum on BTC').
  ///
  /// In en, this message translates to:
  /// **'{side} minimum on {coin}'**
  String slipCtaSideMinimum(String side, String coin);

  /// A buy slip's button with an amount typed: the side and the amount ('Short $12.00').
  ///
  /// In en, this message translates to:
  /// **'{side} {amount}'**
  String slipCtaSideAmount(String side, String amount);

  /// The bet slip's button before a stake is typed; a tap places the minimum ('Place minimum on No').
  ///
  /// In en, this message translates to:
  /// **'Place minimum on {side}'**
  String betPlaceOnSide(String side);

  /// The bet after a top-up on the bet slip's button ('Add $1.00 · $12.00 on No').
  ///
  /// In en, this message translates to:
  /// **'{amount} on {side}'**
  String betAmountOnSide(String amount, String side);

  /// Button on an order slip short of money: what is added to Investments, then the order placed right after it. {amount} is formatted money; {order} is the slip's own order button text (e.g. '$2.33 on No', 'Short $10.14').
  ///
  /// In en, this message translates to:
  /// **'Add {amount} · {order}'**
  String slipAddThenOrder(String amount, String order);

  /// One quiet line under the amount on an empty order slip whose Investments cannot cover the minimum order: the real gap to the minimum (the button names the top-up the route needs). {amount} is formatted money.
  ///
  /// In en, this message translates to:
  /// **'{amount} short of the minimum'**
  String slipShortOfMinimum(String amount);

  /// Small pill under the amount on the Investing order slip when the order adds to a position already held on the same side. {side} is 'long' or 'short' (select).
  ///
  /// In en, this message translates to:
  /// **'{side, select, long{Adds to your Long} other{Adds to your Short}}'**
  String slipAddsToYourPosition(String side);

  /// Quiet line under the amount on the Predictions bet slip while the money moves and the bet is placed. {side} is the outcome bought (e.g. 'UP', 'Yes'); {amount} is the formatted payout if it wins.
  ///
  /// In en, this message translates to:
  /// **'{side} · pays {amount} if you win'**
  String betSlipPaysIfYouWin(String side, String amount);

  /// Row label on an order slip for the cost of moving the shortfall into the venue.
  ///
  /// In en, this message translates to:
  /// **'Move fee'**
  String get slipMoveFee;

  /// Line in an order slip's fee breakdown: the fee of the funding leg that moves money from Dollars into the venue.
  ///
  /// In en, this message translates to:
  /// **'Move from Dollars'**
  String get slipMoveFromDollars;

  /// Line in an order slip's fee breakdown: the fee of the funding leg that moves money from Bitcoin into the venue.
  ///
  /// In en, this message translates to:
  /// **'Move from Bitcoin'**
  String get slipMoveFromBitcoin;

  /// Line in an order slip's fee breakdown: the fee of the funding leg that moves money from Investing into the venue.
  ///
  /// In en, this message translates to:
  /// **'Move from Investing'**
  String get slipMoveFromInvesting;

  /// Line in an order slip's fee breakdown: the fee of the funding leg that moves money from Predictions into the venue.
  ///
  /// In en, this message translates to:
  /// **'Move from Predictions'**
  String get slipMoveFromPredictions;

  /// No description provided for @addMoneyToInvestments.
  ///
  /// In en, this message translates to:
  /// **'Add money to Dollars'**
  String get addMoneyToInvestments;

  /// No description provided for @depositFromSpendingWallet.
  ///
  /// In en, this message translates to:
  /// **'Your spending wallet'**
  String get depositFromSpendingWallet;

  /// No description provided for @depositFromSpendingWalletWithBalance.
  ///
  /// In en, this message translates to:
  /// **'Your spending wallet · {amount}'**
  String depositFromSpendingWalletWithBalance(String amount);

  /// No description provided for @depositFromAnotherWalletSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Get an address to send dollars to'**
  String get depositFromAnotherWalletSubtitle;

  /// Statistics tile on Active: the profit or loss of the positions still open (Predictions at live prices, Investing perps unrealised).
  ///
  /// In en, this message translates to:
  /// **'Open profits'**
  String get portfolioStatOpenPnl;

  /// Activity row title of a send that took its dollars from more than one place (Dollars plus cash brought back from Predictions or Investing): one row for the whole send. {amount} is the formatted dollar amount.
  ///
  /// In en, this message translates to:
  /// **'Send {amount}'**
  String multiMoveSendTitle(String amount);

  /// Activity row title of one action that moved money from more than one place (Dollars plus Predictions or Investing cash) to one destination: one row for the whole move, its parts listed in the detail sheet. {amount} is the formatted dollar amount, {destination} the destination's display name (Bitcoin, Predictions, Trading).
  ///
  /// In en, this message translates to:
  /// **'Move {amount} to {destination}'**
  String multiMoveTitle(String amount, String destination);

  /// Detail sheet line of a move that took money from more than one place when one part failed: what reached the destination and what is still where it was. Both are formatted dollar amounts.
  ///
  /// In en, this message translates to:
  /// **'{delivered} delivered · {remaining} remaining'**
  String multiMoveDeliveredRemaining(String delivered, String remaining);

  /// Activity row and detail status of one action that moved money from more than one place when part of it went and the rest never left where it was (proven unsent): not an error, nothing is lost, Retry moves the rest.
  ///
  /// In en, this message translates to:
  /// **'Partly done'**
  String get activityPartlyDone;

  /// Activity row and detail line of a partly done move: the part that never left its account, said plainly ('$16.53 is still in Investing'). {amount} is a formatted dollar amount, {place} the account's display name (Investing, Predictions).
  ///
  /// In en, this message translates to:
  /// **'{amount} is still in {place}'**
  String multiMoveStillIn(String amount, String place);

  /// Activity row of a move of Dollars into Bitcoin whose money came home first and which now waits on the person (the approval ran out or the app restarted): the money is in the spending dollar balance and one tap moves it into Bitcoin. Never "buy": the money is the user's own. {amount} is a formatted dollar amount, {balance} the dollar balance's display name.
  ///
  /// In en, this message translates to:
  /// **'Your {amount} is in {balance}. Tap to move it to Bitcoin'**
  String multiMovePurchaseWaiting(String amount, String balance);

  /// Activity row and detail of a send that took money from more than one place whose money came home to the spending dollar balance but whose send never went: the money is in that balance. {amount} is a formatted dollar amount, {balance} the dollar balance's display name.
  ///
  /// In en, this message translates to:
  /// **'Your {amount} is in {balance}. The send didn\'t go through'**
  String multiMoveSendWaiting(String amount, String balance);

  /// Dollars receive screen, From your wallet: the button on the Bitcoin card that moves bitcoin into the Dollars balance.
  ///
  /// In en, this message translates to:
  /// **'Deposit now'**
  String get usdReceiveDepositNow;

  /// Section label on the first step of the Investments (dollars) receive sheet, above the card that moves money in from the person's own spending bitcoin.
  ///
  /// In en, this message translates to:
  /// **'From your wallet'**
  String get usdReceiveFromYourWallet;

  /// Section label on the first step of the Investments (dollars) receive sheet, above the grid of coins that can be sent in from another wallet or an exchange.
  ///
  /// In en, this message translates to:
  /// **'From another wallet or exchange'**
  String get usdReceiveFromAnotherWallet;

  /// Card title on the Receive sheets (Bitcoin and Dollars, beside "From your Dollars" / "From your Bitcoin") and on the Send sheets (Bitcoin and Dollars, under the search field), and the Investments deposit picker's row for the same door: a cryptocurrency other than bitcoin (USDC, ETH…), received from or sent to a wallet or an exchange. Neither "from" nor "to": the same words serve both. "Crypto" as people say it, short: one line on a card half the screen wide.
  ///
  /// In en, this message translates to:
  /// **'Another crypto'**
  String get receiveAnotherCrypto;

  /// Under "Another crypto" (the Receive sheets' card and the Send sheets' card under the search field), and under "Dollars" on the Dollars Receive (the dollar coins it takes): the coins it takes, short, ONE line on a card half the screen wide. {coins} is the two best-known coin tickers offered, already joined, e.g. "USDC, ETH"; 'and more' says there are other coins too, without a count.
  ///
  /// In en, this message translates to:
  /// **'{coins} and more'**
  String anotherCryptoCoinsAndMore(String coins);

  /// Under "Another crypto" (or under "Dollars" on the Dollars Receive) when exactly two coins are offered: both tickers, e.g. "USDC and ETH", "USDC and USDT". ONE line on a card half the screen wide.
  ///
  /// In en, this message translates to:
  /// **'{first} and {second}'**
  String anotherCryptoCoinsPair(String first, String second);

  /// Section label on the first step of the Investments (dollars) withdraw sheet, above the card that moves money home to the person's own spending bitcoin.
  ///
  /// In en, this message translates to:
  /// **'To your wallet'**
  String get usdWithdrawToYourWallet;

  /// Section label on the first step of the Investments (dollars) withdraw sheet, above the grid of coins the dollars can be sent out as, to another wallet or an exchange.
  ///
  /// In en, this message translates to:
  /// **'To another wallet or exchange'**
  String get usdWithdrawToAnotherWallet;

  /// Dollars withdraw sheet, To your wallet: the button on the Bitcoin card that moves dollars home to the Bitcoin balance.
  ///
  /// In en, this message translates to:
  /// **'Withdraw now'**
  String get usdWithdrawNow;

  /// Step 1 of a slip funded from bitcoin: the person's own bitcoin becoming Investments dollars. {amount} is a formatted dollar amount.
  ///
  /// In en, this message translates to:
  /// **'Adding {amount} to Dollars'**
  String slipStepAddingToInvestments(String amount);

  /// Step 2 of a prediction slip funded from Investments: the money moving into the prediction venue, phrased around the bet, never as a move into Investments.
  ///
  /// In en, this message translates to:
  /// **'Getting your prediction ready'**
  String get slipStepPreparingPrediction;

  /// Step 2 of an Investing order slip funded from Investments: the money moving into the trading venue, phrased around the order.
  ///
  /// In en, this message translates to:
  /// **'Preparing your order'**
  String get slipStepPreparingOrder;

  /// Step 3 of a funded prediction slip: the bet being placed at a fresh price. {amount} is the stake, {side} the outcome (Yes, No, a team).
  ///
  /// In en, this message translates to:
  /// **'Placing {amount} on {side}'**
  String slipStepPlacingBet(String amount, String side);

  /// Step 3 of a funded Investing order slip: the order being placed. {amount} is the margin, {side} Long/Short/Buy, {market} the market's short name (e.g. Opening $5 Long NVIDIA).
  ///
  /// In en, this message translates to:
  /// **'Opening {amount} {side} {market}'**
  String slipStepOpeningOrder(String amount, String side, String market);

  /// Calm line under a money journey (an order's funding on the slip, a move in its Activity detail) once it runs longer than expected: 1.5 times its estimate, or 90 seconds without one. The money is safe; nothing to do.
  ///
  /// In en, this message translates to:
  /// **'Taking longer than expected. Hang tight, almost done.'**
  String get slipStepTakingLonger;

  /// Line above a slip's button when its funding stopped with the money in Investments and the order not placed: one tap places it. {amount} is a formatted dollar amount.
  ///
  /// In en, this message translates to:
  /// **'Your {amount} is in Dollars. Tap to place.'**
  String slipFundingReadyToPlace(String amount);

  /// Slip message when the bitcoin to Investments conversion failed and the provider refunds the bitcoin to the person's wallet.
  ///
  /// In en, this message translates to:
  /// **'Adding to Dollars didn\'t go through. Your bitcoin is coming back.'**
  String get slipFundingBitcoinBack;

  /// Slip funding steps, the line under a failed placement step: the order was refused because the price moved past the approved maximum while the money was on its way. Followed by where the money is.
  ///
  /// In en, this message translates to:
  /// **'Price moved too fast.'**
  String get slipFundingPriceMoved;

  /// Slip funding steps, the line under a failed step: a short (5 or 15 minute) prediction round closed before the money moved for the bet arrived. Followed by where the money is.
  ///
  /// In en, this message translates to:
  /// **'This round closed before your money arrived.'**
  String get slipFundingRoundClosed;

  /// Slip funding steps, the line under a failed placement step of a 5-minute crypto Up or Down round: the price moved past what was approved while the money was moving. {price} is the price now as a chance ("81%"). Followed by where the money is; the button retries at that price.
  ///
  /// In en, this message translates to:
  /// **'Price changed to {price} while your money was moving.'**
  String slipFundingRoundPriceMoved(String price);

  /// Slip funding steps, the whole line under a failed step of a 5-minute crypto Up or Down round that ended while the money for the bet was moving. {amount} is a formatted dollar amount, now Predictions cash.
  ///
  /// In en, this message translates to:
  /// **'This round ended while your money was moving. Your {amount} is in Predictions.'**
  String slipFundingRoundEnded(String amount);

  /// Slip funding steps: after a funded prediction did not place, where its money is now (as Predictions cash, available). {amount} is a formatted dollar amount.
  ///
  /// In en, this message translates to:
  /// **'Your {amount} is in Predictions. Tap to try again.'**
  String slipFundingInPredictions(String amount);

  /// Slip funding steps: after a funded Investing order did not place, where its money is now (as Investing cash, available). {amount} is a formatted dollar amount.
  ///
  /// In en, this message translates to:
  /// **'Your {amount} is in Investing. Tap to try again.'**
  String slipFundingInInvesting(String amount);

  /// The margin sheet's last funding step, while money moves to add margin to an isolated Investing position. {amount} is the margin added, {coin} the market (e.g. Adding $5 margin to BTC).
  ///
  /// In en, this message translates to:
  /// **'Adding {amount} margin to {coin}'**
  String hlMarginStepAdding(String amount, String coin);

  /// Line above the margin sheet's button when adding margin funded from bitcoin stopped with the money in Investments and the margin not added. {amount} is what the bitcoin added.
  ///
  /// In en, this message translates to:
  /// **'Your {amount} is in Dollars. Tap to add margin.'**
  String hlMarginFundingReady(String amount);

  /// Label of an open position's row that opens its protective orders (stop loss, trailing stop, or a sell-at-a-price order).
  ///
  /// In en, this message translates to:
  /// **'Protect it'**
  String get positionProtectIt;

  /// Risk line on an open long Investing position. {market} is the ticker (e.g. NVDA), {price} its liquidation price, {amount} the money lost when the position is liquidated there.
  ///
  /// In en, this message translates to:
  /// **'If {market} falls to {price}, this position closes and you lose {amount}.'**
  String hlRiskLiquidationLong(String market, String price, String amount);

  /// Risk line on an open short Investing position. {market} is the ticker (e.g. NVDA), {price} its liquidation price (above the current price), {amount} the money lost when the position is liquidated there.
  ///
  /// In en, this message translates to:
  /// **'If {market} rises to {price}, this position closes and you lose {amount}.'**
  String hlRiskLiquidationShort(String market, String price, String amount);

  /// Risk line on an open prediction. {outcome} is the held outcome (e.g. Yes, a team), {cost} what was paid (lost if it loses), {payout} what the shares pay if it wins.
  ///
  /// In en, this message translates to:
  /// **'If {outcome} loses, you lose {cost}; if it wins, you get {payout}.'**
  String polyRiskOutcome(String outcome, String cost, String payout);

  /// A money step running: {amount} (formatted dollars) leaving the balance {source} (Bitcoin, Dollars, Predictions, Investing) for an order or a move. Shown with a small spinner under the slip or sheet button.
  ///
  /// In en, this message translates to:
  /// **'Moving {amount} from {source}'**
  String moneyStepMovingFrom(String amount, String source);

  /// The same money step once it landed (shown with a check). {amount} formatted dollars, {source} the balance it came from.
  ///
  /// In en, this message translates to:
  /// **'Moved {amount} from {source}'**
  String moneyStepMovedFrom(String amount, String source);

  /// A money step running between two named balances, e.g. Moving $12.00 from Investing → Bitcoin. {amount} formatted dollars, {source} and {destination} balance names.
  ///
  /// In en, this message translates to:
  /// **'Moving {amount} from {source} → {destination}'**
  String moneyStepMovingFromTo(
      String amount, String source, String destination);

  /// The same step once it landed (shown with a check). {amount} formatted dollars, {source} and {destination} balance names.
  ///
  /// In en, this message translates to:
  /// **'Moved {amount} from {source} → {destination}'**
  String moneyStepMovedFromTo(String amount, String source, String destination);

  /// A money step that failed (shown with the error sign). {amount} formatted dollars, {source} the balance name. The line under the steps says where the money is.
  ///
  /// In en, this message translates to:
  /// **'{amount} from {source} didn\'t move'**
  String moneyStepMoveFailed(String amount, String source);

  /// A direct route was refused before any money left, so the money takes the longer way through another balance, e.g. Bitcoin route busy, going via Dollars. {source} and {via} are balance names.
  ///
  /// In en, this message translates to:
  /// **'{source} route busy, going via {via}'**
  String moneyStepFellBack(String source, String via);

  /// A direct route was not taken before any money left, for a reason the person cannot act on, so the money takes the longer way through another balance, e.g. Predictions going via Dollars. {source} and {via} are balance names.
  ///
  /// In en, this message translates to:
  /// **'{source} going via {via}'**
  String moneyStepViaDollars(String source, String via);

  /// A direct route is not offered right now (not available, paused or refused recently), so before any money left it takes the longer way through another balance, e.g. Predictions route unavailable, going via Dollars. {source} and {via} are balance names.
  ///
  /// In en, this message translates to:
  /// **'{source} route unavailable, going via {via}'**
  String moneyStepRouteUnavailable(String source, String via);

  /// The amount is under what the direct route takes, so the money takes the longer way through another balance, e.g. Too small to go straight from Predictions, going via Dollars. {source} and {via} are balance names.
  ///
  /// In en, this message translates to:
  /// **'Too small to go straight from {source}, going via {via}'**
  String moneyStepTooSmallDirect(String source, String via);

  /// Activity row and detail of a move whose money was for an order (Investing or Predictions): the money came home to the spending dollar balance but the order and its move into the venue never went, so the money is in that balance. {amount} is a formatted dollar amount, {balance} the dollar balance's display name.
  ///
  /// In en, this message translates to:
  /// **'Your {amount} is in {balance}. The order didn\'t go through'**
  String multiMoveOrderWaiting(String amount, String balance);

  /// Predictions readiness sub-step: the dollars that arrived (USDC.e) are converted to pUSD, the token predictions are placed with. Running.
  ///
  /// In en, this message translates to:
  /// **'Converting to pUSD'**
  String get moneyStepConverting;

  /// The same sub-step once done (shown with a check).
  ///
  /// In en, this message translates to:
  /// **'Converted to pUSD'**
  String get moneyStepConverted;

  /// Money steps checkpoint at the venue (Predictions, Investing) while two or more funding legs converge on it: nothing at the venue (the pUSD conversion, the allowance, the order) runs until the venue's own balances show every leg's money. {count} is the number of legs (2 = both). Running.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =2{Waiting for both to arrive} other{Waiting for all of it to arrive}}'**
  String moneyStepGathering(int count);

  /// The same checkpoint, done: every leg's money is confirmed at the venue. {count} is the number of legs (2 = both).
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =2{Both arrived} other{All of it arrived}}'**
  String moneyStepGathered(int count);

  /// The money journey's status line while two funding legs run at the same time: {amount1} (formatted dollars) leaving the balance {source1} and {amount2} leaving {source2} (Bitcoin, Dollars, Predictions, Investing).
  ///
  /// In en, this message translates to:
  /// **'Moving {amount1} from {source1} and {amount2} from {source2}'**
  String moneyStepMovingTwo(
      String amount1, String source1, String amount2, String source2);

  /// The money journey's status line while three or more funding legs run at the same time: {amount} (formatted dollars, all of them together) leaving {count} balances.
  ///
  /// In en, this message translates to:
  /// **'Moving {amount} from {count} balances'**
  String moneyStepMovingMany(String amount, int count);

  /// Predictions readiness sub-step, only when needed: the prediction venue is allowed to spend the account's pUSD. Running.
  ///
  /// In en, this message translates to:
  /// **'Approving spend'**
  String get moneyStepApproving;

  /// The same sub-step once done (shown with a check).
  ///
  /// In en, this message translates to:
  /// **'Spend approved'**
  String get moneyStepApproved;

  /// Predictions readiness sub-step: waiting until the prediction venue itself shows the balance that covers the bet. Running.
  ///
  /// In en, this message translates to:
  /// **'Confirming balance'**
  String get moneyStepConfirming;

  /// The same sub-step once done (shown with a check).
  ///
  /// In en, this message translates to:
  /// **'Balance confirmed'**
  String get moneyStepConfirmed;

  /// Investing readiness sub-step: the dollars that arrived are being credited where the order draws from. Running.
  ///
  /// In en, this message translates to:
  /// **'Crediting to trading balance'**
  String get moneyStepCrediting;

  /// The same sub-step once done (shown with a check).
  ///
  /// In en, this message translates to:
  /// **'Credited to trading balance'**
  String get moneyStepCredited;

  /// A move of Dollars into Bitcoin, running. {amount} formatted dollars. Never "buy": the money is the user's own.
  ///
  /// In en, this message translates to:
  /// **'Moving {amount} to Bitcoin'**
  String moneyStepBuying(String amount);

  /// A move of Dollars into Bitcoin, done. {amount} formatted dollars. Never "bought": the money is the user's own.
  ///
  /// In en, this message translates to:
  /// **'Moved {amount} to Bitcoin'**
  String moneyStepBought(String amount);

  /// The last step of a move to Bitcoin: the bitcoin landing in the wallet. Running.
  ///
  /// In en, this message translates to:
  /// **'Arriving in Bitcoin'**
  String get moneyStepArriving;

  /// The same step once the bitcoin is in the wallet (shown with a check).
  ///
  /// In en, this message translates to:
  /// **'Arrived in Bitcoin'**
  String get moneyStepArrived;

  /// The last step of a send from Investments, running: the dollars leaving Dollars for the recipient once the money that came home from the venues landed. {amount} formatted dollars. Shown with a small spinner.
  ///
  /// In en, this message translates to:
  /// **'Sending {amount}'**
  String moneyStepSending(String amount);

  /// The same step once the send settled (shown with a check). {amount} formatted dollars.
  ///
  /// In en, this message translates to:
  /// **'Sent {amount}'**
  String moneyStepSent(String amount);

  /// One step of a money move in its Activity detail, compact: where the money went and how much, e.g. Investing → Dollars · $20.69. The line's icon says whether it is running, done or failed. {source} and {destination} are balance names (or where a send went), {amount} formatted dollars.
  ///
  /// In en, this message translates to:
  /// **'{source} → {destination} · {amount}'**
  String moneyStepCompact(String source, String destination, String amount);

  /// Money journey: the small heading over the checkpoints listed under the map, the sub-steps happening at the destination balance (e.g. At Predictions: Approving spend, Confirming balance, Placing $12 on Yes). {place} is the balance name (Bitcoin, Dollars, Investing, Predictions).
  ///
  /// In en, this message translates to:
  /// **'At {place}'**
  String moneyJourneyAt(String place);

  /// Money journey: the small chip under the destination station while several legs are still on their way, how many of them have landed there. {count} and {total} are small whole numbers.
  ///
  /// In en, this message translates to:
  /// **'{count} of {total} arrived'**
  String moneyJourneyArrived(int count, int total);

  /// Money journey: the status line on top of the map once a funded order (a bet, an Investing order, added margin) placed; one cheerful word, beside the amount.
  ///
  /// In en, this message translates to:
  /// **'Placed!'**
  String get moneyJourneyPlaced;

  /// Activity detail of an Investing move by CCTP whose one-time quote was refunded: the USDC went back to the wallet's own EVM address on Arbitrum. Plain caption; tapping it copies the full address. {network} is the network name (Arbitrum), {address} the address shortened (0x1234…abcd).
  ///
  /// In en, this message translates to:
  /// **'Refunded to your {network} address {address}.'**
  String cctpRefundReturnedTo(String network, String address);

  /// Second caption under cctpRefundReturnedTo, for a wallet whose EVM key uses the standard format (m/44'/60'/0'/0/0 from the recovery phrase): the refunded USDC can be moved by importing the same 12 words into a wallet like MetaMask. MetaMask is a product name.
  ///
  /// In en, this message translates to:
  /// **'To move it, use a wallet like MetaMask with the same recovery phrase.'**
  String get cctpRefundMoveWithWallet;

  /// Second caption under cctpRefundReturnedTo, for a wallet whose EVM key uses the legacy format (other wallets do not reproduce it from the phrase): Support helps move the refunded USDC.
  ///
  /// In en, this message translates to:
  /// **'To move it, contact Support.'**
  String get cctpRefundContactSupport;

  /// Portfolio screen: the middle pill of the Positions | Profits | Activity switch (one short everyday word, never an abbreviation like P&L), for each venue's profit and loss, the all-time stats and the resting orders (the chart is the screen's hero). Was "P&L Charts" until the overhaul of 4 November 2026.
  ///
  /// In en, this message translates to:
  /// **'Profits'**
  String get portfolioSectionPnlCharts;

  /// Portfolio screen: the first pill (and the screen's default) of the Positions | P&L | Activity switch, for the open positions (the biggest as squares, the rest under their venue). Was "Portfolio" until the screen's overhaul of 4 November 2026; the key keeps its old name.
  ///
  /// In en, this message translates to:
  /// **'Positions'**
  String get portfolioSectionBalances;

  /// Balance chart (Bitcoin home, Dollars), header above the line for the 1W range: {change} is the signed amount, e.g. '+₿6,938' or '−$12.30', optionally followed by a small percent.
  ///
  /// In en, this message translates to:
  /// **'{change} past week'**
  String balanceChangePastWeek(String change);

  /// Balance chart header for the 1M range; {change} as in balanceChangePastWeek.
  ///
  /// In en, this message translates to:
  /// **'{change} past month'**
  String balanceChangePastMonth(String change);

  /// Balance chart header for the 3M range; {change} as in balanceChangePastWeek.
  ///
  /// In en, this message translates to:
  /// **'{change} past 3 months'**
  String balanceChangePast3Months(String change);

  /// Balance chart header for the 1Y range; {change} as in balanceChangePastWeek.
  ///
  /// In en, this message translates to:
  /// **'{change} past year'**
  String balanceChangePastYear(String change);

  /// Balance chart header for the ALL range (the whole history); {change} as in balanceChangePastWeek.
  ///
  /// In en, this message translates to:
  /// **'{change} all time'**
  String balanceChangeAllTime(String change);

  /// Balance chart header after a pinch or pan, for a window ending now: {change} as in balanceChangePastWeek, {date} the window's first day ('Oct 6').
  ///
  /// In en, this message translates to:
  /// **'{change} since {date}'**
  String balanceChangeSince(String change, String date);

  /// Balance chart header after a pan back in time: {change} as in balanceChangePastWeek, {start} and {end} the window's first and last dates.
  ///
  /// In en, this message translates to:
  /// **'{change}, {start} – {end}'**
  String balanceChangeBetween(String change, String start, String end);

  /// Balance chart header for the 1W range when the balance is the same at both ends.
  ///
  /// In en, this message translates to:
  /// **'No change in the past week'**
  String get balanceNoChangePastWeek;

  /// Balance chart header for the 1M range when the balance is the same at both ends.
  ///
  /// In en, this message translates to:
  /// **'No change in the past month'**
  String get balanceNoChangePastMonth;

  /// Balance chart header for the 3M range when the balance is the same at both ends.
  ///
  /// In en, this message translates to:
  /// **'No change in the past 3 months'**
  String get balanceNoChangePast3Months;

  /// Balance chart header for the 1Y range when the balance is the same at both ends.
  ///
  /// In en, this message translates to:
  /// **'No change in the past year'**
  String get balanceNoChangePastYear;

  /// Balance chart header, balance the same at both ends of a window ending now (ALL, or after a pinch); {date} the window's first day.
  ///
  /// In en, this message translates to:
  /// **'No change since {date}'**
  String balanceNoChangeSince(String date);

  /// Balance chart header, balance the same at both ends of a window panned back in time; {start} and {end} its dates.
  ///
  /// In en, this message translates to:
  /// **'No change, {start} – {end}'**
  String balanceNoChangeBetween(String start, String end);

  /// Quiet one-line message centred on the Bitcoin balance chart when the balance is zero across the whole selected range.
  ///
  /// In en, this message translates to:
  /// **'Your balance over time shows here once you hold bitcoin'**
  String get balanceChartEmptyBitcoin;

  /// Quiet one-line message centred on the Dollars balance chart when the balance is zero across the whole selected range.
  ///
  /// In en, this message translates to:
  /// **'Your balance over time shows here once you hold dollars'**
  String get balanceChartEmptyDollars;

  /// Trend charts (P&L, Bitcoin Balance, Dollars balance): the period named after the change for the 1D range, the last 24 hours read hour by hour, e.g. '▲ $3.10 · Past day'.
  ///
  /// In en, this message translates to:
  /// **'Past day'**
  String get chartPeriodPastDay;

  /// Trend charts (P&L, Bitcoin Balance, Dollars balance): the period named after the change line's figures for the 1W range, e.g. '▲ $31.84 · Past week'.
  ///
  /// In en, this message translates to:
  /// **'Past week'**
  String get chartPeriodPastWeek;

  /// Trend charts: the period after the change for the 1M range.
  ///
  /// In en, this message translates to:
  /// **'Past month'**
  String get chartPeriodPastMonth;

  /// Trend charts: the period after the change for the 3M range.
  ///
  /// In en, this message translates to:
  /// **'Past 3 months'**
  String get chartPeriodPast3Months;

  /// Trend charts: the period after the change for the 1Y range.
  ///
  /// In en, this message translates to:
  /// **'Past year'**
  String get chartPeriodPastYear;

  /// Trend charts: the period after the change for the ALL range (the whole history).
  ///
  /// In en, this message translates to:
  /// **'All time'**
  String get chartPeriodAllTime;

  /// Trend charts: the change line when the value is the same at both ends of the period, e.g. 'No change · Past month'.
  ///
  /// In en, this message translates to:
  /// **'No change'**
  String get chartNoChange;

  /// Portfolio P&L chart: the one quiet caption under the headline when there is no P&L history yet; no chart is drawn.
  ///
  /// In en, this message translates to:
  /// **'Your profits show up after your first position.'**
  String get pnlChartNoHistory;

  /// Bitcoin and Dollars balance charts: the one quiet caption under the headline when the account has no history yet; no chart is drawn.
  ///
  /// In en, this message translates to:
  /// **'Your balance history starts with your first transaction.'**
  String get balanceChartNoHistory;

  /// Quiet one-line message centred on the Portfolio profit and loss chart (P&L charts) when the P&L is zero across the whole selected range, e.g. before the first trade or prediction.
  ///
  /// In en, this message translates to:
  /// **'Your profits show here once you trade or predict'**
  String get pnlChartEmpty;

  /// Investments, Portfolio: small secondary line, how many open positions there are (Investing positions and predictions together): above the Positions list.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 position} other{{count} positions}}'**
  String portfolioPositionsCount(int count);

  /// Investments, Portfolio, Balances: row title for all spare cash added up (Dollars plus the cash at Hyperliquid and Polymarket): money ready for a new trade or prediction, not in positions. Was "Buying power" until October 2026.
  ///
  /// In en, this message translates to:
  /// **'Available to invest'**
  String get portfolioBuyingPower;

  /// Investments, Portfolio, Balances: small secondary line under "Investing" when no Investing position is open.
  ///
  /// In en, this message translates to:
  /// **'No open positions'**
  String get portfolioNoOpenPositions;

  /// Investments, Portfolio, Positions: a Predictions row's facts after the outcome ('Yes · 4.99 shares · avg 72¢'). {shares} is the number of shares, {price} the average price paid in cents (72¢).
  ///
  /// In en, this message translates to:
  /// **'{shares} shares · avg {price}'**
  String portfolioRowShares(String shares, String price);

  /// Investments, Portfolio, Positions: an Investing row's entry price at the end of its facts ('Long · 0.00012 BTC · entry $90,120'). Lowercase mid-line. {price} is a formatted dollar price.
  ///
  /// In en, this message translates to:
  /// **'entry {price}'**
  String portfolioRowEntry(String price);

  /// Activity row status while money moves between the person's own places (an Orchestra move, a venue cash pull) and has not landed yet. Replaces 'Pending' on those rows.
  ///
  /// In en, this message translates to:
  /// **'On its way'**
  String get activityOnItsWay;

  /// Investing browser pill for the venue's Tradfi group (stocks, indices, commodities, FX, pre-IPO). Plain word, not the site's jargon.
  ///
  /// In en, this message translates to:
  /// **'Stocks and shares'**
  String get investingTradfi;

  /// Home, the compact action row under the balance: the Purchase bitcoin action's one-word label under its round button (the big button says Purchase Bitcoin).
  ///
  /// In en, this message translates to:
  /// **'Purchase'**
  String get purchaseShort;

  /// Investments category sheet: the small label over the first card, the starred, trending, breaking, new and live categories of a venue.
  ///
  /// In en, this message translates to:
  /// **'Discover'**
  String get categoryGroupDiscover;

  /// Investments category sheet, Investing: the label over the card of market categories (Traditional, Crypto, Perps, Spot, Pre-launch).
  ///
  /// In en, this message translates to:
  /// **'Markets'**
  String get categoryGroupMarkets;

  /// Investments category sheet, Predictions: the label over the card of subject categories (Politics, Sports, Crypto…).
  ///
  /// In en, this message translates to:
  /// **'Topics'**
  String get categoryGroupTopics;

  /// Investments category sheet, Predictions: the label over the cards of polymarket.com's current themes (2028 Election, Midterms, Iran…), the home page's own chip row; it sits between the Trending card and the 'Topics' label. Two or three short words.
  ///
  /// In en, this message translates to:
  /// **'Trending now'**
  String get categoryGroupTrendingNow;

  /// Category sheet tile, second line: how many markets the category holds. {count} is the number.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 market} other{{count} markets}}'**
  String categoryStatMarkets(int count);

  /// Category sheet, the Trending tile's second line lead: 'Most active · ▲ 1.8% today'.
  ///
  /// In en, this message translates to:
  /// **'Most active'**
  String get categoryStatMostActive;

  /// Category sheet, the Trending tile's second line tail, after the median move: '▲ 1.8% today'. Lowercase mid-line.
  ///
  /// In en, this message translates to:
  /// **'today'**
  String get categoryStatToday;

  /// Category sheet, a Predictions tile's second line: the loaded events' 24h volume added up. {amount} is compact money ($12M).
  ///
  /// In en, this message translates to:
  /// **'{amount} vol today'**
  String categoryStatVolToday(String amount);

  /// Category sheet, the wide tile at the top of a group's subcategory grid: the whole group, no subcategory ('All Traditional', 'All Politics'). {group} is the group's name.
  ///
  /// In en, this message translates to:
  /// **'All {group}'**
  String categoryAllOf(String group);

  /// Search sheet, before any text: the small label over the row of chips with the day's biggest Investing moves.
  ///
  /// In en, this message translates to:
  /// **'Moving now'**
  String get searchHomeMovingNow;

  /// Search sheet, before any text: the small label over three trending prediction rows.
  ///
  /// In en, this message translates to:
  /// **'Trending predictions'**
  String get searchHomeTrendingPredictions;

  /// The floating Sal bar while the category grid sheet is open.
  ///
  /// In en, this message translates to:
  /// **'Pick a market group'**
  String get barPickMarketGroup;

  /// Second line of the floating Sal bar while the category grid sheet is open.
  ///
  /// In en, this message translates to:
  /// **'or ask Sal to find one'**
  String get barPickMarketGroupSub;

  /// The floating Sal bar on a market or position page (Predictions and Investing): the recommended action. Founder (1 November 2026): say "Send to a friend", never "Share".
  ///
  /// In en, this message translates to:
  /// **'Send to a friend'**
  String get barShareWithFriends;

  /// The line under Send to a friend on a single prediction's page.
  ///
  /// In en, this message translates to:
  /// **'Send the market or a prediction'**
  String get barShareMarketSub;

  /// Second line of the floating Sal bar on a position page.
  ///
  /// In en, this message translates to:
  /// **'Send the market or your position'**
  String get barSharePositionSub;

  /// Action row on a market page: sends a link to the market (opens the market send sheet). Founder: never "Share" on Predictions or Investing.
  ///
  /// In en, this message translates to:
  /// **'Send the market'**
  String get shareTheMarket;

  /// Under Send the market on the Sal sheet's card: what happens.
  ///
  /// In en, this message translates to:
  /// **'They get a link to look at it'**
  String get shareTheMarketSub;

  /// Action row on a position page: sends the market and how the position is doing. Founder: never "Share" on Predictions or Investing.
  ///
  /// In en, this message translates to:
  /// **'Send this position'**
  String get shareThisPosition;

  /// Second line of the Share this position row.
  ///
  /// In en, this message translates to:
  /// **'The market and how you\'re doing'**
  String get shareThisPositionSub;

  /// Action row on a Predictions market or position page, and the send sheet's title: sends the pick (outcome and amount) as a link the recipient places.
  ///
  /// In en, this message translates to:
  /// **'Send this prediction'**
  String get sendThisPrediction;

  /// Action row on an Investing market or position page, and the send sheet's title: sends the pick (Long / Short and amount) as a link the recipient places.
  ///
  /// In en, this message translates to:
  /// **'Send this investment'**
  String get sendThisInvestment;

  /// Second line of the Send this prediction / investment row and the send sheet's subtitle.
  ///
  /// In en, this message translates to:
  /// **'They get your pick, ready to place'**
  String get sendThisPickSub;

  /// The pick line: the outcome ('Yes', 'Long') on the market's title. Shown above the amount on the send sheet and on the Claim screen's preview card.
  ///
  /// In en, this message translates to:
  /// **'{outcome} on {title}'**
  String sharePickOn(String outcome, String title);

  /// Portfolio screen, the line under the hero ring: the label before what is invested (Investing + Predictions at work).
  ///
  /// In en, this message translates to:
  /// **'Invested'**
  String get portfolioInvestedLabel;

  /// Portfolio screen, the line under the hero ring: the label before the Dollars cash.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get portfolioAvailableLabel;

  /// Bitcoin Balance tab and Dollars balance chart, empty: the title over Sal.
  ///
  /// In en, this message translates to:
  /// **'No balance history yet'**
  String get balanceNoHistoryTitle;

  /// Bitcoin Balance tab and Dollars balance chart, empty: the line under the title.
  ///
  /// In en, this message translates to:
  /// **'It starts with your first transaction.'**
  String get balanceNoHistorySub;

  /// Bitcoin home, Balance tab, the Level square under the chart: the level on the milestone ladder (levels go up as the person's Bitcoin + Dollars total passes round figures), the square's large figure. The level's name is the quiet line above it. Short.
  ///
  /// In en, this message translates to:
  /// **'Level {level}'**
  String balanceGoalLevel(int level);

  /// Level name (level 1, below the first milestone, about $100). Deadpan, playful, never about returns. Short.
  ///
  /// In en, this message translates to:
  /// **'Kute Nap'**
  String get balanceLevelName0;

  /// Level name (level 2, past ~$100). Deadpan, short.
  ///
  /// In en, this message translates to:
  /// **'Kute Coin'**
  String get balanceLevelName1;

  /// Level name (level 3, past ~$250). 'Stacker' as in someone who stacks sats. Short.
  ///
  /// In en, this message translates to:
  /// **'Kute Stack'**
  String get balanceLevelName2;

  /// Level name (level 4, past ~$500). Short.
  ///
  /// In en, this message translates to:
  /// **'Kute Podium'**
  String get balanceLevelName3;

  /// Level name (level 5, past ~$1,000). Short.
  ///
  /// In en, this message translates to:
  /// **'Kute Briefcase'**
  String get balanceLevelName4;

  /// Level name (level 6, past ~$2,500). Short.
  ///
  /// In en, this message translates to:
  /// **'Kute Vault'**
  String get balanceLevelName5;

  /// Level name (level 7, past ~$5,000). Short.
  ///
  /// In en, this message translates to:
  /// **'Kute Tower'**
  String get balanceLevelName6;

  /// Level name (level 8, past ~$10,000). Short.
  ///
  /// In en, this message translates to:
  /// **'Kute Bars'**
  String get balanceLevelName7;

  /// Level name (level 9, past ~$25,000). Dog pun (Sal is a dog), means a big shot. Short.
  ///
  /// In en, this message translates to:
  /// **'Kute Heap'**
  String get balanceLevelName8;

  /// Level name (level 10, past ~$50,000). Dog pun, the one at the top. Short.
  ///
  /// In en, this message translates to:
  /// **'Kute Crown'**
  String get balanceLevelName9;

  /// Level name (level 11, past ~$100,000). Short.
  ///
  /// In en, this message translates to:
  /// **'Kute Legend'**
  String get balanceLevelName10;

  /// Level name (level 12 and every level above). Short.
  ///
  /// In en, this message translates to:
  /// **'Off the Kute charts'**
  String get balanceLevelName11;

  /// Bitcoin home, Balance tab, the Level square: the small line over 'Level 3', how far the Bitcoin + Dollars total is towards the next round goal ('62% to $500'). percent is a whole number; goal is a formatted amount. Short: it shares half the screen's width.
  ///
  /// In en, this message translates to:
  /// **'{percent}% to {goal}'**
  String balanceGoalProgress(int percent, String goal);

  /// Bitcoin home, Balance tab: the small section heading under the chart, over the Level and Next goal squares (round balance milestones). One word.
  ///
  /// In en, this message translates to:
  /// **'Goals'**
  String get balanceGoalsHeading;

  /// Bitcoin home, the pill strip over the chart: the tab with the balance chart and its goals (the hero above already shows the balance). One word, the same as balanceGoalsHeading.
  ///
  /// In en, this message translates to:
  /// **'Goals'**
  String get balanceGoalsTab;

  /// Bitcoin home, Goals tab: the title of the sheet opened by the Level square, listing all twelve levels of the milestone ladder with Sal's still, the level's name and the round figure it starts at. One word.
  ///
  /// In en, this message translates to:
  /// **'Levels'**
  String get balanceLadderTitle;

  /// Levels sheet: the round figure a level starts at ('From $250'). amount is a formatted amount. Very short.
  ///
  /// In en, this message translates to:
  /// **'From {amount}'**
  String balanceLadderFrom(String amount);

  /// Levels sheet: the first level, below the first round figure ('Under $100'). amount is a formatted amount. Very short.
  ///
  /// In en, this message translates to:
  /// **'Under {amount}'**
  String balanceLadderUnder(String amount);

  /// Bitcoin home, Balance tab, the Next goal square: its label, over the goal written large ('$500'). The goal is the next round figure for the person's Bitcoin + Dollars total. Short.
  ///
  /// In en, this message translates to:
  /// **'Next goal'**
  String get balanceGoalNext;

  /// Bitcoin home, Balance tab, the Next goal square: what is left to reach the goal ('$250 to go'). amount is a formatted amount. Short: it shares half the screen's width.
  ///
  /// In en, this message translates to:
  /// **'{amount} to go'**
  String balanceGoalToGo(String amount);

  /// Bitcoin home, Balance chart: the small label on the dashed goal line ('Next $500'). Very short.
  ///
  /// In en, this message translates to:
  /// **'Next {goal}'**
  String balanceGoalChartLabel(String goal);

  /// Bitcoin home, Balance tab: the line of the Next goal square, with a chevron, where the square itself opens Move money (bitcoin into the Dollars account) with this amount filled in. One short line in a half-width square. Never imply growth or returns.
  ///
  /// In en, this message translates to:
  /// **'Move {amount} to Dollars'**
  String balanceGoalMove(String amount);

  /// Same row as balanceGoalMove while balances are hidden (no amount).
  ///
  /// In en, this message translates to:
  /// **'Move to Dollars'**
  String get balanceGoalMovePlain;

  /// Bitcoin home, Balance tab: shown once, large, with Sal and confetti in place of the goal squares when the Bitcoin + Dollars total passes a round goal ('You passed $250').
  ///
  /// In en, this message translates to:
  /// **'You passed {amount}'**
  String balanceMilestonePassed(String amount);

  /// The deadpan line under balanceMilestonePassed: the total counts Bitcoin and Dollars, and Sal (the dog mascot) plays it cool. One short line.
  ///
  /// In en, this message translates to:
  /// **'Bitcoin and Dollars together. Sal is acting like it\'s nothing.'**
  String get balanceMilestonePassedLine;

  /// Portfolio P&L Charts, empty: the title over Sal.
  ///
  /// In en, this message translates to:
  /// **'No profits yet'**
  String get pnlNoHistoryTitle;

  /// Portfolio P&L Charts: the small title over the per-venue P&L rows.
  ///
  /// In en, this message translates to:
  /// **'By venue'**
  String get pnlByVenue;

  /// Portfolio screen hero: the small chip beside the Invested figure, shown while one venue (Predictions or Investing) is picked on the P&L section; tapping it shows both venues together again. Short, one word.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get portfolioPnlAllVenues;

  /// Portfolio screen, Positions: a quiet line under the open positions' P&L chart when some open positions could not be drawn on it (their opening fill or their market's price history could not be read). The chart draws the others; the Open P&L figure still counts every position.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 position not charted (history unavailable)} other{{count} positions not charted (history unavailable)}}'**
  String portfolioOpenPnlNotCharted(int count);

  /// Portfolio screen hero, while a finger scrubs the P&L chart: the gain from the range's start to the point under the finger, before the date ("Up $4.10 · Oct 12"). amount is money, already formatted.
  ///
  /// In en, this message translates to:
  /// **'Up {amount}'**
  String portfolioHeroUp(String amount);

  /// Portfolio screen hero, while a finger scrubs the P&L chart: the loss from the range's start to the point under the finger, before the date ("Down $1.20 · Oct 12"). amount is money, already formatted, unsigned.
  ///
  /// In en, this message translates to:
  /// **'Down {amount}'**
  String portfolioHeroDown(String amount);

  /// Portfolio screen, P&L tab: the headline when the account made money over the range picked on the chart ("You're up $7.55"); the range is written under it. amount is money, already formatted. Never says 'P&L'.
  ///
  /// In en, this message translates to:
  /// **'You\'re up {amount}'**
  String portfolioPnlYoureUp(String amount);

  /// Portfolio screen, P&L tab: the headline when the account lost money over the range picked on the chart ("You're down $2.10"). amount is money, already formatted, unsigned.
  ///
  /// In en, this message translates to:
  /// **'You\'re down {amount}'**
  String portfolioPnlYoureDown(String amount);

  /// Portfolio screen, P&L tab: a row under the headline, what closed, sold and redeemed positions made or lost over the range (its figure at the row's end). With 'On open positions' it adds up to the headline.
  ///
  /// In en, this message translates to:
  /// **'From closed positions'**
  String get portfolioPnlFromClosed;

  /// Portfolio screen, P&L tab: a row under the headline, what the positions still open made or lost over the range (its figure at the row's end).
  ///
  /// In en, this message translates to:
  /// **'On open positions'**
  String get portfolioPnlOnOpen;

  /// Portfolio screen, P&L tab: small heading over one row per product (Predictions, Investing), each with its P&L over the range. A row tapped draws that product alone.
  ///
  /// In en, this message translates to:
  /// **'By product'**
  String get portfolioPnlByProduct;

  /// Portfolio screen, P&L tab: small heading over the list of positions closed in the range, each with its result; Date and Amount sort it.
  ///
  /// In en, this message translates to:
  /// **'Closed positions'**
  String get portfolioClosedPositions;

  /// Portfolio screen, Positions tab: a small pill under 'No open positions' that opens the Investing markets. 'Investing' is the name of the app's investing tab.
  ///
  /// In en, this message translates to:
  /// **'Browse Investing'**
  String get portfolioBrowseInvesting;

  /// Dollars page, Overview with no open positions: the button under 'No open positions' that switches to the Investing tab. 'Investing' is the name of the app's investing tab.
  ///
  /// In en, this message translates to:
  /// **'Start investing'**
  String get dollarsStartInvesting;

  /// Portfolio screen, Activity tab: filter chip listing the trades only (Investing opens and closes, predictions placed or sold).
  ///
  /// In en, this message translates to:
  /// **'Trades'**
  String get activityFilterTrades;

  /// Portfolio screen, Activity tab: filter chip listing prediction results only (won, lost, redeemed).
  ///
  /// In en, this message translates to:
  /// **'Payouts'**
  String get activityFilterPayouts;

  /// Portfolio screen, Activity tab: filter chip listing money moving into or out of Investing and Predictions only.
  ///
  /// In en, this message translates to:
  /// **'Transfers'**
  String get activityFilterTransfers;

  /// Activity row title for an Investing fill that closed a long position fully. coin is the symbol. 'long' is the trading side (kept as the app's Long label).
  ///
  /// In en, this message translates to:
  /// **'Closed {coin} long'**
  String activityRowClosedLong(String coin);

  /// Activity row title for an Investing fill that closed a short position fully. coin is the symbol. 'short' is the trading side (kept as the app's Short label).
  ///
  /// In en, this message translates to:
  /// **'Closed {coin} short'**
  String activityRowClosedShort(String coin);

  /// Portfolio P&L Charts stats card: label over the P&L made by closed positions since the account began (it does not follow the chart's range).
  ///
  /// In en, this message translates to:
  /// **'All time realised'**
  String get pnlStatRealisedAllTime;

  /// Portfolio P&L Charts stats card: label over what the positions still open stand at (it does not follow the chart's range).
  ///
  /// In en, this message translates to:
  /// **'All time unrealised'**
  String get pnlStatUnrealisedAllTime;

  /// Portfolio screen, the line under the hero ring while a venue is picked on P&L Charts: the label before what is invested at that venue. venue: the venue's name (Predictions, Investing).
  ///
  /// In en, this message translates to:
  /// **'Invested in {venue}'**
  String portfolioInvestedInVenue(String venue);

  /// Portfolio P&L Charts stats strip: label over the share of closed positions that made money.
  ///
  /// In en, this message translates to:
  /// **'Win rate'**
  String get pnlStatWinRate;

  /// Portfolio screen, shares card: the label of the stats line under the hairline, before the account's all-time profit or loss ("All time ▲ $120.10").
  ///
  /// In en, this message translates to:
  /// **'All time'**
  String get portfolioAllTime;

  /// The floating Sal bar on an informational screen (Receive, scanner, Backup, a receipt): tapping asks Sal to explain the screen.
  ///
  /// In en, this message translates to:
  /// **'What is this?'**
  String get barWhatIsThis;

  /// Second line of the bar on the Receive sheet.
  ///
  /// In en, this message translates to:
  /// **'Sal explains how receiving works'**
  String get barReceiveExplainSub;

  /// The question the Receive sheet's bar sends to Sal.
  ///
  /// In en, this message translates to:
  /// **'Explain this receive screen: the QR, the Lightning address, Unified vs Bitcoin only vs Lightning only, and what \'Also accepts\' means'**
  String get barReceiveQuestion;

  /// The bar on the scanner.
  ///
  /// In en, this message translates to:
  /// **'What can I scan?'**
  String get barScannerLabel;

  /// The question the scanner's bar sends to Sal.
  ///
  /// In en, this message translates to:
  /// **'What can I scan with Kute\'s scanner: addresses, invoices, QR codes, and what happens after a scan?'**
  String get barScannerQuestion;

  /// The bar on Backup and recovery.
  ///
  /// In en, this message translates to:
  /// **'Why back up?'**
  String get barBackupLabel;

  /// The question the Backup screen's bar sends to Sal.
  ///
  /// In en, this message translates to:
  /// **'Why should I back up my wallet, what is the recovery phrase, and how do I keep it safe?'**
  String get barBackupQuestion;

  /// The bar on a transaction receipt.
  ///
  /// In en, this message translates to:
  /// **'What happened here?'**
  String get barReceiptLabel;

  /// The question a receipt's bar sends to Sal.
  ///
  /// In en, this message translates to:
  /// **'Explain this transaction receipt: what moved, the fees, the status and what each line means'**
  String get barReceiptQuestion;

  /// Second line of the bar on an informational screen other than Receive.
  ///
  /// In en, this message translates to:
  /// **'Ask Sal about this screen'**
  String get barAskSalSub;

  /// The floating Sal bar over the Move money screen.
  ///
  /// In en, this message translates to:
  /// **'Move money'**
  String get barMoveMoney;

  /// Second line of the floating Sal bar over the Move money screen.
  ///
  /// In en, this message translates to:
  /// **'ask Sal where it should go'**
  String get barMoveMoneySub;

  /// The floating Sal bar over a receipt or a pending result.
  ///
  /// In en, this message translates to:
  /// **'Ask Sal what happens next'**
  String get barAskWhatNext;

  /// The floating Sal bar over Settings.
  ///
  /// In en, this message translates to:
  /// **'Ask Sal about Kute'**
  String get barAskAboutKute;

  /// Search sheet, before any text: the small label over the last things opened or typed.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get searchHomeRecent;

  /// Search sheet, Recent: clears the list.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get searchHomeClear;

  /// Search sheet: the title of the short menu the scope chip ("All") opens while typing, listing All / Predictions / Investing / Transactions.
  ///
  /// In en, this message translates to:
  /// **'Search in'**
  String get searchScopeTitle;

  /// Search sheet, Predictions scope: the row at the end of the results that reads the next page of matches.
  ///
  /// In en, this message translates to:
  /// **'Show more'**
  String get searchShowMore;

  /// Recipient option on Send: a link anyone can claim with Kute.
  ///
  /// In en, this message translates to:
  /// **'Send to anyone'**
  String get shareSendToAnyone;

  /// No description provided for @shareSendToAnyoneSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A link they claim with Kute'**
  String get shareSendToAnyoneSubtitle;

  /// No description provided for @shareWhoIsItFor.
  ///
  /// In en, this message translates to:
  /// **'Who is it for?'**
  String get shareWhoIsItFor;

  /// No description provided for @shareFirstNameHint.
  ///
  /// In en, this message translates to:
  /// **'First name (optional)'**
  String get shareFirstNameHint;

  /// No description provided for @shareCreateLink.
  ///
  /// In en, this message translates to:
  /// **'Create link'**
  String get shareCreateLink;

  /// No description provided for @shareCreatingLink.
  ///
  /// In en, this message translates to:
  /// **'Creating link'**
  String get shareCreatingLink;

  /// No description provided for @shareCreateFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not create the link. Try again.'**
  String get shareCreateFailed;

  /// An amount of bitcoin stated in the user's currency.
  ///
  /// In en, this message translates to:
  /// **'{amount} in Bitcoin'**
  String shareAmountInBitcoin(String amount);

  /// The text put in the OS share sheet when the sender named the recipient.
  ///
  /// In en, this message translates to:
  /// **'{name}, I sent you {amount} with Kute. Claim it here: {url}'**
  String shareMessageNamed(String name, String amount, String url);

  /// The text put in the OS share sheet when the sender gave no name.
  ///
  /// In en, this message translates to:
  /// **'I sent you {amount} with Kute. Claim it here: {url}'**
  String shareMessageUnnamed(String amount, String url);

  /// The OS share text for a prediction link when the sender named the recipient.
  ///
  /// In en, this message translates to:
  /// **'{name}, I sent you a prediction on Kute: {outcome} on {title}, {amount}. Claim it: {url}'**
  String shareMessagePredictionNamed(
      String name, String outcome, String title, String amount, String url);

  /// The OS share text for a prediction link when the sender gave no name.
  ///
  /// In en, this message translates to:
  /// **'I sent you a prediction on Kute: {outcome} on {title}, {amount}. Claim it: {url}'**
  String shareMessagePredictionUnnamed(
      String outcome, String title, String amount, String url);

  /// The OS share text for an Investing link when the sender named the recipient.
  ///
  /// In en, this message translates to:
  /// **'{name}, I sent you an investment on Kute: {outcome} on {title}, {amount}. Claim it: {url}'**
  String shareMessageInvestmentNamed(
      String name, String outcome, String title, String amount, String url);

  /// The OS share text for an Investing link when the sender gave no name.
  ///
  /// In en, this message translates to:
  /// **'I sent you an investment on Kute: {outcome} on {title}, {amount}. Claim it: {url}'**
  String shareMessageInvestmentUnnamed(
      String outcome, String title, String amount, String url);

  /// No description provided for @shareLinkSentWaiting.
  ///
  /// In en, this message translates to:
  /// **'Link sent · waiting for {name} to claim'**
  String shareLinkSentWaiting(String name);

  /// No description provided for @shareLinkSentWaitingUnnamed.
  ///
  /// In en, this message translates to:
  /// **'Link sent · waiting to be claimed'**
  String get shareLinkSentWaitingUnnamed;

  /// No description provided for @shareLinkClaimedReady.
  ///
  /// In en, this message translates to:
  /// **'Claimed · ready to send'**
  String get shareLinkClaimedReady;

  /// No description provided for @shareLinkPaid.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get shareLinkPaid;

  /// No description provided for @shareLinkCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get shareLinkCancelled;

  /// No description provided for @shareLinkExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get shareLinkExpired;

  /// No description provided for @shareLinkCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel link'**
  String get shareLinkCancel;

  /// No description provided for @shareLinkCancelFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not cancel the link. Try again.'**
  String get shareLinkCancelFailed;

  /// No description provided for @shareLinkShareAgain.
  ///
  /// In en, this message translates to:
  /// **'Share again'**
  String get shareLinkShareAgain;

  /// No description provided for @sharePendingLinksTitle.
  ///
  /// In en, this message translates to:
  /// **'Links you sent'**
  String get sharePendingLinksTitle;

  /// No description provided for @shareClaimedPromptTitle.
  ///
  /// In en, this message translates to:
  /// **'{name} claimed your {amount}'**
  String shareClaimedPromptTitle(String name, String amount);

  /// No description provided for @shareClaimedPromptTitleUnnamed.
  ///
  /// In en, this message translates to:
  /// **'Your {amount} was claimed'**
  String shareClaimedPromptTitleUnnamed(String amount);

  /// No description provided for @shareClaimedPromptBody.
  ///
  /// In en, this message translates to:
  /// **'Send it now to finish. It leaves your wallet only when you confirm.'**
  String get shareClaimedPromptBody;

  /// No description provided for @shareSendNow.
  ///
  /// In en, this message translates to:
  /// **'Send now'**
  String get shareSendNow;

  /// No description provided for @shareLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get shareLater;

  /// Web, Apple browsers, a 12-word wallet not backed up: sheet title.
  ///
  /// In en, this message translates to:
  /// **'Write down your 12 words'**
  String get storageWarningBackupTitle;

  /// Web, Apple browsers: the browser can delete site data after 7 days without a visit (WebKit tracking prevention). Plain fact, no fear copy.
  ///
  /// In en, this message translates to:
  /// **'This wallet lives in this browser. The browser can erase a site\'s data if you don\'t open it for 7 days. Your 12 words are the only way to get it back.'**
  String get storageWarningBackupBody;

  /// Web, iPhone/iPad browser, words backed up: sheet title.
  ///
  /// In en, this message translates to:
  /// **'Add Kute to your Home Screen'**
  String get storageWarningHomeScreenTitle;

  /// Web, iPhone/iPad: the iOS steps (Share menu, Add to Home Screen, as iOS names them). The Home Screen app has its own storage, so the person logs in there with the same 12 words. "Log in" must match startLogIn.
  ///
  /// In en, this message translates to:
  /// **'On your Home Screen, Kute keeps its data even when you don\'t open it for a while. Open the Share menu, then choose Add to Home Screen. Kute there starts empty: tap Log in and enter your 12 words.'**
  String get storageWarningHomeScreenBody;

  /// Web, Safari on a Mac, words backed up: sheet title.
  ///
  /// In en, this message translates to:
  /// **'Add Kute to your Dock'**
  String get storageWarningDockTitle;

  /// Web, Safari on a Mac: the macOS steps (File, Add to Dock, as Safari names them). The Dock app has its own storage. "Log in" must match startLogIn.
  ///
  /// In en, this message translates to:
  /// **'In Safari, choose File, then Add to Dock. Kute then opens from your Dock as its own app, apart from Safari. It starts empty: choose Log in and enter your 12 words.'**
  String get storageWarningDockBody;

  /// No description provided for @shareSendFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not send. Kute will ask again next time it opens.'**
  String get shareSendFailed;

  /// Claim screen headline. sender is a first name or "Someone".
  ///
  /// In en, this message translates to:
  /// **'{sender} sent you {amount}'**
  String claimTitle(String sender, String amount);

  /// Stands in for the sender's name when the link carries none.
  ///
  /// In en, this message translates to:
  /// **'Someone'**
  String get claimSomeone;

  /// No description provided for @claimMarketLine.
  ///
  /// In en, this message translates to:
  /// **'for a prediction on {market}'**
  String claimMarketLine(String market);

  /// No description provided for @claimButton.
  ///
  /// In en, this message translates to:
  /// **'Claim'**
  String get claimButton;

  /// No description provided for @claimClaiming.
  ///
  /// In en, this message translates to:
  /// **'Claiming'**
  String get claimClaiming;

  /// No description provided for @claimOnItsWay.
  ///
  /// In en, this message translates to:
  /// **'On its way'**
  String get claimOnItsWay;

  /// No description provided for @claimArrivesWhenOpens.
  ///
  /// In en, this message translates to:
  /// **'It arrives when {sender} opens Kute.'**
  String claimArrivesWhenOpens(String sender);

  /// Claim screen headline for a link that carries a prediction pick. sender is a first name or "Someone".
  ///
  /// In en, this message translates to:
  /// **'{sender} sent you a prediction'**
  String claimSentPrediction(String sender);

  /// Claim screen headline for a link that carries an Investing pick.
  ///
  /// In en, this message translates to:
  /// **'{sender} sent you an investment'**
  String claimSentInvestment(String sender);

  /// Claim screen preview card, the line under the market's title: the outcome and the amount ('Yes · $12.00').
  ///
  /// In en, this message translates to:
  /// **'{outcome} · {amount}'**
  String claimPickAmount(String outcome, String amount);

  /// Claim screen after the claim of a pick, until the money has arrived in Dollars.
  ///
  /// In en, this message translates to:
  /// **'Waiting for {sender} to send it'**
  String claimWaitingForSender(String sender);

  /// Claim screen headline once the claimed money has arrived.
  ///
  /// In en, this message translates to:
  /// **'{amount} is in your Dollars'**
  String claimArrivedInDollars(String amount);

  /// Claim screen button once the money arrived: opens the bet slip prefilled with the pick. Nothing is placed without the tap in the slip.
  ///
  /// In en, this message translates to:
  /// **'Place the prediction'**
  String get claimPlacePrediction;

  /// Claim screen button for an Investing pick once the money arrived: opens the order slip on the pick's side.
  ///
  /// In en, this message translates to:
  /// **'Place the investment'**
  String get claimPlaceInvestment;

  /// No description provided for @claimOpenMarket.
  ///
  /// In en, this message translates to:
  /// **'Open the market'**
  String get claimOpenMarket;

  /// No description provided for @claimAlreadyClaimed.
  ///
  /// In en, this message translates to:
  /// **'This link was already claimed.'**
  String get claimAlreadyClaimed;

  /// No description provided for @claimExpired.
  ///
  /// In en, this message translates to:
  /// **'This link has expired.'**
  String get claimExpired;

  /// No description provided for @claimUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This link is not available.'**
  String get claimUnavailable;

  /// No description provided for @claimFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not claim. Try again.'**
  String get claimFailed;

  /// No description provided for @claimNeedsWallet.
  ///
  /// In en, this message translates to:
  /// **'Your wallet is still getting ready. Try again in a moment.'**
  String get claimNeedsWallet;

  /// Primary button of the market send sheet (Predictions and Investing): opens the OS share sheet with the link. Founder: never "Share" on these surfaces.
  ///
  /// In en, this message translates to:
  /// **'Send the link'**
  String get shareMarketShareLink;

  /// No description provided for @shareMarketLookAt.
  ///
  /// In en, this message translates to:
  /// **'Look at this on Kute: {title} {link}'**
  String shareMarketLookAt(String title, String link);

  /// No description provided for @shareMarketChance.
  ///
  /// In en, this message translates to:
  /// **'{chance}% chance'**
  String shareMarketChance(String chance);

  /// Send (Bitcoin and Dollars): the search field's placeholder on the Who step. It says the field takes a person (a name, a phone number) and any crypto address (founder: people must realise they can send to other cryptos). One line in the field beside two small buttons: keep it short.
  ///
  /// In en, this message translates to:
  /// **'Name, phone or any crypto address'**
  String get sendRecipientSearchHint;

  /// Send (Bitcoin and Dollars): the search field's placeholder on the Who step while the phone's contacts and links to a phone number are off (a local feature flag). A name finds the recent recipients; the field takes any crypto address. One line in the field beside two small buttons: keep it short.
  ///
  /// In en, this message translates to:
  /// **'Name or any crypto address'**
  String get sendRecipientSearchHintNoPhone;

  /// Send's search result when the person types the name of their own Dollars account ('dollars', 'my dollars'): opens Move money from their Bitcoin into their Dollars. Dollars is the account name.
  ///
  /// In en, this message translates to:
  /// **'Move to your Dollars'**
  String get sendMoveToYourDollars;

  /// Send's search result when the person types the name of their own Bitcoin account ('bitcoin', 'my bitcoin'): opens Move money from their Dollars into their Bitcoin. Bitcoin is the account name.
  ///
  /// In en, this message translates to:
  /// **'Move to your Bitcoin'**
  String get sendMoveToYourBitcoin;

  /// Send's What step: the title of the small sheet asked after picking a person, {name} the contact's name or a typed phone number.
  ///
  /// In en, this message translates to:
  /// **'Send to {name}'**
  String sendWhatTitle(String name);

  /// Send's What step: the line under the title, asking whether the person sends money or a prediction or investment.
  ///
  /// In en, this message translates to:
  /// **'What are you sending?'**
  String get sendWhatSubtitle;

  /// Send's What step: the option to send a prediction or an investment as a gift link they claim with Kute.
  ///
  /// In en, this message translates to:
  /// **'A prediction or investment'**
  String get sendWhatGift;

  /// No description provided for @sendDollarsTitle.
  ///
  /// In en, this message translates to:
  /// **'Send dollars'**
  String get sendDollarsTitle;

  /// No description provided for @sendCoinTitle.
  ///
  /// In en, this message translates to:
  /// **'Send {coin}'**
  String sendCoinTitle(String coin);

  /// No description provided for @sendContacts.
  ///
  /// In en, this message translates to:
  /// **'Contacts'**
  String get sendContacts;

  /// No description provided for @sendToAFriend.
  ///
  /// In en, this message translates to:
  /// **'Send to a friend'**
  String get sendToAFriend;

  /// No description provided for @sendToAFriendSub.
  ///
  /// In en, this message translates to:
  /// **'They claim it with Kute, no wallet needed'**
  String get sendToAFriendSub;

  /// Dollars send and withdraw: the friend-link row and the Sal bar there. Founder (1 November 2026): name the dollars on the Dollars side.
  ///
  /// In en, this message translates to:
  /// **'Send dollars to a friend'**
  String get sendDollarsToAFriend;

  /// No description provided for @sendSomeoneElse.
  ///
  /// In en, this message translates to:
  /// **'Someone else'**
  String get sendSomeoneElse;

  /// No description provided for @sendAllowContactsInSettings.
  ///
  /// In en, this message translates to:
  /// **'Allow contacts in Settings'**
  String get sendAllowContactsInSettings;

  /// No description provided for @sendAllowContactsInSettingsSub.
  ///
  /// In en, this message translates to:
  /// **'Kute can only show contacts you allow'**
  String get sendAllowContactsInSettingsSub;

  /// No description provided for @sendNoContactsMatch.
  ///
  /// In en, this message translates to:
  /// **'No contacts match'**
  String get sendNoContactsMatch;

  /// No description provided for @sendContactsSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search contacts'**
  String get sendContactsSearchHint;

  /// Send screens: the row at the top of the Contacts list until the contacts permission is granted; tapping asks for it.
  ///
  /// In en, this message translates to:
  /// **'See your contacts'**
  String get sendContactsSeeYours;

  /// Under sendContactsSeeYours.
  ///
  /// In en, this message translates to:
  /// **'Send to friends from your phone book'**
  String get sendContactsSeeYoursSub;

  /// Send screens: a typed phone number no contact has; opens the claim link flow for that number.
  ///
  /// In en, this message translates to:
  /// **'Send a link to {phone}'**
  String sendLinkToPhone(String phone);

  /// Accessibility label of the small Kute badge on a contact's avatar (the recipient uses Kute).
  ///
  /// In en, this message translates to:
  /// **'On Kute'**
  String get sendBadgeKute;

  /// Accessibility label of the small lightning badge on a contact's avatar.
  ///
  /// In en, this message translates to:
  /// **'Lightning address'**
  String get sendBadgeLightning;

  /// Dollars Receive sheet, card title: move money from the user's own Bitcoin into Dollars. Bitcoin is the account name.
  ///
  /// In en, this message translates to:
  /// **'From your Bitcoin'**
  String get usdReceiveFromYourBitcoin;

  /// Bitcoin Receive sheet, card title: move money from the user's own Dollars balance into Bitcoin. Dollars is the account name.
  ///
  /// In en, this message translates to:
  /// **'From your Dollars'**
  String get receiveFromYourDollars;

  /// Under From your Dollars: the user's Dollars balance, e.g. "$4.75 in Dollars". Dollars is the account name.
  ///
  /// In en, this message translates to:
  /// **'{amount} in Dollars'**
  String usdDollarsBalanceLine(String amount);

  /// Bitcoin Receive sheet, under the Bitcoin card: the networks its QR code accepts.
  ///
  /// In en, this message translates to:
  /// **'Bitcoin and Lightning'**
  String get receiveBitcoinAndLightning;

  /// No description provided for @sendRailBitcoinOnchain.
  ///
  /// In en, this message translates to:
  /// **'Bitcoin · on-chain'**
  String get sendRailBitcoinOnchain;

  /// No description provided for @sendRailLightning.
  ///
  /// In en, this message translates to:
  /// **'Lightning'**
  String get sendRailLightning;

  /// No description provided for @sendRailSpark.
  ///
  /// In en, this message translates to:
  /// **'Spark'**
  String get sendRailSpark;

  /// No description provided for @usdSendNotNetworkAddress.
  ///
  /// In en, this message translates to:
  /// **'Not an {network} address'**
  String usdSendNotNetworkAddress(String network);

  /// No description provided for @usdSendResolvedRail.
  ///
  /// In en, this message translates to:
  /// **'{network} · {asset}'**
  String usdSendResolvedRail(String network, String asset);

  /// No description provided for @sendPickMarket.
  ///
  /// In en, this message translates to:
  /// **'Send a prediction or investment'**
  String get sendPickMarket;

  /// Under Send a prediction or investment: the market search sheet's subtitle and the Send row's second line.
  ///
  /// In en, this message translates to:
  /// **'Search a market, then pick the side'**
  String get sendPickMarketSub;

  /// No description provided for @sendPickMarketSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search predictions and investing'**
  String get sendPickMarketSearchHint;

  /// No description provided for @sendPickMarketNoResults.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches'**
  String get sendPickMarketNoResults;

  /// The send sheet's side step subtitle: two sides (Yes / No, Long / Short), none chosen.
  ///
  /// In en, this message translates to:
  /// **'Pick the side they get'**
  String get sendPickSideSub;

  /// No description provided for @shareSendAgainWhatsApp.
  ///
  /// In en, this message translates to:
  /// **'Send again via WhatsApp'**
  String get shareSendAgainWhatsApp;

  /// No description provided for @shareSendAgainSms.
  ///
  /// In en, this message translates to:
  /// **'Send again via SMS'**
  String get shareSendAgainSms;

  /// No description provided for @sendToLabel.
  ///
  /// In en, this message translates to:
  /// **'Send to'**
  String get sendToLabel;

  /// Top markets card: the small word beside the big Yes chance figure ('71%  chance'). Lowercase, one word.
  ///
  /// In en, this message translates to:
  /// **'chance'**
  String get predictionsChance;

  /// Under an action square that is not live yet.
  ///
  /// In en, this message translates to:
  /// **'Soon'**
  String get actionSoon;

  /// Dollars action row: the quiet line under Send naming what Send does: dollars, a stock pick, or to Bitcoin. Keep it very short (fits under a 52 px square).
  ///
  /// In en, this message translates to:
  /// **'\$ · stocks · ₿'**
  String get sendDollarsCaption;

  /// The Dollars tab's first action under the balance: converts Bitcoin into Dollars (the Move sheet from the spending bitcoin). Short: it sits under a square button.
  ///
  /// In en, this message translates to:
  /// **'Buy dollars'**
  String get buyDollarsAction;

  /// Sheet title when the password manager the user picked for their passkey (e.g. a third-party one) cannot produce the key Kute derives the wallet from.
  ///
  /// In en, this message translates to:
  /// **'This password manager can\'t hold your Kute wallet'**
  String get passkeyPrfUnsupportedTitle;

  /// Sheet body under passkeyPrfUnsupportedTitle. One calm sentence; nothing was saved.
  ///
  /// In en, this message translates to:
  /// **'It doesn\'t support the key Kute needs, so nothing was created.'**
  String get passkeyPrfUnsupportedBody;

  /// iOS primary action: run the passkey step again and save it to Apple's Passwords app.
  ///
  /// In en, this message translates to:
  /// **'Use Apple Passwords'**
  String get passkeyPrfUseApplePasswords;

  /// Android primary action: run the passkey step again and save it to Google Password Manager.
  ///
  /// In en, this message translates to:
  /// **'Use Google Password Manager'**
  String get passkeyPrfUseGooglePasswordManager;

  /// iOS hint under the passkey sheet actions: choose the Passwords app in the system sheet that follows.
  ///
  /// In en, this message translates to:
  /// **'Pick Passwords when asked'**
  String get passkeyPrfPickApplePasswords;

  /// Android hint under the passkey sheet actions: choose Google Password Manager in the system sheet that follows.
  ///
  /// In en, this message translates to:
  /// **'Pick Google Password Manager when asked'**
  String get passkeyPrfPickGooglePasswordManager;

  /// Secondary action: create the wallet with a 12-word recovery phrase instead of a passkey.
  ///
  /// In en, this message translates to:
  /// **'Use a recovery phrase instead'**
  String get passkeyPrfUsePhraseInstead;

  /// Run the same passkey step again.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get passkeyPrfTryAgain;

  /// Sheet title when signing in with a passkey came back without the key that opens the wallet. Nothing is deleted.
  ///
  /// In en, this message translates to:
  /// **'This password manager didn\'t return your Kute key'**
  String get passkeyPrfSignInTitle;

  /// Sheet body under passkeyPrfSignInTitle when an existing wallet is being opened.
  ///
  /// In en, this message translates to:
  /// **'Nothing was changed. Try again and pick the password manager that holds your Kute passkey.'**
  String get passkeyPrfSignInBody;

  /// Sheet body under passkeyPrfSignInTitle in the restore flow.
  ///
  /// In en, this message translates to:
  /// **'It doesn\'t support the key Kute needs to open your wallet. Restore with your recovery phrase instead.'**
  String get passkeyPrfRestoreBody;

  /// Action: restore the wallet by typing its recovery phrase.
  ///
  /// In en, this message translates to:
  /// **'Restore with your recovery phrase'**
  String get passkeyPrfRestoreWithPhrase;

  /// iOS: one quiet line under the passkey option on the wallet creation screen, naming the password manager that supports Kute passkeys.
  ///
  /// In en, this message translates to:
  /// **'Works with Apple Passwords'**
  String get passkeyChoiceWorksWithApple;

  /// Android: one quiet line under the passkey option on the wallet creation screen, naming the password manager that supports Kute passkeys.
  ///
  /// In en, this message translates to:
  /// **'Works with Google Password Manager'**
  String get passkeyChoiceWorksWithGoogle;

  /// Send (Bitcoin and Dollars): the label over the recipient card once a typed, pasted or picked destination resolves.
  ///
  /// In en, this message translates to:
  /// **'Sending to'**
  String get sendRecipientSendingTo;

  /// Send: the small text button on the recipient card that clears the chosen recipient so another can be typed or picked.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get sendRecipientChange;

  /// Send: the Contacts list header while a recipient is chosen; the chosen one is not repeated in it.
  ///
  /// In en, this message translates to:
  /// **'Other contacts'**
  String get sendOtherContacts;

  /// Title of the chart sheet (style and indicators) on a market chart.
  ///
  /// In en, this message translates to:
  /// **'Chart'**
  String get chartSheetTitle;

  /// One-line explanation of the EMA indicator (two exponential moving averages).
  ///
  /// In en, this message translates to:
  /// **'Short-term trend, quick to turn'**
  String get chartIndEmaNote;

  /// Indicator name.
  ///
  /// In en, this message translates to:
  /// **'Bollinger bands'**
  String get chartIndBb;

  /// One-line explanation of Bollinger bands.
  ///
  /// In en, this message translates to:
  /// **'How far the price usually swings'**
  String get chartIndBbNote;

  /// One-line explanation of RSI.
  ///
  /// In en, this message translates to:
  /// **'Whether buying or selling is overstretched'**
  String get chartIndRsiNote;

  /// One-line explanation of MACD.
  ///
  /// In en, this message translates to:
  /// **'Momentum turning up or down'**
  String get chartIndMacdNote;

  /// One-line explanation of VWAP.
  ///
  /// In en, this message translates to:
  /// **'Average price paid, weighted by volume'**
  String get chartIndVwapNote;

  /// One-line explanation of the volume indicator.
  ///
  /// In en, this message translates to:
  /// **'How much traded each bar'**
  String get chartIndVolumeNote;

  /// Button restoring the chart's default style and indicators.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get chartReset;

  /// Toast when a third pane below the chart replaces the oldest one.
  ///
  /// In en, this message translates to:
  /// **'{name} is off: two fit below the chart'**
  String chartPaneLimit(String name);

  /// No description provided for @chartToolCursor.
  ///
  /// In en, this message translates to:
  /// **'Cursor'**
  String get chartToolCursor;

  /// No description provided for @chartToolHorizontalLine.
  ///
  /// In en, this message translates to:
  /// **'Horizontal line'**
  String get chartToolHorizontalLine;

  /// Rail tool on the Advanced chart: a level the app marks when the price reaches it while the app is open. Not a notification.
  ///
  /// In en, this message translates to:
  /// **'Price line'**
  String get chartToolPriceLine;

  /// Chart sheet section title.
  ///
  /// In en, this message translates to:
  /// **'Price lines'**
  String get chartPriceLines;

  /// Chart sheet card that sets a new price line.
  ///
  /// In en, this message translates to:
  /// **'New line'**
  String get chartPriceLineNew;

  /// Note on that card. Must never suggest anything happens while the app is closed.
  ///
  /// In en, this message translates to:
  /// **'Checked only while Kute is open'**
  String get chartPriceLineNewNote;

  /// A waiting price line that sits above the market price.
  ///
  /// In en, this message translates to:
  /// **'Above the price'**
  String get chartPriceLineAbove;

  /// A waiting price line that sits below the market price.
  ///
  /// In en, this message translates to:
  /// **'Below the price'**
  String get chartPriceLineBelow;

  /// A price line the price got to, with the date and time.
  ///
  /// In en, this message translates to:
  /// **'Reached {when}'**
  String chartPriceLineReachedOn(String when);

  /// In-app toast when a price line is reached.
  ///
  /// In en, this message translates to:
  /// **'{coin} reached {price}'**
  String chartPriceLineReachedToast(String coin, String price);

  /// Toast at the limit of price lines.
  ///
  /// In en, this message translates to:
  /// **'You have {count} price lines. Remove one to add another.'**
  String chartPriceLineLimit(int count);

  /// Toast: the level picked is the market price.
  ///
  /// In en, this message translates to:
  /// **'That is the price now. Pick a level above or below it.'**
  String get chartPriceLineAtPrice;

  /// Toast: the level picked is too far from the market price.
  ///
  /// In en, this message translates to:
  /// **'That is too far from the price. Pick a closer level.'**
  String get chartPriceLineTooFar;

  /// Title of the sheet confirming removal of a price line.
  ///
  /// In en, this message translates to:
  /// **'Remove this price line?'**
  String get chartPriceLineRemoveTitle;

  /// Subtitle of that sheet: the market and the level.
  ///
  /// In en, this message translates to:
  /// **'{coin} at {price}'**
  String chartPriceLineRemoveBody(String coin, String price);

  /// Button that removes the price line.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get chartPriceLineRemoveCta;

  /// No description provided for @chartMoreTools.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get chartMoreTools;

  /// No description provided for @chartColor.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get chartColor;

  /// No description provided for @chartBlueColor.
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get chartBlueColor;

  /// No description provided for @chartLineSolid.
  ///
  /// In en, this message translates to:
  /// **'Solid line'**
  String get chartLineSolid;

  /// No description provided for @chartLineDashed.
  ///
  /// In en, this message translates to:
  /// **'Dashed line'**
  String get chartLineDashed;

  /// No description provided for @chartExtendLine.
  ///
  /// In en, this message translates to:
  /// **'Extend to the right'**
  String get chartExtendLine;

  /// No description provided for @chartLock.
  ///
  /// In en, this message translates to:
  /// **'Lock'**
  String get chartLock;

  /// No description provided for @chartUnlock.
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get chartUnlock;

  /// No description provided for @chartDuplicate.
  ///
  /// In en, this message translates to:
  /// **'Duplicate'**
  String get chartDuplicate;

  /// No description provided for @chartHintTapFirstPoint.
  ///
  /// In en, this message translates to:
  /// **'Tap the first point: {tool}'**
  String chartHintTapFirstPoint(String tool);

  /// No description provided for @chartHintTapSecondPoint.
  ///
  /// In en, this message translates to:
  /// **'Now tap the second point.'**
  String get chartHintTapSecondPoint;

  /// No description provided for @chartHintToolKept.
  ///
  /// In en, this message translates to:
  /// **'{tool} stays on. Tap it to stop.'**
  String chartHintToolKept(String tool);

  /// No description provided for @chartHintLocked.
  ///
  /// In en, this message translates to:
  /// **'Locked. Unlock it to move it.'**
  String get chartHintLocked;

  /// No description provided for @chartHintPickToolKeep.
  ///
  /// In en, this message translates to:
  /// **'Pick a tool. Double-tap one to keep it on.'**
  String get chartHintPickToolKeep;

  /// About a market sheet: the quiet line under the market description. {venue} is the exchange or builder name, {kind} is Perp or Spot.
  ///
  /// In en, this message translates to:
  /// **'Traded on {venue} · {kind}'**
  String hlAboutTradedOn(String venue, String kind);

  /// About a market sheet, fallback description: the market's name with its ticker, e.g. 'Bitcoin (BTC)'.
  ///
  /// In en, this message translates to:
  /// **'{name} ({ticker})'**
  String hlAboutMarketLabel(String name, String ticker);

  /// About a market sheet: the description when no curated text exists, for a market listed by a builder exchange on Hyperliquid. {kind} is a phrase like 'a stock-linked perpetual'.
  ///
  /// In en, this message translates to:
  /// **'{market} · {kind} traded on {venue} via Hyperliquid.'**
  String hlAboutFallbackBuilder(String market, String kind, String venue);

  /// About a market sheet: the description when no curated text exists, for a market on Hyperliquid's own exchange. {kind} is a phrase like 'a spot token'.
  ///
  /// In en, this message translates to:
  /// **'{market} · {kind} traded on Hyperliquid.'**
  String hlAboutFallbackMain(String market, String kind);

  /// Fallback market description: kind phrase, lower case, used inside a sentence.
  ///
  /// In en, this message translates to:
  /// **'a perpetual on a crypto token'**
  String get hlAboutKindCryptoPerp;

  /// Fallback market description: kind phrase, lower case, used inside a sentence.
  ///
  /// In en, this message translates to:
  /// **'a stock-linked perpetual'**
  String get hlAboutKindStockPerp;

  /// Fallback market description: kind phrase, lower case, used inside a sentence.
  ///
  /// In en, this message translates to:
  /// **'a commodity-linked perpetual'**
  String get hlAboutKindCommodityPerp;

  /// Fallback market description: kind phrase, lower case, used inside a sentence.
  ///
  /// In en, this message translates to:
  /// **'an index-linked perpetual'**
  String get hlAboutKindIndexPerp;

  /// Fallback market description: kind phrase, lower case, used inside a sentence.
  ///
  /// In en, this message translates to:
  /// **'a currency-pair perpetual'**
  String get hlAboutKindFxPerp;

  /// Fallback market description: kind phrase, lower case, used inside a sentence.
  ///
  /// In en, this message translates to:
  /// **'a perpetual on a private company before its IPO'**
  String get hlAboutKindPreIpoPerp;

  /// Fallback market description: kind phrase, lower case, used inside a sentence.
  ///
  /// In en, this message translates to:
  /// **'an interest-rate perpetual'**
  String get hlAboutKindRatesPerp;

  /// Fallback market description: kind phrase, lower case, used inside a sentence.
  ///
  /// In en, this message translates to:
  /// **'a perpetual'**
  String get hlAboutKindPerp;

  /// Fallback market description: kind phrase, lower case, used inside a sentence.
  ///
  /// In en, this message translates to:
  /// **'a spot token'**
  String get hlAboutKindSpot;

  /// Fallback market description: kind phrase, lower case, used inside a sentence.
  ///
  /// In en, this message translates to:
  /// **'a spot token tracking a stock'**
  String get hlAboutKindStockSpot;

  /// Fallback market description: kind phrase, lower case, used inside a sentence.
  ///
  /// In en, this message translates to:
  /// **'a spot token tracking a commodity'**
  String get hlAboutKindCommoditySpot;

  /// Fallback market description: kind phrase, lower case, used inside a sentence.
  ///
  /// In en, this message translates to:
  /// **'a spot token tracking an index'**
  String get hlAboutKindIndexSpot;

  /// The question Sal is asked when the person long-presses the bar on an Activity receipt (a transaction detail sheet).
  ///
  /// In en, this message translates to:
  /// **'What happened here?'**
  String get receiptAskWhatHappened;

  /// Receipt share card of a prediction placed: the caps line at the top, e.g. 'I'm on Yes'. {side} is the outcome picked (Yes, No or a name). Shown uppercased. Never 'bet'.
  ///
  /// In en, this message translates to:
  /// **'I\'m on {side}'**
  String receiptCardOnSide(String side);

  /// Receipt share card of a prediction placed: the caption under the chance on the speedometer, the market's chance when the prediction was placed.
  ///
  /// In en, this message translates to:
  /// **'Chance when I got in'**
  String get receiptCardEntryChance;

  /// Receipt share card of a prediction sold: the caps line at the top. Shown uppercased.
  ///
  /// In en, this message translates to:
  /// **'Cashed out'**
  String get receiptCardCashedOut;

  /// Receipt share card of a prediction sold: the line under the result, what it sold for. {amount} is formatted money.
  ///
  /// In en, this message translates to:
  /// **'Sold for {amount}'**
  String receiptCardSoldFor(String amount);

  /// Receipt share card of a prediction lost: the caps line at the top, dry and classy, never sad. Shown uppercased.
  ///
  /// In en, this message translates to:
  /// **'Not this time'**
  String get receiptCardNotThisTime;

  /// Receipt share card of a payout from a resolved prediction: the caps line at the top. Shown uppercased.
  ///
  /// In en, this message translates to:
  /// **'Paid out'**
  String get receiptCardPaidOut;

  /// Receipt share card of money moved between the person's own accounts: the caps line at the top. Shown uppercased.
  ///
  /// In en, this message translates to:
  /// **'Moved'**
  String get receiptCardMoved;

  /// Receipt share card, the short deadpan line on a send. PG, no promise of profit.
  ///
  /// In en, this message translates to:
  /// **'No bank was harmed in this payment.'**
  String get receiptEdgeNoBank;

  /// Receipt share card, the short deadpan line on a send.
  ///
  /// In en, this message translates to:
  /// **'Sent. Next.'**
  String get receiptEdgeSentNext;

  /// Receipt share card, the short deadpan line on money received.
  ///
  /// In en, this message translates to:
  /// **'Landed. No forms were filled.'**
  String get receiptEdgeLanded;

  /// Receipt share card, the short deadpan line on money still on its way in.
  ///
  /// In en, this message translates to:
  /// **'On its way. Patience is a feature.'**
  String get receiptEdgeIncoming;

  /// Receipt share card, the short deadpan line on money moved between the person's own accounts.
  ///
  /// In en, this message translates to:
  /// **'Same money. Better spot.'**
  String get receiptEdgeMoved;

  /// Receipt share card, the short deadpan line on bitcoin bought.
  ///
  /// In en, this message translates to:
  /// **'Stacked a little more.'**
  String get receiptEdgeStacked;

  /// Receipt share card, the short deadpan line on bitcoin sold.
  ///
  /// In en, this message translates to:
  /// **'Took some off the table.'**
  String get receiptEdgeTookSome;

  /// Receipt share card, the short deadpan line on a prediction placed. Never 'bet', no promise of a win.
  ///
  /// In en, this message translates to:
  /// **'Locked in. Now we wait.'**
  String get receiptEdgeLockedIn;

  /// Receipt share card, the short deadpan line on a prediction placed or a trade opened: the call is on record.
  ///
  /// In en, this message translates to:
  /// **'My call. On the record.'**
  String get receiptEdgeOnRecord;

  /// Receipt share card, the short deadpan line on a prediction sold or a trade closed in profit.
  ///
  /// In en, this message translates to:
  /// **'Took the win and left.'**
  String get receiptEdgeTookWin;

  /// Receipt share card, the short deadpan line on a prediction sold or a trade closed at a loss.
  ///
  /// In en, this message translates to:
  /// **'Cut it. Moved on.'**
  String get receiptEdgeCutIt;

  /// Receipt share card, the short deadpan line on a prediction sold or a trade closed with no result to speak of.
  ///
  /// In en, this message translates to:
  /// **'In and out.'**
  String get receiptEdgeInAndOut;

  /// Receipt share card, the short deadpan line on a prediction lost. Dry, classy, never sad.
  ///
  /// In en, this message translates to:
  /// **'Wrong today. Back tomorrow.'**
  String get receiptEdgeWrongToday;

  /// Receipt share card, the short deadpan line on a prediction lost. Dry, classy, never sad.
  ///
  /// In en, this message translates to:
  /// **'Lesson paid in full.'**
  String get receiptEdgeLesson;

  /// Receipt share card, the short deadpan line on a payout from a prediction that won.
  ///
  /// In en, this message translates to:
  /// **'Called it. Collected it.'**
  String get receiptEdgeCollected;

  /// Receipt share card, the short deadpan line on an Investing trade opened. No promise of profit.
  ///
  /// In en, this message translates to:
  /// **'In. Now it\'s up to the market.'**
  String get receiptEdgeOpened;

  /// Activity receipt tile label: the realised profit or loss of a sale or payout.
  ///
  /// In en, this message translates to:
  /// **'Result'**
  String get receiptResult;

  /// Dollars tab: the picked half of the Investing | Predictions strip on the default browse (Trending, no subcategory), after the venue ("Investing · Filter"), prompting a pick; any other pick shows its name (founder, 1 November 2026).
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get categoryFilterPrompt;

  /// Quiet note leading a home Activity row's context line when the money moves that paid for the action (a prediction placed, an Investing open) are folded into it. source is an account name: Bitcoin, Dollars, Investing or Predictions.
  ///
  /// In en, this message translates to:
  /// **'Paid from {source}'**
  String activityPaidFrom(String source);

  /// Same as activityPaidFrom when the money came from two of the person's accounts.
  ///
  /// In en, this message translates to:
  /// **'Paid from {first} and {second}'**
  String activityPaidFromBoth(String first, String second);

  /// Near the Up and Down buttons of a live 5-minute crypto card once they bet on the next window, e.g. 'Next · 7:20'. time is the next window's start, in the person's locale and time zone.
  ///
  /// In en, this message translates to:
  /// **'Next · {time}'**
  String predictNextWindow(String time);

  /// The name of one 5-minute crypto window on the slip, the receipt and the position, e.g. 'BTC up or down · 7:20–7:25'. asset is a ticker; start and end are clock times in the person's locale and time zone.
  ///
  /// In en, this message translates to:
  /// **'{asset} up or down · {start}–{end}'**
  String predictRoundWindow(String asset, String start, String end);

  /// Title of the compact live crypto round card on the Predictions list, e.g. 'BTC up or down · 5m'. asset is a ticker, minutes the round length.
  ///
  /// In en, this message translates to:
  /// **'{asset} up or down · {minutes}m'**
  String predictUpOrDownCompact(String asset, int minutes);

  /// Send (Bitcoin and Dollars): the header over the row of big avatar circles of the people paid most recently.
  ///
  /// In en, this message translates to:
  /// **'Frequent'**
  String get sendFrequent;

  /// Send: the header over the A–Z contacts list.
  ///
  /// In en, this message translates to:
  /// **'All contacts'**
  String get sendAllContacts;

  /// Share card preview sheet: its title, over the image card about to be shared (a send-money link or a pick).
  ///
  /// In en, this message translates to:
  /// **'Your card is ready'**
  String get shareCardReadyTitle;

  /// Stock share card: the line under the big price with today's change, e.g. '+3.4% today'. {change} is a signed formatted percent.
  ///
  /// In en, this message translates to:
  /// **'{change} today'**
  String shareCardToday(String change);

  /// Send-money share card: the small caps line at the top (drawn uppercase), e.g. 'FOR DANIEL'. {name} is the recipient's first name.
  ///
  /// In en, this message translates to:
  /// **'For {name}'**
  String shareCardForNamed(String name);

  /// Send-money share card: the small caps line at the top when the recipient has no name (drawn uppercase).
  ///
  /// In en, this message translates to:
  /// **'For you'**
  String get shareCardForYou;

  /// Pick share card (a prediction or an investment sent as a gift): the small caps line at the top (drawn uppercase), e.g. 'ANA, A PICK FOR YOU'. {name} is the recipient's first name.
  ///
  /// In en, this message translates to:
  /// **'{name}, a pick for you'**
  String shareCardPickForNamed(String name);

  /// Pick share card: the small caps line at the top when the recipient has no name (drawn uppercase).
  ///
  /// In en, this message translates to:
  /// **'A pick for you'**
  String get shareCardPickForYou;

  /// A sent investment's share card (a gift): the small caps line at the top when the recipient has no name (drawn uppercase): 'AN INVESTMENT FOR YOU'.
  ///
  /// In en, this message translates to:
  /// **'An investment for you'**
  String get shareCardInvestmentForYou;

  /// As shareCardInvestmentForYou with the recipient's first name: 'ANA, AN INVESTMENT FOR YOU'.
  ///
  /// In en, this message translates to:
  /// **'{name}, an investment for you'**
  String shareCardInvestmentForNamed(String name);

  /// A sent investment's share card: the position under the amount sent, in big type: 'Short Bitcoin', 'Long Tesla'. {side} is longLabel or shortLabel (drawn in the side's colour), {asset} the market's name. Order the two as the language reads a position.
  ///
  /// In en, this message translates to:
  /// **'{side} {asset}'**
  String shareCardPositionInvest(String side, String asset);

  /// A sent prediction's share card, on a race or a match: the outcome picked as one short phrase after 'Yes ·' ('Yes · Lula to win', 'Yes · Gen.G to win'). {outcome} is the candidate's or team's name. Never 'bet', no promise.
  ///
  /// In en, this message translates to:
  /// **'{outcome} to win'**
  String shareCardOutcomeToWin(String outcome);

  /// Bitcoin send share card: the muted line under the big amount (its value in the person's currency), e.g. 'in bitcoin · ₿12,000'. {amount} is the bitcoin amount.
  ///
  /// In en, this message translates to:
  /// **'in bitcoin · {amount}'**
  String shareCardInBitcoin(String amount);

  /// Send-money share card: the quiet muted line over the footer inviting the recipient to claim the money in the app.
  ///
  /// In en, this message translates to:
  /// **'Claim it on Kute'**
  String get shareCardClaimOnKute;

  /// Edgy line written on an Investing share card (deadpan, PG): any stock or index.
  ///
  /// In en, this message translates to:
  /// **'Some of us buy before the headlines.'**
  String get shareEdgeStockEarly;

  /// Edgy line on an Investing share card when it is up today. {change} is today's change, unsigned, e.g. '3.4%'.
  ///
  /// In en, this message translates to:
  /// **'Up {change}. You\'re welcome.'**
  String shareEdgeStockWelcome(String change);

  /// Edgy line on an Investing share card when it is up today. {name} is the market's name, e.g. 'Tesla'.
  ///
  /// In en, this message translates to:
  /// **'Told you {name}.'**
  String shareEdgeStockToldYou(String name);

  /// Edgy line on an Investing share card when it is down today (deadpan, PG).
  ///
  /// In en, this message translates to:
  /// **'Discount, not disaster.'**
  String get shareEdgeStockDiscount;

  /// Edgy line on an Investing share card when it is down today (deadpan, PG).
  ///
  /// In en, this message translates to:
  /// **'Buying while you panic.'**
  String get shareEdgeStockPanic;

  /// Edgy line on a prediction share card for an outcome under 50%. {chance} is its chance, e.g. '47%'.
  ///
  /// In en, this message translates to:
  /// **'{chance} says I\'m early, not wrong.'**
  String shareEdgePredictionEarly(String chance);

  /// Edgy line on a prediction share card. {chance} is the share of the crowd on the other side (100% minus the outcome's chance), e.g. '53%'.
  ///
  /// In en, this message translates to:
  /// **'The crowd is {chance} wrong.'**
  String shareEdgePredictionCrowd(String chance);

  /// Edgy line on a prediction share card (deadpan, PG).
  ///
  /// In en, this message translates to:
  /// **'Take the other side. I dare you.'**
  String get shareEdgePredictionDare;

  /// Edgy line on a politics prediction share card (deadpan, PG).
  ///
  /// In en, this message translates to:
  /// **'Polls are opinions. This is money.'**
  String get shareEdgePredictionPolitics;

  /// Edgy line on a sports prediction share card. {outcome} is the team picked, e.g. 'Gen.G'.
  ///
  /// In en, this message translates to:
  /// **'{outcome} or bust.'**
  String shareEdgePredictionSports(String outcome);

  /// Edgy line on a send-money share card (deadpan, PG).
  ///
  /// In en, this message translates to:
  /// **'Spend it wisely. Or don\'t.'**
  String get shareEdgeMoneyWisely;

  /// Edgy line on a send-money share card (deadpan, PG): the sender showing off.
  ///
  /// In en, this message translates to:
  /// **'Consider this a flex.'**
  String get shareEdgeMoneyFlex;

  /// Edgy line on a send-bitcoin share card (deadpan, PG).
  ///
  /// In en, this message translates to:
  /// **'Free bitcoin. Rare sight.'**
  String get shareEdgeMoneyBitcoin;

  /// Edgy line on a brag card in profit (cocky, PG).
  ///
  /// In en, this message translates to:
  /// **'Not luck. Pattern recognition.'**
  String get shareEdgeBragPattern;

  /// Edgy line on a brag card in profit. {amount} is the signed profit, e.g. '+$412.35'.
  ///
  /// In en, this message translates to:
  /// **'{amount} while you were scrolling.'**
  String shareEdgeBragScrolling(String amount);

  /// Edgy line on a brag card at a loss (unbothered, PG).
  ///
  /// In en, this message translates to:
  /// **'Down bad, still trading.'**
  String get shareEdgeBragStillTrading;

  /// Edgy line on a brag card at a loss. {amount} is the loss without its sign, e.g. '$23.00'.
  ///
  /// In en, this message translates to:
  /// **'Character building, {amount} at a time.'**
  String shareEdgeBragCharacter(String amount);

  /// Edgy line on a share or brag card with a flat result (deadpan, PG).
  ///
  /// In en, this message translates to:
  /// **'Patience is a position.'**
  String get shareEdgePatience;

  /// Prediction share card: the muted line under the big chance ('47%'). {outcome} is the outcome ('Gen.G', 'Yes').
  ///
  /// In en, this message translates to:
  /// **'Chance of {outcome}'**
  String shareCardChanceOf(String outcome);

  /// Prediction pick share card: the plain line saying what was put on the pick, e.g. '$10 on Gen.G'. {amount} is a formatted amount, {outcome} the outcome.
  ///
  /// In en, this message translates to:
  /// **'{amount} on {outcome}'**
  String shareCardAmountOn(String amount, String outcome);

  /// Position brag card: the small caps line at the top (drawn uppercase).
  ///
  /// In en, this message translates to:
  /// **'My position'**
  String get bragMyPosition;

  /// Prediction share card: the Yes outcome of a yes/no market.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get shareCardOutcomeYes;

  /// Prediction share card: the No outcome of a yes/no market.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get shareCardOutcomeNo;

  /// Stock card headline: a clear neutral fact. {name} e.g. 'Tesla', {price} e.g. '$242.10', {change} an unsigned percent e.g. '3.4%'.
  ///
  /// In en, this message translates to:
  /// **'{name} is {price}, up {change} today'**
  String shareCardHeadlineUp(String name, String price, String change);

  /// Stock card headline when the price fell today. {change} is an unsigned percent.
  ///
  /// In en, this message translates to:
  /// **'{name} is {price}, down {change} today'**
  String shareCardHeadlineDown(String name, String price, String change);

  /// Stock card headline when today's change is unknown or flat.
  ///
  /// In en, this message translates to:
  /// **'{name} is {price}'**
  String shareCardHeadlineIs(String name, String price);

  /// Pre-IPO company card headline (e.g. OpenAI before it lists): the price its contract trades at.
  ///
  /// In en, this message translates to:
  /// **'{name} trades at an implied {price}'**
  String shareCardHeadlinePreIpo(String name, String price);

  /// Oil card headline, e.g. 'Crude oil at $102.50 a barrel'.
  ///
  /// In en, this message translates to:
  /// **'{name} at {price} a barrel'**
  String shareCardHeadlineBarrel(String name, String price);

  /// Gold / silver card headline, e.g. 'Gold at $2,410 an ounce'.
  ///
  /// In en, this message translates to:
  /// **'{name} at {price} an ounce'**
  String shareCardHeadlineOunce(String name, String price);

  /// Other commodity card headline, e.g. 'Natural gas at $3.10'.
  ///
  /// In en, this message translates to:
  /// **'{name} at {price}'**
  String shareCardHeadlineAt(String name, String price);

  /// Politics prediction card headline: the market's odds, neutral. {outcome} a candidate or party, {chance} a formatted percent e.g. '41%'.
  ///
  /// In en, this message translates to:
  /// **'Markets give {outcome} a {chance} chance'**
  String shareCardHeadlinePoliticsNamed(String outcome, String chance);

  /// Politics yes/no prediction card headline ('it' is the question printed just above).
  ///
  /// In en, this message translates to:
  /// **'Markets give it a {chance} chance'**
  String shareCardHeadlinePoliticsBinary(String chance);

  /// Sports prediction card headline: the leading team and its chance against the next team. {outcome}/{opponent} team names, {chance} e.g. '47%'.
  ///
  /// In en, this message translates to:
  /// **'{outcome} are {chance} favourites vs {opponent}'**
  String shareCardHeadlineSportsVs(
      String outcome, String chance, String opponent);

  /// Sports prediction card headline: the leading team, no opponent known.
  ///
  /// In en, this message translates to:
  /// **'{outcome} are {chance} favourites'**
  String shareCardHeadlineSportsFav(String outcome, String chance);

  /// Sports prediction card headline: a team that is not the favourite.
  ///
  /// In en, this message translates to:
  /// **'{outcome}: {chance} to win'**
  String shareCardHeadlineSportsToWin(String outcome, String chance);

  /// Crypto yes/no prediction card headline ('it' is the question printed just above).
  ///
  /// In en, this message translates to:
  /// **'{chance} odds it happens'**
  String shareCardHeadlineCryptoBinary(String chance);

  /// Crypto multi-outcome prediction card headline, e.g. '18% odds on $150k'.
  ///
  /// In en, this message translates to:
  /// **'{chance} odds on {outcome}'**
  String shareCardHeadlineCryptoNamed(String chance, String outcome);

  /// Economics yes/no prediction card headline ('it' is the question printed just above).
  ///
  /// In en, this message translates to:
  /// **'{chance} chance it happens'**
  String shareCardHeadlineEconomyBinary(String chance);

  /// Economics multi-outcome prediction card headline, e.g. '71% chance of 25 bps cut'.
  ///
  /// In en, this message translates to:
  /// **'{chance} chance of {outcome}'**
  String shareCardHeadlineEconomyNamed(String chance, String outcome);

  /// Culture / other yes/no prediction card headline: the share of the market on Yes.
  ///
  /// In en, this message translates to:
  /// **'{chance} say yes'**
  String shareCardHeadlineSayYes(String chance);

  /// Culture / other yes/no prediction card headline: the share of the market on No.
  ///
  /// In en, this message translates to:
  /// **'{chance} say no'**
  String shareCardHeadlineSayNo(String chance);

  /// Prediction card headline when no category template fits.
  ///
  /// In en, this message translates to:
  /// **'{outcome}: {chance} chance'**
  String shareCardHeadlineFallback(String outcome, String chance);

  /// Claim screen hero card (the recipient's side of a gift link): over the big amount. {name} is the recipient's first name the sender typed.
  ///
  /// In en, this message translates to:
  /// **'{name}, a friend sent you'**
  String claimCardFromFriendNamed(String name);

  /// Claim screen hero card without a name: over the big amount.
  ///
  /// In en, this message translates to:
  /// **'A friend sent you'**
  String get claimCardFromFriend;

  /// Claim screen hero card for a link that carries a prediction or investment pick.
  ///
  /// In en, this message translates to:
  /// **'{name}, a friend sent you a pick'**
  String claimCardPickNamed(String name);

  /// Claim screen hero card for a pick, without a name.
  ///
  /// In en, this message translates to:
  /// **'A friend sent you a pick'**
  String get claimCardPick;

  /// Claim screen hero card: the short line under the amount, before the Claim button.
  ///
  /// In en, this message translates to:
  /// **'It\'s yours. Tap claim.'**
  String get claimCardTapClaim;

  /// Won prediction brag card: the small caps line at the top (drawn uppercase). Cocky, PG: the person called the result.
  ///
  /// In en, this message translates to:
  /// **'Called it'**
  String get bragWonCaps;

  /// Won prediction brag card: the caption under the profit. {entry} is the average price paid per share, e.g. '41¢'. Followed on the card by ' · +143.9%'.
  ///
  /// In en, this message translates to:
  /// **'Won from {entry}'**
  String bragWonFrom(String entry);

  /// Won prediction brag card: the plain line at the bottom. {paid} is what the prediction cost, {payout} what it paid out, e.g. 'Paid $12.30 · Paid out $30.00'.
  ///
  /// In en, this message translates to:
  /// **'Paid {paid} · Paid out {payout}'**
  String bragWonPaidPayout(String paid, String payout);

  /// Title of the brag preview sheet for a won (resolved) prediction.
  ///
  /// In en, this message translates to:
  /// **'Show off this win'**
  String get bragWonAction;

  /// Edgy line on a won prediction brag card (cocky, deadpan, PG).
  ///
  /// In en, this message translates to:
  /// **'Resolved. Receipts attached.'**
  String get bragEdgeWonReceipts;

  /// Edgy line on a won prediction brag card. {entry} is the average price paid per share, e.g. '41¢'.
  ///
  /// In en, this message translates to:
  /// **'In at {entry}. Aged well.'**
  String bragEdgeWonAgedWell(String entry);

  /// Edgy line on a won prediction brag card. {amount} is the signed profit, e.g. '+$17.70'.
  ///
  /// In en, this message translates to:
  /// **'{amount} for being right.'**
  String bragEdgeWonRight(String amount);

  /// Send a prediction to a friend: the switch that turns the card into a dare (the friend is invited to take the other side).
  ///
  /// In en, this message translates to:
  /// **'Challenge them'**
  String get challengeToggle;

  /// Send a prediction to a friend: the quiet line under the Challenge switch.
  ///
  /// In en, this message translates to:
  /// **'Dare them to take the other side'**
  String get challengeToggleSub;

  /// Challenge share card: the small caps line at the top without a name (drawn uppercase).
  ///
  /// In en, this message translates to:
  /// **'I dare you'**
  String get challengeCaps;

  /// Challenge share card: the small caps line at the top (drawn uppercase). {name} is the friend's first name.
  ///
  /// In en, this message translates to:
  /// **'{name}, I dare you'**
  String challengeCapsNamed(String name);

  /// Claim screen hero card for a challenge, without a name (drawn uppercase).
  ///
  /// In en, this message translates to:
  /// **'A friend dares you'**
  String get challengeCapsRecipient;

  /// Claim screen hero card for a challenge (drawn uppercase). {name} is the recipient's first name.
  ///
  /// In en, this message translates to:
  /// **'{name}, a friend dares you'**
  String challengeCapsRecipientNamed(String name);

  /// Challenge share card: the tag over the sender's own side (drawn uppercase).
  ///
  /// In en, this message translates to:
  /// **'My side'**
  String get challengeMySide;

  /// Challenge card as the recipient sees it: the tag over the sender's side (drawn uppercase).
  ///
  /// In en, this message translates to:
  /// **'Friend\'s side'**
  String get challengeFriendSide;

  /// Challenge share card: the tag over the other side, the one the friend is dared to take (drawn uppercase).
  ///
  /// In en, this message translates to:
  /// **'Your side?'**
  String get challengeYourSide;

  /// Challenge share card: the plain line saying what the sender put on the link for the friend to play with, e.g. '$10 to play, on me'.
  ///
  /// In en, this message translates to:
  /// **'{amount} to play, on me'**
  String challengeStake(String amount);

  /// Edgy line on a challenge card (a dare, deadpan, PG; never 'bet'). {side} is the sender's outcome, e.g. 'Yes', 'Gen.G'.
  ///
  /// In en, this message translates to:
  /// **'I\'m on {side}. Think I\'m wrong? Take the other side.'**
  String challengeEdgeWrong(String side);

  /// Edgy line on a challenge card (a playful dare, PG). {side} is the sender's outcome.
  ///
  /// In en, this message translates to:
  /// **'I say {side}. Wanna fight me?'**
  String challengeEdgeFight(String side);

  /// Edgy line on a challenge card (a dare, PG). {side} is the sender's outcome.
  ///
  /// In en, this message translates to:
  /// **'{side}. Prove me wrong.'**
  String challengeEdgeProve(String side);

  /// Edgy line on a challenge card (a dare, PG). {side} is the sender's outcome.
  ///
  /// In en, this message translates to:
  /// **'I picked {side}. Your move.'**
  String challengeEdgeMove(String side);

  /// Edgy line written on a send-money share card (a link sending bitcoin or dollars to a friend, and the friend's claim screen). The sender's voice, deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'No strings attached. I checked.'**
  String get shareEdgeMoneyNoStrings;

  /// Edgy line written on a send-money share card (a link sending bitcoin or dollars to a friend, and the friend's claim screen). The sender's voice, deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Money, but make it a text.'**
  String get shareEdgeMoneyMakeItText;

  /// Edgy line written on a send-money share card (a link sending bitcoin or dollars to a friend, and the friend's claim screen). The sender's voice, deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Faster than a bank. Low bar.'**
  String get shareEdgeMoneyLowBar;

  /// Edgy line written on a send-money share card (a link sending bitcoin or dollars to a friend, and the friend's claim screen). The sender's voice, deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'No forms. No small talk.'**
  String get shareEdgeMoneyNoForms;

  /// Edgy line written on a send-money share card (a link sending bitcoin or dollars to a friend, and the friend's claim screen). The sender's voice, deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Surprise. Act natural.'**
  String get shareEdgeMoneyActNatural;

  /// Edgy line written on a send-money share card (a link sending bitcoin or dollars to a friend, and the friend's claim screen). The sender's voice, deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'You\'re welcome, in advance.'**
  String get shareEdgeMoneyInAdvance;

  /// Edgy line written on a send-money share card (a link sending bitcoin or dollars to a friend, and the friend's claim screen). The sender's voice, deadpan, PG. {amount} is the amount on the card, formatted, e.g. '$10'.
  ///
  /// In en, this message translates to:
  /// **'{amount}, no questions asked.'**
  String shareEdgeMoneyNoQuestions(String amount);

  /// Edgy line written on a send-money share card (a link sending bitcoin or dollars to a friend, and the friend's claim screen). The sender's voice, deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'A gift. Not a loan. Probably.'**
  String get shareEdgeMoneyNotALoan;

  /// Edgy line written on a send-money share card (a link sending bitcoin or dollars to a friend, and the friend's claim screen). The sender's voice, deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Don\'t spend it all at once.'**
  String get shareEdgeMoneyAllAtOnce;

  /// Edgy line written on a send-money share card (a link sending bitcoin or dollars to a friend, and the friend's claim screen). The sender's voice, deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Don\'t get used to this.'**
  String get shareEdgeMoneyGetUsed;

  /// Edgy line written on a send-money share card (a link sending bitcoin or dollars to a friend, and the friend's claim screen). The sender's voice, deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Sent with love. And a little ego.'**
  String get shareEdgeMoneyLittleEgo;

  /// Edgy line written on a send-money share card (a link sending bitcoin or dollars to a friend, and the friend's claim screen). The sender's voice, deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'No bank was consulted.'**
  String get shareEdgeMoneyNoBank;

  /// Edgy line written on a send-BITCOIN share card (a link sending bitcoin to a friend). Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Bitcoin. Handle with patience.'**
  String get shareEdgeMoneyHandlePatience;

  /// Edgy line written on a send-BITCOIN share card (a link sending bitcoin to a friend). Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Stack responsibly.'**
  String get shareEdgeMoneyStackResponsibly;

  /// Edgy line written on a send-BITCOIN share card (a link sending bitcoin to a friend). Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Bitcoin. No lecture included.'**
  String get shareEdgeMoneyNoLecture;

  /// Edgy line written on a send-BITCOIN share card (a link sending bitcoin to a friend). Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Small sats. Big responsibility.'**
  String get shareEdgeMoneyTinySats;

  /// Edgy line written on a send-DOLLARS share card (a link sending digital dollars to a friend). Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Digital dollars. Same dollars.'**
  String get shareEdgeMoneySameDollars;

  /// Edgy line written on a send-DOLLARS share card (a link sending digital dollars to a friend). Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Cash, minus the envelope.'**
  String get shareEdgeMoneyNoEnvelope;

  /// Edgy line written on a send-DOLLARS share card (a link sending digital dollars to a friend). Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Dollars. No airport exchange rate.'**
  String get shareEdgeMoneyNoExchange;

  /// Edgy line on a prediction share card where the sender PICKED a side and sends it to a friend. The sender's voice, deadpan, PG; never 'bet', no promise of a win.
  ///
  /// In en, this message translates to:
  /// **'My call. Screenshot this.'**
  String get shareEdgePickScreenshot;

  /// Edgy line on a prediction share card where the sender PICKED a side and sends it to a friend. The sender's voice, deadpan, PG; never 'bet', no promise of a win.
  ///
  /// In en, this message translates to:
  /// **'Filed under: things I said first.'**
  String get shareEdgePickSaidFirst;

  /// Edgy line on a prediction share card where the sender PICKED a side and sends it to a friend. The sender's voice, deadpan, PG; never 'bet', no promise of a win. {side} is the side picked: 'Yes', 'No' (already translated) or a name, e.g. 'Gen.G'.
  ///
  /// In en, this message translates to:
  /// **'{side}. Final answer.'**
  String shareEdgePickFinalAnswer(String side);

  /// Edgy line on a prediction share card where the sender PICKED a side and sends it to a friend. The sender's voice, deadpan, PG; never 'bet', no promise of a win.
  ///
  /// In en, this message translates to:
  /// **'Not advice. Just a strong opinion.'**
  String get shareEdgePickStrongOpinion;

  /// Edgy line on a prediction share card where the sender PICKED a side and sends it to a friend. The sender's voice, deadpan, PG; never 'bet', no promise of a win.
  ///
  /// In en, this message translates to:
  /// **'I did the reading. Mostly.'**
  String get shareEdgePickDidReading;

  /// Edgy line on a prediction share card where the sender PICKED a side and sends it to a friend. The sender's voice, deadpan, PG; never 'bet', no promise of a win.
  ///
  /// In en, this message translates to:
  /// **'Saving this for the told-you-so.'**
  String get shareEdgePickToldYouSo;

  /// Edgy line on a prediction share card where the sender PICKED a side and sends it to a friend. The sender's voice, deadpan, PG; never 'bet', no promise of a win.
  ///
  /// In en, this message translates to:
  /// **'Conviction looks good on me.'**
  String get shareEdgePickConviction;

  /// Edgy line on a prediction share card where the sender PICKED a side and sends it to a friend. The sender's voice, deadpan, PG; never 'bet', no promise of a win.
  ///
  /// In en, this message translates to:
  /// **'Opinions are free. This one isn\'t.'**
  String get shareEdgePickNotFree;

  /// Edgy line on a prediction share card where the sender PICKED a side and sends it to a friend. The sender's voice, deadpan, PG; never 'bet', no promise of a win. {amount} is the amount on the card, formatted, e.g. '$10'. {side} is the side picked: 'Yes', 'No' (already translated) or a name, e.g. 'Gen.G'.
  ///
  /// In en, this message translates to:
  /// **'{amount} says {side}.'**
  String shareEdgePickAmountSays(String amount, String side);

  /// Edgy line on a prediction share card where the sender PICKED a side and sends it to a friend. The sender's voice, deadpan, PG; never 'bet', no promise of a win.
  ///
  /// In en, this message translates to:
  /// **'Low drama. High conviction.'**
  String get shareEdgePickLowDrama;

  /// Edgy line on a prediction share card where the sender PICKED a side and sends it to a friend. The sender's voice, deadpan, PG; never 'bet', no promise of a win.
  ///
  /// In en, this message translates to:
  /// **'I\'ll be insufferable if this hits.'**
  String get shareEdgePickInsufferable;

  /// Edgy line on a prediction pick share card when the pick is the FAVOURITE (50% or more). Sender's voice, deadpan, PG; never 'bet'.
  ///
  /// In en, this message translates to:
  /// **'Backing the favourite. Revolutionary.'**
  String get shareEdgePickRevolutionary;

  /// Edgy line on a prediction pick share card when the pick is the FAVOURITE (50% or more). Sender's voice, deadpan, PG; never 'bet'. {chance} is the chance shown on the card, e.g. '47%'.
  ///
  /// In en, this message translates to:
  /// **'{chance} agree. Smart crowd.'**
  String shareEdgePickSmartCrowd(String chance);

  /// Edgy line on a prediction pick share card when the pick is the FAVOURITE (50% or more). Sender's voice, deadpan, PG; never 'bet'.
  ///
  /// In en, this message translates to:
  /// **'Safe pick. Still a pick.'**
  String get shareEdgePickSafePick;

  /// Edgy line on a prediction pick share card when the pick is the FAVOURITE (50% or more). Sender's voice, deadpan, PG; never 'bet'.
  ///
  /// In en, this message translates to:
  /// **'Went with the odds. Shocking.'**
  String get shareEdgePickWithOdds;

  /// Edgy line on a prediction pick share card when the pick is the UNDERDOG (under 50%). Sender's voice, deadpan, PG; never 'bet'.
  ///
  /// In en, this message translates to:
  /// **'Underdog. On purpose.'**
  String get shareEdgePickOnPurpose;

  /// Edgy line on a prediction pick share card when the pick is the UNDERDOG (under 50%). Sender's voice, deadpan, PG; never 'bet'. {chance} is the chance shown on the card, e.g. '47%'.
  ///
  /// In en, this message translates to:
  /// **'Only {chance} see it. Fine by me.'**
  String shareEdgePickOnlySee(String chance);

  /// Edgy line on a prediction pick share card when the pick is the UNDERDOG (under 50%). Sender's voice, deadpan, PG; never 'bet'.
  ///
  /// In en, this message translates to:
  /// **'Long shot. Short explanation.'**
  String get shareEdgePickLongShot;

  /// Edgy line on a prediction pick share card when the pick is the UNDERDOG (under 50%). Sender's voice, deadpan, PG; never 'bet'.
  ///
  /// In en, this message translates to:
  /// **'Contrarian, not confused.'**
  String get shareEdgePickContrarian;

  /// Edgy line on a prediction share card for a market about politics, shown both on a pick and on a whole market shared. NEUTRAL: takes no side. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Debates are noise. Odds aren\'t.'**
  String get shareEdgeTopicDebates;

  /// Edgy line on a prediction share card for a market about sports/esports, shown both on a pick and on a whole market shared. NEUTRAL: takes no side. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Everyone\'s a coach today.'**
  String get shareEdgeTopicCoach;

  /// Edgy line on a prediction share card for a market about crypto, shown both on a pick and on a whole market shared. NEUTRAL: takes no side. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Volatility included. No extra charge.'**
  String get shareEdgeTopicVolatility;

  /// Edgy line on a prediction share card for a market about economics (central banks, rates, inflation), shown both on a pick and on a whole market shared. NEUTRAL: takes no side. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Read the minutes. All of them.'**
  String get shareEdgeTopicMinutes;

  /// Edgy line on a prediction share card for a WHOLE MARKET shared (no pick). Must be NEUTRAL: never implies the sharer is on a side or that anyone is wrong; about the question itself. Deadpan, PG; never 'bet'.
  ///
  /// In en, this message translates to:
  /// **'Pick a side. Or just watch.'**
  String get shareEdgeMarketPickOrWatch;

  /// Edgy line on a prediction share card for a WHOLE MARKET shared (no pick). Must be NEUTRAL: never implies the sharer is on a side or that anyone is wrong; about the question itself. Deadpan, PG; never 'bet'.
  ///
  /// In en, this message translates to:
  /// **'Opinions are free. This one has odds.'**
  String get shareEdgeMarketHasOdds;

  /// Edgy line on a prediction share card for a WHOLE MARKET shared (no pick). Must be NEUTRAL: never implies the sharer is on a side or that anyone is wrong; about the question itself. Deadpan, PG; never 'bet'.
  ///
  /// In en, this message translates to:
  /// **'Everyone\'s an expert until it resolves.'**
  String get shareEdgeMarketUntilResolves;

  /// Edgy line on a prediction share card for a WHOLE MARKET shared (no pick). Must be NEUTRAL: never implies the sharer is on a side or that anyone is wrong; about the question itself. Deadpan, PG; never 'bet'.
  ///
  /// In en, this message translates to:
  /// **'Group chat, meet the odds.'**
  String get shareEdgeMarketGroupChat;

  /// Edgy line on a prediction share card for a WHOLE MARKET shared (no pick). Must be NEUTRAL: never implies the sharer is on a side or that anyone is wrong; about the question itself. Deadpan, PG; never 'bet'.
  ///
  /// In en, this message translates to:
  /// **'Hot takes welcome. Odds attached.'**
  String get shareEdgeMarketHotTakes;

  /// Edgy line on a prediction share card for a WHOLE MARKET shared (no pick). Must be NEUTRAL: never implies the sharer is on a side or that anyone is wrong; about the question itself. Deadpan, PG; never 'bet'.
  ///
  /// In en, this message translates to:
  /// **'Not advice. Just the market.'**
  String get shareEdgeMarketJustMarket;

  /// Edgy line on a prediction share card for a WHOLE MARKET shared (no pick). Must be NEUTRAL: never implies the sharer is on a side or that anyone is wrong; about the question itself. Deadpan, PG; never 'bet'.
  ///
  /// In en, this message translates to:
  /// **'The odds move. The question doesn\'t.'**
  String get shareEdgeMarketOddsMove;

  /// Edgy line on a prediction share card for a WHOLE MARKET shared (no pick). Must be NEUTRAL: never implies the sharer is on a side or that anyone is wrong; about the question itself. Deadpan, PG; never 'bet'.
  ///
  /// In en, this message translates to:
  /// **'Your call. No pressure.'**
  String get shareEdgeMarketYourCall;

  /// Edgy line on a prediction share card for a WHOLE MARKET shared (no pick). Must be NEUTRAL: never implies the sharer is on a side or that anyone is wrong; about the question itself. Deadpan, PG; never 'bet'.
  ///
  /// In en, this message translates to:
  /// **'Discuss. Calmly.'**
  String get shareEdgeMarketDiscuss;

  /// Edgy line on a prediction share card for a WHOLE MARKET shared (no pick). Must be NEUTRAL: never implies the sharer is on a side or that anyone is wrong; about the question itself. Deadpan, PG; never 'bet'.
  ///
  /// In en, this message translates to:
  /// **'Where do you land?'**
  String get shareEdgeMarketWhereLand;

  /// Edgy line on a WHOLE yes/no prediction market shared (no pick). NEUTRAL, takes no side. Deadpan, PG. {chance} is the chance shown on the card, e.g. '47%'. {side} is the side picked: 'Yes', 'No' (already translated) or a name, e.g. 'Gen.G'.
  ///
  /// In en, this message translates to:
  /// **'{chance} say {side}. Discuss.'**
  String shareEdgeMarketSayDiscuss(String chance, String side);

  /// Edgy line on a WHOLE yes/no prediction market shared (no pick). NEUTRAL, takes no side. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Yes or no. Harder than it sounds.'**
  String get shareEdgeMarketHarder;

  /// Edgy line on a WHOLE yes/no prediction market shared (no pick). NEUTRAL, takes no side. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'One question. Two answers.'**
  String get shareEdgeMarketTwoAnswers;

  /// Edgy line on a WHOLE yes/no prediction market shared (no pick). NEUTRAL, takes no side. Deadpan, PG. {chance} is the chance shown on the card, e.g. '47%'.
  ///
  /// In en, this message translates to:
  /// **'{chance} isn\'t a guarantee.'**
  String shareEdgeMarketNotGuarantee(String chance);

  /// Edgy line on a WHOLE yes/no prediction market shared (no pick). NEUTRAL, takes no side. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Simple question. Complicated feelings.'**
  String get shareEdgeMarketFeelings;

  /// Edgy line on a WHOLE yes/no prediction market shared (no pick). NEUTRAL, takes no side. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Likely isn\'t certain.'**
  String get shareEdgeMarketLikely;

  /// Edgy line on a WHOLE prediction market of named outcomes (an election, a race) shared with its chart (no pick). NEUTRAL: about the race, never that the leader is wrong. Deadpan, PG. {leader} is the leading outcome's short name as the chart labels it, e.g. 'Vance'.
  ///
  /// In en, this message translates to:
  /// **'{leader} leads. Nothing\'s settled.'**
  String shareEdgeMarketLeads(String leader);

  /// Edgy line on a WHOLE prediction market of named outcomes (an election, a race) shared with its chart (no pick). NEUTRAL: about the race, never that the leader is wrong. Deadpan, PG. {chance} is the chance shown on the card, e.g. '47%'.
  ///
  /// In en, this message translates to:
  /// **'{chance} isn\'t a coronation.'**
  String shareEdgeMarketCoronation(String chance);

  /// Edgy line on a WHOLE prediction market of named outcomes (an election, a race) shared with its chart (no pick). NEUTRAL: about the race, never that the leader is wrong. Deadpan, PG. {leader} is the leading outcome's short name as the chart labels it, e.g. 'Vance'.
  ///
  /// In en, this message translates to:
  /// **'The chart says {leader}. History says wait.'**
  String shareEdgeMarketHistoryWait(String leader);

  /// Edgy line on a WHOLE prediction market of named outcomes (an election, a race) shared with its chart (no pick). NEUTRAL: about the race, never that the leader is wrong. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Front-runner today. Ask again tomorrow.'**
  String get shareEdgeMarketAskTomorrow;

  /// Edgy line on a WHOLE prediction market of named outcomes (an election, a race) shared with its chart (no pick). NEUTRAL: about the race, never that the leader is wrong. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Crowded field. One answer.'**
  String get shareEdgeMarketCrowdedField;

  /// Edgy line on a WHOLE prediction market of named outcomes (an election, a race) shared with its chart (no pick). NEUTRAL: about the race, never that the leader is wrong. Deadpan, PG. {leader} is the leading outcome's short name as the chart labels it, e.g. 'Vance'. {chance} is the chance shown on the card, e.g. '47%'.
  ///
  /// In en, this message translates to:
  /// **'{leader} at {chance}. Stay tuned.'**
  String shareEdgeMarketStayTuned(String leader, String chance);

  /// Edgy line on a WHOLE prediction market of named outcomes (an election, a race) shared with its chart (no pick). NEUTRAL: about the race, never that the leader is wrong. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Leading isn\'t winning.'**
  String get shareEdgeMarketLeadingNotWinning;

  /// Edgy line on a WHOLE prediction market of named outcomes (an election, a race) shared with its chart (no pick). NEUTRAL: about the race, never that the leader is wrong. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Favourite, not a sure thing.'**
  String get shareEdgeMarketNotSureThing;

  /// Edgy line on a WHOLE sports/esports match market shared (no pick). NEUTRAL, takes no side. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Upsets happen. So do favourites.'**
  String get shareEdgeMarketUpsets;

  /// Edgy line on a WHOLE sports/esports match market shared (no pick). NEUTRAL, takes no side. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'The game decides. Not the comments.'**
  String get shareEdgeMarketGameDecides;

  /// Edgy line on a WHOLE sports/esports match market shared (no pick). NEUTRAL, takes no side. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Odds don\'t play the match.'**
  String get shareEdgeMarketOddsDontPlay;

  /// Edgy line on a WHOLE sports/esports match market shared (no pick). NEUTRAL, takes no side. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Talk now. Scoreboard later.'**
  String get shareEdgeMarketScoreboard;

  /// Edgy line on a CHALLENGE card: the sender picked a side and dares the friend to take the other one. Playful dare, deadpan, PG; never 'bet', no wager talk. {side} is the side picked: 'Yes', 'No' (already translated) or a name, e.g. 'Gen.G'.
  ///
  /// In en, this message translates to:
  /// **'{side}. Come at me.'**
  String challengeEdgeComeAtMe(String side);

  /// Edgy line on a CHALLENGE card: the sender picked a side and dares the friend to take the other one. Playful dare, deadpan, PG; never 'bet', no wager talk. {side} is the side picked: 'Yes', 'No' (already translated) or a name, e.g. 'Gen.G'.
  ///
  /// In en, this message translates to:
  /// **'I\'m on {side}. You\'re on notice.'**
  String challengeEdgeOnNotice(String side);

  /// Edgy line on a CHALLENGE card: the sender picked a side and dares the friend to take the other one. Playful dare, deadpan, PG; never 'bet', no wager talk. {side} is the side picked: 'Yes', 'No' (already translated) or a name, e.g. 'Gen.G'.
  ///
  /// In en, this message translates to:
  /// **'{side}. Talk is cheap. Pick a side.'**
  String challengeEdgeTalkCheap(String side);

  /// Edgy line on a CHALLENGE card: the sender picked a side and dares the friend to take the other one. Playful dare, deadpan, PG; never 'bet', no wager talk. {side} is the side picked: 'Yes', 'No' (already translated) or a name, e.g. 'Gen.G'.
  ///
  /// In en, this message translates to:
  /// **'{side}. Scared? Understandable.'**
  String challengeEdgeScared(String side);

  /// Edgy line on a CHALLENGE card: the sender picked a side and dares the friend to take the other one. Playful dare, deadpan, PG; never 'bet', no wager talk. {side} is the side picked: 'Yes', 'No' (already translated) or a name, e.g. 'Gen.G'.
  ///
  /// In en, this message translates to:
  /// **'{side}. Unless you know better.'**
  String challengeEdgeKnowBetter(String side);

  /// Edgy line on a CHALLENGE card: the sender picked a side and dares the friend to take the other one. Playful dare, deadpan, PG; never 'bet', no wager talk. {side} is the side picked: 'Yes', 'No' (already translated) or a name, e.g. 'Gen.G'.
  ///
  /// In en, this message translates to:
  /// **'I\'m on {side}. Your turn to be wrong.'**
  String challengeEdgeTurnWrong(String side);

  /// Edgy line on a CHALLENGE card: the sender picked a side and dares the friend to take the other one. Playful dare, deadpan, PG; never 'bet', no wager talk. {side} is the side picked: 'Yes', 'No' (already translated) or a name, e.g. 'Gen.G'.
  ///
  /// In en, this message translates to:
  /// **'{side}, and I\'m not sorry.'**
  String challengeEdgeNotSorry(String side);

  /// Edgy line on a CHALLENGE card: the sender picked a side and dares the friend to take the other one. Playful dare, deadpan, PG; never 'bet', no wager talk. {side} is the side picked: 'Yes', 'No' (already translated) or a name, e.g. 'Gen.G'.
  ///
  /// In en, this message translates to:
  /// **'I took {side}. The other side\'s all yours.'**
  String challengeEdgeAllYours(String side);

  /// Edgy line on a CHALLENGE card: the sender picked a side and dares the friend to take the other one. Playful dare, deadpan, PG; never 'bet', no wager talk. {side} is the side picked: 'Yes', 'No' (already translated) or a name, e.g. 'Gen.G'.
  ///
  /// In en, this message translates to:
  /// **'{side}. Convince me otherwise.'**
  String challengeEdgeConvince(String side);

  /// Edgy line on a CHALLENGE card: the sender picked a side and dares the friend to take the other one. Playful dare, deadpan, PG; never 'bet', no wager talk. {side} is the side picked: 'Yes', 'No' (already translated) or a name, e.g. 'Gen.G'.
  ///
  /// In en, this message translates to:
  /// **'{side}. See you at resolution.'**
  String challengeEdgeSeeYou(String side);

  /// Edgy line on a CHALLENGE card: the sender picked a side and dares the friend to take the other one. Playful dare, deadpan, PG; never 'bet', no wager talk. {side} is the side picked: 'Yes', 'No' (already translated) or a name, e.g. 'Gen.G'.
  ///
  /// In en, this message translates to:
  /// **'I\'m on {side}. Bring receipts.'**
  String challengeEdgeReceipts(String side);

  /// Edgy line on an Investing share card (a stock, index, commodity or coin), any day. Deadpan, PG; not advice, no promise of profit.
  ///
  /// In en, this message translates to:
  /// **'Not advice. Just a chart.'**
  String get shareEdgeStockJustChart;

  /// Edgy line on an Investing share card (a stock, index, commodity or coin), any day. Deadpan, PG; not advice, no promise of profit.
  ///
  /// In en, this message translates to:
  /// **'Charts don\'t care about feelings.'**
  String get shareEdgeStockFeelings;

  /// Edgy line on an Investing share card (a stock, index, commodity or coin), any day. Deadpan, PG; not advice, no promise of profit. {name} is the market's name, e.g. 'Tesla'.
  ///
  /// In en, this message translates to:
  /// **'{name}. You might\'ve heard of it.'**
  String shareEdgeStockHeardOfIt(String name);

  /// Edgy line on an Investing share card when the market is UP today (shared, or sent as a long pick). Deadpan, PG; no promise of profit.
  ///
  /// In en, this message translates to:
  /// **'Green day. Act normal.'**
  String get shareEdgeStockActNormal;

  /// Edgy line on an Investing share card when the market is UP today (shared, or sent as a long pick). Deadpan, PG; no promise of profit. {change} is today's change, unsigned, e.g. '3.4%'.
  ///
  /// In en, this message translates to:
  /// **'Calm down. It\'s only {change}.'**
  String shareEdgeStockJustChange(String change);

  /// Edgy line on an Investing share card when the market is UP today (shared, or sent as a long pick). Deadpan, PG; no promise of profit.
  ///
  /// In en, this message translates to:
  /// **'Not saying I knew. But I knew.'**
  String get shareEdgeStockIKnew;

  /// Edgy line on an Investing share card when the market is UP today (shared, or sent as a long pick). Deadpan, PG; no promise of profit.
  ///
  /// In en, this message translates to:
  /// **'Up today. Tomorrow\'s not my problem.'**
  String get shareEdgeStockTomorrow;

  /// Edgy line on an Investing share card when the market is UP today (shared, or sent as a long pick). Deadpan, PG; no promise of profit. {name} is the market's name, e.g. 'Tesla'.
  ///
  /// In en, this message translates to:
  /// **'Green looks good on {name}.'**
  String shareEdgeStockGreenLooks(String name);

  /// Edgy line on an Investing share card when the market is UP today (shared, or sent as a long pick). Deadpan, PG; no promise of profit.
  ///
  /// In en, this message translates to:
  /// **'Chart up. Ego steady.'**
  String get shareEdgeStockEgoSteady;

  /// Edgy line on an Investing share card when the market is UP today (shared, or sent as a long pick). Deadpan, PG; no promise of profit.
  ///
  /// In en, this message translates to:
  /// **'Don\'t clap. Just look.'**
  String get shareEdgeStockDontClap;

  /// Edgy line on an Investing share card when the market is up 10% or more today. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Double digits. I\'ll allow it.'**
  String get shareEdgeStockDoubleDigits;

  /// Edgy line on an Investing share card when the market is up 10% or more today. Deadpan, PG. {change} is today's change, unsigned, e.g. '3.4%'.
  ///
  /// In en, this message translates to:
  /// **'Up {change}. Someone check on the shorts.'**
  String shareEdgeStockCheckShorts(String change);

  /// Edgy line on an Investing share card when the market is DOWN today (shared, or sent as a long pick). Unbothered, deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Red day. Calm as ever.'**
  String get shareEdgeStockCalmAsEver;

  /// Edgy line on an Investing share card when the market is DOWN today (shared, or sent as a long pick). Unbothered, deadpan, PG. {change} is today's change, unsigned, e.g. '3.4%'.
  ///
  /// In en, this message translates to:
  /// **'Down {change}. Zoom out.'**
  String shareEdgeStockZoomOut(String change);

  /// Edgy line on an Investing share card when the market is DOWN today (shared, or sent as a long pick). Unbothered, deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Dips happen. Panic is optional.'**
  String get shareEdgeStockPanicOptional;

  /// Edgy line on an Investing share card when the market is DOWN today (shared, or sent as a long pick). Unbothered, deadpan, PG. {change} is today's change, unsigned, e.g. '3.4%'.
  ///
  /// In en, this message translates to:
  /// **'Down {change}. Character arc.'**
  String shareEdgeStockCharacterArc(String change);

  /// Edgy line on an Investing share card when the market is DOWN today (shared, or sent as a long pick). Unbothered, deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'A dip, not a plot twist.'**
  String get shareEdgeStockPlotTwist;

  /// Edgy line on an Investing share card when the market is DOWN today (shared, or sent as a long pick). Unbothered, deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Down today. Still here.'**
  String get shareEdgeStockStillHere;

  /// Edgy line on an Investing share card when the market is DOWN today (shared, or sent as a long pick). Unbothered, deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Volatility: working as intended.'**
  String get shareEdgeStockAsIntended;

  /// Edgy line on an Investing share card when the market is DOWN today (shared, or sent as a long pick). Unbothered, deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Every chart has a bad day.'**
  String get shareEdgeStockBadDay;

  /// Edgy line on an Investing share card when the market is down 10% or more today. Unbothered, deadpan, PG. {change} is today's change, unsigned, e.g. '3.4%'.
  ///
  /// In en, this message translates to:
  /// **'Down {change}. Deep breaths.'**
  String shareEdgeStockDeepBreaths(String change);

  /// Edgy line on an Investing share card when the market is FLAT today. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Nothing happened. Riveting.'**
  String get shareEdgeStockRiveting;

  /// Edgy line on an Investing share card when the market is FLAT today. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Flat day. Boring is underrated.'**
  String get shareEdgeStockBoringUnderrated;

  /// Edgy line on an Investing share card when the market is FLAT today. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Sideways is a direction.'**
  String get shareEdgeStockSideways;

  /// Edgy line on an Investing share card when the market is FLAT today. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'No drama today. Suspicious.'**
  String get shareEdgeStockSuspicious;

  /// Edgy line on an Investing share card when the market is FLAT today. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'The chart took a nap.'**
  String get shareEdgeStockNap;

  /// Edgy line on an Investing share card when the market is FLAT today. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Watching paint dry, professionally.'**
  String get shareEdgeStockPaintDry;

  /// Edgy line on an Investing share card when the market is FLAT today. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Unchanged. Unbothered.'**
  String get shareEdgeStockUnchanged;

  /// Edgy line on an Investing share card sent as a SHORT pick (the sender expects it to go down). Deadpan, PG; no promise of profit.
  ///
  /// In en, this message translates to:
  /// **'Short and unbothered.'**
  String get shareEdgeStockShortUnbothered;

  /// Edgy line on an Investing share card sent as a SHORT pick (the sender expects it to go down). Deadpan, PG; no promise of profit.
  ///
  /// In en, this message translates to:
  /// **'Not everything goes up.'**
  String get shareEdgeStockNotEverythingUp;

  /// Edgy line on an Investing share card sent as a SHORT pick (the sender expects it to go down). Deadpan, PG; no promise of profit.
  ///
  /// In en, this message translates to:
  /// **'Gravity is a strategy too.'**
  String get shareEdgeStockGravity;

  /// Edgy line on an Investing share card sent as a SHORT pick (the sender expects it to go down). Deadpan, PG; no promise of profit.
  ///
  /// In en, this message translates to:
  /// **'Shorting the hype. Politely.'**
  String get shareEdgeStockShortHype;

  /// Edgy line on an Investing share card sent as a SHORT pick (the sender expects it to go down). Deadpan, PG; no promise of profit.
  ///
  /// In en, this message translates to:
  /// **'Contrarian, with a chart.'**
  String get shareEdgeStockShortContrarian;

  /// Edgy line on an Investing share card sent as a SHORT pick (the sender expects it to go down). Deadpan, PG; no promise of profit.
  ///
  /// In en, this message translates to:
  /// **'Someone has to take the other side.'**
  String get shareEdgeStockFlipSide;

  /// Edgy line on an Investing share card sent as a SHORT pick on a day the market is DOWN. Deadpan, PG. {change} is today's change, unsigned, e.g. '3.4%'.
  ///
  /// In en, this message translates to:
  /// **'Down {change}. As planned.'**
  String shareEdgeStockAsPlanned(String change);

  /// Edgy line on an Investing share card sent as a SHORT pick on a day the market is UP (against the sender). Unbothered, deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Up today. I can wait.'**
  String get shareEdgeStockICanWait;

  /// Edgy line on a brag card (a position, the portfolio or the P&L chart) IN PROFIT. Cocky but deadpan, PG; never 'bet', no promise of more.
  ///
  /// In en, this message translates to:
  /// **'Quietly in the green.'**
  String get shareEdgeBragQuietlyGreen;

  /// Edgy line on a brag card (a position, the portfolio or the P&L chart) IN PROFIT. Cocky but deadpan, PG; never 'bet', no promise of more.
  ///
  /// In en, this message translates to:
  /// **'Green suits me.'**
  String get shareEdgeBragGreenSuits;

  /// Edgy line on a brag card (a position, the portfolio or the P&L chart) IN PROFIT. Cocky but deadpan, PG; never 'bet', no promise of more.
  ///
  /// In en, this message translates to:
  /// **'I\'d explain, but you\'d copy me.'**
  String get shareEdgeBragCopyMe;

  /// Edgy line on a brag card (a position, the portfolio or the P&L chart) IN PROFIT. Cocky but deadpan, PG; never 'bet', no promise of more.
  ///
  /// In en, this message translates to:
  /// **'Humble? Working on it.'**
  String get shareEdgeBragHumbleWorking;

  /// Edgy line on a brag card (a position, the portfolio or the P&L chart) IN PROFIT. Cocky but deadpan, PG; never 'bet', no promise of more.
  ///
  /// In en, this message translates to:
  /// **'Results, not vibes.'**
  String get shareEdgeBragNotVibes;

  /// Edgy line on a brag card (a position, the portfolio or the P&L chart) IN PROFIT. Cocky but deadpan, PG; never 'bet', no promise of more.
  ///
  /// In en, this message translates to:
  /// **'Not surprised. Mildly pleased.'**
  String get shareEdgeBragMildlyPleased;

  /// Edgy line on a brag card (a position, the portfolio or the P&L chart) IN PROFIT. Cocky but deadpan, PG; never 'bet', no promise of more.
  ///
  /// In en, this message translates to:
  /// **'Past results. Not a promise.'**
  String get shareEdgeBragNotAPromise;

  /// Edgy line on a brag card (a position, the portfolio or the P&L chart) IN PROFIT. Cocky but deadpan, PG; never 'bet', no promise of more.
  ///
  /// In en, this message translates to:
  /// **'Screenshot before it changes.'**
  String get shareEdgeBragBeforeItChanges;

  /// Edgy line on a brag card (a position, the portfolio or the P&L chart) IN PROFIT. Cocky but deadpan, PG; never 'bet', no promise of more.
  ///
  /// In en, this message translates to:
  /// **'Main character energy.'**
  String get shareEdgeBragMainCharacter;

  /// Edgy line on a brag card with a BIG profit (10% or more). Cocky but deadpan, PG. {amount} is the signed result on the card, e.g. '+$412.35'.
  ///
  /// In en, this message translates to:
  /// **'{amount}. I\'ll be unbearable now.'**
  String shareEdgeBragUnbearable(String amount);

  /// Edgy line on a brag card with a BIG profit (10% or more). Cocky but deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'This is me being calm.'**
  String get shareEdgeBragBeingCalm;

  /// Edgy line on a brag card with a BIG profit (10% or more). Cocky but deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Big number. Small ego. Allegedly.'**
  String get shareEdgeBragAllegedly;

  /// Edgy line on a brag card with a SMALL profit (under 2%). Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Small win. Still a win.'**
  String get shareEdgeBragStillAWin;

  /// Edgy line on a brag card with a SMALL profit (under 2%). Deadpan, PG. {amount} is the signed result on the card, e.g. '+$412.35'.
  ///
  /// In en, this message translates to:
  /// **'{amount}. Rome wasn\'t built in a day.'**
  String shareEdgeBragRome(String amount);

  /// Edgy line on a brag card with a SMALL profit (under 2%). Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Modest. Like me.'**
  String get shareEdgeBragModest;

  /// Edgy line on a brag card AT A LOSS (the person chose to share it). Unbothered, dry, classy, never sad, PG.
  ///
  /// In en, this message translates to:
  /// **'Temporarily humbled.'**
  String get shareEdgeBragHumbled;

  /// Edgy line on a brag card AT A LOSS (the person chose to share it). Unbothered, dry, classy, never sad, PG.
  ///
  /// In en, this message translates to:
  /// **'Red is a phase.'**
  String get shareEdgeBragRedPhase;

  /// Edgy line on a brag card AT A LOSS (the person chose to share it). Unbothered, dry, classy, never sad, PG. {amount} is the loss without its sign, e.g. '$23.00'.
  ///
  /// In en, this message translates to:
  /// **'Down {amount}. Lessons included.'**
  String shareEdgeBragLessons(String amount);

  /// Edgy line on a brag card AT A LOSS (the person chose to share it). Unbothered, dry, classy, never sad, PG.
  ///
  /// In en, this message translates to:
  /// **'Down, not out.'**
  String get shareEdgeBragNotOut;

  /// Edgy line on a brag card AT A LOSS (the person chose to share it). Unbothered, dry, classy, never sad, PG.
  ///
  /// In en, this message translates to:
  /// **'Posting my losses. Growth.'**
  String get shareEdgeBragGrowth;

  /// Edgy line on a brag card AT A LOSS (the person chose to share it). Unbothered, dry, classy, never sad, PG.
  ///
  /// In en, this message translates to:
  /// **'This is my humble era.'**
  String get shareEdgeBragHumbleEra;

  /// Edgy line on a brag card AT A LOSS (the person chose to share it). Unbothered, dry, classy, never sad, PG.
  ///
  /// In en, this message translates to:
  /// **'Took it on the chin. Gracefully.'**
  String get shareEdgeBragOnTheChin;

  /// Edgy line on a brag card AT A LOSS (the person chose to share it). Unbothered, dry, classy, never sad, PG.
  ///
  /// In en, this message translates to:
  /// **'Not my best. Not my last.'**
  String get shareEdgeBragNotMyBest;

  /// Edgy line on a brag card AT A LOSS (the person chose to share it). Unbothered, dry, classy, never sad, PG.
  ///
  /// In en, this message translates to:
  /// **'Red, but make it dignified.'**
  String get shareEdgeBragDignified;

  /// Edgy line on a brag card AT A LOSS (the person chose to share it). Unbothered, dry, classy, never sad, PG.
  ///
  /// In en, this message translates to:
  /// **'Losses are tuition.'**
  String get shareEdgeBragTuition;

  /// Edgy line on a brag card with a FLAT result (about zero). Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Net zero. Net calm.'**
  String get shareEdgeBragNetCalm;

  /// Edgy line on a brag card with a FLAT result (about zero). Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Flat. Perfectly balanced.'**
  String get shareEdgeBragBalanced;

  /// Edgy line on a brag card with a FLAT result (about zero). Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Didn\'t win. Didn\'t lose. Didn\'t panic.'**
  String get shareEdgeBragDidntPanic;

  /// Edgy line on a brag card with a FLAT result (about zero). Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Break-even is undefeated.'**
  String get shareEdgeBragUndefeated;

  /// Edgy line on a brag card with a FLAT result (about zero). Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Sideways, with style.'**
  String get shareEdgeBragWithStyle;

  /// Edgy line on a brag card with a FLAT result (about zero). Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Nothing to see. Shared anyway.'**
  String get shareEdgeBragSharedAnyway;

  /// Edgy line on a brag card with a FLAT result (about zero). Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Flat line. Steady hands.'**
  String get shareEdgeBragSteadyHands;

  /// Edgy line on a brag card with a FLAT result (about zero). Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'The market blinked. I didn\'t.'**
  String get shareEdgeBragBlinked;

  /// Edgy line on a brag card with a FLAT result (about zero). Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Even. Like my temper.'**
  String get shareEdgeBragEvenTemper;

  /// Edgy line on a brag card with a FLAT result (about zero). Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Zero drama. Zero change.'**
  String get shareEdgeBragNoDrama;

  /// Edgy line on the WON prediction brag card (caps line 'Called it'; the market resolved in the person's favour). Cocky but deadpan, PG; never 'bet', no promise of a next win.
  ///
  /// In en, this message translates to:
  /// **'Told you. Politely.'**
  String get bragEdgeWonToldPolitely;

  /// Edgy line on the WON prediction brag card (caps line 'Called it'; the market resolved in the person's favour). Cocky but deadpan, PG; never 'bet', no promise of a next win.
  ///
  /// In en, this message translates to:
  /// **'I was right. I\'ll be normal about it.'**
  String get bragEdgeWonNormal;

  /// Edgy line on the WON prediction brag card (caps line 'Called it'; the market resolved in the person's favour). Cocky but deadpan, PG; never 'bet', no promise of a next win.
  ///
  /// In en, this message translates to:
  /// **'Resolved in my favour.'**
  String get bragEdgeWonMyFavour;

  /// Edgy line on the WON prediction brag card (caps line 'Called it'; the market resolved in the person's favour). Cocky but deadpan, PG; never 'bet', no promise of a next win.
  ///
  /// In en, this message translates to:
  /// **'Being right pays. Sometimes.'**
  String get bragEdgeWonPaysSometimes;

  /// Edgy line on the WON prediction brag card (caps line 'Called it'; the market resolved in the person's favour). Cocky but deadpan, PG; never 'bet', no promise of a next win.
  ///
  /// In en, this message translates to:
  /// **'The market agreed. Eventually.'**
  String get bragEdgeWonAgreed;

  /// Edgy line on the WON prediction brag card (caps line 'Called it'; the market resolved in the person's favour). Cocky but deadpan, PG; never 'bet', no promise of a next win.
  ///
  /// In en, this message translates to:
  /// **'My side came through.'**
  String get bragEdgeWonMySide;

  /// Edgy line on the WON prediction brag card (caps line 'Called it'; the market resolved in the person's favour). Cocky but deadpan, PG; never 'bet', no promise of a next win.
  ///
  /// In en, this message translates to:
  /// **'Patience, then payout.'**
  String get bragEdgeWonThenPayout;

  /// Edgy line on the WON prediction brag card (caps line 'Called it'; the market resolved in the person's favour). Cocky but deadpan, PG; never 'bet', no promise of a next win.
  ///
  /// In en, this message translates to:
  /// **'No notes.'**
  String get bragEdgeWonNoNotes;

  /// Edgy line on the WON prediction brag card (caps line 'Called it'; the market resolved in the person's favour). Cocky but deadpan, PG; never 'bet', no promise of a next win.
  ///
  /// In en, this message translates to:
  /// **'Screenshot for my future self.'**
  String get bragEdgeWonFutureSelf;

  /// Edgy line on the WON prediction brag card (caps line 'Called it'; the market resolved in the person's favour). Cocky but deadpan, PG; never 'bet', no promise of a next win.
  ///
  /// In en, this message translates to:
  /// **'Early, then right.'**
  String get bragEdgeWonEarlyThenRight;

  /// Edgy line on the WON prediction brag card (caps line 'Called it'; the market resolved in the person's favour). Cocky but deadpan, PG; never 'bet', no promise of a next win.
  ///
  /// In en, this message translates to:
  /// **'Quietly collecting.'**
  String get bragEdgeWonCollecting;

  /// Edgy line on the WON prediction brag card (caps line 'Called it'; the market resolved in the person's favour). Cocky but deadpan, PG; never 'bet', no promise of a next win.
  ///
  /// In en, this message translates to:
  /// **'I\'d act surprised. I\'m not.'**
  String get bragEdgeWonNotSurprised;

  /// Edgy line on a receipt share card: money SENT to someone. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Sent. No hold music.'**
  String get receiptEdgeSentNoHold;

  /// Edgy line on a receipt share card: money SENT to someone. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Done before the bank opened.'**
  String get receiptEdgeSentBeforeBank;

  /// Edgy line on a receipt share card: money SENT to someone. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Money moved. Drama didn\'t.'**
  String get receiptEdgeSentDrama;

  /// Edgy line on a receipt share card: money SENT to someone. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Seconds, not business days.'**
  String get receiptEdgeSentBusinessDays;

  /// Edgy line on a receipt share card: money SENT to someone. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Sent. Thank me later.'**
  String get receiptEdgeSentThankLater;

  /// Edgy line on a receipt share card: money SENT to someone. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Generous and efficient.'**
  String get receiptEdgeSentEfficient;

  /// Edgy line on a receipt share card: money SENT to someone. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'One tap. No forms.'**
  String get receiptEdgeSentOneTap;

  /// Edgy line on a receipt share card: money SENT to someone. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Paid up. Moving on.'**
  String get receiptEdgeSentPaidUp;

  /// Edgy line on a receipt share card: money SENT to someone. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Settled. Like an adult.'**
  String get receiptEdgeSentAdult;

  /// Edgy line on a receipt share card: money SENT to someone. Deadpan, PG. {amount} is the amount on the card, formatted, e.g. '$10'.
  ///
  /// In en, this message translates to:
  /// **'{amount}, gone in seconds.'**
  String receiptEdgeSentGone(String amount);

  /// Edgy line on a receipt share card: money SENT to someone. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Sending money shouldn\'t be a saga.'**
  String get receiptEdgeSentSaga;

  /// Edgy line on a receipt share card: money RECEIVED. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Got paid. Acting casual.'**
  String get receiptEdgeReceivedCasual;

  /// Edgy line on a receipt share card: money RECEIVED. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Received. Noted. Appreciated.'**
  String get receiptEdgeReceivedNoted;

  /// Edgy line on a receipt share card: money RECEIVED. Deadpan, PG. {amount} is the amount on the card, formatted, e.g. '$10'.
  ///
  /// In en, this message translates to:
  /// **'{amount} richer. Unbothered.'**
  String receiptEdgeReceivedRicher(String amount);

  /// Edgy line on a receipt share card: money RECEIVED. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Landed before the thank-you text.'**
  String get receiptEdgeReceivedThankYou;

  /// Edgy line on a receipt share card: money RECEIVED. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Money in. Mood up.'**
  String get receiptEdgeReceivedMoodUp;

  /// Edgy line on a receipt share card: money RECEIVED. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Received with grace.'**
  String get receiptEdgeReceivedGrace;

  /// Edgy line on a receipt share card: money RECEIVED. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Didn\'t even have to ask twice.'**
  String get receiptEdgeReceivedAskTwice;

  /// Edgy line on a receipt share card: money RECEIVED. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Payday, unscheduled.'**
  String get receiptEdgeReceivedUnscheduled;

  /// Edgy line on a receipt share card: money RECEIVED. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Arrived. No bank in the middle.'**
  String get receiptEdgeReceivedNoMiddle;

  /// Edgy line on a receipt share card: money RECEIVED. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Accepting compliments and transfers.'**
  String get receiptEdgeReceivedCompliments;

  /// Edgy line on a receipt share card: money still ON ITS WAY in (not landed yet). Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Almost here. Don\'t hover.'**
  String get receiptEdgeIncomingAlmost;

  /// Edgy line on a receipt share card: money still ON ITS WAY in (not landed yet). Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Loading. Stay calm.'**
  String get receiptEdgeIncomingLoading;

  /// Edgy line on a receipt share card: money still ON ITS WAY in (not landed yet). Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'On its way. Refreshing won\'t help.'**
  String get receiptEdgeIncomingRefreshing;

  /// Edgy line on a receipt share card: money still ON ITS WAY in (not landed yet). Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'It\'s on its way. I\'m not checking.'**
  String get receiptEdgeIncomingNotChecking;

  /// Edgy line on a receipt share card: money still ON ITS WAY in (not landed yet). Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Pending. Like most good things.'**
  String get receiptEdgeIncomingPending;

  /// Edgy line on a receipt share card: money still ON ITS WAY in (not landed yet). Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Inbound. Patience mode on.'**
  String get receiptEdgeIncomingPatienceMode;

  /// Edgy line on a receipt share card: money still ON ITS WAY in (not landed yet). Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'En route. Snacks not included.'**
  String get receiptEdgeIncomingSnacks;

  /// Edgy line on a receipt share card: money still ON ITS WAY in (not landed yet). Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Good things take a minute.'**
  String get receiptEdgeIncomingMinute;

  /// Edgy line on a receipt share card: money still ON ITS WAY in (not landed yet). Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Money in motion.'**
  String get receiptEdgeIncomingMotion;

  /// Edgy line on a receipt share card: money still ON ITS WAY in (not landed yet). Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'A watched transfer never lands.'**
  String get receiptEdgeIncomingWatched;

  /// Edgy line on a receipt share card: money MOVED between the person's own accounts (e.g. Dollars to Bitcoin). Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Rearranging the furniture.'**
  String get receiptEdgeMovedFurniture;

  /// Edgy line on a receipt share card: money MOVED between the person's own accounts (e.g. Dollars to Bitcoin). Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Moved it. Didn\'t lose it.'**
  String get receiptEdgeMovedDidntLose;

  /// Edgy line on a receipt share card: money MOVED between the person's own accounts (e.g. Dollars to Bitcoin). Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Left pocket, right pocket.'**
  String get receiptEdgeMovedPockets;

  /// Edgy line on a receipt share card: money MOVED between the person's own accounts (e.g. Dollars to Bitcoin). Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Money, relocated.'**
  String get receiptEdgeMovedRelocated;

  /// Edgy line on a receipt share card: money MOVED between the person's own accounts (e.g. Dollars to Bitcoin). Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Same owner. New room.'**
  String get receiptEdgeMovedNewRoom;

  /// Edgy line on a receipt share card: money MOVED between the person's own accounts (e.g. Dollars to Bitcoin). Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Housekeeping, but for money.'**
  String get receiptEdgeMovedHousekeeping;

  /// Edgy line on a receipt share card: money MOVED between the person's own accounts (e.g. Dollars to Bitcoin). Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'A strategic shuffle.'**
  String get receiptEdgeMovedShuffle;

  /// Edgy line on a receipt share card: money MOVED between the person's own accounts (e.g. Dollars to Bitcoin). Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Moving money like a grown-up.'**
  String get receiptEdgeMovedGrownUp;

  /// Edgy line on a receipt share card: money MOVED between the person's own accounts (e.g. Dollars to Bitcoin). Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Organised. Briefly.'**
  String get receiptEdgeMovedOrganised;

  /// Edgy line on a receipt share card: money MOVED between the person's own accounts (e.g. Dollars to Bitcoin). Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Just tidying up.'**
  String get receiptEdgeMovedTidying;

  /// Edgy line on a receipt share card: money MOVED between the person's own accounts (e.g. Dollars to Bitcoin). Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Allocating. Very calmly.'**
  String get receiptEdgeMovedAllocating;

  /// Edgy line on a receipt share card: something BOUGHT (usually bitcoin). Deadpan, PG; no promise of profit.
  ///
  /// In en, this message translates to:
  /// **'Didn\'t overthink it.'**
  String get receiptEdgeBoughtOverthink;

  /// Edgy line on a receipt share card: something BOUGHT (usually bitcoin). Deadpan, PG; no promise of profit.
  ///
  /// In en, this message translates to:
  /// **'Added to the pile.'**
  String get receiptEdgeBoughtPile;

  /// Edgy line on a receipt share card: something BOUGHT (usually bitcoin). Deadpan, PG; no promise of profit.
  ///
  /// In en, this message translates to:
  /// **'Quiet accumulation.'**
  String get receiptEdgeBoughtAccumulation;

  /// Edgy line on a receipt share card: something BOUGHT (usually bitcoin). Deadpan, PG; no promise of profit.
  ///
  /// In en, this message translates to:
  /// **'Told no one. Until now.'**
  String get receiptEdgeBoughtToldNoOne;

  /// Edgy line on a receipt share card: something BOUGHT (usually bitcoin). Deadpan, PG; no promise of profit.
  ///
  /// In en, this message translates to:
  /// **'Buying, not timing.'**
  String get receiptEdgeBoughtNotTiming;

  /// Edgy line on a receipt share card: something BOUGHT (usually bitcoin). Deadpan, PG; no promise of profit. {amount} is the amount on the card, formatted, e.g. '$10'.
  ///
  /// In en, this message translates to:
  /// **'{amount} of conviction.'**
  String receiptEdgeBoughtConviction(String amount);

  /// Edgy line on a receipt share card: something BOUGHT (usually bitcoin). Deadpan, PG; no promise of profit.
  ///
  /// In en, this message translates to:
  /// **'Step one: buy. Step two: patience.'**
  String get receiptEdgeBoughtPatience;

  /// Edgy line on a receipt share card: something BOUGHT (usually bitcoin). Deadpan, PG; no promise of profit.
  ///
  /// In en, this message translates to:
  /// **'Buying. Ignoring the noise.'**
  String get receiptEdgeBoughtNoise;

  /// Edgy line on a receipt share card: something BOUGHT (usually bitcoin). Deadpan, PG; no promise of profit.
  ///
  /// In en, this message translates to:
  /// **'Bought it. Back to my day.'**
  String get receiptEdgeBoughtBackToDay;

  /// Edgy line on a receipt share card: something BOUGHT (usually bitcoin). Deadpan, PG; no promise of profit.
  ///
  /// In en, this message translates to:
  /// **'Some people buy shoes.'**
  String get receiptEdgeBoughtShoes;

  /// Edgy line on a receipt share card: something SOLD (usually bitcoin); the result is not shown. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Sold some. Kept my cool.'**
  String get receiptEdgeSoldKeptCool;

  /// Edgy line on a receipt share card: something SOLD (usually bitcoin); the result is not shown. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Converted. No regrets. Yet.'**
  String get receiptEdgeSoldNoRegrets;

  /// Edgy line on a receipt share card: something SOLD (usually bitcoin); the result is not shown. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Sold. Not checking the price again.'**
  String get receiptEdgeSoldDidntCheck;

  /// Edgy line on a receipt share card: something SOLD (usually bitcoin); the result is not shown. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Liquidity, acquired.'**
  String get receiptEdgeSoldLiquidity;

  /// Edgy line on a receipt share card: something SOLD (usually bitcoin); the result is not shown. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Took the money. Left the drama.'**
  String get receiptEdgeSoldLeftDrama;

  /// Edgy line on a receipt share card: something SOLD (usually bitcoin); the result is not shown. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Sold. Sleeping fine.'**
  String get receiptEdgeSoldSleeping;

  /// Edgy line on a receipt share card: something SOLD (usually bitcoin); the result is not shown. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Cash is a position too.'**
  String get receiptEdgeSoldCashPosition;

  /// Edgy line on a receipt share card: something SOLD (usually bitcoin); the result is not shown. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Moved to cash. Deliberately.'**
  String get receiptEdgeSoldDeliberately;

  /// Edgy line on a receipt share card: something SOLD (usually bitcoin); the result is not shown. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Sell button: pressed. Calmly.'**
  String get receiptEdgeSoldPressed;

  /// Edgy line on a receipt share card: something SOLD (usually bitcoin); the result is not shown. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'A little cash never hurt.'**
  String get receiptEdgeSoldLittleCash;

  /// Edgy line on a receipt share card: a prediction PLACED (the person's own side). Deadpan, PG; never 'bet', no promise of a win.
  ///
  /// In en, this message translates to:
  /// **'Committed. Mostly.'**
  String get receiptEdgePredictedCommitted;

  /// Edgy line on a receipt share card: a prediction PLACED (the person's own side). Deadpan, PG; never 'bet', no promise of a win.
  ///
  /// In en, this message translates to:
  /// **'Waiting is the hard part.'**
  String get receiptEdgePredictedHardPart;

  /// Edgy line on a receipt share card: a prediction PLACED (the person's own side). Deadpan, PG; never 'bet', no promise of a win.
  ///
  /// In en, this message translates to:
  /// **'An opinion, now with skin in it.'**
  String get receiptEdgePredictedSkin;

  /// Edgy line on a receipt share card: a prediction PLACED (the person's own side). Deadpan, PG; never 'bet', no promise of a win.
  ///
  /// In en, this message translates to:
  /// **'Placed. Nails intact.'**
  String get receiptEdgePredictedNails;

  /// Edgy line on a receipt share card: a prediction PLACED (the person's own side). Deadpan, PG; never 'bet', no promise of a win.
  ///
  /// In en, this message translates to:
  /// **'Took a side. Kept my cool.'**
  String get receiptEdgePredictedTookSide;

  /// Edgy line on a receipt share card: a prediction PLACED (the person's own side). Deadpan, PG; never 'bet', no promise of a win.
  ///
  /// In en, this message translates to:
  /// **'Not advice. Just my side.'**
  String get receiptEdgePredictedJustMySide;

  /// Edgy line on a receipt share card: a prediction PLACED (the person's own side). Deadpan, PG; never 'bet', no promise of a win.
  ///
  /// In en, this message translates to:
  /// **'See you at resolution.'**
  String get receiptEdgePredictedResolution;

  /// Edgy line on a receipt share card: a prediction PLACED (the person's own side). Deadpan, PG; never 'bet', no promise of a win. {amount} is the amount on the card, formatted, e.g. '$10'. {side} is the side picked: 'Yes', 'No' (already translated) or a name, e.g. 'Gen.G'.
  ///
  /// In en, this message translates to:
  /// **'{amount} on {side}. That\'s the post.'**
  String receiptEdgePredictedThatsThePost(String amount, String side);

  /// Edgy line on a receipt share card: a prediction sold or an Investing trade closed IN PROFIT. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'In. Up. Out.'**
  String get receiptEdgeUpInUpOut;

  /// Edgy line on a receipt share card: a prediction sold or an Investing trade closed IN PROFIT. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Profit taken. Ego left behind.'**
  String get receiptEdgeUpEgo;

  /// Edgy line on a receipt share card: a prediction sold or an Investing trade closed IN PROFIT. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Left while it was green.'**
  String get receiptEdgeUpWhileGreen;

  /// Edgy line on a receipt share card: a prediction sold or an Investing trade closed IN PROFIT. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Knowing when to leave is a skill.'**
  String get receiptEdgeUpWhenToLeave;

  /// Edgy line on a receipt share card: a prediction sold or an Investing trade closed IN PROFIT. Deadpan, PG. {amount} is the signed result on the card, e.g. '+$412.35'.
  ///
  /// In en, this message translates to:
  /// **'{amount}. Done here.'**
  String receiptEdgeUpDoneHere(String amount);

  /// Edgy line on a receipt share card: a prediction sold or an Investing trade closed IN PROFIT. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Booked it.'**
  String get receiptEdgeUpBooked;

  /// Edgy line on a receipt share card: a prediction sold or an Investing trade closed IN PROFIT. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Green exit. No encore.'**
  String get receiptEdgeUpNoEncore;

  /// Edgy line on a receipt share card: a prediction sold or an Investing trade closed IN PROFIT. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Greed is not a strategy.'**
  String get receiptEdgeUpGreed;

  /// Edgy line on a receipt share card: a prediction sold or an Investing trade closed IN PROFIT. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Walked away up. Rare discipline.'**
  String get receiptEdgeUpDiscipline;

  /// Edgy line on a receipt share card: a prediction sold or an Investing trade closed IN PROFIT. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'A win is a win.'**
  String get receiptEdgeUpWinIsWin;

  /// Edgy line on a receipt share card: a prediction sold or an Investing trade closed AT A LOSS. Dry, classy, never sad, PG.
  ///
  /// In en, this message translates to:
  /// **'Cut the loss. Kept the dignity.'**
  String get receiptEdgeDownDignity;

  /// Edgy line on a receipt share card: a prediction sold or an Investing trade closed AT A LOSS. Dry, classy, never sad, PG.
  ///
  /// In en, this message translates to:
  /// **'Exits are a skill too.'**
  String get receiptEdgeDownExits;

  /// Edgy line on a receipt share card: a prediction sold or an Investing trade closed AT A LOSS. Dry, classy, never sad, PG.
  ///
  /// In en, this message translates to:
  /// **'Wrong, then quick about it.'**
  String get receiptEdgeDownQuick;

  /// Edgy line on a receipt share card: a prediction sold or an Investing trade closed AT A LOSS. Dry, classy, never sad, PG.
  ///
  /// In en, this message translates to:
  /// **'Out early. Lesson kept.'**
  String get receiptEdgeDownLessonKept;

  /// Edgy line on a receipt share card: a prediction sold or an Investing trade closed AT A LOSS. Dry, classy, never sad, PG.
  ///
  /// In en, this message translates to:
  /// **'Better out than stubborn.'**
  String get receiptEdgeDownStubborn;

  /// Edgy line on a receipt share card: a prediction sold or an Investing trade closed AT A LOSS. Dry, classy, never sad, PG.
  ///
  /// In en, this message translates to:
  /// **'Took the L. Kept the receipt.'**
  String get receiptEdgeDownTookL;

  /// Edgy line on a receipt share card: a prediction sold or an Investing trade closed AT A LOSS. Dry, classy, never sad, PG.
  ///
  /// In en, this message translates to:
  /// **'Closed it. Not my day.'**
  String get receiptEdgeDownNotMyDay;

  /// Edgy line on a receipt share card: a prediction sold or an Investing trade closed AT A LOSS. Dry, classy, never sad, PG.
  ///
  /// In en, this message translates to:
  /// **'Red exit. Zero tears.'**
  String get receiptEdgeDownZeroTears;

  /// Edgy line on a receipt share card: a prediction sold or an Investing trade closed AT A LOSS. Dry, classy, never sad, PG.
  ///
  /// In en, this message translates to:
  /// **'Admitting it is half the skill.'**
  String get receiptEdgeDownHalfSkill;

  /// Edgy line on a receipt share card: a prediction sold or an Investing trade closed AT A LOSS. Dry, classy, never sad, PG. {amount} is the signed result on the card, e.g. '+$412.35'.
  ///
  /// In en, this message translates to:
  /// **'{amount}. Tuition paid.'**
  String receiptEdgeDownTuition(String amount);

  /// Edgy line on a receipt share card: a prediction sold or an Investing trade closed at about BREAK-EVEN. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Round trip. No souvenirs.'**
  String get receiptEdgeFlatRoundTrip;

  /// Edgy line on a receipt share card: a prediction sold or an Investing trade closed at about BREAK-EVEN. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Back where I started. Wiser.'**
  String get receiptEdgeFlatWiser;

  /// Edgy line on a receipt share card: a prediction sold or an Investing trade closed at about BREAK-EVEN. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Zero sum. Zero stress.'**
  String get receiptEdgeFlatZeroStress;

  /// Edgy line on a receipt share card: a prediction sold or an Investing trade closed at about BREAK-EVEN. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'No harm. No foul.'**
  String get receiptEdgeFlatNoHarm;

  /// Edgy line on a receipt share card: a prediction sold or an Investing trade closed at about BREAK-EVEN. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'The market shrugged. So did I.'**
  String get receiptEdgeFlatShrugged;

  /// Edgy line on a receipt share card: a prediction sold or an Investing trade closed at about BREAK-EVEN. Deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Net result: a story.'**
  String get receiptEdgeFlatStory;

  /// Edgy line on a receipt share card: a prediction LOST (caps line 'Not this time'; shared by choice). Dry, classy, never sad, PG.
  ///
  /// In en, this message translates to:
  /// **'Next question.'**
  String get receiptEdgeLostNextQuestion;

  /// Edgy line on a receipt share card: a prediction LOST (caps line 'Not this time'; shared by choice). Dry, classy, never sad, PG.
  ///
  /// In en, this message translates to:
  /// **'The market disagreed. Rudely.'**
  String get receiptEdgeLostRudely;

  /// Edgy line on a receipt share card: a prediction LOST (caps line 'Not this time'; shared by choice). Dry, classy, never sad, PG.
  ///
  /// In en, this message translates to:
  /// **'Lost one. Kept my sense of humour.'**
  String get receiptEdgeLostHumour;

  /// Edgy line on a receipt share card: a prediction LOST (caps line 'Not this time'; shared by choice). Dry, classy, never sad, PG.
  ///
  /// In en, this message translates to:
  /// **'Wrong, but in good company.'**
  String get receiptEdgeLostCompany;

  /// Edgy line on a receipt share card: a prediction LOST (caps line 'Not this time'; shared by choice). Dry, classy, never sad, PG.
  ///
  /// In en, this message translates to:
  /// **'That one\'s on me.'**
  String get receiptEdgeLostOnMe;

  /// Edgy line on a receipt share card: a prediction LOST (caps line 'Not this time'; shared by choice). Dry, classy, never sad, PG.
  ///
  /// In en, this message translates to:
  /// **'Lighter wallet. Same confidence.'**
  String get receiptEdgeLostConfidence;

  /// Edgy line on a receipt share card: a prediction LOST (caps line 'Not this time'; shared by choice). Dry, classy, never sad, PG.
  ///
  /// In en, this message translates to:
  /// **'Called it. Wrongly.'**
  String get receiptEdgeLostWrongly;

  /// Edgy line on a receipt share card: a prediction LOST (caps line 'Not this time'; shared by choice). Dry, classy, never sad, PG.
  ///
  /// In en, this message translates to:
  /// **'Losing gracefully is a flex.'**
  String get receiptEdgeLostGraceful;

  /// Edgy line on a receipt share card: a prediction LOST (caps line 'Not this time'; shared by choice). Dry, classy, never sad, PG.
  ///
  /// In en, this message translates to:
  /// **'The odds were the odds.'**
  String get receiptEdgeLostOddsWereOdds;

  /// Edgy line on a receipt share card: a prediction LOST (caps line 'Not this time'; shared by choice). Dry, classy, never sad, PG.
  ///
  /// In en, this message translates to:
  /// **'Moving on. Already moved.'**
  String get receiptEdgeLostAlreadyMoved;

  /// Edgy line on a receipt share card: a prediction LOST (caps line 'Not this time'; shared by choice). Dry, classy, never sad, PG.
  ///
  /// In en, this message translates to:
  /// **'Down one prediction. Up one lesson.'**
  String get receiptEdgeLostUpLesson;

  /// Edgy line on a receipt share card: a PAYOUT from a prediction that won. Cocky but deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Resolved. Received.'**
  String get receiptEdgePaidResolved;

  /// Edgy line on a receipt share card: a PAYOUT from a prediction that won. Cocky but deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Payout landed. Acting normal.'**
  String get receiptEdgePaidNormal;

  /// Edgy line on a receipt share card: a PAYOUT from a prediction that won. Cocky but deadpan, PG. {amount} is the amount on the card, formatted, e.g. '$10'.
  ///
  /// In en, this message translates to:
  /// **'{amount}, paid in full.'**
  String receiptEdgePaidInFull(String amount);

  /// Edgy line on a receipt share card: a PAYOUT from a prediction that won. Cocky but deadpan, PG.
  ///
  /// In en, this message translates to:
  /// **'Payday, courtesy of being right.'**
  String get receiptEdgePaidCourtesy;

  /// Edgy line on a receipt share card: an Investing trade OPENED (or a token bought). Deadpan, PG; not advice, no promise of profit.
  ///
  /// In en, this message translates to:
  /// **'Position open. Pulse normal.'**
  String get receiptEdgeOpenedPulse;

  /// Edgy line on a receipt share card: an Investing trade OPENED (or a token bought). Deadpan, PG; not advice, no promise of profit.
  ///
  /// In en, this message translates to:
  /// **'Entered calmly. Will exit calmly.'**
  String get receiptEdgeOpenedCalmly;

  /// Edgy line on a receipt share card: an Investing trade OPENED (or a token bought). Deadpan, PG; not advice, no promise of profit. {price} is the entry price on the card, e.g. '$242.10'.
  ///
  /// In en, this message translates to:
  /// **'In at {price}. Noted.'**
  String receiptEdgeOpenedInAt(String price);

  /// Edgy line on a receipt share card: an Investing trade OPENED (or a token bought). Deadpan, PG; not advice, no promise of profit.
  ///
  /// In en, this message translates to:
  /// **'In. Not refreshing every minute.'**
  String get receiptEdgeOpenedNotRefreshing;

  /// Edgy line on a receipt share card: an Investing trade OPENED (or a token bought). Deadpan, PG; not advice, no promise of profit.
  ///
  /// In en, this message translates to:
  /// **'Conviction, sized responsibly.'**
  String get receiptEdgeOpenedSized;

  /// Edgy line on a receipt share card: an Investing trade OPENED (or a token bought). Deadpan, PG; not advice, no promise of profit.
  ///
  /// In en, this message translates to:
  /// **'Not advice. Just my trade.'**
  String get receiptEdgeOpenedJustMine;

  /// Edgy line on a receipt share card: an Investing trade OPENED (or a token bought). Deadpan, PG; not advice, no promise of profit.
  ///
  /// In en, this message translates to:
  /// **'The chart and I have an understanding.'**
  String get receiptEdgeOpenedUnderstanding;

  /// Edgy line on a receipt share card: an Investing trade OPENED (or a token bought). Deadpan, PG; not advice, no promise of profit.
  ///
  /// In en, this message translates to:
  /// **'My entry. My problem.'**
  String get receiptEdgeOpenedMyProblem;

  /// Edgy line on a receipt share card: an Investing trade OPENED (or a token bought). Deadpan, PG; not advice, no promise of profit.
  ///
  /// In en, this message translates to:
  /// **'Ready for either direction.'**
  String get receiptEdgeOpenedEither;

  /// The share text of a challenge link: the sender's outcome on the market, the dare and the amount, with the link. Never 'bet'.
  ///
  /// In en, this message translates to:
  /// **'{name}, my pick: {outcome} on {title}. Take the other side or join me. {amount} on me: {url}'**
  String shareMessageChallengeNamed(
      String name, String outcome, String title, String amount, String url);

  /// The share text of a challenge link without a name. Never 'bet'.
  ///
  /// In en, this message translates to:
  /// **'My pick: {outcome} on {title}. Take the other side or join me. {amount} on me: {url}'**
  String shareMessageChallengeUnnamed(
      String outcome, String title, String amount, String url);

  /// Claim screen of a challenge, once the money is in: the button that opens the slip on the side opposite to the sender's.
  ///
  /// In en, this message translates to:
  /// **'Take the other side'**
  String get claimChallengeOtherSide;

  /// Claim screen of a challenge, once the money is in: the button that opens the slip on the sender's own side.
  ///
  /// In en, this message translates to:
  /// **'Same side as your friend'**
  String get claimChallengeSameSide;

  /// Claim screen of a challenge: the line on the pick card naming the sender's outcome, e.g. 'Your friend is on Yes'.
  ///
  /// In en, this message translates to:
  /// **'Your friend is on {outcome}'**
  String claimChallengeFriendOn(String outcome);

  /// Bitcoin home Activity: heading over the four newest actions, shown as square tiles.
  ///
  /// In en, this message translates to:
  /// **'Latest'**
  String get activityLatest;

  /// Bitcoin home Activity: heading over the next two actions, shown as plain rows under the Latest tiles.
  ///
  /// In en, this message translates to:
  /// **'Earlier'**
  String get activityEarlier;

  /// Predictions list row: the one quiet line under a question with many outcomes, the most likely outcome and its chance, e.g. 'Spain leads · 18%'. chance is already formatted with its percent sign.
  ///
  /// In en, this message translates to:
  /// **'{leader} leads · {chance}'**
  String polyRowLeads(String leader, String chance);

  /// Compact live crypto round card on the Predictions list: beside the live price when it is above the round's target price (the price to beat). Lower case, a state word.
  ///
  /// In en, this message translates to:
  /// **'above target'**
  String get predictAboveTarget;

  /// Compact live crypto round card on the Predictions list: beside the live price when it is below the round's target price (the price to beat). Lower case, a state word.
  ///
  /// In en, this message translates to:
  /// **'below target'**
  String get predictBelowTarget;

  /// A market page's Sal sheet card, the market share sheet's button and the send sheet's title: send a prediction on this market, the side still to pick.
  ///
  /// In en, this message translates to:
  /// **'Send a prediction'**
  String get sendAPrediction;

  /// As sendAPrediction, on an Investing market.
  ///
  /// In en, this message translates to:
  /// **'Send an investment'**
  String get sendAnInvestment;

  /// Under Send a prediction on the Sal sheet's card: what happens.
  ///
  /// In en, this message translates to:
  /// **'They get the prediction you pick'**
  String get sendAPredictionSub;

  /// Under Send an investment on the Sal sheet's card: what happens.
  ///
  /// In en, this message translates to:
  /// **'They get the investment you pick'**
  String get sendAnInvestmentSub;

  /// The send sheet's side step subtitle on a market of several outcomes (candidates).
  ///
  /// In en, this message translates to:
  /// **'Pick the outcome they get'**
  String get sendPickOutcomeSub;

  /// The send sheet's amount step subtitle when a prediction or investment is sent.
  ///
  /// In en, this message translates to:
  /// **'How much do they get?'**
  String get sendPickAmountSub;

  /// Section label over the Send screens' friend card (Send to anyone, Send a prediction or investment).
  ///
  /// In en, this message translates to:
  /// **'To a friend'**
  String get sendToAFriendLabel;

  /// Under Send a prediction on the Dollars Send's To a friend card: the row opens the market search (predictions and investing).
  ///
  /// In en, this message translates to:
  /// **'Or an investment. Search a market, pick the side'**
  String get sendPickRowSub;

  /// Chart sheet: section label above the chart type cards (Line, Candles, Area, Heikin Ashi).
  ///
  /// In en, this message translates to:
  /// **'Chart type'**
  String get chartSheetChartType;

  /// Chart sheet: section label above the trend indicators (EMA, SMA, VWAP, Supertrend).
  ///
  /// In en, this message translates to:
  /// **'Trend'**
  String get chartGroupTrend;

  /// Chart sheet: section label above the momentum indicators (RSI, MACD, Stoch RSI).
  ///
  /// In en, this message translates to:
  /// **'Momentum'**
  String get chartGroupMomentum;

  /// Chart sheet: section label above the volatility indicators (Bollinger bands, ATR).
  ///
  /// In en, this message translates to:
  /// **'Volatility'**
  String get chartGroupVolatility;

  /// Chart sheet: the section heading over the on/off display settings (log scale, your trades on the chart).
  ///
  /// In en, this message translates to:
  /// **'Display'**
  String get chartGroupDisplay;

  /// Chart sheet: one plain line under Log scale. On a log price axis equal percentage moves take the same height.
  ///
  /// In en, this message translates to:
  /// **'Equal percent moves look equal'**
  String get chartLogScaleNote;

  /// Chart sheet: the on/off square that shows the person's own buys and sells on the chart.
  ///
  /// In en, this message translates to:
  /// **'Your trades'**
  String get chartYourTrades;

  /// Chart sheet: one plain line under Your trades. Markers at each of the person's fills on this market, closed positions included.
  ///
  /// In en, this message translates to:
  /// **'Your buys and sells on this market'**
  String get chartYourTradesNote;

  /// One-line explanation of the SMA indicator (the 50 and 200 simple moving averages by default).
  ///
  /// In en, this message translates to:
  /// **'Long-term trend, slow to turn'**
  String get chartIndSmaNote;

  /// One-line explanation of the Supertrend indicator.
  ///
  /// In en, this message translates to:
  /// **'A trailing stop that flips with the trend'**
  String get chartIndStNote;

  /// One-line explanation of the Stochastic RSI indicator.
  ///
  /// In en, this message translates to:
  /// **'Fast overbought and oversold swings'**
  String get chartIndSrsiNote;

  /// One-line explanation of the ATR (average true range) indicator.
  ///
  /// In en, this message translates to:
  /// **'How far a bar usually moves'**
  String get chartIndAtrNote;

  /// Chart sheet: one plain line under Ichimoku (trend lines and a cloud of support and resistance levels).
  ///
  /// In en, this message translates to:
  /// **'Trend and key levels in one cloud'**
  String get chartIndIchimokuNote;

  /// Chart sheet: one plain line under Pivots (daily pivot points from the previous UTC day's high, low and close).
  ///
  /// In en, this message translates to:
  /// **'Today\'s levels, from yesterday\'s range'**
  String get chartIndPivotNote;

  /// Chart sheet: one plain line under ADX (how strong the trend is, whichever way it runs; +DI and -DI show which side leads).
  ///
  /// In en, this message translates to:
  /// **'How strong the trend is'**
  String get chartIndAdxNote;

  /// One-line explanation of the OBV (on-balance volume) indicator.
  ///
  /// In en, this message translates to:
  /// **'Whether volume is backing the move'**
  String get chartIndObvNote;

  /// Indicator name: the volume traded at each price over the bars on screen.
  ///
  /// In en, this message translates to:
  /// **'Volume profile'**
  String get chartIndVp;

  /// One-line explanation of the volume profile indicator.
  ///
  /// In en, this message translates to:
  /// **'Prices where the most was traded'**
  String get chartIndVpNote;

  /// Toast when a fifth indicator on the price replaces the oldest one.
  ///
  /// In en, this message translates to:
  /// **'{name} is off: four fit on the price'**
  String chartPriceLimit(String name);

  /// Title of an indicator's settings sheet, e.g. "RSI settings".
  ///
  /// In en, this message translates to:
  /// **'{name} settings'**
  String chartIndSettingsTitle(String name);

  /// Indicator settings: the name of one setting (a stepper row).
  ///
  /// In en, this message translates to:
  /// **'Length'**
  String get chartParamLength;

  /// Indicator settings: the name of one setting (a stepper row).
  ///
  /// In en, this message translates to:
  /// **'Fast'**
  String get chartParamFast;

  /// Indicator settings: the name of one setting (a stepper row).
  ///
  /// In en, this message translates to:
  /// **'Slow'**
  String get chartParamSlow;

  /// Indicator settings: the name of one setting (a stepper row).
  ///
  /// In en, this message translates to:
  /// **'Signal'**
  String get chartParamSignal;

  /// Indicator settings: the name of one setting (a stepper row).
  ///
  /// In en, this message translates to:
  /// **'Multiplier'**
  String get chartParamMultiplier;

  /// Indicator settings: the name of one setting (a stepper row).
  ///
  /// In en, this message translates to:
  /// **'RSI length'**
  String get chartParamRsiLength;

  /// Indicator settings: the name of one setting (a stepper row).
  ///
  /// In en, this message translates to:
  /// **'Stochastic length'**
  String get chartParamStochLength;

  /// Indicator settings: the name of one setting (a stepper row).
  ///
  /// In en, this message translates to:
  /// **'%K smoothing'**
  String get chartParamSmoothK;

  /// Indicator settings: the name of one setting (a stepper row).
  ///
  /// In en, this message translates to:
  /// **'%D smoothing'**
  String get chartParamSmoothD;

  /// Indicator settings: the name of one setting (a stepper row).
  ///
  /// In en, this message translates to:
  /// **'Rows'**
  String get chartParamRows;

  /// Indicator settings: ADX's smoothing length.
  ///
  /// In en, this message translates to:
  /// **'Smoothing'**
  String get chartParamSmoothing;

  /// Indicator settings: Ichimoku's conversion line length (Tenkan).
  ///
  /// In en, this message translates to:
  /// **'Conversion line'**
  String get chartParamConversion;

  /// Indicator settings: Ichimoku's base line length (Kijun).
  ///
  /// In en, this message translates to:
  /// **'Base line'**
  String get chartParamBase;

  /// Indicator settings: Ichimoku's leading span B length (Senkou B).
  ///
  /// In en, this message translates to:
  /// **'Span B'**
  String get chartParamSpanB;

  /// Indicator settings: Ichimoku's displacement, how many bars the cloud is drawn ahead and the lagging line behind.
  ///
  /// In en, this message translates to:
  /// **'Displacement'**
  String get chartParamDisplacement;

  /// A game's More markets: the period chip for the markets about the whole match (esports series, tennis, football).
  ///
  /// In en, this message translates to:
  /// **'Match'**
  String get polyPeriodMatch;

  /// A game's More markets: the period chip for the markets about the whole game, in a sport with quarters or innings (basketball, American football).
  ///
  /// In en, this message translates to:
  /// **'Full game'**
  String get polyPeriodFullGame;

  /// Period chip: one game of an esports series (Game 2).
  ///
  /// In en, this message translates to:
  /// **'Game {number}'**
  String polyPeriodGame(int number);

  /// Period chip: one map of an esports series (Map 1).
  ///
  /// In en, this message translates to:
  /// **'Map {number}'**
  String polyPeriodMap(int number);

  /// Period chip: one set of a tennis match (Set 1).
  ///
  /// In en, this message translates to:
  /// **'Set {number}'**
  String polyPeriodSet(int number);

  /// Period chip: the first half of a match.
  ///
  /// In en, this message translates to:
  /// **'1st half'**
  String get polyPeriodFirstHalf;

  /// Period chip: the second half of a match.
  ///
  /// In en, this message translates to:
  /// **'2nd half'**
  String get polyPeriodSecondHalf;

  /// Period chip: one quarter of a basketball or American football game (Q3).
  ///
  /// In en, this message translates to:
  /// **'Q{number}'**
  String polyPeriodQuarter(int number);

  /// Period chip: one period of an ice hockey game.
  ///
  /// In en, this message translates to:
  /// **'Period {number}'**
  String polyPeriodPeriod(int number);

  /// Period chip: the first five innings of a baseball game.
  ///
  /// In en, this message translates to:
  /// **'First 5 innings'**
  String get polyPeriodFirstFive;

  /// Period chip: the first inning of a baseball game.
  ///
  /// In en, this message translates to:
  /// **'1st inning'**
  String get polyPeriodFirstInning;

  /// A tennis match's More markets: heading of the handicap lines counted in sets (beside the handicap in games).
  ///
  /// In en, this message translates to:
  /// **'Set handicap'**
  String get polyLineSetHandicap;

  /// A game's More markets: heading of the over/under lines on the number of games (or maps) played.
  ///
  /// In en, this message translates to:
  /// **'Total games'**
  String get polyLineTotalGames;

  /// Heading of the over/under lines on the number of sets played.
  ///
  /// In en, this message translates to:
  /// **'Total sets'**
  String get polyLineTotalSets;

  /// Heading of the over/under lines on the number of kills in an esports game.
  ///
  /// In en, this message translates to:
  /// **'Total kills'**
  String get polyLineTotalKills;

  /// Heading of the over/under lines on the number of rounds in a map.
  ///
  /// In en, this message translates to:
  /// **'Total rounds'**
  String get polyLineTotalRounds;

  /// Heading of the over/under lines on how long an esports game lasts.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get polyLineDuration;

  /// Heading of the over/under lines on one team's own score.
  ///
  /// In en, this message translates to:
  /// **'Team totals'**
  String get polyLineTeamTotals;

  /// Heading of the lines on one player's numbers (points, rebounds).
  ///
  /// In en, this message translates to:
  /// **'Players'**
  String get polyLinePlayers;

  /// Collapsed group at the foot of a game's More markets: lines nobody has traded yet. {count} is how many.
  ///
  /// In en, this message translates to:
  /// **'Not trading yet · {count}'**
  String polyLinesNotTrading(int count);

  /// Collapsed group at the foot of a game's More markets: lines already decided (over 99% or under 1%). {count} is how many.
  ///
  /// In en, this message translates to:
  /// **'Settled · {count}'**
  String polyLinesSettled(int count);

  /// The Over side of an over/under line, on its button.
  ///
  /// In en, this message translates to:
  /// **'Over'**
  String get polySideOver;

  /// The Under side of an over/under line, on its button.
  ///
  /// In en, this message translates to:
  /// **'Under'**
  String get polySideUnder;

  /// The Dollars Send recipient step's Send an investment or prediction card: the line under the title, what the person does next (the market search, then the side, then the amount).
  ///
  /// In en, this message translates to:
  /// **'Pick a market, side and amount'**
  String get sendPickCardSub;

  /// The floating bar on Send this prediction's last step: creates the prediction's link.
  ///
  /// In en, this message translates to:
  /// **'Send prediction'**
  String get sendPredictionCta;

  /// As sendPredictionCta, for an investment.
  ///
  /// In en, this message translates to:
  /// **'Send investment'**
  String get sendInvestmentCta;

  /// Send this prediction's last step: the subject of sendPickGets before a name is typed.
  ///
  /// In en, this message translates to:
  /// **'Your friend'**
  String get sendPickYourFriend;

  /// Send this prediction's last step, under the card: what the friend gets. {who} is the typed first name or sendPickYourFriend, {amount} a formatted amount ('$5'), {market} the market's title, {side} the side, with its chance (sendPickSideAtChance) on a prediction. Never 'bet'.
  ///
  /// In en, this message translates to:
  /// **'{who} gets {amount} on {market} — {side}'**
  String sendPickGets(String who, String amount, String market, String side);

  /// The side with its chance in sendPickGets, e.g. 'Yes at 62%'.
  ///
  /// In en, this message translates to:
  /// **'{side} at {chance}'**
  String sendPickSideAtChance(String side, String chance);

  /// Send this prediction's last step: the subtitle saying the friend claims the money, then places the prediction with one tap.
  ///
  /// In en, this message translates to:
  /// **'They claim it, then place it with one tap'**
  String get sendPickHowItWorks;

  /// Prediction share card sent with money: the small caps line at the top (drawn uppercase), 'A PREDICTION FOR YOU'.
  ///
  /// In en, this message translates to:
  /// **'A prediction for you'**
  String get shareCardPredictionForYou;

  /// As shareCardPredictionForYou with the recipient's first name: 'ANA, A PREDICTION FOR YOU'.
  ///
  /// In en, this message translates to:
  /// **'{name}, a prediction for you'**
  String shareCardPredictionForNamed(String name);

  /// Toast when the slip's round Sal send button is tapped with no amount typed.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount to send'**
  String get slipShareEnterAmount;

  /// Toast when the slip's send button is tapped under the market's minimum. {amount} is the minimum, formatted.
  ///
  /// In en, this message translates to:
  /// **'Enter at least {amount} to send'**
  String slipShareMinimum(String amount);

  /// Toast when the slip's send button is tapped on No for one candidate: a link can only carry Yes on a candidate. {outcome} is the candidate.
  ///
  /// In en, this message translates to:
  /// **'Only Yes on {outcome} can be sent. Switch to Yes to send it.'**
  String slipShareYesOnly(String outcome);

  /// Subtitle of Send's market search for sending a prediction: open a market, pick the side and amount on its slip, then tap the round Sal button.
  ///
  /// In en, this message translates to:
  /// **'Find a market, pick a side and amount, then tap Sal to send it'**
  String get sendPickMarketHow;

  /// A slip's primary in send mode (opened from Send: Dollars Send's 'Send a prediction or investment'): sends this pick to a friend, never places it. {amount} is the dollars sent ('$50'), {side} the side ('Yes', 'Gen.G', 'Short AMD'). Never 'bet'.
  ///
  /// In en, this message translates to:
  /// **'Send {amount} · {side}'**
  String slipSendCta(String amount, String side);

  /// A slip's disabled primary in send mode on No for one candidate: a link can only carry Yes on a candidate. {outcome} is the candidate.
  ///
  /// In en, this message translates to:
  /// **'Only Yes on {outcome} can be sent'**
  String slipSendYesOnly(String outcome);

  /// The small chip at the top of a market page and slip in send mode when no contact was picked yet: the pick goes to a friend.
  ///
  /// In en, this message translates to:
  /// **'Sending to a friend'**
  String get sendPickChipFriend;

  /// The search line's hint on the search sheet in send mode (Send's 'A prediction or investment'), under the sheet's title 'Pick a gift for Ana'.
  ///
  /// In en, this message translates to:
  /// **'Search predictions and investments'**
  String get sendPickSearchHint;

  /// The big title of the search sheet in send mode when no contact was picked: the sender is choosing a prediction or an investment to send someone as a gift. Friendly and plain; never a word for betting or gambling.
  ///
  /// In en, this message translates to:
  /// **'Pick a gift'**
  String get sendPickSheetTitle;

  /// The big title of the search sheet in send mode once Send picked a contact: the sender is choosing a prediction or an investment to send {name} as a gift ('Pick a gift for Ana'). Friendly and plain; never a word for betting or gambling. Keep {name} uninflected (use '... recipient: {name}' where the language would inflect it).
  ///
  /// In en, this message translates to:
  /// **'Pick a gift for {name}'**
  String sendPickSheetTitleNamed(String name);

  /// The send-mode chip at the top of a market page and slip once Send picked a contact: who the sender is buying the pick for, seen by the SENDER ('For Ana'). Not the card's 'Ana, for you'. Keep {name} uninflected (use 'Recipient: {name}' where the language would inflect it).
  ///
  /// In en, this message translates to:
  /// **'For {name}'**
  String sendPickChipForNamed(String name);

  /// A trade pill of a market page in send mode (opened from Send's 'Send a prediction or investment'): opens the slip that sends this side to a friend, never places it. {side} is the pill's own word ('Yes', 'No', 'Gen.G', 'Long', 'Short'); its live chance follows after it. Short. Never 'bet'.
  ///
  /// In en, this message translates to:
  /// **'Send {side}'**
  String sendPickTradeSide(String side);

  /// The floating bar's first line on an event page of several outcomes in send mode (opened from Send): pick one of the outcomes listed to send it to a friend. Short. Never 'bet'.
  ///
  /// In en, this message translates to:
  /// **'Pick an outcome'**
  String get sendPickBarPickOutcome;

  /// The floating bar's second line on an event page in send mode, under 'Pick an outcome': the sender is buying this prediction for the contact picked on Send. {name} is a first name; keep it uninflected.
  ///
  /// In en, this message translates to:
  /// **'You\'re buying it for {name}'**
  String sendPickBarBuyingFor(String name);

  /// The floating bar's second line on an event page in send mode, under 'Pick an outcome', when no contact was picked yet: the sender is buying this prediction for a friend.
  ///
  /// In en, this message translates to:
  /// **'You\'re buying it for your friend'**
  String get sendPickBarBuyingForFriend;

  /// Invite share card: the small caps line at the top.
  ///
  /// In en, this message translates to:
  /// **'You\'re invited'**
  String get inviteCardCaps;

  /// Invite share card: the big figure, what a friend gets off (discount is e.g. 20%). Short: it's the hero number.
  ///
  /// In en, this message translates to:
  /// **'{discount} off'**
  String inviteCardDiscount(String discount);

  /// Invite share card: the line under the big figure, saying the discount is on Kute fees.
  ///
  /// In en, this message translates to:
  /// **'Kute fees'**
  String get inviteCardFees;

  /// Invite share card without a discount: the line in place of the figure.
  ///
  /// In en, this message translates to:
  /// **'Join me on Kute'**
  String get inviteCardJoin;

  /// Invite share card: the quiet line over the footer, where the sharer's code is shown.
  ///
  /// In en, this message translates to:
  /// **'Use my code when you join'**
  String get inviteCardUseCode;

  /// Invite share card: one short deadpan line on the card, PG, never a promise of profit.
  ///
  /// In en, this message translates to:
  /// **'I brought you here. You\'re welcome.'**
  String get shareEdgeInviteWelcome;

  /// Invite share card: one short deadpan line on the card, PG, never a promise of profit.
  ///
  /// In en, this message translates to:
  /// **'Your group chat needed this.'**
  String get shareEdgeInviteGroupChat;

  /// Invite share card: one short deadpan line on the card, PG, never a promise of profit.
  ///
  /// In en, this message translates to:
  /// **'You\'ve been referred. Act surprised.'**
  String get shareEdgeInviteSurprised;

  /// Invite share card: one short deadpan line on the card, PG, never a promise of profit.
  ///
  /// In en, this message translates to:
  /// **'Don\'t make me ask twice.'**
  String get shareEdgeInviteTwice;

  /// Invite share card: one short deadpan line on the card, PG, never a promise of profit.
  ///
  /// In en, this message translates to:
  /// **'Not a chain letter. Slightly better.'**
  String get shareEdgeInviteChainLetter;

  /// Invite share card: one short deadpan line on the card, PG, never a promise of profit.
  ///
  /// In en, this message translates to:
  /// **'I get a cut. You get a discount. Everyone\'s fine.'**
  String get shareEdgeInviteCut;

  /// Invite share card: one short deadpan line on the card, PG, never a promise of profit.
  ///
  /// In en, this message translates to:
  /// **'Lower fees. Same number of opinions.'**
  String get shareEdgeInviteFees;

  /// Invite share card: one short deadpan line on the card, PG, never a promise of profit.
  ///
  /// In en, this message translates to:
  /// **'The discount is real. The dog is unbothered.'**
  String get shareEdgeInviteDog;

  /// The Sal bar on the Bitcoin home's Goals tab and on the Levels sheet: opens the share card of the person's level.
  ///
  /// In en, this message translates to:
  /// **'Share my level'**
  String get balanceGoalShareMyLevel;

  /// Level share card: the small caps line at the top.
  ///
  /// In en, this message translates to:
  /// **'My level'**
  String get goalCardCaps;

  /// Level share card: one short deadpan line on the card, PG, never a promise of profit, never a figure.
  ///
  /// In en, this message translates to:
  /// **'Not a flex. Just a level.'**
  String get shareEdgeGoalNotFlex;

  /// Level share card: one short deadpan line on the card, PG, never a promise of profit, never a figure.
  ///
  /// In en, this message translates to:
  /// **'Sal checked. Still unimpressed.'**
  String get shareEdgeGoalUnimpressed;

  /// Level share card: one short deadpan line on the card, PG, never a promise of profit, never a figure.
  ///
  /// In en, this message translates to:
  /// **'One level at a time. No rush.'**
  String get shareEdgeGoalNoRush;

  /// Level share card: one short deadpan line on the card, PG, never a promise of profit, never a figure.
  ///
  /// In en, this message translates to:
  /// **'Nobody asked. Sharing anyway.'**
  String get shareEdgeGoalNobodyAsked;

  /// Level share card: one short deadpan line on the card, PG, never a promise of profit, never a figure.
  ///
  /// In en, this message translates to:
  /// **'Sal says it\'s nothing. Sal says that a lot.'**
  String get shareEdgeGoalSaysNothing;

  /// Level share card: one short deadpan line on the card, PG, never a promise of profit, never a figure.
  ///
  /// In en, this message translates to:
  /// **'Slow climb. On purpose.'**
  String get shareEdgeGoalOnPurpose;

  /// Level share card: one short deadpan line on the card, PG, never a promise of profit, never a figure.
  ///
  /// In en, this message translates to:
  /// **'No trophy. Just a dog and a level.'**
  String get shareEdgeGoalNoTrophy;

  /// Level share card: one short deadpan line on the card, PG, never a promise of profit, never a figure.
  ///
  /// In en, this message translates to:
  /// **'Your turn. Sal will wait.'**
  String get shareEdgeGoalYourTurn;

  /// No description provided for @receiveArrivesAsBitcoin.
  ///
  /// In en, this message translates to:
  /// **'Arrives as bitcoin'**
  String get receiveArrivesAsBitcoin;

  /// No description provided for @sendEmailNoLightning.
  ///
  /// In en, this message translates to:
  /// **'Email, no Lightning address'**
  String get sendEmailNoLightning;

  /// No description provided for @barNeedLightningAddress.
  ///
  /// In en, this message translates to:
  /// **'No Lightning address'**
  String get barNeedLightningAddress;

  /// Title of the Android progress notification while a Predictions order is being placed in the background (lib/services/platform/order_activity.dart). Never the amount, never an id.
  ///
  /// In en, this message translates to:
  /// **'Placing your prediction'**
  String get orderNoticePlacingPrediction;

  /// Title of the Android progress notification while an Investing order is being placed in the background. Never the amount, never an id.
  ///
  /// In en, this message translates to:
  /// **'Placing your order'**
  String get orderNoticePlacingOrder;

  /// Progress notification line: the funding move has not landed at the venue yet.
  ///
  /// In en, this message translates to:
  /// **'Waiting for your money to arrive'**
  String get orderNoticeWaitingMoney;

  /// Progress notification line: dollars are being converted for the venue (USDC.e to pUSD, Bitcoin to Dollars).
  ///
  /// In en, this message translates to:
  /// **'Converting your dollars'**
  String get orderNoticeConverting;

  /// Progress notification line: a one-time venue account setup or an allowance is being set.
  ///
  /// In en, this message translates to:
  /// **'Setting up your account'**
  String get orderNoticeSettingUp;

  /// Progress notification line: the order itself is being sent to the venue.
  ///
  /// In en, this message translates to:
  /// **'Sending your order'**
  String get orderNoticeSending;

  /// Progress notification line: the venue has the order and its answer is being confirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirming with the venue'**
  String get orderNoticeConfirming;

  /// Title of the result notification (Android and iOS) when a prediction placed while the app was in the background went through. The body is the market as shown on the slip.
  ///
  /// In en, this message translates to:
  /// **'Prediction placed'**
  String get orderNoticePredictionPlaced;

  /// Title of the result notification when an Investing order placed while the app was in the background went through. The body is the market label.
  ///
  /// In en, this message translates to:
  /// **'Order placed'**
  String get orderNoticeOrderPlaced;

  /// Title of the result notification when a prediction placed in the background failed.
  ///
  /// In en, this message translates to:
  /// **'Prediction not placed'**
  String get orderNoticePredictionNotPlaced;

  /// Title of the result notification when an Investing order placed in the background failed.
  ///
  /// In en, this message translates to:
  /// **'Order not placed'**
  String get orderNoticeOrderNotPlaced;

  /// Title of the result notification when the venue took an order but its answer never came; the app keeps checking and never says it failed.
  ///
  /// In en, this message translates to:
  /// **'Not confirmed yet'**
  String get orderNoticeNotConfirmed;

  /// Body of a failed or unconfirmed result notification: the slip in the app has the detail.
  ///
  /// In en, this message translates to:
  /// **'Open Kute to see what happened.'**
  String get orderNoticeOpenToSee;

  /// Android notification channel name (Settings > Notifications) for the quiet progress notification of an order being placed.
  ///
  /// In en, this message translates to:
  /// **'Orders being placed'**
  String get orderNoticeProgressChannel;

  /// Android notification channel description for the progress notification.
  ///
  /// In en, this message translates to:
  /// **'The progress of a prediction or order while Kute is in the background.'**
  String get orderNoticeProgressChannelDescription;

  /// Android notification channel name for the result notification of an order placed in the background.
  ///
  /// In en, this message translates to:
  /// **'Order results'**
  String get orderNoticeResultChannel;

  /// Android notification channel description for the result notification.
  ///
  /// In en, this message translates to:
  /// **'Whether a prediction or order placed while Kute was in the background went through.'**
  String get orderNoticeResultChannelDescription;

  /// Predictions › Instant: the crypto rounds (BTC up or down every 5 minutes and so on), a Predictions category on the Dollars home. The category's name as the pill reads it ('Predictions · Instant') and on the half-width card of the Predictions sheet and the Sal grid's tile: one short word or two.
  ///
  /// In en, this message translates to:
  /// **'Instant'**
  String get predictionsInstant;

  /// Predictions sheet, the one line under the name of the '5 minute markets' card beside Trending: the round lengths the page runs, separated by middle dots (space, middle dot, space). It wraps at the dots on a half-width card; keep it short.
  ///
  /// In en, this message translates to:
  /// **'5 min · 15 min · 1 hour · 4 hours'**
  String get categoryInstantLengths;

  /// Predictions sheet, the name of the half-width card beside Trending that opens Predictions › Crypto › 5 Min, the live crypto rounds (BTC up or down every 5 minutes). Sentence case; it may wrap to two lines, keep it short.
  ///
  /// In en, this message translates to:
  /// **'5 minute markets'**
  String get categoryFiveMinuteMarkets;

  /// On the live crypto round card's strip of rounds (Predictions › Crypto › 5 Min and the round's own sheet, under the chart), the round in play with its time left, e.g. 'Now · 1:49'.
  ///
  /// In en, this message translates to:
  /// **'Now · {time}'**
  String predictRoundNow(String time);

  /// On the live crypto round card (Predictions › Crypto › 5 Min and the round's own sheet), on the line over the Up and Down buttons, after the start time of a round that cannot be picked yet because Polymarket shows no real prices for it, e.g. '7:25 · No prices yet'; also read out after that round's pill. Short.
  ///
  /// In en, this message translates to:
  /// **'No prices yet'**
  String get predictRoundNoPricesYet;

  /// Quick amount chip under the Up and Down buttons of the live crypto round card (Predictions › Crypto › 5 Min, 15 Min, 1 Hour, 4 Hours): the stake and what it pays if the side wins at the odds shown, e.g. '$5 · win $12'. A tap opens the bet slip with that stake filled in. Very short: three sit side by side.
  ///
  /// In en, this message translates to:
  /// **'{amount} · win {payout}'**
  String predictQuickWin(String amount, String payout);

  /// Title of the Instant card (Predictions › Instant on the Dollars home), e.g. 'BTC up or down · 15m'. asset is a ticker, length the round length written short (5m, 15m, 1h, 4h).
  ///
  /// In en, this message translates to:
  /// **'{asset} up or down · {length}'**
  String predictUpOrDownLength(String asset, String length);

  /// Standing orders: the state after the accept while the money moves and the prediction is posted (the slip has closed).
  ///
  /// In en, this message translates to:
  /// **'Placing your prediction'**
  String get standingPlacingPrediction;

  /// No description provided for @standingPlacingOrder.
  ///
  /// In en, this message translates to:
  /// **'Placing your order'**
  String get standingPlacingOrder;

  /// Standing orders: Sal's toast at the top once the person leaves the locked Investing ticket while the order is still on its way (no spinner, no Cancel; closable).
  ///
  /// In en, this message translates to:
  /// **'Placing your investment'**
  String get standingPlacingInvestment;

  /// No description provided for @standingPredictionPlaced.
  ///
  /// In en, this message translates to:
  /// **'Prediction placed'**
  String get standingPredictionPlaced;

  /// No description provided for @standingOrderPlaced.
  ///
  /// In en, this message translates to:
  /// **'Order placed'**
  String get standingOrderPlaced;

  /// Standing orders: honest failure copy; the money moved to the venue and stays there, available.
  ///
  /// In en, this message translates to:
  /// **'Your prediction wasn\'t placed. The money is in Predictions, available.'**
  String get standingPredictionFailed;

  /// No description provided for @standingOrderFailed.
  ///
  /// In en, this message translates to:
  /// **'Your order wasn\'t placed. The money is in Investing, available.'**
  String get standingOrderFailed;

  /// No description provided for @standingPredictionCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled. The money stays in Predictions, available.'**
  String get standingPredictionCancelled;

  /// No description provided for @standingOrderCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled. The money stays in Investing, available.'**
  String get standingOrderCancelled;

  /// Standing order (a prediction whose money moved while the book moved past the approved worst price): Sal's notice with the price now, e.g. 81%; a tap opens the slip at it.
  ///
  /// In en, this message translates to:
  /// **'Price moved to {price}. Tap to place at the new price.'**
  String standingPriceMoved(String price);

  /// Overview card line for a prediction or order on its way to the venue, from the accept (its money still moving included) until it fills. Short.
  ///
  /// In en, this message translates to:
  /// **'Placing'**
  String get standingStagePlacing;

  /// Overview card line for a prediction or order stopped because the price moved past what was approved; it waits for the person. Short.
  ///
  /// In en, this message translates to:
  /// **'Needs your approval'**
  String get standingStageApproval;

  /// Activity row and receipt title for the daily reward paid on the Dollars balance (the person's dollar balance); the reward arrives as bitcoin in the Bitcoin activity. "Yield" is the interest or return paid on a balance, not a crop or giving way. Use this language's existing word for the Dollars balance. Short: one line on a 375 pt phone.
  ///
  /// In en, this message translates to:
  /// **'Dollars yield'**
  String get activityDollarsYield;

  /// Hint line under the Advanced chart while a drawing with more than two points is placed (a parallel channel): {current} is the point the next tap puts down, {total} how many the drawing has. Short, one line.
  ///
  /// In en, this message translates to:
  /// **'Point {current} of {total}: tap the chart.'**
  String chartHintPointOf(int current, int total);

  /// Hint line under the Advanced chart while a free-form drawing (any number of points) is placed and has enough points: a second tap on the last point finishes it. Short, one line.
  ///
  /// In en, this message translates to:
  /// **'Tap the last point again to finish.'**
  String get chartHintFinishShape;

  /// Advanced chart tool rail: the name of the group of channel drawings (parallel channel), shown as the title of its tool list. Short.
  ///
  /// In en, this message translates to:
  /// **'Channels'**
  String get chartToolGroupChannels;

  /// Advanced chart tool rail: the name of the group of Fibonacci drawing tools (retracement and, later, its relatives). Keep "Fibonacci" as traders in this language write it. Short.
  ///
  /// In en, this message translates to:
  /// **'Fibonacci'**
  String get chartToolGroupFibonacci;

  /// Advanced chart tool rail: the name of the group holding the long and short position drawings and the measuring tools (price range, date range, measure). These are drawings only, no order is placed. Short.
  ///
  /// In en, this message translates to:
  /// **'Positions and measure'**
  String get chartToolGroupPositionsMeasure;

  /// Screen-reader action on a tool group button of the Advanced chart rail: opens the list of every tool in that group. {group} is the group name, e.g. "Lines".
  ///
  /// In en, this message translates to:
  /// **'All {group} tools'**
  String chartToolGroupShowAll(String group);

  /// A drawing's settings sheet on the Advanced chart: the row that sets how thick its lines are (1 to 4). Short.
  ///
  /// In en, this message translates to:
  /// **'Line width'**
  String get chartLineWidth;

  /// A drawing's settings sheet on the Advanced chart: the row that sets how opaque a filled shape's inside is, shown as a percentage. Short, one word if possible.
  ///
  /// In en, this message translates to:
  /// **'Fill'**
  String get chartFillOpacity;

  /// A drawing's settings sheet on the Advanced chart: the switch that shows or hides the figures the drawing writes on the chart (ranges, levels, a position's target and stop). Short.
  ///
  /// In en, this message translates to:
  /// **'Labels'**
  String get chartDrawingLabels;

  /// A note's settings sheet on the Advanced chart: the row that sets the size of the note's text. Short.
  ///
  /// In en, this message translates to:
  /// **'Text size'**
  String get chartTextSize;

  /// A Fibonacci retracement's settings sheet on the Advanced chart: the title over its list of levels (23.6%, 38.2%, 61.8% …), each switched on or off. Short.
  ///
  /// In en, this message translates to:
  /// **'Levels'**
  String get chartFibLevels;

  /// Label on a long or short position drawing on the Advanced chart (a drawing only, no order): the take-profit level and its move from the entry, e.g. "Target 68,000  +3.03%". Keep it short; two spaces before {change}.
  ///
  /// In en, this message translates to:
  /// **'Target {price}  {change}'**
  String chartPositionTarget(String price, String change);

  /// Label on a long or short position drawing on the Advanced chart (a drawing only, no order): the stop-loss level and its move from the entry, e.g. "Stop 64,000  −3.03%". Use the word traders use for a stop-loss. Short.
  ///
  /// In en, this message translates to:
  /// **'Stop {price}  {change}'**
  String chartPositionStop(String price, String change);

  /// Label at the entry of a long position drawing on the Advanced chart (a drawing only, no order, no leverage): the entry price and the reward-to-risk ratio, e.g. "Long 66,000 · R/R 2.00". Keep "Long" as traders in this language say it; R/R is the usual short form of risk/reward. Short.
  ///
  /// In en, this message translates to:
  /// **'Long {price} · R/R {ratio}'**
  String chartPositionLong(String price, String ratio);

  /// Label at the entry of a short position drawing on the Advanced chart (a drawing only, no order, no leverage): the entry price and the reward-to-risk ratio, e.g. "Short 66,000 · R/R 2.00". Keep "Short" as traders in this language say it. Short.
  ///
  /// In en, this message translates to:
  /// **'Short {price} · R/R {ratio}'**
  String chartPositionShort(String price, String ratio);

  /// Label on a date range or measure drawing on the Advanced chart: how many candles (bars) it spans and how long that is, e.g. "24 bars · 1d". {duration} is already formatted (e.g. "1d 4h"). Use the word traders use for one candle of a chart.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 bar} other{{count} bars}} · {duration}'**
  String chartRangeBars(int count, String duration);

  /// No description provided for @hlAdvTpNotPlaced.
  ///
  /// In en, this message translates to:
  /// **'The take-profit was not placed.'**
  String get hlAdvTpNotPlaced;

  /// No description provided for @hlAdvSlNotPlaced.
  ///
  /// In en, this message translates to:
  /// **'The stop-loss was not placed.'**
  String get hlAdvSlNotPlaced;

  /// No description provided for @hlAdvTpSlNotPlaced.
  ///
  /// In en, this message translates to:
  /// **'The take-profit and stop-loss were not placed.'**
  String get hlAdvTpSlNotPlaced;

  /// No description provided for @hlAdvScaleLegsPlaced.
  ///
  /// In en, this message translates to:
  /// **'Only {placed} of {total} orders were placed.'**
  String hlAdvScaleLegsPlaced(int placed, int total);

  /// No description provided for @hlAdvPartlyFilled.
  ///
  /// In en, this message translates to:
  /// **'Order partly filled'**
  String get hlAdvPartlyFilled;

  /// No description provided for @hlAdvStillOpen.
  ///
  /// In en, this message translates to:
  /// **'Still open'**
  String get hlAdvStillOpen;

  /// No description provided for @hlAdvRestStillOpen.
  ///
  /// In en, this message translates to:
  /// **'The rest of the order is still open.'**
  String get hlAdvRestStillOpen;

  /// No description provided for @hlAdvTwapMinimum.
  ///
  /// In en, this message translates to:
  /// **'A TWAP order needs at least {amount}.'**
  String hlAdvTwapMinimum(String amount);

  /// No description provided for @hlAdvTwapRunning.
  ///
  /// In en, this message translates to:
  /// **'Your TWAP order is running for {minutes} min.'**
  String hlAdvTwapRunning(int minutes);

  /// No description provided for @hlAdvScaleCountRange.
  ///
  /// In en, this message translates to:
  /// **'Scale takes {min} to {max} orders.'**
  String hlAdvScaleCountRange(int min, int max);

  /// No description provided for @hlAdvScaleSamePrice.
  ///
  /// In en, this message translates to:
  /// **'Start and end prices must differ.'**
  String get hlAdvScaleSamePrice;

  /// No description provided for @hlAdvScaleBelowPrice.
  ///
  /// In en, this message translates to:
  /// **'Both prices must be below the current price.'**
  String get hlAdvScaleBelowPrice;

  /// No description provided for @hlAdvScaleAbovePrice.
  ///
  /// In en, this message translates to:
  /// **'Both prices must be above the current price.'**
  String get hlAdvScaleAbovePrice;

  /// No description provided for @hlAdvSlPastLiquidation.
  ///
  /// In en, this message translates to:
  /// **'This stop-loss is past the estimated liquidation price, so the position could be liquidated first.'**
  String get hlAdvSlPastLiquidation;

  /// No description provided for @hlAdvTrailingNotApproved.
  ///
  /// In en, this message translates to:
  /// **'The order filled, but the trailing stop was not placed because it was not approved.'**
  String get hlAdvTrailingNotApproved;

  /// Web home notice offering the iPhone / Android app.
  ///
  /// In en, this message translates to:
  /// **'Get the Kute app'**
  String get getAppBannerTitle;

  /// No description provided for @getAppBannerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Available for iPhone and Android'**
  String get getAppBannerSubtitle;

  /// Advanced chart tool rail button: shows or hides the horizontal price lines and their labels on the right.
  ///
  /// In en, this message translates to:
  /// **'Price scale'**
  String get chartPriceScale;

  /// Shown on a shared market's wallet step when the page is open inside another app's browser (Instagram, Telegram, X ...) on an iPhone or Mac: passkeys and storage may not work there. Says to open it in Safari. Never mentions a VPN.
  ///
  /// In en, this message translates to:
  /// **'This page is open inside another app. For Face ID and to keep your wallet, open it in Safari.'**
  String get shareOpenInBrowserSafari;

  /// The same line for Android and other browsers: open it in Chrome.
  ///
  /// In en, this message translates to:
  /// **'This page is open inside another app. To use a passkey and keep your wallet, open it in Chrome.'**
  String get shareOpenInBrowserChrome;

  /// The short notice on a shared market's web page in a phone browser, for someone who already has the Kute app.
  ///
  /// In en, this message translates to:
  /// **'Have the Kute app? Open this there.'**
  String get shareOpenInAppBody;

  /// The notice's button: opens the Kute app (or its store page).
  ///
  /// In en, this message translates to:
  /// **'Open in the app'**
  String get shareOpenInApp;

  /// Close receipt on a Ledger whole-position close: its protective orders were not cancelled, since every cancel needs a Ledger signature.
  ///
  /// In en, this message translates to:
  /// **'Closing on a Ledger does not cancel the position\'s stop and take-profit orders: each cancel needs your Ledger. Cancel them in Orders so they cannot close a new position.'**
  String get hlLeftLedgerStopsOpen;

  /// Max choice sheet row: fill the largest amount the order can use from money already in dollars, with no Bitcoin swapped.
  ///
  /// In en, this message translates to:
  /// **'Dollars'**
  String get maxChoiceDollars;

  /// Max choice sheet row: fill the largest amount the whole wallet allows, Bitcoin included (swapped to dollars for the order).
  ///
  /// In en, this message translates to:
  /// **'Dollars and Bitcoin'**
  String get maxChoiceWallet;

  /// Quiet second line under the 'Dollars and Bitcoin' row of the Max choice sheet.
  ///
  /// In en, this message translates to:
  /// **'Your Bitcoin is swapped to dollars for this order.'**
  String get maxChoiceWalletNote;

  /// Title of the sheet offering the one wallet found on the passkey (start screen or Create account).
  ///
  /// In en, this message translates to:
  /// **'We found your wallet'**
  String get passkeyFoundTitleOne;

  /// Title of the sheet offering the several wallets found on the passkey.
  ///
  /// In en, this message translates to:
  /// **'We found your wallets'**
  String get passkeyFoundTitleMany;

  /// One-line body of the found-wallet sheet, one wallet. {method} is the device unlock name (Face ID, Touch ID, fingerprint).
  ///
  /// In en, this message translates to:
  /// **'It is saved with your {method}. Restore it, or create a new wallet.'**
  String passkeyFoundBodyOne(String method);

  /// One-line body of the found-wallets sheet, several wallets. {method} is the device unlock name (Face ID, Touch ID, fingerprint).
  ///
  /// In en, this message translates to:
  /// **'They are saved with your {method}. Restore one, or create a new wallet.'**
  String passkeyFoundBodyMany(String method);

  /// Primary button of the found-wallet sheet: restore the found wallet.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get passkeyFoundRestore;

  /// Secondary button of the found-wallet sheet: create a new wallet on the same passkey instead.
  ///
  /// In en, this message translates to:
  /// **'Create a new wallet'**
  String get passkeyFoundCreateNew;

  /// Quiet text action on the found-wallet sheet (phones): look for wallets on the older passkey home too.
  ///
  /// In en, this message translates to:
  /// **'Find older wallets'**
  String get passkeyFoundFindOlder;

  /// Quiet text action on the found-wallet sheet (phones): look for wallets on the newer passkey home too.
  ///
  /// In en, this message translates to:
  /// **'Find newer wallets'**
  String get passkeyFoundFindNewer;

  /// Title of the web confirmation after a passkey with no wallet answered at Create account.
  ///
  /// In en, this message translates to:
  /// **'Create your wallet'**
  String get passkeyReadyTitle;

  /// Web confirmation body: the passkey answered and holds no wallet; Continue creates the wallet on it. {method} is the unlock name (Face ID, Touch ID).
  ///
  /// In en, this message translates to:
  /// **'Your {method} is ready. Create your wallet with it?'**
  String passkeyReadyBody(String method);

  /// An order resting at the venue, not filled yet: the status under its amount on a waiting-order card and the order screen, and the small heading over those cards.
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get orderWaiting;

  /// Chip under an Investing position card: the stop loss resting on the position at {price}.
  ///
  /// In en, this message translates to:
  /// **'Stop {price}'**
  String positionCardStopChip(String price);

  /// Chip under an Investing position card: the take profit resting on the position at {price}.
  ///
  /// In en, this message translates to:
  /// **'Take profit {price}'**
  String positionCardTakeProfitChip(String price);

  /// Line on a waiting Predictions limit buy: the side bought and the most it pays per share (cents).
  ///
  /// In en, this message translates to:
  /// **'Buy {outcome} · at {price} or less'**
  String waitingPolyBuyLine(String outcome, String price);

  /// Line on a waiting Predictions limit sell: the side sold and the least it takes per share (cents).
  ///
  /// In en, this message translates to:
  /// **'Sell {outcome} · at {price} or more'**
  String waitingPolySellLine(String outcome, String price);

  /// Quiet line on a waiting Predictions order: the market price now and the order price.
  ///
  /// In en, this message translates to:
  /// **'Now {now} · fills at {price}'**
  String waitingNowFillsAt(String now, String price);

  /// Quiet line on a waiting Predictions order when the market price is not known yet.
  ///
  /// In en, this message translates to:
  /// **'Fills at {price}'**
  String waitingFillsAt(String price);

  /// After the side on a waiting Investing limit buy: "Long · buy at $128.00". Lower case: it follows a dot.
  ///
  /// In en, this message translates to:
  /// **'buy at {price}'**
  String waitingBuyAt(String price);

  /// After the side on a waiting Investing limit sell: "Short · sell at $128.00". Lower case: it follows a dot.
  ///
  /// In en, this message translates to:
  /// **'sell at {price}'**
  String waitingSellAt(String price);

  /// Quiet line on a waiting Investing order: the market price now is {percent} above the order price.
  ///
  /// In en, this message translates to:
  /// **'Now {now} · {percent} above your price'**
  String waitingNowAbove(String now, String percent);

  /// Quiet line on a waiting Investing order: the market price now is {percent} below the order price.
  ///
  /// In en, this message translates to:
  /// **'Now {now} · {percent} below your price'**
  String waitingNowBelow(String now, String percent);

  /// Quiet line on a waiting Investing order: the market price now is the order price.
  ///
  /// In en, this message translates to:
  /// **'Now {now} · at your price'**
  String waitingNowAtPrice(String now);

  /// A running Investing TWAP: how much of its time has passed.
  ///
  /// In en, this message translates to:
  /// **'{percent}% elapsed'**
  String waitingTwapElapsed(String percent);

  /// Order screen tile: the price the waiting order is set at.
  ///
  /// In en, this message translates to:
  /// **'Your price'**
  String get orderScreenYourPrice;

  /// Order screen tile: the market price now.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get orderScreenNow;

  /// Under the Now tile: the market is {percent} above the order price.
  ///
  /// In en, this message translates to:
  /// **'{percent} above'**
  String orderScreenAbove(String percent);

  /// Under the Now tile: the market is {percent} below the order price.
  ///
  /// In en, this message translates to:
  /// **'{percent} below'**
  String orderScreenBelow(String percent);

  /// Order screen tile: what part of the order has already filled.
  ///
  /// In en, this message translates to:
  /// **'Filled so far'**
  String get orderScreenFilledSoFar;

  /// Order screen action card: opens the chart where the order line can be dragged to a new price.
  ///
  /// In en, this message translates to:
  /// **'Change price'**
  String get orderScreenChangePrice;

  /// Under Change price: how the price is changed.
  ///
  /// In en, this message translates to:
  /// **'Drag your price line on the chart'**
  String get orderScreenChangePriceSub;

  /// Order screen bar button: cancels the waiting order.
  ///
  /// In en, this message translates to:
  /// **'Cancel order'**
  String get orderScreenCancel;

  /// Order screen: the order left the venue while the screen was open and it is not known whether it filled or was cancelled.
  ///
  /// In en, this message translates to:
  /// **'No longer waiting'**
  String get orderScreenEnded;

  /// Web, the old address once Kute Money has moved to its new web address: sheet title.
  ///
  /// In en, this message translates to:
  /// **'Kute Money has moved'**
  String get webMovedTitle;

  /// Web, old address, a passkey wallet: where Kute Money is now and how to log in there. address is the new web address (app.kutemoney.com); method is Face ID, Touch ID, Windows Hello or fingerprint.
  ///
  /// In en, this message translates to:
  /// **'Kute Money is now at {address}. Log in there with {method}.'**
  String webMovedBodyPasskey(String address, String method);

  /// Web, old address, a 12-word wallet: where Kute Money is now; write the 12 words down, then log in there with them. address is the new web address.
  ///
  /// In en, this message translates to:
  /// **'Kute Money is now at {address}. Write down your 12 words, then log in there with them.'**
  String webMovedBodyPhrase(String address);

  /// Web, old address: button that opens the new web address in a new tab.
  ///
  /// In en, this message translates to:
  /// **'Open {address}'**
  String webMovedOpen(String address);

  /// Web, passkey creation screen footer under the passkey toggle. A browser on a computer may save the passkey in Google Password Manager, Apple Passwords, another password manager or only in that browser, so no account is named and no device type is promised.
  ///
  /// In en, this message translates to:
  /// **'Your login is saved as a passkey by your browser or password manager. Keep that passkey and you can always sign back in.'**
  String get passkeyChoiceFooterWeb;

  /// Web, restore screen: button that restores a passkey wallet with its passkey. Names no account: in a browser the passkey may be held by any password manager.
  ///
  /// In en, this message translates to:
  /// **'Use your passkey'**
  String get restoreUsePasskeyWeb;

  /// Web, restore screen: shown when a passkey restore fails. Names no account: in a browser the passkey may be held by any password manager.
  ///
  /// In en, this message translates to:
  /// **'Kute couldn\'t restore this wallet with your passkey. Try again.'**
  String get restorePasskeyFailedWeb;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
        'bg',
        'cs',
        'da',
        'de',
        'el',
        'en',
        'es',
        'et',
        'fi',
        'fr',
        'hr',
        'hu',
        'it',
        'ja',
        'lt',
        'lv',
        'nl',
        'pl',
        'pt',
        'ro',
        'sk',
        'sl',
        'sv'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'bg':
      return AppLocalizationsBg();
    case 'cs':
      return AppLocalizationsCs();
    case 'da':
      return AppLocalizationsDa();
    case 'de':
      return AppLocalizationsDe();
    case 'el':
      return AppLocalizationsEl();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'et':
      return AppLocalizationsEt();
    case 'fi':
      return AppLocalizationsFi();
    case 'fr':
      return AppLocalizationsFr();
    case 'hr':
      return AppLocalizationsHr();
    case 'hu':
      return AppLocalizationsHu();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'lt':
      return AppLocalizationsLt();
    case 'lv':
      return AppLocalizationsLv();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'sk':
      return AppLocalizationsSk();
    case 'sl':
      return AppLocalizationsSl();
    case 'sv':
      return AppLocalizationsSv();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
