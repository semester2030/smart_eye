import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../network/api_client.dart';
import '../services/auth_service.dart';
import '../storage/local_storage.dart';

@module
abstract class NetworkModule {
  static Dio get dio {
    return Dio(BaseOptions(
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      sendTimeout: const Duration(seconds: 30),
    ));
  }

  static ApiClient get apiClient => ApiClient();
}

@module
abstract class StorageModule {
  static LocalStorage get localStorage => LocalStorage.instance;
}

@module
abstract class ServiceModule {
  static AuthService get authService => AuthService.instance;
}

// Repository Module
@module
abstract class RepositoryModule {
  // Add your repositories here as static getters
  // Example:
  // static UserRepository get userRepository => UserRepository(getIt<ApiClient>());
}

// Bloc Module
@module
abstract class BlocModule {
  // Add your blocs here as static getters
  // Example:
  // static AuthBloc authBloc(AuthRepository repo) => AuthBloc(repo);
}

// Use Case Module
@module
abstract class UseCaseModule {
  // Add your use cases here as static getters
  // Example:
  // static LoginUseCase get loginUseCase => LoginUseCase(getIt<AuthRepository>());
} 
