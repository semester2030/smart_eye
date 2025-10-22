import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/analysis_result_entity.dart';
import '../../domain/repositories/analysis_repository.dart';
import '../../domain/usecases/params.dart';
import '../datasources/ai_analysis_data_source.dart';

/// Implementation of AnalysisRepository
/// تنفيذ مستودع التحليل
class AnalysisRepositoryImpl implements AnalysisRepository {
  final AIAnalysisDataSource dataSource;

  AnalysisRepositoryImpl({required this.dataSource});

  @override
  Future<Either<Failure, AnalysisResultEntity>> processAnalysisData(
    AnalysisParams params,
  ) async {
    try {
      // استخراج بيانات الصورة من rawData
      final imagePath = params.rawData['imagePath'] as String? ?? '';
      final result = await dataSource.analyzeImage(imagePath);
      return result.fold(
        (failure) => Left(failure),
        (entity) async {
          // Save analysis result
          await dataSource.saveAnalysisResult({
            'id': entity.id,
            'restaurantId': params.restaurantId,
            'cameraId': params.cameraId,
            'timestamp': entity.timestamp.toIso8601String(),
            'status': entity.status,
            'confidenceScore': entity.confidenceScore,
            'rawData': params.rawData,
          });
          return Right(entity);
        },
      );
    } catch (e) {
      return Left(ProcessingFailure());
    }
  }

  @override
  Future<Either<Failure, List<AnalysisResultEntity>>> getAnalysisHistory(
    String restaurantId,
  ) async {
    try {
      final historyList = await dataSource.getAnalysisHistory(restaurantId);
      final entities = historyList.map((data) {
        return _mapToEntity(data);
      }).toList();
      return Right(entities);
    } catch (e) {
      return Left(ServerFailure('فشل في جلب سجل التحليل: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, AnalysisResultEntity>> getAnalysisResult(String id) async {
    try {
      // محاكاة جلب نتيجة تحليل محددة
      // في التطبيق الحقيقي، سيتم جلبها من DataSource
      final result = await dataSource.analyzeImage('path');
      return result;
    } catch (e) {
      return Left(ServerFailure('فشل في جلب نتيجة التحليل: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, double>> compareProgress(
    String previousId,
    String currentId,
  ) async {
    try {
      final comparisonData = await dataSource.compareProgress(previousId, currentId);
      final improvementRate = (comparisonData['improvementRate'] as num?)?.toDouble() ?? 0.0;
      return Right(improvementRate);
    } catch (e) {
      return Left(ServerFailure('فشل في مقارنة التقدم: ${e.toString()}'));
    }
  }

  /// Map JSON data to AnalysisResultEntity
  /// تحويل بيانات JSON إلى كيان نتيجة التحليل
  AnalysisResultEntity _mapToEntity(Map<String, dynamic> data) {
    return AnalysisResultEntity(
      id: data['id'] as String,
      restaurantId: data['restaurantId'] as String,
      branchId: data['branchId'] as String,
      cameraId: data['cameraId'] as String,
      timestamp: DateTime.parse(data['timestamp'] as String),
      status: data['status'] as String,
      confidenceScore: (data['confidenceScore'] as num).toDouble(),
      serviceQuality: ServiceQualityMetrics(
        serviceSpeed: (data['serviceQuality']?['serviceSpeed'] as num?)?.toDouble() ?? 0.0,
        orderAccuracy: (data['serviceQuality']?['orderAccuracy'] as num?)?.toDouble() ?? 0.0,
        staffEfficiency: (data['serviceQuality']?['staffEfficiency'] as num?)?.toDouble() ?? 0.0,
        customerSatisfaction: (data['serviceQuality']?['customerSatisfaction'] as num?)?.toDouble() ?? 0.0,
        waitingTime: (data['serviceQuality']?['waitingTime'] as num?)?.toDouble() ?? 0.0,
      ),
      hygieneMetrics: HygieneMetrics(
        kitchenCleanliness: (data['hygieneMetrics']?['kitchenCleanliness'] as num?)?.toDouble() ?? 0.0,
        diningAreaCleanliness: (data['hygieneMetrics']?['diningAreaCleanliness'] as num?)?.toDouble() ?? 0.0,
        equipmentCleanliness: (data['hygieneMetrics']?['equipmentCleanliness'] as num?)?.toDouble() ?? 0.0,
        staffHygiene: (data['hygieneMetrics']?['staffHygiene'] as num?)?.toDouble() ?? 0.0,
        violations: [],
      ),
      alerts: [],
      violations: [],
      events: [],
    );
  }
}

