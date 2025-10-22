import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/report_entity.dart';
import '../../domain/repositories/report_repository.dart';
import '../../domain/usecases/generate_report_usecase.dart';
import '../datasources/report_remote_data_source.dart';

/// Implementation of ReportRepository
/// تنفيذ مستودع التقارير
class ReportRepositoryImpl implements ReportRepository {
  final ReportRemoteDataSource remoteDataSource;

  ReportRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, ReportEntity>> generateReport(GenerateReportParams params) async {
    try {
      final reportModel = await remoteDataSource.generateReport(params);
      return Right(reportModel.toEntity());
    } catch (e) {
      return Left(ServerFailure('فشل في إنشاء التقرير: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, ReportEntity>> getReportById(String id) async {
    try {
      final reportModel = await remoteDataSource.getReportById(id);
      return Right(reportModel.toEntity());
    } catch (e) {
      return Left(ServerFailure('فشل في الحصول على التقرير: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<ReportEntity>>> getReportsByType(String type) async {
    try {
      final reportModels = await remoteDataSource.getReportsByType(type);
      final entities = reportModels.map((model) => model.toEntity()).toList();
      return Right(entities);
    } catch (e) {
      return Left(ServerFailure('فشل في الحصول على التقارير: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteReport(String id) async {
    try {
      await remoteDataSource.deleteReport(id);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('فشل في حذف التقرير: ${e.toString()}'));
    }
  }
} 