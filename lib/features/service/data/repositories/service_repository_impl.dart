import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/service_quality_entity.dart';
import '../../domain/entities/customer_feedback_entity.dart';
import '../../domain/entities/order_entity.dart';
import '../../domain/repositories/service_repository.dart';
import '../datasources/service_datasource.dart';

/// Implementation of ServiceRepository
/// تنفيذ مستودع الخدمة
class ServiceRepositoryImpl implements ServiceRepository {
  final ServiceDataSource dataSource;

  ServiceRepositoryImpl({required this.dataSource});

  @override
  Future<Either<Failure, ServiceQualityEntity>> getServiceQuality(String branchId) async {
    try {
      final model = await dataSource.getServiceQuality(branchId);
      return Right(model.toEntity());
    } catch (e) {
      return Left(ServerFailure('فشل في جلب جودة الخدمة: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<CustomerFeedbackEntity>>> getCustomerFeedback(String branchId) async {
    try {
      // Mock implementation
      return const Right([]);
    } catch (e) {
      return Left(ServerFailure('فشل في جلب ملاحظات العملاء'));
    }
  }

  @override
  Future<Either<Failure, List<OrderEntity>>> getOrders(String branchId) async {
    try {
      // Mock implementation
      return const Right([]);
    } catch (e) {
      return Left(ServerFailure('فشل في جلب الطلبات'));
    }
  }

  @override
  Future<Either<Failure, double>> getAverageWaitingTime(String branchId) async {
    try {
      final waitingTime = await dataSource.getAverageWaitingTime(branchId);
      return Right(waitingTime);
    } catch (e) {
      return Left(ServerFailure('فشل في حساب متوسط وقت الانتظار'));
    }
  }
}

