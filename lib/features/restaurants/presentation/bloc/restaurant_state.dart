import 'package:equatable/equatable.dart';
import '../../domain/entities/restaurant.dart';

/// حالات المطاعم
abstract class RestaurantState extends Equatable {
  const RestaurantState();

  @override
  List<Object?> get props => [];
}

/// الحالة الأولية
class RestaurantInitial extends RestaurantState {}

/// حالة جاري التحميل
class RestaurantLoading extends RestaurantState {}

/// حالة الخطأ
class RestaurantError extends RestaurantState {
  final String message;

  const RestaurantError(this.message);

  @override
  List<Object?> get props => [message];
}

/// حالة تحميل قائمة المطاعم بنجاح
class RestaurantsLoaded extends RestaurantState {
  final List<Restaurant> restaurants;

  const RestaurantsLoaded(this.restaurants);

  @override
  List<Object?> get props => [restaurants];
}

/// حالة تحميل مطعم محدد بنجاح
class RestaurantLoaded extends RestaurantState {
  final Restaurant restaurant;

  const RestaurantLoaded(this.restaurant);

  @override
  List<Object?> get props => [restaurant];
}

/// حالة إنشاء مطعم بنجاح
class RestaurantCreated extends RestaurantState {
  final Restaurant restaurant;

  const RestaurantCreated(this.restaurant);

  @override
  List<Object?> get props => [restaurant];
}

/// حالة تحديث مطعم بنجاح
class RestaurantUpdated extends RestaurantState {
  final Restaurant restaurant;

  const RestaurantUpdated(this.restaurant);

  @override
  List<Object?> get props => [restaurant];
}

/// حالة حذف مطعم بنجاح
class RestaurantDeleted extends RestaurantState {}

/// حالة تحديث حالة المطعم بنجاح
class RestaurantStatusUpdated extends RestaurantState {
  final Restaurant restaurant;

  const RestaurantStatusUpdated(this.restaurant);

  @override
  List<Object?> get props => [restaurant];
}

/// حالة تحديث حالة المراقبة بنجاح
class MonitoringStatusUpdated extends RestaurantState {
  final Restaurant restaurant;

  const MonitoringStatusUpdated(this.restaurant);

  @override
  List<Object?> get props => [restaurant];
}

/// حالة تحديث التقييم بنجاح
class RatingUpdated extends RestaurantState {
  final Restaurant restaurant;

  const RatingUpdated(this.restaurant);

  @override
  List<Object?> get props => [restaurant];
} 
