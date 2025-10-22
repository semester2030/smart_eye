class AppConstants {
  // App Information
  static const String appName = 'Smart Eye';
  static const String appVersion = '1.0.0';
  static const String appBuildNumber = '1';

  // Shared Preferences Keys
  static const String tokenKey = 'token';
  static const String userKey = 'user';
  static const String themeKey = 'theme';
  static const String languageKey = 'language';
  static const String onboardingKey = 'onboarding';
  static const String biometricsKey = 'biometrics';

  // Default Values
  static const String defaultLanguage = 'ar';
  static const String defaultTheme = 'light';
  static const int defaultAnimationDuration = 300;
  static const double defaultPadding = 16.0;
  static const double defaultMargin = 16.0;
  static const double defaultRadius = 8.0;
  static const double defaultElevation = 2.0;

  // Messages
  static const String networkErrorMessage = 'تحقق من اتصالك بالإنترنت';
  static const String serverErrorMessage = 'حدث خطأ في الخادم';
  static const String unknownErrorMessage = 'حدث خطأ غير معروف';
  static const String successMessage = 'تمت العملية بنجاح';
  static const String loadingMessage = 'جاري التحميل...';
  static const String noDataMessage = 'لا توجد بيانات';
  static const String sessionExpiredMessage = 'انتهت الجلسة';

  // Validation Messages
  static const String requiredField = 'هذا الحقل مطلوب';
  static const String invalidEmail = 'البريد الإلكتروني غير صالح';
  static const String invalidPhone = 'رقم الهاتف غير صالح';
  static const String invalidPassword = 'كلمة المرور يجب أن تكون 8 أحرف على الأقل';
  static const String passwordMismatch = 'كلمة المرور غير متطابقة';

  // Button Text
  static const String submit = 'تأكيد';
  static const String cancel = 'إلغاء';
  static const String save = 'حفظ';
  static const String edit = 'تعديل';
  static const String delete = 'حذف';
  static const String add = 'إضافة';
  static const String search = 'بحث';
  static const String filter = 'تصفية';
  static const String sort = 'ترتيب';
  static const String next = 'التالي';
  static const String previous = 'السابق';

  // Time Formats
  static const String dateFormat = 'yyyy-MM-dd';
  static const String timeFormat = 'HH:mm';
  static const String dateTimeFormat = 'yyyy-MM-dd HH:mm';

  // Regex Patterns
  static const String emailPattern = r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';
  static const String phonePattern = r'^\+?[0-9]{10,}$';
  static const String passwordPattern = r'^.{8,}$';

  // Cache Duration
  static const int cacheDuration = 7; // days
  static const int sessionTimeout = 30; // minutes

  // Pagination
  static const int itemsPerPage = 20;
  static const int maxItemsPerPage = 50;

  // Animation Durations (milliseconds)
  static const int shortAnimationDuration = 200;
  static const int mediumAnimationDuration = 300;
  static const int longAnimationDuration = 500;
} 
