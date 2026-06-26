import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dashboard_controller.dart';
import '../../core/constants/app_colors.dart';
import '../../core/theme/spacing.dart';
import '../../shared/components/kpi_card.dart';
import '../../shared/widgets/app_card.dart';
import '../../shared/widgets/app_chart.dart';
import '../../shared/widgets/app_loader.dart';
import '../../shared/widgets/app_text.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const AppText('Dashboard', isTitleLarge: true),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () => Get.toNamed('/notifications'),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: controller.fetchData,
        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: AppLoader(withBackground: true));
          }

          return SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  crossAxisSpacing: AppSpacing.lg,
                  mainAxisSpacing: AppSpacing.lg,
                  childAspectRatio: 1.0,
                  children: [
                    KPICard(
                      title: 'Revenue',
                      value: controller.totalRevenue,
                      change: controller.revenueGrowth,
                      icon: Icons.trending_up,
                      iconColor: AppColors.success,
                      prefix: '\$',
                    ),
                    KPICard(
                      title: 'Profit',
                      value: controller.totalProfit,
                      change: controller.profitGrowth,
                      icon: Icons.attach_money,
                      iconColor: AppColors.primary,
                      prefix: '\$',
                    ),
                    KPICard(
                      title: 'Sales',
                      value: controller.sales.length.toDouble(),
                      change: controller.salesGrowth,
                      icon: Icons.shopping_cart,
                      iconColor: AppColors.secondary,
                    ),
                    KPICard(
                      title: 'Expenses',
                      value: controller.totalExpenses,
                      change: controller.expenseGrowth,
                      icon: Icons.money_off,
                      iconColor: AppColors.error,
                      prefix: '\$',
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xxl),
                AppCard(
                  child: AppChart(
                    title: 'Revenue Trend',
                    data: controller.revenueChartData,
                    type: ChartType.line,
                    color: AppColors.success,
                  ),
                ),
                const SizedBox(height: AppSpacing.xxl),
                const AppText(
                  'Recent Activity',
                  isTitleLarge: true,
                  fontWeight: FontWeight.bold,
                ),
                const SizedBox(height: AppSpacing.lg),
                if (controller.sales.isEmpty)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(AppSpacing.xxxl),
                      child: AppText('No recent activity', isBodyMedium: true),
                    ),
                  )
                else
                  ...controller.sales.take(5).map((sale) {
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: AppColors.primary.withValues(alpha: 0.1),
                        child: const Icon(Icons.shopping_cart, color: AppColors.primary),
                      ),
                      title: AppText(sale.customerName ?? 'Walk-in Customer'),
                      subtitle: AppText('\$${sale.total.toStringAsFixed(2)}'),
                      trailing: AppText(
                        '${sale.createdAt.day}/${sale.createdAt.month}',
                        color: AppColors.textSecondary,
                      ),
                    );
                  }),
              ],
            ),
          );
        }),
      ),
    );
  }
}
