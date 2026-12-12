// The sign on an activity row's amount: "+" on money in, none on money
// out (the plain amount), "−" only on a settled loss.
import 'package:flutter_test/flutter_test.dart';
import 'package:kute/screens/shared/transactions_builder.dart';

void main() {
  test('money in carries a plus', () {
    expect(activityAmountSigned('₿104,899', ActivityFlow.moneyIn),
        '+₿104,899');
    expect(activityAmountSigned('+ ₿2', ActivityFlow.moneyIn), '+₿2');
  });

  test('a spend carries no sign, whatever the formatter wrote', () {
    expect(activityAmountSigned('₿628,371', ActivityFlow.moneyOut),
        '₿628,371');
    expect(activityAmountSigned('−₿628,371', ActivityFlow.moneyOut),
        '₿628,371');
    expect(activityAmountSigned(r'-$12.00', ActivityFlow.moneyOut),
        r'$12.00');
  });

  test('a settled loss keeps its minus', () {
    expect(
        activityAmountSigned(r'$3.21', ActivityFlow.moneyOut,
            settledLoss: true),
        r'−$3.21');
  });

  test('a neutral row is the plain amount', () {
    expect(activityAmountSigned(r'+$5.00', ActivityFlow.neutral), r'$5.00');
  });
}
