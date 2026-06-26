import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/subscription_card.dart';
import '../../../shared/widgets/auth_header_widget.dart';
import 'subscription_controller.dart';

class SubscriptionView extends GetView<SubscriptionController> {
  const SubscriptionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacing24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const AuthHeaderWidget(
                stepText: "STEP 3 OF 3",
                progressPercent: 1.0,
                title: "Choose Your Plan",
                subtitle: "Select the plan that fits your business scale. No commitments, cancel anytime.",
              ),
              
              // Billing cycle toggle row
              Center(
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: AppColors.border.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Obx(
                    () => Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildToggleOption(
                          text: "Monthly", 
                          isSelected: controller.isMonthly.value,
                          onTap: () => controller.toggleBillingCycle(true),
                        ),
                        _buildToggleOption(
                          text: "Annually (-20%)", 
                          isSelected: !controller.isMonthly.value,
                          onTap: () => controller.toggleBillingCycle(false),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              
              // Plan list
              Obx(
                () {
                  final isMonthly = controller.isMonthly.value;
                  final selected = controller.selectedPlan.value;
                  return Column(
                    children: [
                      SubscriptionCard(
                        planName: "Basic",
                        description: "Best for sole traders, freelancers, and early-stage small businesses.",
                        price: isMonthly ? "\$29" : "\$23",
                        features: const [
                          "Single User Account",
                          "Up to 100 Transactions / mo",
                          "Basic Ledger & Invoicing",
                          "Email Support",
                        ],
                        isSelected: selected == "Basic",
                        buttonText: selected == "Basic" ? "Selected (14-day Free Trial)" : "Select Basic",
                        onTap: () => controller.selectPlan("Basic"),
                      ),
                      SubscriptionCard(
                        planName: "Standard",
                        description: "Ideal for growing businesses requiring multi-user access and deep reporting.",
                        price: isMonthly ? "\$79" : "\$63",
                        features: const [
                          "Up to 5 Team Accounts",
                          "Unlimited Ledger Transactions",
                          "Custom Branding & PDF Invoices",
                          "Priority Support (24h turnaround)",
                        ],
                        isPopular: true,
                        isSelected: selected == "Standard",
                        buttonText: selected == "Standard" ? "Selected (14-day Free Trial)" : "Select Standard",
                        onTap: () => controller.selectPlan("Standard"),
                      ),
                      SubscriptionCard(
                        planName: "Premium",
                        description: "Designed for established companies needing custom parameters and dedications.",
                        price: isMonthly ? "\$199" : "\$159",
                        features: const [
                          "Unlimited User Accounts",
                          "Dedicated Account Manager",
                          "Automated Ledger Integrations",
                          "Instant Call / Video Support",
                        ],
                        isSelected: selected == "Premium",
                        buttonText: selected == "Premium" ? "Selected (14-day Free Trial)" : "Select Premium",
                        onTap: () => controller.selectPlan("Premium"),
                      ),
                    ],
                  );
                },
              ),
              
              const SizedBox(height: 32),
              
              // Finish CTA
              Obx(
                () => ElevatedButton(
                  onPressed: controller.isLoading.value ? null : controller.completeSetup,
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 52),
                  ),
                  child: controller.isLoading.value
                      ? const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(color: AppColors.primary, strokeWidth: 2),
                        )
                      : const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text("Complete Setup"),
                            SizedBox(width: 8),
                            Icon(Icons.check_circle_outline, size: 18),
                          ],
                        ),
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildToggleOption({required String text, required bool isSelected, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
          boxShadow: isSelected 
              ? [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 4, offset: const Offset(0, 2))]
              : null,
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: isSelected ? AppColors.primary : AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}
