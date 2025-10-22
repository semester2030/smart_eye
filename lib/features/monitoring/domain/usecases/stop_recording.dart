import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/camera_repository.dart';

class StopRecording implements UseCase<Unit, NoParams> {
  final CameraRepository repository;

  StopRecording(this.repository);

  @override
  Future<Either<Failure, Unit>> call(NoParams params) async {
    return await repository.stopRecording();
  }
} 