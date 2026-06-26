import 'dart:async';
import 'package:get/get.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/services/auth_service.dart';

class VerifyEmailController extends GetxController {
  final countdown = 60.obs;
  final canResend = false.obs;
  final isChecking = false.obs;
  Timer? _countdownTimer;
  Timer? _statusCheckTimer;

  @override
  void onInit() {
    super.onInit();
    _sendVerificationEmail();
    _startCountdown();
    // Periodically check email verification status
    _statusCheckTimer = Timer.periodic(const Duration(seconds: 4), (timer) {
      checkVerification();
    });
  }

  void _sendVerificationEmail() async {
    try {
      await AuthService.to.sendPasswordReset(AuthService.to.currentUser.value?.email ?? '');
    } catch (e) {
      // Catch silently
    }
  }

  void _startCountdown() {
    countdown.value = 60;
    canResend.value = false;
    _countdownTimer?.cancel();
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (countdown.value > 0) {
        countdown.value--;
      } else {
        canResend.value = true;
        _countdownTimer?.cancel();
      }
    });
  }

  void resendEmail() async {
    if (!canResend.value) return;
    _sendVerificationEmail();
    _startCountdown();
    Get.snackbar("Sent", "Verification email sent successfully.");
  }

  void checkVerification() async {
    isChecking.value = true;
    final isVerified = await AuthService.to.checkEmailVerification();
    isChecking.value = false;

    if (isVerified) {
      _statusCheckTimer?.cancel();
      _countdownTimer?.cancel();
      // Go to step 3: OTP Verification
      Get.offNamed(AppRoutes.otp);
    }
  }

  @override
  void onClose() {
    _countdownTimer?.cancel();
    _statusCheckTimer?.cancel();
    super.onClose();
  }
}
