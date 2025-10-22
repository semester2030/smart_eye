import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/report_entity.dart';
import '../repositories/report_repository.dart';

/// Parameters for generating a report
/// معاملات إنشاء التقرير
class GenerateReportParams {
  final String type;
  final DateTime startDate;
  final DateTime endDate;
  final String? restaurantId;
  final String? branchId;

  const GenerateReportParams({
    required this.type,
    required this.startDate,
    required this.endDate,
    this.restaurantId,
    this.branchId,
  });
}

/// Use case for generating reports
/// حالة استخدام لإنشاء التقارير
class GenerateReportUseCase {
  final ReportRepository repository;

  GenerateReportUseCase(this.repository);

  Future<Either<Failure, ReportEntity>> call(GenerateReportParams params) async {
    return await repository.generateReport(params);
  }
} 
