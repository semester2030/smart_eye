import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../../../core/error/exceptions.dart';
import '../models/user_model.dart';

abstract class AuthLocalDataSource {
  Future<void> cacheUser(UserModel user);
  Future<UserModel?> getLastLoggedInUser();
  Future<void> clearUser();
  Future<void> saveToken(String token);
  Future<String?> getToken();
  Future<void> deleteToken();
  Future<void> saveUserId(String userId);
  Future<String?> getUserId();
  Future<void> deleteUserId();
  Future<void> saveUserType(String userType);
  Future<String?> getUserType();
  Future<void> deleteUserType();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final FlutterSecureStorage secureStorage;

  AuthLocalDataSourceImpl({required this.secureStorage});

  static const String USER_KEY = 'CACHED_USER';
  static const String TOKEN_KEY = 'AUTH_TOKEN';

  @override
  Future<void> cacheUser(UserModel user) async {
    try {
      await secureStorage.write(
        key: USER_KEY,
        value: json.encode(user.toJson()),
      );
    } catch (e) {
      throw CacheException('Failed to cache user: ${e.toString()}');
    }
  }

  @override
  Future<UserModel?> getLastLoggedInUser() async {
    try {
      final jsonString = await secureStorage.read(key: USER_KEY);
      if (jsonString == null) return null;
      
      return UserModel.fromJson(json.decode(jsonString));
    } catch (e) {
      throw CacheException('Failed to get last logged in user: ${e.toString()}');
    }
  }

  @override
  Future<void> clearUser() async {
    try {
      await secureStorage.delete(key: USER_KEY);
    } catch (e) {
      throw CacheException('Failed to clear user: ${e.toString()}');
    }
  }

  @override
  Future<void> saveToken(String token) async {
    try {
      await secureStorage.write(key: 'token', value: token);
    } catch (e) {
      throw CacheException('Failed to save token: ${e.toString()}');
    }
  }

  @override
  Future<String?> getToken() async {
    try {
      return await secureStorage.read(key: 'token');
    } catch (e) {
      throw CacheException('Failed to get token: ${e.toString()}');
    }
  }

  @override
  Future<void> deleteToken() async {
    try {
      await secureStorage.delete(key: 'token');
    } catch (e) {
      throw CacheException('Failed to delete token: ${e.toString()}');
    }
  }

  @override
  Future<void> saveUserId(String userId) async {
    try {
      await secureStorage.write(key: 'userId', value: userId);
    } catch (e) {
      throw CacheException('Failed to save userId: ${e.toString()}');
    }
  }

  @override
  Future<String?> getUserId() async {
    try {
      return await secureStorage.read(key: 'userId');
    } catch (e) {
      throw CacheException('Failed to get userId: ${e.toString()}');
    }
  }

  @override
  Future<void> deleteUserId() async {
    try {
      await secureStorage.delete(key: 'userId');
    } catch (e) {
      throw CacheException('Failed to delete userId: ${e.toString()}');
    }
  }

  @override
  Future<void> saveUserType(String userType) async {
    try {
      await secureStorage.write(key: 'userType', value: userType);
    } catch (e) {
      throw CacheException('Failed to save userType: ${e.toString()}');
    }
  }

  @override
  Future<String?> getUserType() async {
    try {
      return await secureStorage.read(key: 'userType');
    } catch (e) {
      throw CacheException('Failed to get userType: ${e.toString()}');
    }
  }

  @override
  Future<void> deleteUserType() async {
    try {
      await secureStorage.delete(key: 'userType');
    } catch (e) {
      throw CacheException('Failed to delete userType: ${e.toString()}');
    }
  }
} 
