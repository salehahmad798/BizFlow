import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/app_dropdown_field.dart';
import '../../../shared/widgets/app_text_fields.dart';
import '../../../shared/widgets/auth_header_widget.dart';
import 'business_registration_controller.dart';

class BusinessRegistrationView
    extends GetView<BusinessRegistrationController> {
  const BusinessRegistrationView({super.key});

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
          child: Form(
            key: controller.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const AuthHeaderWidget(
                  stepText: "STEP 1 OF 3",
                  progressPercent: 0.33,
                  title: "Set Up Your Business Profile",
                  subtitle:
                      "Provide your official business identity details to configure your ledger.",
                ),

                const SizedBox(height: 24),

                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.border),
                    boxShadow: AppTheme.softShadow,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      /// Business Name
                      AppTextField(
                        controller: controller.nameController,
                        labelText: "Legal Business Name",
                        hintText: "Acme Corporation",
                        prefixIcon: Icons.business_outlined,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "Please enter business name";
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 20),

                      /// Legal Type
                      Obx(
                        () => AppDropdownField<String>(
                          labelText: "Legal Entity Type",
                          value: controller.selectedLegalType.value,
                          items: controller.legalTypes,
                          itemLabel: (item) => item,
                          hintText: "Select legal entity",
                          prefixIcon: Icons.gavel_outlined,
                          onChanged: (value) {
                            if (value != null) {
                              controller.selectedLegalType.value = value;
                            }
                          },
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Please select legal entity";
                            }
                            return null;
                          },
                        ),
                      ),

                      const SizedBox(height: 20),

                      /// Country
                      Obx(
                        () => AppDropdownField<String>(
                          labelText: "Country of Registration",
                          value: controller.selectedCountry.value,
                          items: controller.countries,
                          itemLabel: (item) => item,
                          hintText: "Select country",
                          prefixIcon: Icons.public,
                          onChanged: (value) {
                            if (value != null) {
                              controller.selectedCountry.value = value;
                            }
                          },
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Please select country";
                            }
                            return null;
                          },
                        ),
                      ),

                      const SizedBox(height: 32),

                      /// Continue Button
                      Obx(
                        () => SizedBox(
                          height: 52,
                          child: ElevatedButton.icon(
                            onPressed: controller.isLoading.value
                                ? null
                                : controller.submitRegistration,
                            icon: controller.isLoading.value
                                ? const SizedBox(
                                    width: 18,
                                    height: 18,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Colors.white,
                                    ),
                                  )
                                : const Icon(Icons.arrow_forward),
                            label: Text(
                              controller.isLoading.value
                                  ? "Please wait..."
                                  : "Continue to Industry",
                            ),
                            iconAlignment: IconAlignment.end,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}