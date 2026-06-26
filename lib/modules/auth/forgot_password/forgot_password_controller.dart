import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/services/auth_service.dart';

class ForgotPasswordController extends GetxController {
  final emailController = TextEditingController();
  final isLoading = false.obs;
  final formKey = GlobalKey<FormState>();

  void sendResetEmail() async {
    if (!formKey.currentState!.validate()) return;

    isLoading.value = true;
    try {
      await AuthService.to.sendPasswordReset(emailController.text.trim());
      Get.snackbar(
        "Reset Email Sent",
        "A password reset link has been sent to your email inbox.",
        snackPosition: SnackPosition.BOTTOM,
      );
      
      // Auto navigate to reset password page for demonstration
      await Future.delayed(const Duration(seconds: 1));
      Get.toNamed(AppRoutes.resetPassword);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }
}
