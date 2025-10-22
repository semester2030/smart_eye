import '../../domain/entities/camera_entity.dart';
import '../models/camera_model.dart';

abstract class CameraDataSource {
  Future<List<CameraSchedule>> getCameraSchedules();
  Future<void> addCameraSchedule(CameraScheduleModel schedule);
  Future<void> updateCameraSchedule(CameraScheduleModel schedule);
  Future<void> deleteCameraSchedule(String scheduleId);
  Future<void> startRecording();
  Future<void> stopRecording();
} 
