import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'more_controller.dart';
import '../../core/constants/app_colors.dart';
import '../../core/services/auth_service.dart';
import '../../shared/widgets/app_card.dart';
import '../customers/customers_binding.dart';
import '../customers/customers_view.dart';
import '../suppliers/suppliers_binding.dart';
import '../suppliers/suppliers_view.dart';
import '../expenses/expenses_binding.dart';
import '../expenses/expenses_view.dart';
import '../purchases/purchases_binding.dart';
import '../purchases/purchases_view.dart';
import '../analytics/analytics_binding.dart';
import '../analytics/analytics_view.dart';
import '../notifications/notifications_binding.dart';
import '../notifications/notifications_view.dart';
import '../subscription/subscription_binding.dart';
import '../subscription/subscription_view.dart';

class MoreView extends GetView<MoreController> {
  const MoreView({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = AuthService.to;
    final menuItems = [
      {
        'title': 'Customers',
        'icon': Icons.people,
        'color': AppColors.primary,
        'onTap': () {
          Get.to(() => const CustomersView(), binding: CustomersBinding());
        },
      },
      {
        'title': 'Suppliers',
        'icon': Icons.local_shipping,
        'color': AppColors.success,
        'onTap': () {
          Get.to(() => const SuppliersView(), binding: SuppliersBinding());
        },
      },
      {
        'title': 'Expenses',
        'icon': Icons.money_off,
        'color': AppColors.error,
        'onTap': () {
          Get.to(() => const ExpensesView(), binding: ExpensesBinding());
        },
      },
      {
        'title': 'Purchases',
        'icon': Icons.shopping_bag,
        'color': AppColors.secondary,
        'onTap': () {
          Get.to(() => const PurchasesView(), binding: PurchasesBinding());
        },
      },
      {
        'title': 'Analytics',
        'icon': Icons.analytics,
        'color': AppColors.primary,
        'onTap': () {
          Get.to(() => const AnalyticsView(), binding: AnalyticsBinding());
        },
      },
      {
        'title': 'Notifications',
        'icon': Icons.notifications,
        'color': AppColors.warning,
        'onTap': () {
          Get.to(() => const NotificationsView(), binding: NotificationsBinding());
        },
      },
      {
        'title': 'Subscription',
        'icon': Icons.subscriptions,
        'color': AppColors.secondary,
        'onTap': () {
          Get.to(() => const SubscriptionView(), binding: SubscriptionBinding());
        },
      },
      {
        'title': 'Settings',
        'icon': Icons.settings,
        'color': AppColors.textSecondary,
        'onTap': () {},
      },
      {
        'title': 'Help & Support',
        'icon': Icons.help_outline,
        'color': AppColors.warning,
        'onTap': () {},
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('More'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          AppCard(
            margin: const EdgeInsets.only(bottom: 24),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 32,
                  backgroundColor: AppColors.primary.withValues(alpha: 0.1),
                  child: Text(
                    authService.currentUser.value?.fullName.isNotEmpty == true
                        ? authService.currentUser.value!.fullName[0].toUpperCase()
                        : 'U',
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        authService.currentUser.value?.fullName ?? 'User',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        authService.currentUser.value?.email ?? '',
                        style: TextStyle(color: AppColors.textSecondary),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        authService.currentBusiness.value?.name ?? 'Business',
                        style: TextStyle(color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          ...menuItems.map((item) {
            return AppCard(
              margin: const EdgeInsets.only(bottom: 8),
              onTap: item['onTap'] as VoidCallback,
              child: ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: (item['color'] as Color).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(item['icon'] as IconData, color: item['color'] as Color),
                ),
                title: Text(
                  item['title'] as String,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              ),
            );
          }),
          const SizedBox(height: 24),
          AppCard(
            child: ListTile(
              leading: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.error.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.logout, color: AppColors.error),
              ),
              title: const Text(
                'Logout',
                style: TextStyle(color: AppColors.error),
              ),
              onTap: controller.logout,
            ),
          ),
        ],
      ),
    );
  }
}
