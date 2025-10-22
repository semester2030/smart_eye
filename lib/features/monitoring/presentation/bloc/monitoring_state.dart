import 'package:equatable/equatable.dart';

abstract class MonitoringState extends Equatable {
  const MonitoringState();

  @override
  List<Object> get props => [];
}

class MonitoringInitial extends MonitoringState {}

class MonitoringLoading extends MonitoringState {}

class LiveMonitoring extends MonitoringState {
  final bool isStreaming;
  final bool isRecording;

  const LiveMonitoring({
    this.isStreaming = false,
    this.isRecording = false,
  });

  @override
  List<Object> get props => [isStreaming, isRecording];
}

class MovementTracking extends MonitoringState {
  final bool isTracking;
  final int movementCount;

  const MovementTracking({
    this.isTracking = false,
    this.movementCount = 0,
  });

  @override
  List<Object> get props => [isTracking, movementCount];
}

class QueueAnalysis extends MonitoringState {
  final bool isAnalyzing;
  final int personCount;

  const QueueAnalysis({
    this.isAnalyzing = false,
    this.personCount = 0,
  });

  @override
  List<Object> get props => [isAnalyzing, personCount];
}

class MonitoringError extends MonitoringState {
  final String message;

  const MonitoringError(this.message);

  @override
  List<Object> get props => [message];
} 
