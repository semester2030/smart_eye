import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/camera_repository.dart';

class StartRecordingUseCase implements UseCase<Unit, NoParams> {
  final CameraRepository repository;

  StartRecordingUseCase(this.repository);

  @override
  Future<Either<Failure, Unit>> call(NoParams params) async {
    final result = await repository.startRecording();
    return result.fold(
      (failure) => Left(failure),
      (_) => const Right(unit),
    );
  }
} 
