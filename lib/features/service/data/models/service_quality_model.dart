import '../../domain/entities/service_quality_entity.dart';

/// Model for service quality data
/// نموذج بيانات جودة الخدمة
class ServiceQualityModel {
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

  ServiceQualityModel({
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

  factory ServiceQualityModel.fromJson(Map<String, dynamic> json) {
    return ServiceQualityModel(
      id: json['id'] as String,
      restaurantId: json['restaurantId'] as String,
      branchId: json['branchId'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      serviceSpeed: (json['serviceSpeed'] as num).toDouble(),
      orderAccuracy: (json['orderAccuracy'] as num).toDouble(),
      staffEfficiency: (json['staffEfficiency'] as num).toDouble(),
      customerSatisfaction: (json['customerSatisfaction'] as num).toDouble(),
      waitingTime: (json['waitingTime'] as num).toDouble(),
      totalOrders: json['totalOrders'] as int,
      completedOrders: json['completedOrders'] as int,
      cancelledOrders: json['cancelledOrders'] as int,
      metadata: json['metadata'] as Map<String, dynamic>?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'restaurantId': restaurantId,
      'branchId': branchId,
      'timestamp': timestamp.toIso8601String(),
      'serviceSpeed': serviceSpeed,
      'orderAccuracy': orderAccuracy,
      'staffEfficiency': staffEfficiency,
      'customerSatisfaction': customerSatisfaction,
      'waitingTime': waitingTime,
      'totalOrders': totalOrders,
      'completedOrders': completedOrders,
      'cancelledOrders': cancelledOrders,
      'metadata': metadata,
    };
  }

  ServiceQualityEntity toEntity() {
    return ServiceQualityEntity(
      id: id,
      restaurantId: restaurantId,
      branchId: branchId,
      timestamp: timestamp,
      serviceSpeed: serviceSpeed,
      orderAccuracy: orderAccuracy,
      staffEfficiency: staffEfficiency,
      customerSatisfaction: customerSatisfaction,
      waitingTime: waitingTime,
      totalOrders: totalOrders,
      completedOrders: completedOrders,
      cancelledOrders: cancelledOrders,
      metadata: metadata,
    );
  }
}
