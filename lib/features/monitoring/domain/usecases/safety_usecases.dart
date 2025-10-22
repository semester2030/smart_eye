import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/safety_repository.dart';

class StartSafetyMonitoring implements UseCase<void, NoParams> {
  final SafetyRepository repository;

  StartSafetyMonitoring(this.repository);

  @override
  Future<Either<Failure, void>> call(NoParams params) {
    return repository.startMonitoring();
  }
}

class StopSafetyMonitoring implements UseCase<void, NoParams> {
  final SafetyRepository repository;

  StopSafetyMonitoring(this.repository);

  @override
  Future<Either<Failure, void>> call(NoParams params) {
    return repository.stopMonitoring();
  }
}

class RefreshSafetyMonitoring {
  final SafetyRepository repository;

  RefreshSafetyMonitoring(this.repository);

  Future<Either<Failure, void>> call() async {
    return await repository.refreshMonitoring();
  }
} 