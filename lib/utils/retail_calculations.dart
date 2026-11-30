import 'dart:math' as math;

class RetailCalculations {
  static double discount(double price, double percent) =>
      price * (1 - percent / 100);
  static double doubleDiscount(double price, double first, double second) =>
      discount(discount(price, first), second);
  static double bogo(double first, double second) => math.max(first, second);
  static double remaining(double target, double actual) =>
      math.max(0.0, target - actual);
  static double? ratio(double a, double b) => b > 0 ? a / b : null;
  static double? percent(double a, double b) => b > 0 ? a / b * 100 : null;
  static int? needed(double remaining, double average) =>
      average > 0 ? (remaining / average).ceil() : null;
  static String money(double? n) =>
      n == null ? 'N/A' : '\$${n.toStringAsFixed(2)}';
  static String number(double? n, [String suffix = '']) =>
      n == null ? 'N/A' : '${n.toStringAsFixed(2)}$suffix';
}
