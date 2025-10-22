import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/violation_entity.dart';

abstract class ViolationRepository {
  Future<Either<Failure, List<ViolationEntity>>> getActiveViolations();
  Future<Either<Failure, ViolationEntity>> getViolationById(String id);
  Future<Either<Failure, Unit>> reportViolation(ViolationEntity violation);
  Future<Either<Failure, Unit>> updateViolationStatus(String id, String status);
  Future<Either<Failure, Unit>> markViolationAsInactive(String id);
} 