import 'package:flutter/material.dart';
import '../models/task_model.dart';

class MockCategoryRepository {
  static List<TaskCategoryModel> getCategories() {
    return [
      TaskCategoryModel(
        title: 'Запуск проекта',
        totalTasks: 13,
        completedTasks: 13,
        color: const Color(0xFF66D172),
        illustration: 'assets/images/launch.png',
        teamAvatars: ['url1', 'url2'],
      ),
      TaskCategoryModel(
        title: 'Команда',
        totalTasks: 8,
        completedTasks: 2,
        color: const Color(0xFF1E2140),
        illustration: 'assets/images/team.png',
        teamAvatars: ['url1', 'url2', 'url3', 'url4'],
      ),
      TaskCategoryModel(
        title: 'Ведение блога',
        totalTasks: 7,
        completedTasks: 4,
        color: const Color(0xFF9136F1),
        illustration: 'assets/images/blog.png',
        teamAvatars: ['url1', 'url2', 'url3'],
      ),
    ];
  }
}