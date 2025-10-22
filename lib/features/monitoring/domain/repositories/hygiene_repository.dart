import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/violation_entity.dart';
import '../entities/hygiene_entity.dart';

abstract class HygieneRepository {
  // Monitoring functions
  Future<Either<Failure, void>> startMonitoring();
  Future<Either<Failure, void>> stopMonitoring();
  Future<Either<Failure, void>> refreshMonitoring();

  // Hygiene data
  Future<Either<Failure, HygieneEntity>> getHygieneStatus();

  // Violation management functions
  Future<Either<Failure, List<ViolationEntity>>> getActiveViolations();
  Future<Either<Failure, ViolationEntity>> getViolationById(String id);
  Future<Either<Failure, Unit>> reportViolation(ViolationEntity violation);
  Future<Either<Failure, Unit>> updateViolationStatus(String id, String status);
  Future<Either<Failure, Unit>> markViolationAsInactive(String id);
}
