import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/repositories/monitoring_repository.dart';
import '../datasources/monitoring_data_source.dart';

class MonitoringRepositoryImpl implements MonitoringRepository {
  final MonitoringDataSource dataSource;

  MonitoringRepositoryImpl(this.dataSource);

  @override
  Future<Either<Failure, Unit>> startLiveMonitoring() async {
    try {
      await dataSource.startLiveMonitoring();
      return const Right(unit);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> pauseStreaming() async {
    try {
      await dataSource.pauseStreaming();
      return const Right(unit);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> resumeStreaming() async {
    try {
      await dataSource.resumeStreaming();
      return const Right(unit);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> startRecording() async {
    try {
      await dataSource.startRecording();
      return const Right(unit);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> stopRecording() async {
    try {
      await dataSource.stopRecording();
      return const Right(unit);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> startMovementTracking() async {
    try {
      await dataSource.startMovementTracking();
      return const Right(unit);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> pauseMovementTracking() async {
    try {
      await dataSource.pauseMovementTracking();
      return const Right(unit);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> resumeMovementTracking() async {
    try {
      await dataSource.resumeMovementTracking();
      return const Right(unit);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> startQueueAnalysis() async {
    try {
      await dataSource.startQueueAnalysis();
      return const Right(unit);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> pauseQueueAnalysis() async {
    try {
      await dataSource.pauseQueueAnalysis();
      return const Right(unit);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> resumeQueueAnalysis() async {
    try {
      await dataSource.resumeQueueAnalysis();
      return const Right(unit);
    } catch (e) {
      return Left(ServerFailure());
    }
  }
} 