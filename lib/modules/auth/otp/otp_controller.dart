import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/services/auth_service.dart';

class OtpController extends GetxController {
  final List<TextEditingController> otpControllers = List.generate(6, (_) => TextEditingController());
  final List<FocusNode> focusNodes = List.generate(6, (_) => FocusNode());
  
  final countdown = 30.obs;
  final canResend = false.obs;
  final isLoading = false.obs;
  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    _startCountdown();
  }

  void _startCountdown() {
    countdown.value = 30;
    canResend.value = false;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (countdown.value > 0) {
        countdown.value--;
      } else {
        canResend.value = true;
        _timer?.cancel();
      }
    });
  }

  void handleOtpChange(String value, int index) {
    if (value.length == 1 && index < 5) {
      focusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      focusNodes[index - 1].requestFocus();
    }
    
    // Automatically submit if all 6 digits are filled
    final otp = otpControllers.map((c) => c.text).join();
    if (otp.length == 6) {
      verifyOtp();
    }
  }

  void resendOtp() async {
    if (!canResend.value) return;
    _startCountdown();
    await AuthService.to.checkEmailVerification();
    Get.snackbar('Verification', 'A new verification email has been sent.');
  }

  void verifyOtp() async {
    final otp = otpControllers.map((c) => c.text).join();
    if (otp.length < 6) return;

    isLoading.value = true;
    try {
      final success = await AuthService.to.verifyOTP(otp);
      if (success) {
        // Stop timer
        _timer?.cancel();
        // Go to success page
        Get.offAllNamed(AppRoutes.success);
      } else {
        Get.snackbar("Error", "Invalid verification code. Please try again.");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    _timer?.cancel();
    for (var controller in otpControllers) {
      controller.dispose();
    }
    for (var node in focusNodes) {
      node.dispose();
    }
    super.onClose();
  }
}
