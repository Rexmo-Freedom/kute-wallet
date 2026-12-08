// lib/screens/usd/usd_send_screen.dart
//
// SENDING THE DOLLAR BALANCE. The same three screens as the bitcoin send
// (`confirm_send.dart`) — Amount, Send to, Review — built from the same
// pieces (`shared/send/send_flow_widgets.dart`), with its own money path.
//
// WHY ITS OWN MONEY PATH. The bitcoin stepper carries one amount for the
// whole flow — `SendTx.amount`, a single `int` of SATOSHIS that the PSBT
// builder and every fee provider read — and roughly sixty of its
// branches answer "which pool is this" with a two-way test. Threading a
// six-decimal token through that would mean either storing a
// satoshi-equivalent converted at the bitcoin price (dollars → sats →
// dollars, on a money path, when the SDK needs the exact base units the
// user typed) or auditing all sixty branches. And its cross-asset path
// spends bitcoin by design — for a dollar send, the single outcome that
// must never happen. So the screens are shared and the dispatch is not.
//
// THE RULE THIS FILE KEEPS: A FAILED DOLLARS SEND MUST NEVER SPEND
// BITCOIN. Four things enforce it, and none of them is a comment:
//
//   1. This file imports no bitcoin dispatcher and no `SendTx`. There is
//      nothing here to fall back TO. Every failure path below ends in
//      `setState(_error = …)` and a screen the user can leave.
//   2. The only money call is `HotSettlement.prepareSpark`, which picks
//      the paying balance from the VERIFIED quote's own source asset —
//      `spark:USDB` here, always — and holds the SDK's reply to an
//      EQUALITY echo on the token identifier. A reply that echoed no
//      token, or another one, throws before anything moves.
//   3. The amount never becomes a satoshi count. It is parsed straight
//      from the typed string into six-decimal base units
//      ([usdBaseUnitsFromTyped]), or read from the SDK's own dollar
//      balance for 100% ([usdDrainBaseUnits]), and stays a `BigInt`
//      through the quote, the echo check and the SDK call.
//   4. The destinations are the dollar row's own outbound routes
//      ([usdSendDestinations]), live-catalog only and filtered by the
//      runtime policy exactly as the coin sheet filters them. The
//      recipient picks among those; nothing it pastes can open another
//      route. Spark recipients are not offered for now.
//
// THE COIN COMES FIRST (founder decision, 14 October 2026). Send to opens
// on the coin grid — what the recipient gets, asset first and network
// second, the same set the coin sheet offers — and nothing else is there
// until one is picked: no address field, no Paste, no Scan, no recents.
// The pick then stays on every step as one chip (coin · network) that
// reopens the picker. The address is checked against THAT network only:
// a pasted or scanned address for another one is refused with the
// existing invalid-address words, never used to move the destination.
// Changing the coin keeps an address the new network still accepts and
// clears one it does not. A payment request handed over on open
// ([UsdSendScreen.initialRecipient]) that names its own network
// (`ethereum:…@chainId`, `tron:…`, `solana:…`) preselects that coin and
// fills the field; one that names none waits for the pick.
//
// The user never sees the token's internal spelling: every label here
// says Dollars, USD or $.

import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import 'package:kute/screens/shared/send/send_branta_payee.dart'
    show SendVerifiedByBranta;
import 'package:kute/screens/shared/send/send_destination_analytics.dart';
import 'package:kute/models/advisor_context.dart';
import 'package:kute/screens/shared/kute_bar_context.dart';
import 'package:kute/handlers/response_handlers.dart' show Result;
import 'package:kute/helpers/auth_grant.dart';
import 'package:kute/helpers/orchestra_router.dart'
    show orchestraAmountToDouble;
import 'package:kute/helpers/require_fresh_auth.dart';
import 'package:kute/helpers/scanned_address.dart';
import 'package:kute/helpers/venue_intents.dart' show OrchestraGrants;
import 'package:kute/config/feature_flags.dart' show socialSendEnabled;
import 'package:kute/l10n/l10n.dart';
import 'package:kute/models/orchestra_model.dart' show OrchestraEstimate;
import 'package:kute/models/orchestra_routes_model.dart'
    show OrchestraReceiveOption, OrchestraRoutesCatalog, RouteKey;
import 'package:kute/models/settlement_operation.dart'
    show SettlementAccountKind, SettlementFlow;
import 'package:kute/models/swap_order_model.dart';
import 'package:kute/providers/asset_icon_provider.dart'
    show AssetIcon, kInvestmentsIcon;
import 'package:kute/providers/breez_config_provider.dart'
    show breezSDKProvider;
import 'package:kute/providers/orchestra_supported_routes_provider.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/providers/spark_address_provider.dart';
import 'package:kute/providers/swap_orders_provider.dart';
import 'package:kute/providers/transactions_provider.dart';
import 'package:kute/providers/usd_account_provider.dart'
    show usdBalanceProvider, usdDrainBaseUnits;
import 'package:kute/providers/wallet_scoped_bitcoin_config_provider.dart'
    show pickSpendingWallet;
import 'package:kute/screens/shared/kute_motion.dart' show StepsReveal;
import 'package:kute/screens/shared/amount_keypad_panel.dart'
    show AmountKeypad;
import 'package:kute/screens/shared/app_bottom_sheet.dart';
import 'package:kute/screens/shared/asset_network_picker.dart';
import 'package:kute/screens/shared/coin_asset_grid.dart';
import 'package:kute/screens/shared/kute_back_button.dart';
import 'package:kute/screens/shared/kute_success_overlay.dart';
import 'package:kute/screens/shared/transaction_modal.dart'
    show PaymentTransactionOverlay;
import 'package:kute/screens/shared/rubber_band_progress.dart';
import 'package:kute/screens/shared/kute_action_cards.dart'
    show KuteActionCardIcon, kKuteActionCardVisualSize;
import 'package:kute/screens/shared/send/send_contacts_list.dart'
    show SendBrantaPayeeVisual, SendReviewRoute;
import 'package:kute/services/branta/branta_payee_records.dart';
import 'package:kute/services/branta/branta_payee_service.dart';
import 'package:kute/screens/shared/send/send_flow_widgets.dart';
import 'package:kute/screens/shared/send/send_recipient_step.dart';
import 'package:kute/screens/shared/send/send_sheet.dart';
import 'package:kute/screens/shared/stepper/stepper_widgets.dart'
    show SharedStepCta;
import 'package:kute/screens/share/send_pick_market_sheet.dart';
import 'package:kute/screens/share/send_to_anyone_sheet.dart';
import 'package:kute/models/share_link_model.dart' show ShareLinkKind;
import 'package:kute/services/contacts/send_contacts_service.dart'
    show SendContact, sendContactsProvider;
import 'package:kute/models/affiliate_model.dart' show AffiliateService;
import 'package:kute/services/api/orchestra_api.dart' show OrchestraService;
import 'package:kute/services/background_sync_service.dart';
import 'package:kute/services/funding/hot_settlement.dart';
import 'package:kute/services/funding/settlement_runner.dart'
    show SettlementFundingProof, SettlementStopReason, SettlementStopped;
import 'package:kute/services/orchestra/orchestra_capability_requirements.dart'
    show orchestraOptionsOfferedUnderPolicy;
import 'package:kute/services/orchestra/orchestra_fee_amount.dart';
import 'package:kute/services/orchestra/orchestra_quote_guard.dart'
    show OrchestraQuoteRequest, RecipientKind;
import 'package:kute/services/orchestra_routes.dart'
    show
        kOrchestraUsdAssetCode,
        kOrchestraUsdChain,
        orchestraAssetCodeFor;
import 'package:kute/services/orchestra_usd_send_routes.dart';
import 'package:kute/services/one_balance/multi_source_move.dart'
    show MultiSourceMoveStore, multiSourceMovesProvider, trackMultiSourceMoveRetry;
import 'package:kute/screens/shared/move_steps_view.dart'
    show MoveStepsSection;
import 'package:kute/services/one_balance/route_minimums.dart'
    show RouteLimitsFetcher;
import 'package:kute/services/one_balance/venue_cash_source.dart';
import 'package:kute/services/one_balance/investments_spendable.dart'
    show investmentsSpendableProvider, venueCashRefreshProvider;
import 'package:kute/screens/shared/venue_cash_pull_copy.dart';
import 'package:kute/services/polymarket_spark_txs_service.dart';
import 'package:kute/services/runtime_capabilities_service.dart';
import 'package:kute/services/success_feedback.dart'
    show moneyFailureFeedbackAfterBand;
import 'package:kute/services/tracking_service.dart';
import 'package:kute/theme/app_theme.dart';

/// Smallest dollar send, in dollars.
const double _kMinUsd = 1.0;

/// The dollar token's decimals. Pinned, not read from the catalog: this
/// is the unit the SDK is handed, and a catalog that disagreed with the
/// pin makes the route unavailable in the quote gate long before here.
const int _kUsdDecimals = 6;

/// Prices a dollar send on Review: Orchestra's estimate for the dollar
/// balance to [destinationChain]:[destinationAsset], [amount] in the
/// token's base units. Never throws: a refusal comes back as the
/// result's error, with Flashnet's code when it gave one.
typedef UsdSendEstimator = Future<Result<OrchestraEstimate>> Function({
  required String destinationChain,
  required String destinationAsset,
  required String amount,
  String? recipientAddress,
});

/// The estimate Review asks for (a test seam).
final usdSendEstimatorProvider = Provider<UsdSendEstimator>(
  (ref) => ({
    required String destinationChain,
    required String destinationAsset,
    required String amount,
    String? recipientAddress,
  }) =>
      OrchestraService.getEstimate(
        sourceChain: kOrchestraUsdChain,
        sourceAsset: kOrchestraUsdAssetCode,
        destinationChain: destinationChain,
        destinationAsset: destinationAsset,
        amount: amount,
        recipientAddress: recipientAddress,
      ),
);

/// Test seam: stands in for the send's one step-up prompt, whichever
/// moment asks it (before venue cash comes home, or at the send itself).
/// Receives the intent and answers with a grant for it, or null
/// (declined).
@visibleForTesting
Future<AuthGrant?> Function(SensitiveIntent intent)? debugUsdSendApproval;

/// The live limits the send's minimum is read from (a test seam).
final usdSendRouteLimitsProvider = Provider<RouteLimitsFetcher>(
    (ref) => (route) => OrchestraService.getRouteLimits(route));

/// How long a send waits on the route's limits before going on without
/// them (the quote stays the enforcement).
const Duration _kLimitsWait = Duration(seconds: 4);

/// How long a passing estimate failure waits before it is asked once more.
const Duration _kEstimateRetryAfter = Duration(seconds: 2);

/// Page indices of the stepper, in the bitcoin send's order: the
/// recipient first (the send sheet's medium-height step), then the
/// amount on the keypad, then Review.
const int _kSendToStep = 0;
const int _kAmountStep = 1;
const int _kReviewStep = 2;

/// The dollar send. Open it with `showSendSheet` (send_sheet.dart): it
/// reports to the sheet what height it needs and when it may close.
///
/// Typed over what can be sent, the amount step says "more than
/// available" and Continue stays dead; nothing is offered to top it up.
class UsdSendScreen extends ConsumerStatefulWidget {
  const UsdSendScreen({
    super.key,
    this.initialRecipient,
    this.initialDestination,
    this.startOnAmount = false,
  });

  /// A recipient handed over on open (a deep link or a scanner
  /// hand-off), raw. A payment request that names its own network
  /// preselects that coin and fills the field; anything else waits for
  /// the coin to be picked and fills the field only if that coin's
  /// network accepts it.
  final String? initialRecipient;

  /// The coin and network already picked on the Withdraw sheet's grid
  /// (usd_withdraw_screen.dart): Send to opens on its recipient field,
  /// the coin as the chip that reopens the picker.
  final UsdSendDestination? initialDestination;

  /// The Withdraw sheet's Who step already answered Send to (the coin and
  /// an address it accepts, [initialDestination] and [initialRecipient]):
  /// the send opens on its amount (founder, 7 November 2026: Who, then
  /// What). Back still reaches Send to.
  final bool startOnAmount;

  @override
  ConsumerState<UsdSendScreen> createState() => _UsdSendScreenState();
}

/// One recent dollar recipient: the address, the coin on its network,
/// the amount sent and when.
typedef UsdSendRecent = ({
  String address,
  UsdSendDestination destination,
  String amount,
  DateTime when
});

/// The last few recipients this wallet sent dollars to, newest first,
/// from the dollar send's own activity rows; [only] keeps one coin on its
/// network. Only rows whose destination is still offered are listed, so
/// a tap always lands on a live route. Watched through [ref].
List<UsdSendRecent> usdSendRecentRecipients(
    WidgetRef ref, List<UsdSendDestination> offered,
    {UsdSendDestination? only, int limit = 5}) {
  final walletId = pickSpendingWallet(ref.watch(settingsProvider))?.id;
  final orders = ref.watch(swapOrdersProvider);
  final rows = orders
      .where((o) =>
          o.activityDirection == 'send' &&
          o.coinFrom.toUpperCase() == kOrchestraUsdAssetCode &&
          o.networkFrom.toUpperCase() == 'SPARK' &&
          o.withdrawalAddress.trim().isNotEmpty &&
          (o.walletId == null || o.walletId == walletId))
      .toList()
    ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
  final seen = <String>{};
  final out = <UsdSendRecent>[];
  for (final o in rows) {
    final chain = o.networkTo.toLowerCase();
    final destination = offered
        .where((d) =>
            d.chain == chain &&
            d.assetCode.toUpperCase() == o.coinTo.toUpperCase())
        .firstOrNull;
    if (destination == null) continue;
    if (only != null && destination.id != only.id) continue;
    final address = o.withdrawalAddress.trim();
    if (!usdSendDestinationAccepts(destination, address)) continue;
    if (!seen.add('${destination.id}|${address.toLowerCase()}')) continue;
    out.add((
      address: address,
      destination: destination,
      amount: o.depositAmount,
      when: DateTime.fromMillisecondsSinceEpoch(o.timestamp),
    ));
    if (out.length >= limit) break;
  }
  return out;
}

/// A dollar destination's mark: the coin with its network as a badge.
Widget usdSendDestinationMark(UsdSendDestination destination,
        {required double size}) =>
    PickerCoinBadgeIcon(
      size: size,
      coinIcon: ChainAvatarIcon(
        chainId: destination.assetCode,
        label: destination.displaySymbol,
        iconUrl: destination.assetIconUrl,
        size: size,
      ),
      badge: ChainAvatarIcon(
        chainId: destination.chain,
        label: destination.chainDisplayName,
        iconUrl: destination.chainIconUrl,
        size: size / 2,
      ),
    );

/// [d] as the coin pickers' option row.
OrchestraReceiveOption usdSendDestinationOption(UsdSendDestination d) =>
    OrchestraReceiveOption(
      assetCode: d.assetCode,
      displayName: d.displayName,
      displaySymbol: d.displaySymbol,
      chain: d.chain,
      chainDisplayName: d.chainDisplayName,
      decimals: d.decimals,
      chainIconUrl: d.chainIconUrl,
      assetIconUrl: d.assetIconUrl,
    );

/// Every Orchestra destination the dollar balance can reach, minus the
/// rows the runtime policy withdraws (the coin sheet's own filter, so an
/// address can never settle on a row the sheet would hide), and the
/// reason the first withdrawn row gave. The send and the Withdraw sheet
/// offer exactly this set.
({List<UsdSendDestination> offered, String? hiddenReason})
    usdSendOfferedDestinations(OrchestraRoutesCatalog catalog) {
  final all = usdSendDestinations(catalog);
  final result = orchestraOptionsOfferedUnderPolicy(
    [for (final d in all) usdSendDestinationOption(d)],
    RuntimeCapabilitiesService.instance,
    otherLegAsset: kOrchestraUsdAssetCode,
  );
  final ids = {for (final o in result.offered) '${o.chain}:${o.assetCode}'};
  return (
    offered: [
      for (final d in all)
        if (ids.contains(d.id)) d
    ],
    hiddenReason: result.hiddenReason,
  );
}

class _UsdSendScreenState extends ConsumerState<UsdSendScreen>
    with SingleTickerProviderStateMixin {
  final PageController _pageCtrl = PageController();
  final TextEditingController _address = TextEditingController();

  /// The "digit lands" bounce on each keystroke, as on the bitcoin send.
  late final AnimationController _amountPulse;

  int _step = _kSendToStep;
  final Set<int> _completedSteps = <int>{};

  /// The typed amount, in dollars, exactly as the keypad produced it.
  /// Base units are derived from THIS STRING, never from a double.
  String _typed = '';

  /// 100% is armed: the figure on screen is the balance to the cent, and
  /// the exact amount is read from the SDK on Review ([_drainUnits]).
  bool _drain = false;
  BigInt? _drainUnits;
  bool _resolvingDrain = false;
  String? _drainError;

  /// The picked coin and network. Null until the person picks one (or a
  /// payment request handed over on open names it); until then Send to
  /// shows only the coin grid, and the send cannot dispatch without it.
  UsdSendDestination? _destination;

  /// [UsdSendScreen.initialRecipient] while it still waits for a coin.
  String? _pendingRecipient;

  /// The contact picked from "Send to a friend" (send_recipient_step
  /// .dart), kept so a pick made after it ("Send a prediction or
  /// investment") carries the label. Never leaves the device.
  SendContact? _pickedContact;

  /// The EIP-155 chain id the committed payment request named, if any.
  int? _chainId;

  String? _clipboardCandidate;
  String? _clipboardDismissed;

  /// How the recipient got into the field (analytics; never the
  /// address).
  String? _addressMethod;
  String? _amountMethod;

  /// The live estimate Review shows as "You receive". [_estimateError]
  /// is a passing failure (asked once more, then a tap asks again); the
  /// send's own quote still decides.
  double? _estimateOut;
  bool _estimateLoading = false;
  String? _estimateError;
  int _estimateSeq = 0;

  /// Why this amount and coin cannot be sent, from the Review estimate
  /// (under the route's minimum, over its maximum, the route refused or
  /// withheld): said once under the card, never as the "You receive"
  /// value, and Send stays off until the amount or the coin changes.
  String? _estimateBlock;

  /// Each picked coin's own smallest send, in base units (null: its
  /// limits name none), read once per sheet when the coin is picked.
  final Map<String, BigInt?> _routeMinimums = {};
  final Map<String, Future<BigInt?>> _routeMinimumReads = {};

  bool _reviewToExpanded = false;
  bool _processing = false;
  String? _error;

  /// The send's step-up prompt is up. Presentation only: Review's
  /// rubber band holds through it and pulls harder once it is answered.
  bool _approving = false;

  /// The send went out: Review's rubber band snaps (a light tap) before
  /// the sheet closes. Presentation only.
  bool _sent = false;

  /// While venue cash is coming home for this send: one line per leg,
  /// shown where Review's footnote is.
  String? _pullProgress;

  /// The send whose steps (each leg home to Dollars, then the send) show
  /// under Review's button while the venue cash comes home, once its
  /// record is written.
  String? _stepsMoveId;

  /// The multi-source move this send's venue cash went under, and the
  /// amount it was for: a Retry of the same amount continues it (the money
  /// already on its way is reused, never pulled twice) and the send joins
  /// its one Activity row.
  String? _moveId;
  double? _moveUsd;

  /// The last pull stopped with a leg that did not go: the button is
  /// Retry for the remainder until the slip changes.
  bool _retryPull = false;

  /// The venue pull the screen listens to now: a pull it already stopped
  /// for (a leg that did not go) is not reported again when it returns.
  int _pullSeq = 0;

  @override
  void initState() {
    super.initState();
    _amountPulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 220),
    );
    // The 3D Sal of the steps under Review and of the result sheet after
    // Send, decoded from here so he is there on their first frame
    // (send_flow_widgets.dart).
    warmSendSal(journey: true);
    TrackingService.screenView('usd_send');
    // The contacts permission as it stands (never a prompt here).
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      unawaited(ref.read(sendContactsProvider.notifier).refresh());
    });
    TrackingService.moneyFlowStarted(
      'usd_send',
      event: 'usd_send_opened',
      entrySource: TrackingService.takeEntrySource('usd_send', fallback: 'usd'),
      walletKind: _walletKind(),
      network: 'spark',
      props: {
        'source': 'usd',
        'source_asset': 'usd',
        'presentation': SendSheetScope.presented(context) ? 'sheet' : 'screen',
      },
    );
    // Send to opens on the coin grid with nothing picked. A recipient
    // handed over on open may pick it, once the catalog can say which.
    final initial = widget.initialRecipient?.trim() ?? '';
    if (initial.isNotEmpty) _pendingRecipient = initial;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _step != _kSendToStep) return;
      // A coin picked on the Withdraw sheet: Send to opens on its field.
      final picked = widget.initialDestination;
      if (picked != null && _destination == null) {
        _selectDestination(picked,
            selection: 'withdraw_sheet', preselected: true);
      }
      _applyInitialRecipient();
      // The Who step answered on the Withdraw sheet: on to the amount.
      if (widget.startOnAmount && _recipientReady && _pageCtrl.hasClients) {
        _completedSteps.add(_kSendToStep);
        TrackingService.moneyFlowStep('usd_send', 'amount',
            props: _flowInputs());
        _pageCtrl.jumpToPage(_kAmountStep);
      }
    });
    // A dollar send is a money decision on a live route, so nudge the
    // catalog rather than waiting for its 6 h cadence. Fire and forget:
    // the screen renders the current table meanwhile.
    // ignore: discarded_futures
    ref.read(orchestraSupportedRoutesProvider.notifier).refresh();
  }

  @override
  void dispose() {
    TrackingService.moneyFlowAbandoned('usd_send', props: _flowInputs());
    _pageCtrl.dispose();
    _address.dispose();
    _amountPulse.dispose();
    super.dispose();
  }

  String? _walletKind() {
    try {
      final w = ref.read(settingsProvider).activeWallet;
      if (w == null) return null;
      return TrackingService.walletKind(
        isLedger: w.isLedger,
        isHardware: w.isHardware,
        isWatchOnly: w.isWatchOnly,
        isSigner: w.isSigner,
        isExternalAddress: w.isExternalAddress,
      );
    } catch (_) {
      return null;
    }
  }

  /// The Branta lookup's rail for [d] (services/branta): USDC or USDT on
  /// Polygon, Ethereum, BNB Smart Chain or Solana, USDT on Tron; null for
  /// every other coin and network.
  static BrantaRail? _brantaRail(UsdSendDestination d) =>
      brantaRailFor(assetCode: d.assetCode, chain: d.chain);

  /// What has been entered so far (funnel props); never the address.
  Map<String, Object> _flowInputs() {
    final d = _destination;
    final usd = _amountUsd;
    return {
      // Branta named the payee (a yes/no only: never the payee, never the
      // address).
      'verified_payee': d != null &&
          brantaVerifiedPayee(_address.text.trim(), _brantaRail(d)),
      'source_asset': 'usd',
      if (d != null)
        ...TrackingService.routeParams(
          fromAsset: 'usd',
          fromNetwork: 'spark',
          toAsset: d.assetCode,
          toNetwork: d.chain,
          provider: 'orchestra',
        ),
      'address_entered': _address.text.trim().isNotEmpty,
      if (_addressMethod != null) 'address_method': _addressMethod!,
      if (_amountMethod != null) 'amount_method': _amountMethod!,
      ...TrackingService.moneyParams(
        amountUsd: usd > 0 ? usd : null,
        amount: usd > 0 ? usd : null,
        asset: 'usd',
        currency: 'USD',
      ),
    };
  }

  // ─── Balance and amount ───────────────────────────────────────────

  double get _availableUsd => ref.read(usdBalanceProvider);

  /// The balance as base units, rounded DOWN. Rounding up would let 100%
  /// ask for a unit the wallet does not hold.
  BigInt get _availableBaseUnits =>
      BigInt.from((_availableUsd * 1000000).floor());

  /// How far the send reaches: Dollars plus the venue cash that can come
  /// home for it, net of the planned move costs (the Max, a figure the
  /// engine's plan covers), never less than Dollars. From the last known
  /// values ([investmentsSpendableProvider]): never loading.
  ///
  /// It is also the figure the available line and the Review From row
  /// show (founder decision 13 October 2026): what can actually be sent,
  /// so any amount up to it goes through and "more than available" starts
  /// a cent above it.
  double get _reachUsd {
    final dollars = _availableUsd;
    final max = ref.read(investmentsSpendableProvider).maxUsd;
    return max > dollars ? max : dollars;
  }

  BigInt get _reachBaseUnits => BigInt.from((_reachUsd * 1000000).floor());

  /// The typed amount as base units, or null when the string is not a
  /// plain decimal the token can express.
  BigInt? get _typedBaseUnits =>
      usdBaseUnitsFromTyped(_typed, decimals: _kUsdDecimals);

  /// The smallest send: the app's floor, or the picked coin's own route
  /// minimum when it is higher and known. A send under it would be
  /// refused at the quote, after any venue cash had come home for it.
  BigInt get _minBaseUnits {
    final floor = BigInt.from((_kMinUsd * 1000000).round());
    final d = _destination;
    final route = d == null ? null : _routeMinimums[d.id];
    return route != null && route > floor ? route : floor;
  }

  /// A minimum as the screen says it: to the cent, rounded up, so the
  /// figure shown always clears it.
  static String _formatMinimum(BigInt units) {
    final cents = (units + BigInt.from(9999)) ~/ BigInt.from(10000);
    return '\$${(cents.toDouble() / 100).toStringAsFixed(2)}';
  }

  String get _minimumText =>
      context.l10n.usdSendMinimum(_formatMinimum(_minBaseUnits));

  /// The amount this send moves: the exact balance once 100% has been
  /// resolved on Review, else the typed figure.
  BigInt? get _amountBaseUnits =>
      _drain && _drainUnits != null ? _drainUnits : _typedBaseUnits;

  double get _amountUsd {
    final units = _amountBaseUnits;
    return units == null ? 0 : units.toDouble() / 1e6;
  }

  bool get _amountExceedsBalance {
    final units = _typedBaseUnits;
    return !_drain && units != null && units > _reachBaseUnits;
  }

  bool get _amountBelowMinimum {
    final units = _typedBaseUnits;
    return units != null && units > BigInt.zero && units < _minBaseUnits;
  }

  /// The amount step's gate.
  bool get _amountStepValid {
    final units = _typedBaseUnits;
    if (units == null) return false;
    return units >= _minBaseUnits && units <= _reachBaseUnits;
  }

  /// The gate the dispatch re-checks.
  bool get _amountValid {
    final units = _amountBaseUnits;
    if (units == null) return false;
    if (_drain) {
      return _drainUnits != null &&
          units >= _minBaseUnits &&
          _drainError == null;
    }
    return units >= _minBaseUnits && units <= _reachBaseUnits;
  }

  /// A dollar figure as the hero shows it: cents always, and every
  /// further digit the exact amount carries.
  static String _formatUsdUnits(BigInt units) {
    final whole = units ~/ BigInt.from(1000000);
    var frac = (units % BigInt.from(1000000)).toString().padLeft(6, '0');
    while (frac.length > 2 && frac.endsWith('0')) {
      frac = frac.substring(0, frac.length - 1);
    }
    final grouped = NumberFormat.decimalPattern('en_US').format(whole.toInt());
    return '$grouped.$frac';
  }

  // ─── Destinations and the recipient ───────────────────────────────

  OrchestraReceiveOption _asOption(UsdSendDestination d) =>
      usdSendDestinationOption(d);

  ({
    List<UsdSendDestination> offered,
    String? hiddenReason
  }) _offeredDestinations(OrchestraRoutesCatalog catalog) =>
      usdSendOfferedDestinations(catalog);

  /// What the field's text means against what this send can reach.
  UsdRecipientMatch _match(String text,
      {required List<UsdSendDestination> offered}) {
    final raw = _chainId == null ? text : 'ethereum:$text@$_chainId';
    return matchUsdRecipient(raw, offered);
  }

  /// The offered destination a picker row stands for, matched by
  /// `chain:assetCode`.
  UsdSendDestination? _destinationFor(OrchestraReceiveOption row) {
    final offered =
        _offeredDestinations(ref.read(orchestraSupportedRoutesProvider))
            .offered;
    return offered
        .where((d) => d.id == '${row.chain}:${row.assetCode}')
        .firstOrNull;
  }

  /// A recipient handed over on open: a payment request that names its
  /// own network picks that coin and fills the field; one that names
  /// none waits for the pick ([_selectDestination] fills it then, if the
  /// picked network accepts it). Retried when the catalog lands.
  void _applyInitialRecipient() {
    final raw = _pendingRecipient;
    if (raw == null || _destination != null) return;
    final offered =
        _offeredDestinations(ref.read(orchestraSupportedRoutesProvider))
            .offered;
    if (offered.isEmpty) return;
    final pinned = usdSendPaymentRequestDestination(raw, offered);
    if (pinned == null) return;
    _pendingRecipient = null;
    _selectDestination(pinned, selection: 'deep_link', preselected: true);
    _commitRecipient(raw, method: 'deep_link');
  }

  /// The coin and network are picked (the grid, the sheet, or a payment
  /// request on open). An address already in stays only while the new
  /// network accepts it; otherwise it is cleared and the send goes back
  /// to Send to for a new one. On Review the estimate is asked again for
  /// the new destination.
  void _selectDestination(UsdSendDestination d,
      {required String selection, bool preselected = false}) {
    final firstPick = _destination == null;
    final address = _address.text.trim();
    final keepsAddress = address.isEmpty ||
        usdSendDestinationAccepts(d, address, chainId: _chainId);
    setState(() {
      _destination = d;
      _estimateOut = null;
      _estimateError = null;
      _estimateBlock = null;
      _error = null;
      if (!keepsAddress) {
        _address.clear();
        _chainId = null;
        _addressMethod = null;
        _reviewToExpanded = false;
        _completedSteps.removeAll({_kSendToStep, _kAmountStep});
      }
    });
    // The coin's own minimum, read now so the amount step can say it
    // before anything is asked of the route.
    unawaited(_routeMinimumFor(d));
    TrackingService.track('usd_send_coin_selected', params: {
      'asset': d.assetCode,
      'network': d.chain,
      'preselected': preselected,
    });
    _trackDestination(d, selection);
    if (!keepsAddress && _step != _kSendToStep) {
      _animateTo(_kSendToStep);
    } else if (_step == _kReviewStep && !_resolvingDrain) {
      unawaited(_fetchEstimate());
    }
    // A recipient handed over on open that named no network of its own
    // lands now, if this network takes it.
    final pending = _pendingRecipient;
    if (pending != null) {
      _pendingRecipient = null;
      if (_address.text.trim().isEmpty &&
          usdSendDestinationAccepts(d, bareRecipientAddress(pending),
              chainId: evmPaymentChainId(pending))) {
        _commitRecipient(pending, method: 'deep_link');
      }
    }
    if (firstPick || !keepsAddress) unawaited(_checkClipboard());
  }

  void _trackDestination(UsdSendDestination d, String selection) {
    TrackingService.track('usd_send_destination_selected', params: {
      'asset': d.assetCode,
      'chain': d.chain,
      'network': d.chain,
      'selection': selection,
    });
  }

  /// Paste, Scan, the clipboard nudge and a recent row all land here: a
  /// payment request is reduced to its bare address (an `ethereum:`
  /// request keeps the chain id it named). The picked destination never
  /// moves: an address for another network is refused by the field.
  void _commitRecipient(String raw, {required String method}) {
    // The code as scanned or pasted, for Branta's payee lookup.
    brantaNoteInput(raw);
    final address = bareRecipientAddress(raw);
    if (address.isEmpty) return;
    HapticFeedback.selectionClick();
    setState(() {
      _clipboardCandidate = null;
      _chainId = evmPaymentChainId(raw);
      _address.value = TextEditingValue(
        text: address,
        selection: TextSelection.collapsed(offset: address.length),
      );
      _error = null;
    });
    _addressMethod = method;
  }

  void _onAddressTyped(String value) {
    brantaNoteInput(value);
    // A request typed or pasted from the keyboard is reduced exactly as
    // the Paste button reduces it.
    if (bareRecipientAddress(value) != value.trim() && value.contains(':')) {
      _commitRecipient(value, method: 'pasted');
      return;
    }
    setState(() {
      _chainId = null;
      _error = null;
    });
    if (value.isNotEmpty) _addressMethod ??= 'typed';
  }

  Future<void> _paste() async {
    try {
      final data = await Clipboard.getData(Clipboard.kTextPlain);
      final raw = data?.text?.trim() ?? '';
      if (!mounted || raw.isEmpty) return;
      _commitRecipient(raw, method: 'pasted');
    } catch (_) {
      // No clipboard access is the same as an empty clipboard.
    }
  }

  /// The shared scanner sheet over this one, in recipient mode: camera,
  /// flash and photos, with its own camera-permission handling.
  Future<void> _scan() async {
    final scanned = await scanRecipientRaw(context);
    if (scanned == null || !mounted || _step != _kSendToStep) return;
    _commitRecipient(scanned, method: 'scanned');
  }

  /// Read the clipboard on arriving at Send to with a coin picked and
  /// keep it as a nudge when it holds a recipient the picked network
  /// accepts.
  Future<void> _checkClipboard() async {
    if (_address.text.isNotEmpty || _destination == null) return;
    try {
      if (!await Clipboard.hasStrings()) return;
      final data = await Clipboard.getData(Clipboard.kTextPlain);
      final raw = data?.text?.trim() ?? '';
      if (!mounted || raw.isEmpty || raw.length > 2048) return;
      if (raw == _clipboardDismissed || raw == _clipboardCandidate) return;
      final d = _destination;
      if (d == null || _address.text.isNotEmpty) return;
      if (!usdSendDestinationAccepts(d, bareRecipientAddress(raw),
          chainId: evmPaymentChainId(raw))) {
        return;
      }
      setState(() => _clipboardCandidate = raw);
    } catch (_) {
      // No clipboard access is the same as an empty clipboard.
    }
  }

  /// Last few recipients this wallet sent dollars to as [only] (the
  /// picked coin on its network), newest first ([usdSendRecentRecipients]).
  List<UsdSendRecent> _recentRecipients(
          List<UsdSendDestination> offered, UsdSendDestination only) =>
      usdSendRecentRecipients(ref, offered, only: only);

  // ─── Build ────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    // A catalog that lands after the sheet opened can still place a
    // recipient handed over on open.
    ref.listen(orchestraSupportedRoutesProvider, (_, __) {
      if (_step == _kSendToStep) _applyInitialRecipient();
    });
    // The send sheet: medium on Send to until a recipient is in, full
    // from there on. A drag or a scrim tap may close it only on Send to
    // and never while the send (or a venue pull for it) is running.
    final onFirstStep = _step == _kSendToStep;
    SendSheetScope.sync(
      context,
      expanded: !onFirstStep || _address.text.trim().isNotEmpty,
      dismissible: onFirstStep && !_processing,
    );
    return PopScope(
      // Past Send to, system back steps back inside the send instead of
      // dropping it.
      canPop: !_processing && onFirstStep,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && !_processing && !onFirstStep) _onLeadingTap();
      },
      child: KeyboardDismissOnTap(
        child: Scaffold(
          extendBodyBehindAppBar: true,
          backgroundColor: c.background,
          resizeToAvoidBottomInset: false,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            surfaceTintColor: Colors.transparent,
            shadowColor: Colors.transparent,
            scrolledUnderElevation: 0,
            centerTitle: true,
            // "Send dollars" until a coin is picked, then "Send USDC"
            // (founder, 31 October 2026: the recipient-first step).
            title: SendStepTitle(_destination == null
                ? context.l10n.sendDollarsTitle
                : context.l10n.sendCoinTitle(_destination!.displaySymbol)),
            leadingWidth: 64.w,
            leading: Padding(
              padding: EdgeInsets.only(left: 16.w),
              child: Center(
                child: onFirstStep
                    ? KuteCloseButton(onPressed: _onLeadingTap)
                    : KuteCircleBackButton(onPressed: _onLeadingTap),
              ),
            ),
          ),
          body: SendStepperFrame(
            // No step bar (founder, 31 October 2026).
            progress: const SizedBox.shrink(),
            controller: _pageCtrl,
            onPageChanged: (i) {
              setState(() => _step = i);
              if (i == _kSendToStep) unawaited(_checkClipboard());
            },
            // No visible step headings (founder decision, 14 October
            // 2026): each page is announced by name to screen readers.
            pages: [
              SendStepPage(
                title: context.l10n.sendTo,
                child: _sendToPage(c),
              ),
              SendStepPage(
                title: context.l10n.amount,
                child: _amountPage(c),
              ),
              SendStepPage(
                title: context.l10n.sendReview,
                // Sal is the bar (founder, 1 November 2026): a long press on
                // Send asks with the review's public context, no circle here.
                child: KuteBarContextScope(
                  active: _step == _kReviewStep,
                  barContext: KuteBarContext(
                    label: context.l10n.searchOrManageAi,
                    source: 'send_review',
                    advisorContext: const AdvisorContext(surface: 'send_review'),
                  ),
                  child: _reviewPage(c),
                ),
              ),
            ],
            cta: SharedStepCta(
              step: _step,
              colors: c,
              visibleSteps: const {_kSendToStep, _kAmountStep},
              // Both steps' Continue is the bar (kute_shell_bar.dart;
              // founder: every pinned button is Sal).
              barSteps: const {_kSendToStep, _kAmountStep},
              source: 'dollar_send_amount',
              enabled: _step == _kAmountStep
                  ? _amountStepValid
                  : _step == _kSendToStep && _recipientReady,
              // The step to take while Continue is off (founder, 1
              // November 2026).
              disabledLabel: _step == _kAmountStep
                  ? (_amountExceedsBalance
                      ? context.l10n.barNeedLowerAmount
                      : _amountBelowMinimum
                          ? context.l10n.barNeedRaiseAmount
                          : context.l10n.barNeedAmount)
                  : _destination == null
                      ? context.l10n.barNeedCoin
                      : _address.text.trim().isEmpty
                          ? context.l10n.barNeedRecipient
                          : context.l10n.barNeedValidAddress,
              onContinue: () {
                if (_step == _kAmountStep) _confirmAmount();
                if (_step == _kSendToStep) {
                  if (_addressMethod != 'recent') {
                    trackSendRecipientPicked('address');
                  }
                  _confirmRecipient();
                }
              },
            ),
          ),
        ),
      ),
    );
  }

  // ─── Step 2: Amount ───────────────────────────────────────────────

  Widget _amountPage(AppColorsExtension c) {
    ref.watch(usdBalanceProvider);
    // The last known figure is on screen at once; the venues are read
    // again in the background and the number follows.
    ref.watch(investmentsSpendableProvider);
    ref.watch(venueCashRefreshProvider);
    final available = _reachUsd;
    final overBalance = _amountExceedsBalance;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // ── Hero ── one figure, centred in the room over the keypad
        // (send_flow_widgets.dart, "CALM, ONE FIGURE"), its $ naming the
        // unit, and its one line: the coin the recipient gets, changeable
        // from here (as under the Review's figure). Scrolls so the pinned
        // keypad always fits.
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) => SingleChildScrollView(
              padding: EdgeInsets.only(top: 4.h, bottom: 8.h),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                    minHeight: math.max(0.0, constraints.maxHeight - 12.h)),
                child: Center(
                  child: SendAmountHeroStack(
                    pulse: _amountPulse,
                    figure: SendTypedAmountHero(
                      prefix: '\$',
                      typed: _typed,
                      overBalance: overBalance,
                    ),
                    below: _destination == null
                        ? null
                        : _destinationChip(_destination!),
                    warning: overBalance
                        ? context.l10n.sendMoreThanAvailable
                        : _amountBelowMinimum
                            ? _minimumText
                            : null,
                  ),
                ),
              ),
            ),
          ),
        ),
        // ── Bottom, pinned: the balance, percent chips + keypad ──
        SendAmountBalanceRow(
          available: context.l10n
              .hlYieldAvailableLine('\$${available.toStringAsFixed(2)}'),
          enabled: !_processing,
          onPercent: _onPercent,
        ),
        SizedBox(height: 12.h),
        MediaQuery.withClampedTextScaling(
          maxScaleFactor: 1.3,
          child: AmountKeypad(
            value: _typed,
            maxDecimals: 2,
            enabled: !_processing,
            onChanged: (v) {
              setState(() {
                _amountMethod = 'keypad';
                _drain = false;
                _drainUnits = null;
                _drainError = null;
                _error = null;
                _typed = v;
              });
              if (!(MediaQuery.maybeOf(context)?.disableAnimations ?? false)) {
                _amountPulse.forward(from: 0.0);
              }
            },
          ),
        ),
      ],
    );
  }

  /// 25/50 set a bounded amount to the cent. 100% arms the drain: the
  /// balance shows to the cent here and Review reads the exact figure
  /// from the SDK, so no sub-cent dust is left behind.
  void _onPercent(double ratio) {
    HapticFeedback.selectionClick();
    // 100% of Dollars alone is the exact drain; with venue cash in reach
    // it is the reach to the cent, sent as typed.
    final reach = _reachUsd;
    final withVenueCash = reach > _availableUsd + 0.005;
    final drain = ratio >= 1 && !withVenueCash;
    _amountMethod = ratio >= 1 ? 'max' : 'percent_${(ratio * 100).round()}';
    TrackingService.track('send_amount_percent_tapped', params: {
      'percent': (ratio * 100).round(),
      'source_asset': 'usd',
    });
    // Cents, floored: the keypad types two decimals, so the percentage
    // lands on one too rather than on a sub-cent amount it cannot show.
    final cents = (reach * ratio * 100).floor();
    setState(() {
      _error = null;
      _drain = drain;
      _drainUnits = null;
      _drainError = null;
      _typed = (cents / 100).toStringAsFixed(2);
    });
  }

  /// Amount → Review. The recipient was settled on the step before; it
  /// is held to the same gate again here, so Review never opens on a
  /// destination that stopped fitting.
  void _confirmAmount() {
    if (!_amountStepValid || !_recipientReady) return;
    TrackingService.moneyFlowStep('usd_send', 'review', props: _flowInputs());
    _advanceTo(_kReviewStep, completed: _kAmountStep);
    if (_drain) {
      unawaited(_resolveDrain());
    } else {
      unawaited(_fetchEstimate());
    }
  }

  // ─── Step 1: Send to ──────────────────────────────────────────────

  /// Whether the recipient and destination can be sent to. Continue is
  /// dead until they are.
  bool get _recipientReady {
    final d = _destination;
    final address = _address.text.trim();
    if (d == null || address.isEmpty) return false;
    if (!usdSendDestinationAccepts(d, address, chainId: _chainId)) {
      return false;
    }
    return true;
  }

  /// Send to: the coin grid until a coin is picked (with the link rows
  /// under it, [_coinStep]), then the picked coin as a chip over the
  /// recipient field, its Paste and Scan, and the recents for that coin.
  /// ADDRESSES ONLY from here (founder, 31 October 2026): a coin on a
  /// network is a destination a friend's link does not have, so neither
  /// the friend row, the prediction row nor the contacts appear on this
  /// step.
  Widget _sendToPage(AppColorsExtension c) {
    final catalog = ref.watch(orchestraSupportedRoutesProvider);
    final offered = _offeredDestinations(catalog);
    final destination = _destination;
    if (destination == null) return _coinStep(offered.offered);

    final l10n = context.l10n;
    final addr = _address.text.trim();
    final match = _match(addr, offered: offered.offered);
    final accepted = addr.isNotEmpty &&
        usdSendDestinationAccepts(destination, addr, chainId: _chainId);

    // What the field says about itself. The picked network is the only
    // one it is checked against: "Not an Arbitrum address".
    // A short word with no address shape is a SEARCH (a name in the
    // recents or the contacts), never an address to refuse.
    final looksLikeAddress =
        match.recognised || sendTextLooksLikeAddress(addr);
    String? error;
    if (addr.isNotEmpty && !accepted && looksLikeAddress) {
      if (!match.recognised) {
        error = l10n.sendAddressNotIdentified;
      } else if (match.candidates.isEmpty) {
        error = offered.hiddenReason ?? l10n.usdSendAddressUnsupported;
      } else {
        error = l10n.usdSendNotNetworkAddress(destination.chainDisplayName);
      }
    }
    // While the field is not an address it is a search: it filters the
    // recents by their short address.
    final query = accepted || looksLikeAddress ? '' : addr;
    final recents = [
      for (final r in _recentRecipients(offered.offered, destination))
        SendRecentItem(
          id: '${r.destination.id}|${r.address}',
          label: sendShortAddress(r.address),
          mark: _destinationMark(r.destination, size: 28),
          onTap: () {
            trackSendRecipientPicked('recent');
            _commitRecipient(r.address, method: 'recent');
          },
        ),
    ].where((item) => item.matches(query)).toList();

    return SingleChildScrollView(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // The picked coin on its network, a small chip under the title:
          // tap to change it (the existing picker).
          Align(
            alignment: Alignment.centerLeft,
            child: _destinationChip(destination),
          ),
          SizedBox(height: 14.h),
          SendRecipientSearchField(
            controller: _address,
            // The coin is chosen: this field only takes its address
            // (founder, 8 November 2026: "here is just Address also").
            hintText: l10n.address,
            onPaste: _paste,
            onScan: _scan,
            onChanged: _onAddressTyped,
          ),
          if (error != null) ...[
            SizedBox(height: 10.h),
            SendInlineError(message: error),
          ] else if (accepted) ...[
            SizedBox(height: 12.h),
            SendResolvedRow(
              leading: _destinationMark(destination, size: 28),
              address: addr,
              brantaRail: _brantaRail(destination),
              rail: l10n.usdSendResolvedRail(
                  destination.chainDisplayName, destination.displaySymbol),
            ),
          ],
          if (_clipboardCandidate != null && addr.isEmpty) ...[
            SizedBox(height: 12.h),
            SendClipboardNudge(
              onUse: () =>
                  _commitRecipient(_clipboardCandidate!, method: 'pasted'),
              onDismiss: () => setState(() {
                _clipboardDismissed = _clipboardCandidate;
                _clipboardCandidate = null;
              }),
            ),
          ],
          if (!accepted && error == null && recents.isNotEmpty) ...[
            SizedBox(height: 20.h),
            SendSectionLabel(l10n.sendRecentRecipients),
            SendRecentCircles(items: recents),
          ],
        ],
      ),
    );
  }

  /// The "To a friend" card of the coin step (the Dollars Send's words,
  /// usd_withdraw_screen.dart): a prediction or investment on a link (the
  /// market search, send_pick_market_sheet.dart) and "Send dollars to a
  /// friend" (the contacts picker, "Someone else" at its top, then
  /// send_to_anyone_sheet.dart). The prediction row follows the What step's
  /// rule (send_pick_market_sheet.dart): there and opening the search with a
  /// venue's browse open, a refused trade told on the market's slip alone.
  Widget _sendToCard(AppColorsExtension c) {
    final l10n = context.l10n;
    final policy = ref.watch(runtimeCapabilitiesProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SendSectionLabel(l10n.sendToAFriendLabel),
        SendToListCard(
          colors: c,
          rows: [
            if (sendGiftShown(policy))
              SendPickMarketRow(
                onTap: () async {
                  if (await sendGiftStoppedByBrowse(context, policy) ||
                      !mounted) {
                    return;
                  }
                  unawaited(_afterLink(showSendPickMarketSheet(
                    context,
                    entrySource: 'dollar_send',
                    senderLabel: _pickedContact?.firstName,
                    recipientPhone: _pickedContact?.phone,
                  )));
                },
              ),
            SendToFriendRow(
              title: context.l10n.sendDollarsToAFriend,
              onPick: _pickContact,
              onSomeoneElse: () => unawaited(_afterLink(showSendToAnyoneSheet(
                context,
                kind: ShareLinkKind.dollars,
                entrySource: 'dollar_send',
              ))),
            ),
          ],
        ),
      ],
    );
  }

  /// A contact picked from "Send to a friend": Send to anyone for dollars
  /// with the first name as the link's label and the number kept in the
  /// local row (send_contacts_service.dart).
  Future<void> _pickContact(SendContact contact) {
    trackSendRecipientPicked('contact');
    setState(() => _pickedContact = contact);
    return _afterLink(showSendToAnyoneSheet(
      context,
      kind: ShareLinkKind.dollars,
      senderLabel: contact.firstName,
      recipientPhone: contact.phone,
      entrySource: 'dollar_send_contact',
    ));
  }

  /// A link created closes the send as a send that went out: the money
  /// is on the link now (the Withdraw sheet reads the true).
  Future<void> _afterLink(Future<bool?> created) async {
    final done = await created;
    if (done == true && mounted) Navigator.of(context).pop(true);
  }

  /// The first thing on Send to: the coins dollars can be sent as, one
  /// tile per coin (the receive step's grid, the coin sheet's set). A
  /// coin on one network is picked at once; a coin on several opens the
  /// sheet on its networks.
  Widget _coinStep(List<UsdSendDestination> offered) {
    final l10n = context.l10n;
    // Still fetching is not the same as nothing to offer.
    final loading = ref.watch(orchestraRoutesReadyProvider).isLoading;
    final groups = coinGroupsOfferedUnderPolicy(
      groupCoinsByAsset([for (final d in offered) _asOption(d)]),
      otherLegAsset: kOrchestraUsdAssetCode,
    ).groups;
    // One scroll: the grid sized to its tiles, the Send to card under it.
    return SingleChildScrollView(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SendToSectionHeader(title: l10n.usdFlowStepCoin),
          groups.isEmpty
              ? SizedBox(
                  height: 120.h,
                  child: CoinAssetGrid(
                    key: const ValueKey('usd-send-coin-grid'),
                    groups: groups,
                    emptyLabel: loading
                        ? l10n.usdSendRoutesUnavailable
                        : l10n.usdSendDestinationsUnavailable,
                    markBuilder: (g, size) =>
                        AssetIcon(assetCode: g.assetCode, size: size),
                    onPick: _pickGroup,
                  ),
                )
              : CoinAssetGrid(
                  key: const ValueKey('usd-send-coin-grid'),
                  shrinkWrap: true,
                  groups: groups,
                  emptyLabel: l10n.usdSendDestinationsUnavailable,
                  markBuilder: (g, size) =>
                      AssetIcon(assetCode: g.assetCode, size: size),
                  onPick: _pickGroup,
                ),
          // A link needs no coin: the Send to card sits under the grid.
          // The social send off (config/feature_flags.dart): no card, no
          // gap; the grid alone.
          if (socialSendEnabled) ...[
            SizedBox(height: 16.h),
            _sendToCard(context.colors),
          ],
        ],
      ),
    );
  }

  /// A coin tapped on the Send to grid.
  void _pickGroup(CoinAssetGroup group) {
    TrackingService.track('coin_picker_coin_picked', params: {
      'flow': 'usd_send',
      'asset': group.assetCode,
      'networks': group.options.length,
    });
    if (group.isSingleNetwork) {
      unawaited(() async {
        // A coin only a region refuses stays listed; its tap says why
        // instead of picking it.
        if (await coinPickStoppedByRegion(context, group.options.first,
                otherLegAsset: kOrchestraUsdAssetCode, surface: 'usd_send') ||
            !mounted) {
          return;
        }
        final d = _destinationFor(group.options.first);
        if (d != null) _selectDestination(d, selection: 'grid');
      }());
      return;
    }
    _openDestinationPicker(initialGroupKey: group.key);
  }

  /// The picked coin and network, on every step: tapping it reopens the
  /// picker.
  Widget _destinationChip(UsdSendDestination destination) => SendAmountUnitPill(
        key: const ValueKey('usd-send-coin-chip'),
        code: '${destination.displaySymbol} · ${destination.chainDisplayName}',
        icon: _destinationMark(destination, size: 22),
        onTap: _processing ? null : _openDestinationPicker,
      );

  /// The coin sheet every money screen opens, asset first and network
  /// second, over every destination the dollars can be sent to; open on
  /// [initialGroupKey]'s networks when a multi-network coin was tapped on
  /// the grid. The picked row is matched back by `chain:assetCode`, the
  /// id the dollar table keys on.
  void _openDestinationPicker({String? initialGroupKey}) {
    TrackingService.track('usd_send_coin_picker_opened');
    final closed = showAppBottomSheet<void>(
      context: context,
      builder: (sheetCtx) => Consumer(
        builder: (ctx, sheetRef, _) {
          // Watch so the offering re-folds the moment the live catalog
          // lands.
          final catalog = sheetRef.watch(orchestraSupportedRoutesProvider);
          final loading =
              sheetRef.watch(orchestraRoutesReadyProvider).isLoading;
          final choices = _offeredDestinations(catalog).offered;
          return CoinAssetPickerSheet(
            otherLegAsset: kOrchestraUsdAssetCode,
            groups: groupCoinsByAsset([for (final d in choices) _asOption(d)]),
            title: ctx.l10n.usdFlowStepCoin,
            subtitle: ctx.l10n.usdSendPickCoin,
            emptyLabel: loading
                ? ctx.l10n.usdSendRoutesUnavailable
                : ctx.l10n.usdSendDestinationsUnavailable,
            flow: 'usd_send',
            initialAssetCode: initialGroupKey,
            selectedOptionId: _destination?.id,
            onPicked: (row) {
              final picked = choices
                  .where((d) => d.id == '${row.chain}:${row.assetCode}')
                  .firstOrNull;
              if (picked == null) return;
              Navigator.of(sheetCtx).pop();
              _selectDestination(picked, selection: 'picker');
            },
          );
        },
      ),
    );
    unawaited(closed);
  }

  /// Send to → Amount.
  void _confirmRecipient() {
    if (!_recipientReady) return;
    TrackingService.moneyFlowStep('usd_send', 'amount', props: _flowInputs());
    _advanceTo(_kAmountStep, completed: _kSendToStep);
  }

  // ─── Step 3: Review ───────────────────────────────────────────────

  /// 100%, made exact: the dollar balance in the token's own base units,
  /// read from the SDK's cached balance, replacing the cent-floored figure the
  /// amount step showed. The send moves exactly this.
  Future<void> _resolveDrain() async {
    setState(() {
      _resolvingDrain = true;
      _drainError = null;
      _drainUnits = null;
    });
    try {
      final wrapper = await ref.read(breezSDKProvider.future);
      final sdk = wrapper.instance;
      if (sdk == null) throw StateError('spending wallet disconnected');
      final units = await usdDrainBaseUnits(sdk);
      if (!mounted || !_drain) return;
      setState(() {
        _resolvingDrain = false;
        if (units < _minBaseUnits) {
          _drainError = _minimumText;
        } else {
          _drainUnits = units;
        }
      });
      if (_drainUnits != null) unawaited(_fetchEstimate());
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _resolvingDrain = false;
        _drainError = context.l10n.usdSendFailed;
      });
    }
  }

  /// The live estimate behind "You receive": Orchestra's estimate for the
  /// exact amount on the route the send's own quote asks for
  /// ([usdSendRouteKey]): the dollar balance to the picked coin. Venue
  /// cash that comes home first lands in Dollars and is not priced here.
  ///
  /// A refusal is read for what it is ([usdSendEstimateIssue]): an amount
  /// under the route's minimum or over its maximum, or a route refused or
  /// withheld, is said once under the card ([_estimateBlock]) and keeps
  /// Send off; a passing failure is asked once more after
  /// [_kEstimateRetryAfter], then offered as a tap to retry, and the
  /// send's own quote still decides. Never "route unavailable" as the fee.
  Future<void> _fetchEstimate({bool retried = false}) async {
    final destination = _destination;
    final units = _amountBaseUnits;
    if (destination == null) return;
    if (units == null || units <= BigInt.zero) return;
    final seq = ++_estimateSeq;
    setState(() {
      _estimateLoading = true;
      _estimateError = null;
      _estimateBlock = null;
      _estimateOut = null;
    });
    UsdSendEstimateIssue? issue;
    Object? cause;
    var out = 0.0;
    try {
      final est = await ref.read(usdSendEstimatorProvider)(
        destinationChain: destination.chain,
        destinationAsset: orchestraAssetCodeFor(destination.assetCode),
        amount: units.toString(), // dollar base units, six decimals
        // The address the send's quote pays, once it is one the
        // destination accepts.
        recipientAddress: _recipientReady ? _address.text.trim() : null,
      );
      if (!mounted || seq != _estimateSeq) return;
      final data = est.data;
      if (data == null) {
        cause = est.cause;
        issue = usdSendEstimateIssue(
          errorCode: est.errorCode,
          statusCode: est.statusCode,
          policyRefusal: isPolicyRefusal(est.cause),
        );
      } else {
        final gross = orchestraAmountToDouble(
            data.estimatedOut, destination.assetCode,
            chain: destination.chain);
        // The estimate leaves the Kute fee out; the quote that is paid
        // takes it, so "You receive" and the fee note use the net figure.
        out = orchestraOutNetOfKuteFee(data, gross) ?? gross;
        // Priced at nothing: the amount does not cover the route's costs.
        if (out <= 0) issue = UsdSendEstimateIssue.belowMinimum;
      }
    } catch (_) {
      if (!mounted || seq != _estimateSeq) return;
      issue = UsdSendEstimateIssue.transient;
    }
    if (issue == null) {
      setState(() {
        _estimateLoading = false;
        _estimateOut = out;
      });
      return;
    }
    if (issue == UsdSendEstimateIssue.transient && !retried) {
      // A passing failure is asked once more before it is shown.
      await Future<void>.delayed(_kEstimateRetryAfter);
      if (!mounted || seq != _estimateSeq) return;
      return _fetchEstimate(retried: true);
    }
    if (issue == UsdSendEstimateIssue.belowMinimum) {
      // The route's own minimum, for the words.
      await _routeMinimumFor(destination);
      if (!mounted || seq != _estimateSeq) return;
    }
    final l10n = context.l10n;
    final blocked = issue.blocksSend;
    setState(() {
      _estimateLoading = false;
      if (blocked) {
        _estimateBlock = _estimateBlockText(issue!, cause, units);
      } else {
        _estimateError = issue == UsdSendEstimateIssue.transient
            ? l10n.receiveNetworkErrorTapToRetry
            : l10n.feeUiUnavailableRetry;
      }
    });
    if (blocked) {
      TrackingService.moneyFlowError('usd_send', switch (issue) {
        UsdSendEstimateIssue.belowMinimum => 'below_minimum',
        UsdSendEstimateIssue.aboveMaximum => 'above_maximum',
        UsdSendEstimateIssue.liquidity => 'amount_exceeds_liquidity',
        UsdSendEstimateIssue.restricted => 'restricted',
        _ => 'route_unavailable',
      });
    }
  }

  /// The one line a blocking estimate refusal shows under the card.
  String _estimateBlockText(
      UsdSendEstimateIssue issue, Object? cause, BigInt units) {
    final l10n = context.l10n;
    switch (issue) {
      case UsdSendEstimateIssue.belowMinimum:
        // The route's minimum when it is known and this amount is under
        // it; a minimum the route moved past its limits reads generically.
        final d = _destination;
        final min = d == null ? null : _routeMinimums[d.id];
        return min != null && units < min
            ? l10n.usdSendMinimum(_formatMinimum(min))
            : l10n.routeAmountTooSmallGeneric;
      case UsdSendEstimateIssue.aboveMaximum:
        return l10n.routeAmountTooLargeGeneric;
      case UsdSendEstimateIssue.liquidity:
        return l10n.routeAmountLiquidity;
      case UsdSendEstimateIssue.restricted:
        // The restriction's own words, never a failure.
        if (cause is CapabilityUnavailableException) {
          return cause.decision.messageIn(l10n);
        }
        return l10n.swapRouteTemporarilyUnavailable;
      case UsdSendEstimateIssue.unavailable:
      case UsdSendEstimateIssue.transient:
      case UsdSendEstimateIssue.unknown:
        return l10n.swapRouteTemporarilyUnavailable;
    }
  }

  /// The picked coin's own smallest send ([usdSendRouteMinimumUnits]),
  /// read once per sheet and bounded by [_kLimitsWait]; null when its
  /// limits name none or could not be read in time (the quote is then
  /// the enforcement). A read that lands rebuilds the gates.
  Future<BigInt?> _routeMinimumFor(UsdSendDestination d) {
    if (_routeMinimums.containsKey(d.id)) {
      return Future.value(_routeMinimums[d.id]);
    }
    return _routeMinimumReads[d.id] ??= () async {
      BigInt? minimum;
      var read = false;
      try {
        final limits = await ref
            .read(usdSendRouteLimitsProvider)(usdSendRouteKey(d))
            .timeout(_kLimitsWait);
        minimum = usdSendRouteMinimumUnits(limits);
        read = true;
      } catch (_) {
        // Unread limits leave the quote authoritative; asked again later.
      }
      _routeMinimumReads.remove(d.id);
      if (read) {
        _routeMinimums[d.id] = minimum;
        if (mounted) setState(() {});
      }
      return minimum;
    }();
  }

  static String _formatOut(double v) {
    if (v >= 1) return v.toStringAsFixed(2);
    final s = v.toStringAsFixed(8);
    return s.replaceFirst(RegExp(r'0+$'), '').replaceFirst(RegExp(r'\.$'), '');
  }

  Widget _reviewPage(AppColorsExtension c) {
    final l10n = context.l10n;
    final destination = _destination;
    final addr = _address.text.trim();
    // The From row reads what the send can spend, as on the amount step:
    // the Max (Dollars plus reachable venue cash, net of the move costs).
    ref.watch(usdBalanceProvider);
    ref.watch(investmentsSpendableProvider);
    final available = _reachUsd;
    final units = _amountBaseUnits;
    final heroText = units == null ? '0.00' : _formatUsdUnits(units);
    final waiting = _resolvingDrain || _estimateLoading;
    // Not before the route has priced this amount, and never for an
    // amount or coin it refused: venue cash must not start home for a
    // send that cannot go.
    final canSend = !_processing &&
        !waiting &&
        _estimateBlock == null &&
        _completedSteps.containsAll({_kAmountStep, _kSendToStep}) &&
        _recipientReady &&
        _amountValid;

    // The coin's minimum can land after Review opened: an amount under it
    // says so here (Send is already off through the amount gate).
    final belowMinimum =
        units != null && units > BigInt.zero && units < _minBaseUnits;
    final reviewError = _error ??
        _drainError ??
        _estimateBlock ??
        (belowMinimum ? _minimumText : null);

    final feeRows = <Widget>[];
    // A refusal is said once, under the card, never as the fee.
    if (destination != null && _estimateBlock == null) {
      if (_estimateError != null) {
        feeRows.add(GestureDetector(
          onTap: () => unawaited(_fetchEstimate()),
          child: SendReviewErrorRow(
              label: l10n.youReceive, error: _estimateError!),
        ));
      } else {
        final out = _estimateOut;
        feeRows.add(SendReviewKVRow(
          label: l10n.youReceive,
          value: out == null
              ? l10n.sendCalculatingEllipsis
              : '≈ ${_formatOut(out)} ${destination.displaySymbol}',
          muted: true,
        ));
        if (out != null) {
          // The route's whole cost, when both legs are dollars: what goes
          // in less what is quoted out.
          final sent = _amountUsd;
          final stable = const {'USDC', 'USDT', 'USDB'}
              .contains(destination.assetCode.toUpperCase().split('.').first);
          final fee = stable ? sent - out : 0.0;
          feeRows
            ..add(SizedBox(height: 10.h))
            ..add(SendReviewNote(
                text: fee > 0
                    ? l10n.sendLiveQuoteProviderWithFee(
                        'Orchestra', '\$${fee.toStringAsFixed(2)}')
                    : l10n.sendLiveQuoteProvider('Orchestra')));
        }
      }
    }

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Hero amount, chromeless, as on the bitcoin Review. For
                // 100% it becomes the exact balance once it is read.
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 10.h),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.center,
                    child: Text('\$$heroText',
                        style: sendHeroAmountStyle(c.textPrimary)),
                  ),
                ),
                // What the recipient gets, changeable up to the last tap.
                if (destination != null) ...[
                  SizedBox(height: 4.h),
                  Center(child: _destinationChip(destination)),
                ],
                SizedBox(height: 20.h),
                // ─── From and To, two squares (the Bitcoin Send's
                // Review layout, send_contacts_list.dart) ───
                SendReviewRoute(
                  // The dollar balance as a source wears the Investments
                  // arrow, never the USDB coin.
                  fromVisual: KuteActionCardIcon(kInvestmentsIcon,
                      size: SendReviewRoute.visualSize),
                  fromTitle: l10n.assetDollars,
                  fromLine: l10n.sendAvailableBalanceSubtitle(
                      '\$${available.toStringAsFixed(2)}'),
                  toVisual: destination == null
                      ? const SizedBox.shrink()
                      : SendBrantaPayeeVisual(
                          address: addr,
                          brantaRail: _brantaRail(destination),
                          size: kKuteActionCardVisualSize,
                          child: _destinationMark(destination,
                              size: kKuteActionCardVisualSize),
                        ),
                  address: addr,
                  brantaRail:
                      destination == null ? null : _brantaRail(destination),
                  // No line under the address: the coin chip over the
                  // squares already names the coin and its network, and
                  // the mark wears the network's badge.
                  expanded: _reviewToExpanded,
                  onToggle: () =>
                      setState(() => _reviewToExpanded = !_reviewToExpanded),
                  onCopied: () => TrackingService.track(
                      'pay_review_address_copied',
                      params: {'address_type': 'usd_recipient'}),
                ),
                if (feeRows.isNotEmpty) ...[
                  SizedBox(height: 14.h),
                  SendReviewCard(
                    padding:
                        EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
                    child: Column(children: feeRows),
                  ),
                ],
                if (reviewError != null) ...[
                  SizedBox(height: 14.h),
                  SendRecipientError(message: reviewError),
                ],
              ],
            ),
          ),
        ),
        // Venue cash coming home for the send: its steps, each leg on its
        // own line, then the send. They grow in, never popping in. Above the
        // action, whose footnote keeps the room clear of the floating bar.
        StepsReveal(
          child: _stepsMoveId != null && _processing && _error == null
              ? Consumer(builder: (context, ref, _) {
                  final move = ref
                      .watch(multiSourceMovesProvider)
                      .where((m) => m.id == _stepsMoveId)
                      .firstOrNull;
                  return move == null
                      ? const SizedBox.shrink()
                      // The send's own failure tap is the stop's
                      // ([_sendFailedFeedback]).
                      : MoveStepsSection(move: move, failureHaptic: false);
                })
              : null,
        ),
        SizedBox(height: 16.h),
        // The bitcoin send's rubber band, on the same block: it eases up
        // while venue cash comes home and the quote is made, holds through
        // the step-up, pulls harder while the dollars go out, and lets go
        // softly on a stop. A send that goes out snaps it, and the sheet
        // closes once the snap has played.
        SendRubberBand(
          busy: _processing,
          authorising: _approving,
          succeeded: _sent,
          expected: const Duration(seconds: 6),
          child: SendReviewAction(
            label: _processing
                ? l10n.sendSendingEllipsis
                : _retryPull && _error != null
                    ? l10n.retry
                    // Investments says Withdraw, never Send (founder).
                    : l10n.withdraw,
            loading: _processing,
            onPressed: canSend ? _confirmSend : null,
            // Off only while the fee is still being read.
            disabledLabel: l10n.barNeedWait,
            footnote: (_stepsMoveId == null ? _pullProgress : null) ??
                (waiting
                    ? l10n.sendWaitForFee
                    : l10n.sendFundsLeaveYourWalletImmediately),
          ),
        ),
      ],
    );
  }

  Widget _destinationMark(UsdSendDestination destination,
          {required double size}) =>
      usdSendDestinationMark(destination, size: size);

  // ─── Navigation ───────────────────────────────────────────────────

  void _advanceTo(int target, {required int completed}) {
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() {
      _completedSteps.add(completed);
      _error = null;
    });
    _animateTo(target);
  }

  void _animateTo(int target) {
    final reduceMotion =
        MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    if (reduceMotion) {
      _pageCtrl.jumpToPage(target);
    } else {
      // ignore: discarded_futures
      _pageCtrl.animateToPage(
        target,
        duration: const Duration(milliseconds: 360),
        curve: Curves.easeOutCubic,
      );
    }
  }

  /// First tap on a later step goes back one page; on Send to it closes.
  void _onLeadingTap() {
    if (_processing) return;
    if (_step <= _kSendToStep) {
      Navigator.of(context).maybePop();
      return;
    }
    HapticFeedback.selectionClick();
    setState(() {
      _completedSteps.remove(_step);
      _error = null;
    });
    _animateTo(_step - 1);
  }

  /// Review → send. The settlement runner quotes and goes straight into
  /// the step-up prompt; the Review page is the decision.
  void _confirmSend() {
    // `usd_send_confirmed` fires in _send once the local gates pass, so
    // a tap that is refused (in flight, bad address, bad amount) does
    // not count as a confirmation.
    setState(() {
      _error = null;
    });
    // ignore: discarded_futures
    _send();
  }

  // ─── The send ─────────────────────────────────────────────────────

  /// Completed dollar sends to [address] for [destination] (this one
  /// included) from the activity rows; null when they cannot say.
  int? _coinSendCount(
      String address, UsdSendDestination destination, String orderId) {
    try {
      return coinAddressSendCount(ref.read(swapOrdersProvider),
          address: address,
          coinTo: destination.assetCode,
          networkTo: destination.chain,
          orderId: orderId);
    } catch (_) {
      return null;
    }
  }

  /// Tap to settlement, in order:
  ///
  ///   1. Local gates: a destination, an address it accepts, an amount
  ///      between the minimum and the balance (or the resolved 100%).
  ///      Any of these failing stops here and moves nothing.
  ///   2. The wallet's own Spark address is resolved as the
  ///      REFUND target. Failing to resolve it throws before any quote.
  ///   3. `HotSettlement.plan` with the route `spark:USDB → chain:asset`
  ///      and `destination: null` (an external recipient), then
  ///      `runner.run`, which checks route availability, persists the
  ///      operation, quotes, steps up, prepares and funds.
  ///   4. `prepareSpark` asks the SDK for a TOKEN payment of exactly the
  ///      verified quote's `amountIn` base units, and refuses unless the
  ///      SDK echoes back the same deposit address, the same amount and
  ///      the same token identifier.
  ///   5. `sendSpark` sends that prepared payment and nothing else.
  ///
  /// Every step can only fail by throwing, and the catch below shows the
  /// failure. There is no second rail in this file.
  Future<void> _send() async {
    if (_processing) return;
    final destination = _destination;
    if (destination == null || !_recipientReady) return;
    final amountBaseUnits = _amountBaseUnits;
    if (amountBaseUnits == null || !_amountValid) {
      final exceeds = amountBaseUnits != null &&
          !_drain &&
          amountBaseUnits > _reachBaseUnits;
      TrackingService.moneyFlowError(
          'usd_send', exceeds ? 'insufficient_funds' : 'below_minimum');
      setState(() {
        _error = exceeds
            ? context.l10n.usdSendNotEnough
            : _minimumText;
      });
      _sendFailedFeedback();
      return;
    }
    final recipient = _address.text.trim();
    // The payee Branta verified on this Review (from memory, never a
    // lookup), stored with the payment once it goes out.
    final payeeRail = _brantaRail(destination);
    final confirmedPayee = brantaVerifiedPayeeShown(recipient, payeeRail);
    // Dollars only ever for the analytics bucket and the step-up sheet;
    // the money itself is the BigInt above.
    final usdForDisplay = amountBaseUnits.toDouble() / 1e6;

    TrackingService.moneyFlowSubmitted('usd_send',
        event: 'usd_send_confirmed',
        props: {
          'asset': destination.assetCode,
          'chain': destination.chain,
          'network': destination.chain,
          ..._flowInputs(),
        });

    // Dollars first: when they do not hold the amount, the shortfall
    // comes home from venue cash. The send's ONE approval comes before
    // any of it moves (founder rule: money moves only after the person
    // accepts): declined, nothing is pulled and nothing is sent; accepted,
    // the pull and then the send run under that same grant, never a
    // second prompt. Nothing is sent until Dollars hold the whole amount.
    if (_retryPull && _error != null && _moveId != null) {
      trackMultiSourceMoveRetry(
          MultiSourceMoveStore.get(_moveId!)?.remainingUsd ?? 0);
    }
    _retryPull = false;
    AuthGrant? approved;
    if (!_drain && amountBaseUnits > _availableBaseUnits) {
      var declined = false;
      final ready = await _pullVenueCash(
          usdForDisplay, amountBaseUnits, destination, approve: () async {
        approved = await _approveBeforeVenueCash(
            destination, recipient, amountBaseUnits, usdForDisplay);
        declined = approved == null;
        return !declined;
      });
      if (!ready) {
        approved?.revoke();
        if (declined) {
          // As a step-up declined at the send: nothing moved, no tap.
          TrackingService.sendFailed(
            flow: 'usd_send',
            network: destination.chain.toLowerCase(),
            asset: destination.assetCode.toLowerCase(),
            error: 'declined',
            walletKind: _walletKind(),
            provider: 'orchestra',
            amountUsd: usdForDisplay,
            amount: usdForDisplay,
            currency: 'USD',
            amountFiat: usdForDisplay,
            stage: 'sign',
            destination: sendDestType(SendDestType.coinAddress),
          );
          TrackingService.moneyFlowError('usd_send',
              const SettlementStopped(SettlementStopReason.declined));
        }
        return;
      }
    } else if (_moveUsd != usdForDisplay) {
      _moveId = null;
    }

    // Outcome analytics: one `send_completed` / `send_failed` per send
    // that passed the gates above.
    final sendNetwork = destination.chain.toLowerCase();
    final sendAsset = destination.assetCode.toLowerCase();
    final walletKind = _walletKind();

    TrackingService.track('usd_send_initiated', params: {
      'asset': destination.assetCode,
      'chain': destination.chain,
      'network': destination.chain,
      'amount_bucket': TrackingService.usdBucket(usdForDisplay),
      ...TrackingService.exactUsd('amount_usd', usdForDisplay),
      'provider': 'orchestra',
    });
    TrackingService.swapInitiated(
      fromCoin: kOrchestraUsdAssetCode,
      toCoin: destination.assetCode,
      provider: 'orchestra',
      amountUsd: usdForDisplay,
    );

    var sendDone = false;
    setState(() {
      _processing = true;
      _sent = false;
      _error = null;
    });

    final destAsset = orchestraAssetCodeFor(destination.assetCode);
    try {
      final refundAddress = await ref.read(sparkSelfAddressProvider.future);
      final runner = await HotSettlement.runner();
      final settled = await runner.run(HotSettlement.plan(
        ref.read,
        flow: SettlementFlow.sendExternal,
        route: RouteKey(
          fromChain: kOrchestraUsdChain,
          fromAsset: kOrchestraUsdAssetCode,
          toChain: destination.chain,
          toAsset: destAsset,
        ),
        source: SettlementAccountKind.sparkHot,
        destination: null,
        externalRecipient: recipient,
        amountUsd: usdForDisplay,
        requestQuote: (key) => HotSettlement.quote(
          ref.read,
          OrchestraQuoteRequest(
            sourceChain: kOrchestraUsdChain,
            sourceAsset: kOrchestraUsdAssetCode,
            destinationChain: destination.chain,
            destinationAsset: destAsset,
            // The typed digits (or the resolved 100%), in the token's own
            // base units. This is the only amount in the whole path.
            amountBaseUnits: amountBaseUnits,
            recipientAddress: recipient,
            refundAddress: refundAddress,
            recipientKind: RecipientKind.external,
          ),
          flow: 'send_dollars',
          idempotencyKey: key,
        ),
        stepUp: (auth) async {
          // Venue cash came home for this send under its one approval:
          // the send goes under that same grant, with no second prompt,
          // only within what was approved (else nothing is sent).
          final held = approved;
          if (held != null) {
            return OrchestraGrants.takeSend(held, auth,
                asset: kOrchestraUsdAssetCode);
          }
          if (!mounted) return false;
          // The person decided on Review and the step-up prompt below is
          // the confirmation. The runner's own drift check still refuses
          // a quote that moved against them.
          final intent = OrchestraGrants.settlement(
            auth,
            action: SensitiveAction.send,
            asset: kOrchestraUsdAssetCode,
          );
          final grant =
              await _askApproval(intent, auth.amountIn.toDouble() / 1e6);
          if (grant == null) return false;
          try {
            AuthGrants.consume(grant, intent);
            return true;
          } on AuthGrantException {
            return false;
          }
        },
        // The token-aware funding leg. It decides WHICH BALANCE PAYS
        // from the verified quote's source asset and holds the SDK's
        // reply to an equality echo on the token identifier, so this is
        // a dollar payment or it is no payment at all.
        prepareFunding: (verifiedQuote, _) =>
            HotSettlement.prepareSpark(ref.read, verifiedQuote),
        fund: (verifiedQuote, prepared) async {
          final paymentId = await HotSettlement.sendSpark(ref.read, prepared);
          // The exchange row below tells the story once; without this
          // the raw token transfer would tell it a second time.
          PolymarketSparkTxsService.tag(paymentId);
          return SettlementFundingProof.spark(paymentId);
        },
      ));

      final orchQuote = settled.quote.quote;
      final sentUsd = settled.quote.amountIn.toDouble() / 1e6;
      final orderId = settled.orderId ?? orchQuote.quoteId;
      final estOut = orchestraAmountToDouble(
          orchQuote.estimatedOut, destination.assetCode,
          chain: destination.chain);

      // The deposit leg is written in DOLLARS, two decimals. Writing it
      // with the bitcoin divisor is the bug the dollar rows exist to
      // make impossible.
      final exchange = SwapOrder(
        activityDirection: 'send',
        id: orderId,
        coinFrom: kOrchestraUsdAssetCode,
        networkFrom: 'SPARK',
        coinTo: destination.assetCode,
        networkTo: destination.chain.toUpperCase(),
        depositAddress: orchQuote.depositAddress,
        depositAmount: sentUsd.toStringAsFixed(2),
        withdrawalAmount: estOut.toStringAsFixed(2),
        status: 'exchanging',
        timestamp: DateTime.now().millisecondsSinceEpoch,
        withdrawalAddress: recipient,
        depositMin: '0',
        depositMax: '0',
        rate: '0',
        refundAddress: settled.operation.refund?.address ?? refundAddress,
        provider: 'Orchestra',
        walletId: ref.read(settingsProvider).activeWalletId,
        operationId: settled.operation.operationId,
      );
      // The send is the last leg of its multi-source move: one row.
      MultiSourceMoveStore.attachFinal(_moveId, settled.operation.operationId);
      _moveId = null;
      await ref.read(swapOrdersProvider.notifier).addExchange(exchange);
      ref
          .read(walletTransactionCacheProvider.notifier)
          .mergeSwapOrder(exchange);
      // A payee Branta verified: kept with the order, so its row and
      // receipt show the logo and name (branta_payee_records.dart).
      if (confirmedPayee != null) {
        unawaited(ref
            .read(brantaPayeeRecordsProvider.notifier)
            .record(
                paymentIds: [orderId, settled.operation.operationId],
                payee: confirmedPayee,
                rail: payeeRail)
            .then((_) {}, onError: (_) {}));
      }
      // Backend attribution for the REAL order only — a quote id (q_…)
      // would create a row the completion can never reconcile with.
      if (orderId.startsWith('ord_')) {
        // ignore: unawaited_futures
        AffiliateService.logProviderEvent(
          provider: 'orchestra',
          providerOrderId: orderId,
          status: 'pending',
          sourceAsset: kOrchestraUsdAssetCode,
          sourceAmount: sentUsd,
          destinationAsset: destination.assetCode,
          destinationAmount: estOut,
        );
      }
      BackgroundSyncService().syncNow();
      TrackingService.track('usd_send_completed', params: {
        'asset': destination.assetCode,
        'chain': destination.chain,
        'network': destination.chain,
        'amount_bucket': TrackingService.usdBucket(sentUsd),
        ...TrackingService.exactUsd('amount_usd', sentUsd),
        'order_id': orderId,
        'provider': 'orchestra',
      });
      // Deposit submitted: the user's send is done (delivery is the
      // swap lifecycle's). For a dollar destination the route's whole
      // cost is what went in less the quoted output.
      sendDone = true;
      final feeUsd = estOut > 0 ? sentUsd - estOut : null;
      TrackingService.sendCompleted(
        flow: 'usd_send',
        network: sendNetwork,
        asset: sendAsset,
        walletKind: walletKind,
        provider: 'orchestra',
        amountUsd: sentUsd,
        amount: estOut > 0 ? estOut : sentUsd,
        currency: 'USD',
        amountFiat: usdForDisplay,
        feeUsd: feeUsd != null && feeUsd >= 0 ? feeUsd : null,
        dedupeKey: settled.operation.operationId,
        // Where it went: a coin address, and whether this device sent
        // there before (its own activity rows; never the address).
        destination: {
          ...sendDestType(SendDestType.coinAddress),
          ...sendDestRepeat(_coinSendCount(recipient, destination, orderId)),
        },
      );
      TrackingService.moneyFlowFinished('usd_send');

      if (!mounted) return;
      final detail = settled.registered
          ? context.l10n.moveConversionOngoing
          : context.l10n.settlementRegistering;
      // The band snaps, and is seen doing it, while the button still
      // spins; then the sheet closes into the confirmation.
      setState(() => _sent = true);
      await RubberBand.settle(context);
      if (!mounted) return;
      _showSent(destination,
          amountUnits: settled.quote.amountIn,
          recipient: recipient,
          verifiedPayee: confirmedPayee?.name,
          detail: detail);
    } catch (e) {
      // NOTHING IS RETRIED HERE, on any rail. A declined step-up is
      // silent (the user said no); everything else shows why and leaves
      // the dollar balance exactly where it was.
      TrackingService.swapFailed(
        fromCoin: kOrchestraUsdAssetCode,
        toCoin: destination.assetCode,
        provider: 'orchestra',
        reason:
            e is SettlementStopped ? 'settlement_${e.reason.name}' : 'error',
        fromNetwork: kOrchestraUsdChain.toLowerCase(),
        toNetwork: sendNetwork,
        venue: 'orchestra',
        fromAmount: usdForDisplay,
        amountUsd: usdForDisplay,
      );
      // One outcome per send: a decline (step-up refused) reports as
      // `user_cancelled`; a replaced quote goes back for another tap and
      // is not an outcome; a throw after the deposit was submitted is
      // UI only (send_completed already fired).
      final stopped = e is SettlementStopped ? e.reason : null;
      if (!sendDone && stopped != SettlementStopReason.quoteReplaced) {
        TrackingService.sendFailed(
          flow: 'usd_send',
          network: sendNetwork,
          asset: sendAsset,
          error: stopped == SettlementStopReason.declined
              ? 'declined'
              : stopped != null
                  ? 'settlement_${stopped.name}'
                  : e,
          walletKind: walletKind,
          provider: 'orchestra',
          amountUsd: usdForDisplay,
          amount: usdForDisplay,
          currency: 'USD',
          amountFiat: usdForDisplay,
          stage: switch (stopped) {
            SettlementStopReason.declined => 'sign',
            SettlementStopReason.quoteExpired ||
            SettlementStopReason.routeUnavailable ||
            SettlementStopReason.blockedPending =>
              'quote',
            _ => 'settle',
          },
          destination: sendDestType(SendDestType.coinAddress),
        );
        TrackingService.moneyFlowError('usd_send', e);
      }
      // An approval the send never used dies with it.
      approved?.revoke();
      if (!mounted) return;
      if (e is SettlementStopped && e.reason == SettlementStopReason.declined) {
        setState(() {
          _processing = false;
        });
        return;
      }
      setState(() {
        _processing = false;
        _error = HotSettlement.messageFor(e, context.l10n) ??
            context.l10n.usdSendFailed;
      });
      _sendFailedFeedback();
    }
  }

  /// The send failed (an error is shown): the soft release every money
  /// action ends with, played once the Send block's band has let go
  /// ([moneyFailureFeedbackAfterBand]; the band itself stays quiet, as its
  /// stop may be a declined step-up). Never for a declined step-up.
  void _sendFailedFeedback() =>
      moneyFailureFeedbackAfterBand(() => mounted && _processing);

  /// The send's one step-up prompt for [intent] ([usd] in its reason).
  /// Null when declined.
  Future<AuthGrant?> _askApproval(SensitiveIntent intent, double usd) async {
    if (mounted) setState(() => _approving = true);
    try {
      final seam = debugUsdSendApproval;
      if (seam != null) return await seam(intent);
      if (!mounted) return null;
      return await requireFreshAuthGrant(
        context,
        ref,
        intent: intent,
        reason: context.l10n.stepUpReasonSend('\$${usd.toStringAsFixed(2)}'),
        amountUsd: usd,
      );
    } finally {
      if (mounted) {
        setState(() => _approving = false);
      } else {
        _approving = false;
      }
    }
  }

  /// The send's ONE approval when venue cash must come home for it, asked
  /// before any of that cash moves ([OrchestraGrants.sendWithVenueCash]):
  /// this wallet, [recipient], the route to [destination] and at most
  /// [units]. The send then runs under it with no second prompt. Null
  /// when declined (or no spending wallet): nothing moves.
  Future<AuthGrant?> _approveBeforeVenueCash(UsdSendDestination destination,
      String recipient, BigInt units, double usd) async {
    final String walletId;
    try {
      walletId = HotSettlement.spendingWalletId(ref.read);
    } catch (_) {
      return null;
    }
    return _askApproval(
        OrchestraGrants.sendWithVenueCash(
          walletId: walletId,
          recipient: recipient,
          routeLabel: usdSendRouteKey(destination).label,
          asset: kOrchestraUsdAssetCode,
          amountMax: units,
        ),
        usd);
  }

  /// Brings the shortfall of [usd] home from venue cash and waits,
  /// bounded, for Dollars to hold it. True to go on with the send; false
  /// when it stopped (the reason is on screen, and whatever was pulled
  /// stays in Dollars: the send never goes twice).
  ///
  /// [approve] asks the send's one approval BEFORE any leg goes (after the
  /// minimum below, so a send that would be refused asks nothing). False
  /// (declined): nothing moved, the sheet goes back quietly.
  ///
  /// The send is the last stage, so it is held to its route's minimum
  /// ([units] against [destination]'s) before any leg goes: venue cash is
  /// never brought home for a send that would be refused. A leg that does
  /// not go stops the send at once (the band lets go and the one failure
  /// tap plays) even while other legs are still on their way: their money
  /// comes home to Dollars, the line under the card says where it is,
  /// and Retry takes only what is missing.
  Future<bool> _pullVenueCash(
      double usd, BigInt units, UsdSendDestination destination,
      {required Future<bool> Function() approve}) async {
    final pull = ++_pullSeq;
    setState(() {
      _processing = true;
      _error = null;
      _stepsMoveId = null;
    });
    final minimum = await _routeMinimumFor(destination);
    if (!mounted) return false;
    if (minimum != null && units < minimum) {
      TrackingService.moneyFlowError('usd_send', 'below_minimum');
      setState(() {
        _processing = false;
        _error = context.l10n.usdSendMinimum(_formatMinimum(minimum));
      });
      _sendFailedFeedback();
      return false;
    }
    // The send's one approval, before any venue cash moves.
    final approved = await approve();
    if (!mounted) return false;
    if (!approved) {
      setState(() {
        _processing = false;
        _pullProgress = null;
      });
      return false;
    }
    VenueCashPlan? planned;
    final reported = <VenueCashLegOutcome>[];
    String? stoppedText;
    VenueCashPullOutcome? outcome;
    try {
      if (_moveUsd != usd) _moveId = null;
      outcome = await ref.read(venueCashPullerProvider).pullShortfall(
            neededUsd: usd,
            forAction: VenueCashFor.send,
            moveId: _moveId,
            onPlanned: (plan) {
              planned = plan;
              if (!mounted || plan.pulls.isEmpty) return;
              setState(() =>
                  _pullProgress = venueCashProgressText(context.l10n, plan));
            },
            // The move's steps take the line from here (its record holds
            // them, live as each leg lands and the send goes). A Retry
            // tapped while legs are still on their way continues it.
            onStarted: (id) {
              _moveId = id;
              _moveUsd = usd;
              if (mounted) setState(() => _stepsMoveId = id);
            },
            onLeg: (leg) {
              reported.add(leg);
              if (leg.ok || stoppedText != null) return;
              if (!mounted || pull != _pullSeq || !_processing) return;
              final plan = planned;
              stoppedText = (plan == null
                      ? null
                      : venueCashStoppedEarlyText(
                          context.l10n, plan, reported)) ??
                  context.l10n.usdSendFailed;
              _stopPull(stoppedText!);
            },
          );
    } catch (_) {
      outcome = null;
    }
    if (outcome?.moveId != null) {
      _moveId = outcome!.moveId;
      _moveUsd = usd;
    }
    if (!mounted) return false;
    if (stoppedText != null) {
      // Already stopped when the leg failed. The legs still on their way
      // have answered now: the line says where the money really is, while
      // nothing else took the screen since.
      if (pull == _pullSeq && !_processing && _error == stoppedText) {
        final done = outcome;
        _retryPull = done == null || done.failedLegs.isNotEmpty;
        final text =
            done == null ? null : venueCashStoppedText(context.l10n, done);
        if (text != null) setState(() => _error = text);
      }
      return false;
    }
    if (pull != _pullSeq) return false;
    if (outcome != null && outcome.dollarsCover) {
      setState(() => _pullProgress = null);
      return true;
    }
    // A leg that did not go: Retry pulls only what it left behind.
    _retryPull = outcome != null && outcome.failedLegs.isNotEmpty;
    TrackingService.moneyFlowError(
        'usd_send',
        outcome == null || !outcome.plan.covers
            ? 'insufficient_funds'
            : 'venue_cash_pending');
    setState(() {
      _processing = false;
      _pullProgress = null;
      _stepsMoveId = null;
      _error = (outcome == null
              ? null
              : venueCashStoppedText(context.l10n, outcome)) ??
          (outcome != null && !outcome.plan.covers
              ? context.l10n.usdSendNotEnough
              : context.l10n.usdSendFailed);
    });
    _sendFailedFeedback();
    return false;
  }

  /// A leg did not go while others may still be on their way: the send
  /// stops now ([message] says where the money is), the band lets go and
  /// the one failure tap plays. Retry takes the remainder.
  void _stopPull(String message) {
    _retryPull = true;
    TrackingService.moneyFlowError('usd_send', 'venue_cash_pending');
    setState(() {
      _processing = false;
      _pullProgress = null;
      _stepsMoveId = null;
      _error = message;
    });
    _sendFailedFeedback();
  }

  /// The result sheet over the screen the Withdraw sheet sat on: the
  /// dollars that went in ([amountUnits], the quote's exact input) and
  /// the address they went to.
  void _showSent(UsdSendDestination destination,
      {required BigInt amountUnits,
      required String recipient,
      String? verifiedPayee,
      String? detail}) {
    final navigator = Navigator.of(context);
    final l10n = context.l10n;
    // `true`: the send went out, so the Withdraw sheet under it closes.
    navigator.pop(true);
    pushKuteSuccessOverlay(
      navigator: navigator,
      overlay: KuteConfirmation(
        message: l10n.confirmationSentToWallet(
            '${destination.displaySymbol} · ${destination.chainDisplayName}'),
        amount: '\$${_formatUsdUnits(amountUnits)}',
        // A payee Branta verified on the Review is named in place of the
        // address, with the Review's line under it.
        contextLine: verifiedPayee != null && verifiedPayee.isNotEmpty
            ? l10n.confirmationSentToRecipient(verifiedPayee)
            : recipient.isEmpty
                ? null
                : l10n.confirmationSentToRecipient(
                    PaymentTransactionOverlay.shortRecipient(recipient)),
        verified: verifiedPayee != null && verifiedPayee.isNotEmpty
            ? const SendVerifiedByBranta()
            : null,
        detail: detail,
        onDone: navigator.pop,
      ),
    );
  }
}
