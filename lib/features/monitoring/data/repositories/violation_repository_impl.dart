import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/violation_entity.dart';
import '../../domain/repositories/violation_repository.dart';
import '../datasources/violation_data_source.dart';
import '../models/violation_model.dart';

class ViolationRepositoryImpl implements ViolationRepository {
  final ViolationDataSource dataSource;
  final NetworkInfo networkInfo;

  ViolationRepositoryImpl({
    required this.dataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<ViolationEntity>>> getActiveViolations() async {
    if (await networkInfo.isConnected) {
      try {
        final violations = await dataSource.getActiveViolations();
        return Right(violations);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(NetworkFailure());
    }
  }

  @override
  Future<Either<Failure, ViolationEntity>> getViolationById(String id) async {
    if (await networkInfo.isConnected) {
      try {
        final violation = await dataSource.getViolationById(id);
        return Right(violation);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(NetworkFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> reportViolation(ViolationEntity violation) async {
    if (await networkInfo.isConnected) {
      try {
        await dataSource.reportViolation(ViolationModel.fromEntity(violation));
        return const Right(unit);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(NetworkFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> updateViolationStatus(String id, String status) async {
    if (await networkInfo.isConnected) {
      try {
        await dataSource.updateViolationStatus(id, status);
        return const Right(unit);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(NetworkFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> markViolationAsInactive(String id) async {
    if (await networkInfo.isConnected) {
      try {
        await dataSource.markViolationAsInactive(id);
        return const Right(unit);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(NetworkFailure());
    }
  }
} 