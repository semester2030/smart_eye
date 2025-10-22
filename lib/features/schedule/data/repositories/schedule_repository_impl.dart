import 'package:dartz/dartz.dart';
import 'package:smart_eye/core/error/exceptions.dart';
import 'package:smart_eye/core/error/failures.dart';
import 'package:smart_eye/core/network/network_info.dart';
import 'package:smart_eye/features/schedule/data/datasources/schedule_remote_data_source.dart';
import 'package:smart_eye/features/schedule/data/models/schedule_model.dart';
import 'package:smart_eye/features/schedule/domain/entities/schedule.dart';
import 'package:smart_eye/features/schedule/domain/repositories/schedule_repository.dart';

class ScheduleRepositoryImpl implements ScheduleRepository {
  final ScheduleRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  ScheduleRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<Schedule>>> getSchedules(String staffId) async {
    if (await networkInfo.isConnected) {
      try {
        final schedules = await remoteDataSource.getSchedules(staffId);
        return Right(schedules.map((model) => model.toEntity()).toList());
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(NetworkFailure());
    }
  }

  @override
  Future<Either<Failure, Schedule>> addSchedule(Schedule schedule) async {
    if (await networkInfo.isConnected) {
      try {
        final scheduleModel = ScheduleModel(
          id: schedule.id,
          staffId: schedule.staffId,
          date: schedule.date,
          shift: schedule.shift,
          status: schedule.status,
          createdAt: schedule.createdAt,
          updatedAt: schedule.updatedAt,
        );
        final result = await remoteDataSource.addSchedule(scheduleModel);
        return Right(result.toEntity());
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(NetworkFailure());
    }
  }

  @override
  Future<Either<Failure, Schedule>> updateSchedule(Schedule schedule) async {
    if (await networkInfo.isConnected) {
      try {
        final scheduleModel = ScheduleModel(
          id: schedule.id,
          staffId: schedule.staffId,
          date: schedule.date,
          shift: schedule.shift,
          status: schedule.status,
          createdAt: schedule.createdAt,
          updatedAt: schedule.updatedAt,
        );
        final result = await remoteDataSource.updateSchedule(scheduleModel);
        return Right(result.toEntity());
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(NetworkFailure());
    }
  }

  @override
  Future<Either<Failure, void>> deleteSchedule(String scheduleId) async {
    if (await networkInfo.isConnected) {
      try {
        await remoteDataSource.deleteSchedule(scheduleId);
        return const Right(null);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(NetworkFailure());
    }
  }
} 