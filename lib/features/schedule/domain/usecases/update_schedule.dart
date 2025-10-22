import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:smart_eye/core/error/failures.dart';
import 'package:smart_eye/core/usecases/usecase.dart';
import 'package:smart_eye/features/schedule/domain/entities/schedule.dart';
import 'package:smart_eye/features/schedule/domain/repositories/schedule_repository.dart';

class UpdateScheduleUseCase implements UseCase<Schedule, UpdateScheduleParams> {
  final ScheduleRepository repository;

  UpdateScheduleUseCase(this.repository);

  @override
  Future<Either<Failure, Schedule>> call(UpdateScheduleParams params) async {
    return await repository.updateSchedule(params.schedule);
  }
}

class UpdateScheduleParams extends Equatable {
  final Schedule schedule;

  const UpdateScheduleParams({required this.schedule});

  @override
  List<Object?> get props => [schedule];
} 