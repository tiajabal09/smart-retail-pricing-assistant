import 'package:flutter/material.dart';

import '../widgets/calculator_card.dart';
import '../widgets/result_card.dart';
import '../utils/retail_calculations.dart';

class SalesPlannerScreen extends StatelessWidget {
  const SalesPlannerScreen({super.key});
  @override
  Widget build(BuildContext context) => ToolPage(
    title: 'Smart Sales Planner',
    children: [
      CalculatorCard(
        title: 'Plan your remaining sales',
        color: Colors.orangeAccent,
        fields: const [
          FieldSpec('Remaining sales (USD)'),
          FieldSpec('Expected ATV (USD)', positive: true),
          FieldSpec('Expected ASP (USD)', positive: true),
        ],
        calculate: (v) => [
          ResultCard(
            label: 'Estimated transactions needed',
            value: '${RetailCalculations.needed(v[0], v[1])}',
          ),
          ResultCard(
            label: 'Estimated units needed',
            value: '${RetailCalculations.needed(v[0], v[2])}',
          ),
          const Text(
            'Estimates assume your average selling values stay constant. Results are rounded up.',
          ),
        ],
      ),
    ],
  );
}
