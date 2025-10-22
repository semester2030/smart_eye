import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/monitoring_usecases.dart';
import 'monitoring_event.dart';
import 'monitoring_state.dart';

class MonitoringBloc extends Bloc<MonitoringEvent, MonitoringState> {
  final StartLiveMonitoring startLiveMonitoring;
  final PauseStreaming pauseStreaming;
  final ResumeStreaming resumeStreaming;
  final StartRecording startRecording;
  final StopRecording stopRecording;
  final StartMovementTracking startMovementTracking;
  final PauseMovementTracking pauseMovementTracking;
  final ResumeMovementTracking resumeMovementTracking;
  final StartQueueAnalysis startQueueAnalysis;
  final PauseQueueAnalysis pauseQueueAnalysis;
  final ResumeQueueAnalysis resumeQueueAnalysis;

  MonitoringBloc({
    required this.startLiveMonitoring,
    required this.pauseStreaming,
    required this.resumeStreaming,
    required this.startRecording,
    required this.stopRecording,
    required this.startMovementTracking,
    required this.pauseMovementTracking,
    required this.resumeMovementTracking,
    required this.startQueueAnalysis,
    required this.pauseQueueAnalysis,
    required this.resumeQueueAnalysis,
  }) : super(MonitoringInitial()) {
    on<StartLiveMonitoringEvent>(_onStartLiveMonitoring);
    on<PauseStreamingEvent>(_onPauseStreaming);
    on<ResumeStreamingEvent>(_onResumeStreaming);
    on<StartRecordingEvent>(_onStartRecording);
    on<StopRecordingEvent>(_onStopRecording);
    on<StartMovementTrackingEvent>(_onStartMovementTracking);
    on<PauseMovementTrackingEvent>(_onPauseMovementTracking);
    on<ResumeMovementTrackingEvent>(_onResumeMovementTracking);
    on<StartQueueAnalysisEvent>(_onStartQueueAnalysis);
    on<PauseQueueAnalysisEvent>(_onPauseQueueAnalysis);
    on<ResumeQueueAnalysisEvent>(_onResumeQueueAnalysis);
  }

  Future<void> _onStartLiveMonitoring(
    StartLiveMonitoringEvent event,
    Emitter<MonitoringState> emit,
  ) async {
    emit(MonitoringLoading());
    try {
      await startLiveMonitoring();
      emit(const LiveMonitoring(isStreaming: true));
    } catch (e) {
      emit(MonitoringError(e.toString()));
    }
  }

  Future<void> _onPauseStreaming(
    PauseStreamingEvent event,
    Emitter<MonitoringState> emit,
  ) async {
    try {
      await pauseStreaming();
      if (state is LiveMonitoring) {
        final currentState = state as LiveMonitoring;
        emit(LiveMonitoring(
          isStreaming: false,
          isRecording: currentState.isRecording,
        ));
      }
    } catch (e) {
      emit(MonitoringError(e.toString()));
    }
  }

  Future<void> _onResumeStreaming(
    ResumeStreamingEvent event,
    Emitter<MonitoringState> emit,
  ) async {
    try {
      await resumeStreaming();
      if (state is LiveMonitoring) {
        final currentState = state as LiveMonitoring;
        emit(LiveMonitoring(
          isStreaming: true,
          isRecording: currentState.isRecording,
        ));
      }
    } catch (e) {
      emit(MonitoringError(e.toString()));
    }
  }

  Future<void> _onStartRecording(
    StartRecordingEvent event,
    Emitter<MonitoringState> emit,
  ) async {
    try {
      await startRecording();
      if (state is LiveMonitoring) {
        final currentState = state as LiveMonitoring;
        emit(LiveMonitoring(
          isStreaming: currentState.isStreaming,
          isRecording: true,
        ));
      }
    } catch (e) {
      emit(MonitoringError(e.toString()));
    }
  }

  Future<void> _onStopRecording(
    StopRecordingEvent event,
    Emitter<MonitoringState> emit,
  ) async {
    try {
      await stopRecording();
      if (state is LiveMonitoring) {
        final currentState = state as LiveMonitoring;
        emit(LiveMonitoring(
          isStreaming: currentState.isStreaming,
          isRecording: false,
        ));
      }
    } catch (e) {
      emit(MonitoringError(e.toString()));
    }
  }

  Future<void> _onStartMovementTracking(
    StartMovementTrackingEvent event,
    Emitter<MonitoringState> emit,
  ) async {
    emit(MonitoringLoading());
    try {
      await startMovementTracking();
      emit(const MovementTracking(isTracking: true));
    } catch (e) {
      emit(MonitoringError(e.toString()));
    }
  }

  Future<void> _onPauseMovementTracking(
    PauseMovementTrackingEvent event,
    Emitter<MonitoringState> emit,
  ) async {
    try {
      await pauseMovementTracking();
      if (state is MovementTracking) {
        final currentState = state as MovementTracking;
        emit(MovementTracking(
          isTracking: false,
          movementCount: currentState.movementCount,
        ));
      }
    } catch (e) {
      emit(MonitoringError(e.toString()));
    }
  }

  Future<void> _onResumeMovementTracking(
    ResumeMovementTrackingEvent event,
    Emitter<MonitoringState> emit,
  ) async {
    try {
      await resumeMovementTracking();
      if (state is MovementTracking) {
        final currentState = state as MovementTracking;
        emit(MovementTracking(
          isTracking: true,
          movementCount: currentState.movementCount,
        ));
      }
    } catch (e) {
      emit(MonitoringError(e.toString()));
    }
  }

  Future<void> _onStartQueueAnalysis(
    StartQueueAnalysisEvent event,
    Emitter<MonitoringState> emit,
  ) async {
    emit(MonitoringLoading());
    try {
      await startQueueAnalysis();
      emit(const QueueAnalysis(isAnalyzing: true));
    } catch (e) {
      emit(MonitoringError(e.toString()));
    }
  }

  Future<void> _onPauseQueueAnalysis(
    PauseQueueAnalysisEvent event,
    Emitter<MonitoringState> emit,
  ) async {
    try {
      await pauseQueueAnalysis();
      if (state is QueueAnalysis) {
        final currentState = state as QueueAnalysis;
        emit(QueueAnalysis(
          isAnalyzing: false,
          personCount: currentState.personCount,
        ));
      }
    } catch (e) {
      emit(MonitoringError(e.toString()));
    }
  }

  Future<void> _onResumeQueueAnalysis(
    ResumeQueueAnalysisEvent event,
    Emitter<MonitoringState> emit,
  ) async {
    try {
      await resumeQueueAnalysis();
      if (state is QueueAnalysis) {
        final currentState = state as QueueAnalysis;
        emit(QueueAnalysis(
          isAnalyzing: true,
          personCount: currentState.personCount,
        ));
      }
    } catch (e) {
      emit(MonitoringError(e.toString()));
    }
  }
} 
