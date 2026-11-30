import 'package:flutter/material.dart';

import '../widgets/action_list.dart';
import '../widgets/calculator_card.dart';
import '../widgets/result_card.dart';
import '../utils/retail_calculations.dart';

class PerformanceScreen extends StatelessWidget {
  const PerformanceScreen({super.key});
  @override
  Widget build(BuildContext context) {
    const names = ['ATV', 'UPT', 'CR', 'ASP'];
    const tips = [
      'Recommend suitable higher-value products.',
      'Suggest complementary items through cross-selling.',
      'Improve customer engagement and product knowledge.',
      'Highlight suitable premium products.',
    ];
    return ToolPage(
      title: 'Performance Analysis',
      children: [
        const ActionList(),
        CalculatorCard(
          title: 'Compare actual KPIs with targets',
          color: Colors.greenAccent,
          fields: [
            for (final n in names) ...[
              FieldSpec('Actual $n', max: n == 'CR' ? 100 : null),
              FieldSpec(
                'Target $n',
                positive: true,
                max: n == 'CR' ? 100 : null,
              ),
            ],
          ],
          calculate: (v) {
            int met = 0;
            final results = <Widget>[];
            for (int i = 0; i < names.length; i++) {
              final actual = v[i * 2], target = v[i * 2 + 1];
              final ok = actual >= target;
              if (ok) met++;
              results.add(
                ResultCard(
                  label: '${names[i]} • ${ok ? 'Target met' : 'Below target'}',
                  value: RetailCalculations.number(
                    RetailCalculations.percent(actual, target),
                    '% of target',
                  ),
                  color: ok ? Colors.greenAccent : Colors.redAccent,
                ),
              );
              results.add(
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Text(ok ? 'Maintain performance.' : tips[i]),
                ),
              );
            }
            return [
              ResultCard(label: 'KPI targets achieved', value: '$met / 4'),
              ...results,
            ];
          },
        ),
      ],
    );
  }
}
