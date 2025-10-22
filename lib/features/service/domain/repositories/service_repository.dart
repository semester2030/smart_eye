import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/service_quality_entity.dart';
import '../entities/customer_feedback_entity.dart';
import '../entities/order_entity.dart';

/// Repository interface for service operations
/// واجهة المستودع لعمليات الخدمة
abstract class ServiceRepository {
  Future<Either<Failure, ServiceQualityEntity>> getServiceQuality(String branchId);
  Future<Either<Failure, List<CustomerFeedbackEntity>>> getCustomerFeedback(String branchId);
  Future<Either<Failure, List<OrderEntity>>> getOrders(String branchId);
  Future<Either<Failure, double>> getAverageWaitingTime(String branchId);
}

