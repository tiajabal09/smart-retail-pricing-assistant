import 'package:flutter/material.dart';

import '../widgets/promotion_builder.dart';
import '../widgets/calculator_card.dart';
import '../widgets/result_card.dart';
import '../utils/retail_calculations.dart';

class PricingScreen extends StatelessWidget {
  const PricingScreen({super.key});
  @override
  Widget build(BuildContext context) => ToolPage(
    title: 'Pricing & Promotions',
    children: [
      const PromotionBuilder(),
      CalculatorCard(
        title: 'Discount',
        color: Colors.pinkAccent,
        fields: const [
          FieldSpec('Original price (USD)'),
          FieldSpec('Discount (%)', max: 100),
        ],
        calculate: (v) {
          final p = RetailCalculations.discount(v[0], v[1]);
          return [
            ResultCard(
              label: 'Final price',
              value: RetailCalculations.money(p),
            ),
            ResultCard(
              label: 'Savings',
              value: RetailCalculations.money(v[0] - p),
            ),
          ];
        },
      ),
      CalculatorCard(
        title: 'Double discount',
        color: Colors.purpleAccent,
        fields: const [
          FieldSpec('Original price (USD)'),
          FieldSpec('First discount (%)', max: 100),
          FieldSpec('Second discount (%)', max: 100),
        ],
        calculate: (v) {
          final p = RetailCalculations.doubleDiscount(v[0], v[1], v[2]);
          return [
            ResultCard(
              label: 'Final price',
              value: RetailCalculations.money(p),
            ),
            ResultCard(
              label: 'Savings',
              value: RetailCalculations.money(v[0] - p),
            ),
          ];
        },
      ),
      CalculatorCard(
        title: 'BOGO — cheaper item free',
        color: Colors.orangeAccent,
        fields: const [
          FieldSpec('First item price'),
          FieldSpec('Second item price'),
        ],
        calculate: (v) {
          final p = RetailCalculations.bogo(v[0], v[1]);
          return [
            ResultCard(
              label: 'Amount payable',
              value: RetailCalculations.money(p),
            ),
            ResultCard(
              label: 'Savings',
              value: RetailCalculations.money(v[0] + v[1] - p),
            ),
          ];
        },
      ),
      CalculatorCard(
        title: 'Compare two discount offers',
        color: Colors.cyanAccent,
        fields: const [
          FieldSpec('Original price'),
          FieldSpec('Offer A (%)', max: 100),
          FieldSpec('Offer B (%)', max: 100),
        ],
        calculate: (v) {
          final a = RetailCalculations.discount(v[0], v[1]);
          final b = RetailCalculations.discount(v[0], v[2]);
          return [
            ResultCard(label: 'Offer A', value: RetailCalculations.money(a)),
            ResultCard(label: 'Offer B', value: RetailCalculations.money(b)),
            ResultCard(
              label: 'Better offer',
              value: a == b
                  ? 'Equal'
                  : a < b
                  ? 'Offer A'
                  : 'Offer B',
            ),
          ];
        },
      ),
    ],
  );
}
