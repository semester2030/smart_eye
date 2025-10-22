import '../environment/environment.dart';

class ApiConfig {
  static const int connectTimeout = 30000;
  static const int receiveTimeout = 30000;
  static const int sendTimeout = 30000;

  static const String apiVersion = 'v1';
  static const String contentType = 'application/json';
  static const String accept = 'application/json';

  static String get baseUrl => EnvironmentConfig.baseUrl;

  static Map<String, String> get headers => {
        'Content-Type': contentType,
        'Accept': accept,
      };

  // API Endpoints
  static const String auth = '/auth';
  static const String users = '/users';
  static const String profile = '/profile';
  static const String settings = '/settings';
  static const String notifications = '/notifications';

  // Auth Endpoints
  static const String login = '$auth/login';
  static const String register = '$auth/register';
  static const String forgotPassword = '$auth/forgot-password';
  static const String resetPassword = '$auth/reset-password';
  static const String verifyEmail = '$auth/verify-email';
  static const String refreshToken = '$auth/refresh-token';

  // User Endpoints
  static const String userProfile = '$users/profile';
  static const String updateProfile = '$users/profile/update';
  static const String changePassword = '$users/password/change';
  static const String uploadAvatar = '$users/avatar/upload';

  // Settings Endpoints
  static const String userSettings = '$settings/user';
  static const String appSettings = '$settings/app';
  static const String preferences = '$settings/preferences';

  // Notification Endpoints
  static const String notificationList = '$notifications/list';
  static const String notificationSettings = '$notifications/settings';
  static const String markAsRead = '$notifications/mark-read';
  static const String markAllAsRead = '$notifications/mark-all-read';
} 
