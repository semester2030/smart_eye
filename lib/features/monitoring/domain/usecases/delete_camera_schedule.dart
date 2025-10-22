import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/camera_repository.dart';

class DeleteCameraSchedule implements UseCase<Unit, String> {
  final CameraRepository repository;

  DeleteCameraSchedule(this.repository);

  @override
  Future<Either<Failure, Unit>> call(String scheduleId) async {
    return await repository.deleteCameraSchedule(scheduleId);
  }
} 