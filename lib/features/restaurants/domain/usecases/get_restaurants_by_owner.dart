import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/restaurant.dart';
import '../repositories/restaurant_repository.dart';

class GetRestaurantsByOwnerUseCase {
  final RestaurantRepository repository;

  GetRestaurantsByOwnerUseCase(this.repository);

  Future<Either<Failure, List<Restaurant>>> call(String ownerId) async {
    return await repository.getRestaurantsByOwner(ownerId);
  }
} 