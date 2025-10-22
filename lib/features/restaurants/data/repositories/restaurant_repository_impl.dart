import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/restaurant.dart';
import '../../domain/repositories/restaurant_repository.dart';
import '../datasources/restaurant_remote_data_source.dart';
import '../models/restaurant_model.dart';

/// تنفيذ مستودع المطاعم
class RestaurantRepositoryImpl implements RestaurantRepository {
  final RestaurantRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  RestaurantRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<Restaurant>>> getRestaurants() async {
    if (await networkInfo.isConnected) {
      try {
        final restaurants = await remoteDataSource.getRestaurants();
        return Right(restaurants);
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      }
    } else {
      return Left(NetworkFailure('لا يوجد اتصال بالإنترنت'));
    }
  }

  @override
  Future<Either<Failure, Restaurant>> getRestaurant(String id) async {
    if (await networkInfo.isConnected) {
      try {
        final restaurant = await remoteDataSource.getRestaurant(id);
        return Right(restaurant);
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      }
    } else {
      return Left(NetworkFailure('لا يوجد اتصال بالإنترنت'));
    }
  }

  @override
  Future<Either<Failure, Restaurant>> createRestaurant(Restaurant restaurant) async {
    if (await networkInfo.isConnected) {
      try {
        final restaurantModel = RestaurantModel(
          id: restaurant.id,
          name: restaurant.name,
          ownerId: restaurant.ownerId,
          ownerName: restaurant.ownerName,
          commercialRegistrationNo: restaurant.commercialRegistrationNo,
          address: restaurant.address,
          phone: restaurant.phone,
          email: restaurant.email,
          branchIds: restaurant.branchIds,
          isActive: restaurant.isActive,
          subscriptionEndDate: restaurant.subscriptionEndDate,
          createdAt: restaurant.createdAt,
          updatedAt: restaurant.updatedAt,
          cuisineType: restaurant.cuisineType,
          rating: restaurant.rating,
          reviewCount: restaurant.reviewCount,
          workingHours: restaurant.workingHours,
          location: restaurant.location,
          images: restaurant.images,
          isMonitored: restaurant.isMonitored,
          activeCamerasCount: restaurant.activeCamerasCount,
        );
        final createdRestaurant = await remoteDataSource.createRestaurant(restaurantModel);
        return Right(createdRestaurant);
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      }
    } else {
      return Left(NetworkFailure('لا يوجد اتصال بالإنترنت'));
    }
  }

  @override
  Future<Either<Failure, Restaurant>> updateRestaurant(Restaurant restaurant) async {
    if (await networkInfo.isConnected) {
      try {
        final restaurantModel = RestaurantModel(
          id: restaurant.id,
          name: restaurant.name,
          ownerId: restaurant.ownerId,
          ownerName: restaurant.ownerName,
          commercialRegistrationNo: restaurant.commercialRegistrationNo,
          address: restaurant.address,
          phone: restaurant.phone,
          email: restaurant.email,
          branchIds: restaurant.branchIds,
          isActive: restaurant.isActive,
          subscriptionEndDate: restaurant.subscriptionEndDate,
          createdAt: restaurant.createdAt,
          updatedAt: restaurant.updatedAt,
          cuisineType: restaurant.cuisineType,
          rating: restaurant.rating,
          reviewCount: restaurant.reviewCount,
          workingHours: restaurant.workingHours,
          location: restaurant.location,
          images: restaurant.images,
          isMonitored: restaurant.isMonitored,
          activeCamerasCount: restaurant.activeCamerasCount,
        );
        final updatedRestaurant = await remoteDataSource.updateRestaurant(restaurantModel);
        return Right(updatedRestaurant);
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      }
    } else {
      return Left(NetworkFailure('لا يوجد اتصال بالإنترنت'));
    }
  }

  @override
  Future<Either<Failure, bool>> deleteRestaurant(String id) async {
    if (await networkInfo.isConnected) {
      try {
        await remoteDataSource.deleteRestaurant(id);
        return const Right(true);
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      }
    } else {
      return Left(NetworkFailure('لا يوجد اتصال بالإنترنت'));
    }
  }

  @override
  Future<Either<Failure, List<Restaurant>>> getRestaurantsByOwner(String ownerId) async {
    if (await networkInfo.isConnected) {
      try {
        final restaurants = await remoteDataSource.getRestaurantsByOwner(ownerId);
        return Right(restaurants);
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      }
    } else {
      return Left(NetworkFailure('لا يوجد اتصال بالإنترنت'));
    }
  }

  @override
  Future<Either<Failure, Restaurant>> toggleRestaurantStatus(String id, bool isActive) async {
    if (await networkInfo.isConnected) {
      try {
        final restaurant = await remoteDataSource.toggleRestaurantStatus(id, isActive);
        return Right(restaurant);
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      }
    } else {
      return Left(NetworkFailure('لا يوجد اتصال بالإنترنت'));
    }
  }

  @override
  Future<Either<Failure, Restaurant>> updateMonitoringStatus(
    String id,
    bool isMonitored,
    int activeCamerasCount,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final restaurant = await remoteDataSource.updateMonitoringStatus(
          id,
          isMonitored,
          activeCamerasCount,
        );
        return Right(restaurant);
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      }
    } else {
      return Left(NetworkFailure('لا يوجد اتصال بالإنترنت'));
    }
  }

  @override
  Future<Either<Failure, Restaurant>> updateRating(String id, double rating, int reviewCount) async {
    if (await networkInfo.isConnected) {
      try {
        final restaurant = await remoteDataSource.updateRating(id, rating, reviewCount);
        return Right(restaurant);
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      }
    } else {
      return Left(NetworkFailure('لا يوجد اتصال بالإنترنت'));
    }
  }
} 