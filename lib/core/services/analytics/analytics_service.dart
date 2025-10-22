import 'package:firebase_analytics/firebase_analytics.dart';

class AnalyticsService {
  static AnalyticsService? _instance;
  static AnalyticsService get instance => _instance ??= AnalyticsService._();

  final FirebaseAnalytics _analytics = FirebaseAnalytics.instance;

  AnalyticsService._();

  // User Properties
  Future<void> setUserProperties({
    String? userId,
    String? userRole,
    String? userType,
  }) async {
    if (userId != null) await _analytics.setUserId(id: userId);
    if (userRole != null) await _analytics.setUserProperty(name: 'user_role', value: userRole);
    if (userType != null) await _analytics.setUserProperty(name: 'user_type', value: userType);
  }

  // Screen Tracking
  Future<void> logScreenView({
    required String screenName,
    String? screenClass,
  }) async {
    await _analytics.logScreenView(
      screenName: screenName,
      screenClass: screenClass,
    );
  }

  // Authentication Events
  Future<void> logLogin({String? method}) async {
    await _analytics.logLogin(loginMethod: method ?? 'email');
  }

  Future<void> logSignUp({String? method}) async {
    await _analytics.logSignUp(signUpMethod: method ?? 'email');
  }

  // Content Events
  Future<void> logSelectContent({
    required String contentType,
    required String itemId,
  }) async {
    await _analytics.logSelectContent(
      contentType: contentType,
      itemId: itemId,
    );
  }

  // Search Events
  Future<void> logSearch({required String searchTerm}) async {
    await _analytics.logSearch(searchTerm: searchTerm);
  }

  // Custom Events
  Future<void> logCustomEvent({
    required String name,
    Map<String, Object>? parameters,
  }) async {
    await _analytics.logEvent(
      name: name,
      parameters: parameters,
    );
  }

  // E-commerce Events
  Future<void> logPurchase({
    required double value,
    required String currency,
    List<AnalyticsEventItem>? items,
  }) async {
    await _analytics.logPurchase(
      currency: currency,
      value: value,
      items: items,
    );
  }

  Future<void> logAddToCart({
    required double value,
    required String currency,
    required List<AnalyticsEventItem> items,
  }) async {
    await _analytics.logAddToCart(
      currency: currency,
      value: value,
      items: items,
    );
  }

  // App Performance Events
  Future<void> logAppOpen() async {
    await _analytics.logAppOpen();
  }

  Future<void> logCrash({
    required String error,
    required String stackTrace,
  }) async {
    await _analytics.logEvent(
      name: 'app_crash',
      parameters: {
        'error': error,
        'stack_trace': stackTrace,
      },
    );
  }

  // Reset
  Future<void> resetAnalyticsData() async {
    await _analytics.resetAnalyticsData();
  }

  // Enable/Disable Collection
  Future<void> setAnalyticsCollectionEnabled(bool enabled) async {
    await _analytics.setAnalyticsCollectionEnabled(enabled);
  }
} 
