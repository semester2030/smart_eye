import '../entities/restaurant.dart';

class GetRestaurantsByOwnerParams {
  final String ownerId;

  const GetRestaurantsByOwnerParams(this.ownerId);
}

class CreateRestaurantParams {
  final Restaurant restaurant;

  const CreateRestaurantParams(this.restaurant);
}

class UpdateRestaurantParams {
  final Restaurant restaurant;

  const UpdateRestaurantParams(this.restaurant);
}

class ToggleRestaurantStatusParams {
  final String id;
  final bool isActive;

  const ToggleRestaurantStatusParams({
    required this.id,
    required this.isActive,
  });
}

class UpdateMonitoringStatusParams {
  final String id;
  final bool isMonitored;
  final int activeCamerasCount;

  const UpdateMonitoringStatusParams({
    required this.id,
    required this.isMonitored,
    required this.activeCamerasCount,
  });
} 