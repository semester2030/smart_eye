import 'package:equatable/equatable.dart';

enum AlertType { hygiene, service, equipment, safety }
enum EventType { 
  entry, 
  exit, 
  violation, 
  cleaning, 
  preparation, 
  service,
  staffActivity,
  customerFlow,
  cleaningActivity,
  equipmentUsage,
  safetyIncident,
  maintenance
}
enum ViolationType { 
  noGloves,           // عدم ارتداء القفازات
  uncleanArea,        // منطقة غير نظيفة
  unsafeStorage,      // تخزين غير آمن
  temperatureViolation, // مخالفة درجة الحرارة
  crossContamination,   // تلوث متقاطع
  personalHygiene,     // نظافة شخصية
  wasteManagement,     // إدارة النفايات
  equipmentMisuse,     // سوء استخدام المعدات
}

class ViolationEvent {
  final String id;
  final DateTime timestamp;
  final ViolationType type;
  final String location;      // موقع المخالفة
  final String branchId;      // معرف الفرع
  final String description;   // وصف المخالفة
  final String imageUrl;      // رابط صورة المخالفة
  final Duration duration;    // مدة استمرار المخالفة
  final String status;        // حالة المخالفة (جديدة، قيد المعالجة، تم المعالجة)
  final String? assignedTo;   // الشخص المسؤول عن المعالجة
  final DateTime? resolvedAt; // وقت معالجة المخالفة
  final String? resolution;   // كيفية معالجة المخالفة

  const ViolationEvent({
    required this.id,
    required this.timestamp,
    required this.type,
    required this.location,
    required this.branchId,
    required this.description,
    required this.imageUrl,
    required this.duration,
    required this.status,
    this.assignedTo,
    this.resolvedAt,
    this.resolution,
  });
}

class AnalysisResultEntity extends Equatable {
  final String id;
  final String restaurantId;
  final String branchId;
  final String cameraId;
  final DateTime timestamp;
  final ServiceQualityMetrics serviceQuality;
  final HygieneMetrics hygieneMetrics;
  final List<Alert> alerts;
  final List<ViolationEvent> violations;
  final List<VideoEvent> events;
  final double confidenceScore;
  final String status;

  const AnalysisResultEntity({
    required this.id,
    required this.restaurantId,
    required this.branchId,
    required this.cameraId,
    required this.timestamp,
    required this.serviceQuality,
    required this.hygieneMetrics,
    required this.alerts,
    required this.violations,
    required this.events,
    required this.confidenceScore,
    required this.status,
  });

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

class ServiceQualityMetrics extends Equatable {
  final double serviceSpeed;
  final double orderAccuracy;
  final double staffEfficiency;
  final double customerSatisfaction;
  final double waitingTime;

  const ServiceQualityMetrics({
    required this.serviceSpeed,
    required this.orderAccuracy,
    required this.staffEfficiency,
    required this.customerSatisfaction,
    required this.waitingTime,
  });

  @override
  List<Object?> get props => [
        serviceSpeed,
        orderAccuracy,
        staffEfficiency,
        customerSatisfaction,
        waitingTime,
      ];
}

class HygieneMetrics extends Equatable {
  final double kitchenCleanliness;
  final double diningAreaCleanliness;
  final double equipmentCleanliness;
  final double staffHygiene;
  final List<HygieneViolation> violations;

  const HygieneMetrics({
    required this.kitchenCleanliness,
    required this.diningAreaCleanliness,
    required this.equipmentCleanliness,
    required this.staffHygiene,
    required this.violations,
  });

  @override
  List<Object?> get props => [
        kitchenCleanliness,
        diningAreaCleanliness,
        equipmentCleanliness,
        staffHygiene,
        violations,
      ];
}

class HygieneViolation extends Equatable {
  final String id;
  final String title;
  final String description;
  final DateTime timestamp;
  final String location;
  final ViolationType type;
  final String severity;

  const HygieneViolation({
    required this.id,
    required this.title,
    required this.description,
    required this.timestamp,
    required this.location,
    required this.type,
    required this.severity,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        timestamp,
        location,
        type,
        severity,
      ];
}

class Alert extends Equatable {
  final String id;
  final String title;
  final String description;
  final DateTime timestamp;
  final AlertType type;
  final bool isResolved;

  const Alert({
    required this.id,
    required this.title,
    required this.description,
    required this.timestamp,
    required this.type,
    required this.isResolved,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        timestamp,
        type,
        isResolved,
      ];
}

class VideoEvent extends Equatable {
  final String id;
  final String description;
  final DateTime timestamp;
  final EventType type;
  final String location;
  final Map<String, dynamic> metadata;

  const VideoEvent({
    required this.id,
    required this.description,
    required this.timestamp,
    required this.type,
    required this.location,
    required this.metadata,
  });

  @override
  List<Object?> get props => [
        id,
        description,
        timestamp,
        type,
        location,
        metadata,
      ];
} 
