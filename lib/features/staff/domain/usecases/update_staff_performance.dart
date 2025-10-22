import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/staff_repository.dart';

class UpdateStaffPerformanceUseCase implements UseCase<void, UpdateStaffPerformanceParams> {
  final StaffRepository repository;

  UpdateStaffPerformanceUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(UpdateStaffPerformanceParams params) async {
    return await repository.updateStaffPerformance(params.id, params.performance);
  }
}

class UpdateStaffPerformanceParams extends Equatable {
  final String id;
  final Map<String, dynamic> performance;

  const UpdateStaffPerformanceParams({
    required this.id,
    required this.performance,
  });

  @override
  List<Object> get props => [id, performance];
} 