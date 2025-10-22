import '../environment/environment.dart';

class AppConfig {
  // App Information
  static const String appName = 'Smart Eye';
  static const String appVersion = '1.0.0';
  static const String buildNumber = '1';
  static const String packageName = 'com.smarteye.app';

  // App Settings
  static const bool enableAnalytics = true;
  static const bool enableCrashlytics = true;
  static const bool enablePerformanceMonitoring = true;
  static const bool enableRemoteConfig = true;

  // Cache Settings
  static const Duration cacheTimeout = Duration(hours: 24);
  static const int maxCacheSize = 100 * 1024 * 1024; // 100MB
  static const Duration sessionTimeout = Duration(minutes: 30);

  // Pagination Settings
  static const int defaultPageSize = 20;
  static const int maxPageSize = 50;

  // Timeout Settings
  static const Duration defaultTimeout = Duration(seconds: 30);
  static const Duration longTimeout = Duration(minutes: 2);
  static const Duration uploadTimeout = Duration(minutes: 5);

  // UI Settings
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const Duration splashScreenDuration = Duration(seconds: 2);
  static const Duration toastDuration = Duration(seconds: 3);
  static const Duration snackBarDuration = Duration(seconds: 4);

  // Feature Flags
  static bool get enableDarkMode => true;
  static bool get enableBiometrics => true;
  static bool get enablePushNotifications => true;
  static bool get enableOfflineMode => true;

  // Environment Specific Settings
  static bool get isDebugMode => EnvironmentConfig.isDev;
  static bool get enableLogging => EnvironmentConfig.isDev;
  static bool get showDebugBanner => EnvironmentConfig.isDev;

  // App URLs
  static const String privacyPolicyUrl = 'https://smarteye.com/privacy-policy';
  static const String termsOfServiceUrl = 'https://smarteye.com/terms-of-service';
  static const String supportUrl = 'https://smarteye.com/support';
  static const String contactUsUrl = 'https://smarteye.com/contact';

  // Social Media URLs
  static const String facebookUrl = 'https://facebook.com/smarteye';
  static const String twitterUrl = 'https://twitter.com/smarteye';
  static const String instagramUrl = 'https://instagram.com/smarteye';
  static const String linkedinUrl = 'https://linkedin.com/company/smarteye';
} 
