class RouteConstants {
  // Initial Routes
  static const String initial = '/';
  static const String splash = '/splash';
  static const String onboarding = '/onboarding';
  
  // Authentication Routes
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String resetPassword = '/reset-password';
  static const String verifyEmail = '/verify-email';
  static const String verifyPhone = '/verify-phone';
  
  // Main App Routes
  static const String home = '/home';
  static const String profile = '/profile';
  static const String settings = '/settings';
  static const String notifications = '/notifications';
  
  // Settings Related Routes
  static const String language = '/settings/language';
  static const String theme = '/settings/theme';
  static const String about = '/settings/about';
  static const String privacy = '/settings/privacy';
  static const String terms = '/settings/terms';
  static const String help = '/settings/help';
  static const String contactUs = '/settings/contact-us';
  
  // Profile Related Routes
  static const String editProfile = '/profile/edit';
  static const String changePassword = '/profile/change-password';
  static const String myOrders = '/profile/orders';
  static const String savedItems = '/profile/saved-items';
  static const String addresses = '/profile/addresses';
  
  // Feature Routes
  static const String search = '/search';
  static const String categories = '/categories';
  static const String categoryDetails = '/categories/:id';
  static const String productDetails = '/products/:id';
  static const String cart = '/cart';
  static const String checkout = '/checkout';
  static const String orderSuccess = '/order-success';
  static const String orderFailed = '/order-failed';
  
  // Error Routes
  static const String error404 = '/404';
  static const String error500 = '/500';
  static const String noInternet = '/no-internet';
  static const String maintenance = '/maintenance';

  // Utility Routes
  static const String camera = '/camera';
  static const String gallery = '/gallery';
  static const String map = '/map';
  static const String webView = '/web-view';
  static const String pdfViewer = '/pdf-viewer';
  
  // Dynamic Route Parameters
  static String productDetailsWithId(String id) => '/products/$id';
  static String categoryDetailsWithId(String id) => '/categories/$id';
  static String orderDetails(String id) => '/orders/$id';
} 
