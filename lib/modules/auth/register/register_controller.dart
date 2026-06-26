import 'package:bizflow/shared/widgets/app_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/services/auth_service.dart';

class RegisterController extends GetxController {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  
  final acceptTerms = false.obs;
  final isLoading = false.obs;
  final formKey = GlobalKey<FormState>();

  // Reactive password strength check
  final passwordStrength = 0.0.obs; // 0.0 to 1.0
  final passwordStrengthText = "Weak".obs;
  final passwordStrengthColor = Colors.red.obs;

  @override
  void onInit() {
    super.onInit();
    passwordController.addListener(_checkPasswordStrength);
  }

  void _checkPasswordStrength() {
    final password = passwordController.text;
    if (password.isEmpty) {
      passwordStrength.value = 0.0;
      passwordStrengthText.value = "Weak";
      passwordStrengthColor.value = Colors.red;
      return;
    }

    double strength = 0.0;
    if (password.length >= 6) strength += 0.25;
    if (password.length >= 10) strength += 0.25;
    if (RegExp(r'[A-Z]').hasMatch(password)) strength += 0.25;
    if (RegExp(r'[0-9!@#\$&*~]').hasMatch(password)) strength += 0.25;

    passwordStrength.value = strength;

    if (strength <= 0.25) {
      passwordStrengthText.value = "Weak";
      passwordStrengthColor.value = Colors.red;
    } else if (strength <= 0.75) {
      passwordStrengthText.value = "Medium";
      passwordStrengthColor.value = Colors.orange;
    } else {
      passwordStrengthText.value = "Strong";
      passwordStrengthColor.value = Colors.green;
    }
  }

  void register() async {
    if (!formKey.currentState!.validate()) return;
    if (!acceptTerms.value) {
      AppToast.info("Please accept the Terms of Service and Privacy Policy");
      return;
    }

    isLoading.value = true;
    try {
      await AuthService.to.register(
        email: emailController.text.trim(),
        password: passwordController.text,
        fullName: nameController.text.trim(),
        phoneNumber: phoneController.text.trim(),
      );

      // Successfully registered. Go to step 2: Verify Email.
      Get.toNamed(AppRoutes.verifyEmail);
    } catch (e) {
      AppToast.error(e.toString());
     print("Registration Error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    passwordController.removeListener(_checkPasswordStrength);
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
