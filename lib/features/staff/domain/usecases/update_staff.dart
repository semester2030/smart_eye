import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../data/models/staff_model.dart';
import '../repositories/staff_repository.dart';

class UpdateStaffUseCase implements UseCase<StaffModel, StaffModel> {
  final StaffRepository repository;

  UpdateStaffUseCase(this.repository);

  @override
  Future<Either<Failure, StaffModel>> call(StaffModel staff) async {
    return await repository.updateStaff(staff);
  }
} 