// One wallet, one row: the label store can return the same label several
// times (one relay event per publish), and the restore picker listed each
// (founder, 1 December 2026: three identical "Spending Wallet" rows after
// one creation).

import 'package:flutter_test/flutter_test.dart';
import 'package:kute/services/passkey_service.dart';

void main() {
  test('a label published three times is listed once, order kept', () {
    expect(
      PasskeyDiscovery.uniqueLabels(const [
        'Spending Wallet · 1796144089000',
        'Savings · 1796000000000',
        'Spending Wallet · 1796144089000',
        'Spending Wallet · 1796144089000',
      ]),
      ['Spending Wallet · 1796144089000', 'Savings · 1796000000000'],
    );
  });

  test('wallets with the same name but their own time stay separate', () {
    expect(
      PasskeyDiscovery.uniqueLabels(const [
        'Spending Wallet · 1796144089000',
        'Spending Wallet · 1796144999000',
      ]),
      hasLength(2),
    );
  });

  test('nothing listed stays nothing', () {
    expect(PasskeyDiscovery.uniqueLabels(const []), isEmpty);
  });
}
