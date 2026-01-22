class ApiConstants {
  static const String baseUrl = 'https://orangered-butterfly-462285.hostingersite.com/api/v1';
  static const String login = '/auth/login';
  static const String verifyOtp = '/auth/verify-code';
  static const String signup = '/auth/client/register';
  static const String home='/client/home';
  static const String search='/client/search-providers';
  static const String cities='/general/cities';

  static const int connectionTimeout = 30000;
  static const int receiveTimeout = 30000;
}
