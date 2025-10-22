class NetworkException implements Exception {
  final String? message;
  NetworkException([this.message]);
}

class NetworkTimeoutException extends NetworkException {
  NetworkTimeoutException([String? message]) : super(message ?? 'Connection timeout');
}

class BadRequestException extends NetworkException {
  BadRequestException([String? message]) : super(message ?? 'Bad request');
}

class UnauthorizedException extends NetworkException {
  UnauthorizedException([String? message]) : super(message ?? 'Unauthorized');
}

class ForbiddenException extends NetworkException {
  ForbiddenException([String? message]) : super(message ?? 'Access denied');
}

class NotFoundException extends NetworkException {
  NotFoundException([String? message]) : super(message ?? 'Not found');
}

class ServerException extends NetworkException {
  ServerException([String? message]) : super(message ?? 'Server error');
}

class NoInternetConnectionException extends NetworkException {
  NoInternetConnectionException([String? message]) 
    : super(message ?? 'No internet connection');
} 