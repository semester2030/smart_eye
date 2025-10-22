import 'package:dartz/dartz.dart';
import 'package:smart_eye/core/error/failures.dart';
import 'package:smart_eye/features/schedule/domain/entities/schedule.dart';

abstract class ScheduleRepository {
  Future<Either<Failure, List<Schedule>>> getSchedules(String staffId);
  Future<Either<Failure, Schedule>> addSchedule(Schedule schedule);
  Future<Either<Failure, Schedule>> updateSchedule(Schedule schedule);
  Future<Either<Failure, void>> deleteSchedule(String scheduleId);
} 