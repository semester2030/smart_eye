import 'package:equatable/equatable.dart';
import '../../domain/entities/camera_entity.dart';
import '../../domain/usecases/add_camera_usecase.dart';
import '../../domain/usecases/test_camera_connection_usecase.dart';

/// Camera events
/// أحداث الكاميرات
abstract class CameraEvent extends Equatable {
  const CameraEvent();

  @override
  List<Object?> get props => [];
}

/// Load cameras event
/// حدث تحميل الكاميرات
class LoadCamerasEvent extends CameraEvent {
  final String branchId;

  const LoadCamerasEvent(this.branchId);

  @override
  List<Object?> get props => [branchId];
}

/// Discover cameras event
/// حدث اكتشاف الكاميرات
class DiscoverCamerasEvent extends CameraEvent {
  const DiscoverCamerasEvent();
}

/// Add camera event
/// حدث إضافة كاميرا
class AddCameraEvent extends CameraEvent {
  final AddCameraParams params;

  const AddCameraEvent(this.params);

  @override
  List<Object?> get props => [params];
}

/// Update camera event
/// حدث تحديث كاميرا
class UpdateCameraEvent extends CameraEvent {
  final CameraEntity camera;

  const UpdateCameraEvent(this.camera);

  @override
  List<Object?> get props => [camera];
}

/// Delete camera event
/// حدث حذف كاميرا
class DeleteCameraEvent extends CameraEvent {
  final String cameraId;

  const DeleteCameraEvent(this.cameraId);

  @override
  List<Object?> get props => [cameraId];
}

/// Test camera connection event
/// حدث اختبار اتصال الكاميرا
class TestCameraConnectionEvent extends CameraEvent {
  final TestConnectionParams params;

  const TestCameraConnectionEvent(this.params);

  @override
  List<Object?> get props => [params];
}

/// Refresh cameras event
/// حدث تحديث الكاميرات
class RefreshCamerasEvent extends CameraEvent {
  final String branchId;

  const RefreshCamerasEvent(this.branchId);

  @override
  List<Object?> get props => [branchId];
}

