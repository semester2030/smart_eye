import '../../domain/entities/report_entity.dart';

class ReportModel {
  final String id;
  final String type;
  final DateTime startDate;
  final DateTime endDate;
  final Map<String, dynamic> data;
  final DateTime createdAt;

  // Monitoring Report Data
  final int? totalMonitoringHours;
  final int? activeCamerasCount;
  final List<Map<String, dynamic>>? significantEvents;
  final Map<String, int>? peakHours;
  final List<Map<String, dynamic>>? cameraStatuses;
  final Map<String, int>? customerTraffic;

  // Performance Report Data
  final List<Map<String, dynamic>>? employeePerformance;
  final double? averageResponseTime;
  final double? averageWaitingTime;
  final double? serviceQualityScore;
  final int? completedOrders;
  final List<Map<String, dynamic>>? customerComplaints;

  // Violation Report Data
  final List<Map<String, dynamic>>? violations;
  final Map<String, int>? violationTypes;
  final Map<String, int>? violationByEmployee;
  final List<Map<String, dynamic>>? actionsTaken;
  final List<String>? violationMediaUrls;

  // Hygiene Report Data
  final double? overallHygieneScore;
  final List<Map<String, dynamic>>? inspectionPoints;
  final List<Map<String, dynamic>>? hygieneViolations;
  final Map<String, dynamic>? cleaningSchedule;
  final List<Map<String, dynamic>>? inspectionNotes;

  ReportModel({
    required this.id,
    required this.type,
    required this.startDate,
    required this.endDate,
    required this.data,
    required this.createdAt,
    // Monitoring
    this.totalMonitoringHours,
    this.activeCamerasCount,
    this.significantEvents,
    this.peakHours,
    this.cameraStatuses,
    this.customerTraffic,
    // Performance
    this.employeePerformance,
    this.averageResponseTime,
    this.averageWaitingTime,
    this.serviceQualityScore,
    this.completedOrders,
    this.customerComplaints,
    // Violation
    this.violations,
    this.violationTypes,
    this.violationByEmployee,
    this.actionsTaken,
    this.violationMediaUrls,
    // Hygiene
    this.overallHygieneScore,
    this.inspectionPoints,
    this.hygieneViolations,
    this.cleaningSchedule,
    this.inspectionNotes,
  });

  factory ReportModel.fromJson(Map<String, dynamic> json) {
    return ReportModel(
      id: json['id'] as String,
      type: json['type'] as String,
      startDate: DateTime.parse(json['startDate'] as String),
      endDate: DateTime.parse(json['endDate'] as String),
      data: json['data'] as Map<String, dynamic>,
      createdAt: DateTime.parse(json['createdAt'] as String),
      // Monitoring
      totalMonitoringHours: json['totalMonitoringHours'] as int?,
      activeCamerasCount: json['activeCamerasCount'] as int?,
      significantEvents: (json['significantEvents'] as List?)?.cast<Map<String, dynamic>>(),
      peakHours: json['peakHours'] as Map<String, int>?,
      cameraStatuses: (json['cameraStatuses'] as List?)?.cast<Map<String, dynamic>>(),
      customerTraffic: json['customerTraffic'] as Map<String, int>?,
      // Performance
      employeePerformance: (json['employeePerformance'] as List?)?.cast<Map<String, dynamic>>(),
      averageResponseTime: json['averageResponseTime'] as double?,
      averageWaitingTime: json['averageWaitingTime'] as double?,
      serviceQualityScore: json['serviceQualityScore'] as double?,
      completedOrders: json['completedOrders'] as int?,
      customerComplaints: (json['customerComplaints'] as List?)?.cast<Map<String, dynamic>>(),
      // Violation
      violations: (json['violations'] as List?)?.cast<Map<String, dynamic>>(),
      violationTypes: json['violationTypes'] as Map<String, int>?,
      violationByEmployee: json['violationByEmployee'] as Map<String, int>?,
      actionsTaken: (json['actionsTaken'] as List?)?.cast<Map<String, dynamic>>(),
      violationMediaUrls: (json['violationMediaUrls'] as List?)?.cast<String>(),
      // Hygiene
      overallHygieneScore: json['overallHygieneScore'] as double?,
      inspectionPoints: (json['inspectionPoints'] as List?)?.cast<Map<String, dynamic>>(),
      hygieneViolations: (json['hygieneViolations'] as List?)?.cast<Map<String, dynamic>>(),
      cleaningSchedule: json['cleaningSchedule'] as Map<String, dynamic>?,
      inspectionNotes: (json['inspectionNotes'] as List?)?.cast<Map<String, dynamic>>(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate.toIso8601String(),
      'data': data,
      'createdAt': createdAt.toIso8601String(),
      // Monitoring
      'totalMonitoringHours': totalMonitoringHours,
      'activeCamerasCount': activeCamerasCount,
      'significantEvents': significantEvents,
      'peakHours': peakHours,
      'cameraStatuses': cameraStatuses,
      'customerTraffic': customerTraffic,
      // Performance
      'employeePerformance': employeePerformance,
      'averageResponseTime': averageResponseTime,
      'averageWaitingTime': averageWaitingTime,
      'serviceQualityScore': serviceQualityScore,
      'completedOrders': completedOrders,
      'customerComplaints': customerComplaints,
      // Violation
      'violations': violations,
      'violationTypes': violationTypes,
      'violationByEmployee': violationByEmployee,
      'actionsTaken': actionsTaken,
      'violationMediaUrls': violationMediaUrls,
      // Hygiene
      'overallHygieneScore': overallHygieneScore,
      'inspectionPoints': inspectionPoints,
      'hygieneViolations': hygieneViolations,
      'cleaningSchedule': cleaningSchedule,
      'inspectionNotes': inspectionNotes,
    };
  }

  ReportEntity toEntity() {
    return ReportEntity(
      id: id,
      type: type,
      startDate: startDate,
      endDate: endDate,
      data: data,
      createdAt: createdAt,
      // Monitoring
      totalMonitoringHours: totalMonitoringHours,
      activeCamerasCount: activeCamerasCount,
      significantEvents: significantEvents,
      peakHours: peakHours,
      cameraStatuses: cameraStatuses,
      customerTraffic: customerTraffic,
      // Performance
      employeePerformance: employeePerformance,
      averageResponseTime: averageResponseTime,
      averageWaitingTime: averageWaitingTime,
      serviceQualityScore: serviceQualityScore,
      completedOrders: completedOrders,
      customerComplaints: customerComplaints,
      // Violation
      violations: violations,
      violationTypes: violationTypes,
      violationByEmployee: violationByEmployee,
      actionsTaken: actionsTaken,
      violationMediaUrls: violationMediaUrls,
      // Hygiene
      overallHygieneScore: overallHygieneScore,
      inspectionPoints: inspectionPoints,
      hygieneViolations: hygieneViolations,
      cleaningSchedule: cleaningSchedule,
      inspectionNotes: inspectionNotes,
    );
  }
} 
