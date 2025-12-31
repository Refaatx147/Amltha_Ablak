class AppConstants {
  static const String appName = 'عملتها قبلك';
  static const String appVersion = '1.0.0';
  static const String appFont = 'Cairo';
  // Pagination
  static const int itemsPerPage = 10;
  static const int maxImageSize = 5 * 1024 * 1024; // 5MB
  
  // Validation
  static const int minPasswordLength = 6;
  static const int maxNameLength = 50;
  static const int maxReviewLength = 500;
}

class AppRoutes {
  static const String splash = '/splash';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String resetPassword = '/reset-password';
  static const String home = '/home';
  static const String placeDetails = '/place-details';
  static const String profile = '/profile';
}