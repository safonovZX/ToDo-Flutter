import 'package:flutter_application_1/features/user_dashboard/data/models/todo_model.dart';

class TaskRepository {
  Future<List<TaskModel>> fetchTasks() async {

    await Future.delayed(Duration(seconds: 1));
    return [
      TaskModel(
        id: '1',
        title: 'Пройти стажировку в Google',
        description: 'Необходимо пройти стажировку в Google',
        dueDate: DateTime(2029, 7, 17),
        status: TodoStatus.pending,
        category: 'Карьера',
      ),
      TaskModel(
        id: '2',
        title: 'Научиться работать на 123Flutter',
        description: 'Необходимо освоить работу на 123Flutter',
        dueDate: DateTime(2010, 5, 14),
        status: TodoStatus.pending,
        category: 'Обучение',
      ),
    ];
  }
}