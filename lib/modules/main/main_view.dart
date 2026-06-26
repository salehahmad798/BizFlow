import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';

import '../dashboard/dashboard_view.dart';
import '../inventory/inventory_view.dart';
import '../sales/sales_view.dart';
import '../reports/reports_view.dart';
import '../more/more_view.dart';
import 'main_controller.dart';

class MainView extends GetView<MainController> {
  const MainView({super.key});

  @override
  Widget build(BuildContext context) {
    final pages = [
      const DashboardView(),
      const InventoryView(),
      const SalesView(),
      const ReportsView(),
      const MoreView(),
    ];

    return Scaffold(
      body: Obx(
        () => IndexedStack(
          index: controller.currentIndex.value,
          children: pages,
        ),
      ),

      bottomNavigationBar: Obx(
        () => NavigationBar(
          selectedIndex: controller.currentIndex.value,
          onDestinationSelected: controller.changePage,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.dashboard_outlined),
              selectedIcon: Icon(Icons.dashboard),
              label: "Dashboard",
            ),
            NavigationDestination(
              icon: Icon(Icons.inventory_2_outlined),
              selectedIcon: Icon(Icons.inventory_2),
              label: "Inventory",
            ),
            NavigationDestination(
              icon: Icon(Icons.shopping_cart_outlined),
              selectedIcon: Icon(Icons.shopping_cart),
              label: "Sales",
            ),
            NavigationDestination(
              icon: Icon(Icons.analytics_outlined),
              selectedIcon: Icon(Icons.analytics),
              label: "Reports",
            ),
            NavigationDestination(
              icon: Icon(Icons.menu_outlined),
              selectedIcon: Icon(Icons.menu),
              label: "More",
            ),
          ],
        ),
      ),

      floatingActionButton: Obx(() {
        if (controller.currentIndex.value > 2) {
          return const SizedBox.shrink();
        }

        return FloatingActionButton(
          child: const Icon(Icons.add),
          onPressed: () => _showFABMenu(context),
        );
      }),
    );
  }

  void _showFABMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24),
        ),
      ),
      builder: (_) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(
                  Icons.shopping_cart,
                  color: AppColors.primary,
                ),
                title: const Text("New Sale"),
                onTap: () {
                  Get.back();
                  controller.changePage(2);
                },
              ),

              ListTile(
                leading: const Icon(
                  Icons.inventory_2,
                  color: AppColors.primary,
                ),
                title: const Text("Add Product"),
                onTap: () {
                  Get.back();
                  Get.toNamed(AppRoutes.addProduct);
                },
              ),

              ListTile(
                leading: const Icon(
                  Icons.person_add_alt_1,
                  color: AppColors.primary,
                ),
                title: const Text("Add Customer"),
                onTap: () {
                  Get.back();
                  // TODO: Navigate to Add Customer screen
                },
              ),
            ],
          ),
        );
      },
    );
  }
}