import 'package:dartz/dartz.dart';
import '../../domain/entities/user.dart';
import '../../domain/entities/user_type.dart' as user_type;
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_data_source.dart';
import '../datasources/auth_remote_data_source.dart';
import '../../../../core/error/failures.dart';
import '../models/user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, User>> login({required String email, required String password}) async {
    try {
      final user = await remoteDataSource.login(email, password);
      await localDataSource.cacheUser(UserModel.fromEntity(user));
      return Right(user);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, User>> register({
    required String email,
    required String name,
    required String password,
    required String phoneNumber,
    required user_type.UserType userType,
  }) async {
    try {
      final user = await remoteDataSource.register(
        email,
        password,
        name,
        phoneNumber,
        userType,
      );
      await localDataSource.cacheUser(UserModel.fromEntity(user));
      return Right(user);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> forgotPassword(String email) async {
    try {
      await remoteDataSource.forgotPassword(email);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> verifyOtp({required String email, required String otp}) async {
    try {
      await remoteDataSource.verifyOtp(email, otp);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> resetPassword({
    required String email,
    required String newPassword,
    required String otp,
  }) async {
    try {
      await remoteDataSource.resetPassword(email, newPassword, otp);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await remoteDataSource.logout();
      await localDataSource.clearUser();
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, User>> getCurrentUser() async {
    try {
      final user = await remoteDataSource.getCurrentUser();
      if (user != null) {
        await localDataSource.cacheUser(UserModel.fromEntity(user));
        return Right(user);
      }
      return Left(CacheFailure('No user found'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateUserProfile({
    required String name,
    required String phoneNumber,
    Map<String, dynamic>? metadata,
  }) async {
    try {
      await remoteDataSource.updateProfile(
        name: name,
        phoneNumber: phoneNumber,
        metadata: metadata,
      );
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    try {
      await remoteDataSource.changePassword(
        currentPassword: currentPassword,
        newPassword: newPassword,
      );
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> isLoggedIn() async {
    try {
      final user = await localDataSource.getLastLoggedInUser();
      return Right(user != null);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }
} 
