import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/user_dashboard/data/models/todo_model.dart';
import 'package:flutter_application_1/features/user_dashboard/presentation/widgets/dashboard/todo_process_widget.dart';
import '../widgets/dashboard/db_header.dart';
import '../widgets/dashboard/info_widget.dart';
import '../widgets/dashboard/todo_widget.dart';


class MainDashboardContent extends StatelessWidget {
  final List<TaskModel> inProgressTasks;
  const MainDashboardContent({super.key, required this.inProgressTasks});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const DBHeader(),
        const InfoWidget(),
        const SizedBox(height: 24),
        const TodoList(),
        const SizedBox(height: 32),
        TodoProcessWidget(inProgressTasks: inProgressTasks),
      ],
    );
  }
}