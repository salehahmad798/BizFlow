import 'package:bizflow/shared/widgets/app_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/services/auth_service.dart';

class LoginController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final rememberMe = false.obs;
  final isLoading = false.obs;
  final formKey = GlobalKey<FormState>();

  @override
void onReady() {
  super.onReady();
  _loadSavedCredentials();
}

  // Future<void> _loadSavedCredentials() async {
  //   final authService = AuthService.to;
  //   emailController.text = await authService.getSavedEmail();
  //   passwordController.text = await authService.getSavedPassword();
  //   rememberMe.value = authService.getRememberMe();
  // }
  
 Future<void> _loadSavedCredentials() async {
  final authService = AuthService.to;

  final email = await authService.getSavedEmail();

  if (isClosed) return;

  final password = await authService.getSavedPassword();

  if (isClosed) return;

  emailController.text = email;
  passwordController.text = password;
  rememberMe.value = authService.getRememberMe();
}

  Future<void> login() async {
    if (!formKey.currentState!.validate()) return;

    isLoading.value = true;
    try {
      await AuthService.to.login(
        email: emailController.text.trim(),
        password: passwordController.text,
        rememberMe: rememberMe.value,
      );

      final user = AuthService.to.currentUser.value;
      // if (user?.businessId != null) {
      //   Get.offAllNamed(AppRoutes.main);/
      // } else {
      //   Get.offAllNamed(AppRoutes.businessRegistration);
      // }

      await AuthService.to.refreshCurrentSession();

if (AuthService.to.currentBusiness.value != null) {
  Get.offAllNamed(AppRoutes.main);
} else {
  Get.offAllNamed(AppRoutes.businessRegistration);
}
    } catch (e) {
      
      AppToast.error("Login failed. Please try again.");
    } finally {


      if (!isClosed) {
      isLoading.value = false;
      }}
  }

  Future<void> loginWithGoogle() async {
    isLoading.value = true;
    try {
      final user = await AuthService.to.signInWithGoogle();
await AuthService.to.refreshCurrentSession();

if (AuthService.to.currentBusiness.value != null) {
  Get.offAllNamed(AppRoutes.main);
} else {
  Get.offAllNamed(AppRoutes.businessRegistration);
}


      // if (user.businessId != null) {
      //   Get.offAllNamed(AppRoutes.main);/
      // } else {
      //   Get.offAllNamed(AppRoutes.businessRegistration);
      // }
    } catch (e) {
      AppToast.error("Failed to login with Google.");
    } finally {
  if (!isClosed) {
    isLoading.value = false;
  }
}
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
