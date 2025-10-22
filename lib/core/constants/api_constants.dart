class ApiConstants {
  // Base URLs
  static const String baseUrl = 'https://api.example.com/v1'; // تحتاج لتغييره حسب API الخاص بك
  static const String imageBaseUrl = 'https://api.example.com/images';
  
  // API Keys
  static const String apiKey = 'your-api-key'; // تحتاج لتغييره
  
  // Headers
  static const Map<String, String> defaultHeaders = {
    'Accept': 'application/json',
    'Content-Type': 'application/json',
  };
  
  // Timeouts (in milliseconds)
  static const int connectTimeout = 30000; // 30 seconds
  static const int receiveTimeout = 30000; // 30 seconds
  static const int sendTimeout = 30000; // 30 seconds
  
  // Cache
  static const Duration cacheMaxAge = Duration(days: 7);
  static const int maxCacheSize = 10485760; // 10 MB
  
  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;

  // API Status Codes
  static const int statusOk = 200;
  static const int statusCreated = 201;
  static const int statusNoContent = 204;
  static const int statusBadRequest = 400;
  static const int statusUnauthorized = 401;
  static const int statusForbidden = 403;
  static const int statusNotFound = 404;
  static const int statusServerError = 500;

  // API Headers
  static const String contentType = 'Content-Type';
  static const String authorization = 'Authorization';
  static const String accept = 'Accept';
  static const String applicationJson = 'application/json';
  static const String bearer = 'Bearer';

  // API Error Messages
  static const String networkError = 'Network connection error';
  static const String serverError = 'Internal server error';
  static const String unauthorizedError = 'Unauthorized access';
  static const String timeoutError = 'Request timeout';
  static const String validationError = 'Validation error';

  // API Response Keys
  static const String status = 'status';
  static const String message = 'message';
  static const String data = 'data';
  static const String errors = 'errors';
  static const String token = 'token';
  static const String refreshToken = 'refresh_token';

  // API Pagination Keys
  static const String page = 'page';
  static const String limit = 'limit';
  static const String total = 'total';
  static const String totalPages = 'total_pages';
  static const String nextPage = 'next_page';
  static const String prevPage = 'prev_page';

  // API Request Methods
  static const String get = 'GET';
  static const String post = 'POST';
  static const String put = 'PUT';
  static const String delete = 'DELETE';
  static const String patch = 'PATCH';
} 
