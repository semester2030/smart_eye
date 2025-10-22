import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/restaurant.dart';
import '../repositories/restaurant_repository.dart';

class ToggleStatusParams {
  final String id;
  final bool isActive;

  const ToggleStatusParams({
    required this.id,
    required this.isActive,
  });
}

class ToggleRestaurantStatusUseCase implements UseCase<Restaurant, ToggleStatusParams> {
  final RestaurantRepository repository;

  ToggleRestaurantStatusUseCase(this.repository);

  @override
  Future<Either<Failure, Restaurant>> call(ToggleStatusParams params) async {
    return await repository.toggleRestaurantStatus(params.id, params.isActive);
  }
} 