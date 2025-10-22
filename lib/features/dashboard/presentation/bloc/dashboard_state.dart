part of 'dashboard_bloc.dart';

abstract class DashboardState extends Equatable {
  const DashboardState();

  @override
  List<Object?> get props => [];
}

class DashboardInitial extends DashboardState {}

class DashboardLoading extends DashboardState {}

class DashboardLoaded extends DashboardState {
  final DashboardStats stats;
  final UserType userType;
  final String? currentRestaurantId;
  final Restaurant? currentRestaurant;

  const DashboardLoaded({
    required this.stats,
    required this.userType,
    this.currentRestaurantId,
    this.currentRestaurant,
  });

  @override
  List<Object?> get props => [stats, userType, currentRestaurantId, currentRestaurant];
}

class DashboardError extends DashboardState {
  final String message;

  const DashboardError(this.message);

  @override
  List<Object?> get props => [message];
} 