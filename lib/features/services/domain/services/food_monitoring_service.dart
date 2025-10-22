import '../entities/monitoring_result.dart';

class FoodMonitoringService {
  Future<List<MonitoringResult>> getMonitoringResults() async {
    await Future.delayed(const Duration(seconds: 1)); // Simulate network delay
    return [
      MonitoringResult(
        qualityScore: 92.0,
        serviceScore: 90.0,
        hygieneScore: 95.0,
        performanceScore: 88.0,
        violations: ['لا يوجد مخالفات'],
      ),
      MonitoringResult(
        qualityScore: 85.0,
        serviceScore: 80.0,
        hygieneScore: 78.0,
        performanceScore: 82.0,
        violations: ['تأخير في التقديم', 'نقص أدوات النظافة'],
      ),
      MonitoringResult(
        qualityScore: 70.0,
        serviceScore: 65.0,
        hygieneScore: 60.0,
        performanceScore: 68.0,
        violations: ['انخفاض مستوى النظافة', 'تأخير في التحضير'],
      ),
    ];
  }
} 