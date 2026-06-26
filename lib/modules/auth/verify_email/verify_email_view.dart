import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/services/auth_service.dart';
import '../../../shared/widgets/auth_header_widget.dart';
import 'verify_email_controller.dart';

class VerifyEmailView extends GetView<VerifyEmailController> {
  const VerifyEmailView({super.key});

  @override
  Widget build(BuildContext context) {
    final email = AuthService.to.currentUser.value?.email ?? 'your email';
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacing24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AuthHeaderWidget(
                stepText: "STEP 2 OF 3",
                progressPercent: 0.66,
                title: "Verify Your Email",
                subtitle: "We've sent a link to $email. Please click the link to confirm your account.",
              ),
              
              // Visual Icon Container
              Container(
                padding: const EdgeInsets.all(32),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: AppTheme.softShadow,
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.mark_email_unread_outlined,
                        color: AppColors.primary,
                        size: 48,
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      "Awaiting verification...",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.onBackground,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "The page will automatically update once you confirm the link in your email inbox.",
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                        height: 1.4,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              
              // CTA actions
              ElevatedButton(
                onPressed: controller.checkVerification,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 52),
                ),
                child: const Text("I have verified my email"),
              ),
              const SizedBox(height: 16),
              
              // Resend code countdown
              Obx(
                () => OutlinedButton(
                  onPressed: controller.canResend.value ? controller.resendEmail : null,
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.border),
                    minimumSize: const Size(double.infinity, 52),
                  ),
                  child: Text(
                    controller.canResend.value
                        ? "Resend Email"
                        : "Resend Email in (${controller.countdown.value}s)",
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
