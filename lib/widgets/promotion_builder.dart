import 'package:flutter/material.dart';

import 'result_card.dart';
import '../utils/retail_calculations.dart';

class PromotionBuilder extends StatefulWidget {
  const PromotionBuilder({super.key});
  @override
  State<PromotionBuilder> createState() => _PromotionBuilderState();
}

class _PromotionBuilderState extends State<PromotionBuilder> {
  String price = '';
  int discount = 20, quantity = 1;
  bool printing = false;
  @override
  Widget build(BuildContext context) {
    double? amount = double.tryParse(price);
    bool valid =
        amount != null &&
        amount.isFinite &&
        amount >= 0 &&
        amount <= 1000000000;
    double total = valid
        ? RetailCalculations.discount(amount!, discount.toDouble()) * quantity +
              (printing ? 5 : 0)
        : 0;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              'Quick promotion builder',
              style: TextStyle(fontSize: 21, color: Colors.cyanAccent),
            ),
            TextField(
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(labelText: 'Unit price (USD)'),
              onChanged: (v) {
                setState(() {
                  price = v;
                });
              },
            ),
            DropdownButton<int>(
              value: discount,
              isExpanded: true,
              items: [
                for (int d in [0, 10, 20, 30, 50])
                  DropdownMenuItem(value: d, child: Text('$d% discount')),
              ],
              onChanged: (v) {
                if (v != null)
                  setState(() {
                    discount = v;
                  });
              },
            ),
            RadioListTile<int>(
              title: const Text('One item'),
              value: 1,
              groupValue: quantity,
              onChanged: (v) {
                setState(() {
                  quantity = v!;
                });
              },
            ),
            RadioListTile<int>(
              title: const Text('Two items'),
              value: 2,
              groupValue: quantity,
              onChanged: (v) {
                setState(() {
                  quantity = v!;
                });
              },
            ),
            CheckboxListTile(
              title: const Text('Add printing (USD 5 per order)'),
              value: printing,
              onChanged: (v) {
                setState(() {
                  printing = v ?? false;
                });
              },
            ),
            ResultCard(
              label: 'Estimated total',
              value: valid
                  ? RetailCalculations.money(total)
                  : 'Enter a valid price',
            ),
            const Text('Illustrative rates, not official store prices.'),
          ],
        ),
      ),
    );
  }
}
