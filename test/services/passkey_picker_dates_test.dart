// The restore pickers (recover_choice.dart, passkey_found_offer.dart):
// wallets with the same name and creation date also show the time, so
// three "Spending Wallet · Created Dec 1, 2026" rows can be told apart.

import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:kute/services/passkey_service.dart';

void main() {
  final dec1a = DateTime(2026, 12, 1, 16, 42, 5).millisecondsSinceEpoch;
  final dec1b = DateTime(2026, 12, 1, 17, 3, 9).millisecondsSinceEpoch;
  final dec1c = DateTime(2026, 12, 1, 17, 3, 40).millisecondsSinceEpoch;
  final dec2 = DateTime(2026, 12, 2, 9, 0).millisecondsSinceEpoch;

  String label(String name, int ms) =>
      PasskeyService.newWalletLabel(name: name, createdAtMs: ms);

  test('unique name and date: the date alone, as before', () {
    final dates = PasskeyService.creationDatesForPicker([
      label('Spending Wallet', dec1a),
      label('Savings', dec1b),
      label('Spending Wallet', dec2),
      'Default',
    ], locale: 'en');
    expect(dates, ['Dec 1, 2026', 'Dec 1, 2026', 'Dec 2, 2026', '']);
  });

  test('same name and date: the time in the locale format', () {
    final dates = PasskeyService.creationDatesForPicker([
      label('Spending Wallet', dec1a),
      label('Spending Wallet', dec1b),
      label('Savings', dec1c),
    ], locale: 'en');
    expect(dates[0],
        'Dec 1, 2026, ${DateFormat.jm('en_US').format(DateTime(2026, 12, 1, 16, 42))}');
    expect(dates[1],
        'Dec 1, 2026, ${DateFormat.jm('en_US').format(DateTime(2026, 12, 1, 17, 3))}');
    expect(dates[2], 'Dec 1, 2026');
  });

  test('same minute too: the seconds', () {
    final dates = PasskeyService.creationDatesForPicker([
      label('Spending Wallet', dec1b),
      label('Spending Wallet', dec1c),
    ], locale: 'en');
    expect(dates[0], isNot(dates[1]));
    expect(dates[0], contains(':09'));
    expect(dates[1], contains(':40'));
  });

  test('the very same label twice stays identical (nothing to tell apart)',
      () {
    final l = label('Spending Wallet', dec1a);
    final dates =
        PasskeyService.creationDatesForPicker([l, l], locale: 'en');
    expect(dates[0], dates[1]);
  });
}
