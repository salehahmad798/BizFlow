import 'package:bizflow/shared/widgets/app_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/routes/app_routes.dart';

class BusinessCategoryController extends GetxController {
  final selectedCategory = "".obs;
  final isLoading = false.obs;

  late String bizName;
  late String legalType;
  late String country;

  final categories = [
    {"title": "Retail & Commerce", "icon": Icons.shopping_bag_outlined},
    {"title": "Professional Services", "icon": Icons.home_repair_service_outlined},
    {"title": "Food & Beverage", "icon": Icons.restaurant},
    {"title": "Tech & Software", "icon": Icons.code_rounded},
    {"title": "Healthcare", "icon": Icons.medical_services_outlined},
    {"title": "Manufacturing & Logistics", "icon": Icons.precision_manufacturing_outlined},
  ];

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments as Map<String, dynamic>?;
    bizName = args?['name'] ?? '';
    legalType = args?['legalType'] ?? '';
    country = args?['country'] ?? '';
  }

  void selectCategory(String category) {
    selectedCategory.value = category;
  }

  void submitCategory() {
    if (selectedCategory.value.isEmpty) {
     
      AppToast.warning("Please choose an industry category");
      return;
    }

    isLoading.value = true;
    try {
      Get.toNamed(
        AppRoutes.subscription,
        arguments: {
          'name': bizName,
          'legalType': legalType,
          'country': country,
          'category': selectedCategory.value,
        },
      );
    } catch (e) {
      
      AppToast.error("Failed to proceed with subscription");
    } finally {
      isLoading.value = false;
    }
  }
}
