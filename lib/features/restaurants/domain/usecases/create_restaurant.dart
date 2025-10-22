import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/restaurant.dart';
import '../repositories/restaurant_repository.dart';

class CreateRestaurantUseCase {
  final RestaurantRepository repository;

  CreateRestaurantUseCase(this.repository);

  Future<Either<Failure, Restaurant>> call(Restaurant restaurant) async {
    return await repository.createRestaurant(restaurant);
  }
} 