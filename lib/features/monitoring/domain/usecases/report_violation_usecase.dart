import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/violation_entity.dart';
import '../repositories/hygiene_repository.dart';
import '../repositories/safety_repository.dart';

class ReportViolationParams {
  final ViolationEntity violation;
  final String type; // 'hygiene' or 'safety'

  ReportViolationParams({
    required this.violation,
    required this.type,
  });
}

class ReportViolationUseCase implements UseCase<Unit, ReportViolationParams> {
  final HygieneRepository hygieneRepository;
  final SafetyRepository safetyRepository;

  ReportViolationUseCase({
    required this.hygieneRepository,
    required this.safetyRepository,
  });

  @override
  Future<Either<Failure, Unit>> call(ReportViolationParams params) async {
    switch (params.type) {
      case 'hygiene':
        return await hygieneRepository.reportViolation(params.violation);
      case 'safety':
        return await safetyRepository.reportViolation(params.violation);
      default:
        return Left(ServerFailure());
    }
  }
}
