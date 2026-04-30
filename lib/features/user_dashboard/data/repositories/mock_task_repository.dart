import '../models/todo_model.dart';

class MockTaskRepository {
  static List<TaskModel> getTasks() {
    return [
      TaskModel(
                  id: '4',
                  title: 'Поплакать в подушку',
                  description: 'Поплакать в подушку после провала на ревью',
                  status: TodoStatus.inProgress,
                  dueDate: DateTime(2024, 7, 20),
                  category: 'Обучение',
                  progress: 0.7,
                ),
                TaskModel(
                  id: '5',
                  title: 'Написать отчет',
                  description: 'Подготовить отчет по проделанной работе за неделю',
                  status: TodoStatus.inProgress,
                  dueDate: DateTime(2024, 7, 18),
                  category: 'Работа',
                  progress: 0.4,
                ),
    ];
  }
}