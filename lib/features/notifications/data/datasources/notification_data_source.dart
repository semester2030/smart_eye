import '../models/notification_model.dart';

abstract class NotificationDataSource {
  Future<List<NotificationModel>> fetchNotifications();
  Future<void> markAsRead(String notificationId);
} 