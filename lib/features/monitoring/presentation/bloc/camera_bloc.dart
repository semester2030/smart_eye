import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/add_camera_schedule.dart';
import '../../domain/usecases/delete_camera_schedule.dart';
import '../../domain/usecases/get_camera_schedules.dart';
import '../../domain/usecases/start_recording.dart';
import '../../domain/usecases/stop_recording.dart';
import '../../domain/usecases/update_camera_schedule.dart';
import 'camera_event.dart';
import 'camera_state.dart';

class CameraBloc extends Bloc<CameraEvent, CameraState> {
  final GetCameraSchedules getCameraSchedules;
  final AddCameraSchedule addCameraSchedule;
  final UpdateCameraSchedule updateCameraSchedule;
  final DeleteCameraSchedule deleteCameraSchedule;
  final StartRecording startRecording;
  final StopRecording stopRecording;

  CameraBloc({
    required this.getCameraSchedules,
    required this.addCameraSchedule,
    required this.updateCameraSchedule,
    required this.deleteCameraSchedule,
    required this.startRecording,
    required this.stopRecording,
  }) : super(CameraInitial()) {
    on<LoadCameraScheduleEvent>(_onLoadCameraSchedule);
    on<AddCameraScheduleEvent>(_onAddCameraSchedule);
    on<UpdateCameraScheduleEvent>(_onUpdateCameraSchedule);
    on<DeleteCameraScheduleEvent>(_onDeleteCameraSchedule);
    on<StartRecordingEvent>(_onStartRecording);
    on<StopRecordingEvent>(_onStopRecording);
  }

  Future<void> _onLoadCameraSchedule(
    LoadCameraScheduleEvent event,
    Emitter<CameraState> emit,
  ) async {
    emit(CameraLoading());
    final result = await getCameraSchedules(NoParams());
    result.fold(
      (failure) => emit(CameraError(failure.toString())),
      (schedules) => emit(CameraLoaded(schedules: schedules, isRecording: false)),
    );
  }

  Future<void> _onAddCameraSchedule(
    AddCameraScheduleEvent event,
    Emitter<CameraState> emit,
  ) async {
    emit(CameraLoading());
    final result = await addCameraSchedule(event.schedule);
    result.fold(
      (failure) => emit(CameraError(failure.toString())),
      (_) async {
        final schedulesResult = await getCameraSchedules(NoParams());
        schedulesResult.fold(
          (failure) => emit(CameraError(failure.toString())),
          (schedules) => emit(CameraLoaded(
            schedules: schedules,
            isRecording: state is CameraLoaded ? (state as CameraLoaded).isRecording : false,
          )),
        );
      },
    );
  }

  Future<void> _onUpdateCameraSchedule(
    UpdateCameraScheduleEvent event,
    Emitter<CameraState> emit,
  ) async {
    emit(CameraLoading());
    final result = await updateCameraSchedule(event.schedule);
    result.fold(
      (failure) => emit(CameraError(failure.toString())),
      (_) async {
        final schedulesResult = await getCameraSchedules(NoParams());
        schedulesResult.fold(
          (failure) => emit(CameraError(failure.toString())),
          (schedules) => emit(CameraLoaded(
            schedules: schedules,
            isRecording: state is CameraLoaded ? (state as CameraLoaded).isRecording : false,
          )),
        );
      },
    );
  }

  Future<void> _onDeleteCameraSchedule(
    DeleteCameraScheduleEvent event,
    Emitter<CameraState> emit,
  ) async {
    emit(CameraLoading());
    final result = await deleteCameraSchedule(event.scheduleId);
    result.fold(
      (failure) => emit(CameraError(failure.toString())),
      (_) async {
        final schedulesResult = await getCameraSchedules(NoParams());
        schedulesResult.fold(
          (failure) => emit(CameraError(failure.toString())),
          (schedules) => emit(CameraLoaded(
            schedules: schedules,
            isRecording: state is CameraLoaded ? (state as CameraLoaded).isRecording : false,
          )),
        );
      },
    );
  }

  Future<void> _onStartRecording(
    StartRecordingEvent event,
    Emitter<CameraState> emit,
  ) async {
    if (state is CameraLoaded) {
      final currentState = state as CameraLoaded;
      final result = await startRecording(NoParams());
      result.fold(
        (failure) => emit(CameraError(failure.toString())),
        (_) => emit(CameraLoaded(
          schedules: currentState.schedules,
          isRecording: true,
        )),
      );
    }
  }

  Future<void> _onStopRecording(
    StopRecordingEvent event,
    Emitter<CameraState> emit,
  ) async {
    if (state is CameraLoaded) {
      final currentState = state as CameraLoaded;
      final result = await stopRecording(NoParams());
      result.fold(
        (failure) => emit(CameraError(failure.toString())),
        (_) => emit(CameraLoaded(
          schedules: currentState.schedules,
          isRecording: false,
        )),
      );
    }
  }
} 
