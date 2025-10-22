import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/restaurant.dart';
import '../repositories/restaurant_repository.dart';

class GetRestaurantParams {
  final String id;

  const GetRestaurantParams(this.id);
}

class GetRestaurantUseCase implements UseCase<Restaurant, GetRestaurantParams> {
  final RestaurantRepository repository;

  GetRestaurantUseCase(this.repository);

  @override
  Future<Either<Failure, Restaurant>> call(GetRestaurantParams params) async {
    return await repository.getRestaurant(params.id);
  }
} 