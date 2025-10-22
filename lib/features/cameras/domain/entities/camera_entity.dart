import 'package:equatable/equatable.dart';

/// Camera entity representing a physical camera device
/// كيان الكاميرا يمثل جهاز كاميرا فعلي
class CameraEntity extends Equatable {
  final String id;
  final String name;
  final String ipAddress;
  final int port;
  final String username;
  final String? password;
  final CameraType type;
  final CameraStatus status;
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

  const CameraEntity({
    required this.id,
    required this.name,
    required this.ipAddress,
    this.port = 554,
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
    this.isRecording = false,
    this.isOnline = false,
    this.lastSeen,
    this.streamUrl,
    this.snapshotUrl,
    this.settings,
    required this.createdAt,
    this.updatedAt,
  });

  /// Create a copy with updated fields
  /// إنشاء نسخة مع تحديث الحقول
  CameraEntity copyWith({
    String? id,
    String? name,
    String? ipAddress,
    int? port,
    String? username,
    String? password,
    CameraType? type,
    CameraStatus? status,
    String? manufacturer,
    String? model,
    String? firmwareVersion,
    String? restaurantId,
    String? branchId,
    String? location,
    bool? isRecording,
    bool? isOnline,
    DateTime? lastSeen,
    String? streamUrl,
    String? snapshotUrl,
    Map<String, dynamic>? settings,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return CameraEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      ipAddress: ipAddress ?? this.ipAddress,
      port: port ?? this.port,
      username: username ?? this.username,
      password: password ?? this.password,
      type: type ?? this.type,
      status: status ?? this.status,
      manufacturer: manufacturer ?? this.manufacturer,
      model: model ?? this.model,
      firmwareVersion: firmwareVersion ?? this.firmwareVersion,
      restaurantId: restaurantId ?? this.restaurantId,
      branchId: branchId ?? this.branchId,
      location: location ?? this.location,
      isRecording: isRecording ?? this.isRecording,
      isOnline: isOnline ?? this.isOnline,
      lastSeen: lastSeen ?? this.lastSeen,
      streamUrl: streamUrl ?? this.streamUrl,
      snapshotUrl: snapshotUrl ?? this.snapshotUrl,
      settings: settings ?? this.settings,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        ipAddress,
        port,
        username,
        password,
        type,
        status,
        manufacturer,
        model,
        firmwareVersion,
        restaurantId,
        branchId,
        location,
        isRecording,
        isOnline,
        lastSeen,
        streamUrl,
        snapshotUrl,
        settings,
        createdAt,
        updatedAt,
      ];
}

/// Camera type enumeration
/// تعداد نوع الكاميرا
enum CameraType {
  ip,
  analog,
  ptz,
  dome,
  bullet,
  fisheye,
}

/// Camera status enumeration
/// تعداد حالة الكاميرا
enum CameraStatus {
  active,
  inactive,
  maintenance,
  error,
}

