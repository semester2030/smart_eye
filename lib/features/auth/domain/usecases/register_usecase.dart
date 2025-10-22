import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/user.dart';
import '../entities/user_type.dart';
import '../repositories/auth_repository.dart';

class RegisterUseCase implements UseCase<User, RegisterParams> {
  final AuthRepository repository;

  RegisterUseCase(this.repository);

  @override
  Future<Either<Failure, User>> call(RegisterParams params) async {
    return await repository.register(
      email: params.email,
      password: params.password,
      name: params.name,
      userType: params.userType,
      phoneNumber: params.phoneNumber,
    );
  }
}

class RegisterParams extends Equatable {
  final String email;
  final String password;
  final String name;
  final UserType userType;
  final String phoneNumber;

  const RegisterParams({
    required this.email,
    required this.password,
    required this.name,
    required this.userType,
    required this.phoneNumber,
  });

  @override
  List<Object?> get props => [
        email,
        password,
        name,
        userType,
        phoneNumber,
      ];
} 
