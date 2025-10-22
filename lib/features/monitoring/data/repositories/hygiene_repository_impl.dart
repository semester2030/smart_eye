import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/violation_entity.dart';
import '../../domain/entities/hygiene_entity.dart';
import '../../domain/repositories/hygiene_repository.dart';
import '../datasources/hygiene_data_source.dart';
import '../models/violation_model.dart';
import '../models/hygiene_model.dart';

class HygieneRepositoryImpl implements HygieneRepository {
  final HygieneDataSource dataSource;
  final NetworkInfo networkInfo;

  HygieneRepositoryImpl({
    required this.dataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<ViolationEntity>>> getActiveViolations() async {
    // بيانات وهمية متقدمة لمخالفات النظافة
    await Future.delayed(const Duration(seconds: 1)); // لمحاكاة التحميل
    return Right([
      ViolationEntity(
        id: '21',
        type: 'hygiene',
        description: 'تراكم الدهون على أجهزة القلي. تم التنبيه بضرورة التنظيف الفوري.',
        location: 'المطبخ - قسم القلي',
        timestamp: DateTime.now().subtract(const Duration(hours: 1)),
        severity: 'حرجة',
        isActive: true,
        status: 'بانتظار الإجراء',
        imageUrl: 'https://images.unsplash.com/photo-1504674900247-0877df9cc836',
        reportedBy: 'المشرف فهد',
      ),
      ViolationEntity(
        id: '22',
        type: 'hygiene',
        description: 'وجود بقايا طعام على الأرضية. تم إرسال فريق التنظيف.',
        location: 'قاعة الطعام',
        timestamp: DateTime.now().subtract(const Duration(hours: 3)),
        severity: 'مرتفعة',
        isActive: true,
        status: 'قيد المعالجة',
        imageUrl: 'https://images.unsplash.com/photo-1464983953574-0892a716854b',
        reportedBy: 'المشرفة منى',
      ),
      ViolationEntity(
        id: '23',
        type: 'hygiene',
        description: 'عدم غسل الأيدي قبل العمل. تم التوعية وإعادة التدريب.',
        location: 'المطبخ - منطقة التحضير',
        timestamp: DateTime.now().subtract(const Duration(hours: 6)),
        severity: 'متوسطة',
        isActive: false,
        status: 'تم الحل',
        imageUrl: null,
        reportedBy: 'المشرف سامي',
      ),
      ViolationEntity(
        id: '24',
        type: 'hygiene',
        description: 'عدم توفر معقمات في دورات المياه. تم توفيرها لاحقًا.',
        location: 'دورات المياه',
        timestamp: DateTime.now().subtract(const Duration(days: 1)),
        severity: 'منخفضة',
        isActive: false,
        status: 'تم الحل',
        imageUrl: null,
        reportedBy: 'المشرفة هدى',
      ),
      ViolationEntity(
        id: '25',
        type: 'hygiene',
        description: 'تكدس النفايات في منطقة التحضير. تم التواصل مع شركة النظافة.',
        location: 'منطقة التحضير',
        timestamp: DateTime.now().subtract(const Duration(days: 2)),
        severity: 'مرتفعة',
        isActive: true,
        status: 'بانتظار الإجراء',
        imageUrl: 'https://images.unsplash.com/photo-1519125323398-675f0ddb6308',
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

  @override
  Future<Either<Failure, HygieneEntity>> getHygieneStatus() async {
    // بيانات وهمية مؤقتة
    return Right(HygieneModel(
      id: 'hygiene-1',
      status: 'جيد جدًا',
      lastCheck: DateTime.now().subtract(const Duration(hours: 2)),
      notes: 'لا توجد ملاحظات حرجة. تم تنظيف الأسطح والأدوات.',
    ));
  }
}
