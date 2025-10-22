import '../models/camera_model.dart';

abstract class CameraRemoteDataSource {
  Future<List<CameraScheduleModel>> getCameraSchedules();
  Future<void> addCameraSchedule(CameraScheduleModel schedule);
  Future<void> updateCameraSchedule(CameraScheduleModel schedule);
  Future<void> deleteCameraSchedule(String scheduleId);
  Future<void> startRecording();
  Future<void> stopRecording();
} 