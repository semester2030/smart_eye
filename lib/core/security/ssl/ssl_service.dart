import 'dart:io';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'ssl_pinning.dart';

class SslService {
  final Dio _dio;
  final SslPinning _sslPinning;
  
  SslService() : 
    _dio = Dio(),
    _sslPinning = SslPinning();

  Future<void> initialize() async {
    // Configure SSL pinning
    _sslPinning.loadPredefinedCertificates();
    
    // Configure Dio client
    _dio.options = BaseOptions(
      validateStatus: (status) => status! < 500,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
    );

    // Add SSL certificate verification
    if (_dio.httpClientAdapter is IOHttpClientAdapter) {
      (_dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () {
        final client = HttpClient()
          ..badCertificateCallback = (cert, host, port) {
            return _sslPinning.isValidCertificate(cert);
          };
        return client;
      };
    }
  }

  // Make a secure GET request
  Future<Response<T>> secureGet<T>(
    String url, {
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    ValidateStatus? validateStatus,
  }) async {
    try {
      final response = await _dio.get<T>(
        url,
        queryParameters: queryParameters,
        options: Options(
          headers: headers,
          validateStatus: validateStatus,
        ),
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  // Make a secure POST request
  Future<Response<T>> securePost<T>(
    String url, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    ValidateStatus? validateStatus,
  }) async {
    try {
      final response = await _dio.post<T>(
        url,
        data: data,
        queryParameters: queryParameters,
        options: Options(
          headers: headers,
          validateStatus: validateStatus,
        ),
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  // Add a trusted certificate
  void addTrustedCertificate(String certificateHash) {
    _sslPinning.addCertificateHash(certificateHash);
  }

  // Remove a trusted certificate
  void removeTrustedCertificate(String certificateHash) {
    _sslPinning.removeCertificateHash(certificateHash);
  }

  // Get list of trusted certificates
  List<String> get trustedCertificates => _sslPinning.trustedCertificates;

  // Clear all trusted certificates
  void clearTrustedCertificates() {
    _sslPinning.clearTrustedCertificates();
  }

  // Verify a specific certificate
  bool verifyCertificate(X509Certificate certificate) {
    return _sslPinning.isValidCertificate(certificate);
  }

  static HttpClient createSecureHttpClient() {
    final httpClient = HttpClient();
    httpClient.badCertificateCallback = (cert, host, port) => true;
    httpClient.connectionTimeout = const Duration(seconds: 30);
    httpClient.idleTimeout = const Duration(seconds: 30);
    return httpClient;
  }

  static Future<SecurityContext> createSecurityContext() async {
    final securityContext = SecurityContext.defaultContext;
    // Add your certificates here if needed
    return securityContext;
  }
} 