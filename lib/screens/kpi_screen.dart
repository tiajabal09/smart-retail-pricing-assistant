import 'package:flutter/material.dart';

import '../widgets/calculator_card.dart';
import '../widgets/result_card.dart';
import '../utils/retail_calculations.dart';

class KpiScreen extends StatelessWidget {
  const KpiScreen({super.key});
  @override
  Widget build(BuildContext context) => ToolPage(
    title: 'KPI Dashboard',
    children: [
      CalculatorCard(
        title: 'Daily store performance',
        color: Colors.purpleAccent,
        fields: const [
          FieldSpec('Net sales (USD)'),
          FieldSpec('Transactions', integer: true),
          FieldSpec('Units sold', integer: true),
          FieldSpec('Visitors', integer: true),
        ],
        calculate: (v) {
          if (v[1] > v[3] ||
              v[2] < v[1] ||
              (v[1] == 0 && (v[0] > 0 || v[2] > 0)))
            return [
              const Text(
                'Check inputs: assumes one purchasing visitor per transaction and at least one unit per transaction.',
              ),
            ];
          return [
            ResultCard(
              label: 'ATV • Average transaction value',
              value: RetailCalculations.money(
                RetailCalculations.ratio(v[0], v[1]),
              ),
              color: Colors.purpleAccent,
            ),
            ResultCard(
              label: 'UPT • Units per transaction',
              value: RetailCalculations.number(
                RetailCalculations.ratio(v[2], v[1]),
              ),
              color: Colors.pinkAccent,
            ),
            ResultCard(
              label: 'CR • Conversion rate',
              value: RetailCalculations.number(
                RetailCalculations.percent(v[1], v[3]),
                '%',
              ),
              color: Colors.cyanAccent,
            ),
            ResultCard(
              label: 'ASP • Average selling price',
              value: RetailCalculations.money(
                RetailCalculations.ratio(v[0], v[2]),
              ),
              color: Colors.orangeAccent,
            ),
          ];
        },
      ),
      const Text(
        'N/A means the denominator is zero. Use figures from the same reporting period.',
      ),
    ],
  );
}
