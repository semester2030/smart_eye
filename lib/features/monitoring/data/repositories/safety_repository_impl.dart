import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/violation_entity.dart';
import '../../domain/repositories/safety_repository.dart';
import '../datasources/safety_data_source.dart';
import '../models/violation_model.dart';

class SafetyRepositoryImpl implements SafetyRepository {
  final SafetyDataSource dataSource;
  final NetworkInfo networkInfo;

  SafetyRepositoryImpl({
    required this.dataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<ViolationEntity>>> getActiveViolations() async {
    // بيانات وهمية متقدمة لمخالفات السلامة
    await Future.delayed(const Duration(seconds: 1)); // لمحاكاة التحميل
    return Right([
      ViolationEntity(
        id: '31',
        type: 'safety',
        description: 'عدم ارتداء القفازات الواقية أثناء تقطيع اللحوم. تم التنبيه الفوري.',
        location: 'المطبخ - قسم اللحوم',
        timestamp: DateTime.now().subtract(const Duration(minutes: 30)),
        severity: 'حرجة',
        isActive: true,
        status: 'بانتظار الإجراء',
        imageUrl: 'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4',
        reportedBy: 'المشرف أحمد',
      ),
      ViolationEntity(
        id: '32',
        type: 'safety',
        description: 'مواد تنظيف غير مخزنة بشكل آمن. تم نقلها للمكان المخصص.',
        location: 'مخزن المواد',
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        severity: 'مرتفعة',
        isActive: false,
        status: 'تم الحل',
        imageUrl: null,
        reportedBy: 'المشرفة سارة',
      ),
      ViolationEntity(
        id: '33',
        type: 'safety',
        description: 'عدم وجود طفاية حريق في منطقة التحضير. تم طلب طفاية جديدة.',
        location: 'منطقة التحضير',
        timestamp: DateTime.now().subtract(const Duration(hours: 5)),
        severity: 'حرجة',
        isActive: true,
        status: 'بانتظار الإجراء',
        imageUrl: 'https://images.unsplash.com/photo-1506744038136-46273834b3fb',
        reportedBy: 'المشرف محمد',
      ),
      ViolationEntity(
        id: '34',
        type: 'safety',
        description: 'أرضية زلقة بسبب تسرب ماء. تم وضع لافتة تحذيرية.',
        location: 'الممر الرئيسي',
        timestamp: DateTime.now().subtract(const Duration(hours: 8)),
        severity: 'متوسطة',
        isActive: false,
        status: 'تم الحل',
        imageUrl: null,
        reportedBy: 'المشرفة هدى',
      ),
      ViolationEntity(
        id: '35',
        type: 'safety',
        description: 'عدم ارتداء الكمامات في منطقة التحضير. تم التنبيه على الموظفين.',
        location: 'منطقة التحضير',
        timestamp: DateTime.now().subtract(const Duration(days: 1)),
        severity: 'منخفضة',
        isActive: true,
        status: 'قيد المعالجة',
        imageUrl: 'https://images.unsplash.com/photo-1520880867055-1e30d1cb001c',
        reportedBy: 'المشرف فهد',
      ),
    ]);
  }

  @override
  Future<Either<Failure, ViolationEntity>> getViolationById(String id) async {
    if (await networkInfo.isConnected) {
      try {
        final violation = await dataSource.getViolationById(id);
        return Right(violation);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(NetworkFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> reportViolation(ViolationEntity violation) async {
    if (await networkInfo.isConnected) {
      try {
        await dataSource.reportViolation(ViolationModel.fromEntity(violation));
        return const Right(unit);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(NetworkFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> updateViolationStatus(String id, String status) async {
    if (await networkInfo.isConnected) {
      try {
        await dataSource.updateViolationStatus(id, status);
        return const Right(unit);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(NetworkFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> markViolationAsInactive(String id) async {
    if (await networkInfo.isConnected) {
      try {
        await dataSource.markViolationAsInactive(id);
        return const Right(unit);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(NetworkFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> startMonitoring() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return const Right(unit);
  }

  @override
  Future<Either<Failure, Unit>> stopMonitoring() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return const Right(unit);
  }

  @override
  Future<Either<Failure, Unit>> refreshMonitoring() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return const Right(unit);
  }
}
