import 'package:equatable/equatable.dart';
import '../../domain/entities/camera_entity.dart';

abstract class CameraEvent extends Equatable {
  const CameraEvent();

  @override
  List<Object?> get props => [];
}

class LoadCameraScheduleEvent extends CameraEvent {
  const LoadCameraScheduleEvent();
}

class AddCameraScheduleEvent extends CameraEvent {
  final CameraSchedule schedule;

  const AddCameraScheduleEvent(this.schedule);

  @override
  List<Object?> get props => [schedule];
}

class UpdateCameraScheduleEvent extends CameraEvent {
  final CameraSchedule schedule;

  const UpdateCameraScheduleEvent(this.schedule);

  @override
  List<Object?> get props => [schedule];
}

class DeleteCameraScheduleEvent extends CameraEvent {
  final String scheduleId;

  const DeleteCameraScheduleEvent(this.scheduleId);

  @override
  List<Object?> get props => [scheduleId];
}

class StartRecordingEvent extends CameraEvent {
  const StartRecordingEvent();
}

class StopRecordingEvent extends CameraEvent {
  const StopRecordingEvent();
} 
