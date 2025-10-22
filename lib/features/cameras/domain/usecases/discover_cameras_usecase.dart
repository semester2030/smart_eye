import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/camera_entity.dart';
import '../repositories/camera_repository.dart';

/// Discover cameras use case
/// حالة استخدام اكتشاف الكاميرات
class DiscoverCamerasUseCase {
  final CameraRepository repository;

  DiscoverCamerasUseCase(this.repository);

  Future<Either<Failure, List<CameraEntity>>> call() async {
    return await repository.discoverCameras();
  }
}

