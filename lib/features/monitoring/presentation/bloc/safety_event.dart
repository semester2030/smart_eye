import 'package:equatable/equatable.dart';

abstract class SafetyEvent extends Equatable {
  const SafetyEvent();

  @override
  List<Object?> get props => [];
}

class StartSafetyEvent extends SafetyEvent {
  const StartSafetyEvent();
}

class StopSafetyEvent extends SafetyEvent {
  const StopSafetyEvent();
}

class RefreshSafetyMonitoringEvent extends SafetyEvent {}
