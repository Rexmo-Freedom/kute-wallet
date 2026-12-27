import 'package:kute/screens/shared/desk_lists.dart'
    show ActivityDayColumns;
import 'package:kute/screens/shared/orchestra_swap_refund_action.dart';
import 'package:kute/screens/shared/sal_sprite.dart';
import 'package:kute/screens/shared/multi_source_move_activity.dart';
import 'package:kute/screens/shared/cctp_refund_outcome.dart'
    show CctpRefundOutcome;
import 'package:kute/screens/shared/move_steps_view.dart'
    show MoveStepsSection, SwapRowStepsSection;
import 'package:kute/screens/shared/venue_cash_pull_copy.dart';
import 'package:kute/screens/shared/pending_bitcoin_purchase_continue.dart'
    show continuePendingBitcoinPurchase, pendingPurchaseWaitingUsd;
import 'package:kute/services/one_balance/buy_bitcoin_fanout.dart'
    show initialDollarsRetryable, retryInitialDollarsPurchase;
import 'package:kute/services/one_balance/dollars_to_bitcoin_purchase.dart'
    show kDollarsToBtcRoute;
import 'package:kute/providers/usd_account_provider.dart'
    show usdBalanceReadingProvider;
import 'package:kute/services/one_balance/pending_bitcoin_purchase.dart'
    show bitcoinPurchaseFinisherProvider, pendingBitcoinPurchasesProvider;
import 'package:kute/services/one_balance/multi_source_move.dart';
import 'package:kute/services/one_balance/move_steps.dart' show MoveSteps;
import 'package:kute/services/orchestra/own_spark_arrivals.dart';
import 'package:kute/services/orchestra/own_bitcoin_deliveries.dart';
import 'package:kute/services/orchestra/settlement_funding_legs.dart'
    show fundingLegsOf;
import 'package:kute/services/one_balance/venue_cash_source.dart'
    show
        VenueCashDestination,
        VenueCashFor,
        VenueCashPlan,
        venueCashPullerProvider;
import 'package:kute/screens/shared/activity_row_copy.dart';
export 'package:kute/screens/shared/activity_row_copy.dart' show ActivityFlow;
import 'package:kute/helpers/swap_activity.dart';
import 'package:kute/providers/dollars_yield_provider.dart'
    show watchIsDollarsYield;
import 'package:kute/providers/bitcoin_labels_provider.dart';
import 'package:kute/screens/shared/bitcoin_labels.dart';
import 'package:kute/screens/shared/bitcoin_performance_comparison.dart';
import 'package:kute/screens/shared/fee_copy.dart';
import 'package:kute/providers/cash_app_payment_window_provider.dart';
import 'package:kute/helpers/cash_app_purchase_session.dart';
import 'package:kute/helpers/cash_app_destination.dart';
import 'package:kute/helpers/cash_app_status.dart' show cashAppStatusLabel;
import 'package:kute/services/api/orchestra_api.dart' show OrchestraService;
import 'package:kute/screens/home/components/deposit_sheet.dart'
    show MoveLockedSide, showDepositSheet;
import 'package:kute/helpers/auth_grant.dart';
import 'package:kute/helpers/require_fresh_auth.dart';
import 'package:kute/helpers/venue_intents.dart' show DirectLegGrants;
import 'package:kute/helpers/user_error_copy.dart';
import 'package:kute/providers/wallet_scoped_bitcoin_config_provider.dart'
    show pickSpendingWallet;
import 'package:kute/services/mempool_address_service.dart'
    show MempoolAddressService;
import 'package:kute/services/tx_fiat_snapshot_service.dart';
import 'dart:async';
import 'dart:math';
import 'package:kute/models/onchain_types.dart';
import 'package:kute/helpers/formatters/polymarket_amount_formatter.dart'
    show formatDollars;
import 'package:kute/helpers/common_operation_methods.dart';
import 'package:kute/helpers/extension.dart';
import 'package:kute/helpers/kute_dog_asset.dart';
import 'package:kute/services/onramp_visibility.dart';
import 'package:kute/screens/shared/kute_bar_context.dart';
import 'package:kute/screens/shared/capability_unavailable_sheet.dart'
    show showBuyUnavailableSheet;
import 'package:kute/services/runtime_capabilities_service.dart';
import 'package:kute/services/tracking_service.dart';
import 'package:kute/services/spark_deposit_actions.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:kute/helpers/orchestra_router.dart';
import 'package:kute/services/orchestra_routes.dart'
    show
        kOrchestraUsdAssetCode,
        orchestraChainDisplayName,
        orchestraExchangeStatus;
import 'package:kute/handlers/response_handlers.dart' show Result;
import 'package:kute/helpers/orchestra_legacy_status_rules.dart'
    show legacyRowWithOrderId, replaceOrchestraRowId;
import 'package:kute/helpers/orchestra_track_exchange.dart';
import 'package:kute/models/affiliate_model.dart' show AffiliateService;
import 'package:kute/models/orchestra_model.dart' show OrchestraOrder;
import 'package:kute/models/swap_order_model.dart';
import 'package:kute/providers/address_provider.dart';
import 'package:kute/providers/asset_icon_provider.dart';
import 'package:kute/providers/spark_address_provider.dart';
import 'package:kute/providers/swap_orders_provider.dart';
import 'package:kute/providers/pending_ledger_settlement_provider.dart';
import 'package:kute/models/polymarket_model.dart'
    show Activity, ActivityType;
import 'package:kute/providers/polymarket_browse_provider.dart'
    show activityCrestIcon;
import 'package:kute/helpers/prediction_results.dart'
    show PredictionResult, predictionResults;
import 'package:kute/screens/share/brag/brag_data.dart'
    show BragWatch, BragWin, bragWonPrediction;
import 'package:kute/screens/share/cards/share_card_data.dart'
    show ReceiptCardAsset, ReceiptCardKind;
import 'package:kute/screens/share/receipt_share.dart';
import 'package:kute/screens/polymarket/market_detail_sheet.dart'
    show MarketDetailSheet;
import 'package:kute/screens/portfolio/poly_position_events.dart'
    show polyPositionEventProvider;
import 'package:kute/screens/polymarket/components/poly_crest_image.dart';
import 'package:kute/providers/polymarket_trading_provider.dart'
    show polymarketTradingProvider;
import 'package:kute/models/transactions_model.dart';
import 'package:kute/models/auth_model.dart';
import 'package:kute/providers/background_sync_provider.dart';
import 'package:kute/providers/breez_provider.dart';
import 'package:kute/providers/currency_conversions_provider.dart';
import 'package:kute/providers/transaction_search_provider.dart';
import 'package:kute/models/settings_model.dart' show WalletConfig;
import 'package:kute/providers/transactions_provider.dart';
import 'package:kute/services/polymarket_optimistic_activity_service.dart';
import 'package:kute/services/polymarket_spark_txs_service.dart';
import 'package:kute/screens/shared/app_bottom_sheet.dart';
import 'package:kute/screens/shared/custom_button.dart';
import 'package:kute/screens/shared/deposit_quick_claim.dart';
import 'package:kute/models/breez/deposit_update.dart' show sparkOutpointKey;
import 'package:kute/screens/shared/send/send_flow_widgets.dart'
    show sendShortAddress;
import 'package:kute/screens/shared/send/send_branta_payee.dart'
    show BrantaPayeeLogo, SendVerifiedByBranta;
import 'package:kute/services/branta/branta_payee_records.dart'
    show BrantaPayeeRecord, watchBrantaPayeeRecord;
import 'package:kute/services/orchestra/onetime_receive.dart'
    show isOneTimeReceiveRow;
import 'package:kute/services/support_service.dart' show openSupportChat;
import 'package:kute/screens/shared/custom_alert_dialog.dart';
import 'package:kute/screens/shared/btc_amount_text.dart';
import 'package:kute/screens/shared/message_display.dart';
import 'package:kute/screens/shared/components/receipt_parts.dart';
import 'package:kute/screens/shared/components/sheet_detail_row.dart';
import 'package:kute/screens/shared/components/tx_flow_graph.dart';
import 'package:kute/screens/shared/components/transaction_row_content.dart';
import 'package:kute/screens/shared/spark_transaction_details.dart';
import 'package:kute/theme/app_theme.dart';
import 'package:breez_sdk_spark_flutter/breez_sdk_spark.dart' as breez;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:kute/l10n/l10n.dart';
import 'package:intl/intl.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:kute/screens/shared/animations/fade_in_slide.dart';
import 'package:kute/screens/shared/animations/bouncy_touch.dart';
import 'package:kute/screens/shared/animations/premium_group_container.dart';
import 'package:kute/services/orchestra/bitcoin_receive_marks.dart';
import 'package:kute/platform/platform_caps.dart';


/// Rows an activity preview shows before "See all" (Home, Dollars, the
/// Bitcoin wallet, hardware and watch-only wallets): five, by user decision.
const int kActivityPreviewRows = 5;

class TransactionList extends ConsumerStatefulWidget {
  /// Optional override — when set, the list renders transactions
  /// from `walletTransactionCacheProvider[walletId]` directly,
  /// bypassing the active-wallet `transactionNotifierProvider`. Used
  /// by the portfolio wallet detail screen so it surfaces a hardware
  /// wallet's BDK history without flipping `activeWalletId` (which
  /// must stay on the spending wallet for Home).
  final String? walletIdOverride;

  /// When true, render the entire filtered list instead of capping at
  /// the 4 most recent rows. Home keeps the cap (compact Activity
  /// preview); the portfolio wallet detail screen overrides this so
  /// the cold-storage Activity rail surfaces the full history of the
  /// wallet without the user having to drill into a separate route.
  final bool showAll;

  /// Renders ONLY the dollar rows (the USDB token transfers on Spark).
  /// The USD tab's activity list is the dollar ledger of the spending
  /// account, not its whole history; every other surface leaves this
  /// false and sees the merged feed exactly as before. Internal name
  /// keeps the token's own identifier — the user only sees "USD".
  final bool onlyUsdb;

  /// Empty content supplied by the containing wallet surface.
  final Widget? emptyState;

  const TransactionList({
    super.key,
    this.walletIdOverride,
    this.showAll = false,
    this.onlyUsdb = false,
    this.emptyState,
    this.columns = false,
  });

  /// The Activity screen on EXPANDED: the day cards in masonry columns
  /// (ActivityDayColumns, desk_lists.dart).
  final bool columns;

  @override
  _TransactionListState createState() => _TransactionListState();
}

class _TransactionListState extends ConsumerState<TransactionList> {
  bool _reviewCheckDone = false;

  /// The txid set the last prefetch ran for, so a rebuild of the same list
  /// never re-issues the requests.
  String? _prefetchedKey;

  /// Warm mempool.space for the on-chain rows on screen, so tapping one
  /// opens a detail sheet whose flow graph is already drawable. Only
  /// confirmed on-chain rows qualify: Lightning and Spark rows have no UTXO
  /// braid, and a pending transaction is still allowed to change.
  void _prefetchOnChainDetails(List<BaseTransaction> rows) {
    final txids = <String>[];
    for (final tx in rows) {
      if (txids.length >= 10) break;
      if (tx is BitcoinTransaction) {
        if (tx.isConfirmed) txids.add(tx.id);
      } else if (tx is MempoolAddressTransaction) {
        if (tx.details.confirmed) txids.add(tx.details.txid);
      }
    }
    if (txids.isEmpty) return;
    final key = txids.join(',');
    if (key == _prefetchedKey) return;
    _prefetchedKey = key;
    // Fire and forget: the service never throws and bounds its own
    // concurrency, so nothing here can delay a frame.
    unawaited(MempoolAddressService.prefetchTransactions(txids));
  }

  Future<void> _checkForReviewPrompt(dynamic transactionState) async {
    final settings = ref.read(settingsProvider);
    if (settings.reviewDone) {
      return;
    }

    final hasRelevantTransactions =
        (transactionState.bitcoinTransactions?.isNotEmpty ?? false) ||
            (transactionState.sparkTransactions?.isNotEmpty ?? false);
    if (!hasRelevantTransactions) {
      return;
    }

    // Mark in-flight immediately so the next build doesn't fire a
    // second prompt while we're awaiting the native review sheet.
    if (mounted) {
      setState(() => _reviewCheckDone = true);
    }

    // Give the user a beat to see the new tx land before the
    // native rating sheet pops over it.
    await Future.delayed(const Duration(seconds: 5));
    if (!mounted) {
      return;
    }

    try {
      final inAppReview = InAppReview.instance;
      if (PlatformCaps.hasInAppReview && await inAppReview.isAvailable()) {
        await inAppReview.requestReview();
        TrackingService.track('review_prompted',
            params: const {'trigger': 'first_tx'});
      }
    } catch (_) {/* native sheet unavailable / rate-limited */}

    // Always mark done after attempting — even if the OS suppressed
    // the prompt (Apple's quota is 3 prompts/year). We don't want
    // to keep checking on every Activity rebuild.
    if (!mounted) {
      return;
    }
    // Never throws (the flag is updated in memory first and a failed
    // Keychain write is dropped), so nothing here can reach the zone
    // handler as a fatal.
    unawaited(ref.read(settingsProvider.notifier).setReviewDone(true));
  }

  @override
  Widget build(BuildContext context) {
    final override = widget.walletIdOverride;

    // Resolve which wallet's transactions to display. When the
    // detail screen passes an explicit override, render that wallet's
    // per-wallet cache directly (no active-wallet swap needed). Else
    // fall back to the legacy active-wallet path used by Home.
    //
    // Home and History now read the SAME source — `allTransactionsSorted`
    // — so the two never disagree on what rows exist. Earlier Home
    // used `homeTransactionsSorted` which applied an extra heuristic
    // filter (Polymarket-tagged Spark txs hidden) that History
    // didn't; the symptom was Home showing 1 row while History
    // showed 9 for the same wallet. Surfaces now differ only in
    // projection: Home takes top 4, History shows everything. This
    // is the surgical first step of the ActivityEvent refactor (see
    // `project_activity_event_refactor` memory) — the full
    // canonical-event model lands later.
    List<BaseTransaction> homeTransactionsSorted;
    bool isHardwareOrWatchOnly;
    if (override != null) {
      final cache = ref.watch(walletTransactionCacheProvider);
      final overrideTx = cache[override];
      homeTransactionsSorted =
          overrideTx?.allTransactionsSorted ?? const <BaseTransaction>[];
      final settings = ref.watch(settingsProvider);
      final w = settings.wallets
          .cast<WalletConfig?>()
          .firstWhere((x) => x?.id == override, orElse: () => null);
      isHardwareOrWatchOnly = (w?.isHardware ?? false) ||
          (w?.isWatchOnly ?? false) ||
          (w?.isExternalAddress ?? false);
    } else {
      final activeWallet =
          ref.watch(settingsProvider.select((s) => s.activeWallet));
      // Read the active wallet's per-wallet cache slot DIRECTLY
      // instead of via the StateNotifier. The notifier's `_refresh`
      // only writes state when `next != state`, and `Transaction.==`
      // compares every sublist element-wise — but the
      // `_cachedAllTransactionsSorted` cached sorted-list lives on
      // the Transaction instance and only invalidates when a NEW
      // Transaction instance is published. Reading the cache slot
      // directly side-steps that staleness path and matches what
      // the merged provider walks per slot. Same data semantics as
      // History (active wallet only), no cross-wallet aggregation.
      final activeId =
          ref.watch(settingsProvider.select((s) => s.activeWalletId));
      final cache = ref.watch(walletTransactionCacheProvider);
      // Disambiguate from `bdk.Transaction` (also in scope via
      // `package:kute/models/onchain_types.dart`).
      final activeTx = (activeId != null ? cache[activeId] : null);
      homeTransactionsSorted =
          activeTx?.allTransactionsSorted ?? const <BaseTransaction>[];
      isHardwareOrWatchOnly = (activeWallet?.isHardware ?? false) ||
          (activeWallet?.isWatchOnly ?? false) ||
          (activeWallet?.isExternalAddress ?? false);
    }

    // What this surface shows, one row per user intent. The surface
    // filters run FIRST and the leg collapse second, so a leg is only ever
    // hidden behind a row that is still on screen (see [assembleActivityRows]).
    // The spending account's multi-source moves (one row each), on every
    // list of that account: Home, and the Bitcoin tab and its "See all",
    // which name the spending wallet through the override. They carried
    // none, so a move home from both venues at once read as one
    // "Withdraw · from Investments" row per leg there. Another wallet's
    // list (a Ledger, a watch-only) never carries them.
    final spendingId = ref.watch(
        settingsProvider.select((s) => pickSpendingWallet(s)?.id));
    final moves = activityCarriesMoves(override, spendingId: spendingId)
        ? ref.watch(multiSourceMovesProvider)
        : const <MultiSourceMove>[];
    // A delivery to Spark the balance does not show yet keeps its row
    // pending: rebuild when that changes.
    ref.watch(ownSparkArrivalsProvider);
    final allSorted = assembleActivityRows(
      homeTransactionsSorted,
      ownAddresses: activityOwnSettleAddresses(ref),
      isHardwareOrWatchOnly: isHardwareOrWatchOnly,
      onlyUsdb: widget.onlyUsdb,
      moves: moves,
      walletId: override ?? ref.read(settingsProvider).activeWalletId,
      // A move over with nothing delivered has no row; its legs show.
      dissolved: moves.isEmpty ? null : watchMultiSourceMovesDissolved(ref),
      bitcoinReceiveMarks: ref.watch(bitcoinReceiveMarksProvider),
      receivedUsd: activityReceivedUsd(ref),
    );

    // A deposit waiting on the person (fee above the cap, a failed claim)
    // leads the list under Today, whenever it arrived: it is the one row
    // that needs a tap.
    final ordered = waitingDepositsFirst(allSorted);
    final recentTransactions = widget.showAll
        ? ordered
        : ordered.take(kActivityPreviewRows).toList();

    // The on-chain rows the person can tap right now: warm their explorer
    // payloads while they are still reading the list.
    _prefetchOnChainDetails(recentTransactions);

    final Map<DateTime, List<BaseTransaction>> groupedTransactions = {};
    final now = DateTime.now();
    for (var tx in recentTransactions) {
      final at = isWaitingDeposit(tx) ? now : tx.timestamp;
      final dateKey = DateTime(at.year, at.month, at.day);
      groupedTransactions.putIfAbsent(dateKey, () => []).add(tx);
    }

    final sortedDates = groupedTransactions.keys.toList()
      ..sort((a, b) => b.compareTo(a));

    if (recentTransactions.isNotEmpty && !_reviewCheckDone) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _checkForReviewPrompt(ref.read(transactionNotifierProvider));
      });
    }

    // Privacy level 2 keeps the activity rows visible but masks each
    // row's amounts (handled inside _TransactionRow). Levels 0/1 show
    // full values, so the list always renders here — no whole-list
    // "Balances hidden" placeholder.
    if (sortedDates.isEmpty) {
      return widget.emptyState ?? buildNoTransactionsFound(context);
    }

    if (widget.columns) {
      return ActivityDayColumns(
        weights: [
          for (final date in sortedDates) groupedTransactions[date]!.length + 2
        ],
        sections: [
          for (final (i, date) in sortedDates.indexed)
            FadeInSlide(
              index: i,
              child: ActivityDaySection(
                day: date,
                rows: [
                  for (final tx in groupedTransactions[date]!)
                    _buildUnifiedTransactionItem(tx, context, ref),
                ],
              ),
            ),
        ],
      );
    }

    return Column(
      children: sortedDates.asMap().entries.map((entry) {
        final date = entry.value;
        return FadeInSlide(
          index: entry.key,
          child: ActivityDaySection(
            day: date,
            rows: [
              for (final tx in groupedTransactions[date]!)
                _buildUnifiedTransactionItem(tx, context, ref),
            ],
          ),
        );
      }).toList(),
    );
  }
}

/// A deposit waiting on the person: the fee is above the automatic
/// ceiling, or its claim failed.
bool isWaitingDeposit(BaseTransaction tx) =>
    tx is SparkUnclaimedDeposit && tx.needsAction;

/// [rows] with waiting deposits first (shown under Today whenever they
/// arrived: the one row that needs a tap), the rest in their order.
List<BaseTransaction> waitingDepositsFirst(List<BaseTransaction> rows) {
  if (!rows.any(isWaitingDeposit)) return rows;
  return [
    ...rows.where(isWaitingDeposit),
    ...rows.where((tx) => !isWaitingDeposit(tx)),
  ];
}

/// One quiet line above Home's Activity while a deposit waits for a lower
/// fee: the amount and a chevron in the sheet note's grey, no tinted box.
/// Tapping opens the deposit's sheet (Claim now, Wait for a lower fee).
/// Nothing renders otherwise.
class DepositWaitingLine extends ConsumerWidget {
  const DepositWaitingLine({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeId =
        ref.watch(settingsProvider.select((s) => s.activeWalletId));
    final waiting = ref.watch(walletTransactionCacheProvider.select((cache) {
      final rows = cache[activeId]?.sparkUnclaimedDeposits ?? const [];
      for (final row in rows) {
        if (row.stage == SparkDepositStage.waitingForFee) return row;
      }
      return null;
    }));
    if (waiting == null) return const SizedBox.shrink();
    final c = context.colors;
    final visible =
        ref.watch(settingsProvider.select((s) => s.transactionValuesVisible));
    final amount = visible
        ? ref.watch(conversionProvider(waiting.amount.toInt()))
        : '••••';
    return Semantics(
      button: true,
      child: InkWell(
        onTap: () => openTransactionDetails(context, ref, waiting),
        child: Padding(
          padding: EdgeInsets.fromLTRB(28.w, 10.h, 22.w, 4.h),
          child: Row(
            children: [
              Expanded(
                  child: DepositSheetNote(
                      context.l10n.depositHomeWaiting(amount))),
              Icon(Icons.chevron_right_rounded,
                  color: c.textTertiary, size: 18.sp),
            ],
          ),
        ),
      ),
    );
  }
}

/// Whether an Activity list folds the spending account's multi-source
/// moves into one row each: the active wallet's list ([override] null) and
/// any list naming the spending wallet (the Bitcoin tab and its "See all").
/// Another wallet's list never does.
@visibleForTesting
bool activityCarriesMoves(String? override, {required String? spendingId}) =>
    override == null || (spendingId != null && override == spendingId);

/// The day a group of activity rows belongs to, in the app's language:
/// "Today", "Yesterday", "October 2" ("Hoje", "Ontem", "2 de outubro"),
/// with the year added once the day is in another year.
String activityDayLabel(BuildContext context, DateTime day) {
  final l10n = context.l10n;
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final date = DateTime(day.year, day.month, day.day);
  if (date == today) return l10n.activityToday;
  if (date == today.subtract(const Duration(days: 1))) {
    return l10n.activityYesterday;
  }
  final locale = l10n.localeName;
  final sameYear = date.year == today.year;
  try {
    return (sameYear ? DateFormat.MMMMd(locale) : DateFormat.yMMMMd(locale))
        .format(date);
  } catch (_) {
    // Date symbols not loaded for this locale (tests, early start).
    return (sameYear ? DateFormat.MMMMd() : DateFormat.yMMMMd()).format(date);
  }
}

/// One day of activity, the same on every surface: the day's name, then
/// that day's rows on one card, split by hairlines that start where the
/// text does.
class ActivityDaySection extends StatelessWidget {
  final DateTime day;
  final List<Widget> rows;

  const ActivityDaySection({super.key, required this.day, required this.rows});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(28.w, 14.h, 28.w, 8.h),
          child: Text(
            activityDayLabel(context, day),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: c.textSecondary,
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.1,
            ),
          ),
        ),
        PremiumGroupContainer(
          child: Column(
            children: [
              for (var i = 0; i < rows.length; i++) ...[
                rows[i],
                if (i < rows.length - 1)
                  Divider(
                    color: c.borderSubtle,
                    height: 1,
                    thickness: 0.5,
                    indent: 16.w + _kRowIcon + 12.w,
                  ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

/// The rows of one activity surface grouped by day, newest first, as a
/// list for a tab body. [timeOf] reads each entry's time.
List<Widget> activityDaySections<T>(
  List<T> entries, {
  required DateTime Function(T entry) timeOf,
  required Widget Function(T entry) rowOf,
}) {
  final days = <DateTime, List<Widget>>{};
  for (final entry in entries) {
    final t = timeOf(entry);
    days.putIfAbsent(DateTime(t.year, t.month, t.day), () => []).add(rowOf(entry));
  }
  final sorted = days.keys.toList()..sort((a, b) => b.compareTo(a));
  return [
    for (final day in sorted) ActivityDaySection(day: day, rows: days[day]!),
  ];
}

/// Side of the leading icon tile on every activity row.
double get _kRowIcon => 40.sp;

/// Internal helper that handles the row/header amount text in two
/// modes:
///   * `isBtc == false` — render `amount` as a single Text in
///     `brightColor` (legacy behavior for USDC / fiat).
///   * `isBtc == true` — split `amount` into an optional sign prefix,
///     a numeric body (rendered through BtcAmountText so leading
///     zeros dim), and an optional trailing unit (" BTC" / " sats")
///     painted in `brightColor`. Handles strings like "0.00 011 172",
///     "0.00 011 172 BTC", "+ 12,345 sats", and the masked "••••".
class _AmountText extends StatelessWidget {
  final String amount;
  final Color brightColor;
  final Color dimColor;
  final bool isBtc;
  final double fontSize;
  final double letterSpacing;
  final FontWeight fontWeight;

  const _AmountText({
    required this.amount,
    required this.brightColor,
    required this.dimColor,
    required this.isBtc,
    this.fontSize = 18,
    this.letterSpacing = -0.6,
    this.fontWeight = FontWeight.w800,
  });

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      color: brightColor,
      fontSize: fontSize.sp,
      fontWeight: fontWeight,
      letterSpacing: letterSpacing,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    if (!isBtc || amount.contains('•')) {
      return Text(amount, style: style);
    }
    // Strip leading sign / whitespace into a "prefix" we re-prepend
    // in the bright color so it stays a deliberate signal.
    var prefix = '';
    var rest = amount;
    while (rest.isNotEmpty &&
        (rest.codeUnitAt(0) == 0x2B /* + */ ||
            rest.codeUnitAt(0) == 0x2D /* - */ ||
            rest.codeUnitAt(0) == 0x2212 /* − */ ||
            rest.codeUnitAt(0) == 0x20 /* space */)) {
      prefix += rest[0];
      rest = rest.substring(1);
    }
    // Detect trailing unit (last space + alpha-only token).
    String body = rest;
    String unit = '';
    final spaceIdx = rest.lastIndexOf(' ');
    if (spaceIdx > 0 && spaceIdx < rest.length - 1) {
      final tail = rest.substring(spaceIdx + 1);
      if (RegExp(r'^[A-Za-z]+$').hasMatch(tail)) {
        body = rest.substring(0, spaceIdx);
        unit = rest.substring(spaceIdx);
      }
    }
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        if (prefix.isNotEmpty) Text(prefix, style: style),
        BtcAmountText(
          text: body,
          style: style,
          brightColor: brightColor,
          dimColor: dimColor,
        ),
        if (unit.isNotEmpty) Text(unit, style: style),
      ],
    );
  }
}

/// The shared activity row used by every activity surface: the wallets
/// (Home, See all, Bitcoin, Dollars, Ledger, watch-only), Predictions and
/// Investing. [title] is one line; [subtitle] one line of context;
/// [amount] the main figure, signed by [flow]; [secondaryAmount] at most
/// one figure under it, in [secondaryColor] when it is a profit or loss.
/// [status] leads the context line only while something is unfinished.
/// [amountColor] colours the amount of a settled result only (a
/// prediction won or lost); every other amount is the primary text
/// colour.
Widget buildWalletActivityRow({
  // Null: no tile and no gap (a market with no picture on the web).
  required Widget? leading,
  required Widget title,
  required String subtitle,
  required String amount,
  required String secondaryAmount,
  Color? secondaryColor,
  ActivityFlow flow = ActivityFlow.neutral,
  String? status,
  Color? statusColor,
  Color? amountColor,
  // False for a public figure (a market's chance or price on a search
  // result), which the balance privacy setting does not hide.
  bool maskValues = true,
  VoidCallback? onTap,
}) =>
    _TransactionRow(
        leading: leading,
        title: title,
        subtitle: subtitle,
        amount: amount,
        fiatAmount: secondaryAmount,
        secondaryColor: secondaryColor,
        amountColor: amountColor,
        flow: flow,
        status: status == null
            ? null
            : _RowStatus(text: status, color: statusColor ?? Colors.grey),
        maskValues: maskValues,
        onTap: onTap);

/// One-line activity row title ("Deposit", "Sold · G2", "Long BTC").
Widget activityRowTitle(String text) => _RowTitle(text);

/// How dense an Activity list draws its rows. Home's list is compact: one
/// line of context and one figure per row; the second figure, the fee and
/// the rail wait in the row's detail sheet. Every other list keeps both
/// figures.
class ActivityRowStyle extends InheritedWidget {
  const ActivityRowStyle(
      {super.key, required this.compact, required super.child});

  final bool compact;

  static bool compactOf(BuildContext context) =>
      context
          .dependOnInheritedWidgetOfExactType<ActivityRowStyle>()
          ?.compact ??
      false;

  @override
  bool updateShouldNotify(ActivityRowStyle old) => old.compact != compact;
}

/// Rows under one mask their amounts WITH the balances, at the first
/// privacy level already: the Dollars Overview's "Latest" on a laptop
/// (dollars_overview_desk.dart), a list on a page of personal figures
/// that are all dots by then. Every other list keeps the rule of the
/// three levels (the deepest one masks the rows).
class ActivityRowMask extends InheritedWidget {
  const ActivityRowMask(
      {super.key, this.withBalances = true, required super.child});

  final bool withBalances;

  static bool withBalancesOf(BuildContext context) =>
      context
          .dependOnInheritedWidgetOfExactType<ActivityRowMask>()
          ?.withBalances ??
      false;

  @override
  bool updateShouldNotify(ActivityRowMask old) =>
      old.withBalances != withBalances;
}

/// A quiet note that leads a row's context line ("Paid from Bitcoin ·
/// 14:21"): the home Activity folds the funding moves an action paid
/// with into the action's row and says where the money came from here
/// (all_activity.dart). Rows without one read as before.
class ActivityRowNote extends InheritedWidget {
  const ActivityRowNote({super.key, required this.note, required super.child});

  final String note;

  static String? of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<ActivityRowNote>()?.note;

  @override
  bool updateShouldNotify(ActivityRowNote old) => old.note != note;
}

/// How the home draws an Activity row (founder, 1 November 2026: less
/// clutter, each row one or two things): the list row every other list
/// keeps; a square tile for the home's "Latest" grid (the row's icon at
/// the top, then the action and the amount large); a plain one-line row
/// for its "Earlier" card (icon, action, amount). Neither home shape has
/// a context line or a second figure: those are on the receipt, which a
/// tap opens exactly as from the row.
enum ActivityRowShape { row, square, plain }

class ActivityRowLayout extends InheritedWidget {
  const ActivityRowLayout(
      {super.key, required this.shape, required super.child});

  final ActivityRowShape shape;

  static ActivityRowShape of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<ActivityRowLayout>()?.shape ??
      ActivityRowShape.row;

  @override
  bool updateShouldNotify(ActivityRowLayout old) => old.shape != shape;
}

/// A home square's least height (the grid sets its width).
const double kActivitySquareHeight = 140;

class _TransactionRow extends ConsumerWidget {
  final Widget? leading;
  final Widget title;
  final String subtitle;
  final String amount;
  final String fiatAmount;

  /// Colour of the secondary figure when it is a profit or a loss; the
  /// tertiary text colour otherwise.
  final Color? secondaryColor;

  /// Which way the money moved, for the amount's sign.
  final ActivityFlow flow;

  /// Colour of the amount when it is a settled result (a prediction won
  /// or lost); the primary text colour otherwise.
  final Color? amountColor;

  /// Optional status word that leads the context line ("Pending ·
  /// 14:21"), only while the row is not complete. Rendered as plain
  /// coloured text in the same size as the subtitle so the line reads as
  /// one sentence.
  final _RowStatus? status;
  final VoidCallback? onTap;

  /// When true the [amount] string is a BTC value (possibly with a
  /// trailing " BTC" / " sats" unit and optional sign prefix); render
  /// it through BtcAmountText so leading zeros dim. Defaults to false
  /// for non-BTC rows (USDC, fiat).
  final bool amountIsBtc;

  /// Whether the balance privacy setting hides the figures.
  final bool maskValues;

  /// The payee Branta verified when this send was confirmed, stored with
  /// the payment (branta_payee_records.dart): the row, the home square
  /// and the Earlier line wear Send's verified tick after the title, and
  /// the receipt adds "Verified by Branta" under it. Null for every other
  /// row.
  final BrantaPayeeRecord? payee;

  const _TransactionRow({
    required this.leading,
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.fiatAmount,
    required this.onTap,
    this.secondaryColor,
    this.amountColor,
    this.flow = ActivityFlow.neutral,
    this.status,
    this.amountIsBtc = false,
    this.maskValues = true,
    this.payee,
  });

  /// [raw] signed as the row's amount ([activityAmountSigned]).
  String _signed(String raw) =>
      activityAmountSigned(raw, flow, settledLoss: amountColor != null);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    // At the deepest balance-privacy level the activity feed stays
    // visible but every row's monetary value is masked. The dim
    // bullet string mirrors the headline balance's mask.
    // Under an [ActivityRowMask] the first level masks them already.
    final withBalances = ActivityRowMask.withBalancesOf(context);
    final valuesVisible = !maskValues ||
        ref.watch(settingsProvider.select((s) => withBalances
            ? s.balanceVisible
            : s.transactionValuesVisible));
    final shownAmount = valuesVisible ? _signed(amount) : '••••';
    final shape = ActivityRowLayout.of(context);
    if (shape != ActivityRowShape.row) {
      return _homeShape(context, shape, shownAmount, valuesVisible);
    }
    final compact = ActivityRowStyle.compactOf(context);
    final shownFiat = valuesVisible && !compact ? fiatAmount : '';
    final note = ActivityRowNote.of(context);
    final row = Container(
      color: Colors.transparent,
      padding: EdgeInsets.symmetric(
          horizontal: 16.w, vertical: compact ? 13.h : 14.h),
      child: TransactionRowContent(
        leading: leading == null ? null : _RowIconTile(child: leading!),
        title: _checkedTitle(context),
        subtitle: Text.rich(
          TextSpan(children: [
            if (status != null) ...[
              TextSpan(
                  text: status!.text,
                  style: TextStyle(
                      color: status!.color, fontWeight: FontWeight.w600)),
              if (subtitle.isNotEmpty) const TextSpan(text: ' · '),
            ],
            TextSpan(
                text: note == null
                    ? subtitle
                    : subtitle.isEmpty
                        ? note
                        : '$note · $subtitle'),
          ]),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          softWrap: false,
          style: TextStyle(
              color: c.textSecondary,
              fontSize: 13.5.sp,
              fontWeight: FontWeight.w500,
              letterSpacing: -0.1,
              height: 1.3),
        ),
        amount: _AmountText(
            amount: shownAmount,
            brightColor:
                valuesVisible ? amountColor ?? c.textPrimary : c.textPrimary,
            isBtc: amountIsBtc && valuesVisible,
            dimColor: c.textTertiary,
            fontSize: 16,
            letterSpacing: -0.3),
        secondaryAmount: shownFiat.isEmpty
            ? null
            : Text(shownFiat,
                maxLines: 1,
                softWrap: false,
                style: TextStyle(
                    color: secondaryColor ?? c.textTertiary,
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w500,
                    letterSpacing: -0.1,
                    height: 1.3,
                    fontFeatures: const [FontFeature.tabularFigures()])),
      ),
    );
    if (onTap == null) return row;
    return BouncyTouch(onTap: onTap!, child: row);
  }

  /// The title, with the tick "Verified by Branta" wears on Send after it
  /// when the payee was verified ([payee]); the title alone otherwise.
  Widget _checkedTitle(BuildContext context) {
    if (payee == null) return title;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(child: title),
        SizedBox(width: 4.w),
        Icon(
          Icons.verified_rounded,
          key: const ValueKey('activity-branta-verified'),
          size: 14.sp,
          color: context.colors.success,
          semanticLabel: context.l10n.sendVerifiedByBranta,
        ),
      ],
    );
  }

  /// The home's square tile or plain row ([ActivityRowShape]). The amount
  /// is green for money in or a profit, the primary colour otherwise; a
  /// status (while something is unfinished) leads the action.
  Widget _homeShape(BuildContext context, ActivityRowShape shape,
      String shownAmount, bool valuesVisible) {
    final c = context.colors;
    final square = shape == ActivityRowShape.square;
    // A close or a sale in profit says so in its second figure's colour.
    final up = valuesVisible &&
        (flow == ActivityFlow.moneyIn ||
            amountColor == AppColors.marketUp ||
            secondaryColor == AppColors.marketUp);
    final amountText = _AmountText(
      amount: shownAmount,
      brightColor: up ? AppColors.marketUp : c.textPrimary,
      isBtc: amountIsBtc && valuesVisible,
      dimColor: c.textTertiary,
      fontSize: square ? 22 : 16,
      letterSpacing: square ? -0.6 : -0.3,
      fontWeight: FontWeight.w700,
    );
    final statusText = status == null
        ? null
        : Text(status!.text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
                color: status!.color,
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.1,
                height: 1.25));
    final Widget body;
    if (square) {
      final scaler = MediaQuery.textScalerOf(context);
      final content = 14.w * 2 +
          _kRowIcon +
          10.w +
          (statusText == null ? 0 : scaler.scale(13.sp) * 1.25) +
          scaler.scale(13.sp) * 1.25 +
          4.h +
          scaler.scale(22.sp) * 1.2 +
          2;
      final height = content > kActivitySquareHeight.w
          ? content
          : kActivitySquareHeight.w;
      body = Container(
        height: height,
        padding: EdgeInsets.all(14.w),
        decoration: PremiumGroupContainer.decorationOf(context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (leading != null) _RowIconTile(child: leading!),
            const Spacer(),
            if (statusText != null) statusText,
            _checkedTitle(context),
            SizedBox(height: 4.h),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: amountText,
            ),
          ],
        ),
      );
    } else {
      body = Container(
        color: Colors.transparent,
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        child: LayoutBuilder(builder: (context, box) {
          return Row(
            children: [
              if (leading != null) ...[
                _RowIconTile(size: 36, child: leading!),
                SizedBox(width: 12.w),
              ],
              Expanded(
                child: Row(
                  children: [
                    if (statusText != null) ...[
                      Flexible(child: statusText),
                      Text(' · ',
                          style: TextStyle(
                              color: c.textSecondary, fontSize: 13.sp)),
                    ],
                    Flexible(flex: 2, child: _checkedTitle(context)),
                  ],
                ),
              ),
              SizedBox(width: 12.w),
              ConstrainedBox(
                constraints: BoxConstraints(maxWidth: box.maxWidth * 0.45),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerRight,
                  child: amountText,
                ),
              ),
            ],
          );
        }),
      );
    }
    if (onTap == null) return body;
    return BouncyTouch(onTap: onTap!, child: body);
  }
}

/// The leading slot of every row: one 40 pt tile. The asset, venue and
/// market marks are drawn at their sheet size (44 pt, 48 with the pending
/// ring) and scaled into the tile, so the row and the detail sheet share
/// one icon and the pending ring stays around the tile.
class _RowIconTile extends StatelessWidget {
  final Widget child;

  /// The tile's side: 40 on a row, larger on the detail sheet's header.
  final double? size;
  const _RowIconTile({required this.child, this.size});

  @override
  Widget build(BuildContext context) {
    final side = size == null ? _kRowIcon : size!.sp;
    final scale = side / 44.sp;
    return SizedBox.square(
      dimension: side,
      child: OverflowBox(
        // Laid out at the mark's own size, then scaled into the tile.
        minWidth: 0,
        minHeight: 0,
        maxWidth: 48.sp,
        maxHeight: 48.sp,
        child: Transform.scale(scale: scale, child: child),
      ),
    );
  }
}

/// Whether a swap row's [rate] means anything: a positive number, or a
/// non-numeric label a provider gave.
bool _rateShown(String rate) {
  final t = rate.trim();
  if (t.isEmpty) return false;
  final v = double.tryParse(t);
  return v == null || (v.isFinite && v > 0);
}

String _formatRate(String rate) {
  final v = double.tryParse(rate);
  if (v == null) {
    return rate;
  }
  if (v >= 1) {
    return v.toStringAsFixed(2);
  }
  // For small rates, show up to 8 significant digits
  return v.toStringAsPrecision(8);
}

String _assetDisplayName(String code) {
  switch (code.toUpperCase()) {
    case 'BTC':
      return 'Bitcoin';
    case 'BTC-LN':
      return 'Lightning';
    case 'LIGHTNING':
      return 'Lightning';
    case 'USDC':
      return 'USDC';
    case 'USDT':
      return 'USDT';
    case 'ETH':
      return 'ETH';
    case 'SOL':
      return 'SOL';
    case 'BNB':
      return 'BNB';
    case 'XRP':
      return 'XRP';
    case 'LTC':
      return 'LTC';
    case 'TRX':
      return 'TRX';
    default:
      return code;
  }
}

String _cashAppDestinationLabel(BuildContext context, SwapOrder order) =>
    switch (cashAppDestination(order)) {
      CashAppDestination.predictions => context.l10n.predictions,
      CashAppDestination.investing => context.l10n.trading,
      // The dollar balance reads as plain dollars; the token's own
      // name stays on the row's asset code, never on a label.
      CashAppDestination.dollars => context.l10n.assetDollars,
      _ => _assetDisplayName(order.coinTo),
    };

/// One-line row title, the same on every row: verb first, ellipsized,
/// never two lines.
class _RowTitle extends StatelessWidget {
  final String text;
  const _RowTitle(this.text);

  @override
  Widget build(BuildContext context) {
    // On a home square the action is the quiet line over the amount.
    final square = ActivityRowLayout.of(context) == ActivityRowShape.square;
    return Text(
      text,
      style: TextStyle(
        color: square ? context.colors.textSecondary : context.colors.textPrimary,
        fontSize: square ? 13.sp : 16.sp,
        fontWeight: square ? FontWeight.w500 : FontWeight.w600,
        letterSpacing: square ? -0.1 : -0.3,
        height: 1.25,
      ),
      maxLines: 1,
      softWrap: false,
      overflow: TextOverflow.ellipsis,
    );
  }
}

/// The name of one leg of a conversion on its row: "Bitcoin",
/// "Lightning", "Dollar". Per the canonical rule table the literals
/// `USDC` / `USDC.e` / `USDT` / `pUSD` never appear in user-visible text;
/// the chain a dollar sits on is detail-sheet material.
String _swapLegLabel(BuildContext context, String ticker) {
  final upper = ticker.toUpperCase();
  final dollar = upper == 'USDC' ||
      upper == 'USDC.E' ||
      upper == 'USDT' ||
      upper == 'PUSD' ||
      upper == kOrchestraUsdAssetCode;
  return dollar ? context.l10n.activityDollar : _assetDisplayName(ticker);
}

/// A row's context line ending in the time: "to Predictions · 12:09".
String _withTime(String context, DateTime at) {
  final time = DateFormat('HH:mm').format(at);
  return context.isEmpty ? time : '$context · $time';
}

/// The top of every activity detail sheet, the receipt's hero
/// ([ReceiptHero], receipt_parts.dart): the row the person tapped, opened
/// up. The drag handle and the circled close at the top-right, then the
/// row's own icon tile (56), its title, its signed amount large and its
/// one secondary figure (a result in its colour, else the fiat value),
/// then [date] as a quiet line. [row] is the activity row the list draws
/// for this transaction (`_build*Item`, `buildWalletActivityRow`). [note]
/// adds one quiet line of context the row leaves out (a conversion's two
/// legs). No Sal circle: a long press on the bar asks Sal about the
/// receipt.
class TransactionDetailHeader extends StatelessWidget {
  final Widget row;
  final String? note;

  /// The receipt's date, under the amount ("1 Nov 2026, 20:32").
  final String? date;

  const TransactionDetailHeader({
    super.key,
    required this.row,
    this.note,
    this.date,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final face = row as _TransactionRow;
    return ReceiptHero(
      leading: face.leading == null
          ? null
          : _RowIconTile(size: 56, child: face.leading!),
      title: face.title,
      amount: _AmountText(
        amount: face._signed(face.amount),
        brightColor: c.textPrimary,
        isBtc: face.amountIsBtc,
        dimColor: c.textTertiary,
        fontSize: 40,
        fontWeight: FontWeight.w700,
        letterSpacing: -1.0,
      ),
      result: face.fiatAmount,
      resultColor: face.secondaryColor,
      note: note,
      date: date,
      // A payee Branta verified at send time: the line Send showed.
      verified: face.payee == null ? null : const SendVerifiedByBranta(),
    );
  }
}

/// A date and time on a detail sheet, in the app's language
/// ("5 out 2026, 12:09" in Portuguese, "5 Oct 2026, 12:09" in English).
String activitySheetDate(BuildContext context, DateTime at) {
  try {
    return DateFormat('d MMM yyyy, HH:mm', context.l10n.localeName).format(at);
  } catch (_) {
    // Date symbols not loaded for this locale (tests, early start).
    return activitySheetDate(context, at);
  }
}

/// A receipt's Status tile. A null [color] is the pending amber, the
/// same one the row's status word wears.
ReceiptFact _statusFact(BuildContext context, String text, Color? color) =>
    ReceiptFact(
        label: context.l10n.status,
        value: text,
        valueColor: color ?? context.colors.warning);

/// A receipt's Date tile (where the date is a fact of its own rather than
/// the hero's quiet line).
ReceiptFact _dateFact(BuildContext context, String date) =>
    ReceiptFact(label: context.l10n.date, value: date);

/// [raw] with any sign the formatter put on it replaced by the row's:
/// money in carries "+"; money out carries no sign, the plain amount in
/// white (founder, 7 December 2026: "the receives yes have a plus its ok.
/// the spends do not have the - jsut white thats it"). Only a settled
/// loss, the one money out drawn in red ([settledLoss]), keeps its "−":
/// there the sign is the result.
@visibleForTesting
String activityAmountSigned(String raw, ActivityFlow flow,
    {bool settledLoss = false}) {
  var body = raw.trimLeft();
  while (body.isNotEmpty && '+-−'.contains(body[0])) {
    body = body.substring(1).trimLeft();
  }
  return switch (flow) {
    ActivityFlow.moneyIn => '+$body',
    ActivityFlow.moneyOut => settledLoss ? '−$body' : body,
    ActivityFlow.neutral => body,
  };
}

/// Where a bitcoin payment of the spending wallet opens on a block explorer.
/// A deposit that arrived on-chain opens its chain transaction on mempool,
/// the same page its arriving row opened before the bitcoin was added (founder,
/// 7 December 2026). Every other payment opens on Sparkscan.
@visibleForTesting
Uri sparkBitcoinExplorerUri(
    {required String sparkPaymentId, String? depositTxId}) {
  if (depositTxId != null && depositTxId.isNotEmpty) {
    return Uri.parse('https://mempool.space/tx/$depositTxId');
  }
  final cleanId = sparkPaymentId.contains(':')
      ? sparkPaymentId.split(':').first
      : sparkPaymentId;
  return Uri.parse('https://sparkscan.io/tx/$cleanId?network=mainnet');
}

/// Opens a block explorer the way every receipt does: the in-app browser,
/// else the external one.
Future<void> _openExplorer(Uri uri) async {
  try {
    if (!await launchUrl(uri, mode: LaunchMode.inAppBrowserView)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  } catch (_) {/* No browser available: nothing else to do. */}
}

/// Addresses that settle into the user's own wallet — used by the
/// Spark-receive collapse in [_collapsePolymarketFlows] so an exchange
/// only hides an inbound payment when it verifiably paid US. The
/// Bitcoin address comes from the cached `addressProvider`; the Spark
/// address needs an SDK round-trip (`sparkSelfAddressProvider`) and
/// may not be resolved on the first frames — until it is, only
/// bet-flow-tagged exchanges can hide receives, which fails safe (the
/// receive row stays visible).
Set<String> activityOwnSettleAddresses(WidgetRef ref) {
  final own = <String>{};
  final btcAddress = ref.watch(addressProvider).bitcoinAddress;
  if (btcAddress.isNotEmpty) {
    own.add(btcAddress.trim().toLowerCase());
  }
  final sparkAddress = ref.watch(sparkSelfAddressProvider).valueOrNull;
  if (sparkAddress != null && sparkAddress.isNotEmpty) {
    own.add(sparkAddress.trim().toLowerCase());
  }
  return own;
}

/// Each Spark receive's dollar value when it landed, for the Activity lists
/// ([assembleActivityRows]): its fiat snapshot, else its sats at the
/// current price (read, not watched: a price tick never rebuilds a list).
ReceivedUsd activityReceivedUsd(WidgetRef ref) {
  double price = 0;
  try {
    price = ref.read(currentBtcUsdProvider);
  } catch (_) {
    // No price yet: snapshots alone.
  }
  return snapshotReceivedUsd(currentBtcUsd: price);
}

/// Destination string of an outbound Spark payment, lowercased for
/// address comparison. The Breez `PaymentDetails` variants carry
/// "where did it go" in different fields:
///   * Lightning → the BOLT11 `invoice` we paid,
///   * Spark → `invoiceDetails.invoice` (Spark addresses ARE encoded
///     invoices, so this is the address string the send targeted),
///   * Deposit / Withdraw / Token → only a tx id / hash, no reusable
///     destination string → null (caller falls back to heuristics).
/// Cache-hydrated shells (`details == null`) also return null.
String? _sparkSendDestination(SparkTransaction tx) {
  final d = tx.details?.details;
  if (d is breez.PaymentDetails_Lightning) {
    return d.invoice.trim().toLowerCase();
  }
  if (d is breez.PaymentDetails_Spark) {
    return d.invoiceDetails?.invoice.trim().toLowerCase();
  }
  return null;
}

/// Orchestra BTC amounts arrive either already in sats (integer ≥ 1,
/// from the Flashnet API) or as a BTC decimal (from our own polling
/// conversion). Same detection the old `_groupSwapPairs` heuristic
/// used, extracted so every matcher normalises identically.
int _exchangeBtcFieldToSats(String btcField) {
  final raw = double.tryParse(btcField) ?? 0;
  return (raw >= 1 && raw == raw.roundToDouble())
      ? raw.round()
      : (raw * 100000000).round();
}

/// The dollar twin of [_exchangeBtcFieldToSats]. Orchestra dollar amounts
/// arrive either as six-decimal base units (the Flashnet API) or as a
/// plain dollar figure (our own polling conversion). Base units for any
/// amount worth showing are a large whole number; a dollar figure that
/// large AND exactly round is vanishingly rare on this rail, so the same
/// shape of test the sats helper uses reads them apart.
double _exchangeUsdFieldToDollars(String field) {
  final raw = double.tryParse(field) ?? 0;
  if (!raw.isFinite || raw <= 0) return 0;
  return (raw >= 10000 && raw == raw.roundToDouble()) ? raw / 1e6 : raw;
}

/// Whether [order] moved the dollar balance. The asset alone decides it:
/// this token lives on one rail, so a leg carrying it means dollars left
/// or dollars arrived. Shared by the dollar ledger's filter and by the
/// row that renders it, so the tab can never hide a row it should hold.
bool orchestraTouchesDollars(SwapOrder order) =>
    order.isOrchestra &&
    (order.coinTo.toUpperCase() == kOrchestraUsdAssetCode ||
        order.coinFrom.toUpperCase() == kOrchestraUsdAssetCode);

/// Whether [order] moved bitcoin at either end. A conversion with no
/// bitcoin leg never belongs in a bitcoin ledger: funding Predictions
/// out of dollars spends dollars, and the row was appearing on the
/// Bitcoin tab where nothing had happened.
bool orchestraTouchesBitcoin(SwapOrder order) {
  // A Cash App purchase is paid over Lightning, but that leg is the
  // payment rail, not the person's bitcoin. Only a purchase that delivers
  // bitcoin belongs in the bitcoin ledger; a dollar purchase is dollars
  // arriving and lives on the Dollars screen alone.
  if (order.isCashAppPurchase) return swapAssetIsBitcoin(order.coinTo);
  return swapAssetIsBitcoin(order.coinTo) || swapAssetIsBitcoin(order.coinFrom);
}

/// Whether the bitcoin ledger lists the conversion [d] (the Bitcoin home's
/// Activity, all_activity.dart's [ActivityScope.bitcoin]): bitcoin moved
/// at one end of it (bought, sold, converted to or from Dollars, paid into
/// Investing or Predictions, withdrawn home, received from another coin),
/// and it is not a send paid from Dollars ("All sends from Dollars should
/// only show up in Dollars"). A Cash App purchase counts only when it
/// delivers bitcoin. A coin received into Dollars through an address
/// opened from the Bitcoin receive is listed too ([marks], founder
/// decision). A move between Dollars and a venue moved no bitcoin.
bool bitcoinLedgerListsSwap(
  SwapOrder d, {
  SwapActivityKind Function(SwapOrder order) classify = swapActivityFor,
  List<BitcoinReceiveMark> marks = const [],
}) {
  if (shownFromBitcoinReceive(d, marks)) return true;
  if (swapTouchesOnlyDollars(d)) return false;
  if (d.isCashAppPurchase) return orchestraTouchesBitcoin(d);
  if (!orchestraTouchesBitcoin(d)) return false;
  return !_isDollarFundedSend(d, classify(d));
}

/// Whether [order] is a send to someone else paid from the dollar
/// balance. The Dollars send screen pays every destination this way
/// (bitcoin on-chain, Lightning, Spark, other dollars): the dollar token
/// leaves to Orchestra, which pays the recipient, so nothing lands in the
/// person's bitcoin.
bool _isDollarFundedSend(SwapOrder order, SwapActivityKind kind) =>
    kind == SwapActivityKind.send &&
    order.coinFrom.toUpperCase() == kOrchestraUsdAssetCode;

/// Whether the dollar transfer [tx] is the leg that settled [ex]: the
/// token send that funded a swap out of dollars, or the token receive
/// that delivered one into them. Same side, the dollar amount within two
/// percent (a cent at least) and within 30 minutes of the order.
bool _isDollarLegOf(UsdbTokenTransaction tx, SwapOrderTransaction ex) {
  final dollars = tx.amount.toInt() / 1e6;
  if (dollars <= 0) return false;
  final d = ex.details;
  if (!d.isOrchestra) return false;
  final isSend = tx.details.paymentType == breez.PaymentType.send;
  // A send funds a swap OUT of dollars; a receive settles one INTO
  // them. Reading the matching side keeps an unrelated transfer in the
  // other direction from swallowing this row.
  final coin = isSend ? d.coinFrom : d.coinTo;
  if (coin.toUpperCase() != kOrchestraUsdAssetCode) return false;
  final amount = _exchangeUsdFieldToDollars(
      isSend ? d.depositAmount : d.withdrawalAmount);
  if (amount <= 0) return false;
  if ((dollars - amount).abs() > max(0.01, amount * 0.02)) return false;
  return (tx.timestamp.millisecondsSinceEpoch -
              ex.timestamp.millisecondsSinceEpoch)
          .abs() <=
      30 * 60 * 1000;
}

/// How long after one of the wallet's own moves into Dollars started its
/// dollars may still land and be linked to it. Orchestra can hold an
/// order well past the 30 minutes [_isDollarLegOf] allows (the first
/// Circle CCTP sweep landed 42 minutes after it left, held for
/// screening); the link then rests on the record and the amount, not on
/// the clock.
const Duration kVenueWithdrawalArrivalWindow = Duration(hours: 24);

/// How far a delivery into Dollars may land from the figure of a move
/// still under way: that figure is the quote's estimate (or, for a Circle
/// CCTP move, what reached Orchestra before its fee) until the status
/// poll writes what was delivered.
const double kOwnDollarArrivalEstimateBand = 0.05;

/// Whether [d] is the wallet's own move into Dollars that can still
/// deliver: a withdrawal from Investing or Predictions (a sweep, the
/// Circle CCTP fallback, a manual move) or a conversion of the wallet's
/// own bitcoin into Dollars, with a settlement record (its recipient is
/// the wallet's own Spark address by construction) or settling to an
/// address the wallet owns. Failed, refunded or expired orders never
/// deliver, so nothing links to them.
bool _isOwnMoveIntoDollars(
  SwapOrder d,
  SwapActivityKind kind, {
  required Set<String> ownAddresses,
}) {
  if (!d.isOrchestra) return false;
  if (d.coinTo.toUpperCase() != kOrchestraUsdAssetCode) return false;
  if (kind != SwapActivityKind.investingWithdrawal &&
      kind != SwapActivityKind.predictionsWithdrawal &&
      kind != SwapActivityKind.dollarDeposit) {
    return false;
  }
  if (!d.isComplete && !d.isPending) return false;
  return d.operationId != null ||
      settlesToOwnAddress(d.withdrawalAddress, ownAddresses);
}

/// How far the dollar receive [tx] is from what the own move [ex] into
/// Dollars said it would deliver, when it can be its late arrival: landing
/// after the order started, within [kVenueWithdrawalArrivalWindow], and
/// exactly the order's amount (to the cent) once the order is done, within
/// [kOwnDollarArrivalEstimateBand] of its estimate while it is under way.
/// Null when it cannot.
double? _lateArrivalGap(UsdbTokenTransaction tx, SwapOrderTransaction ex) {
  if (tx.details.paymentType != breez.PaymentType.receive) return null;
  final dollars = tx.amount.toInt() / 1e6;
  final amount = _exchangeUsdFieldToDollars(ex.details.withdrawalAmount);
  if (dollars <= 0 || amount <= 0) return null;
  final gap = (dollars - amount).abs();
  final allowed = ex.details.isComplete
      ? 0.005
      : max(0.01, amount * kOwnDollarArrivalEstimateBand);
  if (gap > allowed + 1e-9) return null;
  final delta = tx.timestamp.difference(ex.timestamp);
  // A small clock margin before the order (the row is stamped when the
  // app wrote it, the transfer by the network).
  if (delta < const Duration(minutes: -2) ||
      delta > kVenueWithdrawalArrivalWindow) {
    return null;
  }
  return gap;
}

/// The dollar transfers in [transfers] that settled one of [exchanges],
/// so their own rows can go behind the move's row.
///
/// Three links, the first one winning:
///   * the payment the conversion's own settlement record names as its
///     funding ([funding], settlement_funding_legs.dart): the Dollars
///     token transfer that paid for a move out of Dollars, by its id;
///   * the near match ([_isDollarLegOf]): same side, the amount within
///     two percent, within 30 minutes of the order;
///   * a late arrival into Dollars from the wallet's own move
///     ([_isOwnMoveIntoDollars]: a venue withdrawal, or its own bitcoin
///     converted) that has no near match: the receive of its amount
///     ([_lateArrivalGap]: to the cent once done, within the estimate's
///     band while under way), after it started, within a day. One
///     receive per move and one move per receive, the oldest move taking
///     the closest amount, then the first receive after it, so an
///     unrelated transfer (the next one, or one before the move) keeps
///     its own row.
Set<String> _settledDollarLegIds(
  List<SwapOrderTransaction> exchanges,
  Iterable<UsdbTokenTransaction> transfers, {
  required Set<String> ownAddresses,
  required SwapActivityKind Function(SwapOrder order) classify,
  Map<String, String> funding = const {},
}) {
  final legs = <String>{};
  if (exchanges.isEmpty) return legs;
  final list = transfers.toList();
  if (funding.isNotEmpty) {
    final listed = {for (final ex in exchanges) ex.id};
    for (final tx in list) {
      final row = funding[tx.id];
      if (row != null &&
          listed.contains(row) &&
          tx.details.paymentType == breez.PaymentType.send) {
        legs.add(tx.id);
      }
    }
  }
  final nearMatched = <String>{};
  for (final tx in list) {
    if (legs.contains(tx.id)) continue;
    for (final ex in exchanges) {
      if (_isDollarLegOf(tx, ex)) {
        legs.add(tx.id);
        nearMatched.add(ex.id);
      }
    }
  }
  final waiting = [
    for (final ex in exchanges)
      if (!nearMatched.contains(ex.id) &&
          _isOwnMoveIntoDollars(ex.details, classify(ex.details),
              ownAddresses: ownAddresses))
        ex,
  ]..sort((a, b) => a.timestamp.compareTo(b.timestamp));
  if (waiting.isEmpty) return legs;
  final receives = [
    for (final tx in list)
      if (!legs.contains(tx.id) &&
          tx.details.paymentType == breez.PaymentType.receive)
        tx,
  ]..sort((a, b) => a.timestamp.compareTo(b.timestamp));
  for (final ex in waiting) {
    UsdbTokenTransaction? best;
    var bestGap = 0.0;
    for (final tx in receives) {
      if (legs.contains(tx.id)) continue;
      final gap = _lateArrivalGap(tx, ex);
      if (gap == null) continue;
      // The closest amount; the earliest of equals (the list is in time
      // order).
      if (best == null || gap < bestGap - 1e-9) {
        best = tx;
        bestGap = gap;
      }
    }
    if (best != null) legs.add(best.id);
  }
  return legs;
}

/// Whether a send paid from dollars knows what the recipient got: its
/// delivered amount is at least one sat for bitcoin, or a cent for
/// anything else. Before the first status check the row holds the
/// quote's estimate, which the send screen saves to two decimals, so a
/// bitcoin estimate reads as 0 until the real figure lands.
@visibleForTesting
bool dollarSendDeliveredKnown(SwapOrder order) {
  final human = orchestraRowAmount(order.withdrawalAmount, order.coinTo);
  if (!human.isFinite || human <= 0) return false;
  if (order.coinTo.toUpperCase() == 'BTC') {
    return (human * 100000000).round() > 0;
  }
  return human >= 0.005;
}

/// The rows one activity surface shows, newest first, from the wallet's
/// sorted transactions.
///
/// The surface filters run before the leg collapse. A leg (the Spark or
/// dollar transfer that settled a conversion) is hidden only behind a row
/// that is still on the list, so a move can never lose both its legs and
/// its own row: when the row is filtered out, or nothing matches, the raw
/// leg stays visible. Running the collapse first hid a Predictions cash-out
/// to dollars twice over on Home: its dollar receive went behind the
/// conversion row, and the bitcoin-ledger filter then dropped that row.
///
/// A send belongs to the balance that paid it. A send paid from dollars
/// (to a bitcoin, Lightning or dollar address) shows on the Dollars tab
/// alone; every other surface drops it together with the token transfer
/// that funded it, since both are the Dollars ledger's.
///
/// A venue move belongs to the balances it moved. Dollars into or out of
/// Investing or Predictions shows on Dollars and in the Investments
/// activity; the bitcoin surfaces drop it together with its dollar
/// transfer. Only a venue move paid in or out in bitcoin is listed there.
///
/// [keepVenueMoves] keeps every Predictions move's own conversion row even
/// when a Predictions deposit or withdrawal row beside it tells the story
/// (the Breakdown donut weighs the conversion, in the ledger's own unit;
/// the Predictions row is in dollars on the venue's side).
///
/// [classify] reads a conversion's intent; tests pass their own.
///
/// [dissolved] tells which of [moves] are over with nothing delivered
/// ([watchMultiSourceMovesDissolved]): those have no row and their legs
/// are listed as their own.
///
/// [bitcoinReceiveMarks] are the dollar receive addresses opened from the
/// Bitcoin receive's "other coins" line: their deposits are listed on the
/// bitcoin ledger too ([shownFromBitcoinReceive]).
///
/// [deliveryLinks] are the delivery reconciler's receive → row links
/// (default: the stored ones): a linked receive folds into its row
/// (own_bitcoin_deliveries.dart).
///
/// [receivedUsd] is each Spark receive's dollar value when it landed
/// (default: its fiat snapshot): the wallet's own moves to Bitcoin claim
/// their delivery by it when no link or amount does (a CCTP leg with no
/// bitcoin figure yet, a delivery the fees moved, a late one).
///
/// [fundingPaymentOf] names the payment a settlement operation was paid
/// with (default: its record, settlement_funding_legs.dart): that Spark or
/// Dollars transfer folds into its conversion's row by id, before any
/// amount or time match.
///
/// [allAccounts] is the Bitcoin home's whole Activity (all_activity.dart):
/// neither ledger's filter runs, so the bitcoin rows, the dollar ledger and
/// every venue move are listed together, and the leg collapse that follows
/// still folds each conversion's dollar transfer and bitcoin receive into
/// its one row. [onlyUsdb] is ignored then.
List<BaseTransaction> assembleActivityRows(
  List<BaseTransaction> sorted, {
  required Set<String> ownAddresses,
  required bool isHardwareOrWatchOnly,
  required bool onlyUsdb,
  bool allAccounts = false,
  bool keepVenueMoves = false,
  SwapActivityKind Function(SwapOrder order) classify = swapActivityFor,
  List<MultiSourceMove> moves = const [],
  String? walletId,
  MultiSourceMoveDissolved? dissolved,
  List<BitcoinReceiveMark> bitcoinReceiveMarks = const [],
  Map<String, OrchestraDeliveryLink>? deliveryLinks,
  ReceivedUsd? receivedUsd,
  String? Function(String operationId)? fundingPaymentOf,
}) {
  // Home activity is bitcoin-anchored (user decision): pool deposits
  // and withdrawals stay (they move wallet funds), but pool-internal
  // events (placed / sold / won predictions) live on the Predictions
  // tab's own Activity section, not here.
  var rows = sorted.where((tx) {
    if (tx is PolymarketTransaction) {
      return tx.activityType == ActivityType.deposit ||
          tx.activityType == ActivityType.withdraw;
    }
    return true;
  }).toList();

  if (isHardwareOrWatchOnly) {
    // Spark-, Polymarket- and dollar-only flows don't apply to hardware or
    // watch-only wallets. Swap orders that involve the wallet are mirrored
    // into its cache slot by `mergeSwapOrder` and stay, and so do Outlogic
    // orders, which settle on-chain to the wallet that started them.
    rows = rows
        .where((tx) =>
            tx is! PolymarketTransaction &&
            tx is! PolymarketUsdcReceive &&
            tx is! UsdbTokenTransaction)
        .toList();
  }

  if (allAccounts) {
    // Every account at once: no ledger filter. The collapse below hides
    // the legs behind the rows still listed.
  } else if (onlyUsdb) {
    // USD tab: the dollar ledger only. Every conversion with a dollar leg
    // spends or fills this balance too, so it belongs here, including a
    // venue funded from or paid out to dollars (owner decision).
    // A send belongs to the balance that paid it, so bitcoin sent to a
    // dollar address stays on the bitcoin side.
    rows = rows.where((tx) {
      if (tx is UsdbTokenTransaction) return true;
      if (tx is! SwapOrderTransaction) return false;
      final d = tx.details;
      if (!orchestraTouchesDollars(d)) return false;
      if (d.isCashAppPurchase) return true;
      final kind = classify(d);
      return kind != SwapActivityKind.send || _isDollarFundedSend(d, kind);
    }).toList();
  } else {
    // The bitcoin ledger lists a conversion only when bitcoin moved. One
    // that only touches dollars is the dollar ledger's, not this one's,
    // and so is a venue move whose two sides are Dollars and a venue
    // (into or out of Investing or Predictions, the Circle CCTP
    // withdrawal and the sweeps included): the person's bitcoin never
    // moved (owner decision October 2026, after "Withdraw from Investing
    // $0.00 from $6.28" and "Deposit to Investing $6.54 from $6.60" sat
    // on the Bitcoin tab). Those moves are the Investments activity's and
    // the Dollars activity's. A venue move with no bitcoin and no dollar
    // leg (venue to venue) is not this ledger's either. A venue move paid
    // in or out in bitcoin stays: bitcoin moved.
    //
    // A send paid from dollars is the dollar ledger's too, whatever it
    // delivers (user decision: "All sends from Dollars should only show
    // up in Dollars"). Sending dollars to someone's bitcoin address used
    // to show here as a bitcoin "Sent", because the order delivers BTC.
    // The send leaves with the token transfer that funded it: both are
    // the Dollars ledger's, and the Dollars tab shows the send as one row.
    // A Dollars ↔ venue move leaves with its dollar transfer the same way,
    // so the move never resurfaces here as a bare dollar row.
    final dollarSends = <SwapOrderTransaction>[];
    final dollarVenueMoves = <SwapOrderTransaction>[];
    rows = rows.where((tx) {
      if (tx is! SwapOrderTransaction) return true;
      final d = tx.details;
      // The one exception (founder decision): a coin received into
      // Dollars through an address opened from the Bitcoin receive is
      // listed here as well, exactly as the dollar ledger lists it.
      if (shownFromBitcoinReceive(d, bitcoinReceiveMarks)) return true;
      if (swapTouchesOnlyDollars(d)) {
        // Both sides are known dollars: no Bitcoin moved, regardless of
        // provider, status or availability of the settlement-intent record.
        dollarVenueMoves.add(tx);
        return false;
      }
      if (!orchestraTouchesDollars(d)) {
        if (orchestraTouchesBitcoin(d)) return true;
        final kind = classify(d);
        return !(kind.isPredictions || kind.isInvesting);
      }
      if (d.isCashAppPurchase) return orchestraTouchesBitcoin(d);
      final kind = classify(d);
      if (_isDollarFundedSend(d, kind)) {
        dollarSends.add(tx);
        return false;
      }
      if (orchestraTouchesBitcoin(d)) return true;
      if (kind.isPredictions || kind.isInvesting) {
        dollarVenueMoves.add(tx);
        return false;
      }
      // A coin received into Dollars from another network (a one-time
      // receive into spark:USDB) moved no bitcoin: the Investments
      // activity lists it, this one does not.
      if (kind == SwapActivityKind.receive &&
          d.coinTo.toUpperCase() == kOrchestraUsdAssetCode) {
        return false;
      }
      // An unfamiliar opposite asset is not proof of a dollar-only move.
      return true;
    }).toList();
    if (dollarVenueMoves.isNotEmpty) {
      final legs = _settledDollarLegIds(
          dollarVenueMoves, rows.whereType<UsdbTokenTransaction>(),
          ownAddresses: ownAddresses,
          classify: classify,
          funding:
              fundingLegsOf(dollarVenueMoves, paymentOf: fundingPaymentOf));
      rows = rows
          .where((tx) => tx is! UsdbTokenTransaction || !legs.contains(tx.id))
          .toList();
    }
    if (dollarSends.isNotEmpty) {
      final funded = fundingLegsOf(dollarSends, paymentOf: fundingPaymentOf);
      rows = rows
          .where((tx) =>
              tx is! UsdbTokenTransaction ||
              tx.details.paymentType != breez.PaymentType.send ||
              (!funded.containsKey(tx.id) &&
                  !dollarSends.any((ex) => _isDollarLegOf(tx, ex))))
          .toList();
    }
  }

  // One row per user intent, judged only against rows still on the list.
  final collapsed = _collapsePolymarketFlows(
    rows,
    ownAddresses: ownAddresses,
    keepVenueMoves: keepVenueMoves,
    classify: classify,
    links: deliveryLinks,
    receivedUsd: receivedUsd,
    fundingPaymentOf: fundingPaymentOf,
  );
  // An action that took money from more than one place is one row too:
  // its legs fold into it (multi_source_move_activity.dart).
  if (moves.isEmpty || isHardwareOrWatchOnly) return collapsed;
  return collapseMultiSourceMoves(collapsed, moves,
      // Every account lists every move, as the dollar ledger does.
      onlyUsdb: onlyUsdb || allAccounts,
      walletId: walletId,
      everyRow: sorted,
      dissolved: dissolved);
}

/// ─── Polymarket / Orchestra flow collapse ────────────────────────────
///
/// One activity row per user intent. A single bet used to paint up to
/// four rows (Spark funding send → "Predictions deposit" exchange →
/// "Placed prediction", plus the claim flow's mirror three) because
/// every plumbing leg of the BTC↔USDC.e conversion rendered
/// independently. This pass hides the moved-money legs and keeps the
/// user-meaningful row:
///
///   * "Placed prediction" / "Won prediction" (PolymarketTransaction)
///     — never hidden.
///   * Orchestra "Predictions deposit/withdraw" exchange rows — hidden
///     only when a Polymarket deposit/withdraw row on the same side sits
///     within ±30 min of it in [transactions]. A bet-flow tag alone no
///     longer hides one: the bet and claim rows it used to stand behind
///     are not on these surfaces, so the move must keep its own row.
///   * Spark SENDS — hidden by id when a listed exchange's settlement
///     record names it as the payment that funded it
///     (settlement_funding_legs.dart); else deterministically when the
///     payment's own destination string equals ANY listed exchange's
///     deposit address
///     (it IS the swap-funding leg, whatever the provider), or the tx id
///     was tagged at send time AND a bitcoin-funded exchange it can stand
///     behind is listed within ±30 min. Only when no destination is
///     extractable does a tightened amount/time heuristic run (±2% AND
///     ±10 min AND direction agreement — the old ±5%/±5 min version
///     ate unrelated sends).
///   * Spark RECEIVES — hidden only as the delivery of a listed row
///     ([ownBitcoinDeliveryReceives]): the receive the delivery
///     reconciler linked to that row, else one receive per row delivering
///     BTC to the wallet's own Spark balance by amount (±10% for the
///     wallet's own withdrawals, whose figure is an estimate until
///     polled, ±2% otherwise) and time (10 min before to 90 min after an
///     own withdrawal or a row settling to an own address, the
///     reconciler's window; 30 min for a bet-flow tag alone; a linked
///     receive whenever it landed); else, for the wallet's own moves to
///     Bitcoin only, the receive whose dollar value when it landed is what
///     the dollars that left buy, less fees, within six hours (a day for a
///     CCTP leg). Fallback: a Spark-protocol receive within
///     ±10 min of a Predictions withdraw row that has no receive yet.
///     Anything looser stays visible — money appearing in the wallet
///     must never vanish unless we're confident it's an internal leg.
///
/// [transactions] must already be the surface's rows (see
/// [assembleActivityRows]): every hide here is justified by a row in the
/// same list, so a row filtered out beforehand cannot hide anything.
///
/// Runs on every activity surface built from `TransactionList`. The
/// settle-side match above is the fix for the claim screenshot where
/// the Spark receive survived next to its withdraw row: the old rules'
/// ±2 min window was measured against the exchange row's CREATION
/// time — Orchestra routinely delivers 3–10 min later.
List<BaseTransaction> _collapsePolymarketFlows(
  List<BaseTransaction> transactions, {
  required Set<String> ownAddresses,
  bool keepVenueMoves = false,
  SwapActivityKind Function(SwapOrder order) classify = swapActivityFor,
  Map<String, OrchestraDeliveryLink>? links,
  ReceivedUsd? receivedUsd,
  String? Function(String operationId)? fundingPaymentOf,
}) {
  // Snapshot the Hive tag boxes once per pass, not per row.
  final betFlowOrderIds = PolymarketSparkTxsService.orchestraOrderSnapshot();
  final betFlowSparkIds = PolymarketSparkTxsService.snapshot();
  final deliveryLinks =
      links ?? PolymarketSparkTxsService.orchestraDeliveryLinks();

  final exchanges = <SwapOrderTransaction>[];
  final polymarketRows = <PolymarketTransaction>[];
  // Every exchange's (lowercased) deposit address — a Spark send whose
  // destination is one of these funded a swap, regardless of provider.
  final exchangeDepositAddresses = <String>{};
  for (final tx in transactions) {
    if (tx is SwapOrderTransaction) {
      exchanges.add(tx);
      final addr = tx.details.depositAddress.trim().toLowerCase();
      if (addr.isNotEmpty) {
        exchangeDepositAddresses.add(addr);
      }
    } else if (tx is PolymarketTransaction) {
      polymarketRows.add(tx);
    }
  }
  if (exchanges.isEmpty && betFlowSparkIds.isEmpty) {
    return transactions;
  }
  // The payments the listed conversions' own records name as their
  // funding: payment id → row.
  final funding = fundingLegsOf(exchanges, paymentOf: fundingPaymentOf);

  bool isPolymarketLeg(SwapOrder d) => classify(d).isPredictions;

  bool hideExchange(SwapOrderTransaction ex) {
    // This is new money paid from Cash App, never the funding leg of a bet.
    if (ex.details.isCashAppPurchase) return false;
    if (keepVenueMoves) return false;
    final d = ex.details;
    if (!isPolymarketLeg(d)) {
      return false;
    }
    // Same-side Polymarket row within ±30 min → that row tells the story
    // and this conversion leg is plumbing. Only rows still on this list
    // count: a bet-flow tag, or a placed/won prediction filtered out
    // upstream, used to hide the move with nothing left in its place.
    final isDepositSide = classify(d).isDeposit;
    final exMs = ex.timestamp.millisecondsSinceEpoch;
    for (final poly in polymarketRows) {
      if ((poly.timestamp.millisecondsSinceEpoch - exMs).abs() >
          30 * 60 * 1000) {
        continue;
      }
      final t = poly.activityType;
      final sameSide = isDepositSide
          ? (t == ActivityType.trade || t == ActivityType.deposit)
          : (t == ActivityType.redeem || t == ActivityType.withdraw);
      if (sameSide) {
        return true;
      }
    }
    // Manual move — no bet/claim nearby. Keep the single exchange row.
    return false;
  }

  // A tagged funding send stands behind the bitcoin-funded conversion it
  // paid for. With no such row listed near it, it is the only trace of
  // the money leaving and stays visible.
  bool hasFundedExchangeNear(SparkTransaction tx) {
    final txMs = tx.timestamp.millisecondsSinceEpoch;
    for (final ex in exchanges) {
      final d = ex.details;
      if (d.coinFrom.toUpperCase() != 'BTC' || d.isCashAppPurchase) continue;
      if ((txMs - ex.timestamp.millisecondsSinceEpoch).abs() <=
          30 * 60 * 1000) {
        return true;
      }
    }
    return false;
  }

  bool hideSparkSend(SparkTransaction tx) {
    // The conversion's own record names this payment as what paid for it.
    if (funding.containsKey(tx.id)) return true;
    // Deterministic next: the payment's own destination string. A
    // match against an exchange deposit address means this send IS the
    // swap-funding leg — hide unconditionally.
    final dest = _sparkSendDestination(tx);
    if (dest != null && dest.isNotEmpty) {
      if (exchangeDepositAddresses.contains(dest)) {
        return true;
      }
      // Destination known and NOT an exchange address → a real send
      // somewhere else. No heuristic fallback; only the explicit
      // funding tag may still hide it (the tag is stamped on this
      // exact tx id at send time), and only behind a listed exchange.
      return betFlowSparkIds.contains(tx.id) && hasFundedExchangeNear(tx);
    }
    if (betFlowSparkIds.contains(tx.id) && hasFundedExchangeNear(tx)) {
      return true;
    }
    // Fallback (no destination on the payload, e.g. cache-hydrated
    // shells): tightened amount/time heuristic against Orchestra
    // exchanges whose DEPOSIT side is BTC (direction agreement — an
    // outbound send can only ever be the deposit half).
    final amountSats = tx.amountSats.abs();
    final txMs = tx.timestamp.millisecondsSinceEpoch;
    for (final ex in exchanges) {
      final d = ex.details;
      if (!d.isOrchestra || d.coinFrom != 'BTC' || d.isCashAppPurchase) {
        continue;
      }
      final fieldSats = _exchangeBtcFieldToSats(d.depositAmount);
      if (fieldSats <= 0) {
        continue;
      }
      final tolSats = max(1, (fieldSats * 0.02).round());
      if ((amountSats - fieldSats).abs() > tolSats) {
        continue;
      }
      if ((txMs - ex.timestamp.millisecondsSinceEpoch).abs() > 10 * 60 * 1000) {
        continue;
      }
      return true;
    }
    return false;
  }

  // The wallet's own deliveries to Bitcoin: each claims its one receive
  // (own_bitcoin_deliveries.dart), the reconciler's links first.
  final ownDeliveries = ownBitcoinDeliveryReceives(
    exchanges,
    transactions.whereType<SparkTransaction>(),
    ownAddresses: ownAddresses,
    classify: classify,
    betFlowOrderIds: betFlowOrderIds,
    links: deliveryLinks,
    receivedUsd: receivedUsd ?? snapshotReceivedUsd(),
  );
  final deliveredRows = ownDeliveries.values.toSet();

  bool hideSparkReceive(SparkTransaction tx) {
    // NOTE: the bet-flow tag box is deliberately IGNORED for receives
    // — an earlier auto-match bug left stale tags on unrelated inbound
    // payments (see the claim-window matcher history), so a tag alone
    // must never hide incoming money.
    if (ownDeliveries.containsKey(tx.id)) return true;
    final amountSats = tx.amountSats.abs();
    final txMs = tx.timestamp.millisecondsSinceEpoch;
    // Fallback for exchanges with missing/foreign-format settle
    // addresses (ownership can't be proven): a Spark-protocol receive
    // may only be hidden when it matches a Predictions WITHDRAW leg on
    // amount (±2%), direction (exchange delivers BTC) AND time
    // (±10 min — Orchestra routinely lands 3–10 min after the exchange
    // row is created). Time alone is NOT enough: a timestamp-only rule
    // here hid genuine P2P receives that happened to land near a bet,
    // on every surface at once — money appearing with no row to
    // explain it. If the exchange's withdrawalAmount is unparseable,
    // the receive stays visible. Lightning / on-chain receives always
    // stay visible on this branch — those are plausibly real money
    // from outside even when the timing lines up.
    if (tx.sparkType == SparkTransactionType.spark) {
      for (final ex in exchanges) {
        // A row whose own receive is already known is not this one's.
        if (deliveredRows.contains(ex.id)) continue;
        final d = ex.details;
        if (!isPolymarketLeg(d)) {
          continue;
        }
        if (d.coinTo.toUpperCase() != 'BTC') {
          continue;
        }
        final fieldSats = _exchangeBtcFieldToSats(d.withdrawalAmount);
        if (fieldSats <= 0) {
          continue;
        }
        final tolSats = max(1, (fieldSats * 0.02).round());
        if ((amountSats - fieldSats).abs() > tolSats) {
          continue;
        }
        if ((txMs - ex.timestamp.millisecondsSinceEpoch).abs() >
            10 * 60 * 1000) {
          continue;
        }
        return true;
      }
    }
    return false;
  }

  /// The dollar leg of a conversion. Moving bitcoin into dollars painted
  /// two rows for one action — the swap AND the token transfer that
  /// settled it — the way a Predictions or Investing deposit used to.
  /// The swap row is the user-meaningful one (it names both ends), so
  /// the settle leg goes, and a dollar transfer with no conversion
  /// beside it still stands on its own. A venue withdrawal whose dollars
  /// Orchestra held past half an hour still takes its arrival by the
  /// exact amount ([_settledDollarLegIds]).
  final dollarLegs = _settledDollarLegIds(
      exchanges, transactions.whereType<UsdbTokenTransaction>(),
      ownAddresses: ownAddresses, classify: classify, funding: funding);
  bool hideDollarLeg(UsdbTokenTransaction tx) => dollarLegs.contains(tx.id);

  return transactions.where((tx) {
    if (tx is SwapOrderTransaction) {
      return !hideExchange(tx);
    }
    if (tx is UsdbTokenTransaction) {
      return !hideDollarLeg(tx);
    }
    if (tx is SparkTransaction) {
      return tx.type == TransactionType.sent
          ? !hideSparkSend(tx)
          : !hideSparkReceive(tx);
    }
    return true;
  }).toList();
}

Widget _buildUnifiedTransactionItem(
    BaseTransaction transaction, BuildContext context, WidgetRef ref) {
  if (transaction is BitcoinTransaction) {
    return _buildBitcoinItem(transaction, context, ref);
  }
  if (transaction is SparkTransaction) {
    return _buildSparkItem(transaction, context, ref);
  }
  if (transaction is SparkUnclaimedDeposit) {
    return _buildUnclaimedItem(transaction, context, ref);
  }
  if (transaction is SparkPendingDeposit) {
    return _buildSparkPendingDepositItem(transaction, context, ref);
  }
  if (transaction is MempoolAddressTransaction) {
    return _buildMempoolItem(transaction, context, ref);
  }
  if (transaction is UsdbTokenTransaction) {
    return _buildUsdbTokenItem(transaction, context, ref);
  }
  if (transaction is SwapOrderTransaction) {
    return _buildSwapOrderItem(transaction, context, ref);
  }
  if (transaction is PolymarketTransaction) {
    return _buildPolymarketItem(transaction, context, ref);
  }
  if (transaction is PolymarketUsdcReceive) {
    return _buildPolymarketUsdcReceiveItem(transaction, context, ref);
  }
  if (transaction is OutlogicTransaction) {
    return _buildOutlogicItem(transaction, context, ref);
  }
  if (transaction is MultiSourceMoveTransaction) {
    return _buildMultiSourceMoveItem(transaction, context, ref);
  }
  return const SizedBox.shrink();
}

/// Public wrapper around [_buildUnifiedTransactionItem] so out-of-file
/// callers (the unified "Search kute" sheet) can render the SAME
/// per-type activity row — correct leading asset icon (Bitcoin / Spark /
/// swap / Outlogic / Polymarket / USDB) AND the canonical tap
/// wiring — instead of re-deriving the icon logic and drifting from the
/// activity feed. The private builder stays private; this is the single
/// exported entrypoint.
Widget buildUnifiedTransactionItem(
        BaseTransaction transaction, BuildContext context, WidgetRef ref) =>
    _buildUnifiedTransactionItem(transaction, context, ref);

/// Public dispatcher that opens the detail surface for any
/// [BaseTransaction], switching on the concrete type and calling the
/// matching private opener used by the activity-feed rows. Added so
/// out-of-file callers (e.g. the unified search screen) can open a
/// transaction's detail sheet without each opener having to be made
/// public individually. Mirrors the `onTap` wiring in the per-type
/// `_build*Item` builders above.
///
/// Returns a `Future` for call-site ergonomics; the underlying openers
/// fire `showModalBottomSheet` / route pushes and return synchronously.
///
/// Start the explorer lookup for an on-chain row the moment it is tapped, so
/// the request is already in flight while the sheet animates in and its flow
/// graph has something to draw on arrival. Lightning and Spark rows have no
/// on-chain braid and are skipped.
void _warmTxDetails(BaseTransaction transaction) {
  String? txid;
  if (transaction is BitcoinTransaction) {
    txid = transaction.id;
  } else if (transaction is MempoolAddressTransaction) {
    txid = transaction.details.txid;
  } else if (transaction is SparkPendingDeposit) {
    txid = transaction.mempoolTx.txid;
  }
  if (txid == null || txid.isEmpty) return;
  unawaited(MempoolAddressService.prefetchTransactions([txid]));
}

Future<void> openTransactionDetails(
    BuildContext context, WidgetRef ref, BaseTransaction transaction) async {
  _warmTxDetails(transaction);
  if (transaction is BitcoinTransaction) {
    _showBitcoinTxDetails(context, ref, transaction);
  } else if (transaction is SparkTransaction) {
    _showSparkTxDetails(context, ref, transaction);
  } else if (transaction is SparkUnclaimedDeposit) {
    _openUnclaimedDeposit(context, ref, transaction);
  } else if (transaction is SparkPendingDeposit) {
    _showSparkPendingDepositDetails(context, ref, transaction);
  } else if (transaction is MempoolAddressTransaction) {
    // Mirror the row tap: seed the on-chain tx lookup + open the modal.
    ref.read(transactionSearchProvider.notifier).state = TransactionSearchModel(
      isLiquid: false,
      txid: transaction.details.txid,
    );
    context.push('/search_modal');
  } else if (transaction is UsdbTokenTransaction) {
    _showUsdbTokenTxDetails(context, ref, transaction);
  } else if (transaction is SwapOrderTransaction) {
    _showSwapOrderDetails(context, ref, transaction);
  } else if (transaction is PolymarketTransaction) {
    _showPolymarketTxDetails(context, ref, transaction);
  } else if (transaction is PolymarketUsdcReceive) {
    _showPolymarketUsdcReceiveDetails(context, ref, transaction);
  } else if (transaction is OutlogicTransaction) {
    _showOutlogicTxDetails(context, ref, transaction);
  } else if (transaction is MultiSourceMoveTransaction) {
    _showMultiSourceMoveDetails(context, ref, transaction);
  }
}

/// Inbound USDC / USDC.e transfer to the Polymarket Safe — indexed
/// via Etherscan and rendered to match the rest of the activity
/// feed (`Sent Bitcoin`-style row: 44sp asset icon with corner
/// arrow, asset chip in the title, address subtitle, signed amount
/// + fiat sub on the right).
Widget _buildPolymarketUsdcReceiveItem(
    PolymarketUsdcReceive tx, BuildContext context, WidgetRef ref) {
  // Dollars money reads in dollars, whatever the Settings currency. Asset
  // identity stays on the leading USDC icon; the row never spells "USDC"
  // out loud.
  // The sender address lives in the sheet's Nerd data, not on the row.
  final fiatStr = formatDollars(tx.amount.toDouble());
  return _TransactionRow(
    onTap: () => _showPolymarketUsdcReceiveDetails(context, ref, tx),
    leading: _AssetTxIcon(assetCode: 'USDC', isSend: false),
    title: _RowTitle(context.l10n.received),
    subtitle: DateFormat('HH:mm').format(tx.timestamp),
    amount: fiatStr,
    flow: ActivityFlow.moneyIn,
    fiatAmount: '',
  );
}

void _showPolymarketUsdcReceiveDetails(
    BuildContext context, WidgetRef ref, PolymarketUsdcReceive tx) {
  TrackingService.transactionDetailViewed('polymarket_usdc_receive');
  // Sheet headline in dollars. Asset identity stays on the leading USDC
  // icon.
  final fiatStr = formatDollars(tx.amount.toDouble());
  final dateStr = activitySheetDate(context, tx.timestamp);
  final hash = tx.id.split(':').first;
  showAppBottomSheet(
    context: context,
    builder: (ctx) {
      // The sheet's own palette, per build: a live theme switch recolours it.
      final c = ctx.colors;
      return AppBottomSheetContainer(
      maxHeight: 0.9,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: SheetScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Consumer(
                builder: (context, ref, _) => TransactionDetailHeader(
                  row: _buildPolymarketUsdcReceiveItem(tx, context, ref),
                ),
              ),
              ReceiptFactTiles(facts: [
                _statusFact(
                    context, context.l10n.completed, AppColors.success),
                _dateFact(context, dateStr),
              ]),
              // Network-free deposit flow: sender → Predictions balance.
              // Amount lives ON the graph (no duplicate text row).
              SizedBox(height: 6.h),
              SimpleFlowGraph(
                mark: SimpleFlowMark.predictions,
                source: SimpleFlowNode(
                    label: context.l10n.activitySender, amount: fiatStr),
                destinations: [
                  SimpleFlowNode(
                    label: context.l10n.predictions,
                    amount: fiatStr,
                    highlight: true,
                  ),
                ],
              ),
              SizedBox(height: 6.h),
              _NerdDataSection(children: [
                _sheetDetailRow(c, context.l10n.network,
                    orchestraChainDisplayName('POLYGON')),
                _sheetDetailRow(
                    c, context.l10n.activityBlock, tx.blockNumber.toString()),
                _sheetDetailRow(c, context.l10n.from, tx.fromAddress,
                    copiable: true, isAddress: true, ctx: ctx),
                _sheetDetailRow(c, context.l10n.activityTxHash, hash,
                    copiable: true, isAddress: true, ctx: ctx),
              ]),
              // The explorer is the bar's primary button; the round Sal
              // button beside it shares the card.
              ReceiptBarAction(
                label: context.l10n.activityViewOnBlockchain,
                onPrimary: () =>
                    _openExplorer(Uri.parse('https://polygonscan.com/tx/$hash')),
                share: moneyReceiptShare(
                    type: ReceiptCardKind.received,
                    asset: ReceiptCardAsset.dollars,
                    usd: tx.amount.toDouble()),
              ),
            ],
          ),
        ),
      ),
    );
    },
  );
}

/// Detail sheet for a same-asset USDC / USDC.e send on Polygon
/// (provider='Native' swap-order row). The standard swap-order sheet
/// renders these as a USDC → USDC swap pair, which is wrong — the
/// asset doesn't change, only the address. Mirror the
/// PolymarketUsdcReceive sheet style so send + receive look like
/// peers in the activity feed, and link to Polygonscan for the
/// destination address (we don't currently persist the on-chain
/// tx hash for native sends).
void _showNativeUsdcSendDetails(
    BuildContext context, WidgetRef ref, SwapOrderTransaction tx) {
  TrackingService.transactionDetailViewed('native_usdc_send');
  final details = tx.details;
  // Sheet headline in dollars. Asset identity stays on the leading USDC
  // icon.
  final dateStr = activitySheetDate(context, tx.timestamp);
  showAppBottomSheet(
    context: context,
    builder: (ctx) {
      // The sheet's own palette, per build: a live theme switch recolours it.
      final c = ctx.colors;
      return AppBottomSheetContainer(
      maxHeight: 0.9,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: SheetScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Consumer(
                builder: (context, ref, _) => TransactionDetailHeader(
                  row: _buildNativeUsdcSendRow(tx, context, ref),
                ),
              ),
              ReceiptFactTiles(facts: [
                _statusFact(
                    context,
                    tx.isComplete
                        ? context.l10n.completed
                        : context.l10n.pending,
                    tx.isComplete ? AppColors.success : c.warning),
                _dateFact(context, dateStr),
              ]),
              _NerdDataSection(children: [
                _sheetDetailRow(c, context.l10n.network,
                    orchestraChainDisplayName('POLYGON')),
                _sheetDetailRow(c, context.l10n.to, details.withdrawalAddress,
                    copiable: true, isAddress: true, ctx: ctx),
              ]),
              ReceiptBarAction(
                label: context.l10n.activityViewOnBlockchain,
                onPrimary: () => _openExplorer(Uri.parse(
                    'https://polygonscan.com/address/${details.withdrawalAddress}')),
                share: moneyReceiptShare(
                    type: ReceiptCardKind.sent,
                    asset: ReceiptCardAsset.dollars,
                    usd: double.tryParse(details.depositAmount)),
              ),
            ],
          ),
        ),
      ),
    );
    },
  );
}

Widget _buildBitcoinItem(
    BitcoinTransaction tx, BuildContext context, WidgetRef ref) {
  final details = tx.btcDetails;
  final labelWalletId = ref.watch(bitcoinLabelsWalletIdProvider);
  final label = labelWalletId == null
      ? null
      : ref.watch(bitcoinLabelsProvider(labelWalletId))[
          bitcoinTransactionLabelKey(tx.id)];
  // Live path uses the existing TxDetails-backed formatters; cache
  // path (details == null, sourced from the Hive snapshot) derives
  // the same row from the primitive received/sent fields exposed
  // via [BitcoinTransaction.receivedSats]/[sentSats] and
  // [BaseTransaction.isConfirmed]. Both paths produce identical
  // visual output for the home Activity row; the live path retains
  // tap-to-detail richness.
  final isReceive = details != null
      ? transactionIsReceived(details, ref)
      : tx.type == TransactionType.received;
  final isPending = details != null
      ? details.chainPosition is! ConfirmedChainPosition
      : !tx.isConfirmed;
  final amountStr = details != null
      ? transactionAmount(details, ref)
      : _formatBtcSats(tx.receivedSats - tx.sentSats, ref);
  final fiatStr = details != null
      ? transactionAmountInFiat(details, ref)
      : ref.watch(
          conversionToFiatProvider((tx.receivedSats - tx.sentSats).abs()));

  // The payee Branta verified when this send was confirmed (stored by
  // its txid; never a lookup).
  final payee = isReceive ? null : watchBrantaPayeeRecord(ref, [tx.id]);
  Widget iconWidget =
      _AssetTxIcon(assetCode: 'BTC', isSend: !isReceive, payee: payee);
  if (isPending) {
    iconWidget = _PendingIconWrapper(child: iconWidget);
  }

  return _TransactionRow(
    onTap: () => _showBitcoinTxDetails(context, ref, tx),
    leading: iconWidget,
    payee: payee,
    title: _RowTitle(isReceive
        ? context.l10n.received
        : payee != null
            ? context.l10n.confirmationSentToWallet(payee.name)
            : context.l10n.sent),
    // The payment label when there is one, otherwise just the time. The
    // rail is Nerd data on the detail sheet.
    subtitle: label ?? DateFormat('HH:mm').format(tx.timestamp),
    status: isPending
        ? _RowStatus(text: context.l10n.pending, color: context.colors.warning)
        : null,
    amount: amountStr,
    flow: isReceive ? ActivityFlow.moneyIn : ActivityFlow.moneyOut,
    amountIsBtc: true,
    fiatAmount: fiatStr,
  );
}

/// Helper used when rendering cache-sourced [BitcoinTransaction]s
/// whose live `btcDetails` is null. Mirrors the formatting that
/// `transactionAmount(TxDetails)` produces for the live path so the
/// row text is visually identical regardless of source.
String _formatBtcSats(int signedSats, WidgetRef ref) {
  final settings = ref.read(settingsProvider);
  final unit = settings.btcFormat;
  // Direction is conveyed by the row's icon + amount color; the
  // `+`/`-` prefix is redundant and reads as noise. ₿ prefix (BIP-177)
  // replaces the trailing `sats`/`BTC` unit suffix; mirrors the
  // `conversionProvider` cache path so live and cache produce identical
  // strings.
  final magnitude = signedSats.abs();
  return '₿${magnitude.toFormattedString(unit)}';
}

Widget _buildSparkItem(
    SparkTransaction tx, BuildContext context, WidgetRef ref) {
  // Use the safe accessors so a Hive-hydrated row (no live
  // `details`) still renders the user-visible bits — direction,
  // amount, channel, pending dot — from the cached primitives.
  final isSend = tx.type == TransactionType.sent;
  final direction = isSend ? context.l10n.sent : context.l10n.received;
  final assetCode = tx.sparkType == SparkTransactionType.lightning
      ? 'Lightning'
      : tx.sparkType == SparkTransactionType.spark
          ? 'Spark'
          : 'BTC';
  final isPending = tx.isPending;
  // The payee Branta verified when this send was confirmed: its logo and
  // name, from the payment's stored record (never a lookup).
  final payee = isSend ? watchBrantaPayeeRecord(ref, [tx.id]) : null;
  // The daily reward on the Dollars balance, paid as bitcoin: titled as
  // such; everything else about the row is a receive's.
  final isDollarsYield = !isSend && watchIsDollarsYield(ref, tx.id);

  Widget iconWidget = _AssetTxIcon(
      assetCode: assetCode, isSend: isSend, payee: payee);
  if (isPending) {
    iconWidget = _PendingIconWrapper(child: iconWidget);
  }

  return _TransactionRow(
    onTap: () => _showSparkTxDetails(context, ref, tx),
    leading: iconWidget,
    payee: payee,
    title: _RowTitle(payee != null
        ? context.l10n.confirmationSentToWallet(payee.name)
        : isDollarsYield
            ? context.l10n.activityDollarsYield
            : direction),
    // The rail (Lightning / Spark / on-chain) is Nerd data on the sheet.
    subtitle: DateFormat('HH:mm').format(tx.timestamp),
    status: isPending
        ? _RowStatus(text: context.l10n.pending, color: context.colors.warning)
        : null,
    amount: sparkTransactionAmount(tx, ref),
    flow: isSend ? ActivityFlow.moneyOut : ActivityFlow.moneyIn,
    amountIsBtc: true,
    fiatAmount: sparkTransactionAmountInFiat(tx, ref),
  );
}

Widget _buildOutlogicItem(
    OutlogicTransaction tx, BuildContext context, WidgetRef ref) {
  final isBuy = tx.isBuy;
  final fiatAsset = tx.fiatAsset;
  final fiatAmt = tx.fiatAmount;
  final status = tx.details.status;
  final isPending = tx.isPending;

  // Status badge for non-completed orders
  _RowStatus? badge;
  if (status == 'COMPLETED') {
    badge = null;
  } else if (status == 'CANCELED' ||
      status == 'EXPIRED' ||
      status == 'REJECTED') {
    badge = _RowStatus(text: status.capitalize(), color: AppColors.marketDown);
  } else if (status == 'REFUNDED') {
    badge = _RowStatus(text: context.l10n.refunded, color: AppColors.error);
  } else if (status == 'DEPOSIT_CONFIRMED' || status == 'APPROVED') {
    // User's action is done; treat as effectively complete in the UI.
    badge = _RowStatus(
        text: _outlogicStatusLabel(context, status), color: AppColors.success);
  } else {
    badge = _RowStatus(
        text: _outlogicStatusLabel(context, status),
        color: context.colors.warning);
  }

  final direction = isBuy
      ? context.l10n.activityRowBought('Bitcoin')
      : context.l10n.activityRowSold('Bitcoin');

  Widget iconWidget = _OutlogicTxIcon(isBuy: isBuy, fiatAsset: fiatAsset);
  if (isPending) {
    iconWidget = _PendingIconWrapper(child: iconWidget);
  }

  return _TransactionRow(
    onTap: () => _showOutlogicTxDetails(context, ref, tx),
    leading: iconWidget,
    title: _RowTitle(direction),
    // The provider is Nerd data on the sheet.
    subtitle: DateFormat('HH:mm').format(tx.timestamp),
    status: badge,
    amount: '$fiatAmt $fiatAsset',
    fiatAmount: isBuy
        ? '${tx.details.fromAmount.toStringAsFixed(2)} $fiatAsset'
        : '',
  );
}

String _outlogicStatusLabel(BuildContext context, String status) {
  switch (status) {
    case 'WAITING_FOR_DEPOSIT':
      return context.l10n.activityAwaitingDeposit;
    case 'AWAITING_DEPOSIT':
      return context.l10n.activityAwaitingDeposit;
    case 'DEPOSIT_RECEIVED':
      return context.l10n.activityDepositReceived;
    case 'DEPOSIT_CONFIRMED':
      return context.l10n.confirmed;
    case 'APPROVED':
      return context.l10n.activityApproved;
    default:
      return status.replaceAll('_', ' ').capitalize();
  }
}

void _showOutlogicTxDetails(
    BuildContext context, WidgetRef ref, OutlogicTransaction tx) {
  TrackingService.transactionDetailViewed('outlogic');
  final order = tx.details;
  final isBuy = tx.isBuy;
  final dateStr = activitySheetDate(context, tx.timestamp);

  String statusText = _outlogicStatusLabel(context, order.status);
  // Null: the pending amber, resolved in the sheet so it follows the theme.
  Color? statusColor;
  if (order.status == 'COMPLETED' ||
      order.status == 'DEPOSIT_CONFIRMED' ||
      order.status == 'APPROVED') {
    statusColor = AppColors.success;
  } else if (order.isTerminal) {
    statusColor = AppColors.error;
  } else {
    statusColor = null;
  }

  showAppBottomSheet(
    context: context,
    // `ctx` (the live modal-route context), not the captured outer
    // `context`: the tx row is often scrolled out and deactivated by
    // the time the sheet builds, so MediaQuery.of(context) walked a
    // dead element → "Null check operator used on a null value".
    builder: (ctx) {
      // The sheet's own palette, per build: a live theme switch recolours it.
      final c = ctx.colors;
      return AppBottomSheetContainer(
      maxHeight: 0.9,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: SheetScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Consumer(
                  builder: (context, ref, _) => TransactionDetailHeader(
                    row: _buildOutlogicItem(tx, context, ref),
                    date: dateStr,
                  ),
                ),
                ReceiptFactTiles(facts: [
                  _statusFact(context, statusText, statusColor),
                  ..._fiatSnapshotFacts(context, ref, order.id),
                  if (order.trade != null)
                    ReceiptFact(
                        label: context.l10n.youReceive,
                        value:
                            '${order.trade!.toAmount} ${order.trade!.toAsset}'),
                ]),
                // SEPA bank details stay VISIBLE for buy orders — these
                // are what the user has to copy/paste into their bank
                // to complete the transfer. Hiding them defeats the
                // purpose of the sheet. Each on its own full-width row.
                if (isBuy && order.depositSepaAddress != null)
                  ReceiptLongRow(
                      label: 'IBAN',
                      value: order.depositSepaAddress!,
                      copiable: true),
                if (isBuy && order.depositSepaBic != null)
                  ReceiptLongRow(
                      label: 'BIC', value: order.depositSepaBic!, copiable: true),
                if (isBuy && order.depositSepaBeneficiary != null)
                  ReceiptLongRow(
                      label: context.l10n.receiveBeneficiary,
                      value: order.depositSepaBeneficiary!,
                      copiable: true),
                if (isBuy && order.transferCode != null)
                  ReceiptLongRow(
                      label: context.l10n.activityReference,
                      value: order.transferCode!,
                      copiable: true),
                _NerdDataSection(children: [
                  _sheetDetailRow(c, context.l10n.provider, 'Outlogic'),
                  // Trade mechanics, with the unit the value is quoted in.
                  if (order.trade != null) ...[
                    _sheetDetailRow(c, context.l10n.fee,
                        '${order.trade!.feeAmount} ${tx.fiatAsset}'),
                    _sheetDetailRow(c, context.l10n.price2,
                        '${order.trade!.price} ${tx.fiatAsset}'),
                  ],
                  if (order.destinationCryptoAddress.isNotEmpty)
                    _sheetDetailRow(c, context.l10n.depositAddress,
                        order.destinationCryptoAddress,
                        copiable: true, isAddress: true, ctx: ctx),
                  _sheetDetailRow(c, context.l10n.orderId, order.id,
                      copiable: true, ctx: ctx),
                ]),
                // A done purchase or sale shares its card (Done beside it);
                // an order still waiting, or one that failed, does not.
                ReceiptBarAction.none(
                    share: statusColor == AppColors.success
                        ? _outlogicShare(context, tx)
                        : null),
              ],
            ),
          )),
    );
    },
  );
}

/// A done bank order's card (receipt_share.dart): the bitcoin bought or
/// sold, and the money paid or got in the order's own currency.
ReceiptShare _outlogicShare(BuildContext context, OutlogicTransaction tx) {
  final order = tx.details;
  final trade = order.trade;
  final isBuy = tx.isBuy;
  final btc = isBuy ? trade?.toAmount : order.fromAmount;
  final fiat = isBuy ? order.fromAmount : trade?.toAmount;
  String? money;
  if (fiat != null && fiat > 0) {
    try {
      money = NumberFormat.simpleCurrency(
              locale: context.l10n.localeName, name: tx.fiatAsset)
          .format(fiat);
    } catch (_) {
      money = '${fiat.toStringAsFixed(2)} ${tx.fiatAsset}';
    }
  }
  return moneyReceiptShare(
    type: isBuy ? ReceiptCardKind.bought : ReceiptCardKind.sold,
    asset: ReceiptCardAsset.bitcoin,
    amount: money,
    sats: btc == null || btc <= 0 ? null : (btc * 100000000).round(),
  );
}

/// Refunding and mature deposits open the action sheet. Deposits still
/// waiting for confirmations open the read-only pending sheet.
void _openUnclaimedDeposit(
    BuildContext context, WidgetRef ref, SparkUnclaimedDeposit tx) {
  // Waiting on the person (fee above the cap, a failed claim) or being
  // refunded: the claim sheet. Confirming or about to be added
  // automatically: the pending sheet.
  if (tx.needsAction || tx.stage == SparkDepositStage.refunding) {
    _showUnclaimedDepositDetails(context, ref, tx);
  } else {
    _showPendingUnclaimedSheet(context, ref, tx);
  }
}

Widget _buildUnclaimedItem(
    SparkUnclaimedDeposit tx, BuildContext context, WidgetRef ref) {
  final refundTxId = tx.refundTxId;
  final isRefunding = refundTxId != null && refundTxId.isNotEmpty;
  // The SDK can't auto-claim — only THEN do we surface the bespoke
  // "Action Required" prompt. While the deposit is just confirming
  // (or the SDK is mid auto-claim), we render the same way the old
  // mempool-watcher row did: Bitcoin icon with the pending halo,
  // "Received BTC / On-chain · HH:mm", and a Pending badge. Tap
  // opens a bottom sheet with deposit details + a "View on
  // mempool.space" link so the user can drill into chain detail
  // without leaving the app immediately.
  final needsAction = tx.needsAction;

  if (isRefunding || needsAction) {
    // Calm words: the bitcoin is here and waits for one tap, so the row
    // wears the same pending halo as any arriving payment.
    return _TransactionRow(
      onTap: () => _openUnclaimedDeposit(context, ref, tx),
      leading: isRefunding
          ? buildCircularIcon(Icons.replay_rounded, context.colors.warning)
          : _PendingIconWrapper(
              child: _AssetTxIcon(assetCode: 'BTC', isSend: false)),
      title: _RowTitle(isRefunding
          ? context.l10n.refunding
          : context.l10n.activityDepositWaiting),
      subtitle: isRefunding
          ? context.l10n.activityProcessingEllipsis
          : context.l10n.activityTapToAddToBalance,
      status: isRefunding
          ? _RowStatus(
              text: context.l10n.pending, color: context.colors.warning)
          : null,
      amount: ref.watch(conversionProvider(tx.amount.toInt())),
      flow: isRefunding ? ActivityFlow.neutral : ActivityFlow.moneyIn,
      amountIsBtc: true,
      fiatAmount: ref.watch(conversionToFiatProvider(tx.amount.toInt())),
    );
  }

  // Pending receive — Bitcoin icon + halo, opens the pending
  // deposit modal sheet (with a mempool link inside) on tap.
  Widget iconWidget = _AssetTxIcon(assetCode: 'BTC', isSend: false);
  iconWidget = _PendingIconWrapper(child: iconWidget);
  return _TransactionRow(
    onTap: () => _openUnclaimedDeposit(context, ref, tx),
    leading: iconWidget,
    title: _RowTitle(context.l10n.received),
    subtitle: tx.stage == SparkDepositStage.adding
        ? context.l10n.activityAddingToBalance
        : DateFormat('HH:mm').format(tx.timestamp),
    status:
        _RowStatus(text: context.l10n.pending, color: context.colors.warning),
    amount: ref.watch(conversionProvider(tx.amount.toInt())),
    flow: ActivityFlow.moneyIn,
    amountIsBtc: true,
    fiatAmount: ref.watch(conversionToFiatProvider(tx.amount.toInt())),
  );
}

/// Modal sheet for an in-flight Bitcoin deposit: shows whatever
/// primitives the SDK has surfaced (txid, amount, maturity flag)
/// and a "View on mempool.space" CTA so the user can drill into the
/// confirmation tracker without leaving the activity feed
/// involuntarily. Distinct from the action-required modal (which is
/// reached only when the SDK reports `claimError`).
void _showPendingUnclaimedSheet(
    BuildContext context, WidgetRef ref, SparkUnclaimedDeposit tx) {
  TrackingService.transactionDetailViewed('spark_unclaimed_pending');
  final dateStr = activitySheetDate(context, tx.timestamp);
  final txid = tx.txid;
  // On its way in: the round Sal button shares it.
  final share = moneyReceiptShare(
      type: ReceiptCardKind.incoming,
      asset: ReceiptCardAsset.bitcoin,
      sats: tx.amount.toInt());

  showAppBottomSheet(
    context: context,
    builder: (ctx) {
      // The sheet's own palette, per build: a live theme switch recolours it.
      final c = ctx.colors;
      return AppBottomSheetContainer(
      maxHeight: 0.85,
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Consumer(
                builder: (context, ref, _) => TransactionDetailHeader(
                  row: _buildUnclaimedItem(tx, context, ref),
                ),
              ),
              ReceiptFactTiles(facts: [
                _statusFact(
                    context,
                    tx.stage == SparkDepositStage.adding
                        ? context.l10n.activityAddingToBalance
                        : context.l10n.activityArriving,
                    c.warning),
                _dateFact(context, dateStr),
              ]),
              // Rail and tx ID are nerd data — collapsed.
              _NerdDataSection(children: [
                _sheetDetailRow(
                    c, context.l10n.network, context.l10n.activityOnChain),
                if (txid.isNotEmpty)
                  _sheetDetailRow(c, context.l10n.txId, txid,
                      copiable: true, isAddress: true, ctx: ctx),
              ]),
              if (tx.stage == SparkDepositStage.confirming) ...[
                SizedBox(height: 16.h),
                DepositSheetNote(context.l10n.depositAutoAfterConfirmations),
                // Claim now, when offered, is the bar; View on blockchain
                // the bar until then, a text button above it after.
                DepositEarlyClaim(
                  txid: txid,
                  vout: tx.vout,
                  amountSats: tx.amount.toInt(),
                  otherLabel: txid.isEmpty
                      ? null
                      : context.l10n.activityViewOnBlockchain,
                  onOther: txid.isEmpty
                      ? null
                      : () {
                          ctx.pop();
                          _openExplorer(
                              Uri.parse('https://mempool.space/tx/$txid'));
                        },
                  share: share,
                ),
              ] else ...[
                SizedBox(height: 8.h),
                if (txid.isNotEmpty)
                  ReceiptBarAction(
                    label: context.l10n.activityViewOnBlockchain,
                    onPrimary: () {
                      ctx.pop();
                      _openExplorer(
                          Uri.parse('https://mempool.space/tx/$txid'));
                    },
                    share: share,
                  )
                else
                  ReceiptBarAction.none(share: share),
              ],
            ],
          ),
        ),
      ),
    );
    },
  );
}

Widget _buildMempoolItem(
    MempoolAddressTransaction tx, BuildContext context, WidgetRef ref) {
  final owner = ref.watch(bitcoinLabelsWalletIdProvider);
  final label = owner == null
      ? null
      : ref.watch(bitcoinLabelsProvider(owner))[
          bitcoinTransactionLabelKey(tx.details.txid)];
  final isReceive = tx.type == TransactionType.received;
  final isPending = !tx.isConfirmed;
  final amountSats = tx.amount.toInt();

  Widget iconWidget = _AssetTxIcon(assetCode: 'BTC', isSend: !isReceive);
  if (isPending) {
    iconWidget = _PendingIconWrapper(child: iconWidget);
  }

  return _TransactionRow(
    onTap: () => _showTrackedBitcoinTxDetails(context, ref, tx, owner),
    leading: iconWidget,
    title: _RowTitle(isReceive ? context.l10n.received : context.l10n.sent),
    subtitle: label ?? DateFormat('HH:mm').format(tx.timestamp),
    status: isPending
        ? _RowStatus(text: context.l10n.pending, color: context.colors.warning)
        : null,
    amount: ref.watch(conversionProvider(amountSats)),
    flow: isReceive ? ActivityFlow.moneyIn : ActivityFlow.moneyOut,
    amountIsBtc: true,
    fiatAmount: ref.watch(conversionToFiatProvider(amountSats)),
  );
}

/// The address a tracked-address wallet watches, or null when it cannot be
/// read. Storage errors are swallowed: the graph then falls back to its
/// received-amount heuristic instead of failing the sheet.
Future<String?> _trackedAddressFor(String? owner) async {
  if (owner == null) return null;
  try {
    return await AuthModel().getExternalAddress(owner);
  } catch (_) {
    return null;
  }
}

void _showTrackedBitcoinTxDetails(BuildContext context, WidgetRef ref,
    MempoolAddressTransaction tx, String? owner) {
  TrackingService.transactionDetailViewed('tracked_bitcoin');
  _warmTxDetails(tx);
  final isReceive = tx.type == TransactionType.received;
  // The tracked address is the wallet's only own address: the flow graph
  // highlights the inputs spent from it and the outputs paid to it. Read it
  // once, outside the builder, so a sheet rebuild never re-reads storage.
  final ownAddress = _trackedAddressFor(owner);
  showAppBottomSheet(
      context: context,
      // The sheet keeps its own context and ref if its source row disappears.
      builder: (ctx) {
        // The sheet's own palette, per build: a live theme switch recolours it.
        final c = ctx.colors;
        return Consumer(
          builder: (context, ref, _) => AppBottomSheetContainer(
                maxHeight: 0.85,
                child: SheetScrollView(
                    padding: EdgeInsets.symmetric(horizontal: 24.w),
                    child: Column(mainAxisSize: MainAxisSize.min, children: [
                      Consumer(
                        builder: (context, ref, _) => TransactionDetailHeader(
                          row: _buildMempoolItem(tx, context, ref),
                          date: activitySheetDate(context, tx.timestamp),
                        ),
                      ),
                      ReceiptFactTiles(facts: [
                        _statusFact(
                            context,
                            tx.isConfirmed
                                ? context.l10n.confirmed
                                : context.l10n.pending,
                            tx.isConfirmed ? AppColors.success : null),
                        ..._fiatSnapshotFacts(context, ref, tx.details.txid),
                      ]),
                      if (owner != null)
                        BitcoinTransactionLabel(
                            txid: tx.details.txid, walletId: owner),
                      // Tx-flow graph (UTXO braid) built entirely from
                      // mempool.space inputs/outputs (values + addresses) with
                      // the fee node on top. Compact skeleton while loading,
                      // nothing on failure; it never blocks or errors.
                      SizedBox(height: 6.h),
                      FutureBuilder<String?>(
                          future: ownAddress,
                          builder: (_, snap) {
                            final addr = snap.data;
                            return TxFlowGraph(
                                txid: tx.details.txid,
                                isSend: !isReceive,
                                ownAddresses: addr == null || addr.isEmpty
                                    ? const {}
                                    : {addr},
                                // Fallback highlight while the address is
                                // unknown: a receive's balance change is the
                                // amount paid to the tracked address.
                                receivedSats: tx.details.balanceChange > 0
                                    ? tx.details.balanceChange
                                    : 0);
                          }),
                      SizedBox(height: 6.h),
                      // Rail and tx ID are nerd data — collapsed.
                      _NerdDataSection(children: [
                        _sheetDetailRow(c, context.l10n.network,
                            context.l10n.activityOnChain),
                        _sheetDetailRow(c, context.l10n.txId, tx.details.txid,
                            copiable: true, isAddress: true, ctx: ctx),
                      ]),
                      ReceiptBarAction(
                        label: context.l10n.activityViewOnBlockchain,
                        onPrimary: () {
                          ref.read(transactionSearchProvider.notifier).state =
                              TransactionSearchModel(
                                  isLiquid: false, txid: tx.details.txid);
                          final router = GoRouter.of(ctx);
                          Navigator.of(ctx).pop();
                          router.push('/search_modal');
                        },
                        share: moneyReceiptShare(
                            type: !isReceive
                                ? ReceiptCardKind.sent
                                : tx.isConfirmed
                                    ? ReceiptCardKind.received
                                    : ReceiptCardKind.incoming,
                            asset: ReceiptCardAsset.bitcoin,
                            sats: tx.details.balanceChange.abs()),
                      ),
                    ])),
              ));
      },
  );
}

Widget _buildSparkPendingDepositItem(
    SparkPendingDeposit tx, BuildContext context, WidgetRef ref) {
  final amountSats = tx.amount.toInt();

  Widget iconWidget = const _AssetTxIcon(assetCode: 'BTC', isSend: false);
  iconWidget = _PendingIconWrapper(child: iconWidget);

  return _TransactionRow(
    onTap: () => _showSparkPendingDepositDetails(context, ref, tx),
    leading: iconWidget,
    title: _RowTitle(context.l10n.receiving),
    // "Arriving · 1 of 3 confirmations": the count is the whole story of
    // this transient row, so it replaces the time. From 3 the SDK is about
    // to add it; the row bridges until the SDK lists the deposit.
    subtitle: tx.confirmations < 3 && !tx.claimInProgress
        ? context.l10n.activityConfirmationsOfThree('${tx.confirmations}')
        : context.l10n.activityAddingToBalance,
    // From the first confirmation, when the provider offers an early
    // claim, the row says so: the offer used to be found only by opening
    // the sheet.
    status: _RowStatus(
        text: !tx.claimInProgress &&
                tx.confirmations >= 1 &&
                tx.confirmations < 3 &&
                ref
                        .watch(depositEarlyClaimOfferProvider((
                          txid: tx.mempoolTx.txid,
                          confirmations: tx.confirmations,
                          amountSats: amountSats,
                        )))
                        .valueOrNull !=
                    null
            ? context.l10n.activityClaimNowAvailable
            : context.l10n.activityArriving,
        color: context.colors.warning),
    amount: ref.watch(conversionProvider(amountSats)),
    flow: ActivityFlow.moneyIn,
    amountIsBtc: true,
    fiatAmount: ref.watch(conversionToFiatProvider(amountSats)),
  );
}

void _showSparkPendingDepositDetails(
    BuildContext context, WidgetRef ref, SparkPendingDeposit tx) {
  TrackingService.transactionDetailViewed('spark_pending_deposit');
  _warmTxDetails(tx);
  final amountSats = tx.amount.toInt();
  final dateStr = activitySheetDate(context, tx.timestamp);
  final txid = tx.mempoolTx.txid;
  // On its way in: the round Sal button shares it.
  final share = moneyReceiptShare(
      type: ReceiptCardKind.incoming,
      asset: ReceiptCardAsset.bitcoin,
      sats: amountSats);

  showAppBottomSheet(
    context: context,
    // The graph can make a busy transaction taller than the screen: cap
    // the sheet like the bitcoin one and let the content scroll.
    builder: (context) {
      // The sheet's own palette, per build: a live theme switch recolours it.
      final c = context.colors;
      return AppBottomSheetContainer(
      maxHeight: 0.9,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: SheetScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Consumer(
                builder: (context, ref, _) => TransactionDetailHeader(
                  row: _buildSparkPendingDepositItem(tx, context, ref),
                ),
              ),
              ReceiptFactTiles(facts: [
                _statusFact(
                    context,
                    tx.confirmations < 3 && !tx.claimInProgress
                        ? context.l10n
                            .depositStatusConfirming('${tx.confirmations}')
                        : context.l10n.activityAddingToBalance,
                    null),
                _dateFact(context, dateStr),
              ]),
              // The real incoming transaction from mempool.space, as on the
              // bitcoin sheet: the output worth exactly the incoming amount
              // is the wallet's own.
              SizedBox(height: 6.h),
              TxFlowGraph(txid: txid, receivedSats: amountSats),
              SizedBox(height: 6.h),
              _NerdDataSection(children: [
                _sheetDetailRow(
                    c, context.l10n.network, context.l10n.activityOnChain),
                _sheetDetailRow(c, context.l10n.txId, txid,
                    copiable: true, isAddress: true, ctx: context),
              ]),
              SizedBox(height: 16.h),
              // The normal path, said plainly: added automatically after 3
              // confirmations. Claim now is the optional, costlier one, and
              // shows only when the provider quotes an early claim.
              // Already being added: nothing to wait for or claim.
              // Claim now, when offered, is the bar; View on blockchain
              // the bar until then, a text button above it after.
              if (tx.confirmations < 3 && !tx.claimInProgress) ...[
                DepositSheetNote(context.l10n.depositAutoAfterConfirmations),
                DepositEarlyClaim(
                  txid: txid,
                  amountSats: amountSats,
                  otherLabel: context.l10n.activityViewOnBlockchain,
                  onOther: () {
                    context.pop();
                    _openExplorer(Uri.parse('https://mempool.space/tx/$txid'));
                  },
                  share: share,
                ),
              ] else
                ReceiptBarAction(
                  label: context.l10n.activityViewOnBlockchain,
                  onPrimary: () {
                    context.pop();
                    _openExplorer(Uri.parse('https://mempool.space/tx/$txid'));
                  },
                  share: share,
                ),
            ],
          ),
        ),
      ),
    );
    },
  );
}

Widget _buildUsdbTokenItem(
    UsdbTokenTransaction tx, BuildContext context, WidgetRef ref) {
  final details = tx.details;
  final isSend = details.paymentType == breez.PaymentType.send;
  final isPending = details.status == breez.PaymentStatus.pending;
  final usdbAmount = tx.amount.toInt() / 1e6;
  final usdbStr = usdbAmount.toStringAsFixed(2);

  // 'USD', not the token's own mark: the person holds dollars.
  Widget iconWidget = _AssetTxIcon(assetCode: 'USD', isSend: isSend);
  if (isPending) {
    iconWidget = _PendingIconWrapper(child: iconWidget);
  }

  return _TransactionRow(
    onTap: () => _showUsdbTokenTxDetails(context, ref, tx),
    leading: iconWidget,
    // The user's dollars: a send out of the account is a withdrawal, an
    // incoming transfer a deposit, like every other balance's moves.
    title: _RowTitle(isSend
        ? context.l10n.activityRowWithdraw
        : context.l10n.activityRowDeposit),
    subtitle: _withTime(
        isSend
            ? context.l10n.activityRowFrom(context.l10n.assetDollars)
            : context.l10n.activityRowTo(context.l10n.assetDollars),
        tx.timestamp),
    status: isPending
        ? _RowStatus(text: context.l10n.pending, color: context.colors.warning)
        : null,
    amount: "\$$usdbStr",
    // The amount is already in dollars: no second figure to show.
    fiatAmount: '',
  );
}

void _showUsdbTokenTxDetails(
    BuildContext context, WidgetRef ref, UsdbTokenTransaction tx) {
  TrackingService.transactionDetailViewed('usd_token');
  final payment = tx.details;
  final isSend = payment.paymentType == breez.PaymentType.send;
  final dateStr = activitySheetDate(context, tx.timestamp);


  String statusText;
  // Null: the pending amber, resolved in the sheet so it follows the theme.
  Color? statusColor;
  switch (payment.status) {
    case breez.PaymentStatus.completed:
      statusText = context.l10n.completed;
      statusColor = AppColors.success;
      break;
    case breez.PaymentStatus.failed:
      statusText = context.l10n.failed;
      statusColor = AppColors.error;
      break;
    case breez.PaymentStatus.pending:
      statusText = context.l10n.pending;
      statusColor = null;
      break;
  }

  // Fee
  final feeSat = payment.fees.toInt();
  final showFee = isSend && feeSat > 0;

  // Technical details from token payment
  final sparkPaymentId = payment.id;
  String? txHash;
  final details = payment.details;
  if (details is breez.PaymentDetails_Token) {
    txHash = details.txHash;
  }

  showAppBottomSheet(
    context: context,
    // `ctx` (the live modal-route context), not the captured outer
    // `context`: the tx row is often scrolled out and deactivated by
    // the time the sheet builds, so MediaQuery.of(context) walked a
    // dead element → "Null check operator used on a null value".
    builder: (ctx) {
      // The sheet's own palette, per build: a live theme switch recolours it.
      final c = ctx.colors;
      return AppBottomSheetContainer(
      maxHeight: 0.9,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: SheetScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Consumer(
                builder: (context, ref, _) => TransactionDetailHeader(
                  row: _buildUsdbTokenItem(tx, context, ref),
                ),
              ),
              ReceiptFactTiles(facts: [
                _statusFact(context, statusText, statusColor),
                _dateFact(context, dateStr),
                // Through the shared formatter so the fee follows the sats
                // or BTC setting like every other amount.
                if (showFee)
                  ReceiptFact(
                      label: context.l10n.fee,
                      value: ref.read(conversionProvider(feeSat))),
              ]),
              _NerdDataSection(children: [
                // The rail this settles on is never named on screen for
                // the dollar account (user decision): the person holds
                // USD, not a token on a named network.
                if (txHash != null)
                  _sheetDetailRow(c, context.l10n.activityTxHash, txHash,
                      copiable: true, isAddress: true, ctx: ctx),
                _sheetDetailRow(
                    c,
                    context.l10n.paymentId,
                    sparkPaymentId.contains(':')
                        ? sparkPaymentId.split(':').first
                        : sparkPaymentId,
                    copiable: true,
                    isAddress: true,
                    ctx: ctx),
              ]),
              // SparkScan is the bar's primary button; the round Sal
              // button shares the card, unless the payment failed.
              ReceiptBarAction(
                label: context.l10n.activityViewOnBlockchain,
                onPrimary: () {
                  final cleanId = sparkPaymentId.contains(':')
                      ? sparkPaymentId.split(':').first
                      : sparkPaymentId;
                  _openExplorer(Uri.parse(
                      'https://sparkscan.io/tx/$cleanId?network=mainnet'));
                },
                share: payment.status == breez.PaymentStatus.failed
                    ? null
                    : moneyReceiptShare(
                        type: isSend
                            ? ReceiptCardKind.sent
                            : payment.status == breez.PaymentStatus.pending
                                ? ReceiptCardKind.incoming
                                : ReceiptCardKind.received,
                        asset: ReceiptCardAsset.dollars,
                        usd: tx.amount.toInt() / 1e6),
              ),
            ],
          ),
        ),
      ),
    );
    },
  );
}

/// Same-asset USDC transfer (USDC → USDC, USDC → USDC.e). Visually a
/// "Send", not a swap — single asset icon, plain "Send · HH:mm"
/// subtitle, signed amount. Tapping opens the native send detail
/// sheet so users can copy the destination / view the on-chain hash.
Widget _buildNativeUsdcSendRow(
    SwapOrderTransaction tx, BuildContext context, WidgetRef ref) {
  final details = tx.details;
  final isPending = details.isPending;
  final amount = double.tryParse(details.depositAmount) ?? 0;
  // Match the Spark / on-chain row layout: directional icon, "Sent"
  // title (no asset chip — identity is in the icon), "via Polygon ·
  // HH:mm" subtitle, no leading sign on the amount (the directional
  // icon already conveys direction). The amount is dollars.
  final fiatStr = formatDollars(amount);
  Widget iconWidget = _AssetTxIcon(assetCode: 'USDC', isSend: true);
  if (isPending) {
    iconWidget = _PendingIconWrapper(child: iconWidget);
  }
  return _TransactionRow(
    onTap: () => _showNativeUsdcSendDetails(context, ref, tx),
    leading: iconWidget,
    title: _RowTitle(context.l10n.sent),
    subtitle: DateFormat('HH:mm').format(tx.timestamp),
    status: !tx.isComplete
        ? _RowStatus(text: context.l10n.pending, color: context.colors.warning)
        : null,
    amount: fiatStr,
    flow: ActivityFlow.moneyOut,
    fiatAmount: '',
  );
}

Widget _buildSwapOrderItem(
    SwapOrderTransaction tx, BuildContext context, WidgetRef ref,
    {VoidCallback? onTap,
    String? amount,
    bool amountIsBtc = false,
    String? fiatAmount,
    _RowStatus? statusOverride,
    String? whereOverride}) {
  final details = tx.details;
  // Delivered to the wallet's own Spark balance, which does not show it
  // yet: still on its way as far as the person can see.
  final awaitingCredit = OwnSparkArrivals.awaitingCredit(details.id);
  final isPending = details.isPending || awaitingCredit;

  // Same-asset transfer (USDC → USDC, USDC → USDC.e on Polygon, etc.).
  // Older builds saved these in the swap-order list with
  // provider='Native', but they're
  // not swaps — same chain, same asset (or canonical equivalents).
  // Render as a plain Send row instead of a swap pair so users don't
  // think their USDC turned into different USDC.
  String _normalizeStable(String coin) {
    final c = coin.toUpperCase();
    return (c == 'USDC' || c == 'USDC.E') ? 'USDC' : c;
  }

  final isSameAssetTransfer = details.networkFrom.toUpperCase() ==
          details.networkTo.toUpperCase() &&
      _normalizeStable(details.coinFrom) == _normalizeStable(details.coinTo);
  if (isSameAssetTransfer) {
    return _buildNativeUsdcSendRow(tx, context, ref);
  }

  final activity = swapActivityFor(details);
  // One balance: bitcoin moving out of or into a venue moves out of or
  // into Investments, and reads exactly as the Investments (Dollars) row
  // does: "Withdraw · from Investments", the same mark.
  final venueBitcoinMove = (activity.isPredictions || activity.isInvesting) &&
      orchestraTouchesBitcoin(details);
  final isPolymarket = activity.isPredictions && !venueBitcoinMove;
  final isTradingPool = activity.isInvesting && !venueBitcoinMove;
  final isDollarPool = activity.isDollars || venueBitcoinMove;
  final isPoolDeposit = activity.isDeposit;
  final isExternal = activity.isExternal;
  final isExternalSend = activity == SwapActivityKind.send;
  // A send paid from dollars lives on the Dollars tab alone, so its row
  // reads in dollars: the dollar mark, the dollars that left as the
  // amount, and what the recipient got under it.
  final isDollarSend = _isDollarFundedSend(details, activity);
  final externalCoin = isDollarSend
      ? 'USD'
      : isExternalSend
          ? details.coinTo
          : details.coinFrom;
  // The payee Branta verified when this send was confirmed, stored by
  // the order's ids (the q_ quote id becomes an ord_ id; the operation
  // id stays). Never a lookup.
  final payee = isExternal && isExternalSend
      ? watchBrantaPayeeRecord(ref, [details.id, details.operationId])
      : null;

  // Cash App deposit (Orchestra / Flashnet onramp). The row is
  // recorded with a Lightning deposit leg, but that is plumbing: the
  // user paid Cash App, so the row names the account it credited,
  // with the Cash App mark as the source icon and
  // the fiat paid on the secondary line.
  final isCashAppPurchase = details.isCashAppPurchase;
  if (isCashAppPurchase) {
    ref.watch(cashAppDeadlinePassedProvider(details.cashAppExpiresAt));
  }
  final purchaseFiat = details.purchaseFiatUsd;

  Widget iconWidget;
  if (isCashAppPurchase) {
    iconWidget = const _CashAppTxIcon();
  } else if (isPolymarket) {
    iconWidget = _PolymarketTxIcon(
      isSend: isPoolDeposit,
      type: isPoolDeposit ? ActivityType.deposit : ActivityType.withdraw,
    );
  } else if (isTradingPool) {
    iconWidget = SizedBox(
      width: 44.sp,
      height: 44.sp,
      child: AssetIcon(assetCode: 'Trading', size: 44.sp),
    );
  } else if (isDollarPool) {
    // Bare mark, no direction arrow, exactly like the Predictions and
    // Investing rows beside it. These are the same shape of row: money
    // moving between the person's own balances, with the direction
    // already spelled out in the title ("Dollar deposit" / "Dollar
    // withdrawal"). The arrow badge belongs to rows where the direction
    // is the only thing distinguishing them, which is not these.
    iconWidget = SizedBox(
      width: 44.sp,
      height: 44.sp,
      child: AssetIcon(assetCode: 'USD', size: 44.sp),
    );
  } else if (isExternal) {
    iconWidget = _AssetTxIcon(
        assetCode: externalCoin, isSend: isExternalSend, payee: payee);
  } else {
    final fromIcon =
        details.coinFrom == 'BTC' && details.networkFrom == 'LIGHTNING'
            ? 'Lightning'
            : details.coinFrom;
    final toIcon = details.coinTo == 'BTC' && details.networkTo == 'LIGHTNING'
        ? 'Lightning'
        : details.coinTo;
    iconWidget = _SwapTxIcon(fromCode: fromIcon, toCode: toIcon);
  }
  if (isPending) {
    iconWidget = _PendingIconWrapper(child: iconWidget);
  }

  String statusLabel;
  Color statusColor = context.colors.warning;

  if (details.isCashAppPurchase) {
    statusLabel = cashAppStatusLabel(details, context.l10n);
    statusColor = details.cashAppPaymentWindowClosed
        ? context.colors.textSecondary
        : details.isComplete
            ? AppColors.success
            : details.isExpired
                ? AppColors.marketDown
                : context.colors.warning;
  } else if (details.isUntrackedLegacyOrder) {
    // A retired provider's order: nothing updates it any more, so it
    // claims neither progress nor an outcome.
    statusLabel = context.l10n.activityNoLongerTracked;
    statusColor = context.colors.textSecondary;
  } else if (details.isExpired) {
    statusLabel = context.l10n.expired;
    statusColor = AppColors.marketDown;
  } else if (awaitingCredit) {
    // Money between the person's own places, not yet landed: "On its
    // way", a row that moves, never a wall.
    statusLabel = context.l10n.activityOnItsWay;
  } else {
    switch (details.status) {
      case 'success':
      case 'settled': // reconciler terminal spelling
        statusLabel = context.l10n.completed;
        statusColor = AppColors.success;
        break;
      case 'overdue':
      case 'expired':
        statusLabel = context.l10n.expired;
        statusColor = AppColors.marketDown;
        break;
      case 'unfulfilled':
      case 'failed':
      case 'emergency':
      case 'settle_data_error':
        statusLabel = context.l10n.activityNeedsAttention;
        statusColor = AppColors.marketDown;
        break;
      case 'refunded':
        statusLabel = context.l10n.refunded;
        statusColor = AppColors.marketDown;
        break;
      // A standing deposit that never became an order: held for return,
      // or already asked back (details offer the refund).
      case 'held':
        statusLabel = context.l10n.activityNeedsReturn;
        statusColor = AppColors.marketDown;
        break;
      case 'refund_requested':
        statusLabel = context.l10n.activityReturnRequested;
        break;
      default:
        statusLabel = context.l10n.activityOnItsWay;
    }
  }

  // Every USD-pegged leg of a swap reads in dollars, regardless of route.
  String fmtFiatStable(double usd) => formatDollars(usd);

  String formatSwapAmount(String rawAmount, String coin) {
    final isOrch = details.isOrchestra;

    if (isOrch) {
      // Orchestra amounts may be in smallest units (from Flashnet API)
      // or already converted to human-readable (from our polling conversion).
      // Detect: if the value looks like smallest units, convert it.
      final humanValue = orchestraRowAmount(rawAmount, coin);

      if (coin == 'BTC') {
        final sats = (humanValue * 100000000).round();
        // `conversionProvider` now embeds the unit suffix itself.
        return ref.watch(conversionProvider(sats));
      }
      final upperCoin = coin.toUpperCase();
      // The dollar token joins the stables: it IS a dollar, and its own
      // ticker must never reach a row.
      if (upperCoin == 'USDC' ||
          upperCoin == 'USDT' ||
          upperCoin == 'USDC.E' ||
          upperCoin == kOrchestraUsdAssetCode) {
        return fmtFiatStable(humanValue);
      }
      final displayCoin = _assetDisplayName(coin);
      return '${humanValue.toStringAsFixed(8)} $displayCoin';
    }

    // Non-Orchestra: amounts are always in human-readable format
    if (coin == 'BTC') {
      final sats = (double.tryParse(rawAmount) ?? 0) * 100000000;
      return ref.watch(conversionProvider(sats.round()));
    }
    final upperCoin = coin.toUpperCase();
    if (upperCoin == 'USDC' || upperCoin == 'USDT' || upperCoin == 'USDC.E') {
      final parsed = double.tryParse(rawAmount) ?? 0;
      return fmtFiatStable(parsed);
    }
    // Cap display precision for everything else. Some providers
    // hand us raw strings with 17–18 decimals (e.g. POL ~ wei),
    // which look broken in the activity row. Six decimals is plenty
    // for any non-stable crypto preview; the detail sheet still
    // shows the full amount via `rawAmount` if a user needs it.
    final displayCoin = _assetDisplayName(coin);
    final parsed = double.tryParse(rawAmount);
    if (parsed != null) {
      // Strip trailing zeros so 0.10000000 → 0.1.
      var formatted = parsed.toStringAsFixed(6);
      if (formatted.contains('.')) {
        formatted = formatted.replaceAll(RegExp(r'0+$'), '');
        formatted = formatted.replaceAll(RegExp(r'\.$'), '');
      }
      return '$formatted $displayCoin';
    }
    return '$rawAmount $displayCoin';
  }

  final bool showBadge =
      !tx.isComplete || awaitingCredit || details.canRefund;

  // A withdrawal to Bitcoin whose bitcoin the order has not reported yet
  // (a CCTP leg out of Investing is written with 0) reads in the dollars
  // that left, never "₿0".
  final bool bitcoinUnknown = !isCashAppPurchase &&
      !isExternal &&
      !isDollarSend &&
      details.coinTo.toUpperCase() == 'BTC' &&
      !OwnSparkArrivals.failedStatuses.contains(details.status) &&
      _swapBitcoinOut(details) <= 0 &&
      _swapUsdIn(details) > 0;

  // Title: what happened, verb first, one line. Context line: where the
  // money went, then the time. The provider, the networks and the full
  // pair are Nerd data on the detail sheet.
  final String title;
  final String where;
  ActivityFlow flow = ActivityFlow.neutral;
  if (isCashAppPurchase) {
    // Money from outside arriving in one of the person's balances.
    title = context.l10n
        .activityRowBought(_cashAppDestinationLabel(context, details));
    where = '';
    flow = ActivityFlow.moneyIn;
  } else if (isPolymarket || isTradingPool || isDollarPool) {
    // A move between the person's own balances: no sign either way.
    final venue = isPolymarket
        ? context.l10n.predictions
        : isTradingPool
            ? context.l10n.trading
            : context.l10n.assetDollars;
    title = isPoolDeposit
        ? context.l10n.activityRowDeposit
        : context.l10n.activityRowWithdraw;
    where = isPoolDeposit
        ? context.l10n.activityRowTo(venue)
        : context.l10n.activityRowFrom(venue);
  } else if (isExternal) {
    // A send paid from dollars is an Investments withdrawal, and
    // Investments says Withdraw, never Send (founder, 2026-10-23). A
    // payee Branta verified names it: "Sent to Strike" (founder,
    // 12 November 2026).
    title = payee != null
        ? context.l10n.confirmationSentToWallet(payee.name)
        : isDollarSend
            ? context.l10n.activityRowWithdraw
            : isExternalSend
                ? context.l10n.sent
                : context.l10n.received;
    // The payee's name already says where it went.
    where = isDollarSend && payee == null
        ? context.l10n.activityRowTo(
            details.coinTo == 'BTC' && details.networkTo == 'LIGHTNING'
                ? 'Lightning'
                : _swapLegLabel(context, details.coinTo))
        : '';
    flow = isExternalSend ? ActivityFlow.moneyOut : ActivityFlow.moneyIn;
  } else {
    final to = details.coinTo == 'BTC' && details.networkTo == 'LIGHTNING'
        ? 'Lightning'
        : _swapLegLabel(context, details.coinTo);
    // The person's own money moved ("Moved · To Bitcoin"); the word swap
    // appears nowhere (founder, 7 November 2026).
    title = context.l10n.receiptCardMoved;
    where = context.l10n.activityRowTo(to);
  }

  return _TransactionRow(
    onTap: onTap ?? () => _showSwapOrderDetails(context, ref, tx),
    leading: iconWidget,
    payee: payee,
    title: _RowTitle(title),
    subtitle: _withTime(whereOverride ?? where, tx.timestamp),
    status: statusOverride ??
        (showBadge ? _RowStatus(text: statusLabel, color: statusColor) : null),
    flow: flow,
    // Lead with what the user RECEIVED — that's the relevant
    // outcome of a swap. The previous "2.04 USDC → 0.00 002 510
    // BTC" read like the user lost USDC; flipping it so the
    // received amount is primary makes the row consistent with
    // the rest (amount column = balance change in your favour).
    // Outflow shifts to the secondary line as "from X coin".
    amount: amount ??
        ((isExternal && !isExternalSend) || isDollarSend || bitcoinUnknown
            ? formatSwapAmount(details.depositAmount, details.coinFrom)
            : formatSwapAmount(details.withdrawalAmount, details.coinTo)),
    amountIsBtc: amount != null
        ? amountIsBtc
        : ((isExternal && !isExternalSend) || isDollarSend || bitcoinUnknown
                ? details.coinFrom
                : details.coinTo) ==
            'BTC',
    // A purchase names the fiat paid ("from $55.00"); the Lightning
    // sats that moved behind it are not what the user handed over.
    // A stuck deposit converted into nothing, so no "→ $0.00" line.
    fiatAmount: fiatAmount ?? (details.isStuckStandingDeposit || bitcoinUnknown
        ? ''
        // A dollar send's delivered amount is the quote's estimate until
        // the first status check writes the real one, and that estimate
        // can round to nothing ("→ ₿0"): no figure until it is known.
        : isDollarSend && !dollarSendDeliveredKnown(details)
        ? ''
        : (isExternal && !isExternalSend) || isDollarSend
        ? '→ ${formatSwapAmount(details.withdrawalAmount, details.coinTo)}'
        : context.l10n.activityFromAmount(isCashAppPurchase &&
                purchaseFiat != null &&
                purchaseFiat.isNotEmpty
            ? '\$$purchaseFiat'
            : formatSwapAmount(details.depositAmount, details.coinFrom))),
  );
}

/// The bitcoin [d] delivers, in BTC (0 while its order has not said).
double _swapBitcoinOut(SwapOrder d) => d.isOrchestra
    ? orchestraRowAmount(d.withdrawalAmount, 'BTC')
    : double.tryParse(d.withdrawalAmount) ?? 0;

/// The dollars that left for [d], when it was paid in a dollar coin.
double _swapUsdIn(SwapOrder d) {
  final c = d.coinFrom.toUpperCase();
  if (c != 'USDC' && c != 'USDC.E' && c != 'USDT' && c != 'PUSD' &&
      c != kOrchestraUsdAssetCode) {
    return 0;
  }
  return d.isOrchestra
      ? orchestraRowAmount(d.depositAmount, d.coinFrom)
      : double.tryParse(d.depositAmount) ?? 0;
}

/// One leg of a conversion on its detail sheet: "Lightning", "Dollar",
/// "Bitcoin". The USDC literals never reach the person.
String _swapSheetLegLabel(BuildContext context, String code, String network) {
  if (code == 'BTC' && network == 'LIGHTNING') return 'Lightning';
  final upper = code.toUpperCase();
  if (upper == 'USDC' ||
      upper == 'USDC.E' ||
      upper == 'USDT' ||
      upper == 'PUSD') {
    return context.l10n.activityDollar;
  }
  return _assetDisplayName(code);
}

void _showSwapOrderDetails(
    BuildContext context, WidgetRef ref, SwapOrderTransaction tx) {
  TrackingService.transactionDetailViewed('swap_order');
  showAppBottomSheet(
    context: context,
    builder: (ctx) => _SwapOrderDetailSheet(tx: tx),
  );
}

class _SwapOrderDetailSheet extends ConsumerStatefulWidget {
  final SwapOrderTransaction tx;
  const _SwapOrderDetailSheet({required this.tx});

  @override
  ConsumerState<_SwapOrderDetailSheet> createState() =>
      _SwapOrderDetailSheetState();
}

class _SwapOrderDetailSheetState extends ConsumerState<_SwapOrderDetailSheet> {
  CashAppPurchaseSession? _cashAppSession;
  Timer? _cashAppPoll;

  String _formatShiftAmount(String rawAmount, String coin) {
    if (coin == 'BTC') {
      final sats = (double.tryParse(rawAmount) ?? 0) * 100000000;
      return ref.read(conversionProvider(sats.round()));
    }
    final upperCoin = coin.toUpperCase();
    if (upperCoin == 'USDC' ||
        upperCoin == 'USDT' ||
        upperCoin == 'USDC.E' ||
        // The dollar balance's own token is a dollar too: a Cash App
        // purchase of dollars reads "$50.00", never eight decimals of
        // token.
        upperCoin == kOrchestraUsdAssetCode) {
      // USD-pegged legs read in dollars. The literal coin code never
      // reaches the user — asset identity is in the swap icon at the top
      // of the sheet.
      return formatDollars(double.tryParse(rawAmount) ?? 0);
    }
    return '$rawAmount $coin';
  }

  @override
  void initState() {
    super.initState();
    if (!widget.tx.details.isCashAppPurchase) {
      return;
    }
    _cashAppPoll = Timer.periodic(CashAppPurchaseSession.activePollInterval,
        (_) => _checkClosedCashAppPurchase());
    _checkClosedCashAppPurchase();
  }

  @override
  void dispose() {
    _cashAppPoll?.cancel();
    super.dispose();
  }

  bool _cancelling = false;

  /// Drops an unpaid Cash App purchase from Activity after the person
  /// confirms. The provider has no cancel for an unpaid invoice: it lapses
  /// on its own, and a payment that was already sent still settles to the
  /// same recipient, which the confirmation says. Re-checked against the
  /// live row so a payment that landed while the dialog was open wins.
  Future<void> _cancelCashAppPurchase(SwapOrder order) async {
    var confirmed = false;
    await showCustomAlertDialog(
      context: context,
      title: context.l10n.cashAppCancelPurchaseTitle,
      content: context.l10n.cashAppCancelPurchaseBody,
      buttons: [
        CustomAlertAction.destructive(
          text: context.l10n.cashAppCancelPurchase,
          // showDialog puts the dialog on the root navigator; popping the
          // nearest one from inside the sheet closed the wrong route and
          // left the dialog standing.
          onPressed: () {
            confirmed = true;
            Navigator.of(context, rootNavigator: true).pop();
          },
        ),
        CustomAlertAction.secondary(
          text: context.l10n.cashAppKeepPurchase,
          onPressed: () => Navigator.of(context, rootNavigator: true).pop(),
        ),
      ],
    );
    if (!confirmed || !mounted) return;
    final live = _liveOrder(ref.read(swapOrdersProvider));
    if (!kCashAppUnpaidStatuses.contains(live.status)) return;
    setState(() => _cancelling = true);
    try {
      _cashAppPoll?.cancel();
      await ref.read(swapOrdersProvider.notifier).deleteExchange(live.id);
      TrackingService.track('cashapp_purchase_cancelled', params: {
        'source': 'activity',
        'window_closed': live.cashAppPaymentWindowClosed,
      });
    } finally {
      if (mounted) setState(() => _cancelling = false);
    }
    if (!mounted) return;
    final rootContext = Navigator.of(context, rootNavigator: true).context;
    Navigator.of(context).pop();
    showMessageSnackBar(
      context: rootContext,
      message: rootContext.l10n.cashAppPurchaseCancelled,
      error: false,
      duration: const Duration(seconds: 2),
    );
  }

  /// Opens the Cash App amount screen for a fresh purchase. Nothing is
  /// created until the user continues there; this order keeps reconciling.
  void _startNewCashAppPurchase(SwapOrder order) {
    TrackingService.cashAppNewPurchaseTapped(source: 'activity');
    final destination = cashAppDestination(order);
    final wallet = ref
        .read(settingsProvider)
        .wallets
        .where((wallet) => wallet.id == order.walletId)
        .firstOrNull;
    final rootContext = Navigator.of(context, rootNavigator: true).context;
    Navigator.of(context).pop();
    TrackingService.markEntrySource('move', 'activity');
    TrackingService.markEntrySource('buy', 'activity');
    // Buying again repeats the purchase that was made, on the same locked
    // door the original buy used: a venue order reopens that venue's buy,
    // a dollar order the dollars door, and a bitcoin order the plain
    // Buy bitcoin door pointed at the wallet it credited. Never an
    // unlocked sheet: nothing here offers a move between wallets.
    final ledgerVenue =
        destination?.isVenue == true && wallet?.isLedger == true;
    showDepositSheet(
      rootContext,
      lockedSide: switch (destination) {
        CashAppDestination.predictions => MoveLockedSide.buyToPredictions,
        CashAppDestination.investing => MoveLockedSide.buyToHyperliquid,
        CashAppDestination.dollars => MoveLockedSide.depositToUsd,
        _ => MoveLockedSide.depositFromFiat,
      },
      // A savings wallet's own purchase credits that wallet, exactly as
      // its Purchase button does; the spending account is the default.
      fiatDepositWalletId:
          wallet != null && !wallet.isSparkWallet && !ledgerVenue
              ? wallet.id
              : null,
      venueWalletId: ledgerVenue ? wallet?.id : null,
      cashAppSource: true,
    );
  }

  /// The stored row this sheet shows. Background sync swaps a quote id for
  /// the real order id, possibly while this sheet is open; the sheet
  /// follows the row (see [liveSwapOrderRow]), so its explorer button and
  /// status never wait for the sheet to be opened again.
  SwapOrder _liveOrder(List<SwapOrder> orders) =>
      liveSwapOrderRow(widget.tx.details, orders);

  /// While a closed unpaid purchase is shown, check its status the way the
  /// payment sheet does, so a payment that may still be landing is never
  /// met with a new purchase offer. Nothing is stored; background sync owns
  /// the order.
  Future<void> _checkClosedCashAppPurchase() async {
    final order = _liveOrder(ref.read(swapOrdersProvider));
    if (!order.cashAppPaymentWindowClosed) {
      return;
    }
    var session = _cashAppSession;
    final started = session == null;
    session ??= _cashAppSession =
        CashAppPurchaseSession(storedOrders: () => ref.read(swapOrdersProvider))
          ..beginStored(order);
    final offered = session.canOfferNewPurchase;
    await session.poll((id) async {
      final response = await OrchestraService.getStatus(id);
      return response.isSuccess ? response.data : null;
    });
    if (mounted && (started || session.canOfferNewPurchase != offered)) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final details = _liveOrder(ref.watch(swapOrdersProvider));
    if (details.isCashAppPurchase) {
      ref.watch(cashAppDeadlinePassedProvider(details.cashAppExpiresAt));
    }
    final cashAppSession = _cashAppSession;
    if (cashAppSession != null) {
      ref.watch(
          cashAppDeadlinePassedProvider(cashAppSession.newPurchaseOfferAt));
    }
    // "Create new purchase" opens Cash App; watched so it follows the
    // policy live.
    final cashAppOffered = onrampVisible(
        ref.watch(runtimeCapabilitiesProvider), kOnrampCashApp);

    // Vendor states collapse into a few plain words; the raw status code
    // stays readable under Nerd data.
    var (text: statusText, color: statusColor) =
        _swapOrderSheetStatus(context, details);

    if (details.isCashAppPurchase) {
      statusText = cashAppStatusLabel(details, context.l10n);
      statusColor = details.cashAppPaymentWindowClosed
          ? context.colors.textSecondary
          : details.isComplete
              ? AppColors.success
              : details.isExpired
                  ? AppColors.error
                  : context.colors.warning;
    }

    final isOrchestra = details.isOrchestra;
    // Cash App deposit: the header says what was paid and what arrived.
    // The Lightning deposit network and the 0 rate are plumbing and stay
    // out of the sheet entirely.
    final isCashAppPurchase = details.isCashAppPurchase;

    final activity = swapActivityFor(details);

    return KeyboardDismissOnTap(
      child: AppBottomSheetContainer(
        maxHeight: 0.9,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: SheetScrollView(
            padding: EdgeInsets.only(bottom: 16.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Consumer(
                  builder: (context, ref, _) => TransactionDetailHeader(
                    row: _buildSwapOrderItem(widget.tx, context, ref),
                    date: activitySheetDate(context, widget.tx.timestamp),
                    // A conversion's row names only where it went; the
                    // sheet keeps both legs ("Dollar → Bitcoin").
                    note: activity == SwapActivityKind.swap &&
                            !isCashAppPurchase
                        ? context.l10n.activitySwapLegs(
                            _swapSheetLegLabel(
                                context, details.coinFrom, details.networkFrom),
                            _swapSheetLegLabel(
                                context, details.coinTo, details.networkTo))
                        : null,
                  ),
                ),
                ReceiptFactTiles(facts: [
                  _statusFact(context, statusText, statusColor),
                  // Only a stuck deposit, which converted into nothing and
                  // so has no figure under its amount, names what was sent.
                  if (details.isStuckStandingDeposit)
                    ReceiptFact(
                        label: context.l10n.deposit,
                        value: _formatShiftAmount(
                            details.depositAmount, details.coinFrom)),
                  if (activity.isExternal)
                    ReceiptFact(
                        label: context.l10n.network,
                        value:
                            '${orchestraChainDisplayName(details.networkFrom)} → ${orchestraChainDisplayName(details.networkTo)}'),
                ]),
                // A move between the person's own balances (Add to
                // Investments from Bitcoin, a purchase paid by Dollars, a
                // venue's cash going home): its steps, live, then the
                // record once done.
                if (!isCashAppPurchase) SwapRowStepsSection(row: details),
                ..._oneTimeReceiveOutcome(context, c, details),
                CctpRefundOutcome(row: details),
                // What moved is the header: the row's amount (what arrived)
                // and the figure under it (what was paid, "from ₿3,964").
                // The provider, the chains and the rate are routing detail
                // under Nerd data.
                // Network-free deposit/swap flow: from-leg → to-leg. Derived
                // entirely from local fields (no network). For Polymarket-tagged
                // Orchestra rows the legs read "Your wallet → Predictions" (deposit)
                // or "Predictions → Your wallet" (withdraw); generic swaps show the
                // human leg names.
                () {
                  // A move between the person's own balances names its
                  // path on its step line already ("Bitcoin → Dollars ·
                  // $9.87"): never twice.
                  if (!isCashAppPurchase &&
                      !MoveSteps.ofRow(details).isEmpty) {
                    return const SizedBox.shrink();
                  }
                  final isPolymarketRow = activity.isPredictions;
                  String legName(String code, String network) {
                    if (code == 'BTC' && network == 'LIGHTNING') {
                      return 'Lightning';
                    }
                    final upper = code.toUpperCase();
                    if (!activity.isExternal &&
                        (upper == 'USDC' ||
                            upper == 'USDC.E' ||
                            upper == 'USDT' ||
                            upper == 'PUSD')) {
                      return context.l10n.activityDollar;
                    }
                    return _assetDisplayName(code);
                  }

                  String fromLabel;
                  String toLabel;
                  if (isCashAppPurchase) {
                    fromLabel = 'Cash App';
                    toLabel = _cashAppDestinationLabel(context, details);
                  } else if (isPolymarketRow) {
                    final isDeposit = activity.isDeposit;
                    fromLabel = isDeposit
                        ? context.l10n.activityYourWallet
                        : context.l10n.predictions;
                    toLabel = isDeposit
                        ? context.l10n.predictions
                        : context.l10n.activityYourWallet;
                  } else if (activity == SwapActivityKind.receive) {
                    // A receive from outside: the coin and the network it
                    // came from, into the balance it lands in ("USDC on
                    // Polygon → Bitcoin"). Never a venue's name, even when
                    // the coin and network are one's.
                    fromLabel = context.l10n.sendAssetOnNetwork(
                        _assetDisplayName(details.coinFrom),
                        orchestraChainDisplayName(details.networkFrom));
                    toLabel = details.networkTo.toUpperCase() == 'SPARK' &&
                            details.coinTo.toUpperCase() ==
                                kOrchestraUsdAssetCode.toUpperCase()
                        ? context.l10n.portfolioBalanceDollars
                        : legName(details.coinTo, details.networkTo);
                  } else {
                    fromLabel = legName(details.coinFrom, details.networkFrom);
                    toLabel = legName(details.coinTo, details.networkTo);
                  }
                  // The disc: what the money became (Predictions for its
                  // own rows).
                  final toCoin = details.coinTo.toUpperCase();
                  final mark = isPolymarketRow
                      ? SimpleFlowMark.predictions
                      : toCoin == 'BTC'
                          ? (details.networkTo.toUpperCase() == 'LIGHTNING'
                              ? SimpleFlowMark.lightning
                              : SimpleFlowMark.bitcoin)
                          : SimpleFlowMark.dollars;
                  // Labels-only — both leg amounts already show in the
                  // Send / Receive rows above, so the graph just draws the path.
                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: 6.h),
                    child: SimpleFlowGraph(
                      mark: mark,
                      source: SimpleFlowNode(label: fromLabel, amount: ''),
                      destinations: [
                        SimpleFlowNode(
                          label: toLabel,
                          amount: '',
                          highlight: true,
                        ),
                      ],
                    ),
                  );
                }(),
                // Provider, chains, rate, raw status, addresses, exchange
                // ID and refund address are nerd data — collapsed.
                _NerdDataSection(
                    children: _swapOrderNerdRows(context, c, details,
                        formatAmount: _formatShiftAmount)),
                // An unpaid purchase can be dropped. Nothing is owed on an
                // invoice nobody paid; the row goes and the invoice simply
                // lapses. A paid or settling purchase has money in flight
                // and offers no such thing.
                if (isCashAppPurchase &&
                    kCashAppUnpaidStatuses.contains(details.status)) ...[
                  SizedBox(height: 16.h),
                  AppButton(
                    text: context.l10n.cashAppCancelPurchase,
                    variant: AppButtonVariant.secondary,
                    isLoading: _cancelling,
                    onPressed: _cancelling
                        ? null
                        : () => _cancelCashAppPurchase(details),
                    compact: true,
                  ),
                ],
                // Offered once the grace period passed and a fresh check
                // still reports the order unpaid, as in the payment sheet.
                // A Buy door is always drawn (founder decision, October
                // 2026): with Cash App withheld the tap opens the "no
                // purchase providers" sheet instead of a new purchase.
                if (isCashAppPurchase &&
                    details.cashAppPaymentWindowClosed &&
                    (cashAppSession?.canOfferNewPurchase ?? false)) ...[
                  SizedBox(height: 16.h),
                  AppButton(
                    text: context.l10n.cashAppCreateNewPurchase,
                    onPressed: () => cashAppOffered
                        ? _startNewCashAppPurchase(details)
                        : showBuyUnavailableSheet(context),
                    compact: true,
                  ),
                ],
                // A retired provider's order is history only: Kute can no
                // longer check or change it, and says so.
                if (details.isUntrackedLegacyOrder) ...[
                  SizedBox(height: 16.h),
                  Text(context.l10n.activityLegacyOrderNote,
                      style: TextStyle(
                          color: c.textSecondary, fontSize: 14.sp)),
                ],

                if (isOrchestra) OrchestraSwapRefundAction(order: details),

                // Track this exchange is the bar's primary button, the
                // round Sal button beside it sharing the receipt's card.
                ..._orchestraTrackExchange(context, c, details,
                    bar: true, share: _swapReceiptShare(context, details)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// What a swap order's receipt shares (receipt_share.dart), by what its
/// row says it is: a purchase (Cash App) BOUGHT, once paid and done;
/// dollars into bitcoin (Withdraw · from Dollars) or any conversion into
/// bitcoin BOUGHT · BITCOIN, out of it SOLD · BITCOIN; another move between
/// the person's own balances MOVED ("Bitcoin → Predictions"); a send to
/// someone SENT; a receive RECEIVED (ON ITS WAY until it lands).
/// Nothing for an order that failed, expired, was refunded or is held, a
/// retired provider's order or a stuck deposit.
ReceiptShare? _swapReceiptShare(BuildContext context, SwapOrder d) {
  const stopped = {
    'expired',
    'overdue',
    'unfulfilled',
    'failed',
    'emergency',
    'settle_data_error',
    'refunded',
    'held',
    'refund_requested',
  };
  if (d.isUntrackedLegacyOrder ||
      d.isExpired ||
      d.isStuckStandingDeposit ||
      stopped.contains(d.status)) {
    return null;
  }
  final l10n = context.l10n;
  final activity = swapActivityFor(d);
  double value(String raw, String coin) =>
      d.isOrchestra ? orchestraRowAmount(raw, coin) : double.tryParse(raw) ?? 0;
  int? satsOf(String raw, String coin) {
    if (coin.toUpperCase() != 'BTC') return null;
    final v = value(raw, coin);
    return v > 0 ? (v * 100000000).round() : null;
  }

  double? usdOf(String raw, String coin) {
    if (!_isDollarCoin(coin)) return null;
    final v = value(raw, coin);
    return v > 0 ? v : null;
  }

  final inSats = satsOf(d.depositAmount, d.coinFrom);
  final outSats = satsOf(d.withdrawalAmount, d.coinTo);
  final inUsd = usdOf(d.depositAmount, d.coinFrom);
  final outUsd = usdOf(d.withdrawalAmount, d.coinTo);
  String leg(String code, String network) =>
      _swapSheetLegLabel(context, code, network);

  // A dollar transfer on one chain (an older build's "Native" row): a send.
  if (_isDollarCoin(d.coinFrom) &&
      _isDollarCoin(d.coinTo) &&
      d.networkFrom.toUpperCase() == d.networkTo.toUpperCase()) {
    return inUsd == null
        ? null
        : moneyReceiptShare(
            type: ReceiptCardKind.sent,
            asset: ReceiptCardAsset.dollars,
            usd: inUsd);
  }

  if (d.isCashAppPurchase) {
    if (!d.isComplete) return null;
    final asset = switch (cashAppDestination(d)) {
      CashAppDestination.predictions => ReceiptCardAsset.predictions,
      CashAppDestination.investing => ReceiptCardAsset.investing,
      CashAppDestination.dollars => ReceiptCardAsset.dollars,
      _ => ReceiptCardAsset.bitcoin,
    };
    return moneyReceiptShare(
      type: ReceiptCardKind.bought,
      asset: asset,
      usd: double.tryParse(d.purchaseFiatUsd ?? '') ?? outUsd,
      sats: outSats,
      what: _cashAppDestinationLabel(context, d),
    );
  }

  final venueBitcoinMove = (activity.isPredictions || activity.isInvesting) &&
      orchestraTouchesBitcoin(d);
  // Dollars into bitcoin, or bitcoin into dollars, is the person's own
  // money moving: "Moved", from the one to the other, never "Bought" or
  // "Sold" (founder, 7 November 2026: buy is only for money from
  // outside).
  if (activity.isDollars && outSats != null && inUsd != null) {
    return moneyReceiptShare(
        type: ReceiptCardKind.moved,
        asset: ReceiptCardAsset.bitcoin,
        usd: inUsd,
        sats: outSats,
        from: l10n.assetDollars,
        to: l10n.bitcoin);
  }
  if (activity.isDollars && inSats != null && outUsd != null) {
    return moneyReceiptShare(
        type: ReceiptCardKind.moved,
        asset: ReceiptCardAsset.dollars,
        usd: outUsd,
        sats: inSats,
        from: l10n.bitcoin,
        to: l10n.assetDollars);
  }
  if (activity.isPredictions ||
      activity.isInvesting ||
      activity.isDollars ||
      venueBitcoinMove) {
    // A move between the person's own balances.
    final venue = activity.isPredictions && !venueBitcoinMove
        ? l10n.predictions
        : activity.isInvesting && !venueBitcoinMove
            ? l10n.trading
            : l10n.assetDollars;
    final venueAsset = activity.isPredictions && !venueBitcoinMove
        ? ReceiptCardAsset.predictions
        : activity.isInvesting && !venueBitcoinMove
            ? ReceiptCardAsset.investing
            : ReceiptCardAsset.dollars;
    final deposit = activity.isDeposit;
    return moneyReceiptShare(
      type: ReceiptCardKind.moved,
      asset: deposit
          ? venueAsset
          : d.coinTo.toUpperCase() == 'BTC'
              ? ReceiptCardAsset.bitcoin
              : ReceiptCardAsset.dollars,
      usd: inUsd ?? outUsd,
      sats: deposit ? inSats : outSats ?? inSats,
      from: deposit ? leg(d.coinFrom, d.networkFrom) : venue,
      to: deposit ? venue : leg(d.coinTo, d.networkTo),
    );
  }

  if (activity.isExternal) {
    if (activity == SwapActivityKind.send) {
      if (_isDollarFundedSend(d, activity) || inUsd != null) {
        return moneyReceiptShare(
            type: ReceiptCardKind.sent,
            asset: ReceiptCardAsset.dollars,
            usd: inUsd);
      }
      if (inSats == null) return null;
      return moneyReceiptShare(
          type: ReceiptCardKind.sent,
          asset: ReceiptCardAsset.bitcoin,
          sats: inSats);
    }
    final landed = d.isComplete && !OwnSparkArrivals.awaitingCredit(d.id);
    final type = landed ? ReceiptCardKind.received : ReceiptCardKind.incoming;
    if (outSats != null) {
      return moneyReceiptShare(
          type: type, asset: ReceiptCardAsset.bitcoin, sats: outSats);
    }
    if (outUsd != null || inUsd != null) {
      return moneyReceiptShare(
          type: type,
          asset: ReceiptCardAsset.dollars,
          usd: outUsd ?? inUsd);
    }
    return null;
  }

  // A conversion between the person's own balances: moved, into bitcoin
  // or out of it, never bought or sold.
  if (outSats != null && inUsd != null) {
    return moneyReceiptShare(
        type: ReceiptCardKind.moved,
        asset: ReceiptCardAsset.bitcoin,
        usd: inUsd,
        sats: outSats,
        from: leg(d.coinFrom, d.networkFrom),
        to: leg(d.coinTo, d.networkTo));
  }
  if (inSats != null && outUsd != null) {
    return moneyReceiptShare(
        type: ReceiptCardKind.moved,
        asset: ReceiptCardAsset.dollars,
        usd: outUsd,
        sats: inSats,
        from: leg(d.coinFrom, d.networkFrom),
        to: leg(d.coinTo, d.networkTo));
  }
  if (outSats == null && inSats == null) return null;
  return moneyReceiptShare(
    type: ReceiptCardKind.moved,
    asset: ReceiptCardAsset.bitcoin,
    sats: outSats ?? inSats,
    from: leg(d.coinFrom, d.networkFrom),
    to: leg(d.coinTo, d.networkTo),
  );
}

/// What became of a one-time receive's deposit that could not complete:
/// "Returned to 0x1234…abcd on Polygon" once it was sent back to the
/// return address the person gave; with none given, the held-deposit
/// copy and the way to Support. Nothing for any other row or state.
List<Widget> _oneTimeReceiveOutcome(
    BuildContext context, AppColorsExtension c, SwapOrder details) {
  if (!isOneTimeReceiveRow(details) || details.id.startsWith('q_')) {
    return const [];
  }
  final l10n = context.l10n;
  final refund = details.refundAddress.trim();
  final note = TextStyle(color: c.textSecondary, fontSize: 14.sp);
  if (details.status == 'refunded' && refund.isNotEmpty) {
    return [
      SizedBox(height: 8.h),
      Text(
        l10n.activityReturnedTo(sendShortAddress(refund),
            orchestraChainDisplayName(details.networkFrom)),
        key: const ValueKey('onetime-receive-returned'),
        style: note,
      ),
    ];
  }
  const failed = {'refunded', 'overdue', 'expired', 'failed', 'unfulfilled'};
  if (refund.isEmpty && failed.contains(details.status)) {
    return [
      SizedBox(height: 8.h),
      Text(l10n.standingDepositsOperatorRefund,
          key: const ValueKey('onetime-receive-needs-support'), style: note),
      SizedBox(height: 12.h),
      AppButton(
        text: l10n.openSupportChat,
        variant: AppButtonVariant.secondary,
        compact: true,
        onPressed: () => unawaited(openSupportChat()),
      ),
    ];
  }
  return const [];
}

/// The status a swap order's detail sheet shows: vendor states collapse
/// into a few plain words (the raw code stays under Nerd data). A Cash
/// App purchase's own wording is the sheet's.
({String text, Color color}) _swapOrderSheetStatus(
    BuildContext context, SwapOrder details) {
  if (details.isUntrackedLegacyOrder) {
    return (
      text: context.l10n.activityNoLongerTracked,
      color: context.colors.textSecondary
    );
  }
  return switch (details.status) {
    'success' || 'settled' => (
        text: context.l10n.completed,
        color: AppColors.success
      ),
    'overdue' || 'expired' => (
        text: context.l10n.expired,
        color: AppColors.error
      ),
    'unfulfilled' || 'failed' || 'settle_data_error' || 'emergency' => (
        text: context.l10n.activityNeedsAttention,
        color: AppColors.error
      ),
    'refunded' => (text: context.l10n.refunded, color: AppColors.error),
    'held' => (text: context.l10n.activityNeedsReturn, color: AppColors.error),
    'refund_requested' => (
        text: context.l10n.activityReturnRequested,
        color: context.colors.warning
      ),
    'processing' || 'exchanging' || 'settling' || 'review' => (
        text: context.l10n.processing,
        color: context.colors.warning
      ),
    _ => (text: context.l10n.pending, color: context.colors.warning),
  };
}

/// A swap order's Nerd data: provider, chains, rate, raw status,
/// addresses, exchange id and refund address. [formatAmount] renders the
/// venue rows' Receive amount; [showReceive] false where the sheet
/// already names what was received.
List<Widget> _swapOrderNerdRows(
  BuildContext context,
  AppColorsExtension c,
  SwapOrder details, {
  required String Function(String rawAmount, String coin) formatAmount,
  bool showReceive = true,
}) {
  final isCashAppPurchase = details.isCashAppPurchase;
  final activity = swapActivityFor(details);
  final isPolymarketRow = activity.isPredictions || activity.isInvesting;
  return [
    _sheetDetailRow(c, context.l10n.provider, details.providerName),
    if (!isCashAppPurchase && details.networkFrom.isNotEmpty)
      _sheetDetailRow(c, context.l10n.activityDepositNetwork,
          orchestraChainDisplayName(details.networkFrom)),
    if (isPolymarketRow && showReceive)
      _sheetDetailRow(c, context.l10n.receive,
          formatAmount(details.withdrawalAmount, details.coinTo)),
    if (details.networkTo.isNotEmpty)
      _sheetDetailRow(c, context.l10n.activityReceiveNetwork,
          orchestraChainDisplayName(details.networkTo)),
    // A rate only where there is one: a dollar-to-dollar move (USDC.e →
    // USDB) records none ("0"), and "Rate 0.0000000" says nothing.
    if (!isCashAppPurchase && _rateShown(details.rate))
      _sheetDetailRow(c, context.l10n.rate, _formatRate(details.rate)),
    if (details.status.isNotEmpty)
      _sheetDetailRow(c, context.l10n.activityStatusCode, details.status),
    // A Cash App purchase "deposit address" is the Lightning
    // invoice Orchestra issued for Cash App to pay. The user's
    // wallet never created it, so name it for what it is and
    // call the settle address the delivery address. Only an
    // invoice a payment followed reads as paid, and a closed,
    // failed or cancelled one can no longer be copied to pay.
    _sheetDetailRow(
        c,
        isCashAppPurchase
            ? kCashAppPaidStatuses.contains(details.status)
                ? context.l10n.activityInvoicePaidByCashApp
                : context.l10n.cashAppInvoice
            : context.l10n.depositAddress,
        details.depositAddress,
        copiable: !isCashAppPurchase ||
            !(details.cashAppPaymentWindowClosed || details.isExpired),
        isAddress: true,
        ctx: context),
    _sheetDetailRow(
        c,
        isCashAppPurchase
            ? context.l10n.activityDeliveredTo
            : context.l10n.activityWithdrawalAddress,
        details.withdrawalAddress,
        copiable: true,
        isAddress: true,
        ctx: context),
    _sheetDetailRow(
        c,
        isCashAppPurchase
            ? context.l10n.orderId
            : context.l10n.activityExchangeId,
        details.id,
        copiable: true,
        isAddress: true,
        ctx: context),
    if (details.providerName == 'BitcoinVN' &&
        details.providerToken != null &&
        details.providerToken!.isNotEmpty)
      _sheetDetailRow(c, context.l10n.orderId, details.providerToken!,
          copiable: true, ctx: context),
    if (details.refundAddress.isNotEmpty)
      _sheetDetailRow(
          c, context.l10n.activityRefundAddress, details.refundAddress,
          copiable: true, isAddress: true, ctx: context),
  ];
}

/// The "Track exchange" button of an Orchestra order: its public explorer,
/// `orchestra.flashnet.xyz/explorer/<order id>`. Same visual shape across
/// providers (matches the "View on Polygonscan" button used for
/// Polymarket transactions). The explorer only shows orders: a quote id is
/// answered with "id must be an order id". A row still holding its quote
/// id (`q_…`; background sync had not swapped it for the order yet) asks
/// for the order at tap time, moves the row to it and opens that; with no
/// order yet it opens nothing and says the exchange is processing. An
/// expired quote, a one-time receive still waiting for its deposit and a
/// synthetic placeholder have no order and no button
/// ([orchestraExplorerOrderId], [orchestraTrackResolvable]).
/// A stuck-deposit row has no order for the explorer to show. A CCTP move
/// not yet turned into an order (`cctp-…`) tracks the leg it is on
/// instead: Circle mints on Arbitrum to the one-time quote's deposit
/// address (the row's `depositAddress`; a standing address only on a
/// record an older build paid), so the same button opens that address's
/// token transfers on Arbiscan until Orchestra's order replaces the row's
/// id.
final _evmAddress = RegExp(r'^0x[0-9a-fA-F]{40}$');

/// Test seam: stands in for the Orchestra status read a quote row's
/// "Track this exchange" tap makes.
@visibleForTesting
Future<Result<OrchestraOrder>> Function(String quoteId)?
    debugOrchestraTrackStatusRead;

/// Test seam: receives the page "Track this exchange" opens instead of
/// launching it.
@visibleForTesting
void Function(Uri uri)? debugOrchestraTrackLaunch;

///
/// [bar]: the receipt's own action, so the button is the floating bar's
/// primary ([ReceiptBarAction]); with no order to track, the default bar
/// and the room under the content. Otherwise (a leg's own Nerd data) the
/// outlined button in place.
/// [share]: the receipt's round Sal button beside the bar (with no order
/// to track, beside Done).
List<Widget> _orchestraTrackExchange(
    BuildContext context, AppColorsExtension c, SwapOrder details,
    {bool bar = false, ReceiptShare? share}) {
  final none =
      bar ? [ReceiptBarAction.none(share: share)] : const <Widget>[];
  if (details.id.isEmpty ||
      details.isStuckStandingDeposit ||
      !details.isOrchestra) {
    return none;
  }
  final cctp = details.id.startsWith('cctp-');
  if (cctp) {
    if (!_evmAddress.hasMatch(details.depositAddress)) return none;
  } else if (orchestraExplorerOrderId(details.id) == null &&
      !orchestraTrackResolvable(details)) {
    return none;
  }
  if (bar) {
    return [
      _OrchestraTrackExchangeButton(order: details, bar: true, share: share)
    ];
  }
  return [
    SizedBox(height: 20.h),
    _OrchestraTrackExchangeButton(order: details),
    SizedBox(height: 10.h),
  ];
}

class _OrchestraTrackExchangeButton extends ConsumerStatefulWidget {
  const _OrchestraTrackExchangeButton(
      {required this.order, this.bar = false, this.share});

  final SwapOrder order;

  /// The receipt's action: the bar's primary button, not one in place.
  final bool bar;

  /// The receipt's round Sal button beside the bar.
  final ReceiptShare? share;

  @override
  ConsumerState<_OrchestraTrackExchangeButton> createState() =>
      _OrchestraTrackExchangeButtonState();
}

class _OrchestraTrackExchangeButtonState
    extends ConsumerState<_OrchestraTrackExchangeButton> {
  bool _resolving = false;

  /// Writes a quote row under the order id the tap found, as background
  /// sync does when its own read finds it: the order row first, then the
  /// quote row goes, in the store and in the Activity cache. Skipped when
  /// sync moved the row meanwhile; built from the stored row, so a status
  /// sync wrote while the read ran is kept.
  Future<void> _store(SwapOrder replacement, OrchestraOrder order) async {
    final quoteId = widget.order.id;
    final stored =
        ref.read(swapOrdersProvider).where((o) => o.id == quoteId).firstOrNull;
    if (stored == null) return;
    final row = legacyRowWithOrderId(stored, replacement.id);
    final orders = ref.read(swapOrdersProvider.notifier);
    await replaceOrchestraRowId(
      oldId: quoteId,
      replacement: row,
      add: orders.addExchange,
      delete: orders.deleteExchange,
    );
    ref.read(walletTransactionCacheProvider.notifier)
      ..removeSwapOrder(quoteId)
      ..mergeSwapOrder(row);
    // The order's pending provider event, which background sync writes
    // when it learns the order id (the create site could not: it only
    // had the quote). Terminal outcomes are reported by sync either way.
    final status = orchestraExchangeStatus(order.status);
    if (!row.isCashAppPurchase &&
        status != 'success' &&
        status != 'refunded' &&
        status != 'expired' &&
        status != 'overdue') {
      unawaited(AffiliateService.logProviderEvent(
        provider: 'orchestra',
        providerOrderId: row.id,
        status: 'pending',
        sourceAsset: row.coinFrom,
        sourceAmount: double.tryParse(row.depositAmount),
        destinationAsset: row.coinTo,
        destinationAmount: double.tryParse(row.withdrawalAmount),
      ).catchError((_) => false));
    }
  }

  Future<void> _open() async {
    final d = widget.order;
    final Uri uri;
    if (d.id.startsWith('cctp-')) {
      uri = Uri.parse('https://arbiscan.io/address/'
          '${d.depositAddress}#tokentxns');
    } else {
      var orderId = orchestraExplorerOrderId(d.id);
      if (orderId == null) {
        if (_resolving) return;
        // The sheet may close or move to the order row while the read
        // runs: the message goes to the root context.
        final rootContext = Navigator.of(context, rootNavigator: true).context;
        setState(() => _resolving = true);
        try {
          orderId = await resolveOrchestraTrackOrderId(
            d,
            read: debugOrchestraTrackStatusRead ?? OrchestraService.getStatus,
            store: _store,
          );
        } finally {
          if (mounted) setState(() => _resolving = false);
        }
        if (orderId == null) {
          if (rootContext.mounted) {
            showMessageSnackBarInfo(
                context: rootContext, message: rootContext.l10n.processing);
          }
          return;
        }
      }
      uri = orchestraExplorerUri(orderId);
    }
    final seam = debugOrchestraTrackLaunch;
    if (seam != null) {
      seam(uri);
      return;
    }
    if (!await launchUrl(uri, mode: LaunchMode.inAppBrowserView)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    if (widget.bar) {
      return ReceiptBarAction(
        label: context.l10n.activityTrackExchange,
        onPrimary: _open,
        busy: _resolving,
        share: widget.share,
      );
    }
    return SizedBox(
      width: double.infinity,
      height: 48.h,
      child: OutlinedButton.icon(
        onPressed: _resolving ? null : _open,
        icon: Icon(Icons.open_in_new_rounded, size: 18.sp),
        label: Text(
          context.l10n.activityTrackExchange,
          style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
        ),
        style: OutlinedButton.styleFrom(
          foregroundColor: c.textPrimary,
          side: BorderSide(color: c.border),
          shape: RoundedRectangleBorder(borderRadius: AppRadius.buttonBorder),
        ),
      ),
    );
  }
}

/// Computes realized P&L for a SELL trade row from the average cost of
/// the earlier BUYs of the same outcome. Returns null when no buy is
/// known.
double? _realizedPnlForPolymarketSell(
        PolymarketTransaction sellTx, WidgetRef ref) =>
    predictionSalePnl(_polymarketHistory(ref), sellTx.activity);

/// The spending account's Predictions records, for cost basis.
Iterable<Activity> _polymarketHistory(WidgetRef ref) => ref
    .read(transactionNotifierProvider)
    .polymarketTransactions
    .map((tx) => tx.activity);

/// True when a "Won prediction" redeem row has an Orchestra USDC→BTC
/// cash-out leg still in flight nearby (±30 min). The exchange row
/// itself is collapsed out of the feed by `_collapsePolymarketFlows`,
/// which would otherwise swallow its PENDING badge — the redeem row
/// carries a "Settling" subtitle suffix instead so the user keeps the
/// in-flight signal until the BTC lands.
bool _hasInFlightWithdrawLeg(PolymarketTransaction redeemTx, WidgetRef ref) {
  // watch (not read): the "Settling" suffix must clear on its own the
  // moment the pending exchange flips to success — with a read, the row
  // only updated on the next unrelated list rebuild.
  final exchanges =
      ref.watch(transactionNotifierProvider).swapOrderTransactions;
  final redeemMs = redeemTx.timestamp.millisecondsSinceEpoch;
  for (final ex in exchanges) {
    final d = ex.details;
    if (!d.isOrchestra) {
      continue;
    }
    // Withdraw side only: USDC leaving Polygon on its way to BTC.
    if (swapActivityFor(d) != SwapActivityKind.predictionsWithdrawal) {
      continue;
    }
    if (!d.isPending) {
      continue;
    }
    if ((redeemMs - ex.timestamp.millisecondsSinceEpoch).abs() >
        30 * 60 * 1000) {
      continue;
    }
    return true;
  }
  return false;
}

/// The results of the spending account's predictions held to a resolved
/// market that its history does not record ([predictionResults]): a lost
/// prediction, never claimed, and a win not claimed yet. Rows of [feed]'s
/// Predictions activity, dated at the resolution. None when [feed] is not
/// the spending account's (the trading state follows that account alone).
List<PolymarketTransaction> predictionResultTransactions(
    WidgetRef ref, Iterable<PolymarketTransaction> feed) {
  final state = ref.watch(polymarketTradingProvider).valueOrNull;
  final account = state?.proxyWalletAddress?.toLowerCase();
  if (state == null || !state.isAuthenticated || account == null) {
    return const [];
  }
  final history = [for (final t in feed) t.activity];
  if (!history.any((a) => a.proxyWallet.toLowerCase() == account)) {
    return const [];
  }
  return [
    for (final r in predictionResults(
      open: state.openPositions,
      closed: state.closedPositions,
      history: history,
      clearing: state.clearingConditionIds,
    ))
      PolymarketTransaction.result(r),
  ];
}

/// [resultUsd] is the whole position's result, on a receipt opened from
/// the Portfolio's closed positions: the figure under the amount is that
/// row's, not this one record's.
Widget _buildPolymarketItem(
    PolymarketTransaction tx, BuildContext context, WidgetRef ref,
    {double? resultUsd}) {
  final activity = tx.activity;
  final type = tx.activityType;
  final result = tx.result;

  // Polymarket rows are dollars, never converted and never through the BTC
  // formatter, and no "USDC" word appears (the crest or the venue mark
  // says where it happened).
  String fmtFiat(double usd) => formatDollars(usd);
  final copy = predictionRowCopy(context.l10n, activity,
      time: DateFormat('HH:mm').format(tx.timestamp));

  // One secondary figure at most: the realised profit or loss of a sale
  // or a payout, coloured. A loss is the amount itself. Share counts and
  // the full market title are on the detail sheet.
  // A result carries its own stake and payout: the history is not read.
  final figures = predictionRowFigures(
      activity, result != null ? const <Activity>[] : _polymarketHistory(ref),
      flow: copy.flow, result: result);
  final pnl = resultUsd == null ? figures.pnl : _resultUnder(figures, resultUsd);
  final secondary = pnl == null
      ? ''
      : pnl >= 0
          ? context.l10n.activityAmountProfit(fmtFiat(pnl.abs()))
          : context.l10n.activityAmountLoss(fmtFiat(pnl.abs()));
  final secondaryColor = pnl == null
      ? null
      : pnl >= 0
          ? AppColors.marketUp
          : AppColors.marketDown;
  // The Orchestra USDC→BTC cash-out leg is collapsed out of the feed
  // (`_collapsePolymarketFlows`), which would silently drop its pending
  // state: keep the in-flight signal on the row the user actually sees
  // until the BTC lands. A win not claimed yet reads like any settled
  // result: it is claimed automatically (claim_auto_fire.dart).
  final status = result == null &&
          type == ActivityType.redeem &&
          tx.usdcAmount > 0.001 &&
          _hasInFlightWithdrawLeg(tx, ref)
      ? _RowStatus(
          text: context.l10n.activitySettling, color: context.colors.warning)
      : null;

  return _TransactionRow(
    // A result read from the market has no venue record: it opens its own
    // sheet (the figures and the market).
    onTap: result == null
        ? () => _showPolymarketTxDetails(context, ref, tx)
        : () => showPredictionResultDetails(context, result),
    leading: _PolymarketTxIcon(
      isSend: copy.flow == ActivityFlow.moneyOut,
      type: type,
      // Crest-first: sports activities carry the generic league ball as
      // `icon` (Gamma ships it for every sub-market) — resolve the real
      // team crest from the event's teams by outcome/question text.
      iconUrl: activityCrestIcon(ref, activity),
    ),
    title: _RowTitle(copy.title),
    subtitle: copy.subtitle,
    status: status,
    amount: fmtFiat(figures.amount),
    flow: figures.flow,
    amountColor: predictionResultColor(figures),
    amountIsBtc: false,
    fiatAmount: secondary,
    secondaryColor: secondaryColor,
  );
}

/// The figure under a closed position's receipt amount: its result, unless
/// that is under a cent, or a loss whose amount already says it.
double? _resultUnder(
    ({double amount, ActivityFlow flow, double? pnl, bool settled}) figures,
    double resultUsd) {
  if (resultUsd.abs() < 0.005) return null;
  final saysIt = figures.settled &&
      figures.flow == ActivityFlow.moneyOut &&
      (figures.amount * 100).round() == (-resultUsd * 100).round();
  return saysIt ? null : resultUsd;
}

/// The amount colour of a Predictions row: a settled result is coloured
/// (won green, lost red); everything else is the primary text colour
/// (null).
Color? predictionResultColor(
        ({double amount, ActivityFlow flow, double? pnl, bool settled})
            figures) =>
    !figures.settled
        ? null
        : switch (figures.flow) {
            ActivityFlow.moneyIn => AppColors.marketUp,
            ActivityFlow.moneyOut => AppColors.marketDown,
            ActivityFlow.neutral => null,
          };

/// The market or venue mark of a Predictions row, the same tile every
/// Predictions surface uses (the Ledger account's activity too).
Widget predictionActivityIcon(String? iconUrl) => _PolymarketTxIcon(
    isSend: false, type: ActivityType.trade, iconUrl: iconUrl);

/// The receipt of a venue record for a position on the Portfolio's closed
/// list (portfolio_closed_receipt.dart): the same sheet, its result the
/// row's [resultUsd] (the venue's figure for the whole position).
void showClosedPredictionReceipt(
        BuildContext context, WidgetRef ref, PolymarketTransaction tx,
        {required double resultUsd}) =>
    _showPolymarketTxDetails(context, ref, tx, resultUsd: resultUsd);

void _showPolymarketTxDetails(
    BuildContext context, WidgetRef ref, PolymarketTransaction tx,
    {double? resultUsd}) {
  TrackingService.transactionDetailViewed('polymarket');
  final activity = tx.activity;
  final type = tx.activityType;
  // Dollars money, in dollars: USDC is USD-pegged and no rate applies.
  String fmtFiat(double usd, {String prefix = ''}) =>
      '$prefix${formatDollars(usd)}';
  final usdcStr = fmtFiat(tx.usdcAmount);
  final dateStr = activitySheetDate(context, tx.timestamp);
  final isSell =
      type == ActivityType.trade && activity.side?.toUpperCase() == 'SELL';
  final isRedeem = type == ActivityType.redeem;

  // Best-effort cost basis for sells: first try the trading
  // provider's *closed* positions (SDK-computed cashPnl, most
  // accurate), then fall back to walking the user's own trade
  // history for an avg-cost basis. The fallback is what makes the
  // PnL card show even when closedPositions hasn't been hydrated
  // by the SDK yet, or when the position is still partly open.
  double? realizedPnl;
  if (isSell) {
    try {
      final closed =
          ref.read(polymarketTradingProvider).valueOrNull?.closedPositions ??
              const [];
      final match = closed
          .where((p) => p.conditionId == activity.conditionId)
          .firstOrNull;
      if (match != null) {
        realizedPnl = match.cashPnl;
      }
    } catch (_) {/* fall through — provider not ready */}
    realizedPnl ??= _realizedPnlForPolymarketSell(tx, ref);
  }
  // The Result tile: a sale's realised profit or loss (the venue's figure
  // first), a payout's against what the market cost.
  final double? resultPnl = resultUsd ??
      (isSell
          ? realizedPnl
          : isRedeem
              ? predictionRowFigures(activity, _polymarketHistory(ref),
                      flow: predictionRowCopy(context.l10n, activity, time: '')
                          .flow)
                  .pnl
              : null);



  showAppBottomSheet(
    context: context,
    // `ctx` (the live modal-route context), not the captured outer
    // `context`: the tx row is often scrolled out and deactivated by
    // the time the sheet builds, so MediaQuery.of(context) walked a
    // dead element → "Null check operator used on a null value".
    builder: (ctx) {
      return AppBottomSheetContainer(
      maxHeight: 0.9,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: SheetScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Consumer(
                builder: (context, ref, _) => TransactionDetailHeader(
                  row: _buildPolymarketItem(tx, context, ref,
                      resultUsd: resultUsd),
                  date: dateStr,
                ),
              ),
              // The facts as tiles. A trade: its shares and price, a sale's
              // result, and how it did against holding Bitcoin (once that
              // has an answer). A payout: the shares, what it paid and the
              // result. Money in or out of the balance: status and date.
              // No fee tile: the activity feed does not report the trading
              // fee, and a permanent placeholder read as a missing number.
              Consumer(builder: (context, ref, _) {
                final comparison = type == ActivityType.trade || isRedeem
                    ? ref
                        .watch(polymarketBitcoinComparisonProvider(tx))
                        .valueOrNull
                    : null;
                final open = type == ActivityType.trade && !isSell;
                return ReceiptFactTiles(facts: [
                  if (type == ActivityType.trade) ...[
                    if (activity.size > 0)
                      ReceiptFact(
                          label: context.l10n.betShares,
                          value: activity.size.toStringAsFixed(2)),
                    if (activity.price != null)
                      ReceiptFact(
                          label: context.l10n.price2,
                          value:
                              '${(activity.price! * 100).toStringAsFixed(1)}¢'),
                  ] else if (isRedeem) ...[
                    if (activity.size > 0)
                      ReceiptFact(
                          label: context.l10n.betShares,
                          value: activity.size.toStringAsFixed(2)),
                    if (tx.usdcAmount > 0)
                      ReceiptFact(
                          label: context.l10n.payout,
                          value: fmtFiat(tx.usdcAmount, prefix: '+'),
                          valueColor: AppColors.marketUp),
                  ] else if (type == ActivityType.deposit ||
                      type == ActivityType.withdraw) ...[
                    _statusFact(
                        context, context.l10n.completed, AppColors.success),
                  ] else
                    ReceiptFact(label: context.l10n.amount, value: usdcStr),
                  if (resultPnl != null)
                    ReceiptFact(
                      label: context.l10n.receiptResult,
                      value: fmtFiat(resultPnl.abs(),
                          prefix: resultPnl >= 0 ? '+' : '−'),
                      valueColor: resultPnl >= 0
                          ? AppColors.marketUp
                          : AppColors.marketDown,
                      sub: resultPnl >= 0
                          ? context.l10n.activityProfit
                          : context.l10n.activityLoss,
                    ),
                  if (comparison != null && comparison.isFinite)
                    _vsBitcoinFact(context, comparison, open: open),
                ]);
              }),
              // The market question on its own row, wrapping.
              if (activity.title != null && activity.title!.isNotEmpty)
                ReceiptLongRow(
                    label: context.l10n.betMarketCategory,
                    value: activity.title!),
              // Network-free flow graph for deposits / withdrawals (money in or
              // out of the Predictions balance). Trades/redeems already say
              // what changed hands in their tiles, so the braid is skipped.
              if (type == ActivityType.deposit ||
                  type == ActivityType.withdraw) ...[
                // Amount lives ON the graph (no duplicate text row).
                SizedBox(height: 6.h),
                // Both sides are the person's own money.
                SimpleFlowGraph(
                  mark: SimpleFlowMark.predictions,
                  source: SimpleFlowNode(
                    label: type == ActivityType.deposit
                        ? context.l10n.activityYourWallet
                        : context.l10n.predictions,
                    amount: usdcStr,
                    highlight: true,
                  ),
                  destinations: [
                    SimpleFlowNode(
                      label: type == ActivityType.deposit
                          ? context.l10n.predictions
                          : context.l10n.activityYourWallet,
                      amount: usdcStr,
                      highlight: true,
                    ),
                  ],
                ),
                SizedBox(height: 6.h),
              ],
              // The transaction hash is deliberately not shown on a trade
              // (owner decision); the explorer, the bar's primary button,
              // still opens it. A just-placed row keyed by its CLOB trade
              // id has no chain hash yet: Done is its primary. The round
              // Sal button beside either shares the receipt's card, a won
              // payout's being its brag card.
              SizedBox(height: 8.h),
              Consumer(builder: (context, ref, _) {
                final share =
                    _polymarketShare(context, ref, tx, salePnl: resultPnl);
                return PolymarketOptimisticActivityService.isChainTxHash(
                        activity.transactionHash)
                    ? ReceiptBarAction(
                        label: context.l10n.activityViewOnBlockchain,
                        onPrimary: () => _openExplorer(Uri.parse(
                            'https://polygonscan.com/tx/${activity.transactionHash}')),
                        share: share,
                      )
                    : ReceiptBarAction.none(share: share);
              }),
            ],
          ),
        ),
      ),
    );
    },
  );
}

/// What a Predictions receipt's round Sal button shares
/// (receipt_share.dart): a prediction placed ("I'M ON YES" at the price
/// paid), sold (its result, [salePnl], as the Result tile reads it), a
/// payout (the won card when its cost is known, else "PAID OUT"), a lost
/// prediction's redeem, money moved in or out of Predictions. A merge or
/// a split shares nothing. A record with no market name shares only a won
/// card: the other cards are titled by the market.
ReceiptShare? _polymarketShare(BuildContext context, WidgetRef ref,
    PolymarketTransaction tx, {double? salePnl}) {
  final l10n = context.l10n;
  final activity = tx.activity;
  final title = (activity.title ?? '').trim();
  final side = activity.outcome;
  final slug = activity.eventSlug;
  switch (tx.activityType) {
    case ActivityType.trade:
      if (title.isEmpty) return null;
      final sell = activity.side?.toUpperCase() == 'SELL';
      return predictionReceiptShare(
        type: sell ? ReceiptCardKind.cashedOut : ReceiptCardKind.predicted,
        title: title,
        side: side,
        imageUrl: activityCrestIcon(ref, activity),
        eventSlug: slug,
        chance: sell ? null : activity.price,
        usd: tx.usdcAmount,
        pnlUsd: sell ? salePnl : null,
      );
    case ActivityType.redeem:
      final image = activityCrestIcon(ref, activity);
      final stake = predictionStakeOnMarket(_polymarketHistory(ref), activity);
      if (tx.usdcAmount > 0.001) {
        final payout = tx.usdcAmount;
        BragWin? wonCard(BragWatch watch) => bragWonPrediction(
              watch,
              title: title,
              side: side ?? '',
              resolved: true,
              won: true,
              costUsd: stake,
              payoutUsd: payout,
              shares: activity.size,
              eventSlug: slug,
              imageUrl: image,
              resolvedAt: tx.timestamp,
            );
        if (title.isEmpty && wonCard(ref.read) == null) return null;
        return predictionReceiptShare(
          type: ReceiptCardKind.paidOut,
          title: title,
          side: side,
          imageUrl: image,
          eventSlug: slug,
          usd: payout,
          won: wonCard,
        );
      }
      // A losing side redeemed for nothing: the stake it cost, when known.
      if (title.isEmpty || stake <= 0) return null;
      return predictionReceiptShare(
        type: ReceiptCardKind.lost,
        title: title,
        side: side,
        imageUrl: image,
        eventSlug: slug,
        usd: stake,
      );
    case ActivityType.deposit:
      return moneyReceiptShare(
          type: ReceiptCardKind.moved,
          asset: ReceiptCardAsset.predictions,
          usd: tx.usdcAmount,
          from: l10n.activityYourWallet,
          to: l10n.predictions);
    case ActivityType.withdraw:
      return moneyReceiptShare(
          type: ReceiptCardKind.moved,
          asset: ReceiptCardAsset.dollars,
          usd: tx.usdcAmount,
          from: l10n.predictions,
          to: l10n.activityYourWallet);
    default:
      return null;
  }
}

/// The receipt tile of how a prediction or a trade did against holding
/// Bitcoin over the same time ([polymarketBitcoinComparisonProvider]):
/// the percentage in its colour, and ahead or behind under it. [open]: a
/// position still held, measured at today's prices.
ReceiptFact _vsBitcoinFact(BuildContext context, double percent,
    {bool open = false}) {
  final up = percent >= 0;
  return ReceiptFact(
    label: feeCopy(
        context, open ? 'Position vs holding Bitcoin' : 'vs holding Bitcoin'),
    value: '${up ? '+' : '−'}${percent.abs().toStringAsFixed(1)}%',
    valueColor: up ? AppColors.marketUp : AppColors.marketDown,
    sub: feeCopy(
        context, up ? 'Ahead of holding Bitcoin.' : 'Behind holding Bitcoin.'),
  );
}

/// The detail sheet of a Predictions result row ([PredictionResult]): a
/// prediction held to its resolved market, lost or won (claimed or not
/// yet). The venue records' sheet, with what the result is made of: the
/// shares held at the resolution, what they cost, what the market pays
/// for them and the realised profit or loss. No explorer link and no
/// hash: nothing happened on chain, so there is no transaction to open.
/// A win not claimed yet reads like any settled result (the spending
/// wallet claims it automatically); the market opens once its event is
/// known. [ledgerWalletId] is set on a Ledger account's row: its market
/// opens for that wallet, and its claim stays on the position.
///
/// [resultUsd] is the whole position's result, on a sheet opened from the
/// Portfolio's closed positions (portfolio_closed_receipt.dart): shares sold
/// before the resolution are in it and not in this result, and then the
/// tile of what the shares held cost, which no longer adds up to it, goes.
void showPredictionResultDetails(BuildContext context, PredictionResult result,
    {String? ledgerWalletId, double? resultUsd}) {
  TrackingService.transactionDetailViewed('polymarket_result');
  final tx = PolymarketTransaction.result(result);
  final activity = result.activity;
  final slug = (activity.eventSlug ?? '').trim();
  final title = (activity.title ?? '').trim();
  showAppBottomSheet(
    context: context,
    builder: (ctx) => AppBottomSheetContainer(
      maxHeight: 0.9,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: SheetScrollView(
          child: Consumer(builder: (context, ref, _) {
            final l = context.l10n;
            String money(double usd, {String prefix = ''}) =>
                '$prefix${formatDollars(usd)}';
            final pnl = resultUsd ?? result.pnlUsd;
            final addsUp =
                (pnl * 100).round() == (result.pnlUsd * 100).round();
            final event =
                slug.isEmpty ? null : ref.watch(polyPositionEventProvider(slug));
            final image = activityCrestIcon(ref, activity);
            BragWin? wonCard(BragWatch watch) => bragWonPrediction(
                  watch,
                  title: title,
                  side: activity.outcome ?? '',
                  resolved: true,
                  won: result.won,
                  costUsd: result.stakeUsd,
                  payoutUsd: result.payoutUsd,
                  shares: activity.size,
                  eventSlug: slug,
                  imageUrl: image,
                  resolvedAt: tx.timestamp,
                );
            // A record with no market name shares only a won card: the
            // other cards are titled by the market.
            final share = title.isEmpty
                ? (wonCard(ref.read) == null
                    ? null
                    : predictionReceiptShare(
                        type: ReceiptCardKind.paidOut,
                        title: title,
                        won: wonCard,
                      ))
                : result.won
                    ? predictionReceiptShare(
                        type: ReceiptCardKind.paidOut,
                        title: title,
                        side: activity.outcome,
                        imageUrl: image,
                        eventSlug: slug,
                        usd: result.payoutUsd,
                        won: wonCard,
                      )
                    : result.stakeUsd <= 0
                        ? null
                        : predictionReceiptShare(
                            type: ReceiptCardKind.lost,
                            title: title,
                            side: activity.outcome,
                            imageUrl: image,
                            eventSlug: slug,
                            usd: result.stakeUsd,
                          );
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // The title names what was predicted ("Lost · Up"); the
                // quiet line under the amount says when the market
                // resolved.
                TransactionDetailHeader(
                  row: _buildPolymarketItem(tx, context, ref,
                      resultUsd: resultUsd),
                  date:
                      '${l.resolved} · ${activitySheetDate(context, tx.timestamp)}',
                ),
                ReceiptFactTiles(facts: [
                  ReceiptFact(
                      label: l.betShares,
                      value: activity.size.toStringAsFixed(2)),
                  if (addsUp)
                    ReceiptFact(
                        label: l.betReceiptCost, value: money(result.stakeUsd)),
                  ReceiptFact(label: l.payout, value: money(result.payoutUsd)),
                  ReceiptFact(
                    label: l.portfolioStatRealized,
                    value: money(pnl.abs(), prefix: pnl >= 0 ? '+' : '−'),
                    valueColor:
                        pnl >= 0 ? AppColors.marketUp : AppColors.marketDown,
                  ),
                ]),
                if (title.isNotEmpty)
                  ReceiptLongRow(label: l.betMarketCategory, value: title),
                SizedBox(height: 8.h),
                // The market is the bar's primary button once its event is
                // known (Done until then); the round Sal button beside it
                // shares the result: the won card, or a loss's dry card.
                if (event != null)
                  ReceiptBarAction(
                    label: l.salViewMarket,
                    onPrimary: () => MarketDetailSheet.show(context,
                        event: event,
                        ledgerWalletId: ledgerWalletId,
                        source: 'activity'),
                    share: share,
                  )
                else
                  ReceiptBarAction.none(share: share),
              ],
            );
          }),
        ),
      ),
    ),
  );
}

/// Collapsible disclosure for technical-only refs on tx detail
/// sheets — tx hash, block height, conditionId, addresses,
/// "view on Polygonscan" buttons, etc. Hidden by default; user
/// expands to "Nerd data" when they want the receipt.
///
/// Lives at the bottom of each detail sheet, below the
/// user-readable rows (Date, Type, Amount, Market, Outcome).
class _NerdDataSection extends StatefulWidget {
  final List<Widget> children;

  /// Disclosure title; defaults to "Nerd data". An "Advanced" block uses
  /// the same collapsed grammar for controls a person rarely needs.
  final String? title;
  const _NerdDataSection({required this.children, this.title});

  @override
  State<_NerdDataSection> createState() => _NerdDataSectionState();
}

class _NerdDataSectionState extends State<_NerdDataSection> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(height: 8.h),
        InkWell(
          onTap: () {
            HapticFeedback.selectionClick();
            setState(() => _expanded = !_expanded);
          },
          borderRadius: BorderRadius.circular(10.r),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 6.w),
            child: Row(
              children: [
                Icon(
                  _expanded
                      ? Icons.keyboard_arrow_down_rounded
                      : Icons.keyboard_arrow_right_rounded,
                  size: 18.sp,
                  color: c.textTertiary,
                ),
                SizedBox(width: 4.w),
                Text(
                  widget.title ?? context.l10n.activityNerdData,
                  style: TextStyle(
                    color: c.textTertiary,
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.1,
                  ),
                ),
              ],
            ),
          ),
        ),
        // The rows grow into place instead of snapping open; the hosting
        // sheet's SheetScrollView follows this one frame by frame.
        SheetAnimatedSize(
          child: _expanded
              ? Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(height: 4.h),
                    ...widget.children,
                  ],
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }
}

Widget _sheetDetailRow(AppColorsExtension c, String label, String value,
    {Color? valueColor,
    bool copiable = false,
    bool isAddress = false,
    BuildContext? ctx}) {
  final display = isAddress && value.length > 16
      ? '${value.substring(0, 8)}...${value.substring(value.length - 8)}'
      : value;
  return Padding(
    padding: EdgeInsets.symmetric(vertical: 9.h),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: TextStyle(
              color: c.textSecondary,
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              letterSpacing: -0.1,
            )),
        SizedBox(width: 12.w),
        Expanded(
          child: GestureDetector(
            onTap: copiable && ctx != null
                ? () {
                    TrackingService.transactionIdCopied();
                    Clipboard.setData(ClipboardData(text: value));
                    showMessageSnackBarInfo(
                        context: ctx, message: ctx.l10n.copiedToClipboard);
                  }
                : null,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Flexible(
                  child: Text(display,
                      textAlign: TextAlign.right,
                      style: TextStyle(
                          color: valueColor ?? c.textPrimary,
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.2,
                          fontFeatures: const [FontFeature.tabularFigures()])),
                ),
                if (copiable) ...[
                  SizedBox(width: 6.w),
                  Icon(Icons.copy_rounded, color: c.accent, size: 12.sp)
                ],
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

/// The receipt tiles of what a tx was worth in USD when it first appeared
/// and how much that value is up/down vs now (from `TxFiatSnapshotService`).
/// Empty if no snapshot exists (e.g. pre-feature txs we chose not to backfill).
List<ReceiptFact> _fiatSnapshotFacts(
    BuildContext context, WidgetRef ref, String txid) {
  final snap = TxFiatSnapshotService.snapshot(txid);
  if (snap == null || snap.usd <= 0) {
    return const [];
  }
  final valueThen = '\$${snap.usd.toStringAsFixed(2)}';
  final btcUsd = ref.read(currentBtcUsdProvider);
  if (btcUsd <= 0 || snap.sats <= 0) {
    return [ReceiptFact(label: context.l10n.activityValueThen, value: valueThen)];
  }
  final pct = snap.changePct(btcUsd);
  final up = pct >= 0;
  return [
    ReceiptFact(label: context.l10n.activityValueThen, value: valueThen),
    ReceiptFact(
      label: context.l10n.activityChangeSince,
      value: '${up ? '▲' : '▼'} ${pct.abs().toStringAsFixed(1)}%',
      valueColor: up ? AppColors.success : AppColors.error,
    ),
  ];
}

void _showBitcoinTxDetails(
    BuildContext context, WidgetRef ref, BitcoinTransaction tx) {
  TrackingService.transactionDetailViewed('bitcoin');
  _warmTxDetails(tx);
  // Cached BitcoinTransactions hydrated from the per-wallet Hive
  // snapshot have no live `btcDetails` — chain position, fee, raw
  // tx bytes are all unavailable until the next sync replaces the
  // shell. We still open the sheet for them (txid + amount + date
  // are all in the cache) so the user can hop to mempool.space;
  // the fee / fee-rate rows just hide. Live entries take the
  // detail-rich path below.
  final details = tx.btcDetails;
  final labelWalletId = ref.read(bitcoinLabelsWalletIdProvider);

  final isReceive = details != null
      ? transactionIsReceived(details, ref)
      : tx.receivedSats > tx.sentSats;
  final isPending = details != null
      ? details.chainPosition is! ConfirmedChainPosition
      : !tx.isConfirmed;


  // Date
  String dateStr;
  if (details != null && details.chainPosition is ConfirmedChainPosition) {
    final ts = (details.chainPosition as ConfirmedChainPosition)
        .confirmationBlockTime
        .confirmationTime;
    dateStr = ts > 0
        ? activitySheetDate(
            context, DateTime.fromMillisecondsSinceEpoch(ts * 1000))
        : context.l10n.pending;
  } else if (details == null && tx.isConfirmed) {
    dateStr = activitySheetDate(context, tx.timestamp);
  } else {
    dateStr = context.l10n.pending;
  }

  final statusText = details != null
      ? confirmationStatus(context, details, ref)
      : (tx.isConfirmed ? context.l10n.confirmed : context.l10n.pending);
  // Null: the pending amber, resolved in the sheet so it follows the theme.
  final Color? statusColor = isPending ? null : AppColors.success;

  // Fee — only available with live details. Shown ON the flow graph (Fee
  // node) when > 0; cached entries have no fee and just skip the node.
  final feeSats = details?.fee?.toSat() ?? 0;

  // The amount the hero shows (transactionAmount), for the share card.
  final int shareSats;
  if (details != null) {
    final received = details.received.toSat();
    final sent = details.sent.toSat();
    shareSats = received == 0 && sent > 0
        ? sent
        : sent == 0 && received > 0
            ? received
            : (received - sent).abs();
  } else {
    shareSats = (tx.receivedSats - tx.sentSats).abs();
  }

  // Technical
  final txid = details?.txid.toString() ?? tx.id;
  String? feeRate;
  if (details != null) {
    final vSize = details.tx.vsize().toInt();
    final fee = (details.fee?.toSat() ?? 0).toDouble();
    if (vSize > 0 && fee > 0) {
      feeRate = '${(fee / vSize).toStringAsFixed(1)} sat/vB';
    }
  }

  // Tx-flow graph. With live BDK details each output carries its value
  // locally and the fee is known, so the rows render at once; the graph then
  // does ONE mempool.space `GET /tx/{txid}` to fill the input values and to
  // label rows with their counterparty addresses. Cached shells (no
  // `details`) pass no local rows and the graph builds them entirely from
  // that same fetch. The output matching `received` is the user's own and
  // gets highlighted.
  List<TxFlowInput> flowInputs = const [];
  List<TxFlowNode> flowOutputs = const [];
  if (details != null && details.tx.hasInputOutputDetails) {
    final ins = details.tx.input();
    final outs = details.tx.output();
    final receivedSats = details.received.toSat();

    flowInputs = [
      for (var i = 0; i < ins.length; i++)
        TxFlowInput(
          label: context.l10n.activityInputIndex('$i'),
          prevTxid: ins[i].previousOutput.txid.toString(),
          prevVout: ins[i].previousOutput.vout,
        ),
    ];

    final nodes = <TxFlowNode>[];
    // Fee sits at the top of the right column.
    if (feeSats > 0) {
      nodes
          .add(TxFlowNode(label: context.l10n.fee, sats: feeSats, isFee: true));
    }
    var highlighted = false;
    for (var i = 0; i < outs.length; i++) {
      final v = outs[i].value.toSat();
      // Highlight only the first output matching the received amount.
      final isReceived = !highlighted && receivedSats > 0 && v == receivedSats;
      if (isReceived) {
        highlighted = true;
      }
      nodes.add(TxFlowNode(
        label: context.l10n.activityOutputIndex('$i'),
        sats: v,
        highlight: isReceived,
      ));
    }
    flowOutputs = nodes;
  }

  showAppBottomSheet(
    context: context,
    // The sheet keeps its own context and ref if its source row disappears.
    builder: (ctx) {
      // The sheet's own palette, per build: a live theme switch recolours it.
      final c = ctx.colors;
      return Consumer(
        builder: (context, ref, _) => AppBottomSheetContainer(
      maxHeight: 0.9,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: SheetScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Consumer(
                        builder: (context, ref, _) => TransactionDetailHeader(
                          row: _buildBitcoinItem(tx, context, ref),
                          date: dateStr,
                        ),
                      ),
                      // Status, what it was worth then and since, and on a
                      // send the network fee it paid (also on the graph's
                      // Fee node below).
                      ReceiptFactTiles(facts: [
                        _statusFact(context, statusText, statusColor),
                        ..._fiatSnapshotFacts(context, ref, txid),
                        if (!isReceive && feeSats > 0)
                          ReceiptFact(
                              label: context.l10n.fee,
                              value: ref.watch(conversionProvider(feeSats)),
                              sub: feeRate),
                      ]),
                      if (labelWalletId != null)
                        BitcoinTransactionLabel(
                            txid: tx.id, walletId: labelWalletId),
                      // Tx-flow graph (UTXO braid) renders ALWAYS in the main body —
                      // not behind Nerd Data, live details or not. Input values and
                      // addresses resolve from mempool.space; if offline / the fetch
                      // fails the local rows still draw label-only (a cached shell
                      // draws nothing). It never blocks or errors.
                      SizedBox(height: 6.h),
                      TxFlowGraph(
                        txid: txid,
                        isSend: !isReceive,
                        inputs: flowInputs,
                        outputs: flowOutputs,
                        // A cached shell has no local outputs to flag, so the graph
                        // applies the received-amount heuristic to the mempool rows.
                        receivedSats: tx.receivedSats,
                      ),
                      SizedBox(height: 6.h),
                      // Rail, tx ID and fee rate are nerd data — collapsed.
                      _NerdDataSection(children: [
                        _sheetDetailRow(c, context.l10n.network,
                            context.l10n.activityOnChain),
                        if (feeRate != null)
                          _sheetDetailRow(c, context.l10n.feeRate2, feeRate),
                        _sheetDetailRow(c, context.l10n.txId, txid,
                            copiable: true, isAddress: true, ctx: ctx),
                      ]),
                      SizedBox(height: 8.h),
                      // A Ledger funding transaction whose settlement is pending keeps
                      // its Ledger account one tap away (Phase 5 plan B13).
                      _LedgerSettlementLink(txid: txid),
                      // The mempool explorer is the bar's primary button; the
                      // round Sal button beside it shares the card.
                      ReceiptBarAction(
                        label: context.l10n.activityViewOnBlockchain,
                        onPrimary: () {
                          ctx.pop();
                          _openExplorer(
                              Uri.parse('https://mempool.space/tx/$txid'));
                        },
                        share: moneyReceiptShare(
                            type: !isReceive
                                ? ReceiptCardKind.sent
                                : isPending
                                    ? ReceiptCardKind.incoming
                                    : ReceiptCardKind.received,
                            asset: ReceiptCardAsset.bitcoin,
                            sats: shareSats),
                      ),
                    ],
                  ),
                ),
              ),
            ));
    },
  );
}

void _showSparkTxDetails(
    BuildContext context, WidgetRef ref, SparkTransaction tx) {
  TrackingService.transactionDetailViewed('spark');
  // Spark txs come in two flavours:
  //   - Live: `tx.details` is the breez.Payment with full SDK
  //     metadata (fees, preimage, payment hash, raw tx id...).
  //   - Cached: hydrated from Hive shells (no SDK payload, just
  //     id + timestamp + amount + direction + sparkType +
  //     pending). We open the sheet either way; SDK-only rows
  //     (fee, technical IDs) just hide when missing.
  final payment = tx.details;
  final isSend = tx.type == TransactionType.sent;
  final settings = ref.read(settingsProvider);
  final denomination = settings.btcFormat;

  final amountSat = tx.amountSats;
  final amountStr = amountSat.toFormattedString(denomination);
  final channel = tx.sparkType == SparkTransactionType.bitcoin
      ? 'Bitcoin'
      : tx.sparkType == SparkTransactionType.lightning
          ? 'Lightning'
          : 'Spark';
  final dateStr = activitySheetDate(context, tx.timestamp);

  String statusText;
  // Null: the pending amber, resolved in the sheet so it follows the theme.
  Color? statusColor;
  if (payment != null) {
    switch (payment.status) {
      case breez.PaymentStatus.completed:
        statusText = context.l10n.completed;
        statusColor = AppColors.success;
        break;
      case breez.PaymentStatus.failed:
        statusText = context.l10n.failed;
        statusColor = AppColors.error;
        break;
      case breez.PaymentStatus.pending:
        statusText = context.l10n.pending;
        statusColor = null;
        break;
    }
  } else {
    statusText = tx.isPending
        ? context.l10n.pending
        : (tx.isConfirmed ? context.l10n.completed : context.l10n.pending);
    statusColor = tx.isPending ? null : AppColors.success;
  }

  // Fee — live only; cached entries don't carry it.
  final feeSat = payment?.fees.toInt() ?? 0;
  final showFee = payment != null && isSend && feeSat > 0;
  final feeStr = feeSat.toFormattedString(denomination);

  // Technical details — only available with the live SDK payload.
  // Cached entries (hydrated from Hive at cold start) fall back to
  // the wallet-internal `tx.id` for the payment id and skip the
  // method-specific rows. Live rebuild on next sync fills these in.
  final sparkPaymentId = payment?.id ?? tx.id;
  // The chain txid survives the cache (see SparkTransaction.onChainTxId), so
  // a Hive-hydrated deposit or withdrawal still shows its id and graph.
  String? txId = tx.onChainTxId;
  String? invoice;
  String? preimage;
  String? description;
  String? paymentHash;
  String? comment;
  if (payment != null) {
    final details = payment.details;
    if (details is breez.PaymentDetails_Deposit) {
      txId = details.txId;
    } else if (details is breez.PaymentDetails_Withdraw) {
      txId = details.txId;
    } else if (details is breez.PaymentDetails_Lightning) {
      invoice = details.invoice;
      preimage = details.htlcDetails.preimage;
      description = details.description;
      paymentHash = details.htlcDetails.paymentHash;
      // LNURL comment: the sender's note on a received LNURL/Lightning-
      // address payment, or our own comment attached to an LNURL-pay
      // send. Human content — shown alongside Description, never nerd data.
      final senderComment = details.lnurlReceiveMetadata?.senderComment;
      comment = (senderComment != null && senderComment.isNotEmpty)
          ? senderComment
          : details.lnurlPayInfo?.comment;
    } else if (details is breez.PaymentDetails_Spark) {
      if (details.invoiceDetails != null) {
        invoice = details.invoiceDetails!.invoice;
        description = details.invoiceDetails!.description;
      }
      if (details.htlcDetails != null) {
        paymentHash = details.htlcDetails!.paymentHash;
        preimage = details.htlcDetails!.preimage;
      }
    }
  }

  // Spark withdrawals may share a provider transaction with unrelated outputs.
  // Only show our SDK payment amount and fee, never that batch's UTXO totals.
  final onChainTxId = !isSend &&
          tx.sparkType == SparkTransactionType.bitcoin &&
          txId != null &&
          txId.isNotEmpty
      ? txId
      : null;

  showAppBottomSheet(
    context: context,
    // The sheet keeps its own context and ref if its source row disappears.
    builder: (ctx) {
      // The sheet's own palette, per build: a live theme switch recolours it.
      final c = ctx.colors;
      return Consumer(
        builder: (context, ref, _) => AppBottomSheetContainer(
      maxHeight: 0.9,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: SheetScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Consumer(
                        builder: (context, ref, _) => TransactionDetailHeader(
                          row: _buildSparkItem(tx, context, ref),
                          date: dateStr,
                        ),
                      ),
                      // Status, what it was worth then and since, and on a
                      // send the fee the wallet paid (also on the graph).
                      ReceiptFactTiles(facts: [
                        _statusFact(context, statusText, statusColor),
                        ..._fiatSnapshotFacts(context, ref, tx.id),
                        if (payment != null && isSend)
                          ReceiptFact(
                              label: context.l10n.fee, value: '₿$feeStr'),
                      ]),
                      // Long human text on its own rows, wrapping.
                      if (description != null && description.isNotEmpty)
                        ReceiptLongRow(
                            label: context.l10n.description,
                            value: description),
                      if (comment != null && comment.isNotEmpty)
                        ReceiptLongRow(
                            label: context.l10n.comment, value: comment),
                      SizedBox(height: 6.h),
                      if (onChainTxId != null)
                        // The real chain transaction from mempool.space: skeleton
                        // while it loads, nothing on failure. The SDK payload carries
                        // no address, so the output worth exactly the amount that
                        // moved is the highlighted one: the wallet's own on a
                        // deposit, the recipient's on a withdrawal.
                        TxFlowGraph(
                            txid: onChainTxId,
                            isSend: isSend,
                            receivedSats: isSend ? 0 : amountSat,
                            sentSats: isSend ? amountSat : 0)
                      else
                        // Simple (network-free) flow graph derived from local fields:
                        // LN/Spark have no UTXOs, so this is a clean source →
                        // destination path. The amount + fee live ON the graph (no
                        // duplicate rows).
                        // The nodes are people, not rails: the rail is Nerd data.
                        SimpleFlowGraph(
                          mark: tx.sparkType == SparkTransactionType.lightning
                              ? SimpleFlowMark.lightning
                              : SimpleFlowMark.bitcoin,
                          // Orange on the wallet's own side.
                          source: SimpleFlowNode(
                            label: isSend
                                ? context.l10n.activityYourWallet
                                : context.l10n.activitySender,
                            amount: '₿$amountStr',
                            highlight: isSend,
                          ),
                          destinations: [
                            if (isSend && showFee)
                              SimpleFlowNode(
                                  label: context.l10n.fee,
                                  amount: '₿$feeStr',
                                  isFee: true),
                            SimpleFlowNode(
                              label: isSend
                                  ? context.l10n.recipient
                                  : context.l10n.activityYourWallet,
                              amount: '₿$amountStr',
                              highlight: !isSend,
                            ),
                          ],
                        ),
                      SizedBox(height: 6.h),
                      // The rail and the technical refs (txid, payment hash, invoice
                      // blob, preimage, payment id) are nerd data. Collapsed by
                      // default so the default sheet stays human-readable.
                      _NerdDataSection(children: [
                        _sheetDetailRow(c, context.l10n.network, channel),
                        if (txId != null)
                          _sheetDetailRow(c, context.l10n.onChainTxid, txId,
                              copiable: true, isAddress: true, ctx: ctx),
                        if (paymentHash != null)
                          _sheetDetailRow(
                              c, context.l10n.paymentHash, paymentHash,
                              copiable: true, isAddress: true, ctx: ctx),
                        if (invoice != null)
                          _sheetDetailRow(c, context.l10n.invoice, invoice,
                              copiable: true, isAddress: true, ctx: ctx),
                        if (preimage != null)
                          _sheetDetailRow(c, context.l10n.preimage, preimage,
                              copiable: true, isAddress: true, ctx: ctx),
                        _sheetDetailRow(
                            c,
                            context.l10n.paymentId,
                            sparkPaymentId.contains(':')
                                ? sparkPaymentId.split(':').first
                                : sparkPaymentId,
                            copiable: true,
                            isAddress: true,
                            ctx: ctx),
                      ]),
                      // The explorer is the bar's primary button; the round
                      // Sal button shares the card, unless it failed.
                      ReceiptBarAction(
                        label: context.l10n.activityViewOnBlockchain,
                        onPrimary: () => _openExplorer(sparkBitcoinExplorerUri(
                            sparkPaymentId: sparkPaymentId,
                            depositTxId: onChainTxId)),
                        share: payment?.status == breez.PaymentStatus.failed
                            ? null
                            : moneyReceiptShare(
                                type: isSend
                                    ? ReceiptCardKind.sent
                                    : tx.isPending
                                        ? ReceiptCardKind.incoming
                                        : ReceiptCardKind.received,
                                asset: ReceiptCardAsset.bitcoin,
                                sats: amountSat),
                      ),
                    ],
                  ),
                ),
              ),
            ));
    },
  );
}

void _showUnclaimedDepositDetails(
    BuildContext context, WidgetRef ref, SparkUnclaimedDeposit tx) {
  TrackingService.transactionDetailViewed('spark_unclaimed_deposit');
  if (tx.needsAction) {
    TrackingService.depositClaimWaitingShown(
      amountSats: tx.amount.toInt(),
      reason: tx.stage == SparkDepositStage.waitingForFee
          ? 'fee_exceeded'
          : 'failed',
      requiredFeeSats: tx.requiredFeeSats,
    );
  }
  showAppBottomSheet(
    context: context,
    builder: (ctx) => _UnclaimedDepositSheet(tx: tx),
  );
}

/// The pending-deposit sheet for a deposit waiting on the person: the
/// automatic claim refused its fee (above the cap) or failed. Says why in
/// plain words, shows what claiming now costs, and offers Claim now (one
/// approval) and Wait for a lower fee. No Send it back (founder,
/// 2026-10-26): the deposit is always added in the end. The automatic claim
/// keeps running underneath: a fee-refused deposit is added on its own once
/// the fee fits the cap.
class _UnclaimedDepositSheet extends ConsumerStatefulWidget {
  final SparkUnclaimedDeposit tx;

  const _UnclaimedDepositSheet({required this.tx});

  @override
  ConsumerState<_UnclaimedDepositSheet> createState() =>
      _UnclaimedDepositSheetState();
}

class _UnclaimedDepositSheetState
    extends ConsumerState<_UnclaimedDepositSheet> {
  /// True while this sheet's own claim runs.
  bool _claiming = false;
  late final String? _depositWalletId;

  /// A ceiling the person set under Advanced; null means the recommended
  /// one (the last network quote plus headroom) is used.
  int? _customMaxFeeSats;

  /// The last fee the SDK quoted for this claim: a fresh quote, the stored
  /// claim error, or a rejected attempt. Shown as the fee to claim now.
  int? _quoteSats;

  bool get _isRefunding => widget.tx.stage == SparkDepositStage.refunding;

  @override
  void initState() {
    super.initState();
    _depositWalletId = pickSpendingWallet(ref.read(settingsProvider))?.id;
    _quoteSats = widget.tx.requiredFeeSats;
    if (!_isRefunding) _refreshQuote();
  }

  /// Asks the provider what claiming at maturity costs now, so the fee on
  /// the button is today's, not the one stored when the automatic claim
  /// was refused. A failed quote keeps the stored one.
  Future<void> _refreshQuote() async {
    final walletId = _depositWalletId;
    if (walletId == null) return;
    try {
      final quote = await ref.read(sparkDepositActionsProvider).quote(
          walletId: walletId, txid: widget.tx.txid, vout: widget.tx.vout);
      if (!mounted || quote.matureFeeSats <= 0) return;
      setState(() => _quoteSats = quote.matureFeeSats);
    } catch (_) {}
  }

  void _noteQuote(breez.DepositClaimError? error) {
    if (error is breez.DepositClaimError_MaxDepositClaimFeeExceeded) {
      _quoteSats = error.requiredFeeSats.toInt();
    }
  }

  /// The recommended ceiling: the last quote plus headroom, kept below the
  /// deposit. Null until the network has quoted this claim once.
  int? _recommendedFeeSats(int depositSats) {
    final quote = _quoteSats;
    return quote == null
        ? null
        : suggestedClaimFeeSats(
            lastQuoteSats: quote, depositAmountSats: depositSats);
  }

  int? _feeLimitSats(int depositSats) =>
      _customMaxFeeSats ?? _recommendedFeeSats(depositSats);

  int get _depositSats =>
      widget.tx.depositInfo?.amountSats.toInt() ?? widget.tx.amount.toInt();

  String get _stageName => switch (widget.tx.stage) {
        SparkDepositStage.waitingForFee => 'waiting_for_fee',
        SparkDepositStage.failed => 'failed',
        SparkDepositStage.confirming => 'confirming',
        SparkDepositStage.adding => 'adding',
        SparkDepositStage.refunding => 'refunding',
      };

  /// Advanced: a ceiling of the person's own, through the same picker the
  /// claim used to demand up front.
  Future<void> _pickFeeLimit() async {
    TrackingService.track('spark_deposit_fee_limit_opened');
    final picked = await showAppBottomSheet<int>(
      context: context,
      builder: (_) => ClaimFeePickerSheet(
        depositAmountSats: _depositSats,
        claimError: widget.tx.depositInfo?.claimError,
      ),
    );
    if (!mounted || picked == null) {
      return;
    }
    setState(() => _customMaxFeeSats = picked);
  }

  /// Claims with [maxFeeSats]. When the quote has moved above the
  /// recommended ceiling (nothing set under Advanced), retries once with
  /// the new recommendation instead of asking the person for a number.
  Future<SparkDepositClaimResult> _claimWithRetry(
    SparkDepositActions actions, {
    required String walletId,
    required int maxFeeSats,
    required int depositSats,
    required breez.DepositInfo? deposit,
  }) async {
    Future<SparkDepositClaimResult> attempt(int ceiling) => actions.claim(
          walletId: walletId,
          txid: widget.tx.txid,
          vout: widget.tx.vout,
          maxFeeSats: BigInt.from(ceiling),
          depositAmountSats:
              deposit?.amountSats ?? BigInt.from(widget.tx.amount),
        );
    try {
      return await attempt(maxFeeSats);
    } on SparkDepositActionException catch (e) {
      final required = e.requiredFeeSats?.toInt();
      if (e.reason != SparkDepositActionReason.feeExceeded ||
          required == null ||
          _customMaxFeeSats != null) {
        rethrow;
      }
      _quoteSats = required;
      final retry = suggestedClaimFeeSats(
          lastQuoteSats: required, depositAmountSats: depositSats);
      if (retry == null || retry <= maxFeeSats) {
        rethrow;
      }
      return attempt(retry);
    }
  }

  // Captured before any await so an attempted action still refreshes after
  // the sheet closes.
  void _refreshDeposits(ProviderContainer container) {
    container.invalidate(listSparkUnclaimedDepositsProvider);
    container.read(backgroundSyncNotifierProvider.notifier).performFullUpdate();
  }

  Future<void> _handleClaim() async {
    final walletId = _depositWalletId;
    if (_claiming || walletId == null) {
      return;
    }
    final container = ProviderScope.containerOf(context, listen: false);
    final rootNav = Navigator.of(context, rootNavigator: true);
    final actions = ref.read(sparkDepositActionsProvider);
    setState(() => _claiming = true);
    var attempted = false;
    var feeSats = _quoteSats ?? 0;
    try {
      // A wallet that is not ready stops here. A failed list read falls back
      // to the row data; a deposit the SDK no longer lists skips the fee.
      breez.DepositInfo? live;
      var liveRead = false;
      try {
        live = await actions.liveDeposit(
            walletId: walletId, txid: widget.tx.txid, vout: widget.tx.vout);
        liveRead = true;
      } on SparkDepositActionException {
        rethrow;
      } catch (_) {}
      if (!mounted) {
        return;
      }
      final SparkDepositClaimResult result;
      if (liveRead && live == null) {
        attempted = true;
        result = await actions.missingDepositOutcome(
            walletId: walletId, txid: widget.tx.txid, vout: widget.tx.vout);
      } else {
        final deposit = live ?? widget.tx.depositInfo;
        final depositSats =
            deposit?.amountSats.toInt() ?? widget.tx.amount.toInt();
        // A refusal newer than the fresh quote wins.
        if (_quoteSats == null) _noteQuote(deposit?.claimError);
        var maxFeeSats = _feeLimitSats(depositSats);
        if (maxFeeSats == null) {
          // No quote at all and nothing set under Advanced: the picker is
          // the only way to a ceiling, as before.
          maxFeeSats = await showAppBottomSheet<int>(
            context: context,
            builder: (_) => ClaimFeePickerSheet(
              depositAmountSats: depositSats,
              claimError: deposit?.claimError,
            ),
          );
          if (!mounted || maxFeeSats == null) {
            return;
          }
        }
        feeSats = _quoteSats ?? maxFeeSats;
        // One approval, bound to this deposit and the most it may cost.
        final approved = await approveDepositClaim(context, ref,
            walletId: walletId,
            txid: widget.tx.txid,
            vout: widget.tx.vout,
            maxFeeSats: maxFeeSats);
        if (!approved || !mounted) {
          return;
        }
        TrackingService.depositQuickClaimStarted(
            amountSats: depositSats,
            feeSats: feeSats,
            maxFeeSats: maxFeeSats,
            stage: _stageName);
        attempted = true;
        result = await _claimWithRetry(
          actions,
          walletId: walletId,
          maxFeeSats: maxFeeSats,
          depositSats: depositSats,
          deposit: deposit,
        );
        TrackingService.depositQuickClaimSucceeded(
            amountSats: depositSats,
            feeSats: feeSats,
            stage: _stageName,
            outcome: result.outcome.name);
      }
      // An unknown status keeps the row listed in the SDK until its transfer
      // settles, so only the other outcomes drop it locally.
      if (result.outcome != SparkDepositClaimOutcome.statusUnknown) {
        container
            .read(walletTransactionCacheProvider.notifier)
            .removeSparkUnclaimedDeposit(walletId,
                txid: widget.tx.txid, vout: widget.tx.vout);
      }
      final claimedSats = widget.tx.amount.toInt();
      double? claimedUsd;
      try {
        final rate = ref.read(selectedCurrencyProvider('usd')).toDouble();
        if (rate > 0) claimedUsd = claimedSats / 1e8 * rate;
      } catch (_) {}
      TrackingService.sparkDepositClaimed(
        outcome: switch (result.outcome) {
          SparkDepositClaimOutcome.submitted => 'submitted',
          SparkDepositClaimOutcome.alreadyReceived => 'already_received',
          SparkDepositClaimOutcome.noLongerPending => 'no_longer_pending',
          SparkDepositClaimOutcome.statusUnknown => 'status_unknown',
        },
        status: result.paymentStatus?.name,
        amountSats: claimedSats > 0 ? claimedSats : null,
        amountUsd: claimedUsd,
        trigger: 'manual',
      );
      if (!mounted) {
        return;
      }
      switch (result.outcome) {
        case SparkDepositClaimOutcome.submitted:
          // The success moment: the sheet closes and the shared
          // confirmation takes over, honest about a transfer still landing.
          context.pop();
          showDepositClaimSuccess(rootNav, context, ref,
              amountSats: claimedSats,
              settled:
                  result.paymentStatus == breez.PaymentStatus.completed);
          return;
        case SparkDepositClaimOutcome.alreadyReceived:
          showMessageSnackBarInfo(
              context: context, message: context.l10n.depositAlreadyReceived);
        case SparkDepositClaimOutcome.noLongerPending:
          showMessageSnackBarInfo(
              context: context, message: context.l10n.depositNoLongerPending);
        case SparkDepositClaimOutcome.statusUnknown:
          showMessageSnackBarInfo(
              context: context,
              message: context.l10n.depositClaimStatusUnknown);
      }
      context.pop();
    } catch (e) {
      final action = e is SparkDepositActionException ? e : null;
      TrackingService.sparkDepositClaimFailed(
          reason: action?.reason.name ?? 'sdk_error');
      if (attempted) {
        TrackingService.depositQuickClaimFailed(
            amountSats: _depositSats,
            feeSats: feeSats,
            stage: _stageName,
            errorCategory: action?.reason.name ?? 'sdk_error');
      }
      final required = action?.requiredFeeSats;
      if (action?.reason == SparkDepositActionReason.feeExceeded &&
          required != null &&
          mounted) {
        // The quote moved past the one retry: the button shows the new fee.
        setState(() => _quoteSats = required.toInt());
      }
      if (action?.reason == SparkDepositActionReason.busy) {
        // Another claim (the automatic one) holds this deposit right now:
        // nothing failed, the bitcoin is on its way in.
        if (mounted) {
          showMessageSnackBarInfo(
              context: context, message: context.l10n.depositActionBusy);
        }
      } else if (mounted) {
        // Unknown SDK errors never reach the user verbatim.
        showDepositClaimFailure(
          rootNav,
          context,
          detail: action != null
              ? depositActionMessage(context, ref, action)
              : userErrorCopy(context, e,
                  fallback: context.l10n.depositAddFailed),
          onRetry: () {
            if (mounted) _handleClaim();
          },
        );
      }
    } finally {
      if (attempted) {
        _refreshDeposits(container);
      }
      if (mounted) {
        setState(() => _claiming = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // One guard for every claim of this outpoint: while the automatic claim
    // (or another sheet) runs one, this sheet says so and holds its actions.
    final busy = ref.watch(sparkDepositActionsProvider).busyOutpoints;
    final key = sparkOutpointKey(widget.tx.txid, widget.tx.vout);
    return ValueListenableBuilder<Set<String>>(
      valueListenable: busy,
      builder: (context, outpoints, _) => _buildSheet(
          context, !_claiming && outpoints.contains(key)),
    );
  }

  Widget _buildSheet(BuildContext context, bool claimElsewhere) {
    final c = context.colors;
    final stage = widget.tx.stage;
    final depositSats = _depositSats;
    final custom = _customMaxFeeSats;
    final quote = _quoteSats;
    final limit = _feeLimitSats(depositSats);
    // "Up to ₿350" once the network has quoted the claim; until then the
    // fee is quoted when the person adds the bitcoin.
    final limitLabel = limit == null
        ? context.l10n.activityFeeQuotedWhenAdded
        : context.l10n.activityUpToAmount(ref.watch(conversionProvider(limit)));
    final waitingForFee = stage == SparkDepositStage.waitingForFee;
    final locked = _claiming || claimElsewhere;
    final (statusText, statusColor) = switch (stage) {
      _ when claimElsewhere => (
          context.l10n.activityAddingToBalance,
          c.warning
        ),
      SparkDepositStage.refunding => (context.l10n.refunding, c.warning),
      SparkDepositStage.waitingForFee => (
          context.l10n.depositStatusWaitingFee,
          c.warning
        ),
      _ => (context.l10n.depositStatusFailed, c.warning),
    };
    return AppBottomSheetContainer(
      maxHeight: 0.85,
      child: SheetScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TransactionDetailHeader(
                row: _buildUnclaimedItem(widget.tx, context, ref),
              ),
              ReceiptFactTiles(facts: [
                _statusFact(context, statusText, statusColor),
                _dateFact(
                    context, activitySheetDate(context, widget.tx.timestamp)),
              ]),
              if (!_isRefunding) ...[
                if (quote != null) DepositFeeRow(feeSats: quote),
                // The ceiling is an Advanced control: the recommended one
                // applies unless the person sets their own here.
                _NerdDataSection(
                  title: context.l10n.advanced,
                  children: [
                    SheetDetailRow(
                      label: context.l10n.activityFeeLimit,
                      value: custom == null
                          ? limitLabel
                          : context.l10n.activityUpToAmount(
                              ref.watch(conversionProvider(custom))),
                      trailingIcon: Icons.edit_outlined,
                      onTap: _claiming ? null : _pickFeeLimit,
                    ),
                  ],
                ),
              ],
              // Type and outpoint are nerd data — collapsed.
              _NerdDataSection(children: [
                _sheetDetailRow(
                    c, context.l10n.type, context.l10n.activityOnChainDeposit),
                _sheetDetailRow(c, context.l10n.txId, widget.tx.txid,
                    copiable: true, isAddress: true, ctx: context),
                _sheetDetailRow(
                    c, context.l10n.vout, widget.tx.vout.toString()),
              ]),
              SizedBox(height: 16.h),
              if (!_isRefunding) ...[
                // Why it waits, in plain words, and what happens on its own.
                DepositSheetNote(waitingForFee
                    ? context.l10n.depositReasonFeeHigh
                    : context.l10n.depositReasonFailed),
                SizedBox(height: 16.h),
                // One primary action; waiting is quiet: the text button
                // stays on the sheet, above the bar.
                if (waitingForFee)
                  AppBottomSheetTextButton(
                    text: context.l10n.depositWaitForLowerFee,
                    onPressed: _claiming ? null : () => context.pop(),
                  ),
                // No "Send it back" here (founder, 2026-10-26): claim now or
                // wait; the deposit is always added in the end.
                // THE BAR IS THE BUTTON (founder, 31 October 2026;
                // kute_bar_context.dart): "Add to wallet" / "Claim now ·
                // fee" is the floating Sal bar's primary action, with the
                // handler the drawn button had, held and busy while a
                // claim runs here or elsewhere; the sheet keeps the room
                // under its text button for the bar.
                KuteBarContextScope(
                  barContext: KuteBarContext.primary(
                    label: quote == null
                        ? context.l10n.activityAddToWallet
                        : context.l10n.depositClaimNowFee(
                            ref.watch(conversionProvider(quote))),
                    onPrimary: _handleClaim,
                    enabled: !locked,
                    busy: _claiming || claimElsewhere,
                    source: 'unclaimed_deposit',
                    disabledLabel: null,
                  ),
                  child: SizedBox(height: kuteBarScrollClearance.h),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _PolymarketTxIcon extends ConsumerWidget {
  final bool isSend;
  final ActivityType type;

  /// Market / event icon URL from the Polymarket Data API.
  /// When present, we render the actual market image (e.g. candidate
  /// portrait, sports team crest, weather emoji) so the row is
  /// recognisable at a glance. Falls back to the generic Predictions
  /// "P" mark when the URL is missing or fails to load.
  final String? iconUrl;
  const _PolymarketTxIcon({
    required this.isSend,
    required this.type,
    this.iconUrl,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final size = 44.sp;
    final fallback = AssetIcon(assetCode: 'Predictions', size: size);
    if (iconUrl == null || iconUrl!.isEmpty) {
      return SizedBox(width: size, height: size, child: fallback);
    }
    // PolyCrestImage (not raster CachedNetworkImage): team crests resolved
    // by activityCrestIcon are frequently .svg, which the raster loader
    // can't decode — it would silently fall back to the generic "P" mark.
    // A round tile like every other row icon; a crest with a transparent
    // background sits on a faint disc instead of the bare card.
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: context.colors.textPrimary.withValues(alpha: 0.05),
      ),
      child: PolyCrestImage(
        url: iconUrl!,
        size: size,
        radius: size / 2,
        fallback: fallback,
      ),
    );
  }
}

class _AssetTxIcon extends ConsumerWidget {
  final String assetCode;
  final bool isSend;

  /// A send's payee Branta verified (branta_payee_records.dart): its logo
  /// takes the asset mark's circle, the mark showing until it loads and
  /// whenever it cannot; the direction badge stays.
  final BrantaPayeeRecord? payee;
  const _AssetTxIcon(
      {required this.assetCode, required this.isSend, this.payee});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    final mark = AssetIcon(assetCode: assetCode, size: 44.sp);
    final logo = payee?.logoUrl;
    return SizedBox(
      width: 44.sp,
      height: 44.sp,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Main asset icon (a verified payee's logo in its circle)
          if (logo == null)
            mark
          else
            BrantaPayeeLogo(url: logo, size: 44.sp, fallback: mark),
          // Directional arrow overlay
          Positioned(
            right: -2,
            bottom: -2,
            child: Container(
              width: 18.sp,
              height: 18.sp,
              decoration: BoxDecoration(
                color: c.surface,
                shape: BoxShape.circle,
                border: Border.all(color: c.border, width: 1),
              ),
              child: Center(
                child: Icon(
                  isSend ? Icons.north_east_rounded : Icons.south_west_rounded,
                  size: 12.sp,
                  color: isSend ? fintechRed : fintechGreen,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// The Cash App mark alone, with the inbound badge every purchase row
/// wears. The title already names what the money became ("Cash App →
/// Bitcoin"), so the icon says only where it came from, the same on
/// every destination and on the detail sheet.
class _CashAppTxIcon extends StatelessWidget {
  const _CashAppTxIcon();

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return SizedBox(
      width: 44.sp,
      height: 44.sp,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(22.sp),
            child: SvgPicture.asset(
              'lib/assets/cashapp-logo.svg',
              width: 44.sp,
              height: 44.sp,
            ),
          ),
          Positioned(
            right: -2,
            bottom: -2,
            child: Container(
              width: 16.sp,
              height: 16.sp,
              decoration: BoxDecoration(
                color: c.surface,
                shape: BoxShape.circle,
                border: Border.all(color: c.border, width: 1),
              ),
              child: Center(
                child: Icon(
                  Icons.south_west_rounded,
                  size: 10.sp,
                  color: fintechGreen,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SwapTxIcon extends ConsumerWidget {
  final String fromCode;
  final String toCode;
  const _SwapTxIcon({
    required this.fromCode,
    required this.toCode,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    return SizedBox(
      width: 44.sp,
      height: 44.sp,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // First (from) icon
          Positioned(
            left: 0,
            top: 2,
            child: AssetIcon(assetCode: fromCode, size: 32.sp),
          ),
          // Second (to) icon, overlapping
          Positioned(
            right: 0,
            bottom: 2,
            child: AssetIcon(assetCode: toCode, size: 32.sp),
          ),
          // Swap badge
          Positioned(
            right: -2,
            bottom: -2,
            child: Container(
              width: 16.sp,
              height: 16.sp,
              decoration: BoxDecoration(
                color: c.surface,
                shape: BoxShape.circle,
                border: Border.all(color: c.border, width: 1),
              ),
              child: Center(
                child: Icon(
                  Icons.swap_horiz_rounded,
                  size: 10.sp,
                  color: context.colors.accent,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OutlogicTxIcon extends ConsumerWidget {
  final bool isBuy;
  final String fiatAsset;
  const _OutlogicTxIcon({required this.isBuy, required this.fiatAsset});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    return SizedBox(
      width: 44.sp,
      height: 44.sp,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Fiat currency icon (back)
          Positioned(
            left: 0,
            top: 2,
            child: AssetIcon(assetCode: fiatAsset, size: 32.sp),
          ),
          // BTC icon (front, overlapping)
          Positioned(
            right: 0,
            bottom: 2,
            child: AssetIcon(assetCode: 'BTC', size: 32.sp),
          ),
          // Direction badge
          Positioned(
            right: -2,
            bottom: -2,
            child: Container(
              width: 16.sp,
              height: 16.sp,
              decoration: BoxDecoration(
                color: c.surface,
                shape: BoxShape.circle,
                border: Border.all(color: c.border, width: 1),
              ),
              child: Center(
                child: Icon(
                  isBuy ? Icons.south_west_rounded : Icons.north_east_rounded,
                  size: 10.sp,
                  color: isBuy ? fintechGreen : fintechRed,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PendingIconWrapper extends StatelessWidget {
  final Widget child;
  const _PendingIconWrapper({required this.child});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 48.sp,
      height: 48.sp,
      child: Stack(
        alignment: Alignment.center,
        children: [
          child,
          SizedBox(
            width: 48.sp,
            height: 48.sp,
            child: CircularProgressIndicator(
              strokeWidth: 1.5,
              color: context.colors.warning,
            ),
          ),
        ],
      ),
    );
  }
}

/// Status word for a row's secondary line ("Pending", "Expired",
/// "Attention"). Sentence case, coloured text only: no pill, no
/// outline, no uppercase. `_TransactionRow` renders it inline ahead of
/// the subtitle so every row in the feed shares one vocabulary with
/// the Predictions and Investing activity rows. Pending states use the
/// theme's warning amber, failed states use marketDown.
class _RowStatus {
  final String text;
  final Color color;
  const _RowStatus({required this.text, required this.color});
}

// Empty state shown where a transaction list is expected but has
// nothing to render. Displays the kute_dog mascot + a quiet message
// rather than a loading spinner — callers only reach this code once
// they've decided the list is definitively empty (post-filter), so a
// spinner reads as misleading "still loading" UI when nothing is
// coming. Used by TransactionList (inside Activity).
Widget buildNoTransactionsFound([BuildContext? context]) {
  final textColor =
      context != null ? context.colors.textTertiary : Colors.grey[600]!;
  return Padding(
    padding: EdgeInsets.only(top: 40.h, bottom: 40.h),
    child: Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SalSprite(
            clip: 'idle',
            size: 48.sp,
            fallback: SvgPicture.asset(
              context != null ? kuteDogAsset(context) : kuteDogLightAsset,
              width: 48.sp,
              height: 48.sp,
            ),
          ),
          SizedBox(height: 12.h),
          Text(
            context != null
                ? context.l10n.activityNoTransactionsYet
                : 'No transactions yet',
            style: TextStyle(
              color: textColor,
              fontSize: 15.sp,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.2,
            ),
          ),
        ],
      ),
    ),
  );
}

/// "Open Ledger account" for a Bitcoin transaction that funds a pending
/// Ledger settlement operation (Phase 5 plan B13). It stays available with
/// `kLedgerInvestingEnabled` off, so turning the flag off never strands a
/// pending operation's account. Renders nothing for any other transaction.
class _LedgerSettlementLink extends ConsumerWidget {
  const _LedgerSettlementLink({required this.txid});

  final String txid;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final op =
        ref.watch(pendingLedgerSettlementForTxidProvider(txid)).valueOrNull;
    if (op == null) {
      return const SizedBox.shrink();
    }
    final c = context.colors;
    return Padding(
      padding: EdgeInsets.only(bottom: 10.h),
      child: SizedBox(
        width: double.infinity,
        height: 48.h,
        child: OutlinedButton.icon(
          onPressed: () {
            TrackingService.settlementOpenLedgerAccountTapped(
                stage: op.stage.name);
            final router = GoRouter.of(context);
            Navigator.of(context).pop();
            router.pushNamed(
              'walletDetail',
              pathParameters: {'walletId': op.walletId},
              queryParameters: const {'view': 'ledger'},
            );
          },
          icon: Icon(Icons.account_balance_wallet_outlined, size: 18.sp),
          label: Text(
            context.l10n.settlementOpenLedgerAccount,
            style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
          ),
          style: OutlinedButton.styleFrom(
            foregroundColor: c.textPrimary,
            side: BorderSide(color: c.border),
            shape: RoundedRectangleBorder(borderRadius: AppRadius.buttonBorder),
          ),
        ),
      ),
    );
  }
}

// ─── One row per multi-source move ───────────────────────────────────

/// The mark of a move's destination, the one its own rows carry.
Widget _multiSourceMoveIcon(MultiSourceMove move) =>
    switch (move.destination) {
      VenueCashDestination.bitcoin =>
        const _AssetTxIcon(assetCode: 'BTC', isSend: false),
      VenueCashDestination.predictions => const _PolymarketTxIcon(
          isSend: true, type: ActivityType.deposit),
      VenueCashDestination.investing => SizedBox(
          width: 44.sp,
          height: 44.sp,
          child: AssetIcon(assetCode: 'Trading', size: 44.sp),
        ),
      VenueCashDestination.dollars => move.forAction == VenueCashFor.send &&
              move.finalOperationId != null
          ? const _AssetTxIcon(assetCode: 'USD', isSend: true)
          : SizedBox(
              width: 44.sp,
              height: 44.sp,
              child: AssetIcon(assetCode: 'USD', size: 44.sp),
            ),
    };

/// The status a move's row leads with: what is left after a failed leg,
/// or the legs still on their way. Null once every leg has settled.
_RowStatus? _multiSourceMoveStatus(
    BuildContext context, MultiSourceMoveTransaction tx) {
  if (tx.partlyDone) {
    return _RowStatus(
        text: context.l10n.activityPartlyDone, color: context.colors.warning);
  }
  if (tx.partial || tx.stepFailed) {
    return _RowStatus(
        text: context.l10n.activityNeedsAttention,
        color: AppColors.marketDown);
  }
  if (!tx.complete) {
    return _RowStatus(
        text: context.l10n.pending, color: context.colors.warning);
  }
  return null;
}

/// Where the part of a partly done move that never left is, plainly: "$16.53
/// is still in Investing" (one per venue); null when nothing is.
String? multiSourceMoveStillInText(AppLocalizations l10n, MultiSourceMove move) {
  final still = multiSourceMoveStillAtVenue(move);
  if (still.isEmpty) return null;
  return [
    for (final MapEntry(key: venue, value: usd) in still.entries)
      l10n.multiMoveStillIn(
          '\$${usd.toStringAsFixed(2)}', venueCashVenueName(l10n, venue)),
  ].join(' · ');
}

/// [multiSourceMoveFinish] over what it decides from, watched so whatever
/// reads it follows them: the Dollars balance as known (null until the
/// SDK has answered: a balance that has not loaded never dissolves a
/// move), the purchase records and the finisher.
MultiSourceMoveFinish? Function(MultiSourceMove, List<SwapOrderTransaction>)
    _watchMultiSourceMoveFinish(WidgetRef ref) {
  final dollars = ref.watch(usdBalanceReadingProvider);
  ref.watch(pendingBitcoinPurchasesProvider);
  final finisher = ref.read(bitcoinPurchaseFinisherProvider);
  final now = DateTime.now();
  return (move, legRows) => multiSourceMoveFinish(move, legRows,
      finisher: finisher, dollars: dollars, now: now);
}

/// Which moves are over with nothing delivered, for the lists that fold
/// moves ([assembleActivityRows], [multiSourceMoveLegIds]): the decision
/// the move's row and detail read ([multiSourceMoveFinish]).
MultiSourceMoveDissolved watchMultiSourceMovesDissolved(WidgetRef ref) {
  final finish = _watchMultiSourceMoveFinish(ref);
  return (move, legRows) => finish(move, legRows)?.dissolved ?? false;
}

/// [tx]'s [MultiSourceMoveFinish] (see [multiSourceMoveFinish]).
MultiSourceMoveFinish? _multiSourceMoveFinish(
        WidgetRef ref, MultiSourceMoveTransaction tx) =>
    _watchMultiSourceMoveFinish(ref)(tx.move, tx.legRows);

/// The line a move waiting on the person reads ([usd]): "Your $X is in
/// Investments. Tap to buy Bitcoin", or the send's own version.
String _multiSourceMoveFinishText(
    AppLocalizations l10n, MultiSourceMove move, double usd) {
  final amount = '\$${usd.toStringAsFixed(2)}';
  return switch (move.destination) {
    VenueCashDestination.bitcoin =>
      l10n.multiMovePurchaseWaiting(amount, l10n.assetDollars),
    VenueCashDestination.investing ||
    VenueCashDestination.predictions =>
      l10n.multiMoveOrderWaiting(amount, l10n.assetDollars),
    VenueCashDestination.dollars =>
      l10n.multiMoveSendWaiting(amount, l10n.assetDollars),
  };
}

/// One tap on a move whose purchase waits on the person: a fresh approval,
/// then the purchase.
void _continueMovePurchase(BuildContext context, WidgetRef ref,
        MultiSourceMove move, MultiSourceMoveFinish finish) =>
    continuePendingBitcoinPurchase(context, ref, move.id,
        legacyUsd: finish.legacy ? finish.usd : null,
        moveWalletId: move.walletId);

/// A move's one row. A move to Bitcoin and a send read as the rows those
/// actions already have (multiSourceMoveStandardRow: the Investments
/// withdrawal to Bitcoin, the Dollars send), opening the move's detail
/// with its legs; any other move keeps its own "Move $X to …" row.
Widget _buildMultiSourceMoveItem(
    MultiSourceMoveTransaction tx, BuildContext context, WidgetRef ref) {
  final move = tx.move;
  final l10n = context.l10n;
  void open() => _showMultiSourceMoveDetails(context, ref, tx);
  // Its legs are home but its own step did not go (the approval ran out,
  // the app restarted, or an older build tied it to the open sheet): it
  // says where the money is, and for a purchase one tap asks a fresh
  // approval and buys. Never Pending forever. Once that money was spent
  // the move is over with nothing delivered: the lists list its legs
  // instead (collapseMultiSourceMoves), so it draws nothing.
  final finish = _multiSourceMoveFinish(ref, tx);
  final waitingUsd = finish?.usd;
  if (finish != null && waitingUsd == null) return const SizedBox.shrink();
  if (finish != null && waitingUsd != null) {
    final buys = move.destination == VenueCashDestination.bitcoin;
    return _TransactionRow(
      onTap: buys && !move.isParallelPurchase
          ? () => _continueMovePurchase(context, ref, move, finish)
          : open,
      leading: _multiSourceMoveIcon(move),
      title: _RowTitle(move.forAction == VenueCashFor.send
          ? l10n.multiMoveSendTitle('\$${move.totalUsd.toStringAsFixed(2)}')
          : multiSourceMoveTitle(l10n, move)),
      subtitle: _withTime(
          _multiSourceMoveFinishText(l10n, move, waitingUsd), tx.timestamp),
      status: _RowStatus(
          text: l10n.activityNeedsAttention, color: AppColors.marketDown),
      flow: ActivityFlow.neutral,
      amount: formatDollars(move.totalUsd),
      fiatAmount: '',
    );
  }
  final standard = multiSourceMoveStandardRow(tx);
  if (standard != null) {
    // A move to Bitcoin reads in dollars until every leg's bitcoin is
    // known: never "₿0", and never the sum of the legs that reported
    // (a ₿ figure for one venue under the dollars of both).
    final noBitcoinYet = move.destination == VenueCashDestination.bitcoin &&
        (multiSourceMoveBitcoin(tx) <= 0 || !multiSourceMoveBitcoinKnown(tx));
    // Part went, the rest never left: say so, plainly, not "Needs
    // attention" alone.
    final partly = tx.partlyDone;
    return _buildSwapOrderItem(standard, context, ref,
        onTap: open,
        amount: noBitcoinYet ? formatDollars(move.spentUsd) : null,
        fiatAmount: noBitcoinYet ? '' : null,
        statusOverride: partly ? _multiSourceMoveStatus(context, tx) : null,
        whereOverride:
            partly ? multiSourceMoveStillInText(l10n, move) : null);
  }
  final sent = move.forAction == VenueCashFor.send &&
      move.finalOperationId != null;
  var icon = _multiSourceMoveIcon(move);
  if (!tx.complete && !tx.partial && !tx.stepFailed) {
    icon = _PendingIconWrapper(child: icon);
  }
  return _TransactionRow(
    onTap: open,
    leading: icon,
    title: _RowTitle(multiSourceMoveTitle(l10n, move)),
    // One balance: the money came from Investments, whichever venue
    // paid each leg (the legs are in the detail).
    subtitle: _withTime(
        tx.partlyDone
            ? multiSourceMoveStillInText(l10n, move) ?? ''
            : move.destination == VenueCashDestination.dollars
                ? ''
                : l10n.activityRowFrom(l10n.assetDollars),
        tx.timestamp),
    status: _multiSourceMoveStatus(context, tx),
    flow: sent ? ActivityFlow.moneyOut : ActivityFlow.neutral,
    amount: formatDollars(move.totalUsd),
    fiatAmount: multiSourceMoveProgress(l10n, move) ?? '',
  );
}

void _showMultiSourceMoveDetails(
    BuildContext context, WidgetRef ref, MultiSourceMoveTransaction tx) {
  TrackingService.transactionDetailViewed('multi_source_move');
  showAppBottomSheet(
    context: context,
    builder: (ctx) => _MultiSourceMoveDetailSheet(tx: tx),
  );
}

/// The move's detail: its legs, each with where it came from, what it
/// moved and where it is; what was delivered and what is left after a
/// failed leg, with Retry for the remainder.
/// Test seam: stands in for the one approval a Retry of a move to a
/// destination other than Dollars asks first. Receives the Retry intent
/// (its leg caps) and answers with a grant for it, or null (declined).
@visibleForTesting
Future<AuthGrant?> Function(SensitiveIntent intent)?
    debugMultiSourceRetryApproval;

class _MultiSourceMoveDetailSheet extends ConsumerStatefulWidget {
  const _MultiSourceMoveDetailSheet({required this.tx});

  final MultiSourceMoveTransaction tx;

  @override
  ConsumerState<_MultiSourceMoveDetailSheet> createState() =>
      _MultiSourceMoveDetailSheetState();
}

class _MultiSourceMoveDetailSheetState
    extends ConsumerState<_MultiSourceMoveDetailSheet> {
  bool _retryingDollars = false;
  bool _retryingSources = false;

  Future<void> _retryDollars(MultiSourceMove move) async {
    if (_retryingDollars || !initialDollarsRetryable(move)) return;
    setState(() => _retryingDollars = true);
    AuthGrant? grant;
    try {
      final walletId = pickSpendingWallet(ref.read(settingsProvider))?.id;
      if (walletId == null || walletId != move.walletId) return;
      final ownSpark = await ref.read(sparkSelfAddressProvider.future);
      if (!mounted || ownSpark.isEmpty) return;
      final usd = move.steps.byId(MoveSteps.initialDollarsId)!.usd;
      final intent = DirectLegGrants.buyBitcoin(
        walletId: walletId,
        ownSpark: ownSpark,
        route: kDollarsToBtcRoute.label,
        asset: kOrchestraUsdAssetCode,
        totalUsd: usd,
        directLegs: null,
        ttl: AuthGrants.autofireTtl,
      );
      final seam = debugMultiSourceRetryApproval;
      grant = seam != null
          ? await seam(intent)
          : await requireFreshAuthGrant(
              context,
              ref,
              intent: intent,
              reason:
                  context.l10n.stepUpReasonSend('\$${usd.toStringAsFixed(2)}'),
              amountUsd: usd,
            );
      if (grant == null || !mounted) return;
      trackMultiSourceMoveRetry(usd);
      await retryInitialDollarsPurchase(ref.read,
          moveId: move.id, grant: grant);
    } catch (_) {
      if (mounted) {
        showMessageSnackBar(context: context,
            message: context.l10n.errorCopyGeneric, error: true);
      }
    } finally {
      grant?.revoke();
      if (mounted) setState(() => _retryingDollars = false);
    }
  }

  Future<void> _retry(MultiSourceMove move) async {
    if (_retryingSources || MultiSourceMoveStore.retrying(move.id)) return;
    setState(() => _retryingSources = true);
    AuthGrant? approval;
    try {
      final puller = ref.read(venueCashPullerProvider);
      // Review and execute the same failed-source plan. An unresolved send
      // from the original run is never part of this Retry.
      final plan = await puller.planRetry(move.id);
      if (!mounted || plan == null || !plan.covers || plan.pulls.isEmpty) {
        return;
      }
      // Every Retry asks its one approval before any leg moves, a move
      // home to Dollars too: declined, nothing moves.
      approval = await _approveRetry(move, plan);
      if (approval == null || !mounted) return;
      if (move.isParallelPurchase &&
          pickSpendingWallet(ref.read(settingsProvider))?.id != move.walletId) {
        return;
      }
      trackMultiSourceMoveRetry(move.remainingUsd);
      final outcome =
          await puller.retryMove(move.id, approval: approval, plan: plan);
      if (!mounted) return;
      if (outcome == null ||
          outcome.failedLegs.isNotEmpty ||
          !outcome.plan.covers) {
        showMessageSnackBar(
            context: context,
            message: (outcome == null
                    ? null
                    : venueCashStoppedText(context.l10n, outcome)) ??
                context.l10n.errorCopyGeneric,
            error: outcome == null || !outcome.anyPulled);
      }
    } catch (_) {
      if (mounted) {
        showMessageSnackBar(context: context,
            message: context.l10n.errorCopyGeneric, error: true);
      }
    } finally {
      approval?.revoke();
      if (mounted) setState(() => _retryingSources = false);
    }
  }

  /// The one approval a Retry of [move]'s remainder asks first: the legs
  /// it would run, a cap per venue and the total (a move home to Dollars
  /// binds no direct leg). Null when declined or when nothing would move.
  Future<AuthGrant?> _approveRetry(
      MultiSourceMove move, VenueCashPlan plan) async {
    final puller = ref.read(venueCashPullerProvider);
    final walletId = pickSpendingWallet(ref.read(settingsProvider))?.id;
    if (walletId == null ||
        walletId.isEmpty ||
        (move.isParallelPurchase && walletId != move.walletId)) {
      return null;
    }
    final legs = puller.directLegLimit(plan, move.destination) ??
        // Every leg comes home to Dollars: the approval binds no direct
        // leg, the remainder lands in Dollars.
        const <String, Object?>{};
    final total = plan.pulledUsd;
    final amount = '\$${total.toStringAsFixed(2)}';
    final intent = DirectLegGrants.retry(
      walletId: walletId,
      destination: move.destination.code,
      totalUsd: total,
      directLegs: legs,
    );
    final seam = debugMultiSourceRetryApproval;
    if (seam != null) return seam(intent);
    return requireFreshAuthGrant(
      context,
      ref,
      intent: intent,
      reason: switch (move.destination) {
        VenueCashDestination.bitcoin => context.l10n.stepUpReasonSend(amount),
        VenueCashDestination.dollars =>
          context.l10n.stepUpReasonWithdraw(amount),
        _ => context.l10n.stepUpReasonDeposit(amount),
      },
      amountUsd: total,
    );
  }

  bool _closing = false;

  /// Closes this sheet once, after the frame (its own route, wherever it
  /// sits in the stack).
  void _closeDissolved() {
    if (_closing) return;
    _closing = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final route = ModalRoute.of(context);
      if (route == null || !route.isActive) return;
      if (route.isCurrent) {
        Navigator.of(context).pop();
      } else {
        Navigator.of(context).removeRoute(route);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final l10n = context.l10n;
    // The record as it stands now (a Retry adds legs while the sheet is up),
    // and its rows as the store holds them now: each leg's values follow it
    // from pending to landed while the sheet is open.
    final moves = ref.watch(multiSourceMovesProvider);
    final move = moves.where((m) => m.id == widget.tx.move.id).firstOrNull ??
        widget.tx.move;
    final rows = multiSourceMoveLiveRows(
        move, widget.tx.legRows, ref.watch(swapOrdersProvider));
    final tx = MultiSourceMoveTransaction(move: move, legRows: rows);
    final retrying = MultiSourceMoveStore.retrying(move.id);
    // Legs home, own step never went: needing the person while the money
    // is in Dollars. Never Pending.
    final finish = _multiSourceMoveFinish(ref, tx);
    final waitingUsd = finish?.usd;
    if (finish != null && waitingUsd == null) {
      // That money was spent since: the move is over with nothing
      // delivered and has no row any more (its legs are listed as their
      // own), so its detail closes.
      _closeDissolved();
      return const SizedBox.shrink();
    }
    // From the steps: Needs attention once one stopped, Completed only
    // once every one is done, Pending while any waits or runs.
    final status = tx.partlyDone && waitingUsd == null
        ? (text: l10n.activityPartlyDone, color: c.warning)
        : tx.partial || tx.stepFailed || waitingUsd != null
        ? (text: l10n.activityNeedsAttention, color: AppColors.marketDown)
        : tx.complete
            ? (text: l10n.completed, color: AppColors.success)
            : (text: l10n.activityOnItsWay, color: c.warning);
    // The Dollars balance by its own name, as the Portfolio breakdown
    // names it: "Investing → Dollars", never "Investing → Investments".
    final dollarsName = l10n.portfolioBalanceDollars;
    final destination = venueCashDestinationName(l10n, move.destination);
    final finalRow = multiSourceMoveFinalRow(move, rows);
    final initialRow = multiSourceMoveInitialDollarsRow(move, rows);
    final sendTo = move.forAction == VenueCashFor.send && finalRow != null
        ? _swapSheetLegLabel(
            context, finalRow.details.coinTo, finalRow.details.networkTo)
        : null;
    final totals = multiSourceMoveTotals(move, rows);
    final orders = multiSourceMoveOrders(move, rows);
    final legRows = [
      for (final leg in move.okLegs)
        if (multiSourceMoveLegRow(leg, rows) case final row?) (leg, row),
    ];
    // What needs the person comes first at the bottom: the purchase that
    // waits on a tap, a Retry for a failed leg. Otherwise one order is
    // tracked from the bottom; several, each from its own Nerd data.
    final buyAction = finish != null &&
        waitingUsd != null &&
        move.destination == VenueCashDestination.bitcoin;
    final retryDollars = initialDollarsRetryable(move);
    final retryPurchase = move.isParallelPurchase &&
        pendingPurchaseWaitingUsd(ref.read(bitcoinPurchaseFinisherProvider),
                move.id, ref.watch(usdBalanceReadingProvider) ?? 0) !=
            null;
    final retryable = retryDollars || move.partial || retryPurchase;
    final primary = buyAction || retryable;
    final trackBelow = !primary && orders.length == 1;
    // One leg, one order, nothing else: it reads exactly as that order's
    // own swap detail does.
    final single = move.legs.length == 1 &&
        legRows.length == 1 &&
        finalRow == null &&
        initialRow == null &&
        move.dollarsUsd < 0.01 &&
        !primary &&
        finish == null;

    // The round Sal button: what the move did, once it is done or on its
    // way (never while a leg needs the person): a send SENT, any other
    // move MOVED, in the colour of where it went.
    final ReceiptShare? moveShare;
    if (tx.partial || tx.stepFailed || waitingUsd != null) {
      moveShare = null;
    } else if (move.forAction == VenueCashFor.send) {
      moveShare = moneyReceiptShare(
          type: ReceiptCardKind.sent,
          asset: ReceiptCardAsset.dollars,
          usd: move.totalUsd);
    } else {
      final toBitcoin = move.destination == VenueCashDestination.bitcoin;
      final coins = toBitcoin && multiSourceMoveBitcoinKnown(tx)
          ? multiSourceMoveBitcoin(tx)
          : 0.0;
      final venues = {
        for (final leg in move.legs) venueCashVenueName(l10n, leg.venue),
      };
      moveShare = moneyReceiptShare(
        type: ReceiptCardKind.moved,
        asset: switch (move.destination) {
          VenueCashDestination.bitcoin => ReceiptCardAsset.bitcoin,
          VenueCashDestination.predictions => ReceiptCardAsset.predictions,
          VenueCashDestination.investing => ReceiptCardAsset.investing,
          VenueCashDestination.dollars => ReceiptCardAsset.dollars,
        },
        usd: move.totalUsd,
        sats: coins > 0 ? (coins * 100000000).round() : null,
        from: move.destination == VenueCashDestination.dollars &&
                venues.isNotEmpty
            ? venues.join(' + ')
            : l10n.assetDollars,
        to: destination,
      );
    }

    String btc(double v) =>
        ref.watch(conversionProvider((v * 100000000).round()));
    String both(double usd, double coins) => [
          if (usd >= 0.01) formatDollars(usd),
          if (coins > 0) btc(coins),
        ].join(' + ');

    return AppBottomSheetContainer(
      maxHeight: 0.9,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: SheetScrollView(
          padding: EdgeInsets.only(bottom: 16.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // What was sent and what arrives are the header's figures;
              // the line under them says where from and where to ("from
              // Investments to Bitcoin") where the title does not.
              TransactionDetailHeader(
                row: _buildMultiSourceMoveItem(tx, context, ref),
                note: switch (move.destination) {
                  VenueCashDestination.dollars => null,
                  VenueCashDestination.bitcoin =>
                    '${l10n.activityRowFrom(l10n.assetDollars)} ${l10n.activityRowTo(destination)}',
                  _ => l10n.activityRowFrom(l10n.assetDollars),
                },
                date: activitySheetDate(context, tx.timestamp),
              ),
              // Once for the whole move, as tiles.
              ReceiptFactTiles(facts: [
                _statusFact(context, status.text, status.color),
                if (!single) ...[
                  if (totals.anyReceived)
                    ReceiptFact(
                        label: l10n.received,
                        value: both(totals.receivedUsd, totals.receivedBtc)),
                  if (totals.anyArriving)
                    ReceiptFact(
                        label: l10n.activityArriving,
                        value: both(totals.arrivingUsd, totals.arrivingBtc)),
                  if (totals.feesUsd >= 0.01)
                    ReceiptFact(
                        label: l10n.fees,
                        value: formatDollars(totals.feesUsd)),
                  if (totals.showSent && totals.sentUsd >= 0.01)
                    ReceiptFact(
                        label: l10n.sent,
                        value: formatDollars(totals.sentUsd)),
                ],
              ]),
              // The move's steps, one compact line each (each leg, its own
              // step: the purchase and the arrival, the send, Dollars going
              // on into the venue), live, then the record once done.
              MoveStepsSection(
                  move: move, rows: rows, compact: true, sendTo: sendTo),
              // Every order's own detail, only under Nerd data: grouped per
              // leg for a move of several, the order's own rows for one.
              if (single)
                _NerdDataSection(
                    children: _swapOrderNerdRows(
                        context, c, legRows.single.$2.details,
                        formatAmount: (raw, coin) => _legCoinAmount(
                            ref, legRows.single.$2.details, raw, coin)))
              else if (legRows.isNotEmpty ||
                  finalRow != null ||
                  initialRow != null)
                _NerdDataSection(children: [
                  if (initialRow != null &&
                      initialRow.details.id != finalRow?.details.id)
                    _MultiSourceLegNerd(
                      title: '$dollarsName → $destination',
                      sentUsd: move.initialDollarsSentUsd,
                      row: initialRow,
                      track: !trackBelow,
                    ),
                  for (final (leg, row) in legRows)
                    _MultiSourceLegNerd(
                      title:
                          '${venueCashVenueName(l10n, leg.venue)} → ${leg.direct ? destination : dollarsName}',
                      sentUsd: leg.usd,
                      row: row,
                      track: !trackBelow,
                    ),
                  if (finalRow != null)
                    _MultiSourceLegNerd(
                      title: '$dollarsName → ${sendTo ?? destination}',
                      sentUsd: null,
                      row: finalRow,
                      track: !trackBelow,
                    ),
                ]),
              // An order that can be refunded says so, whatever the layout.
              for (final order in orders)
                OrchestraSwapRefundAction(order: order),
              if (finish != null && waitingUsd != null) ...[
                SizedBox(height: 12.h),
                // Where the money is, and for a purchase the one tap that
                // finishes it (a fresh approval, then the purchase).
                Text(
                  _multiSourceMoveFinishText(l10n, move, waitingUsd),
                  textAlign: TextAlign.center,
                  style:
                      TextStyle(fontSize: 14.sp, color: AppColors.marketDown),
                ),
                if (buyAction && !retryPurchase) ...[
                  SizedBox(height: 12.h),
                  SizedBox(
                    width: double.infinity,
                    height: 48.h,
                    child: OutlinedButton(
                      onPressed: () =>
                          _continueMovePurchase(context, ref, move, finish),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: c.textPrimary,
                        side: BorderSide(color: c.border),
                        shape: RoundedRectangleBorder(
                            borderRadius: AppRadius.buttonBorder),
                      ),
                      child: Text(
                        // Dollars into Bitcoin is a move, never a buy.
                        l10n.moveToBitcoin,
                        style: TextStyle(
                            fontSize: 16.sp, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ],
              ],
              if (retryable) ...[
                SizedBox(height: 12.h),
                // What was delivered and what is left: the row reads as
                // the action's own, so the detail says it.
                if (move.partial)
                  Text(
                    // Partly done: where the rest is, and that Retry
                    // moves it. Otherwise what was delivered and what is
                    // left.
                    tx.partlyDone
                        ? multiSourceMoveStillInText(l10n, move) ?? ''
                        : multiSourceMoveProgress(l10n, move) ?? '',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: 14.sp,
                        color: tx.partlyDone
                            ? c.textSecondary
                            : AppColors.marketDown),
                  ),
                SizedBox(height: 12.h),
                SizedBox(
                  width: double.infinity,
                  height: 48.h,
                  child: OutlinedButton(
                    onPressed: retrying || _retryingDollars || _retryingSources
                        ? null
                        : () {
                            if (retryDollars) {
                              unawaited(_retryDollars(move));
                            } else if (move.partial) {
                              unawaited(_retry(move));
                            } else {
                              unawaited(continuePendingBitcoinPurchase(
                                  context, ref, move.id,
                                  moveWalletId: move.walletId));
                            }
                          },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: c.textPrimary,
                      side: BorderSide(color: c.border),
                      shape: RoundedRectangleBorder(
                          borderRadius: AppRadius.buttonBorder),
                    ),
                    child: retrying || _retryingDollars || _retryingSources
                        ? SizedBox(
                            width: 18.sp,
                            height: 18.sp,
                            child: const CircularProgressIndicator.adaptive(
                                strokeWidth: 2))
                        : Text(
                            l10n.retry,
                            style: TextStyle(
                                fontSize: 16.sp, fontWeight: FontWeight.w600),
                          ),
                  ),
                ),
              ],
              // One order to track: Track this exchange is the bar's
              // primary button. Otherwise the default bar (Done beside the
              // round Sal button when the move shares).
              if (trackBelow)
                ..._orchestraTrackExchange(context, c, orders.single,
                    bar: true, share: moveShare)
              else
                ReceiptBarAction.none(share: moveShare),
            ],
          ),
        ),
      ),
    );
  }
}

bool _isDollarCoin(String coin) {
  final upper = coin.toUpperCase();
  return upper == 'USDC' ||
      upper == 'USDC.E' ||
      upper == 'USDT' ||
      upper == 'PUSD' ||
      upper == kOrchestraUsdAssetCode;
}

/// An order's amount in its own coin, as its Activity row reads it.
String _legCoinAmount(WidgetRef ref, SwapOrder d, String raw, String coin) {
  final v = d.isOrchestra ? orchestraRowAmount(raw, coin) : double.tryParse(raw) ?? 0;
  return coin.toUpperCase() == 'BTC'
      ? ref.watch(conversionProvider((v * 100000000).round()))
      : _isDollarCoin(coin)
          ? formatDollars(v)
          : '$v ${_assetDisplayName(coin)}';
}

/// One order of a multi-source move inside its detail's Nerd data: where
/// it went ("Investing → Dollars"), what it sent and what arrives (what
/// arrived, once landed), its fee once both sides are known in dollars,
/// the order's own rows, and its explorer link when the sheet has more
/// than one order ([track]). A value not known is left out, never a dash.
class _MultiSourceLegNerd extends ConsumerWidget {
  const _MultiSourceLegNerd({
    required this.title,
    required this.sentUsd,
    required this.row,
    required this.track,
  });

  final String title;

  /// What left (the row's own amount when null).
  final double? sentUsd;
  final SwapOrderTransaction row;
  final bool track;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    final l10n = context.l10n;
    final d = row.details;
    double value(String raw, String coin) =>
        d.isOrchestra ? orchestraRowAmount(raw, coin) : double.tryParse(raw) ?? 0;
    final landed = d.isComplete && !OwnSparkArrivals.awaitingCredit(d.id);
    final sent = sentUsd ?? value(d.depositAmount, d.coinFrom);
    final sentText = sentUsd != null
        ? formatDollars(sentUsd!)
        : sent > 0
            ? _legCoinAmount(ref, d, d.depositAmount, d.coinFrom)
            : null;
    final got = value(d.withdrawalAmount, d.coinTo);
    String? feeText;
    if (landed && got > 0 && _isDollarCoin(d.coinTo)) {
      final paid = sentUsd ?? (_isDollarCoin(d.coinFrom) ? sent : null);
      if (paid != null) {
        final fee = ((paid - got) * 100).round() / 100;
        if (fee >= 0.01) feeText = formatDollars(fee);
      }
    }
    return Column(
      key: ValueKey('move-leg-${d.id}'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: EdgeInsets.only(top: 12.h, bottom: 2.h),
          child: Text(
            title,
            style: TextStyle(
              color: c.textPrimary,
              fontSize: 14.sp,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.2,
            ),
          ),
        ),
        if (sentText != null) _sheetDetailRow(c, l10n.sent, sentText),
        if (got > 0)
          _sheetDetailRow(
              c,
              landed ? l10n.received : l10n.activityArriving,
              _legCoinAmount(ref, d, d.withdrawalAmount, d.coinTo)),
        if (feeText != null) _sheetDetailRow(c, l10n.fee, feeText),
        ..._swapOrderNerdRows(context, c, d,
            formatAmount: (raw, coin) => _legCoinAmount(ref, d, raw, coin),
            showReceive: false),
        if (track) ..._orchestraTrackExchange(context, c, d),
      ],
    );
  }
}

