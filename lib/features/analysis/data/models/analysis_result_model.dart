import '../../domain/entities/analysis_result_entity.dart';

class AnalysisResultModel extends AnalysisResultEntity {
  const AnalysisResultModel({
    required String id,
    required String restaurantId,
    required String branchId,
    required String cameraId,
    required DateTime timestamp,
    required ServiceQualityMetrics serviceQuality,
    required HygieneMetrics hygieneMetrics,
    required List<Alert> alerts,
    required List<ViolationEvent> violations,
    required List<VideoEvent> events,
    required double confidenceScore,
    required String status,
  }) : super(
          id: id,
          restaurantId: restaurantId,
          branchId: branchId,
          cameraId: cameraId,
          timestamp: timestamp,
          serviceQuality: serviceQuality,
          hygieneMetrics: hygieneMetrics,
          alerts: alerts,
          violations: violations,
          events: events,
          confidenceScore: confidenceScore,
          status: status,
        );

  factory AnalysisResultModel.fromJson(Map<String, dynamic> json) {
    return AnalysisResultModel(
      id: json['id'] as String,
      restaurantId: json['restaurantId'] as String,
      branchId: json['branchId'] as String,
      cameraId: json['cameraId'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      serviceQuality: ServiceQualityMetrics(
        serviceSpeed: (json['serviceQuality']['serviceSpeed'] as num).toDouble(),
        orderAccuracy: (json['serviceQuality']['orderAccuracy'] as num).toDouble(),
        staffEfficiency: (json['serviceQuality']['staffEfficiency'] as num).toDouble(),
        customerSatisfaction: (json['serviceQuality']['customerSatisfaction'] as num).toDouble(),
        waitingTime: (json['serviceQuality']['waitingTime'] as num).toDouble(),
      ),
      hygieneMetrics: HygieneMetrics(
        kitchenCleanliness: (json['hygieneMetrics']['kitchenCleanliness'] as num).toDouble(),
        diningAreaCleanliness: (json['hygieneMetrics']['diningAreaCleanliness'] as num).toDouble(),
        equipmentCleanliness: (json['hygieneMetrics']['equipmentCleanliness'] as num).toDouble(),
        staffHygiene: (json['hygieneMetrics']['staffHygiene'] as num).toDouble(),
        violations: [],
      ),
      alerts: [],
      violations: [],
      events: [],
      confidenceScore: (json['confidenceScore'] as num).toDouble(),
      status: json['status'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'restaurantId': restaurantId,
      'branchId': branchId,
      'cameraId': cameraId,
      'timestamp': timestamp.toIso8601String(),
      'serviceQuality': {
        'serviceSpeed': serviceQuality.serviceSpeed,
        'orderAccuracy': serviceQuality.orderAccuracy,
        'staffEfficiency': serviceQuality.staffEfficiency,
        'customerSatisfaction': serviceQuality.customerSatisfaction,
        'waitingTime': serviceQuality.waitingTime,
      },
      'hygieneMetrics': {
        'kitchenCleanliness': hygieneMetrics.kitchenCleanliness,
        'diningAreaCleanliness': hygieneMetrics.diningAreaCleanliness,
        'equipmentCleanliness': hygieneMetrics.equipmentCleanliness,
        'staffHygiene': hygieneMetrics.staffHygiene,
        'violations': [],
      },
      'alerts': [],
      'violations': [],
      'events': [],
      'confidenceScore': confidenceScore,
      'status': status,
    };
  }

  @override
  List<Object?> get props => [
        id,
        restaurantId,
        branchId,
        cameraId,
        timestamp,
        serviceQuality,
        hygieneMetrics,
        alerts,
        violations,
        events,
        confidenceScore,
        status,
      ];
} 
