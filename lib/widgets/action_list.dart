import 'package:flutter/material.dart';

class ActionList extends StatefulWidget {
  const ActionList({super.key});
  @override
  State<ActionList> createState() => _ActionListState();
}

class _ActionListState extends State<ActionList> {
  final List<String> tasks = [
    'Review daily target',
    'Brief team on cross-selling',
  ];
  final controller = TextEditingController();
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const Text(
            'Shift action plan',
            style: TextStyle(fontSize: 21, color: Colors.greenAccent),
          ),
          TextField(
            controller: controller,
            decoration: const InputDecoration(labelText: 'New action'),
          ),
          ElevatedButton(
            onPressed: () {
              if (controller.text.trim().isNotEmpty)
                setState(() {
                  tasks.add(controller.text.trim());
                  controller.clear();
                });
            },
            child: const Text('Add action'),
          ),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: tasks.length,
            itemBuilder: (context, index) => ListTile(
              title: Text(tasks[index]),
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline),
                onPressed: () {
                  setState(() {
                    tasks.removeAt(index);
                  });
                },
              ),
            ),
          ),
          const Text('Actions reset when this page closes.'),
        ],
      ),
    ),
  );
}
