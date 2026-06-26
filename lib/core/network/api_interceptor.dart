import 'package:get/get.dart';
import '../services/auth_service.dart';

typedef ApiInterceptor = Future<Map<String, String>> Function(Map<String, String> headers);

class ApiInterceptorChain {
  static Future<Map<String, String>> applyAuth(Map<String, String> headers) async {
    if (Get.isRegistered<AuthService>()) {
      final token = await AuthService.to.getAuthToken();
      if (token != null && token.isNotEmpty) {
        headers['Authorization'] = 'Bearer $token';
      }
    }
    return headers;
  }
}
