import 'package:equatable/equatable.dart';

abstract class MonitoringEvent extends Equatable {
  const MonitoringEvent();

  @override
  List<Object> get props => [];
}

class StartLiveMonitoringEvent extends MonitoringEvent {}

class PauseStreamingEvent extends MonitoringEvent {}

class ResumeStreamingEvent extends MonitoringEvent {}

class StartRecordingEvent extends MonitoringEvent {}

class StopRecordingEvent extends MonitoringEvent {}

class StartMovementTrackingEvent extends MonitoringEvent {}

class PauseMovementTrackingEvent extends MonitoringEvent {}

class ResumeMovementTrackingEvent extends MonitoringEvent {}

class StartQueueAnalysisEvent extends MonitoringEvent {}

class PauseQueueAnalysisEvent extends MonitoringEvent {}

class ResumeQueueAnalysisEvent extends MonitoringEvent {} 
