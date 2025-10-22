import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/camera_entity.dart';
import '../repositories/camera_repository.dart';

/// Get cameras use case
/// حالة استخدام جلب الكاميرات
class GetCamerasUseCase {
  final CameraRepository repository;

  GetCamerasUseCase(this.repository);

  Future<Either<Failure, List<CameraEntity>>> call(String branchId) async {
    return await repository.getCameras(branchId);
  }
}

