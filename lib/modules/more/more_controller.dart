import 'package:get/get.dart';
import '../../core/services/auth_service.dart';

class MoreController extends GetxController {
  final AuthService _authService = AuthService.to;

  void logout() {
    _authService.logout();
  }
}
