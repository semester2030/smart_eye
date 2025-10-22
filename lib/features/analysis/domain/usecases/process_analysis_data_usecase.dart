import 'package:dartz/dartz.dart';
import 'package:smart_eye/core/error/failures.dart';
import 'package:smart_eye/features/analysis/domain/entities/analysis_result_entity.dart';
import 'package:smart_eye/features/analysis/domain/repositories/analysis_repository.dart';
import 'package:smart_eye/features/analysis/domain/usecases/params.dart';

class ProcessAnalysisDataUseCase {
  final AnalysisRepository repository;

  ProcessAnalysisDataUseCase(this.repository);

  Future<Either<Failure, AnalysisResultEntity>> call(AnalysisParams params) async {
    return await repository.processAnalysisData(params);
  }
} 