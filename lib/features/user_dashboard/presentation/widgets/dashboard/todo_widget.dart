import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/user_dashboard/data/models/todo_model.dart'; 

class TodoList extends StatelessWidget {
  const TodoList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              const Text('Нужно сделать', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
              const SizedBox(width: 8),
              _buildBadge('1'), 
            ],
          ),
        ),

        SizedBox(
          height: 160,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.only(left: 16),
            children: [
              TaskCard(
                task: TaskModel(
                  id: '1',
                  title: 'Учим архитектуру',
                  description: 'Разобраться с передачей моделей',
                  status: TodoStatus.pending,
                  dueDate: DateTime(2024, 7, 15),
                  category: 'Обучение',
                ),
              ),
              TaskCard(
                task: TaskModel(
                  id: '2',
                  title: 'Flutter 3.0',
                  description: 'Разобраться с новыми фичами Flutter 3.0',
                  status: TodoStatus.pending,
                  dueDate: DateTime(2025, 05, 14),
                  category: 'Обучение',
                ),
              ),
              TaskCard(
                task: TaskModel(
                  id: '3',
                  title: '@cultuc',
                  description: 't.me/cultuc',
                  status: TodoStatus.pending,
                  dueDate: DateTime(2025, 05, 14),
                  category: 'Соц. сети',
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBadge(String count) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(12)),
      child: Text(count, style: const TextStyle(fontSize: 12)),
    );
  }
}

class TaskCard extends StatelessWidget {
  final TaskModel task; 

  const TaskCard({super.key, required this.task});

  @override
  Widget build(BuildContext context) { 
    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF2F2F2),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(task.category, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          const SizedBox(height: 8),
          Text(
            task.title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const Spacer(),
          Row(
            children: [
              const CircleAvatar(radius: 4, backgroundColor: Colors.green),
              const SizedBox(width: 4),
              Text(
                "${task.dueDate.day}.${task.dueDate.month}.${task.dueDate.year}",
                style: const TextStyle(fontSize: 10, color: Colors.grey),
              )
            ],
          ),
        ],
      ),
    );
  }
}