import 'package:flutter/material.dart';
import '../widgets/shared/header.dart';
import '../widgets/tasks/category_card.dart';
import '../../data/repositories/mock_category_repository.dart';

class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
     return Column(
        children: [
          const TasksHeader(),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                TaskCategoryCard(category: MockCategoryRepository.getCategories()[0]),
                TaskCategoryCard(category: MockCategoryRepository.getCategories()[1]),
                TaskCategoryCard(category: MockCategoryRepository.getCategories()[2]),
              ],
            ),
          ),
        ],
      );
  }
}