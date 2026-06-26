import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'analytics_controller.dart';
import '../../core/constants/app_colors.dart';
import '../../core/services/analytics_service.dart';
import '../../core/theme/spacing.dart';
import '../../shared/widgets/app_card.dart';
import '../../shared/widgets/app_chart.dart';
import '../../shared/widgets/app_loader.dart';
import '../../shared/widgets/app_text.dart';

class AnalyticsView extends GetView<AnalyticsController> {
  const AnalyticsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const AppText('Analytics', isTitleLarge: true),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: controller.fetchData,
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: AppLoader(withBackground: true));
        }

        return RefreshIndicator(
          onRefresh: controller.fetchData,
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            children: [
              _PeriodSelector(controller: controller),
              const SizedBox(height: AppSpacing.lg),
              AppCard(
                margin: const EdgeInsets.only(bottom: AppSpacing.lg),
                child: AppChart(
                  title: 'Revenue Trends (${controller.revenueGrowth.toStringAsFixed(1)}% growth)',
                  data: controller.revenueData,
                  type: ChartType.line,
                  color: AppColors.success,
                ),
              ),
              AppCard(
                margin: const EdgeInsets.only(bottom: AppSpacing.lg),
                child: AppChart(
                  title: 'Profit Trends (${controller.profitGrowth.toStringAsFixed(1)}% growth)',
                  data: controller.profitData,
                  type: ChartType.line,
                  color: AppColors.primary,
                ),
              ),
              AppCard(
                margin: const EdgeInsets.only(bottom: AppSpacing.lg),
                child: AppChart(
                  title: 'Expense Breakdown',
                  data: controller.expenseData,
                  type: ChartType.bar,
                  color: AppColors.error,
                ),
              ),
              AppCard(
                margin: const EdgeInsets.only(bottom: AppSpacing.lg),
                child: AppChart(
                  title: 'Top Products',
                  data: controller.topProductsData,
                  type: ChartType.bar,
                  color: AppColors.secondary,
                ),
              ),
              AppCard(
                child: AppChart(
                  title: 'Inventory Levels',
                  data: controller.inventoryData,
                  type: ChartType.pie,
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}

class _PeriodSelector extends StatelessWidget {
  final AnalyticsController controller;

  const _PeriodSelector({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() => SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: ChartPeriod.values.map((period) {
              final isSelected = controller.selectedPeriod.value == period;
              return Padding(
                padding: const EdgeInsets.only(right: AppSpacing.sm),
                child: FilterChip(
                  label: Text(period.name[0].toUpperCase() + period.name.substring(1)),
                  selected: isSelected,
                  onSelected: (_) => controller.setPeriod(period),
                  selectedColor: AppColors.primary.withValues(alpha: 0.15),
                  checkmarkColor: AppColors.primary,
                ),
              );
            }).toList(),
          ),
        ));
  }
}
