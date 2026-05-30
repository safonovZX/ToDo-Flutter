import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/user_dashboard/data/models/todo_model.dart';
import 'process_task_card.dart';
class TodoProcessWidget extends StatelessWidget {
  final List<TaskModel> inProgressTasks; // Передаем список задач

  const TodoProcessWidget({super.key, required this.inProgressTasks});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(width: 16),

          Row(
            children: [
              const SizedBox(width: 16),
              const Text('В процессе', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
              const SizedBox(width: 12),
              _buildRedBadge(inProgressTasks.length.toString()),
            ],
          ),
          const SizedBox(height: 16),
          ...inProgressTasks.map((task) => ProcessTaskCard(task: task)).toList(),
        ],
      ),
    );
  }

  Widget _buildRedBadge(String count) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.red.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        count,
        style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 13),
      ),
    );
  }
}