import 'package:flutter/material.dart';

class ResultCard extends StatelessWidget {
  final String label, value;
  final Color color;
  const ResultCard({
    super.key,
    required this.label,
    required this.value,
    this.color = Colors.teal,
  });
  @override
  Widget build(BuildContext context) => Card(
    color: color.withAlpha(40),
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    ),
  );
}
