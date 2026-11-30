import 'package:flutter/material.dart';

class FieldSpec {
  final String label;
  final double? max;
  final bool integer, positive;
  const FieldSpec(
    this.label, {
    this.max,
    this.integer = false,
    this.positive = false,
  });
}

class CalculatorCard extends StatefulWidget {
  final String title;
  final Color color;
  final List<FieldSpec> fields;
  final List<Widget> Function(List<double>) calculate;
  const CalculatorCard({
    super.key,
    required this.title,
    required this.color,
    required this.fields,
    required this.calculate,
  });
  @override
  State<CalculatorCard> createState() => _CalculatorCardState();
}

class _CalculatorCardState extends State<CalculatorCard> {
  String error = '';
  late final controllers = widget.fields
      .map((_) => TextEditingController())
      .toList();
  List<double>? values;
  @override
  void dispose() {
    for (final c in controllers) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            widget.title,
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
              color: widget.color,
            ),
          ),
          const SizedBox(height: 12),
          for (int i = 0; i < widget.fields.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: TextField(
                controller: controllers[i],
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: widget.fields[i].label,
                  border: const OutlineInputBorder(),
                ),
                onChanged: (_) {
                  if (values != null) setState(() => values = null);
                },
              ),
            ),
          ElevatedButton(
            onPressed: () {
              try {
                List<double> numbers = [];
                for (int i = 0; i < controllers.length; i++) {
                  double n = double.parse(controllers[i].text.trim());
                  FieldSpec f = widget.fields[i];
                  if (!n.isFinite ||
                      n < 0 ||
                      n > 1000000000 ||
                      (f.positive && n == 0) ||
                      (f.max != null && n > f.max!) ||
                      (f.integer && n != n.truncateToDouble())) {
                    throw FormatException('Check ${f.label}');
                  }
                  numbers.add(n);
                }
                setState(() {
                  values = numbers;
                  error = '';
                });
              } catch (e) {
                setState(() {
                  values = null;
                  error = 'Enter valid numbers in every field.';
                });
              }
            },
            child: const Text('Calculate'),
          ),
          TextButton(
            onPressed: () {
              for (final c in controllers) {
                c.clear();
              }
              setState(() {
                values = null;
                error = '';
              });
            },
            child: const Text('Reset'),
          ),
          if (error.isNotEmpty)
            Text(error, style: const TextStyle(color: Colors.redAccent)),
          if (values != null) ...widget.calculate(values!),
        ],
      ),
    ),
  );
}

class ToolPage extends StatelessWidget {
  final String title;
  final List<Widget> children;
  const ToolPage({super.key, required this.title, required this.children});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(title)),
    body: ListView(padding: const EdgeInsets.all(16), children: children),
  );
}
