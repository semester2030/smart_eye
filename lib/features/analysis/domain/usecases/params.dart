import 'package:equatable/equatable.dart';

class AnalysisParams extends Equatable {
  final String restaurantId;
  final String cameraId;
  final Map<String, dynamic> rawData;

  const AnalysisParams({
    required this.restaurantId,
    required this.cameraId,
    required this.rawData,
  });

  @override
  List<Object?> get props => [restaurantId, cameraId, rawData];
}

class CompareProgressParams extends Equatable {
  final String previousId;
  final String currentId;

  const CompareProgressParams({
    required this.previousId,
    required this.currentId,
  });

  @override
  List<Object?> get props => [previousId, currentId];
} 