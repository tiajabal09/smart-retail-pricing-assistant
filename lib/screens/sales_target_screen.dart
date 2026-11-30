import 'package:flutter/material.dart';

import '../widgets/calculator_card.dart';
import '../widgets/result_card.dart';
import '../utils/retail_calculations.dart';

class SalesTargetScreen extends StatelessWidget {
  const SalesTargetScreen({super.key});
  @override
  Widget build(BuildContext context) => ToolPage(
    title: 'Sales Target',
    children: [
      CalculatorCard(
        title: 'Daily target tracker',
        color: Colors.cyanAccent,
        fields: const [
          FieldSpec('Sales target (USD)', positive: true),
          FieldSpec('Actual sales (USD)'),
          FieldSpec('Remaining working hours'),
        ],
        calculate: (v) {
          final r = RetailCalculations.remaining(v[0], v[1]);
          final p = RetailCalculations.percent(v[1], v[0])!;
          return [
            Center(
              child: SizedBox(
                width: 120,
                height: 120,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox.expand(
                      child: CircularProgressIndicator(
                        value: (p / 100).clamp(0.0, 1.0).toDouble(),
                        strokeWidth: 10,
                      ),
                    ),
                    Text('${p.toStringAsFixed(1)}%'),
                  ],
                ),
              ),
            ),
            ResultCard(
              label: 'Remaining sales',
              value: RetailCalculations.money(r),
            ),
            ResultCard(
              label: 'Required sales per hour',
              value: RetailCalculations.money(
                r == 0 ? 0.0 : RetailCalculations.ratio(r, v[2]),
              ),
            ),
            Text(
              r == 0
                  ? 'Target achieved!'
                  : v[2] == 0
                  ? 'No working hours remaining.'
                  : 'Keep tracking your progress.',
            ),
          ];
        },
      ),
    ],
  );
}
