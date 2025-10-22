import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../data/models/staff_model.dart';

abstract class StaffRepository {
  Future<Either<Failure, List<StaffModel>>> getStaffList();
  Future<Either<Failure, StaffModel>> getStaffById(String id);
  Future<Either<Failure, StaffModel>> addStaff(StaffModel staff);
  Future<Either<Failure, StaffModel>> updateStaff(StaffModel staff);
  Future<Either<Failure, void>> deleteStaff(String id);
  Future<Either<Failure, void>> updateStaffPerformance(String id, Map<String, dynamic> performance);
  Future<Either<Failure, void>> updateStaffSchedule(String id, Map<String, dynamic> schedule);
} 