import 'package:flutter/material.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../widgets/dialogs/alert_dialog.dart';

class AppUtils {
  static final navigatorKey = GlobalKey<NavigatorState>();

  // التحقق من اتصال الإنترنت
  static Future<bool> hasInternetConnection() async {
    final connectivityResult = await Connectivity().checkConnectivity();
    return connectivityResult != ConnectivityResult.none;
  }

  // عرض رسالة خطأ
  static void showError(BuildContext context, String message) {
    AlertDialogWidget.showError(
      context,
      message: message,
    );
  }

  // عرض رسالة نجاح
  static void showSuccess(BuildContext context, String message) {
    AlertDialogWidget.showInfo(
      context,
      title: 'نجاح',
      message: message,
    );
  }

  // حفظ بيانات المستخدم
  static Future<void> saveUserData(String key, String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, value);
  }

  // استرجاع بيانات المستخدم
  static Future<String?> getUserData(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(key);
  }

  // حذف بيانات المستخدم
  static Future<void> removeUserData(String key) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(key);
  }

  // التنقل إلى صفحة جديدة
  static Future<T?> navigateTo<T>(BuildContext context, Widget page) {
    return Navigator.push<T>(
      context,
      MaterialPageRoute(builder: (context) => page),
    );
  }

  // التنقل إلى صفحة جديدة واستبدال الصفحة الحالية
  static Future<T?> navigateAndReplace<T>(BuildContext context, Widget page) {
    return Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => page),
    );
  }

  // التنقل إلى صفحة جديدة وحذف كل الصفحات السابقة
  static Future<T?> navigateAndRemoveUntil<T>(BuildContext context, Widget page) {
    return Navigator.pushAndRemoveUntil<T>(
      context,
      MaterialPageRoute(builder: (context) => page),
      (route) => false,
    );
  }

  // الرجوع إلى الصفحة السابقة
  static void goBack<T>(BuildContext context, [T? result]) {
    Navigator.pop<T>(context, result);
  }

  // التحقق من حالة التطبيق (مظلم/فاتح)
  static bool isDarkMode(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark;
  }

  // الحصول على حجم الشاشة
  static Size getScreenSize(BuildContext context) {
    return MediaQuery.of(context).size;
  }

  // التحقق من نوع الجهاز
  static bool isTablet(BuildContext context) {
    final size = getScreenSize(context);
    return size.shortestSide >= 600;
  }
} 
