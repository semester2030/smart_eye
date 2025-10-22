import 'package:equatable/equatable.dart';

class ReportEntity extends Equatable {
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

  const ReportEntity({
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

  @override
  List<Object?> get props => [
        id,
        type,
        startDate,
        endDate,
        data,
        createdAt,
        // Monitoring
        totalMonitoringHours,
        activeCamerasCount,
        significantEvents,
        peakHours,
        cameraStatuses,
        customerTraffic,
        // Performance
        employeePerformance,
        averageResponseTime,
        averageWaitingTime,
        serviceQualityScore,
        completedOrders,
        customerComplaints,
        // Violation
        violations,
        violationTypes,
        violationByEmployee,
        actionsTaken,
        violationMediaUrls,
        // Hygiene
        overallHygieneScore,
        inspectionPoints,
        hygieneViolations,
        cleaningSchedule,
        inspectionNotes,
      ];
} 
