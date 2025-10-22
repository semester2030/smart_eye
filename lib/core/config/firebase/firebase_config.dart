import 'package:firebase_core/firebase_core.dart';

class FirebaseConfig {
  static FirebaseOptions get currentPlatform {
    // Since we have only one environment for now, we'll use the same config for all environments
    return development;
  }

  static const FirebaseOptions development = FirebaseOptions(
    apiKey: 'AIzaSyCfgGebEp5KBBMOdoozt_DyIHI2Lm5UWsU',
    appId: '1:502429548069:android:4bf2b8a3b1824140dcc9cc',
    messagingSenderId: '502429548069',
    projectId: 'smart-eye-cb949',
    storageBucket: 'smart-eye-cb949.firebasestorage.app',
    databaseURL: 'https://smart-eye-cb949-default-rtdb.asia-southeast1.firebasedatabase.app',
  );

  // You can add staging and production configurations later if needed
  static const FirebaseOptions staging = FirebaseOptions(
    apiKey: 'AIzaSyCfgGebEp5KBBMOdoozt_DyIHI2Lm5UWsU',
    appId: '1:502429548069:android:4bf2b8a3b1824140dcc9cc',
    messagingSenderId: '502429548069',
    projectId: 'smart-eye-cb949',
    storageBucket: 'smart-eye-cb949.firebasestorage.app',
    databaseURL: 'https://smart-eye-cb949-default-rtdb.asia-southeast1.firebasedatabase.app',
  );

  static const FirebaseOptions production = FirebaseOptions(
    apiKey: 'AIzaSyCfgGebEp5KBBMOdoozt_DyIHI2Lm5UWsU',
    appId: '1:502429548069:android:4bf2b8a3b1824140dcc9cc',
    messagingSenderId: '502429548069',
    projectId: 'smart-eye-cb949',
    storageBucket: 'smart-eye-cb949.firebasestorage.app',
    databaseURL: 'https://smart-eye-cb949-default-rtdb.asia-southeast1.firebasedatabase.app',
  );

  // Service Account Details (for Admin SDK)
  static const String serviceAccountEmail = 'firebase-adminsdk-fbsvc@smart-eye-cb949.iam.gserviceaccount.com';
  static const String serviceAccountProjectId = 'smart-eye-cb949';
  static const String serviceAccountPrivateKeyId = 'e91de75798b8006bab9a1fa6447e5013774f01ed';

  // Firebase Cloud Messaging Topic Names
  static const String allUsersTopic = 'all_users';
  static const String breakingNewsTopic = 'breaking_news';
  static const String promotionsTopic = 'promotions';

  // Firebase Remote Config Keys
  static const String featureFlagsKey = 'feature_flags';
  static const String appConfigKey = 'app_config';
  static const String maintenanceModeKey = 'maintenance_mode';

  // Firebase Analytics Event Names
  static const String userLoginEvent = 'user_login';
  static const String userSignUpEvent = 'user_sign_up';
  static const String itemViewEvent = 'item_view';
  static const String itemPurchaseEvent = 'item_purchase';

  // Firebase Analytics User Properties
  static const String userTypeProperty = 'user_type';
  static const String userLanguageProperty = 'user_language';
  static const String userRegionProperty = 'user_region';

  // Crashlytics Keys
  static const String userIdKey = 'user_id';
  static const String userEmailKey = 'user_email';
  static const String userRoleKey = 'user_role';
} 
