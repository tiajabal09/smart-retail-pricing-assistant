import 'package:flutter_test/flutter_test.dart';

import '../lib/main.dart';

void main() {
  testWidgets('Home opens', (tester) async {
    await tester.pumpWidget(const RetailWise());
    expect(find.text('RETAILWISE'), findsOneWidget);
    await tester.tap(find.text('Pricing & Promotions'));
    await tester.pumpAndSettle();
    expect(find.text('Quick promotion builder'), findsOneWidget);
  });
}
