import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart' show TimeOfDay;
import '../../domain/entities/dashboard_stats.dart';
import '../../../../features/auth/domain/entities/user_type.dart';
import '../../../../features/restaurants/domain/entities/restaurant.dart';

part 'dashboard_event.dart';
part 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  DashboardBloc() : super(DashboardInitial()) {
    on<LoadDashboardStats>(_onLoadDashboardStats);
  }

  Future<void> _onLoadDashboardStats(
    LoadDashboardStats event,
    Emitter<DashboardState> emit,
  ) async {
    emit(DashboardLoading());
    try {
      // TODO: Implement actual data fetching
      final stats = DashboardStats(
        totalRestaurants: 10,
        activeMonitoring: 5,
        totalStaff: 25,
        pendingReports: 3,
        totalAlerts: 2,
        qualityScore: 85.5,
      );

      // TODO: Replace with actual user data
      const userType = UserType.restaurantOwner;
      const currentRestaurantId = 'restaurant_1';
      final currentRestaurant = Restaurant(
        id: currentRestaurantId,
        name: 'مطعم العائلة',
        ownerId: 'owner_1',
        ownerName: 'أحمد محمد',
        commercialRegistrationNo: 'CR123456',
        address: 'شارع الملك فهد',
        phone: '0123456789',
        email: 'info@family-restaurant.com',
        branchIds: ['branch_1', 'branch_2'],
        isActive: true,
        subscriptionEndDate: DateTime.now().add(const Duration(days: 365)),
        createdAt: DateTime.now().subtract(const Duration(days: 30)),
        updatedAt: DateTime.now(),
        cuisineType: 'شرقي',
        rating: 4.5,
        reviewCount: 120,
        workingHours: {
          'الأحد': const WorkingHours(
            openTime: TimeOfDay(hour: 9, minute: 0),
            closeTime: TimeOfDay(hour: 23, minute: 0),
            isOpen: true,
          ),
          'الاثنين': const WorkingHours(
            openTime: TimeOfDay(hour: 9, minute: 0),
            closeTime: TimeOfDay(hour: 23, minute: 0),
            isOpen: true,
          ),
          'الثلاثاء': const WorkingHours(
            openTime: TimeOfDay(hour: 9, minute: 0),
            closeTime: TimeOfDay(hour: 23, minute: 0),
            isOpen: true,
          ),
          'الأربعاء': const WorkingHours(
            openTime: TimeOfDay(hour: 9, minute: 0),
            closeTime: TimeOfDay(hour: 23, minute: 0),
            isOpen: true,
          ),
          'الخميس': const WorkingHours(
            openTime: TimeOfDay(hour: 9, minute: 0),
            closeTime: TimeOfDay(hour: 23, minute: 0),
            isOpen: true,
          ),
          'الجمعة': const WorkingHours(
            openTime: TimeOfDay(hour: 14, minute: 0),
            closeTime: TimeOfDay(hour: 23, minute: 0),
            isOpen: true,
          ),
          'السبت': const WorkingHours(
            openTime: TimeOfDay(hour: 9, minute: 0),
            closeTime: TimeOfDay(hour: 23, minute: 0),
            isOpen: true,
          ),
        },
        location: const Location(
          latitude: 24.7136,
          longitude: 46.6753,
          formattedAddress: 'شارع الملك فهد، الرياض، المملكة العربية السعودية',
          city: 'الرياض',
          area: 'الملز',
          street: 'شارع الملك فهد',
          buildingNo: '123',
        ),
        images: [
          'https://example.com/restaurant1.jpg',
          'https://example.com/restaurant2.jpg',
        ],
        isMonitored: true,
        activeCamerasCount: 5,
      );

      emit(DashboardLoaded(
        stats: stats,
        userType: userType,
        currentRestaurantId: currentRestaurantId,
        currentRestaurant: currentRestaurant,
      ));
    } catch (e) {
      emit(DashboardError(e.toString()));
    }
  }
} 