import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/staff_repository.dart';

class UpdateStaffScheduleUseCase implements UseCase<void, UpdateStaffScheduleParams> {
  final StaffRepository repository;

  UpdateStaffScheduleUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(UpdateStaffScheduleParams params) async {
    return await repository.updateStaffSchedule(params.id, params.schedule);
  }
}

class UpdateStaffScheduleParams extends Equatable {
  final String id;
  final Map<String, dynamic> schedule;

  const UpdateStaffScheduleParams({
    required this.id,
    required this.schedule,
  });

  @override
  List<Object> get props => [id, schedule];
} 