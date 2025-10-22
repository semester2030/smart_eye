import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/hygiene_repository.dart';
import '../entities/hygiene_entity.dart';

class StartHygieneMonitoring implements UseCase<void, NoParams> {
  final HygieneRepository repository;

  StartHygieneMonitoring(this.repository);

  @override
  Future<Either<Failure, void>> call(NoParams params) {
    return repository.startMonitoring();
  }
}

class StopHygieneMonitoring implements UseCase<void, NoParams> {
  final HygieneRepository repository;

  StopHygieneMonitoring(this.repository);

  @override
  Future<Either<Failure, void>> call(NoParams params) {
    return repository.stopMonitoring();
  }
}

class RefreshHygieneMonitoring {
  final HygieneRepository repository;

  RefreshHygieneMonitoring(this.repository);

  Future<Either<Failure, void>> call() async {
    return await repository.refreshMonitoring();
  }
}

class GetHygieneStatusUseCase implements UseCase<HygieneEntity, NoParams> {
  final HygieneRepository repository;
  GetHygieneStatusUseCase(this.repository);
  @override
  Future<Either<Failure, HygieneEntity>> call(NoParams params) {
    return repository.getHygieneStatus();
  }
} 