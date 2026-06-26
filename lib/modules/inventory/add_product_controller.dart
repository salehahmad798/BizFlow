import 'package:bizflow/modules/inventory/inventory_controller.dart';
import 'package:bizflow/modules/main/main_controller.dart' show MainController;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';

import '../../core/services/auth_service.dart';
import '../../data/models/product_model.dart';
import '../../data/repositories/product_repository.dart';
import '../../shared/widgets/app_toast.dart';

class AddProductController extends GetxController {
  final ProductRepository _repository = ProductRepository();
  final AuthService _authService = AuthService.to;

  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final categoryController = TextEditingController();
  final priceController = TextEditingController();
  final stockController = TextEditingController();

  final RxBool isLoading = false.obs;

  Future<void> saveProduct() async {
    if (!formKey.currentState!.validate()) return;

    if (_authService.currentBusiness.value == null) {
      AppToast.error("Business not found");
      return;
    }

    isLoading.value = true;

    try {
      final businessId = _authService.currentBusiness.value!.id;

      final product = ProductModel(
        id: const Uuid().v4(),
        businessId: businessId,
        name: nameController.text.trim(),
        description: "",
        category: categoryController.text.trim(),
        sku: "",
        barcode: "",
        price: double.parse(priceController.text.trim()),
        cost: 0,
        stock: int.parse(stockController.text.trim()),
        lowStockAlert: 5,
        imageUrl: null,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      debugPrint("Business ID : $businessId");
      debugPrint("Product : ${product.toMap()}");

     await _repository.addProduct(businessId, product);

AppToast.success("Product Saved Successfully");

// Change to Inventory tab
Get.find<MainController>().changePage(1);

// Refresh products
if (Get.isRegistered<InventoryController>()) {
  await Get.find<InventoryController>().fetchProducts();
}

// Close Add Product screen
Get.back();
    } catch (e) {
      debugPrint(e.toString());
      AppToast.error(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    categoryController.dispose();
    priceController.dispose();
    stockController.dispose();
    super.onClose();
  }
}