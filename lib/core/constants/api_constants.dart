class ApiConstants {
  // Base URL (dummy - not used in this app)
  static const String baseUrl = 'https://api.example.com';
  
  // Endpoints (dummy - not used in this app)
  static const String login = '/auth/login';
  static const String verifyOtp = '/auth/verify-otp';
  static const String orders = '/orders';
  static const String commission = '/commission';
  static const String profile = '/profile';
  
  // Timeout
  static const int connectionTimeout = 30000; // 30 seconds
  static const int receiveTimeout = 30000; // 30 seconds
  
  // Static Credentials
  static const String staticEmail = 'embeepack@yahoo.co.in';
  static const String staticOtp = '111111';
}
