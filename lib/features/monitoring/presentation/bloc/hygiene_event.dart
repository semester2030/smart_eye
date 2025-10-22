import 'package:equatable/equatable.dart';

abstract class HygieneEvent extends Equatable {
  const HygieneEvent();

  @override
  List<Object?> get props => [];
}

class StartHygieneEvent extends HygieneEvent {
  const StartHygieneEvent();
}

class StopHygieneEvent extends HygieneEvent {
  const StopHygieneEvent();
}

class RefreshHygieneMonitoringEvent extends HygieneEvent {}

class FetchHygieneStatusEvent extends HygieneEvent {}
