import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Secure storage service for sensitive data
/// خدمة التخزين الآمن للبيانات الحساسة
class SecureStorage {
  final FlutterSecureStorage _storage;
  
  SecureStorage(this._storage);
  
  /// Save token
  /// حفظ التوكن
  Future<void> saveToken(String token) async {
    await _storage.write(key: 'auth_token', value: token);
  }
  
  /// Get token
  /// الحصول على التوكن
  Future<String?> getToken() async {
    return await _storage.read(key: 'auth_token');
  }
  
  /// Delete token
  /// حذف التوكن
  Future<void> deleteToken() async {
    await _storage.delete(key: 'auth_token');
  }
  
  /// Save user ID
  /// حفظ معرف المستخدم
  Future<void> saveUserId(String userId) async {
    await _storage.write(key: 'user_id', value: userId);
  }
  
  /// Get user ID
  /// الحصول على معرف المستخدم
  Future<String?> getUserId() async {
    return await _storage.read(key: 'user_id');
  }
  
  /// Clear all
  /// مسح كل شيء
  Future<void> clearAll() async {
    await _storage.deleteAll();
  }
}

