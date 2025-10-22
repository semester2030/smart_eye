import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/camera_entity.dart';
import '../../domain/repositories/camera_repository.dart';
import '../datasources/camera_data_source.dart';
import '../models/camera_model.dart';

class CameraRepositoryImpl implements CameraRepository {
  final CameraDataSource dataSource;

  CameraRepositoryImpl({required this.dataSource});

  @override
  Future<Either<Failure, List<CameraSchedule>>> getCameraSchedules() async {
    try {
      final schedules = await dataSource.getCameraSchedules();
      return Right(schedules);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> addCameraSchedule(CameraSchedule schedule) async {
    try {
      final scheduleModel = CameraScheduleModel.fromEntity(schedule);
      await dataSource.addCameraSchedule(scheduleModel);
      return const Right(unit);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> updateCameraSchedule(CameraSchedule schedule) async {
    try {
      final scheduleModel = CameraScheduleModel.fromEntity(schedule);
      await dataSource.updateCameraSchedule(scheduleModel);
      return const Right(unit);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteCameraSchedule(String scheduleId) async {
    try {
      await dataSource.deleteCameraSchedule(scheduleId);
      return const Right(unit);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> startRecording() async {
    try {
      await dataSource.startRecording();
      return const Right(unit);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> stopRecording() async {
    try {
      await dataSource.stopRecording();
      return const Right(unit);
    } catch (e) {
      return Left(ServerFailure());
    }
  }
} 
