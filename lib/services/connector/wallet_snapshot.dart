import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kute/models/balance_history.dart';
import 'package:kute/models/transactions_model.dart';
import 'package:kute/providers/analytics_provider.dart';
import 'package:kute/providers/auth_provider.dart';
import 'package:kute/providers/balance_provider.dart';
import 'package:kute/providers/breez_config_provider.dart';
import 'package:kute/providers/hyperliquid_account_provider.dart';
import 'package:kute/providers/one_balance_provider.dart';
import 'package:kute/providers/polymarket_trading_provider.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/providers/transactions_provider.dart';
import 'package:kute/providers/usd_account_provider.dart';
import 'package:kute/providers/viewed_wallet_provider.dart';
import 'package:kute/providers/wallet_scoped_bitcoin_config_provider.dart';
import 'package:kute/services/one_balance/one_balance_state.dart';

enum SnapshotSection { bitcoin, dollars, positions, activity, history }

/// The only snapshot the remote connector accepts. Build this directly from
/// the header calculation, never by serializing a wallet, account or provider.
class DollarsSnapshot {
  const DollarsSnapshot._(
      this.at, this.total, this.available, this.invested, this.pending);
  final DateTime at;
  final int total, available, invested, pending;

  static DollarsSnapshot? from(OneBalanceState state, DateTime at) {
    if (!state.dollarsKnown ||
        !state.predictionsKnown ||
        !state.investingKnown ||
        [
          state.totalUsd,
          state.investedUsd,
          state.dollarsUsd,
          state.forOrdersUsd,
          state.onLinesUsd
        ].any((n) => !n.isFinite || n < 0 || n > 90071992547409)) {
      return null;
    }
    final split = oneBalanceSplit(
        totalUsd: state.totalUsd,
        investedUsd: state.investedUsd,
        forOrdersUsd: state.forOrdersUsd,
        onLinesUsd: state.onLinesUsd);
    final total = (state.totalUsd * 100).round();
    final available = (split.availableUsd * 100).round();
    final invested = (split.investedUsd * 100).round();
    return DollarsSnapshot._(
        at.toUtc(), total, available, invested, total - available - invested);
  }

  Map<String, int> get figures => {
        'totalCents': total,
        'availableCents': available,
        'investedCents': invested,
        'pendingCents': pending
      };
  Map<String, Object> toJson() =>
      {'version': 1, 'capturedAt': at.toIso8601String(), 'dollars': figures};
}

/// Returns no data across wallet changes, locked sessions or hidden figures.
String? connectorOwner(ProviderContainer c, {bool requireVisible = false}) {
  if (!c.read(sessionUnlockedProvider)) return null;
  final settings = c.read(settingsProvider);
  final wallet = settings.activeWallet;
  if (wallet == null ||
      !wallet.isSparkWallet ||
      pickSpendingWallet(settings)?.id != wallet.id ||
      (requireVisible && !settings.balanceVisible)) {
    return null;
  }
  return wallet.id;
}

DollarsSnapshot? currentDollars(ProviderContainer c, String walletId) {
  if (connectorOwner(c, requireVisible: true) != walletId) return null;
  return DollarsSnapshot.from(c.read(oneBalanceProvider), DateTime.now());
}

/// Explicit, local-only selection for future views. Only providers that are
/// already live can contribute. A missing source is distinct from a zero.
Map<String, Object?>? localWalletSnapshot(
    ProviderContainer c, String walletId, Set<SnapshotSection> sections,
    {DateTime? clock}) {
  if (sections.isEmpty || connectorOwner(c, requireVisible: true) != walletId) {
    return null;
  }
  final at = (clock ?? DateTime.now()).toUtc();
  final out = <String, Object?>{
    'version': 1,
    'source': 'wallet',
    'capturedAt': at.toIso8601String()
  };
  if (sections.contains(SnapshotSection.dollars)) {
    out['dollars'] = c.exists(oneBalanceProvider)
        ? DollarsSnapshot.from(c.read(oneBalanceProvider), at)?.figures
        : null;
  }
  if (sections.contains(SnapshotSection.bitcoin)) {
    final sdk = c.exists(breezSDKProvider) ? c.read(breezSDKProvider) : null;
    final balance = c.exists(walletBalanceCacheProvider)
        ? c.read(walletBalanceCacheProvider)[walletId]
        : null;
    out['bitcoin'] = sdk != null &&
            sdk.hasValue &&
            !sdk.isLoading &&
            !sdk.hasError &&
            balance != null
        ? {
            'balanceSats':
                balance.onChainBtcBalance + balance.sparkBitcoinbalance
          }
        : null;
  }
  if (sections.contains(SnapshotSection.activity)) {
    final cached = c.exists(walletTransactionCacheProvider)
        ? c.read(walletTransactionCacheProvider)[walletId]
        : null;
    out['activity'] =
        cached == null ? null : activityRows(cached.allTransactionsSorted);
  }
  if (sections.contains(SnapshotSection.positions)) {
    final hl = c.exists(hyperliquidAccountProvider)
        ? c.read(hyperliquidAccountProvider)
        : null;
    final pm = c.exists(polymarketTradingProvider)
        ? c.read(polymarketTradingProvider)
        : null;
    final account =
        hl == null || hl.isLoading || hl.hasError ? null : hl.asData?.value;
    final predictions =
        pm == null || pm.isLoading || pm.hasError ? null : pm.asData?.value;
    out['positions'] = {
      'hyperliquid': account == null || account.positionsReadAt.isEmpty
          ? null
          : [
              for (final p in account.positions.take(50))
                if (p.szi.isFinite && p.positionValue.isFinite && p.szi != 0)
                  {
                    'market': p.coin,
                    'side': p.isLong ? 'long' : 'short',
                    'quantity': p.szi.abs(),
                    'leverage': p.leverageValue,
                    'valueCents': (p.positionValue.abs() * 100).round()
                  }
            ],
      'polymarket': predictions == null ||
              !predictions.isAuthenticated ||
              predictions.refreshing ||
              predictions.error != null ||
              !predictions.balanceKnown
          ? null
          : [
              for (final p in predictions.openPositions.take(50))
                if (p.size.isFinite && p.currentValue.isFinite)
                  {
                    'market': p.title,
                    'outcome': p.outcome,
                    'quantity': p.size,
                    'valueCents': (p.currentValue * 100).round()
                  }
            ]
    };
  }
  if (sections.contains(SnapshotSection.history)) {
    final viewed = c.read(viewedWalletIdProvider);
    final same = viewed == null || viewed == walletId;
    out['history'] = {
      'bitcoinSats': same && c.exists(bitcoinBalanceStepsProvider)
          ? historyRows(c.read(bitcoinBalanceStepsProvider), 1)
          : null,
      'dollarsCashCents': same && c.exists(usdBalanceStepsProvider)
          ? historyRows(c.read(usdBalanceStepsProvider), 100)
          : null,
    };
  }
  return out;
}

List<Map<String, Object>> activityRows(Iterable<BaseTransaction> newestFirst) {
  return [
    for (final t in newestFirst
        .where((t) =>
            (t is BitcoinTransaction ||
                t is SparkTransaction ||
                t is UsdbTokenTransaction) &&
            t.amount > 0 &&
            t.amount.isFinite)
        .take(30))
      {
        'at': t.timestamp.toUtc().toIso8601String(),
        'asset': t.asset.toUpperCase(),
        'direction': t.type.name,
        'amountBaseUnits': t.amount.toInt(),
        'confirmed': t.isConfirmed
      }
  ];
}

List<Map<String, Object>> historyRows(BalanceHistory series, int scale) {
  return [
    for (final point in series.changes.reversed.take(90).toList().reversed)
      if (point.$2.isFinite)
        {
          'at': point.$1.toUtc().toIso8601String(),
          'value': (point.$2 * scale).round()
        }
  ];
}
