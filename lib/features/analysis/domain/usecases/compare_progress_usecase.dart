import 'package:dartz/dartz.dart';
import 'package:smart_eye/core/error/failures.dart';
import 'package:smart_eye/features/analysis/domain/repositories/analysis_repository.dart';

class CompareProgressUseCase {
  final AnalysisRepository repository;

  CompareProgressUseCase(this.repository);

  Future<Either<Failure, double>> call(String previousId, String currentId) async {
    return await repository.compareProgress(previousId, currentId);
  }
}

class ComparisonFailure extends Failure {
  ComparisonFailure() : super('فشل في مقارنة التقدم');

  @override
  List<Object?> get props => [];
} 
