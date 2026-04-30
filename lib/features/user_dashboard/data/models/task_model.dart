import 'package:flutter/material.dart';

class TaskCategoryModel {
  final String title;
  final int totalTasks;
  final int completedTasks;
  final Color color;
  final String illustration;
  final List<String> teamAvatars;

  TaskCategoryModel({
    required this.title,
    required this.totalTasks,
    required this.completedTasks,
    required this.color,
    required this.illustration,
    required this.teamAvatars,
  });

  int get percent => totalTasks > 0 
      ? ((completedTasks / totalTasks) * 100).round() 
      : 0;
}