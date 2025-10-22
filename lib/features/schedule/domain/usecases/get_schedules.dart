import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:smart_eye/core/error/failures.dart';
import 'package:smart_eye/core/usecases/usecase.dart';
import 'package:smart_eye/features/schedule/domain/entities/schedule.dart';
import 'package:smart_eye/features/schedule/domain/repositories/schedule_repository.dart';

class GetSchedulesUseCase implements UseCase<List<Schedule>, GetSchedulesParams> {
  final ScheduleRepository repository;

  GetSchedulesUseCase(this.repository);

  @override
  Future<Either<Failure, List<Schedule>>> call(GetSchedulesParams params) async {
    return await repository.getSchedules(params.staffId);
  }
}

class GetSchedulesParams extends Equatable {
  final String staffId;

  const GetSchedulesParams({required this.staffId});

  @override
  List<Object?> get props => [staffId];
} 