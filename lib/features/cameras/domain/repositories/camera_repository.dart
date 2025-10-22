import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/camera_entity.dart';
import '../entities/camera_config_entity.dart';

/// Camera repository interface
/// واجهة مستودع الكاميرات
abstract class CameraRepository {
  /// Get all cameras for a branch
  /// الحصول على جميع الكاميرات لفرع معين
  Future<Either<Failure, List<CameraEntity>>> getCameras(String branchId);

  /// Get camera by ID
  /// الحصول على كاميرا بالمعرف
  Future<Either<Failure, CameraEntity>> getCameraById(String id);

  /// Add new camera
  /// إضافة كاميرا جديدة
  Future<Either<Failure, CameraEntity>> addCamera(CameraEntity camera);

  /// Update camera
  /// تحديث كاميرا
  Future<Either<Failure, CameraEntity>> updateCamera(CameraEntity camera);

  /// Delete camera
  /// حذف كاميرا
  Future<Either<Failure, void>> deleteCamera(String id);

  /// Discover cameras on network
  /// اكتشاف الكاميرات في الشبكة
  Future<Either<Failure, List<CameraEntity>>> discoverCameras();

  /// Test camera connection
  /// اختبار اتصال الكاميرا
  Future<Either<Failure, bool>> testConnection(String ipAddress, int port);

  /// Get camera configuration
  /// الحصول على إعدادات الكاميرا
  Future<Either<Failure, CameraConfigEntity>> getCameraConfig(String cameraId);

  /// Update camera configuration
  /// تحديث إعدادات الكاميرا
  Future<Either<Failure, void>> updateCameraConfig(CameraConfigEntity config);

  /// Get camera stream URL
  /// الحصول على رابط بث الكاميرا
  Future<Either<Failure, String>> getStreamUrl(String cameraId);

  /// Get camera snapshot
  /// الحصول على لقطة من الكاميرا
  Future<Either<Failure, String>> getSnapshot(String cameraId);
}

