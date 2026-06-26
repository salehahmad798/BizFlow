import 'package:get/get.dart';
import '../../core/services/analytics_service.dart';
import '../../core/services/auth_service.dart';
import '../../data/models/sale_model.dart';
import '../../data/models/expense_model.dart';
import '../../data/models/product_model.dart';

class AnalyticsController extends GetxController {
  final AnalyticsService _analyticsService = AnalyticsService();
  final AuthService _authService = AuthService.to;

  final RxList<SaleModel> sales = <SaleModel>[].obs;
  final RxList<ExpenseModel> expenses = <ExpenseModel>[].obs;
  final RxList<ProductModel> products = <ProductModel>[].obs;
  final RxBool isLoading = true.obs;
  final Rx<ChartPeriod> selectedPeriod = ChartPeriod.monthly.obs;

  List<ChartDataPoint> get revenueData =>
      _analyticsService.revenueTrend(sales, selectedPeriod.value);

  List<ChartDataPoint> get profitData =>
      _analyticsService.profitTrend(sales, expenses, selectedPeriod.value);

  List<ChartDataPoint> get expenseData =>
      _analyticsService.expenseTrend(expenses, selectedPeriod.value);

  List<ChartDataPoint> get topProductsData =>
      _analyticsService.topProducts(sales);

  List<ChartDataPoint> get inventoryData =>
      _analyticsService.inventoryLevels(products);

  double get revenueGrowth => _analyticsService.growthRate(revenueData);
  double get profitGrowth => _analyticsService.growthRate(profitData);

  @override
  void onInit() {
    super.onInit();
    fetchData();
  }

  Future<void> fetchData() async {
    final businessId = _authService.currentBusiness.value?.id;
    if (businessId == null) return;

    isLoading.value = true;
    try {
      final results = await Future.wait([
        _analyticsService.fetchSales(businessId),
        _analyticsService.fetchExpenses(businessId),
        _analyticsService.fetchProducts(businessId),
      ]);
      sales.value = results[0] as List<SaleModel>;
      expenses.value = results[1] as List<ExpenseModel>;
      products.value = results[2] as List<ProductModel>;
    } catch (e) {
      Get.snackbar('Error', 'Failed to load analytics data');
    } finally {
      isLoading.value = false;
    }
  }

  void setPeriod(ChartPeriod period) {
    selectedPeriod.value = period;
  }
}
