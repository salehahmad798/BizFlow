import 'package:bizflow/shared/widgets/app_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/routes/app_routes.dart';

class ResetPasswordController extends GetxController {
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  
  final isLoading = false.obs;
  final formKey = GlobalKey<FormState>();

  void updatePassword() async {
    if (!formKey.currentState!.validate()) return;

    isLoading.value = true;
    try {
      // Simulate password update
      await Future.delayed(const Duration(milliseconds: 1000));
     
      AppToast.success(
        "Your password has been changed successfully. Please log in with your new password.");
      
      Get.offAllNamed(AppRoutes.login);
    } catch (e) {
      
      AppToast.error("Failed to reset password. Please try again.");
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
