import 'package:get_it/get_it.dart';
import '../data/datasources/notification_data_source.dart';
import '../data/datasources/notification_data_source_impl.dart';
import '../data/repositories/notification_repository_impl.dart';
import '../domain/repositories/notification_repository.dart';
import '../domain/usecases/get_notifications_usecase.dart';
import '../presentation/bloc/notification_bloc.dart';

void setupNotificationDependencies() {
  final getIt = GetIt.instance;

  // DataSource
  getIt.registerLazySingleton<NotificationDataSource>(
    () => NotificationDataSourceImpl(),
  );

  // Repository
  getIt.registerLazySingleton<NotificationRepository>(
    () => NotificationRepositoryImpl(getIt()),
  );

  // UseCases
  getIt.registerLazySingleton(
    () => GetNotificationsUseCase(getIt()),
  );

  // Bloc
  getIt.registerFactory(
    () => NotificationBloc(
      getNotificationsUseCase: getIt(),
    ),
  );
} 