import '../../domain/entities/calendar_event.dart';
import '../../domain/repositories/calendar_repository.dart';

class MockCalendarRepository implements CalendarRepository {
  @override
  Future<List<CalendarEvent>> getEvents() async {
    await Future.delayed(const Duration(seconds: 1)); // Simulate network delay

    return [
      CalendarEvent(
        title: "Материал для блога",
        time: "10:00 - 12:00",
        category: "События",
        progress: 45,
        userAvatar: "https://i.pravatar.cc/150?u=9",
        userName: "Арсений Иванченко",
      ),
      CalendarEvent(
        title: "Съемка видео",
        time: "14:00 - 15:30",
        category: "Мероприятия",
        progress: 80,
        userAvatar: "https://i.pravatar.cc/150?u=10",
        userName: "Арсений Иванченко",
      ),
    ];
  }
}