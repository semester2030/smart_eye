abstract class MonitoringDataSource {
  // Live monitoring functions
  Future<void> startLiveMonitoring();
  Future<void> pauseStreaming();
  Future<void> resumeStreaming();
  Future<void> startRecording();
  Future<void> stopRecording();

  // Movement tracking functions
  Future<void> startMovementTracking();
  Future<void> pauseMovementTracking();
  Future<void> resumeMovementTracking();

  // Queue analysis functions
  Future<void> startQueueAnalysis();
  Future<void> pauseQueueAnalysis();
  Future<void> resumeQueueAnalysis();
} 