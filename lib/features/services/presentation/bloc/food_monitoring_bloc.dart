import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/services/food_monitoring_service.dart';
import '../../domain/entities/monitoring_result.dart';

// Events
abstract class FoodMonitoringEvent extends Equatable {
  const FoodMonitoringEvent();

  @override
  List<Object> get props => [];
}

class LoadFoodMonitoringEvent extends FoodMonitoringEvent {}

// States
abstract class FoodMonitoringState extends Equatable {
  const FoodMonitoringState();

  @override
  List<Object> get props => [];
}

class FoodMonitoringInitial extends FoodMonitoringState {}

class FoodMonitoringLoading extends FoodMonitoringState {}

class FoodMonitoringLoaded extends FoodMonitoringState {
  final List<MonitoringResult> results;

  const FoodMonitoringLoaded(this.results);

  @override
  List<Object> get props => [results];
}

class FoodMonitoringError extends FoodMonitoringState {
  final String message;

  const FoodMonitoringError(this.message);

  @override
  List<Object> get props => [message];
}

// Bloc
class FoodMonitoringBloc extends Bloc<FoodMonitoringEvent, FoodMonitoringState> {
  final FoodMonitoringService _service;

  FoodMonitoringBloc(this._service) : super(FoodMonitoringInitial()) {
    on<LoadFoodMonitoringEvent>(_onLoadFoodMonitoring);
  }

  Future<void> _onLoadFoodMonitoring(
    LoadFoodMonitoringEvent event,
    Emitter<FoodMonitoringState> emit,
  ) async {
    try {
      emit(FoodMonitoringLoading());
      final results = await _service.getMonitoringResults();
      emit(FoodMonitoringLoaded(results));
    } catch (e) {
      emit(FoodMonitoringError(e.toString()));
    }
  }
} 