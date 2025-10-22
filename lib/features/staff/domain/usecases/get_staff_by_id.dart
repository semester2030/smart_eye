import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../data/models/staff_model.dart';
import '../repositories/staff_repository.dart';

class GetStaffByIdUseCase implements UseCase<StaffModel, GetStaffByIdParams> {
  final StaffRepository repository;

  GetStaffByIdUseCase(this.repository);

  @override
  Future<Either<Failure, StaffModel>> call(GetStaffByIdParams params) async {
    return await repository.getStaffById(params.id);
  }
}

class GetStaffByIdParams extends Equatable {
  final String id;

  const GetStaffByIdParams({required this.id});

  @override
  List<Object> get props => [id];
} 