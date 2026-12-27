import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kute/models/balance_history.dart';
import 'package:kute/models/balance_model.dart';
import 'package:kute/models/breez/sdk_instance.dart';
import 'package:kute/models/hyperliquid_market.dart';
import 'package:kute/models/settings_model.dart';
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
import 'package:kute/services/connector/wallet_snapshot.dart';
import 'package:kute/services/one_balance/one_balance_state.dart';
import 'package:polybrainz_polymarket/polybrainz_polymarket.dart' show Position;

final _now = DateTime.utc(2026, 12, 20, 12);
const _wallet = 'private-wallet-id';
const _funds = OneBalanceState(
    dollarsUsd: 82,
    investedUsd: 18,
    investingKnown: true,
    predictionsKnown: true);

class _Spark extends Fake implements BreezSdkSpark {}

class _Account extends HlAccountNotifier {
  @override
  Future<HlAccountSnapshot> build() async => HlAccountSnapshot(
        accountValue: 12,
        withdrawable: 0,
        totalMarginUsed: 12,
        spotBalances: const [],
        positionsReadAt: {'': _now},
        positions: const [
          HlPerpPosition(
              coin: 'DEMO',
              szi: 2,
              entryPx: 6,
              positionValue: 12,
              unrealizedPnl: 0,
              returnOnEquity: 0,
              liquidationPx: null,
              marginUsed: 12,
              leverageType: 'isolated',
              leverageValue: 1,
              maxLeverage: 3),
        ],
      );
}

class _Position extends Fake implements Position {
  @override
  String get title => 'Example market';
  @override
  String get outcome => 'Yes';
  @override
  double get size => 10;
  @override
  double get currentValue => 6;
}

class _Predictions extends PolymarketTradingNotifier {
  @override
  Future<PolymarketTradingState> build() async => PolymarketTradingState(
        isAuthenticated: true,
        walletAddress: 'private-eoa',
        proxyWalletAddress: 'private-proxy',
        openPositions: [_Position()],
      );
}

class _Balances extends WalletBalanceCacheNotifier {
  _Balances() {
    state = {
      _wallet:
          WalletBalance(onChainBtcBalance: 25000, sparkBitcoinbalance: 100000),
      'other': WalletBalance(onChainBtcBalance: 1, sparkBitcoinbalance: 0),
    };
  }
}

BitcoinTransaction _tx(int n) => BitcoinTransaction.fromCache(
    id: 'private-id-$n',
    timestamp: _now.subtract(Duration(hours: n)),
    isConfirmed: true,
    receivedSats: 25000,
    sentSats: 0);

class _Transactions extends WalletTransactionCacheNotifier {
  _Transactions() {
    state = {
      _wallet: Transaction(
          bitcoinTransactions: [_tx(1)],
          sparkTransactions: const [],
          sparkUnclaimedDeposits: const []),
      'other': Transaction(
          bitcoinTransactions: [_tx(3)],
          sparkTransactions: const [],
          sparkUnclaimedDeposits: const []),
    };
  }
}

BalanceHistory _history(double opening, double current) =>
    BalanceHistory(opening: opening, current: current, changes: [
      (_now.subtract(const Duration(days: 1)), opening),
      (_now, current)
    ]);

ProviderContainer _container(
    {int privacy = 0, String active = _wallet, bool unlocked = true}) {
  final c = ProviderContainer(overrides: [
    settingsProvider.overrideWith((_) => SettingsModel(Settings(
          currency: 'USD',
          language: 'en',
          btcFormat: 'sats',
          backup: true,
          biometricsEnabled: false,
          bitcoinElectrumNode: '',
          nodeType: '',
          reviewDone: true,
          balancePrivacy: privacy,
          activeWalletId: active,
          wallets: [
            WalletConfig(id: _wallet, name: 'private-name'),
            WalletConfig(id: 'watch', name: 'Savings', isWatchOnly: true),
            WalletConfig(id: 'other', name: 'Other'),
          ],
        ))),
    oneBalanceProvider.overrideWithValue(_funds),
    walletBalanceCacheProvider.overrideWith((_) => _Balances()),
    walletTransactionCacheProvider.overrideWith((_) => _Transactions()),
    breezSDKProvider.overrideWith((_) async => _Spark()),
    hyperliquidAccountProvider.overrideWith(_Account.new),
    polymarketTradingProvider.overrideWith(_Predictions.new),
    usdBalanceStepsProvider.overrideWithValue(_history(75, 82)),
    bitcoinBalanceStepsProvider.overrideWithValue(_history(100000, 125000)),
  ]);
  addTearDown(c.dispose);
  if (unlocked) {
    c.read(sessionAuthProvider.notifier).state =
        SessionAuth(method: UnlockMethod.pin, unlockedAt: _now);
  }
  return c;
}

void main() {
  final fixture = jsonDecode(
          File('test/fixtures/wallet_snapshot_v1.json').readAsStringSync())
      as Map<String, dynamic>;
  final all = SnapshotSection.values.toSet();

  test(
      'local snapshot matches the full fixture, remote accepts just cents and time',
      () async {
    final c = _container();
    c.read(walletBalanceCacheProvider);
    c.read(walletTransactionCacheProvider);
    c.read(oneBalanceProvider);
    c.read(usdBalanceStepsProvider);
    c.listen(bitcoinBalanceStepsProvider, (_, __) {});
    c.listen(hyperliquidAccountProvider, (_, __) {});
    c.listen(polymarketTradingProvider, (_, __) {});
    await c.read(breezSDKProvider.future);
    await c.read(hyperliquidAccountProvider.future);
    await c.read(polymarketTradingProvider.future);
    expect(localWalletSnapshot(c, _wallet, all, clock: _now),
        {...fixture, 'source': 'wallet'});
    final remote = DollarsSnapshot.from(_funds, _now.toLocal())!.toJson();
    expect(remote, {
      'version': 1,
      'capturedAt': fixture['capturedAt'],
      'dollars': fixture['dollars']
    });
    expect(currentDollars(c, _wallet)?.figures, fixture['dollars']);
  });

  test(
      'wallet and authorization guards block reads even with a populated cache',
      () {
    for (final c in [
      _container(unlocked: false),
      _container(privacy: 1),
      _container(privacy: 2),
      _container(active: 'watch'),
      _container(active: 'other')
    ]) {
      c.read(oneBalanceProvider);
      final active = c.read(settingsProvider).activeWalletId!;
      expect(localWalletSnapshot(c, active, all), isNull);
      expect(currentDollars(c, active), isNull);
    }
    final c = _container();
    expect(currentDollars(c, 'other'), isNull);
    expect(localWalletSnapshot(c, 'other', all), isNull);
    expect(localWalletSnapshot(c, _wallet, {}), isNull);
    expect(currentDollars(c, _wallet), isNotNull);
    c.read(appLockedProvider.notifier).state = true;
    expect(currentDollars(c, _wallet), isNull);
    expect(localWalletSnapshot(c, _wallet, all), isNull);
  });

  test('only requested sections are read, absent providers stay dormant', () {
    final c = _container();
    expect(
        localWalletSnapshot(c, _wallet, {SnapshotSection.dollars}, clock: _now),
        {
          'version': 1,
          'capturedAt': fixture['capturedAt'],
          'source': 'wallet',
          'dollars': null
        });
    expect(c.exists(oneBalanceProvider), isFalse);
    final missing = localWalletSnapshot(c, _wallet, all)!;
    expect(missing['bitcoin'], isNull);
    expect(missing['activity'], isNull);
    expect(missing['positions'], {'hyperliquid': null, 'polymarket': null});
    expect(c.exists(breezSDKProvider), isFalse);
    expect(c.exists(hyperliquidAccountProvider), isFalse);
    expect(c.exists(polymarketTradingProvider), isFalse);
    c.listen(bitcoinBalanceStepsProvider, (_, __) {});
    c.read(usdBalanceStepsProvider);
    c.read(viewedWalletIdProvider.notifier).state = 'other';
    expect(
        localWalletSnapshot(c, _wallet, {SnapshotSection.history})!['history'],
        {'bitcoinSats': null, 'dollarsCashCents': null});
  });

  test('Dollars distinguish known zero, unknown venues and invalid balances',
      () {
    for (final s in const [
      OneBalanceState(investingKnown: true),
      OneBalanceState(predictionsKnown: true),
      OneBalanceState(
          investingKnown: true, predictionsKnown: true, dollarsKnown: false),
      OneBalanceState(
          investingKnown: true, predictionsKnown: true, dollarsUsd: double.nan),
      OneBalanceState(
          investingKnown: true, predictionsKnown: true, investedUsd: -1),
    ]) {
      expect(DollarsSnapshot.from(s, _now), isNull);
    }
    expect(
        DollarsSnapshot.from(
                const OneBalanceState(
                    investingKnown: true, predictionsKnown: true),
                _now)!
            .figures,
        {
          'availableCents': 0,
          'investedCents': 0,
          'pendingCents': 0,
          'totalCents': 0
        });
  });

  test(
      'orders count once as invested, external receipts and returned cash are pending',
      () {
    const s = OneBalanceState(
        dollarsUsd: 60,
        investedUsd: 12,
        investingKnown: true,
        predictionsKnown: true,
        venueCash: {
          OneBalanceVenue.investing: 4
        },
        waiting: {
          OneBalanceVenue.predictions: 5
        },
        inFlight: [
          InFlightMove(kind: InFlightKind.incomingDollars, usd: 7),
          InFlightMove(
              kind: InFlightKind.fromVenue,
              venue: OneBalanceVenue.investing,
              usd: 3),
          InFlightMove(
              kind: InFlightKind.toVenue,
              venue: OneBalanceVenue.predictions,
              usd: 9,
              order: InFlightOrder(
                  id: 'secret-order',
                  venue: OneBalanceVenue.predictions,
                  orderUsd: 9,
                  side: 'Yes',
                  market: 'Private market')),
        ]);
    expect(DollarsSnapshot.from(s, _now)!.figures, {
      'totalCents': 10000,
      'availableCents': 6700,
      'investedCents': 2100,
      'pendingCents': 1200
    });
  });

  test(
      'activity strips IDs and limits rows, chart keeps the most recent 90 in order',
      () {
    final rows = activityRows(List.generate(40, (i) => _tx(i + 1)));
    expect(rows, hasLength(30));
    expect(rows.first, (fixture['activity'] as List).first);
    expect(jsonEncode(rows), isNot(contains('private-id')));
    final series = BalanceHistory(
        opening: 0,
        current: 99,
        changes: List.generate(
            100, (i) => (_now.add(Duration(minutes: i)), i.toDouble())));
    final points = historyRows(series, 100);
    expect(points, hasLength(90));
    expect(points.first['value'], 1000);
    expect(points.last['value'], 9900);
    expect(points.first.keys, unorderedEquals(['at', 'value']));
  });
}
