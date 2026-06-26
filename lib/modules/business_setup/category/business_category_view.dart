import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/auth_header_widget.dart';
import '../../../shared/widgets/business_category_card.dart';
import 'business_category_controller.dart';

class BusinessCategoryView extends GetView<BusinessCategoryController> {
  const BusinessCategoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppTheme.spacing24,
            vertical: AppTheme.spacing24,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const AuthHeaderWidget(
                stepText: "STEP 2 OF 3",
                progressPercent: 0.66,
                title: "Select Your Industry",
                subtitle:
                    "This tailors your ledger charts, tax templates, and default transaction items.",
              ),

              const SizedBox(height: 24),

              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.90
                ),
                itemCount: controller.categories.length,
                itemBuilder: (context, index) {
                  final category = controller.categories[index];

                  return Obx(() {
                    final title = category['title'] as String;
                    final icon = category['icon'] as IconData;

                    return BusinessCategoryCard(
                      title: title,
                      icon: icon,
                      isSelected:
                          controller.selectedCategory.value == title,
                      onTap: () => controller.selectCategory(title),
                    );
                  });
                },
              ),

              const SizedBox(height: 32),

              Obx(() {
                return SizedBox(
                  height: 52,
                  child: ElevatedButton(
                    onPressed: controller.isLoading.value
                        ? null
                        : controller.submitCategory,
                    child: controller.isLoading.value
                        ? const SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text("Continue to Plans"),
                              SizedBox(width: 8),
                              Icon(Icons.arrow_forward),
                            ],
                          ),
                  ),
                );
              }),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}