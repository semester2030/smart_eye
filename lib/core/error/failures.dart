import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String message;

  const Failure(this.message);

  @override
  List<Object?> get props => [message];
}

class ServerFailure extends Failure {
  const ServerFailure([String message = 'حدث خطأ في الخادم']) : super(message);
}

class NetworkFailure extends Failure {
  const NetworkFailure([String message = 'لا يوجد اتصال بالإنترنت']) : super(message);
}

class CacheFailure extends Failure {
  const CacheFailure([String message = 'حدث خطأ في التخزين المحلي']) : super(message);
}

class ProcessingFailure extends Failure {
  const ProcessingFailure([String message = 'فشل في معالجة البيانات']) : super(message);
}

class ValidationFailure extends Failure {
  const ValidationFailure(String message) : super(message);
}

class AuthenticationFailure extends Failure {
  const AuthenticationFailure(String message, {String? code}) : super(message);
}

class AuthorizationFailure extends Failure {
  const AuthorizationFailure(String message, {String? code}) : super(message);
}

class UnknownFailure extends Failure {
  const UnknownFailure(String message, {String? code}) : super(message);
} 