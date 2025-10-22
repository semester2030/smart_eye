import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../repositories/monitoring_repository.dart';

class StartLiveMonitoring {
  final MonitoringRepository repository;

  StartLiveMonitoring(this.repository);

  Future<Either<Failure, void>> call() async {
    return await repository.startLiveMonitoring();
  }
}

class PauseStreaming {
  final MonitoringRepository repository;

  PauseStreaming(this.repository);

  Future<Either<Failure, void>> call() async {
    return await repository.pauseStreaming();
  }
}

class ResumeStreaming {
  final MonitoringRepository repository;

  ResumeStreaming(this.repository);

  Future<Either<Failure, void>> call() async {
    return await repository.resumeStreaming();
  }
}

class StartRecording {
  final MonitoringRepository repository;

  StartRecording(this.repository);

  Future<Either<Failure, void>> call() async {
    return await repository.startRecording();
  }
}

class StopRecording {
  final MonitoringRepository repository;

  StopRecording(this.repository);

  Future<Either<Failure, void>> call() async {
    return await repository.stopRecording();
  }
}

class StartMovementTracking {
  final MonitoringRepository repository;

  StartMovementTracking(this.repository);

  Future<Either<Failure, void>> call() async {
    return await repository.startMovementTracking();
  }
}

class PauseMovementTracking {
  final MonitoringRepository repository;

  PauseMovementTracking(this.repository);

  Future<Either<Failure, void>> call() async {
    return await repository.pauseMovementTracking();
  }
}

class ResumeMovementTracking {
  final MonitoringRepository repository;

  ResumeMovementTracking(this.repository);

  Future<Either<Failure, void>> call() async {
    return await repository.resumeMovementTracking();
  }
}

class StartQueueAnalysis {
  final MonitoringRepository repository;

  StartQueueAnalysis(this.repository);

  Future<Either<Failure, void>> call() async {
    return await repository.startQueueAnalysis();
  }
}

class PauseQueueAnalysis {
  final MonitoringRepository repository;

  PauseQueueAnalysis(this.repository);

  Future<Either<Failure, void>> call() async {
    return await repository.pauseQueueAnalysis();
  }
}

class ResumeQueueAnalysis {
  final MonitoringRepository repository;

  ResumeQueueAnalysis(this.repository);

  Future<Either<Failure, void>> call() async {
    return await repository.resumeQueueAnalysis();
  }
} 