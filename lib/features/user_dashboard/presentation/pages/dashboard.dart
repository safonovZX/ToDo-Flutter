import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/user_dashboard/data/repositories/mock_task_repository.dart';
import 'package:flutter_application_1/features/user_dashboard/data/models/todo_model.dart';
import '../widgets/shared/custom_bottom_nav.dart';
import 'main_dashboard_content.dart';
import 'tasks.dart';

import 'team.dart';
import 'calendar_screen.dart';
import 'profile.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();

}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;

  @override
Widget build(BuildContext context) {
  final tasks = MockTaskRepository.getTasks();
  final inProgressTasks = tasks.where((t) => t.status == TodoStatus.inProgress).toList();

  return Scaffold(
    backgroundColor: Colors.white,
    body: Stack(
      children: [
        SafeArea(
          child: IndexedStack(
            index: _currentIndex,
            children: [
                _buildPageWrapper(MainDashboardContent(inProgressTasks: inProgressTasks)), 
                _buildPageWrapper(const TasksScreen()),                                                                
                _buildPageWrapper(const TeamScreen()), 
                _buildPageWrapper(const CalendarScreen()),            
                _buildPageWrapper(const ProfileScreen()),            

            ],
          ),
        ),

        Positioned(
          left: 20,
          right: 20,
          bottom: 20,
          child: CustomBottomNav(
            currentIndex: _currentIndex,
            onTap: (index) {
              setState(() => _currentIndex = index);
            },
          ),
        ),
      ],
    ),
  );
}

Widget _buildPageWrapper(Widget child) {
  return SingleChildScrollView(
    padding: const EdgeInsets.only(bottom: 120), 
    child: child,
  );
}
}