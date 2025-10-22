import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/restaurant.dart';

abstract class RestaurantRepository {
  /// جلب قائمة المطاعم
  Future<Either<Failure, List<Restaurant>>> getRestaurants();

  /// جلب مطعم محدد
  Future<Either<Failure, Restaurant>> getRestaurant(String id);

  /// إنشاء مطعم جديد
  Future<Either<Failure, Restaurant>> createRestaurant(Restaurant restaurant);

  /// تحديث بيانات مطعم
  Future<Either<Failure, Restaurant>> updateRestaurant(Restaurant restaurant);

  /// حذف مطعم
  Future<Either<Failure, bool>> deleteRestaurant(String id);

  /// جلب المطاعم حسب المالك
  Future<Either<Failure, List<Restaurant>>> getRestaurantsByOwner(String ownerId);

  /// تحديث حالة المطعم
  Future<Either<Failure, Restaurant>> toggleRestaurantStatus(String id, bool isActive);

  /// تحديث حالة المراقبة
  Future<Either<Failure, Restaurant>> updateMonitoringStatus(String id, bool isMonitored, int activeCamerasCount);

  /// تحديث تقييم المطعم
  Future<Either<Failure, Restaurant>> updateRating(String id, double rating, int reviewCount);
} 