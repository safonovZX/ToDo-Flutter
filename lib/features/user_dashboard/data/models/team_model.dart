import '../models/action_item_model.dart';

class MockTeamRepository {
  static List<ActionItemModel> getTeamMembers() {
    return [
      ActionItemModel(
        userName: "Арсений Иванченко",
        role: "Личные задачи",
        taskTitle: "Материал для блога",
        progress: 45,
        timeAgo: "2 дня назад",
        userAvatar: "https://i.pravatar.cc/150?u=1",
        isActive: true,
      ),
      ActionItemModel(
        userName: "Арсений Иванченко",
        role: "Личные задачи",
        taskTitle: "Материал для блога",
        progress: 45,
        timeAgo: "2 дня назад",
        userAvatar: "https://i.pravatar.cc/150?u=2",
        isActive: false,
      ),
    ];
  }
}