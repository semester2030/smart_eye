import 'package:equatable/equatable.dart';

/// Entity representing service quality metrics
/// كيان يمثل مقاييس جودة الخدمة
class ServiceQualityEntity extends Equatable {
  final String id;
  final String restaurantId;
  final String branchId;
  final DateTime timestamp;
  final double serviceSpeed;
  final double orderAccuracy;
  final double staffEfficiency;
  final double customerSatisfaction;
  final double waitingTime;
  final int totalOrders;
  final int completedOrders;
  final int cancelledOrders;
  final Map<String, dynamic>? metadata;

  const ServiceQualityEntity({
    required this.id,
    required this.restaurantId,
    required this.branchId,
    required this.timestamp,
    required this.serviceSpeed,
    required this.orderAccuracy,
    required this.staffEfficiency,
    required this.customerSatisfaction,
    required this.waitingTime,
    required this.totalOrders,
    required this.completedOrders,
    required this.cancelledOrders,
    this.metadata,
  });

  /// Calculate overall service quality score
  /// حساب درجة جودة الخدمة الإجمالية
  double get overallScore {
    return (serviceSpeed + orderAccuracy + staffEfficiency + customerSatisfaction) / 4;
  }

  @override
  List<Object?> get props => [
        id,
        restaurantId,
        branchId,
        timestamp,
        serviceSpeed,
        orderAccuracy,
        staffEfficiency,
        customerSatisfaction,
        waitingTime,
        totalOrders,
        completedOrders,
        cancelledOrders,
        metadata,
      ];
}

