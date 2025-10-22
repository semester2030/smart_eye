import 'package:shared_preferences/shared_preferences.dart';

/// Cache manager for temporary data
/// مدير الكاش للبيانات المؤقتة
class CacheManager {
  final SharedPreferences _prefs;
  
  CacheManager(this._prefs);
  
  /// Save string
  /// حفظ نص
  Future<bool> saveString(String key, String value) async {
    return await _prefs.setString(key, value);
  }
  
  /// Get string
  /// الحصول على نص
  String? getString(String key) {
    return _prefs.getString(key);
  }
  
  /// Save bool
  /// حفظ قيمة منطقية
  Future<bool> saveBool(String key, bool value) async {
    return await _prefs.setBool(key, value);
  }
  
  /// Get bool
  /// الحصول على قيمة منطقية
  bool? getBool(String key) {
    return _prefs.getBool(key);
  }
  
  /// Save int
  /// حفظ رقم صحيح
  Future<bool> saveInt(String key, int value) async {
    return await _prefs.setInt(key, value);
  }
  
  /// Get int
  /// الحصول على رقم صحيح
  int? getInt(String key) {
    return _prefs.getInt(key);
  }
  
  /// Remove key
  /// حذف مفتاح
  Future<bool> remove(String key) async {
    return await _prefs.remove(key);
  }
  
  /// Clear all cache
  /// مسح جميع الكاش
  Future<bool> clearAll() async {
    return await _prefs.clear();
  }
}

