import '../../domain/entities/alert_entity.dart';

/// Alert Model
/// نموذج التنبيه - للتحويل من/إلى JSON
class AlertModel extends AlertEntity {
  const AlertModel({
    required super.id,
    required super.cameraId,
    required super.cameraName,
    required super.restaurantId,
    required super.branchId,
    required super.type,
    required super.severity,
    required super.message,
    super.description,
    super.snapshotUrl,
    super.isBlurred,
    required super.timestamp,
    super.isRead,
    super.isHandled,
    super.handledBy,
    super.handledAt,
    super.metadata,
  });

  factory AlertModel.fromJson(Map<String, dynamic> json) {
    return AlertModel(
      id: json['id'] as String,
      cameraId: json['cameraId'] as String,
      cameraName: json['cameraName'] as String,
      restaurantId: json['restaurantId'] as String,
      branchId: json['branchId'] as String,
      type: _parseAlertType(json['type'] as String),
      severity: _parseAlertSeverity(json['severity'] as String),
      message: json['message'] as String,
      description: json['description'] as String?,
      snapshotUrl: json['snapshotUrl'] as String?,
      isBlurred: json['isBlurred'] as bool? ?? true,
      timestamp: DateTime.parse(json['timestamp'] as String),
      isRead: json['isRead'] as bool? ?? false,
      isHandled: json['isHandled'] as bool? ?? false,
      handledBy: json['handledBy'] as String?,
      handledAt: json['handledAt'] != null
          ? DateTime.parse(json['handledAt'] as String)
          : null,
      metadata: json['metadata'] as Map<String, dynamic>?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'cameraId': cameraId,
      'cameraName': cameraName,
      'restaurantId': restaurantId,
      'branchId': branchId,
      'type': _alertTypeToString(type),
      'severity': _alertSeverityToString(severity),
      'message': message,
      'description': description,
      'snapshotUrl': snapshotUrl,
      'isBlurred': isBlurred,
      'timestamp': timestamp.toIso8601String(),
      'isRead': isRead,
      'isHandled': isHandled,
      'handledBy': handledBy,
      'handledAt': handledAt?.toIso8601String(),
      'metadata': metadata,
    };
  }

  factory AlertModel.fromEntity(AlertEntity entity) {
    return AlertModel(
      id: entity.id,
      cameraId: entity.cameraId,
      cameraName: entity.cameraName,
      restaurantId: entity.restaurantId,
      branchId: entity.branchId,
      type: entity.type,
      severity: entity.severity,
      message: entity.message,
      description: entity.description,
      snapshotUrl: entity.snapshotUrl,
      isBlurred: entity.isBlurred,
      timestamp: entity.timestamp,
      isRead: entity.isRead,
      isHandled: entity.isHandled,
      handledBy: entity.handledBy,
      handledAt: entity.handledAt,
      metadata: entity.metadata,
    );
  }

  static AlertType _parseAlertType(String value) {
    switch (value) {
      case 'ppeMissing':
        return AlertType.ppeMissing;
      case 'queueThreshold':
        return AlertType.queueThreshold;
      case 'hygiene':
        return AlertType.hygiene;
      case 'safety':
        return AlertType.safety;
      case 'unauthorized':
        return AlertType.unauthorized;
      default:
        return AlertType.other;
    }
  }

  static String _alertTypeToString(AlertType type) {
    return type.toString().split('.').last;
  }

  static AlertSeverity _parseAlertSeverity(String value) {
    switch (value) {
      case 'low':
        return AlertSeverity.low;
      case 'medium':
        return AlertSeverity.medium;
      case 'high':
        return AlertSeverity.high;
      case 'critical':
        return AlertSeverity.critical;
      default:
        return AlertSeverity.medium;
    }
  }

  static String _alertSeverityToString(AlertSeverity severity) {
    return severity.toString().split('.').last;
  }
}

