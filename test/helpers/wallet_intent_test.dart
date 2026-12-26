import 'package:flutter_test/flutter_test.dart';
import 'package:kute/helpers/wallet_intent.dart';

void main() {
  const examples = {
    WalletIntent.send: [
      'send',
      '   SEND   €50  ',
      'Please send 0.0001 BTC to Ana',
      'Quero enviar 12,50€ para o Pedro',
      'Transferir dinheiro',
      'Mandar 15 dólares à Maria',
    ],
    WalletIntent.receive: [
      'Receive Bitcoin',
      'I want to receive 20 USD',
      'receber',
      'Por favor, receber BTC.',
    ],
    WalletIntent.activity: [
      'activity',
      'Show me my transactions',
      'view transaction history',
      'ver as minhas transações',
      'Quero abrir o HISTÓRICO de transações',
      'movimentos',
    ],
    WalletIntent.search: [
      '',
      'Bitcoin',
      'Tesla',
      'senders',
      'send fees',
      'não enviar',
      'send or receive',
      'How do I receive bitcoin?',
      'send €100?',
      'buy bitcoin',
      'my activity last week',
    ],
  };
  for (final entry in examples.entries) {
    test('home commands resolve to ${entry.key.name}', () {
      for (final text in entry.value) {
        expect(resolveWalletIntent(text), entry.key, reason: text);
      }
    });
  }
}
