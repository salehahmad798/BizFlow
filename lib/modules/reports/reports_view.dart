import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'reports_controller.dart';
import '../../core/constants/app_colors.dart';
import '../../shared/widgets/app_card.dart';

class ReportsView extends GetView<ReportsController> {
  const ReportsView({super.key});

  @override
  Widget build(BuildContext context) {
    final reports = [
      {
        'title': 'Profit & Loss',
        'icon': Icons.analytics,
        'color': AppColors.primary,
      },
      {
        'title': 'Sales Report',
        'icon': Icons.shopping_cart,
        'color': AppColors.success,
      },
      {
        'title': 'Inventory Report',
        'icon': Icons.inventory,
        'color': AppColors.secondary,
      },
      {
        'title': 'Expense Report',
        'icon': Icons.money_off,
        'color': AppColors.error,
      },
      {
        'title': 'Customer Report',
        'icon': Icons.people,
        'color': AppColors.warning,
      },
      {
        'title': 'Supplier Report',
        'icon': Icons.local_shipping,
        'color': Colors.purple,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reports'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: reports.length,
        itemBuilder: (context, index) {
          final report = reports[index];
          return AppCard(
            margin: const EdgeInsets.only(bottom: 12),
            onTap: () {},
            child: ListTile(
              leading: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: (report['color'] as Color).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(report['icon'] as IconData, color: report['color'] as Color),
              ),
              title: Text(
                report['title'] as String,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            ),
          );
        },
      ),
    );
  }
}
