import 'package:get/get.dart';
import '../../../core/routes/app_routes.dart';

class GetStartedController extends GetxController {
  void navigateToRegister() {
    Get.toNamed(AppRoutes.register);
  }

  void navigateToLogin() {
    Get.toNamed(AppRoutes.login);
  }
}
