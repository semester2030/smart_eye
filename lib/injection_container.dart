import 'package:get_it/get_it.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:smart_eye/core/config/environment/environment.dart';
import 'package:smart_eye/core/network/network_info.dart';
import 'package:smart_eye/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:smart_eye/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:smart_eye/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:smart_eye/features/auth/domain/repositories/auth_repository.dart';
import 'package:smart_eye/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:smart_eye/features/reports/presentation/bloc/report_bloc.dart';
import 'package:smart_eye/features/reports/domain/usecases/generate_report_usecase.dart';
import 'package:smart_eye/features/reports/domain/repositories/report_repository.dart';
import 'package:smart_eye/features/reports/data/repositories/report_repository_impl.dart';
import 'package:smart_eye/features/reports/data/datasources/report_remote_data_source.dart';
import 'package:smart_eye/features/restaurants/data/datasources/restaurant_remote_data_source.dart';
import 'package:smart_eye/features/restaurants/data/repositories/restaurant_repository_impl.dart';
import 'package:smart_eye/features/restaurants/domain/repositories/restaurant_repository.dart';
import 'package:smart_eye/features/restaurants/presentation/bloc/restaurant_bloc.dart';
import 'package:smart_eye/features/restaurants/domain/usecases/get_restaurants.dart';
import 'package:smart_eye/features/restaurants/domain/usecases/get_restaurant.dart';
import 'package:smart_eye/features/restaurants/domain/usecases/get_restaurants_by_owner.dart';
import 'package:smart_eye/features/restaurants/domain/usecases/create_restaurant.dart';
import 'package:smart_eye/features/restaurants/domain/usecases/update_restaurant.dart';
import 'package:smart_eye/features/restaurants/domain/usecases/toggle_restaurant_status.dart';
import 'package:smart_eye/features/restaurants/domain/usecases/update_monitoring_status.dart';
import 'package:smart_eye/features/monitoring/presentation/bloc/monitoring_bloc.dart';
import 'package:smart_eye/features/monitoring/presentation/bloc/camera_bloc.dart';
import 'package:smart_eye/features/monitoring/presentation/bloc/hygiene_bloc.dart';
import 'package:smart_eye/features/monitoring/presentation/bloc/safety_bloc.dart';
import 'package:smart_eye/features/monitoring/domain/repositories/monitoring_repository.dart';
import 'package:smart_eye/features/monitoring/domain/repositories/camera_repository.dart';
import 'package:smart_eye/features/monitoring/domain/repositories/hygiene_repository.dart';
import 'package:smart_eye/features/monitoring/domain/repositories/safety_repository.dart';
import 'package:smart_eye/features/monitoring/domain/usecases/monitoring_usecases.dart' as monitoring;
import 'package:smart_eye/features/monitoring/domain/usecases/camera_usecases.dart' as camera;
import 'package:smart_eye/features/monitoring/domain/usecases/hygiene_usecases.dart' as hygiene;
import 'package:smart_eye/features/monitoring/domain/usecases/safety_usecases.dart' as safety;
import 'package:smart_eye/features/monitoring/data/repositories/monitoring_repository_impl.dart';
import 'package:smart_eye/features/monitoring/data/repositories/camera_repository_impl.dart';
import 'package:smart_eye/features/monitoring/data/repositories/hygiene_repository_impl.dart';
import 'package:smart_eye/features/monitoring/data/repositories/safety_repository_impl.dart';
import 'package:smart_eye/features/monitoring/data/datasources/monitoring_data_source.dart';
import 'package:smart_eye/features/monitoring/data/datasources/monitoring_data_source_impl.dart';
import 'package:smart_eye/features/monitoring/data/datasources/camera_data_source.dart';
import 'package:smart_eye/features/monitoring/data/datasources/camera_data_source_impl.dart';
import 'package:smart_eye/features/monitoring/data/datasources/hygiene_data_source.dart';
import 'package:smart_eye/features/monitoring/data/datasources/hygiene_data_source_impl.dart';
import 'package:smart_eye/features/monitoring/data/datasources/safety_data_source.dart';
import 'package:smart_eye/features/monitoring/data/datasources/safety_data_source_impl.dart';
import 'package:smart_eye/features/monitoring/presentation/bloc/violation_bloc.dart';
import 'package:smart_eye/features/monitoring/domain/repositories/violation_repository.dart';
import 'package:smart_eye/features/monitoring/data/repositories/violation_repository_impl.dart';
import 'package:smart_eye/features/monitoring/data/datasources/violation_data_source.dart';
import 'package:smart_eye/features/monitoring/data/datasources/violation_data_source_impl.dart';
import 'package:smart_eye/features/staff/presentation/bloc/staff_bloc.dart';
import 'package:smart_eye/features/staff/domain/repositories/staff_repository.dart';
import 'package:smart_eye/features/staff/data/repositories/staff_repository_impl.dart';
import 'package:smart_eye/features/staff/data/datasources/staff_remote_data_source.dart';
import 'package:smart_eye/features/staff/domain/usecases/add_staff.dart';
import 'package:smart_eye/features/staff/domain/usecases/delete_staff.dart';
import 'package:smart_eye/features/staff/domain/usecases/get_staff_by_id.dart';
import 'package:smart_eye/features/staff/domain/usecases/get_staff_list.dart';
import 'package:smart_eye/features/staff/domain/usecases/update_staff.dart';
import 'package:smart_eye/features/staff/domain/usecases/update_staff_performance.dart';
import 'package:smart_eye/features/staff/domain/usecases/update_staff_schedule.dart';
import 'package:smart_eye/features/services/presentation/bloc/services_bloc.dart';
import 'package:smart_eye/features/notifications/data/datasources/notification_data_source.dart';
import 'package:smart_eye/features/notifications/data/datasources/notification_data_source_impl.dart';
import 'package:smart_eye/features/notifications/data/repositories/notification_repository_impl.dart';
import 'package:smart_eye/features/notifications/domain/repositories/notification_repository.dart';
import 'package:smart_eye/features/notifications/domain/usecases/get_notifications_usecase.dart';
import 'package:smart_eye/features/notifications/presentation/bloc/notification_bloc.dart';
import 'package:smart_eye/features/subscriptions/data/datasources/payment_data_source.dart';
import 'package:smart_eye/features/subscriptions/data/repositories/payment_repository_impl.dart';
import 'package:smart_eye/features/subscriptions/domain/repositories/payment_repository.dart';
import 'package:smart_eye/features/subscriptions/domain/usecases/get_transaction_history_usecase.dart';
import 'package:smart_eye/features/subscriptions/domain/usecases/process_payment_usecase.dart';
import 'package:smart_eye/features/subscriptions/presentation/bloc/subscription_bloc.dart';
import 'package:smart_eye/features/service/data/datasources/service_datasource.dart';
import 'package:smart_eye/features/service/data/repositories/service_repository_impl.dart';
import 'package:smart_eye/features/service/domain/repositories/service_repository.dart';
import 'package:smart_eye/core/storage/secure_storage.dart';
import 'package:smart_eye/core/storage/cache_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_eye/features/cameras/data/datasources/camera_datasource.dart' as cameras_feature;
import 'package:smart_eye/features/cameras/data/repositories/camera_repository_impl.dart' as cameras_feature;
import 'package:smart_eye/features/cameras/domain/repositories/camera_repository.dart' as cameras_feature;
import 'package:smart_eye/features/cameras/domain/usecases/get_cameras_usecase.dart';
import 'package:smart_eye/features/cameras/domain/usecases/add_camera_usecase.dart';
import 'package:smart_eye/features/cameras/domain/usecases/discover_cameras_usecase.dart';
import 'package:smart_eye/features/cameras/domain/usecases/test_camera_connection_usecase.dart';
import 'package:smart_eye/features/cameras/domain/usecases/delete_camera_usecase.dart';
import 'package:smart_eye/features/cameras/presentation/bloc/camera_bloc.dart' as cameras_feature;

final sl = GetIt.instance;

Future<void> init() async {
  // Blocs
  sl.registerFactory(() => AuthBloc(repository: sl()));
  sl.registerFactory(() => ViolationBloc(repository: sl()));
  sl.registerFactory(() => ServicesBloc());
  sl.registerFactory(
    () => MonitoringBloc(
      startLiveMonitoring: sl(),
      pauseStreaming: sl(),
      resumeStreaming: sl(),
      startRecording: sl(),
      stopRecording: sl(),
      startMovementTracking: sl(),
      pauseMovementTracking: sl(),
      resumeMovementTracking: sl(),
      startQueueAnalysis: sl(),
      pauseQueueAnalysis: sl(),
      resumeQueueAnalysis: sl(),
    ),
  );
  sl.registerFactory(
    () => StaffBloc(
      addStaff: sl<AddStaffUseCase>(),
      deleteStaff: sl<DeleteStaffUseCase>(),
      getStaffById: sl<GetStaffByIdUseCase>(),
      getStaffList: sl<GetStaffListUseCase>(),
      updateStaff: sl<UpdateStaffUseCase>(),
      updateStaffPerformance: sl<UpdateStaffPerformanceUseCase>(),
      updateStaffSchedule: sl<UpdateStaffScheduleUseCase>(),
    ),
  );
  sl.registerFactory(
    () => ReportBloc(
      generateReportUseCase: sl(),
    ),
  );
  sl.registerFactory(
    () => RestaurantBloc(
      getRestaurants: sl(),
      getRestaurant: sl(),
      getRestaurantsByOwner: sl(),
      createRestaurant: sl(),
      updateRestaurant: sl(),
      toggleRestaurantStatus: sl(),
      updateMonitoringStatus: sl(),
    ),
  );
  
  // Monitoring Blocs
  sl.registerFactory(
    () => CameraBloc(
      getCameraSchedules: sl(),
      addCameraSchedule: sl(),
      updateCameraSchedule: sl(),
      deleteCameraSchedule: sl(),
      startRecording: sl(),
      stopRecording: sl(),
    ),
  );

  sl.registerFactory(
    () => HygieneBloc(
      startHygieneMonitoring: sl(),
      stopHygieneMonitoring: sl(),
    ),
  );

  sl.registerFactory(
    () => SafetyBloc(
      startSafetyMonitoring: sl(),
      stopSafetyMonitoring: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetRestaurantsUseCase(sl()));
  sl.registerLazySingleton(() => GetRestaurantUseCase(sl()));
  sl.registerLazySingleton(() => GetRestaurantsByOwnerUseCase(sl()));
  sl.registerLazySingleton(() => CreateRestaurantUseCase(sl()));
  sl.registerLazySingleton(() => UpdateRestaurantUseCase(sl()));
  sl.registerLazySingleton(() => ToggleRestaurantStatusUseCase(sl()));
  sl.registerLazySingleton(() => UpdateMonitoringStatusUseCase(sl()));
  sl.registerLazySingleton(() => GenerateReportUseCase(sl()));

  // Monitoring Use Cases
  sl.registerLazySingleton(() => monitoring.StartLiveMonitoring(sl()));
  sl.registerLazySingleton(() => monitoring.PauseStreaming(sl()));
  sl.registerLazySingleton(() => monitoring.ResumeStreaming(sl()));
  sl.registerLazySingleton(() => monitoring.StartRecording(sl()));
  sl.registerLazySingleton(() => monitoring.StopRecording(sl()));
  sl.registerLazySingleton(() => monitoring.StartMovementTracking(sl()));
  sl.registerLazySingleton(() => monitoring.PauseMovementTracking(sl()));
  sl.registerLazySingleton(() => monitoring.ResumeMovementTracking(sl()));
  sl.registerLazySingleton(() => monitoring.StartQueueAnalysis(sl()));
  sl.registerLazySingleton(() => monitoring.PauseQueueAnalysis(sl()));
  sl.registerLazySingleton(() => monitoring.ResumeQueueAnalysis(sl()));

  // Camera Use Cases
  sl.registerLazySingleton(() => camera.GetCameraSchedules(sl()));
  sl.registerLazySingleton(() => camera.AddCameraSchedule(sl()));
  sl.registerLazySingleton(() => camera.UpdateCameraSchedule(sl()));
  sl.registerLazySingleton(() => camera.DeleteCameraSchedule(sl()));
  sl.registerLazySingleton(() => camera.StartRecording(sl()));
  sl.registerLazySingleton(() => camera.StopRecording(sl()));

  // Hygiene Use Cases
  sl.registerLazySingleton(() => hygiene.StartHygieneMonitoring(sl()));
  sl.registerLazySingleton(() => hygiene.StopHygieneMonitoring(sl()));
  sl.registerLazySingleton(() => hygiene.RefreshHygieneMonitoring(sl()));

  // Safety Use Cases
  sl.registerLazySingleton(() => safety.StartSafetyMonitoring(sl()));
  sl.registerLazySingleton(() => safety.StopSafetyMonitoring(sl()));
  sl.registerLazySingleton(() => safety.RefreshSafetyMonitoring(sl()));

  // Repositories
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
    ),
  );
  
  sl.registerLazySingleton<ViolationRepository>(
    () => ViolationRepositoryImpl(
      dataSource: sl(),
      networkInfo: sl(),
    ),
  );
  
  sl.registerLazySingleton<RestaurantRepository>(
    () => RestaurantRepositoryImpl(
      remoteDataSource: sl<RestaurantRemoteDataSource>(),
      networkInfo: sl<NetworkInfo>(),
    ),
  );

  // Monitoring Repositories
  sl.registerLazySingleton<MonitoringRepository>(
    () => MonitoringRepositoryImpl(
      sl<MonitoringDataSource>(),
    ),
  );

  sl.registerLazySingleton<CameraRepository>(
    () => CameraRepositoryImpl(
      dataSource: sl<CameraDataSource>(),
    ),
  );

  sl.registerLazySingleton<HygieneRepository>(
    () => HygieneRepositoryImpl(
      dataSource: sl<HygieneDataSource>(),
      networkInfo: sl<NetworkInfo>(),
    ),
  );

  sl.registerLazySingleton<SafetyRepository>(
    () => SafetyRepositoryImpl(
      dataSource: sl<SafetyDataSource>(),
      networkInfo: sl<NetworkInfo>(),
    ),
  );

  sl.registerLazySingleton<ReportRepository>(
    () => ReportRepositoryImpl(
      remoteDataSource: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(
      auth: sl(),
      firestore: sl(),
    ),
  );

  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(
      secureStorage: sl(),
    ),
  );

  sl.registerLazySingleton<ViolationDataSource>(() => ViolationDataSourceImpl());

  sl.registerLazySingleton<RestaurantRemoteDataSource>(
    () => RestaurantRemoteDataSourceImpl(
      client: sl(),
      baseUrl: '${EnvironmentConfig.baseUrl}/restaurants',
    ),
  );

  // Monitoring Data Sources
  sl.registerLazySingleton<MonitoringDataSource>(
    () => MonitoringDataSourceImpl(
      client: sl(),
      baseUrl: '${EnvironmentConfig.baseUrl}/monitoring',
    ),
  );

  sl.registerLazySingleton<CameraDataSource>(
    () => CameraDataSourceImpl(
      client: sl(),
      baseUrl: '${EnvironmentConfig.baseUrl}/cameras',
    ),
  );

  sl.registerLazySingleton<HygieneDataSource>(
    () => HygieneDataSourceImpl(
      client: sl(),
      baseUrl: '${EnvironmentConfig.baseUrl}/hygiene',
    ),
  );

  sl.registerLazySingleton<SafetyDataSource>(
    () => SafetyDataSourceImpl(
      client: sl(),
      baseUrl: '${EnvironmentConfig.baseUrl}/safety',
    ),
  );

  sl.registerLazySingleton<ReportRemoteDataSource>(
    () => ReportRemoteDataSourceImpl(),
  );

  // Core
  sl.registerLazySingleton(() => Connectivity());
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()));

  // External
  sl.registerLazySingleton(() => FirebaseAuth.instance);
  sl.registerLazySingleton(() => FirebaseFirestore.instance);
  sl.registerLazySingleton(() => const FlutterSecureStorage());
  sl.registerLazySingleton(() => http.Client());
  sl.registerLazySingleton(() => InternetConnectionChecker());

  // Staff Use Cases
  sl.registerLazySingleton(() => AddStaffUseCase(sl<StaffRepository>()));
  sl.registerLazySingleton(() => DeleteStaffUseCase(sl<StaffRepository>()));
  sl.registerLazySingleton(() => GetStaffByIdUseCase(sl<StaffRepository>()));
  sl.registerLazySingleton(() => GetStaffListUseCase(sl<StaffRepository>()));
  sl.registerLazySingleton(() => UpdateStaffUseCase(sl<StaffRepository>()));
  sl.registerLazySingleton(() => UpdateStaffPerformanceUseCase(sl<StaffRepository>()));
  sl.registerLazySingleton(() => UpdateStaffScheduleUseCase(sl<StaffRepository>()));

  // Staff Repository
  sl.registerLazySingleton<StaffRepository>(
    () => StaffRepositoryImpl(
      remoteDataSource: sl<StaffRemoteDataSource>(),
      networkInfo: sl<NetworkInfo>(),
    ),
  );

  // Staff Data Source
  sl.registerLazySingleton<StaffRemoteDataSource>(
    () => StaffRemoteDataSourceImpl(
      client: sl(),
      baseUrl: '${EnvironmentConfig.baseUrl}/staff',
    ),
  );

  // Notification Dependencies
  sl.registerLazySingleton<NotificationDataSource>(
    () => NotificationDataSourceImpl(),
  );

  sl.registerLazySingleton<NotificationRepository>(
    () => NotificationRepositoryImpl(sl()),
  );

  sl.registerLazySingleton(
    () => GetNotificationsUseCase(sl()),
  );

  sl.registerFactory(
    () => NotificationBloc(
      getNotificationsUseCase: sl(),
    ),
  );

  // Subscriptions dependencies
  sl.registerLazySingleton<PaymentDataSource>(() => PaymentDataSourceImpl());
  sl.registerLazySingleton<PaymentRepository>(() => PaymentRepositoryImpl(sl()));
  sl.registerLazySingleton(() => GetTransactionHistoryUseCase(sl()));
  sl.registerLazySingleton(() => ProcessPaymentUseCase(sl()));
  sl.registerFactory(() => SubscriptionBloc(getHistory: sl(), processPayment: sl()));

  // Service Quality Dependencies
  sl.registerLazySingleton<ServiceDataSource>(() => ServiceDataSourceImpl());
  sl.registerLazySingleton<ServiceRepository>(
    () => ServiceRepositoryImpl(dataSource: sl()),
  );

  // Core Storage Dependencies
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => sharedPreferences);
  sl.registerLazySingleton(() => SecureStorage(sl()));
  sl.registerLazySingleton(() => CacheManager(sl()));

  // Camera Management Dependencies (cameras feature)
  // Camera Management Bloc
  sl.registerFactory(
    () => cameras_feature.CameraBloc(
      getCamerasUseCase: sl(),
      addCameraUseCase: sl(),
      discoverCamerasUseCase: sl(),
      testCameraConnectionUseCase: sl(),
      deleteCameraUseCase: sl(),
      repository: sl(),
    ),
  );

  // Camera Management Use Cases
  sl.registerLazySingleton(() => GetCamerasUseCase(sl()));
  sl.registerLazySingleton(() => AddCameraUseCase(sl()));
  sl.registerLazySingleton(() => DiscoverCamerasUseCase(sl()));
  sl.registerLazySingleton(() => TestCameraConnectionUseCase(sl()));
  sl.registerLazySingleton(() => DeleteCameraUseCase(sl()));

  // Camera Management Repository
  sl.registerLazySingleton<cameras_feature.CameraRepository>(
    () => cameras_feature.CameraRepositoryImpl(dataSource: sl()),
  );

  // Camera Management Data Source
  sl.registerLazySingleton<cameras_feature.CameraDataSource>(
    () => cameras_feature.CameraDataSourceImpl(),
  );
} 
