import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kute/models/transactions_model.dart';
import 'package:kute/providers/analytics_provider.dart';
import 'package:kute/providers/auth_provider.dart';
import 'package:kute/providers/balance_provider.dart';
import 'package:kute/providers/breez_config_provider.dart';
import 'package:kute/providers/hyperliquid_account_provider.dart';
import 'package:kute/providers/one_balance_provider.dart';
import 'package:kute/providers/polymarket_trading_provider.dart';
import 'package:kute/providers/portfolio_performance_provider.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/providers/transactions_provider.dart';
import 'package:kute/providers/usd_account_provider.dart';
import 'package:kute/providers/viewed_wallet_provider.dart';
import 'package:kute/providers/wallet_scoped_bitcoin_config_provider.dart';
import 'package:kute/services/one_balance/one_balance_state.dart';
import 'package:kute/services/runtime_capabilities_service.dart';

enum SnapshotSection { bitcoin, dollars, positions, activity, history }

const connectorPermissions = {
  'balances:read': 'Dollars',
  'positions:read': 'Open positions',
  'history:read': 'Balance history and venue P&L',
  'markets:read': 'Public markets',
  'bitcoin:read': 'Bitcoin balance',
  'activity:read': 'Recent activity',
  'views:send': 'Send pages to Kute',
  'drafts:create': 'One simulated order',
};

/// Reject unknown scopes; canonicalize only a subset explicitly selected.
Set<String>? parsePermissions(Object? raw) {
  if (raw is! String || raw.length > 150) return null;
  final names = raw.split(' ');
  final set = names.toSet();
  if (set.length != names.length ||
      !set.contains('balances:read') ||
      !set.every(connectorPermissions.containsKey)) {
    return null;
  }
  return set;
}

const _maxExact = 9007199254740991;
final _privateLabel = RegExp(
    r'(://|www\.|[<>\\]|[xyztuv]pub|[xyztuv]prv|0x[0-9a-f]{24}|[a-z0-9]{36,}|(?:bc1|tb1)[a-z0-9]{20,}|@)',
    caseSensitive: false);
final _printable = RegExp(r'^[\p{L}\p{M}\p{N}\p{P}\p{S} ]+$', unicode: true);
bool safeMarketLabel(String label, int limit) =>
    label.isNotEmpty &&
    label.trim() == label &&
    utf8.encode(label).length <= limit &&
    !_privateLabel.hasMatch(label) &&
    _printable.hasMatch(label);

/// The mandatory, reconciled Dollars breakdown. Build this directly from
/// the header calculation, never by serializing a wallet, account or provider.
class DollarsSnapshot {
  const DollarsSnapshot._(
      this.at, this.total, this.available, this.invested, this.pending,
      [this.scope = 'balances:read', this.sections = const {}]);
  final String scope;
  final Map<String, Object?> sections;
  bool sameFigures(DollarsSnapshot other) =>
      scope == other.scope &&
      jsonEncode(figures) == jsonEncode(other.figures) &&
      jsonEncode(sections) == jsonEncode(other.sections);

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
    final pending = total - available - invested;
    if (pending < 0 || total > _maxExact) return null;
    return DollarsSnapshot._(at.toUtc(), total, available, invested, pending);
  }

  Map<String, int> get figures => {
        'totalCents': total,
        'availableCents': available,
        'investedCents': invested,
        'pendingCents': pending
      };
  Map<String, Object?> toJson() => {
        'version': 1,
        'capturedAt': at.toIso8601String(),
        'dollars': figures,
        ...sections
      };
}

/// Returns no data across wallet changes, locked sessions or hidden figures.
String? connectorOwner(ProviderContainer c, {bool requireVisible = false}) {
  if (!c.read(sessionUnlockedProvider) || !c.read(appVisibleProvider)) {
    return null;
  }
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

DollarsSnapshot? currentDollars(ProviderContainer c, String walletId,
    {String scope = 'balances:read', DateTime? clock}) {
  final permissions = parsePermissions(scope);
  if (permissions == null ||
      connectorOwner(c, requireVisible: true) != walletId) {
    return null;
  }
  final at = (clock ?? DateTime.now()).toUtc();
  final d = DollarsSnapshot.from(c.read(oneBalanceProvider), at);
  if (d == null) return null;
  final sections = {
    for (final s in SnapshotSection.values)
      if (s != SnapshotSection.dollars &&
          permissions.contains('${s.name}:read'))
        s
  };
  final local = localWalletSnapshot(c, walletId, sections, clock: at);
  if (sections.isNotEmpty && local == null) return null;
  final canonical =
      connectorPermissions.keys.where(permissions.contains).join(' ');
  return DollarsSnapshot._(at, d.total, d.available, d.invested, d.pending,
      canonical, {for (final s in sections) s.name: local![s.name]});
}

/// Keep the same account-validated, read-only sources as Bitcoin and Portfolio
/// alive only during a foreground preview or an opted-in update session.
/// The trusted venue readers resolve their own accounts inside the wallet.
final connectorVenueReadsProvider =
    Provider.autoDispose.family<bool, (String, String)>((ref, request) {
  final (owner, scope) = request;
  final permissions = parsePermissions(scope);
  if (permissions == null ||
      !ref.watch(sessionUnlockedProvider) ||
      !ref.watch(appVisibleProvider)) {
    return false;
  }
  final settings = ref.watch(settingsProvider);
  final viewed = ref.watch(viewedWalletIdProvider);
  if (!settings.balanceVisible ||
      settings.activeWalletId != owner ||
      pickSpendingWallet(settings)?.id != owner ||
      (viewed != null && viewed != owner)) {
    return false;
  }
  if (permissions.contains('bitcoin:read')) {
    // Subscribe to the hero's wallet-info feed even on the Dollars tab.
    // This cache listens to SDK events without starting an SDK connection.
    ref.watch(walletBalanceCacheProvider.select((cache) => cache[owner]));
  }
  final history = permissions.contains('history:read');
  final positions = permissions.contains('positions:read');
  if (!history && !positions) return false;
  final policy = ref.watch(runtimeCapabilitiesProvider);
  var loading = false;
  for (final venue in PortfolioPerformanceVenue.values) {
    final trading = venue == PortfolioPerformanceVenue.trading;
    if (!policy.allows(trading ? 'hyperliquid.browse' : 'polymarket.browse')) {
      continue;
    }
    if (history) {
      final result = ref.watch(portfolioPerformanceDisplayProvider(
          PortfolioPerformanceRequest(venue: venue)));
      if (result.isLoading) loading = true;
    }
    if (positions &&
        trading &&
        ref.watch(hyperliquidAccountProvider).isLoading) {
      loading = true;
    }
  }
  return loading;
});

/// Only requested sections are projected. Wallet IDs, venue addresses, raw
/// transactions and counterparties never enter these maps. An unavailable
/// source is null, distinct from an authoritative zero or an empty list.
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
    final viewed = c.read(viewedWalletIdProvider);
    // Like the Bitcoin hero, use the spending wallet's displayed sats
    // (including send holds). The active notifier substitutes an empty
    // balance when its slot is absent, so read the slot directly instead.
    final balance = (viewed == null || viewed == walletId) &&
            sdk != null &&
            sdk.hasValue &&
            !sdk.isLoading &&
            !sdk.hasError
        ? c.read(walletBalanceCacheProvider)[walletId]
        : null;
    final sats = balance == null
        ? null
        : balance.onChainBtcBalance + balance.sparkBitcoinbalance;
    out['bitcoin'] = sats != null && sats >= 0 && sats <= _maxExact
        ? {'balanceSats': sats}
        : null;
  }
  if (sections.contains(SnapshotSection.activity)) {
    final cached = c.exists(walletTransactionCacheProvider)
        ? c.read(walletTransactionCacheProvider)[walletId]
        : null;
    out['activity'] = cached == null
        ? null
        : activityRows(cached.allTransactionsSorted, at: at);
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
    final trades = account == null || account.positionsReadAt.isEmpty
        ? null
        : account.positions;
    final forecasts = predictions == null ||
            !predictions.isAuthenticated ||
            predictions.refreshing ||
            predictions.error != null ||
            !predictions.balanceKnown
        ? null
        : predictions.openPositions
            .where((p) => !p.redeemable)
            .toList(growable: false);
    final tradingRows = trades == null
        ? null
        : [
            for (final p in trades.take(50))
              if (safeMarketLabel(p.coin, 320) &&
                  p.szi.abs() > 0 &&
                  p.szi.abs() <= _maxExact &&
                  p.positionValue.abs() * 100 <= _maxExact &&
                  p.leverageValue >= 1 &&
                  p.leverageValue <= 1000)
                {
                  'market': p.coin,
                  'side': p.isLong ? 'long' : 'short',
                  'quantity': p.szi.abs(),
                  'leverage': p.leverageValue,
                  'valueCents': (p.positionValue.abs() * 100).round()
                }
          ];
    final predictionRows = forecasts == null
        ? null
        : [
            for (final p in forecasts.take(50))
              if (safeMarketLabel(p.title, 320) &&
                  safeMarketLabel(p.outcome, 128) &&
                  p.size > 0 &&
                  p.size <= _maxExact &&
                  p.currentValue >= 0 &&
                  p.currentValue * 100 <= _maxExact)
                {
                  'market': p.title,
                  'outcome': p.outcome,
                  'quantity': p.size,
                  'valueCents': (p.currentValue * 100).round()
                }
          ];
    out['positions'] = {
      'hyperliquid': tradingRows,
      'polymarket': predictionRows,
      'truncated': tradingRows?.length != trades?.length ||
          predictionRows?.length != forecasts?.length,
    };
  }
  if (sections.contains(SnapshotSection.history)) {
    final viewed = c.read(viewedWalletIdProvider);
    final same = viewed == null || viewed == walletId;
    var truncated = false;
    List<Map<String, Object>>? samples(
        List<(DateTime, double)>? changes, int scale,
        {bool signed = false}) {
      if (changes == null) return null;
      final rows = <Map<String, Object>>[];
      DateTime? next;
      for (final (date, n) in changes.reversed.take(90)) {
        final t = date.toUtc();
        if (t.isAfter(at) ||
            t.millisecondsSinceEpoch <= 0 ||
            (next != null && t.isAfter(next)) ||
            !n.isFinite ||
            n.abs() * scale > _maxExact ||
            (!signed && n < 0)) {
          continue;
        }
        rows.add({'at': t.toIso8601String(), 'value': (n * scale).round()});
        next = t;
      }
      if (rows.length != changes.length) truncated = true;
      return rows.reversed.toList();
    }

    List<Map<String, Object>>? pnl(PortfolioPerformanceVenue venue) {
      final provider = portfolioPerformanceDisplayProvider(
          PortfolioPerformanceRequest(venue: venue));
      if (!same || !c.exists(provider)) return null;
      final read = c.read(provider);
      if (read.isLoading || read.hasError || !read.hasValue) return null;
      final points = read.requireValue.points;
      if (points.length > 90) truncated = true;
      return samples([
        for (final p in points.reversed.take(90).toList().reversed)
          (p.timestamp, p.pnlUsd)
      ], 100, signed: true);
    }

    // Reading chart projections is local. Never load a different wallet's
    // history, or start a venue connection just to populate a chart.
    final ledgerReady = same &&
        c.exists(walletTransactionCacheProvider) &&
        c.read(walletTransactionCacheProvider)[walletId] != null;
    final btcReady = ledgerReady &&
        c.exists(walletBalanceCacheProvider) &&
        c.read(walletBalanceCacheProvider)[walletId] != null;
    out['history'] = {
      'bitcoinSats': same && (btcReady || c.exists(bitcoinBalanceStepsProvider))
          ? samples(c.read(bitcoinBalanceStepsProvider).changes, 1)
          : null,
      'dollarsCashCents':
          same && (ledgerReady || c.exists(usdBalanceStepsProvider))
              ? samples(c.read(usdBalanceStepsProvider).changes, 100)
              : null,
      'hyperliquidPnlCents': pnl(PortfolioPerformanceVenue.trading),
      'polymarketPnlCents': pnl(PortfolioPerformanceVenue.predictions),
      'truncated': truncated,
    };
  }
  return out;
}

List<Map<String, Object>> activityRows(Iterable<BaseTransaction> newestFirst,
    {DateTime? at}) {
  return [
    for (final t in newestFirst
        .where((t) =>
            (t is BitcoinTransaction ||
                t is SparkTransaction ||
                t is UsdbTokenTransaction) &&
            (at == null || !t.timestamp.isAfter(at)) &&
            t.timestamp.millisecondsSinceEpoch > 0 &&
            t.amount >= 1 &&
            t.amount <= _maxExact &&
            t.amount.toInt() == t.amount)
        .take(30))
      {
        'at': t.timestamp.toUtc().toIso8601String(),
        'asset': t is UsdbTokenTransaction ? 'USDB' : 'BTC',
        'direction': t.type.name,
        'amountBaseUnits': t.amount.toInt(),
        'confirmed': t.isConfirmed
      }
  ];
}
