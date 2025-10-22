import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/create_restaurant.dart';
import '../../domain/usecases/get_restaurant.dart';
import '../../domain/usecases/get_restaurants.dart';
import '../../domain/usecases/get_restaurants_by_owner.dart';
import '../../domain/usecases/toggle_restaurant_status.dart';
import '../../domain/usecases/update_monitoring_status.dart';
import '../../domain/usecases/update_restaurant.dart';
import '../../domain/usecases/params.dart';
import 'restaurant_event.dart';
import 'restaurant_state.dart';

class RestaurantBloc extends Bloc<RestaurantEvent, RestaurantState> {
  final GetRestaurantsUseCase getRestaurants;
  final GetRestaurantUseCase getRestaurant;
  final GetRestaurantsByOwnerUseCase getRestaurantsByOwner;
  final CreateRestaurantUseCase createRestaurant;
  final UpdateRestaurantUseCase updateRestaurant;
  final ToggleRestaurantStatusUseCase toggleRestaurantStatus;
  final UpdateMonitoringStatusUseCase updateMonitoringStatus;

  RestaurantBloc({
    required this.getRestaurants,
    required this.getRestaurant,
    required this.getRestaurantsByOwner,
    required this.createRestaurant,
    required this.updateRestaurant,
    required this.toggleRestaurantStatus,
    required this.updateMonitoringStatus,
  }) : super(RestaurantInitial()) {
    on<GetRestaurantsEvent>(_onGetRestaurants);
    on<GetRestaurantEvent>(_onGetRestaurant);
    on<GetRestaurantsByOwnerEvent>(_onGetRestaurantsByOwner);
    on<CreateRestaurantEvent>(_onCreateRestaurant);
    on<UpdateRestaurantEvent>(_onUpdateRestaurant);
    on<ToggleRestaurantStatusEvent>(_onToggleRestaurantStatus);
    on<UpdateMonitoringStatusEvent>(_onUpdateMonitoringStatus);
  }

  Future<void> _onGetRestaurants(
    GetRestaurantsEvent event,
    Emitter<RestaurantState> emit,
  ) async {
    emit(RestaurantLoading());
    final result = await getRestaurants();
    result.fold(
      (failure) => emit(RestaurantError(failure.message)),
      (restaurants) => emit(RestaurantsLoaded(restaurants)),
    );
  }

  Future<void> _onGetRestaurant(
    GetRestaurantEvent event,
    Emitter<RestaurantState> emit,
  ) async {
    emit(RestaurantLoading());
    final result = await getRestaurant(GetRestaurantParams(event.id));
    result.fold(
      (failure) => emit(RestaurantError(failure.message)),
      (restaurant) => emit(RestaurantLoaded(restaurant)),
    );
  }

  Future<void> _onGetRestaurantsByOwner(
    GetRestaurantsByOwnerEvent event,
    Emitter<RestaurantState> emit,
  ) async {
    emit(RestaurantLoading());
    final result = await getRestaurantsByOwner(event.ownerId);
    result.fold(
      (failure) => emit(RestaurantError(failure.message)),
      (restaurants) => emit(RestaurantsLoaded(restaurants)),
    );
  }

  Future<void> _onCreateRestaurant(
    CreateRestaurantEvent event,
    Emitter<RestaurantState> emit,
  ) async {
    emit(RestaurantLoading());
    final result = await createRestaurant(event.restaurant);
    result.fold(
      (failure) => emit(RestaurantError(failure.message)),
      (restaurant) => emit(RestaurantCreated(restaurant)),
    );
  }

  Future<void> _onUpdateRestaurant(
    UpdateRestaurantEvent event,
    Emitter<RestaurantState> emit,
  ) async {
    emit(RestaurantLoading());
    final result = await updateRestaurant(event.restaurant);
    result.fold(
      (failure) => emit(RestaurantError(failure.message)),
      (restaurant) => emit(RestaurantUpdated(restaurant)),
    );
  }

  Future<void> _onToggleRestaurantStatus(
    ToggleRestaurantStatusEvent event,
    Emitter<RestaurantState> emit,
  ) async {
    emit(RestaurantLoading());
    final result = await toggleRestaurantStatus(
      ToggleStatusParams(id: event.id, isActive: event.isActive),
    );
    result.fold(
      (failure) => emit(RestaurantError(failure.message)),
      (restaurant) => emit(RestaurantStatusUpdated(restaurant)),
    );
  }

  Future<void> _onUpdateMonitoringStatus(
    UpdateMonitoringStatusEvent event,
    Emitter<RestaurantState> emit,
  ) async {
    emit(RestaurantLoading());
    final result = await updateMonitoringStatus(
      MonitoringStatusParams(
        id: event.id,
        isMonitored: event.isMonitored,
        activeCamerasCount: event.activeCamerasCount,
      ),
    );
    result.fold(
      (failure) => emit(RestaurantError(failure.message)),
      (restaurant) => emit(MonitoringStatusUpdated(restaurant)),
    );
  }
} 
