import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../../shared/widgets/app_card.dart';
import '../../shared/loaders/app_loader.dart';
import '../../shared/empty_states/empty_state.dart';
import 'inventory_controller.dart';

class InventoryView extends GetView<InventoryController> {
  const InventoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Inventory"), centerTitle: true),

      // floatingActionButton: FloatingActionButton.extended(
      //   onPressed: () async {
      //     final result = await Get.toNamed(AppRoutes.addProduct);

      //     if (result == true) {
      //       controller.fetchProducts();
      //     }
      //   },
      //   icon: const Icon(Icons.add),
      //   label: const Text("Add Product"),
      // ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search Product",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (value) {
                controller.searchQuery.value = value;
              },
            ),
          ),

          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const AppLoader();
              }

              if (controller.filteredProducts.isEmpty) {
                if (controller.searchQuery.value.isNotEmpty) {
                  return const Center(
                    child: Text(
                      "No product found",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  );
                }

                return EmptyState(
                  icon: Icons.inventory_2_outlined,
                  title: "No Products",
                  description: "Tap + to add your first product.",
                  buttonText: "Add Product",
                  onButtonPressed: () async {
                    final result = await Get.toNamed(AppRoutes.addProduct);

                    if (result == true) {
                      controller.fetchProducts();
                    }
                  },
                );
              }
              return RefreshIndicator(
                onRefresh: controller.fetchProducts,
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: controller.filteredProducts.length,
                  itemBuilder: (_, index) {
                    final product = controller.filteredProducts[index];

                    return AppCard(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: AppColors.primary.withOpacity(.1),
                          child: const Icon(
                            Icons.inventory,
                            color: AppColors.primary,
                          ),
                        ),

                        title: Text(
                          product.name,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),

                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              product.category?.isNotEmpty == true
                                  ? product.category!
                                  : "No Category",
                            ),

                            Text("Stock : ${product.stock}"),
                          ],
                        ),

                        trailing: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              "\$${product.price.toStringAsFixed(2)}",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppColors.primary,
                              ),
                            ),

                            if (product.isLowStock)
                              const Text(
                                "Low Stock",
                                style: TextStyle(
                                  color: Colors.red,
                                  fontSize: 12,
                                ),
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

// import 'package:bizflow/core/routes/app_routes.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'inventory_controller.dart';
// import '../../core/constants/app_colors.dart';
// import '../../shared/widgets/app_card.dart';
// import '../../shared/loaders/app_loader.dart';
// import '../../shared/empty_states/empty_state.dart';

// class InventoryView extends GetView<InventoryController> {
//   const InventoryView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Inventory'),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.filter_list),
//             onPressed: () {},
//           ),
//         ],
//       ),
//       body: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(16),
//             child: TextField(
//               decoration: InputDecoration(
//                 hintText: 'Search products...',
//                 prefixIcon: const Icon(Icons.search),
//                 filled: true,
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(12),
//                   borderSide: BorderSide.none,
//                 ),
//               ),
//               onChanged: (value) {
//                 controller.searchQuery.value = value;
//               },
//             ),
//           ),
//           Expanded(
//             child: Obx(() {
//               if (controller.isLoading.value) {
//                 return const AppLoader();
//               }

//               if (controller.filteredProducts.isEmpty) {
//                 return EmptyState(
//                   icon: Icons.inventory_2_outlined,
//                   title: 'No Products',
//                   description: 'Add your first product to get started',
//                   buttonText: 'Add Product',
//                   onButtonPressed: () {
//                     Get.toNamed(AppRoutes.addProduct);
//                   },
//                 );
//               }

//               return ListView.builder(
//                 padding: const EdgeInsets.symmetric(horizontal: 16),
//                 itemCount: controller.filteredProducts.length,
//                 itemBuilder: (context, index) {
//                   final product = controller.filteredProducts[index];
//                   return AppCard(
//                     margin: const EdgeInsets.only(bottom: 12),
//                     onTap: () {},
//                     child: Row(
//                       children: [
//                         Container(
//                           width: 60,
//                           height: 60,
//                           decoration: BoxDecoration(
//                             color: AppColors.surfaceVariant,
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           child: product.imageUrl != null
//                               ? ClipRRect(
//                                   borderRadius: BorderRadius.circular(12),
//                                   child: Image.network(
//                                     product.imageUrl!,
//                                     fit: BoxFit.cover,
//                                   ),
//                                 )
//                               : const Icon(Icons.image, color: AppColors.textSecondary),
//                         ),
//                         const SizedBox(width: 12),
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 product.name,
//                                 style: Theme.of(context)
//                                     .textTheme
//                                     .titleMedium
//                                     ?.copyWith(fontWeight: FontWeight.bold),
//                               ),
//                               const SizedBox(height: 4),
//                               Text(
//                                 product.category ?? 'No Category',
//                                 style: TextStyle(color: AppColors.textSecondary),
//                               ),
//                             ],
//                           ),
//                         ),
//                         Column(
//                           crossAxisAlignment: CrossAxisAlignment.end,
//                           children: [
//                             Text(
//                               '\$${product.price.toStringAsFixed(2)}',
//                               style: Theme.of(context)
//                                   .textTheme
//                                   .titleMedium
//                                   ?.copyWith(
//                                     fontWeight: FontWeight.bold,
//                                     color: AppColors.primary,
//                                   ),
//                             ),
//                             const SizedBox(height: 4),
//                             Container(
//                               padding: const EdgeInsets.symmetric(
//                                 horizontal: 8,
//                                 vertical: 4,
//                               ),
//                               decoration: BoxDecoration(
//                                 color: product.stock <= (product.lowStockAlert ?? 5)
//                                     ? AppColors.error.withValues(alpha: 0.1)
//                                     : AppColors.success.withValues(alpha: 0.1),
//                                 borderRadius: BorderRadius.circular(8),
//                               ),
//                               child: Text(
//                                 '${product.stock} in stock',
//                                 style: TextStyle(
//                                   fontSize: 12,
//                                   color: product.stock <= (product.lowStockAlert ?? 5)
//                                       ? AppColors.error
//                                       : AppColors.success,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   );
//                 },
//               );
//             }),
//           ),
//         ],
//       ),
//     );
//   }
// }
