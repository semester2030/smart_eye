import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/hygiene_repository.dart';

class MonitorHygieneUseCase implements UseCase<Unit, NoParams> {
  final HygieneRepository repository;

  MonitorHygieneUseCase(this.repository);

  @override
  Future<Either<Failure, Unit>> call(NoParams params) async {
    final result = await repository.startMonitoring();
    return result.fold(
      (failure) => Left(failure),
      (_) => const Right(unit),
    );
  }
}
