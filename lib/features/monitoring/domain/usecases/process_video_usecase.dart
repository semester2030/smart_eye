import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/monitoring_repository.dart';

class ProcessVideoParams {
  final String videoPath;
  final String processType; // 'hygiene', 'safety', or 'movement'

  ProcessVideoParams({
    required this.videoPath,
    required this.processType,
  });
}

class ProcessVideoUseCase implements UseCase<Unit, ProcessVideoParams> {
  final MonitoringRepository repository;

  ProcessVideoUseCase(this.repository);

  @override
  Future<Either<Failure, Unit>> call(ProcessVideoParams params) async {
    switch (params.processType) {
      case 'hygiene':
        return await repository.startQueueAnalysis();
      case 'safety':
        return await repository.startMovementTracking();
      case 'movement':
        return await repository.startMovementTracking();
      default:
        return Left(ServerFailure());
    }
  }
} 
