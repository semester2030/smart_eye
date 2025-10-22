import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/safety_repository.dart';

class MonitorSafetyUseCase implements UseCase<Unit, NoParams> {
  final SafetyRepository repository;

  MonitorSafetyUseCase(this.repository);

  @override
  Future<Either<Failure, Unit>> call(NoParams params) async {
    final result = await repository.startMonitoring();
    return result.fold(
      (failure) => Left(failure),
      (_) => const Right(unit),
    );
  }
}
