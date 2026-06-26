import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/constants/app_colors.dart';
import '../../shared/loaders/app_loader.dart';
import '../../shared/widgets/app_button.dart';
import 'add_product_controller.dart';

class AddProductView extends GetView<AddProductController> {
  const AddProductView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Product"), centerTitle: true),
      body: Form(
        key: controller.formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            /// Product Name
            TextFormField(
              controller: controller.nameController,
              decoration: const InputDecoration(
                labelText: "Product Name",
                prefixIcon: Icon(Icons.inventory_2_outlined),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return "Enter product name";
                }
                return null;
              },
            ),

            const SizedBox(height: 16),

            /// Category
            TextFormField(
              controller: controller.categoryController,
              decoration: const InputDecoration(
                labelText: "Category",
                prefixIcon: Icon(Icons.category_outlined),
              ),
            ),

            const SizedBox(height: 16),

            /// Price
            TextFormField(
              controller: controller.priceController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: "Selling Price",
                prefixIcon: Icon(Icons.attach_money),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Enter price";
                }

                if (double.tryParse(value) == null) {
                  return "Invalid price";
                }

                return null;
              },
            ),

            const SizedBox(height: 16),

            /// Stock
            TextFormField(
              controller: controller.stockController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Opening Stock",
                prefixIcon: Icon(Icons.numbers),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Enter stock";
                }

                if (int.tryParse(value) == null) {
                  return "Invalid stock";
                }

                return null;
              },
            ),

            const SizedBox(height: 40),

            /// Save Button
            const SizedBox(height: 40),

            Obx(() {
              if (controller.isLoading.value) {
                return const Center(child: AppLoader());
              }

              return AppButton(
                text: "Save Product",
                onPressed: controller.saveProduct,
              );
            }),
          ],
        ),
      ),
    );
  }
}
