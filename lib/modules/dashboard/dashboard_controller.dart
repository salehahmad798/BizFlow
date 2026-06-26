// import 'package:bizflow/shared/widgets/app_toast.dart';
// import 'package:get/get.dart';
// import '../../data/repositories/sale_repository.dart';
// import '../../data/repositories/expense_repository.dart';
// import '../../core/services/auth_service.dart';
// import '../../core/services/analytics_service.dart';
// import '../../data/models/sale_model.dart';
// import '../../data/models/expense_model.dart';

// class DashboardController extends GetxController {
//   final SaleRepository _saleRepository = SaleRepository();
//   final ExpenseRepository _expenseRepository = ExpenseRepository();
//   final AnalyticsService _analyticsService = AnalyticsService();
//   final AuthService _authService = AuthService.to;

//   final RxList<SaleModel> sales = <SaleModel>[].obs;
//   final RxList<ExpenseModel> expenses = <ExpenseModel>[].obs;
//   final RxBool isLoading = true.obs;
//   final Rx<ChartPeriod> chartPeriod = ChartPeriod.monthly.obs;

//   @override
//   void onInit() {
//     super.onInit();
//     fetchData();
//   }
// //   Future<void> fetchData() async {
// //   print("Dashboard Loading Started");

// //   isLoading.value = true;

// //   try {
// //     final business = _authService.currentBusiness.value;

// //     print("Current Business:");
// //     print(business);

// //     if (business == null) {
// //       print("Business is NULL");
// //       return;
// //     }

// //     print("Business ID: ${business.id}");

// //     final salesData =
// //         await _saleRepository.getSales(business.id);

// //     final expenseData =
// //         await _expenseRepository.getExpenses(business.id);

// //     print("Sales Count: ${salesData.length}");
// //     print("Expense Count: ${expenseData.length}");

// //     sales.assignAll(salesData);
// //     expenses.assignAll(expenseData);
// //   } catch (e, s) {
// //     print("Dashboard Error:");
// //     print(e);
// //     print(s);

// //     Get.snackbar(
// //       "Error",
// //       e.toString(),
// //     );
// //   } finally {
// //     print("Dashboard Loading Finished");
// //     isLoading.value = false;
// //   }
// // }

//   Future<void> fetchData() async {
//     if (_authService.currentBusiness.value == null) return;

//     isLoading.value = true;
//     try {
//       final businessId = _authService.currentBusiness.value!.id;
//       final results = await Future.wait([
//         _saleRepository.getSales(businessId),
//         _expenseRepository.getExpenses(businessId),
//       ]);
//       sales.value = results[0] as List<SaleModel>;
//       expenses.value = results[1] as List<ExpenseModel>;
//     } catch (e) {
      
//       AppToast.error(e.toString());

//     } finally {
//     print("Dashboard Loading Finished");

//       isLoading.value = false;
//     }
//   }

//   double get totalRevenue =>
//       sales.fold(0.0, (sum, sale) => sum + sale.total);

//   double get totalExpenses =>
//       expenses.fold(0.0, (sum, expense) => sum + expense.amount);

//   double get totalProfit => totalRevenue - totalExpenses;

//   double get revenueGrowth => _analyticsService.growthRate(
//         _analyticsService.revenueTrend(sales, chartPeriod.value),
//       );

//   double get profitGrowth => _analyticsService.growthRate(
//         _analyticsService.profitTrend(sales, expenses, chartPeriod.value),
//       );

//   double get salesGrowth {
//     final current = sales.length;
//     if (current == 0) return 0;
//     final lastMonth = sales.where((s) {
//       final now = DateTime.now();
//       return s.createdAt.month == now.month && s.createdAt.year == now.year;
//     }).length;
//     return lastMonth > 0 ? ((current - lastMonth) / lastMonth) * 100 : 0;
//   }

//   double get expenseGrowth => _analyticsService.growthRate(
//         _analyticsService.expenseTrend(expenses, chartPeriod.value),
//       );

//   List<ChartDataPoint> get revenueChartData =>
//       _analyticsService.revenueTrend(sales, chartPeriod.value);

//   List<ChartDataPoint> get salesTrendData => revenueChartData;
// }


import 'package:get/get.dart';

import '../../core/services/auth_service.dart';
import '../../core/services/analytics_service.dart';
import '../../data/models/expense_model.dart';
import '../../data/models/sale_model.dart';
import '../../data/repositories/expense_repository.dart';
import '../../data/repositories/sale_repository.dart';
import '../../shared/widgets/app_toast.dart';

class DashboardController extends GetxController {
  final SaleRepository _saleRepository = SaleRepository();
  final ExpenseRepository _expenseRepository = ExpenseRepository();
  final AnalyticsService _analyticsService = AnalyticsService();
  final AuthService _authService = AuthService.to;

  final RxList<SaleModel> sales = <SaleModel>[].obs;
  final RxList<ExpenseModel> expenses = <ExpenseModel>[].obs;

  final RxBool isLoading = false.obs;
  final Rx<ChartPeriod> chartPeriod = ChartPeriod.monthly.obs;

  Worker? _businessWorker;

  @override
  void onInit() {
    super.onInit();

    _businessWorker = ever(
      _authService.currentBusiness,
      (business) {
        if (business != null) {
          fetchData();
        }
      },
    );

    if (_authService.currentBusiness.value != null) {
      fetchData();
    }
  }

  @override
  void onClose() {
    _businessWorker?.dispose();
    super.onClose();
  }

  Future<void> fetchData() async {
    final business = _authService.currentBusiness.value;

    if (business == null) {
      print("Dashboard : Business NULL");
      return;
    }

    print("Business Loaded : ${business.id}");

    isLoading.value = true;

    try {
      final results = await Future.wait([
        _saleRepository.getSales(business.id),
        _expenseRepository.getExpenses(business.id),
      ]);

      sales.assignAll(results[0] as List<SaleModel>);
      expenses.assignAll(results[1] as List<ExpenseModel>);

      print("Sales : ${sales.length}");
      print("Expenses : ${expenses.length}");
    } catch (e) {
      AppToast.error(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  double get totalRevenue =>
      sales.fold(0.0, (sum, item) => sum + item.total);

  double get totalExpenses =>
      expenses.fold(0.0, (sum, item) => sum + item.amount);

  double get totalProfit =>
      totalRevenue - totalExpenses;

  double get revenueGrowth =>
      _analyticsService.growthRate(
        _analyticsService.revenueTrend(
          sales,
          chartPeriod.value,
        ),
      );

  double get profitGrowth =>
      _analyticsService.growthRate(
        _analyticsService.profitTrend(
          sales,
          expenses,
          chartPeriod.value,
        ),
      );

      double get salesGrowth {
    final current = sales.length;
    if (current == 0) return 0;
    final lastMonth = sales.where((s) {
      final now = DateTime.now();
      return s.createdAt.month == now.month && s.createdAt.year == now.year;
    }).length;
    return lastMonth > 0 ? ((current - lastMonth) / lastMonth) * 100 : 0;
  }

  double get expenseGrowth =>
      _analyticsService.growthRate(
        _analyticsService.expenseTrend(
          expenses,
          chartPeriod.value,
        ),
      );

  List<ChartDataPoint> get revenueChartData =>
      _analyticsService.revenueTrend(
        sales,
        chartPeriod.value,
      );
}