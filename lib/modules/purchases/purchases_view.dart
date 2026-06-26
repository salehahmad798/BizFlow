import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'purchases_controller.dart';
import '../../core/constants/app_colors.dart';
import '../../core/utils/formatters.dart';
import '../../shared/widgets/app_card.dart';
import '../../shared/loaders/app_loader.dart';
import '../../shared/empty_states/empty_state.dart';

class PurchasesView extends GetView<PurchasesController> {
  const PurchasesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Purchases'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {},
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const AppLoader();
        }

        if (controller.purchases.isEmpty) {
          return EmptyState(
            icon: Icons.shopping_bag_outlined,
            title: 'No Purchases',
            description: 'Add your first purchase to get started',
            buttonText: 'Add Purchase',
            onButtonPressed: () {},
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.purchases.length,
          itemBuilder: (context, index) {
            final purchase = controller.purchases[index];
            return AppCard(
              margin: const EdgeInsets.only(bottom: 12),
              onTap: () {},
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Purchase #${purchase.id.substring(0, 8).toUpperCase()}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: purchase.status == 'Completed'
                              ? AppColors.success.withValues(alpha: 0.1)
                              : AppColors.warning.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          purchase.status,
                          style: TextStyle(
                            color: purchase.status == 'Completed'
                                ? AppColors.success
                                : AppColors.warning,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  if (purchase.supplierName != null)
                    Text(purchase.supplierName!),
                  const SizedBox(height: 4),
                  Text(Formatters.date(purchase.createdAt)),
                  const SizedBox(height: 8),
                  const Divider(),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Total'),
                      Text(
                        Formatters.currency(purchase.total),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.error,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      }),
    );
  }
}
