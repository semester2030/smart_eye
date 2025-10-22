import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/camera_entity.dart';
import '../../domain/entities/camera_config_entity.dart';
import '../../domain/repositories/camera_repository.dart';
import '../datasources/camera_datasource.dart';
import '../models/camera_model.dart';

/// Camera repository implementation
/// تنفيذ مستودع الكاميرات
class CameraRepositoryImpl implements CameraRepository {
  final CameraDataSource dataSource;

  CameraRepositoryImpl({required this.dataSource});

  @override
  Future<Either<Failure, List<CameraEntity>>> getCameras(String branchId) async {
    try {
      final models = await dataSource.getCameras(branchId);
      final entities = models.map((model) => model.toEntity()).toList();
      return Right(entities);
    } catch (e) {
      return Left(ServerFailure('فشل في جلب الكاميرات: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, CameraEntity>> getCameraById(String id) async {
    try {
      final model = await dataSource.getCameraById(id);
      return Right(model.toEntity());
    } catch (e) {
      return Left(ServerFailure('فشل في جلب الكاميرا: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, CameraEntity>> addCamera(CameraEntity camera) async {
    try {
      final model = CameraModel.fromEntity(camera);
      final result = await dataSource.addCamera(model);
      return Right(result.toEntity());
    } catch (e) {
      return Left(ServerFailure('فشل في إضافة الكاميرا: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, CameraEntity>> updateCamera(CameraEntity camera) async {
    try {
      final model = CameraModel.fromEntity(camera);
      final result = await dataSource.updateCamera(model);
      return Right(result.toEntity());
    } catch (e) {
      return Left(ServerFailure('فشل في تحديث الكاميرا: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteCamera(String id) async {
    try {
      await dataSource.deleteCamera(id);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('فشل في حذف الكاميرا: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<CameraEntity>>> discoverCameras() async {
    try {
      final models = await dataSource.discoverCameras();
      final entities = models.map((model) => model.toEntity()).toList();
      return Right(entities);
    } catch (e) {
      return Left(ServerFailure('فشل في اكتشاف الكاميرات: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, bool>> testConnection(String ipAddress, int port) async {
    try {
      final result = await dataSource.testConnection(ipAddress, port);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure('فشل في اختبار الاتصال: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, CameraConfigEntity>> getCameraConfig(String cameraId) async {
    try {
      // For now, return a default config
      return Right(CameraConfigEntity(cameraId: cameraId));
    } catch (e) {
      return Left(ServerFailure('فشل في جلب إعدادات الكاميرا: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> updateCameraConfig(CameraConfigEntity config) async {
    try {
      // Mock implementation
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('فشل في تحديث إعدادات الكاميرا: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, String>> getStreamUrl(String cameraId) async {
    try {
      final url = await dataSource.getStreamUrl(cameraId);
      return Right(url);
    } catch (e) {
      return Left(ServerFailure('فشل في الحصول على رابط البث: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, String>> getSnapshot(String cameraId) async {
    try {
      final url = await dataSource.getSnapshot(cameraId);
      return Right(url);
    } catch (e) {
      return Left(ServerFailure('فشل في الحصول على لقطة الكاميرا: ${e.toString()}'));
    }
  }
}

