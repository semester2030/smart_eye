import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/report_entity.dart';
import '../usecases/generate_report_usecase.dart';

/// Repository interface for report operations
/// يتعامل مع جميع عمليات التقارير
abstract class ReportRepository {
  /// Generate a report based on the provided parameters
  /// إنشاء تقرير بناءً على المعاملات المحددة
  Future<Either<Failure, ReportEntity>> generateReport(GenerateReportParams params);
  
  /// Get report by ID
  /// الحصول على تقرير بواسطة المعرف
  Future<Either<Failure, ReportEntity>> getReportById(String id);
  
  /// Get all reports for a specific type
  /// الحصول على جميع التقارير لنوع محدد
  Future<Either<Failure, List<ReportEntity>>> getReportsByType(String type);
  
  /// Delete a report
  /// حذف تقرير
  Future<Either<Failure, void>> deleteReport(String id);
}

