import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:dartz/dartz.dart';
import 'package:smart_eye/core/error/failures.dart';
import 'package:smart_eye/features/analysis/domain/entities/analysis_result_entity.dart';
import 'package:smart_eye/features/analysis/domain/repositories/analysis_repository.dart';
import 'package:smart_eye/features/analysis/domain/usecases/process_analysis_data_usecase.dart';
import 'package:smart_eye/features/analysis/domain/usecases/params.dart';

// Generate mocks
@GenerateMocks([AnalysisRepository])
import 'process_analysis_data_usecase_test.mocks.dart';

void main() {
  late ProcessAnalysisDataUseCase useCase;
  late MockAnalysisRepository mockRepository;

  setUp(() {
    mockRepository = MockAnalysisRepository();
    useCase = ProcessAnalysisDataUseCase(mockRepository);
  });

  final tParams = AnalysisParams(
    restaurantId: '1',
    cameraId: '1',
    rawData: {'imagePath': 'test.jpg'},
  );

  final tResult = AnalysisResultEntity(
    id: '1',
    restaurantId: '1',
    branchId: 'branch_1',
    cameraId: '1',
    timestamp: DateTime.now(),
    status: 'completed',
    confidenceScore: 0.9,
    serviceQuality: ServiceQualityMetrics(
      serviceSpeed: 0.8,
      orderAccuracy: 0.9,
      staffEfficiency: 0.85,
      customerSatisfaction: 0.9,
      waitingTime: 0.8,
    ),
    hygieneMetrics: HygieneMetrics(
      kitchenCleanliness: 0.9,
      diningAreaCleanliness: 0.85,
      equipmentCleanliness: 0.9,
      staffHygiene: 0.85,
      violations: [],
    ),
    alerts: [],
    violations: [],
    events: [],
  );

  test('should process analysis data successfully', () async {
    // arrange
    when(mockRepository.processAnalysisData(tParams))
        .thenAnswer((_) async => Right(tResult));

    // act
    final result = await useCase(tParams);

    // assert
    expect(result, Right(tResult));
    verify(mockRepository.processAnalysisData(tParams));
    verifyNoMoreInteractions(mockRepository);
  });

  test('should return ProcessingFailure when processing fails', () async {
    // arrange
    final failure = ProcessingFailure();
    when(mockRepository.processAnalysisData(tParams))
        .thenAnswer((_) async => Left(failure));

    // act
    final result = await useCase(tParams);

    // assert
    expect(result, Left(failure));
    verify(mockRepository.processAnalysisData(tParams));
    verifyNoMoreInteractions(mockRepository);
  });
} 