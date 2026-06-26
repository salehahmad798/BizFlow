import 'package:bizflow/shared/widgets/app_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/routes/app_routes.dart';

class BusinessRegistrationController extends GetxController {
  final nameController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  final legalTypes = ["LLC", "Sole Proprietorship", "Corporation", "Partnership", "S-Corp"];
  final selectedLegalType = "LLC".obs;

  final countries = ["United States", "United Kingdom", "Canada", "Australia", "Singapore", "Germany"];
  final selectedCountry = "United States".obs;

  final isLoading = false.obs;

  void submitRegistration() {
    if (!formKey.currentState!.validate()) return;

    isLoading.value = true;
    try {
      // Pass data as arguments to the next screen
      Get.toNamed(
        AppRoutes.businessCategory,
        arguments: {
          'name': nameController.text.trim(),
          'legalType': selectedLegalType.value,
          'country': selectedCountry.value,
        },
      );
    } catch (e) {
    
     AppToast.error("Error: ${e.toString()}");
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    super.onClose();
  }
}
