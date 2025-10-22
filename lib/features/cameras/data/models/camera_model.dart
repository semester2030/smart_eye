import '../../domain/entities/camera_entity.dart';

/// Camera model for data layer
/// نموذج الكاميرا لطبقة البيانات
class CameraModel {
  final String id;
  final String name;
  final String ipAddress;
  final int port;
  final String username;
  final String? password;
  final String type;
  final String status;
  final String? manufacturer;
  final String? model;
  final String? firmwareVersion;
  final String restaurantId;
  final String branchId;
  final String? location;
  final bool isRecording;
  final bool isOnline;
  final DateTime? lastSeen;
  final String? streamUrl;
  final String? snapshotUrl;
  final Map<String, dynamic>? settings;
  final DateTime createdAt;
  final DateTime? updatedAt;

  CameraModel({
    required this.id,
    required this.name,
    required this.ipAddress,
    required this.port,
    required this.username,
    this.password,
    required this.type,
    required this.status,
    this.manufacturer,
    this.model,
    this.firmwareVersion,
    required this.restaurantId,
    required this.branchId,
    this.location,
    required this.isRecording,
    required this.isOnline,
    this.lastSeen,
    this.streamUrl,
    this.snapshotUrl,
    this.settings,
    required this.createdAt,
    this.updatedAt,
  });

  factory CameraModel.fromJson(Map<String, dynamic> json) {
    return CameraModel(
      id: json['id'] as String,
      name: json['name'] as String,
      ipAddress: json['ipAddress'] as String,
      port: json['port'] as int? ?? 554,
      username: json['username'] as String,
      password: json['password'] as String?,
      type: json['type'] as String,
      status: json['status'] as String,
      manufacturer: json['manufacturer'] as String?,
      model: json['model'] as String?,
      firmwareVersion: json['firmwareVersion'] as String?,
      restaurantId: json['restaurantId'] as String,
      branchId: json['branchId'] as String,
      location: json['location'] as String?,
      isRecording: json['isRecording'] as bool? ?? false,
      isOnline: json['isOnline'] as bool? ?? false,
      lastSeen: json['lastSeen'] != null 
          ? DateTime.parse(json['lastSeen'] as String)
          : null,
      streamUrl: json['streamUrl'] as String?,
      snapshotUrl: json['snapshotUrl'] as String?,
      settings: json['settings'] as Map<String, dynamic>?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'ipAddress': ipAddress,
      'port': port,
      'username': username,
      'password': password,
      'type': type,
      'status': status,
      'manufacturer': manufacturer,
      'model': model,
      'firmwareVersion': firmwareVersion,
      'restaurantId': restaurantId,
      'branchId': branchId,
      'location': location,
      'isRecording': isRecording,
      'isOnline': isOnline,
      'lastSeen': lastSeen?.toIso8601String(),
      'streamUrl': streamUrl,
      'snapshotUrl': snapshotUrl,
      'settings': settings,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  CameraEntity toEntity() {
    return CameraEntity(
      id: id,
      name: name,
      ipAddress: ipAddress,
      port: port,
      username: username,
      password: password,
      type: _stringToCameraType(type),
      status: _stringToCameraStatus(status),
      manufacturer: manufacturer,
      model: model,
      firmwareVersion: firmwareVersion,
      restaurantId: restaurantId,
      branchId: branchId,
      location: location,
      isRecording: isRecording,
      isOnline: isOnline,
      lastSeen: lastSeen,
      streamUrl: streamUrl,
      snapshotUrl: snapshotUrl,
      settings: settings,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  factory CameraModel.fromEntity(CameraEntity entity) {
    return CameraModel(
      id: entity.id,
      name: entity.name,
      ipAddress: entity.ipAddress,
      port: entity.port,
      username: entity.username,
      password: entity.password,
      type: entity.type.name,
      status: entity.status.name,
      manufacturer: entity.manufacturer,
      model: entity.model,
      firmwareVersion: entity.firmwareVersion,
      restaurantId: entity.restaurantId,
      branchId: entity.branchId,
      location: entity.location,
      isRecording: entity.isRecording,
      isOnline: entity.isOnline,
      lastSeen: entity.lastSeen,
      streamUrl: entity.streamUrl,
      snapshotUrl: entity.snapshotUrl,
      settings: entity.settings,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }

  static CameraType _stringToCameraType(String type) {
    switch (type.toLowerCase()) {
      case 'ip':
        return CameraType.ip;
      case 'analog':
        return CameraType.analog;
      case 'ptz':
        return CameraType.ptz;
      case 'dome':
        return CameraType.dome;
      case 'bullet':
        return CameraType.bullet;
      case 'fisheye':
        return CameraType.fisheye;
      default:
        return CameraType.ip;
    }
  }

  static CameraStatus _stringToCameraStatus(String status) {
    switch (status.toLowerCase()) {
      case 'active':
        return CameraStatus.active;
      case 'inactive':
        return CameraStatus.inactive;
      case 'maintenance':
        return CameraStatus.maintenance;
      case 'error':
        return CameraStatus.error;
      default:
        return CameraStatus.inactive;
    }
  }
}

