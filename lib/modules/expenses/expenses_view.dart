import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'expenses_controller.dart';
import '../../core/constants/app_colors.dart';
import '../../core/utils/formatters.dart';
import '../../shared/widgets/app_card.dart';
import '../../shared/loaders/app_loader.dart';
import '../../shared/empty_states/empty_state.dart';

class ExpensesView extends GetView<ExpensesController> {
  const ExpensesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Expenses'),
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

        if (controller.expenses.isEmpty) {
          return EmptyState(
            icon: Icons.money_off_outlined,
            title: 'No Expenses',
            description: 'Add your first expense to get started',
            buttonText: 'Add Expense',
            onButtonPressed: () {},
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.expenses.length,
          itemBuilder: (context, index) {
            final expense = controller.expenses[index];
            return AppCard(
              margin: const EdgeInsets.only(bottom: 12),
              onTap: () {},
              child: ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.error.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.money_off,
                    color: AppColors.error,
                  ),
                ),
                title: Text(
                  expense.title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(expense.category),
                    Text(Formatters.date(expense.date)),
                  ],
                ),
                trailing: Text(
                  Formatters.currency(expense.amount),
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.error,
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
