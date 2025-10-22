import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/camera_entity.dart';
import '../repositories/camera_repository.dart';

class GetCameraSchedules implements UseCase<List<CameraSchedule>, NoParams> {
  final CameraRepository repository;

  GetCameraSchedules(this.repository);

  @override
  Future<Either<Failure, List<CameraSchedule>>> call(NoParams params) {
    return repository.getCameraSchedules();
  }
}

class AddCameraSchedule implements UseCase<Unit, CameraSchedule> {
  final CameraRepository repository;

  AddCameraSchedule(this.repository);

  @override
  Future<Either<Failure, Unit>> call(CameraSchedule params) {
    return repository.addCameraSchedule(params);
  }
}

class UpdateCameraSchedule implements UseCase<Unit, CameraSchedule> {
  final CameraRepository repository;

  UpdateCameraSchedule(this.repository);

  @override
  Future<Either<Failure, Unit>> call(CameraSchedule params) {
    return repository.updateCameraSchedule(params);
  }
}

class DeleteCameraSchedule implements UseCase<Unit, String> {
  final CameraRepository repository;

  DeleteCameraSchedule(this.repository);

  @override
  Future<Either<Failure, Unit>> call(String params) {
    return repository.deleteCameraSchedule(params);
  }
}

class StartRecording implements UseCase<Unit, NoParams> {
  final CameraRepository repository;

  StartRecording(this.repository);

  @override
  Future<Either<Failure, Unit>> call(NoParams params) {
    return repository.startRecording();
  }
}

class StopRecording implements UseCase<Unit, NoParams> {
  final CameraRepository repository;

  StopRecording(this.repository);

  @override
  Future<Either<Failure, Unit>> call(NoParams params) {
    return repository.stopRecording();
  }
} 