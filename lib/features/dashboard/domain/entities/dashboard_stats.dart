import 'package:equatable/equatable.dart';

class DashboardStats extends Equatable {
  final int totalRestaurants;
  final int activeMonitoring;
  final int totalStaff;
  final int pendingReports;
  final int totalAlerts;
  final double qualityScore;

  const DashboardStats({
    required this.totalRestaurants,
    required this.activeMonitoring,
    required this.totalStaff,
    required this.pendingReports,
    required this.totalAlerts,
    required this.qualityScore,
  });

  @override
  List<Object?> get props => [
        totalRestaurants,
        activeMonitoring,
        totalStaff,
        pendingReports,
        totalAlerts,
        qualityScore,
      ];
} 