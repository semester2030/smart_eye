import 'package:equatable/equatable.dart';

class CameraMonitoring extends Equatable {
  final String cameraId;
  final DateTime timestamp;
  final List<QualityMetric> qualityMetrics;
  final List<String> violations;
  final List<String> alerts;
  final List<TableMonitoring> tables;

  const CameraMonitoring({
    required this.cameraId,
    required this.timestamp,
    required this.qualityMetrics,
    required this.violations,
    required this.alerts,
    required this.tables,
  });

  @override
  List<Object?> get props => [
        cameraId,
        timestamp,
        qualityMetrics,
        violations,
        alerts,
        tables,
      ];
}

class TableMonitoring extends Equatable {
  final String tableId;
  final String status; // 'available', 'occupied', 'reserved', 'needs_cleaning'
  final int numberOfOccupants;
  final DateTime? occupiedSince;
  final double cleanlinessScore;
  final List<String> issues;

  const TableMonitoring({
    required this.tableId,
    required this.status,
    required this.numberOfOccupants,
    this.occupiedSince,
    required this.cleanlinessScore,
    required this.issues,
  });

  @override
  List<Object?> get props => [
        tableId,
        status,
        numberOfOccupants,
        occupiedSince,
        cleanlinessScore,
        issues,
      ];
}

class QualityMetric extends Equatable {
  final String name;
  final double value;
  final String unit;
  final double threshold;
  final bool isWithinThreshold;

  const QualityMetric({
    required this.name,
    required this.value,
    required this.unit,
    required this.threshold,
    required this.isWithinThreshold,
  });

  @override
  List<Object?> get props => [
        name,
        value,
        unit,
        threshold,
        isWithinThreshold,
      ];

  factory QualityMetric.fromCamera({
    required String name,
    required double value,
    required String unit,
    required double threshold,
  }) {
    return QualityMetric(
      name: name,
      value: value,
      unit: unit,
      threshold: threshold,
      isWithinThreshold: value <= threshold,
    );
  }
}

// المقاييس التي يتم رصدها بالكاميرا
enum MonitoringMetricType {
  // مراقبة الطوابير
  queueLength,        // طول الطابور
  queueWaitTime,      // وقت الانتظار في الطابور
  queueDensity,       // كثافة الطابور
  
  // مراقبة الموظفين
  staffPresence,      // وجود الموظفين
  staffMovement,      // حركة الموظفين
  staffEfficiency,    // كفاءة الموظفين
  
  // مراقبة السلامة
  safetyCompliance,   // التزام الموظفين بإجراءات السلامة
  hygieneCompliance,  // التزام الموظفين بإجراءات النظافة
  equipmentStatus,    // حالة المعدات
  
  // مراقبة البيئة
  areaCleanliness,    // نظافة المنطقة
  temperature,        // درجة الحرارة
  humidity,           // الرطوبة

  // مراقبة الطاولات
  tableOccupancy,      // نسبة إشغال الطاولات
  tableTurnover,       // معدل دوران الطاولات
  tableCleanliness,    // نظافة الطاولات
  tableAvailability,   // توفر الطاولات
  tableUtilization,    // استغلال الطاولات
}

// المخالفات التي يتم رصدها
enum ViolationType {
  // مخالفات السلامة
  noGloves,           // عدم ارتداء قفازات
  noMask,             // عدم ارتداء كمامة
  noHairCover,        // عدم ارتداء غطاء الرأس
  noSafetyGear,       // عدم ارتداء معدات السلامة
  
  // مخالفات النظافة
  hygieneViolation,   // مخالفة إجراءات النظافة
  cleaningViolation,  // مخالفة إجراءات التنظيف
  wasteDisposal,      // سوء التخلص من النفايات
  
  // مخالفات العمل
  unauthorizedArea,   // دخول منطقة غير مصرح بها
  improperHandling,   // سوء التعامل مع المعدات
  equipmentMisuse,    // سوء استخدام المعدات

  // مخالفات الطاولات
  tableNotCleaned,     // طاولة غير نظيفة
  tableOvercrowded,    // ازدحام على الطاولة
  tableUnattended,     // طاولة غير مراقبة
  tableDamaged,        // طاولة تالفة
}

// التنبيهات
enum AlertType {
  // تنبيهات الطوابير
  longQueue,          // طابور طويل
  highDensity,        // كثافة عالية
  longWaitTime,       // وقت انتظار طويل
  
  // تنبيهات الموظفين
  staffShortage,      // نقص في الموظفين
  lowEfficiency,      // كفاءة منخفضة
  unauthorizedAccess, // دخول غير مصرح به
  
  // تنبيهات السلامة
  safetyViolation,    // مخالفة إجراءات السلامة
  hygieneViolation,   // مخالفة إجراءات النظافة
  equipmentIssue,     // مشكلة في المعدات
  
  // تنبيهات البيئة
  uncleanArea,        // منطقة غير نظيفة
  highTemperature,    // درجة حرارة عالية
  highHumidity,       // رطوبة عالية

  // تنبيهات الطاولات
  tableNeedsCleaning,  // طاولة تحتاج تنظيف
  tableOvercrowded,    // ازدحام على الطاولة
  tableUnattended,     // طاولة غير مراقبة
  tableDamaged,        // طاولة تالفة
  highTableTurnover,   // معدل دوران عالي للطاولات
  lowTableUtilization, // استغلال منخفض للطاولات
} 