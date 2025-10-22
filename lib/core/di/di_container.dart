import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import '../storage/local_storage.dart';
import 'modules.dart';

final getIt = GetIt.instance;

@InjectableInit()
Future<void> configureDependencies() async {
  // Initialize core services
  final localStorage = LocalStorage.instance;
  await localStorage.init();
  getIt.registerSingleton<LocalStorage>(localStorage);
  
  // Register dependencies using factory methods
  _registerNetworkDependencies();
  _registerStorageDependencies();
  _registerServiceDependencies();
  _registerRepositoryDependencies();
  _registerBlocDependencies();
  _registerUseCaseDependencies();
}

void _registerNetworkDependencies() {
  // Register network related dependencies
  getIt.registerLazySingleton(() => NetworkModule.dio);
  getIt.registerLazySingleton(() => NetworkModule.apiClient);
}

void _registerStorageDependencies() {
  // Register storage related dependencies
  getIt.registerLazySingleton(() => StorageModule.localStorage);
}

void _registerServiceDependencies() {
  // Register service related dependencies
  getIt.registerLazySingleton(() => ServiceModule.authService);
}

void _registerRepositoryDependencies() {
  // Register repositories
  // Example:
  // getIt.registerLazySingleton(() => RepositoryModule.userRepository);
}

void _registerBlocDependencies() {
  // Register blocs
  // Example:
  // getIt.registerFactory(() => BlocModule.authBloc(getIt()));
}

void _registerUseCaseDependencies() {
  // Register use cases
  // Example:
  // getIt.registerLazySingleton(() => UseCaseModule.loginUseCase);
}

// Register third party services that can't be annotated
@module
abstract class ThirdPartyServices {
  // Add third party services here
  // Example:
  // @lazySingleton
  // Dio get dio => Dio();
}

// Helper function to reset dependencies (useful for testing)
Future<void> resetDependencies() async {
  await getIt.reset();
  await configureDependencies();
} 
