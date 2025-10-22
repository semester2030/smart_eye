class NotificationEntity {
  final String id;
  final String title;
  final String body;
  final DateTime date;
  final bool isRead;

  NotificationEntity({
    required this.id,
    required this.title,
    required this.body,
    required this.date,
    required this.isRead,
  });
} 