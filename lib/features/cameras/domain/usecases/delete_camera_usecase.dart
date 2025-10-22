import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../repositories/camera_repository.dart';

/// Delete camera use case
/// حالة استخدام حذف كاميرا
class DeleteCameraUseCase {
  final CameraRepository repository;

  DeleteCameraUseCase(this.repository);

  Future<Either<Failure, void>> call(String cameraId) async {
    return await repository.deleteCamera(cameraId);
  }
}

