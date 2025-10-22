import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';

abstract class MonitoringRepository {
  // Live monitoring functions
  Future<Either<Failure, Unit>> startLiveMonitoring();
  Future<Either<Failure, Unit>> pauseStreaming();
  Future<Either<Failure, Unit>> resumeStreaming();
  Future<Either<Failure, Unit>> startRecording();
  Future<Either<Failure, Unit>> stopRecording();

  // Movement tracking functions
  Future<Either<Failure, Unit>> startMovementTracking();
  Future<Either<Failure, Unit>> pauseMovementTracking();
  Future<Either<Failure, Unit>> resumeMovementTracking();

  // Queue analysis functions
  Future<Either<Failure, Unit>> startQueueAnalysis();
  Future<Either<Failure, Unit>> pauseQueueAnalysis();
  Future<Either<Failure, Unit>> resumeQueueAnalysis();
} 