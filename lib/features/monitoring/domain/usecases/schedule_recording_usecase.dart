import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/camera_entity.dart';
import '../repositories/camera_repository.dart';

class ScheduleRecordingParams {
  final CameraSchedule schedule;

  ScheduleRecordingParams({required this.schedule});
}

class ScheduleRecordingUseCase implements UseCase<Unit, ScheduleRecordingParams> {
  final CameraRepository repository;

  ScheduleRecordingUseCase(this.repository);

  @override
  Future<Either<Failure, Unit>> call(ScheduleRecordingParams params) async {
    return await repository.addCameraSchedule(params.schedule);
  }
} 
