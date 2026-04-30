class ActionItemModel {
  final String userName;
  final String role; 
  final String taskTitle;
  final int progress; 
  final String timeAgo; 
  final String userAvatar;
  final bool isActive; 

  ActionItemModel({
    required this.userName,
    required this.role,
    required this.taskTitle,
    required this.progress,
    required this.timeAgo,
    required this.userAvatar,
    this.isActive = true,
  });
}