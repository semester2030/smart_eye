import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/restaurant.dart';
import '../repositories/restaurant_repository.dart';

class UpdateRestaurantUseCase {
  final RestaurantRepository repository;

  UpdateRestaurantUseCase(this.repository);

  Future<Either<Failure, Restaurant>> call(Restaurant restaurant) async {
    return await repository.updateRestaurant(restaurant);
  }
} 