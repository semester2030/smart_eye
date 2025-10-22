import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/camera_entity.dart';
import '../repositories/camera_repository.dart';

class GetCameraSchedules implements UseCase<List<CameraSchedule>, NoParams> {
  final CameraRepository repository;

  GetCameraSchedules(this.repository);

  @override
  Future<Either<Failure, List<CameraSchedule>>> call(NoParams params) async {
    return await repository.getCameraSchedules();
  }
} 