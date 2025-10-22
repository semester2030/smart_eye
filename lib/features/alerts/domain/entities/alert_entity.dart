import 'package:equatable/equatable.dart';

/// Alert Entity
/// كيان التنبيه - يمثل تنبيه من نظام المراقبة
class AlertEntity extends Equatable {
  final String id;
  final String cameraId;
  final String cameraName;
  final String restaurantId;
  final String branchId;
  final AlertType type;
  final AlertSeverity severity;
  final String message;
  final String? description;
  final String? snapshotUrl;
  final bool isBlurred; // هل الصورة مطمّسة؟
  final DateTime timestamp;
  final bool isRead;
  final bool isHandled;
  final String? handledBy;
  final DateTime? handledAt;
  final Map<String, dynamic>? metadata;

  const AlertEntity({
    required this.id,
    required this.cameraId,
    required this.cameraName,
    required this.restaurantId,
    required this.branchId,
    required this.type,
    required this.severity,
    required this.message,
    this.description,
    this.snapshotUrl,
    this.isBlurred = true,
    required this.timestamp,
    this.isRead = false,
    this.isHandled = false,
    this.handledBy,
    this.handledAt,
    this.metadata,
  });

  @override
  List<Object?> get props => [
        id,
        cameraId,
        cameraName,
        restaurantId,
        branchId,
        type,
        severity,
        message,
        description,
        snapshotUrl,
        isBlurred,
        timestamp,
        isRead,
        isHandled,
        handledBy,
        handledAt,
        metadata,
      ];

  AlertEntity copyWith({
    String? id,
    String? cameraId,
    String? cameraName,
    String? restaurantId,
    String? branchId,
    AlertType? type,
    AlertSeverity? severity,
    String? message,
    String? description,
    String? snapshotUrl,
    bool? isBlurred,
    DateTime? timestamp,
    bool? isRead,
    bool? isHandled,
    String? handledBy,
    DateTime? handledAt,
    Map<String, dynamic>? metadata,
  }) {
    return AlertEntity(
      id: id ?? this.id,
      cameraId: cameraId ?? this.cameraId,
      cameraName: cameraName ?? this.cameraName,
      restaurantId: restaurantId ?? this.restaurantId,
      branchId: branchId ?? this.branchId,
      type: type ?? this.type,
      severity: severity ?? this.severity,
      message: message ?? this.message,
      description: description ?? this.description,
      snapshotUrl: snapshotUrl ?? this.snapshotUrl,
      isBlurred: isBlurred ?? this.isBlurred,
      timestamp: timestamp ?? this.timestamp,
      isRead: isRead ?? this.isRead,
      isHandled: isHandled ?? this.isHandled,
      handledBy: handledBy ?? this.handledBy,
      handledAt: handledAt ?? this.handledAt,
      metadata: metadata ?? this.metadata,
    );
  }
}

/// Alert Type
/// نوع التنبيه
enum AlertType {
  ppeMissing, // معدات وقاية مفقودة
  queueThreshold, // تجاوز حد الطابور
  hygiene, // نظافة
  safety, // سلامة
  unauthorized, // دخول غير مصرح
  other, // أخرى
}

/// Alert Severity
/// مستوى خطورة التنبيه
enum AlertSeverity {
  low, // منخفض (أزرق)
  medium, // متوسط (أصفر/برتقالي)
  high, // عالي (أحمر)
  critical, // حرج (أحمر غامق)
}

