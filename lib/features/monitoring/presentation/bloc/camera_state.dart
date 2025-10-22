import 'package:equatable/equatable.dart';
import '../../domain/entities/camera_entity.dart';

abstract class CameraState extends Equatable {
  const CameraState();

  @override
  List<Object?> get props => [];
}

class CameraInitial extends CameraState {
  const CameraInitial();
}

class CameraLoading extends CameraState {
  const CameraLoading();
}

class CameraLoaded extends CameraState {
  final List<CameraSchedule> schedules;
  final bool isRecording;

  const CameraLoaded({
    required this.schedules,
    required this.isRecording,
  });

  @override
  List<Object?> get props => [schedules, isRecording];
}

class CameraScheduleLoaded extends CameraState {
  final CameraSchedule schedule;
  final List<CameraSchedule> schedules;

  const CameraScheduleLoaded({
    required this.schedule,
    required this.schedules,
  });

  @override
  List<Object?> get props => [schedule, schedules];
}

class CameraError extends CameraState {
  final String error;

  const CameraError(this.error);

  @override
  List<Object?> get props => [error];
} 
