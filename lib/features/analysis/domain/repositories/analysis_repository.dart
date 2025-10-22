import 'package:dartz/dartz.dart';
import 'package:smart_eye/core/error/failures.dart';
import 'package:smart_eye/features/analysis/domain/entities/analysis_result_entity.dart';
import 'package:smart_eye/features/analysis/domain/usecases/params.dart';

abstract class AnalysisRepository {
  Future<Either<Failure, AnalysisResultEntity>> processAnalysisData(AnalysisParams params);
  Future<Either<Failure, List<AnalysisResultEntity>>> getAnalysisHistory(String restaurantId);
  Future<Either<Failure, AnalysisResultEntity>> getAnalysisResult(String id);
  Future<Either<Failure, double>> compareProgress(String previousId, String currentId);
} 