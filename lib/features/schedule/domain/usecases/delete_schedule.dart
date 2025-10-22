import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:smart_eye/core/error/failures.dart';
import 'package:smart_eye/core/usecases/usecase.dart';
import 'package:smart_eye/features/schedule/domain/repositories/schedule_repository.dart';

class DeleteScheduleUseCase implements UseCase<void, DeleteScheduleParams> {
  final ScheduleRepository repository;

  DeleteScheduleUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(DeleteScheduleParams params) async {
    return await repository.deleteSchedule(params.scheduleId);
  }
}

class DeleteScheduleParams extends Equatable {
  final String scheduleId;

  const DeleteScheduleParams({required this.scheduleId});

  @override
  List<Object?> get props => [scheduleId];
} 