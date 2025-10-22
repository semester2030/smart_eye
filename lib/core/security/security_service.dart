import 'dart:io';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'biometric/biometric_service.dart';
import 'encryption/encryption_service.dart';
import 'ssl/ssl_service.dart';

class SecurityService {
  static SecurityService? _instance;
  static SecurityService get instance => _instance ??= SecurityService._();

  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();
  final BiometricService _biometricService = BiometricService();
  final EncryptionService _encryptionService = EncryptionService();
  final SslService _sslService = SslService();

  SecurityService._();

  // Secure Storage Methods
  Future<void> writeSecureData(String key, String value) async {
    await _secureStorage.write(key: key, value: value);
  }

  Future<String?> readSecureData(String key) async {
    return await _secureStorage.read(key: key);
  }

  Future<void> deleteSecureData(String key) async {
    await _secureStorage.delete(key: key);
  }

  // Biometric Methods
  Future<bool> isBiometricAvailable() async {
    return await _biometricService.isBiometricAvailable();
  }

  Future<bool> authenticateWithBiometrics() async {
    return await _biometricService.authenticate();
  }

  // Encryption Methods
  String encryptData(String data) {
    return _encryptionService.encrypt(data);
  }

  String decryptData(String encryptedData) {
    return _encryptionService.decrypt(encryptedData);
  }

  // SSL Methods
  Future<void> initializeSsl() async {
    await _sslService.initialize();
  }

  bool verifySslCertificate(X509Certificate certificate) {
    return _sslService.verifyCertificate(certificate);
  }
} 