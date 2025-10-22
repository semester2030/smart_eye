import 'package:dio/dio.dart';
import '../../errors/exceptions/network_exceptions.dart';

class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        throw NetworkTimeoutException();
      
      case DioExceptionType.badResponse:
        switch (err.response?.statusCode) {
          case 400:
            throw BadRequestException(err.response?.data['message']);
          case 401:
            throw UnauthorizedException(err.response?.data['message']);
          case 403:
            throw ForbiddenException(err.response?.data['message']);
          case 404:
            throw NotFoundException(err.response?.data['message']);
          case 500:
            throw ServerException(err.response?.data['message']);
          default:
            throw NetworkException(err.response?.data['message']);
        }
      
      case DioExceptionType.cancel:
        break;
      
      case DioExceptionType.unknown:
        throw NoInternetConnectionException();
      
      default:
        throw NetworkException(err.response?.data['message']);
    }
    
    handler.next(err);
  }
} 