import '../models/service_quality_model.dart';

/// Data source for service operations
/// مصدر البيانات لعمليات الخدمة
abstract class ServiceDataSource {
  Future<ServiceQualityModel> getServiceQuality(String branchId);
  Future<double> getAverageWaitingTime(String branchId);
}

/// Implementation of ServiceDataSource
/// تنفيذ مصدر بيانات الخدمة
class ServiceDataSourceImpl implements ServiceDataSource {
  @override
  Future<ServiceQualityModel> getServiceQuality(String branchId) async {
    // محاكاة تأخير الشبكة
    await Future.delayed(const Duration(seconds: 1));
    
    return ServiceQualityModel(
      id: 'sq_001',
      restaurantId: 'r_001',
      branchId: branchId,
      timestamp: DateTime.now(),
      serviceSpeed: 8.5,
      orderAccuracy: 9.0,
      staffEfficiency: 8.2,
      customerSatisfaction: 8.7,
      waitingTime: 12.5,
      totalOrders: 120,
      completedOrders: 115,
      cancelledOrders: 5,
    );
  }

  @override
  Future<double> getAverageWaitingTime(String branchId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return 12.5;
  }
}

