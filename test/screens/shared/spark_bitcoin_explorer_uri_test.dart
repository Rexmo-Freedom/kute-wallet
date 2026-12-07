import 'package:flutter_test/flutter_test.dart';
import 'package:kute/screens/shared/transactions_builder.dart';

void main() {
  group('sparkBitcoinExplorerUri', () {
    test('a received on-chain deposit opens its chain transaction on mempool',
        () {
      final uri = sparkBitcoinExplorerUri(
          sparkPaymentId: 'payment-1', depositTxId: 'abc123');
      expect(uri.toString(), 'https://mempool.space/tx/abc123');
    });

    test('a payment with no deposit transaction opens on Sparkscan', () {
      expect(
          sparkBitcoinExplorerUri(sparkPaymentId: 'payment-1').toString(),
          'https://sparkscan.io/tx/payment-1?network=mainnet');
      expect(
          sparkBitcoinExplorerUri(sparkPaymentId: 'payment-1', depositTxId: '')
              .toString(),
          'https://sparkscan.io/tx/payment-1?network=mainnet');
    });

    test('the Sparkscan link drops an outpoint suffix from the payment id',
        () {
      expect(
          sparkBitcoinExplorerUri(sparkPaymentId: 'payment-1:0').toString(),
          'https://sparkscan.io/tx/payment-1?network=mainnet');
    });
  });
}
