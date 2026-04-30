import '../models/action_item_model.dart';

class MockCalendarRepository {
  static List<ActionItemModel> getEvents() {
    return [
      ActionItemModel(
        userName: "Арсений Иванченко",
        role: "События",
        taskTitle: "Материал для блога",
        progress: 45,
        timeAgo: "10:00 - 12:00",
        userAvatar: "https://i.pravatar.cc/150?u=9",
        isActive: true,
      ),
      ActionItemModel(
        userName: "Арсений Иванченко",
        role: "Мероприятия",
        taskTitle: "Съемка видео",
        progress: 80,
        timeAgo: "14:00 - 15:30",
        userAvatar: "https://i.pravatar.cc/150?u=10",
        isActive: true,
      ),
    ];
  }
}