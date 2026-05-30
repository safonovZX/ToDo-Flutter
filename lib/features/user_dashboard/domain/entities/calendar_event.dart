class CalendarEvent {
  final String title;
  final String time;
  final String category;
  final int progress;
  final String userAvatar;
  final String userName;

  const CalendarEvent({
    required this.title,
    required this.time,
    required this.category,
    required this.progress,
    required this.userAvatar,
    required this.userName,
  });
}