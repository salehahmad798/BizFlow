import 'package:get/get.dart';
import '../../core/routes/app_routes.dart';

class OnboardingController extends GetxController {
  // Navigation helpers to transit between onboarding steps
  void nextFromOne() {
    Get.toNamed(AppRoutes.onboardingTwo);
  }

  void nextFromTwo() {
    Get.toNamed(AppRoutes.onboardingThree);
  }

  void finishOnboarding() {
    Get.offAllNamed(AppRoutes.getStarted);
  }

  void skip() {
    Get.offAllNamed(AppRoutes.getStarted);
  }
}
