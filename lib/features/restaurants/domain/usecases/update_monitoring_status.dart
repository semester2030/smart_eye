import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/restaurant.dart';
import '../repositories/restaurant_repository.dart';

class MonitoringStatusParams {
  final String id;
  final bool isMonitored;
  final int activeCamerasCount;

  const MonitoringStatusParams({
    required this.id,
    required this.isMonitored,
    required this.activeCamerasCount,
  });
}

class UpdateMonitoringStatusUseCase implements UseCase<Restaurant, MonitoringStatusParams> {
  final RestaurantRepository repository;

  UpdateMonitoringStatusUseCase(this.repository);

  @override
  Future<Either<Failure, Restaurant>> call(MonitoringStatusParams params) async {
    return await repository.updateMonitoringStatus(
      params.id,
      params.isMonitored,
      params.activeCamerasCount,
    );
  }
} 