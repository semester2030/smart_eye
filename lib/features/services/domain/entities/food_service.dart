class FoodService {
  final String name;
  final String description;
  final bool isAvailable;
  final double rating;
  final int preparationTime;
  final double qualityScore;
  final double serviceScore;
  final double hygieneScore;
  final double performanceScore;
  final List<String> violations;

  FoodService({
    required this.name,
    required this.description,
    required this.isAvailable,
    required this.rating,
    required this.preparationTime,
    required this.qualityScore,
    required this.serviceScore,
    required this.hygieneScore,
    required this.performanceScore,
    required this.violations,
  });
} 