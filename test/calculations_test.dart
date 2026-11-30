import 'package:flutter_test/flutter_test.dart';

import '../lib/utils/retail_calculations.dart';

void main() {
  test('Retail formulas', () {
    expect(RetailCalculations.discount(120, 20), 96);
    expect(RetailCalculations.doubleDiscount(100, 20, 10), 72);
    expect(RetailCalculations.bogo(60, 40), 60);
    expect(RetailCalculations.remaining(1000, 800), 200);
    expect(RetailCalculations.ratio(1200, 20), 60);
    expect(RetailCalculations.ratio(50, 20), 2.5);
    expect(RetailCalculations.percent(20, 200), 10);
    expect(RetailCalculations.ratio(1200, 50), 24);
    expect(RetailCalculations.ratio(1, 0), isNull);
    expect(RetailCalculations.needed(101, 50), 3);
  });
}
