class MonitoringResult {
  final double qualityScore;
  final double serviceScore;
  final double hygieneScore;
  final double performanceScore;
  final List<String> violations;

  MonitoringResult({
    required this.qualityScore,
    required this.serviceScore,
    required this.hygieneScore,
    required this.performanceScore,
    required this.violations,
  });
} 