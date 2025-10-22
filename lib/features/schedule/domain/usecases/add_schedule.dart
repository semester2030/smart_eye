import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:smart_eye/core/error/failures.dart';
import 'package:smart_eye/core/usecases/usecase.dart';
import 'package:smart_eye/features/schedule/domain/entities/schedule.dart';
import 'package:smart_eye/features/schedule/domain/repositories/schedule_repository.dart';

class AddScheduleUseCase implements UseCase<Schedule, AddScheduleParams> {
  final ScheduleRepository repository;

  AddScheduleUseCase(this.repository);

  @override
  Future<Either<Failure, Schedule>> call(AddScheduleParams params) async {
    return await repository.addSchedule(params.schedule);
  }
}

class AddScheduleParams extends Equatable {
  final Schedule schedule;

  const AddScheduleParams({required this.schedule});

  @override
  List<Object?> get props => [schedule];
} 