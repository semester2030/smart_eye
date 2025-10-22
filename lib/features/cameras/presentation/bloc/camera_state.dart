import 'package:equatable/equatable.dart';
import '../../domain/entities/camera_entity.dart';

/// Camera states
/// حالات الكاميرات
abstract class CameraState extends Equatable {
  const CameraState();

  @override
  List<Object?> get props => [];
}

/// Initial state
/// الحالة الأولية
class CameraInitial extends CameraState {
  const CameraInitial();
}

/// Loading state
/// حالة التحميل
class CameraLoading extends CameraState {
  const CameraLoading();
}

/// Cameras loaded state
/// حالة تحميل الكاميرات بنجاح
class CamerasLoaded extends CameraState {
  final List<CameraEntity> cameras;

  const CamerasLoaded(this.cameras);

  @override
  List<Object?> get props => [cameras];
}

/// Camera added state
/// حالة إضافة كاميرا بنجاح
class CameraAdded extends CameraState {
  final CameraEntity camera;

  const CameraAdded(this.camera);

  @override
  List<Object?> get props => [camera];
}

/// Camera updated state
/// حالة تحديث كاميرا بنجاح
class CameraUpdated extends CameraState {
  final CameraEntity camera;

  const CameraUpdated(this.camera);

  @override
  List<Object?> get props => [camera];
}

/// Camera deleted state
/// حالة حذف كاميرا بنجاح
class CameraDeleted extends CameraState {
  final String cameraId;

  const CameraDeleted(this.cameraId);

  @override
  List<Object?> get props => [cameraId];
}

/// Cameras discovered state
/// حالة اكتشاف الكاميرات
class CamerasDiscovered extends CameraState {
  final List<CameraEntity> discoveredCameras;

  const CamerasDiscovered(this.discoveredCameras);

  @override
  List<Object?> get props => [discoveredCameras];
}

/// Camera connection test state
/// حالة اختبار اتصال الكاميرا
class CameraConnectionTested extends CameraState {
  final bool isConnected;
  final String? message;

  const CameraConnectionTested({
    required this.isConnected,
    this.message,
  });

  @override
  List<Object?> get props => [isConnected, message];
}

/// Camera error state
/// حالة خطأ الكاميرا
class CameraError extends CameraState {
  final String message;

  const CameraError(this.message);

  @override
  List<Object?> get props => [message];
}

/// Camera operation in progress state
/// حالة عملية جارية
class CameraOperationInProgress extends CameraState {
  final String operation;

  const CameraOperationInProgress(this.operation);

  @override
  List<Object?> get props => [operation];
}

