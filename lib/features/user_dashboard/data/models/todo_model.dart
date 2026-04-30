enum TodoStatus { pending, inProgress, done }

class TaskModel {
  final String id;
  final String title;
  final String description;
  final DateTime dueDate;
  final String category;
  final TodoStatus status;
  final double progress;

  TaskModel({
    required this.id,
    required this.title,
    required this.description,
    required this.dueDate,
    required this.status,
    required this.category,
    this.progress = 0.0,
  });
}