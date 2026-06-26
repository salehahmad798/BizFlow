import 'package:bizflow/shared/widgets/app_toast.dart';
import 'package:get/get.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/services/auth_service.dart';

class SubscriptionController extends GetxController {
  final isMonthly = true.obs;
  final selectedPlan = "Standard".obs;
  final isLoading = false.obs;

  late String bizName;
  late String legalType;
  late String country;
  late String category;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments as Map<String, dynamic>?;
    bizName = args?['name'] ?? '';
    legalType = args?['legalType'] ?? '';
    country = args?['country'] ?? '';
    category = args?['category'] ?? '';
  }

  void toggleBillingCycle(bool value) {
    isMonthly.value = value;
  }

  void selectPlan(String plan) {
    selectedPlan.value = plan;
  }

  void completeSetup() async {
    isLoading.value = true;
    try {
      // Register business in Firestore via AuthService
      await AuthService.to.registerBusiness(
        name: bizName,
        legalType: legalType,
        industry: category,
        country: country,
        subscriptionPlan: selectedPlan.value,
        billingCycle: isMonthly.value ? "Monthly" : "Annually",
      );

      // Successfully setup. Navigate to completion screen.
      Get.offAllNamed(AppRoutes.setupComplete);
    } catch (e) {
    print('Setup failed: $e');
      AppToast.error("Failed to complete setup");
      
    } finally {
      isLoading.value = false;
    }
  }
}
