import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/camera_entity.dart';

abstract class CameraRepository {
  Future<Either<Failure, List<CameraSchedule>>> getCameraSchedules();
  Future<Either<Failure, Unit>> addCameraSchedule(CameraSchedule schedule);
  Future<Either<Failure, Unit>> updateCameraSchedule(CameraSchedule schedule);
  Future<Either<Failure, Unit>> deleteCameraSchedule(String scheduleId);
  Future<Either<Failure, Unit>> startRecording();
  Future<Either<Failure, Unit>> stopRecording();
} 
