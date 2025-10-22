import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/network/network_info.dart';
import '../datasources/staff_remote_data_source.dart';
import '../../domain/repositories/staff_repository.dart';
import '../models/staff_model.dart';

class StaffRepositoryImpl implements StaffRepository {
  final StaffRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  StaffRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  Future<Either<Failure, T>> _handleNetworkOperation<T>(
    Future<T> Function() operation,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final result = await operation();
        return Right(result);
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      }
    } else {
      return Left(NetworkFailure('لا يوجد اتصال بالإنترنت'));
    }
  }

  @override
  Future<Either<Failure, List<StaffModel>>> getStaffList() async {
    return _handleNetworkOperation(() => remoteDataSource.getStaffList());
  }

  @override
  Future<Either<Failure, StaffModel>> getStaffById(String id) async {
    return _handleNetworkOperation(() => remoteDataSource.getStaffById(id));
  }

  @override
  Future<Either<Failure, StaffModel>> addStaff(StaffModel staff) async {
    return _handleNetworkOperation(() => remoteDataSource.addStaff(staff));
  }

  @override
  Future<Either<Failure, StaffModel>> updateStaff(StaffModel staff) async {
    return _handleNetworkOperation(() => remoteDataSource.updateStaff(staff));
  }

  @override
  Future<Either<Failure, void>> deleteStaff(String id) async {
    return _handleNetworkOperation(() => remoteDataSource.deleteStaff(id));
  }

  @override
  Future<Either<Failure, void>> updateStaffPerformance(
    String id,
    Map<String, dynamic> performance,
  ) async {
    return _handleNetworkOperation(
      () => remoteDataSource.updateStaffPerformance(id, performance),
    );
  }

  @override
  Future<Either<Failure, void>> updateStaffSchedule(
    String id,
    Map<String, dynamic> schedule,
  ) async {
    return _handleNetworkOperation(
      () => remoteDataSource.updateStaffSchedule(id, schedule),
    );
  }
} 