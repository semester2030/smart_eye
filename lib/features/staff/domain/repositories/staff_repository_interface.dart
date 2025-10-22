import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/staff_entity.dart';

abstract class IStaffRepository {
  Future<Either<Failure, List<StaffEntity>>> getStaffList();
  Future<Either<Failure, StaffEntity>> getStaffById(String id);
  Future<Either<Failure, StaffEntity>> addStaff(StaffEntity staff);
  Future<Either<Failure, StaffEntity>> updateStaff(StaffEntity staff);
  Future<Either<Failure, void>> deleteStaff(String id);
  Future<Either<Failure, List<StaffEntity>>> searchStaff(String query);
  Future<Either<Failure, void>> updateStaffPerformance(String id, Map<String, dynamic> performance);
  Future<Either<Failure, void>> updateStaffSchedule(String id, Map<String, dynamic> schedule);
} 