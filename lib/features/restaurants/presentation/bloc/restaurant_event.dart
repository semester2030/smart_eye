import 'package:equatable/equatable.dart';
import '../../domain/entities/restaurant.dart';

/// أحداث المطاعم
abstract class RestaurantEvent extends Equatable {
  const RestaurantEvent();

  @override
  List<Object?> get props => [];
}

/// حدث جلب قائمة المطاعم
class GetRestaurantsEvent extends RestaurantEvent {}

/// حدث جلب مطعم محدد
class GetRestaurantEvent extends RestaurantEvent {
  final String id;

  const GetRestaurantEvent(this.id);

  @override
  List<Object?> get props => [id];
}

/// حدث إنشاء مطعم جديد
class CreateRestaurantEvent extends RestaurantEvent {
  final Restaurant restaurant;

  const CreateRestaurantEvent(this.restaurant);

  @override
  List<Object?> get props => [restaurant];
}

/// حدث تحديث بيانات مطعم
class UpdateRestaurantEvent extends RestaurantEvent {
  final Restaurant restaurant;

  const UpdateRestaurantEvent(this.restaurant);

  @override
  List<Object?> get props => [restaurant];
}

/// حدث حذف مطعم
class DeleteRestaurantEvent extends RestaurantEvent {
  final String id;

  const DeleteRestaurantEvent(this.id);

  @override
  List<Object?> get props => [id];
}

/// حدث جلب المطاعم حسب المالك
class GetRestaurantsByOwnerEvent extends RestaurantEvent {
  final String ownerId;

  const GetRestaurantsByOwnerEvent(this.ownerId);

  @override
  List<Object?> get props => [ownerId];
}

/// حدث تفعيل/تعطيل مطعم
class ToggleRestaurantStatusEvent extends RestaurantEvent {
  final String id;
  final bool isActive;

  const ToggleRestaurantStatusEvent({
    required this.id,
    required this.isActive,
  });

  @override
  List<Object?> get props => [id, isActive];
}

/// حدث تحديث حالة المراقبة
class UpdateMonitoringStatusEvent extends RestaurantEvent {
  final String id;
  final bool isMonitored;
  final int activeCamerasCount;

  const UpdateMonitoringStatusEvent({
    required this.id,
    required this.isMonitored,
    required this.activeCamerasCount,
  });

  @override
  List<Object?> get props => [id, isMonitored, activeCamerasCount];
}

/// حدث تحديث التقييم
class UpdateRatingEvent extends RestaurantEvent {
  final String id;
  final double rating;
  final int reviewCount;

  const UpdateRatingEvent({
    required this.id,
    required this.rating,
    required this.reviewCount,
  });

  @override
  List<Object?> get props => [id, rating, reviewCount];
} 
