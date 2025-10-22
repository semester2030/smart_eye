class ServerException implements Exception {
  final String message;
  final int? statusCode;
  final dynamic data;

  const ServerException(this.message, {this.statusCode, this.data});

  @override
  String toString() => 'ServerException: $message${statusCode != null ? ' (Status: $statusCode)' : ''}';
}

class CacheException implements Exception {
  final String message;
  final dynamic data;

  const CacheException(this.message, {this.data});

  @override
  String toString() => 'CacheException: $message';
} 