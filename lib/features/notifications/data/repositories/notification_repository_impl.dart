import '../../domain/entities/notification_entity.dart';
import '../../domain/repositories/notification_repository.dart';
import '../datasources/notification_data_source.dart';
import '../models/notification_model.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  final NotificationDataSource dataSource;

  NotificationRepositoryImpl(this.dataSource);

  @override
  Future<List<NotificationEntity>> getNotifications() async {
    final models = await dataSource.fetchNotifications();
    return models.map((model) => _mapModelToEntity(model)).toList();
  }

  @override
  Future<void> markAsRead(String notificationId) async {
    await dataSource.markAsRead(notificationId);
  }

  NotificationEntity _mapModelToEntity(NotificationModel model) {
    return NotificationEntity(
      id: model.id,
      title: model.title,
      body: model.body,
      date: model.date,
      isRead: model.isRead,
    );
  }
} 