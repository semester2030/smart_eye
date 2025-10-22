import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/staff_repository.dart';

class DeleteStaffUseCase implements UseCase<void, DeleteStaffParams> {
  final StaffRepository repository;

  DeleteStaffUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(DeleteStaffParams params) async {
    return await repository.deleteStaff(params.id);
  }
}

class DeleteStaffParams extends Equatable {
  final String id;

  const DeleteStaffParams({required this.id});

  @override
  List<Object> get props => [id];
} 