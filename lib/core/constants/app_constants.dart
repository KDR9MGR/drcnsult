class AppConstants {
  // App Info
  static const String appName = 'DrConsult';
  static const String appVersion = '1.0.0';

  // API Configuration (Can be replaced with your backend)
  static const String baseUrl = 'https://api.example.com';
  static const String apiVersion = 'v1';

  // Storage Keys
  static const String keyAuthToken = 'auth_token';
  static const String keyUserId = 'user_id';
  static const String keyUserType = 'user_type';
  static const String keyIsLoggedIn = 'is_logged_in';

  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 50;

  // Chat
  static const int maxMessageLength = 1000;
  static const int chatRefreshInterval = 5; // seconds

  // Consultation
  static const int consultationHourlyRate = 500; // in your currency
  static const int minConsultationMinutes = 15;
  static const int maxConsultationMinutes = 120;

  // Media
  static const int maxImageSizeMB = 5;
  static const int maxVideoSizeMB = 50;
  static const int maxVideoDurationSeconds = 60;

  // User Types
  static const String userTypeFree = 'free';
  static const String userTypePremium = 'premium';
  static const String userTypeDoctor = 'doctor';

  // Routes
  static const String routeSplash = '/';
  static const String routeLogin = '/login';
  static const String routeSignup = '/signup';
  static const String routeHome = '/home';
  static const String routeFeed = '/feed';
  static const String routeChat = '/chat';
  static const String routeConsultation = '/consultation';
  static const String routeProfile = '/profile';

  // Error Messages
  static const String errorGeneric = 'Something went wrong. Please try again.';
  static const String errorNetwork = 'No internet connection.';
  static const String errorAuth = 'Authentication failed. Please login again.';
  static const String errorPermission = 'Permission denied.';

  // Success Messages
  static const String successLogin = 'Login successful!';
  static const String successSignup = 'Account created successfully!';
  static const String successPayment = 'Payment completed successfully!';
}
