class ApiEndpoints {
  ApiEndpoints._();

  static const String auth = '/auth';
  static const String login = '$auth/login';
  static const String register = '$auth/register';
  static const String refreshToken = '$auth/refresh';

  static const String businesses = '/businesses';
  static String business(String id) => '$businesses/$id';

  static String products(String businessId) => '$businesses/$businessId/products';
  static String sales(String businessId) => '$businesses/$businessId/sales';
  static String customers(String businessId) => '$businesses/$businessId/customers';
  static String expenses(String businessId) => '$businesses/$businessId/expenses';
  static String reports(String businessId) => '$businesses/$businessId/reports';
  static String analytics(String businessId) => '$businesses/$businessId/analytics';
}
