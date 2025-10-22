import 'package:dartz/dartz.dart';
import '../entities/user.dart';
import '../entities/user_type.dart';
import '../../../../core/error/failures.dart';

abstract class AuthRepository {
  Future<Either<Failure, User>> login({
    required String email,
    required String password,
  });

  Future<Either<Failure, User>> register({
    required String email,
    required String name,
    required String password,
    required String phoneNumber,
    required UserType userType,
  });

  Future<Either<Failure, void>> forgotPassword(String email);
  
  Future<Either<Failure, void>> verifyOtp({
    required String email,
    required String otp,
  });

  Future<Either<Failure, void>> resetPassword({
    required String email,
    required String newPassword,
    required String otp,
  });

  Future<Either<Failure, void>> logout();
  
  Future<Either<Failure, User>> getCurrentUser();
  
  Future<Either<Failure, bool>> isLoggedIn();

  Future<Either<Failure, void>> updateUserProfile({
    required String name,
    required String phoneNumber,
    Map<String, dynamic>? metadata,
  });

  Future<Either<Failure, void>> changePassword({
    required String currentPassword,
    required String newPassword,
  });
} 
