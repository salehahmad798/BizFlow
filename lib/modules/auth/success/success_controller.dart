import 'package:get/get.dart';
import '../../../core/routes/app_routes.dart';

class SuccessController extends GetxController {
  void continueToSetup() {
    Get.offAllNamed(AppRoutes.businessRegistration);
  }
}
