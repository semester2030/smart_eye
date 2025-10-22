import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/camera_entity.dart';
import '../repositories/camera_repository.dart';

class AddCameraSchedule implements UseCase<Unit, CameraSchedule> {
  final CameraRepository repository;

  AddCameraSchedule(this.repository);

  @override
  Future<Either<Failure, Unit>> call(CameraSchedule params) async {
    return await repository.addCameraSchedule(params);
  }
} 