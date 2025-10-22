import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../data/models/staff_model.dart';
import '../repositories/staff_repository.dart';

class GetStaffListUseCase implements UseCase<List<StaffModel>, NoParams> {
  final StaffRepository repository;

  GetStaffListUseCase(this.repository);

  @override
  Future<Either<Failure, List<StaffModel>>> call(NoParams params) async {
    return await repository.getStaffList();
  }
} 