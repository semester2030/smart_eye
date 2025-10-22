import 'package:dartz/dartz.dart';
import 'package:smart_eye/core/error/failures.dart';
import 'package:smart_eye/features/analysis/domain/entities/analysis_result_entity.dart';
import 'package:smart_eye/features/analysis/domain/repositories/analysis_repository.dart';
import 'package:smart_eye/features/analysis/domain/usecases/params.dart';

class ProcessVideoAnalysisUseCase {
  final AnalysisRepository repository;

  ProcessVideoAnalysisUseCase(this.repository);

  Future<Either<Failure, AnalysisResultEntity>> call(AnalysisParams params) async {
    return await repository.processAnalysisData(params);
  }
}

class ProcessVideoAnalysisParams {
  final String restaurantId;
  final String cameraId;
  final String videoPath;

  ProcessVideoAnalysisParams({
    required this.restaurantId,
    required this.cameraId,
    required this.videoPath,
  });
}

class VideoProcessingFailure extends Failure {
  VideoProcessingFailure() : super('فشل في معالجة تحليل الفيديو');

  @override
  List<Object?> get props => [];
} 