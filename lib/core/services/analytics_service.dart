import 'package:get/get.dart';
import '../../data/models/sale_model.dart';
import '../../data/models/expense_model.dart';
import '../../data/models/product_model.dart';
import '../../data/repositories/sale_repository.dart';
import '../../data/repositories/expense_repository.dart';
import '../../data/repositories/product_repository.dart';

enum ChartPeriod { daily, weekly, monthly, yearly }

class ChartDataPoint {
  final String label;
  final double value;
  final DateTime date;

  const ChartDataPoint({
    required this.label,
    required this.value,
    required this.date,
  });
}

class AnalyticsService extends GetxService {
  static AnalyticsService get to => Get.find();

  final SaleRepository _saleRepository = SaleRepository();
  final ExpenseRepository _expenseRepository = ExpenseRepository();
  final ProductRepository _productRepository = ProductRepository();

  Future<List<SaleModel>> fetchSales(String businessId) =>
      _saleRepository.getSales(businessId);

  Future<List<ExpenseModel>> fetchExpenses(String businessId) =>
      _expenseRepository.getExpenses(businessId);

  Future<List<ProductModel>> fetchProducts(String businessId) =>
      _productRepository.getProducts(businessId);

  List<ChartDataPoint> revenueTrend(
    List<SaleModel> sales,
    ChartPeriod period,
  ) {
    final grouped = _groupByPeriod(
      sales.map((s) => (s.createdAt, s.total)).toList(),
      period,
    );
    return grouped;
  }

  List<ChartDataPoint> expenseTrend(
    List<ExpenseModel> expenses,
    ChartPeriod period,
  ) {
    return _groupByPeriod(
      expenses.map((e) => (e.date, e.amount)).toList(),
      period,
    );
  }

  List<ChartDataPoint> profitTrend(
    List<SaleModel> sales,
    List<ExpenseModel> expenses,
    ChartPeriod period,
  ) {
    final revenue = revenueTrend(sales, period);
    final expense = expenseTrend(expenses, period);
    return revenue.asMap().entries.map((entry) {
      final idx = entry.key;
      final rev = entry.value;
      final exp = idx < expense.length ? expense[idx].value : 0.0;
      return ChartDataPoint(
        label: rev.label,
        value: rev.value - exp,
        date: rev.date,
      );
    }).toList();
  }

  List<ChartDataPoint> topProducts(List<SaleModel> sales, {int limit = 5}) {
    final totals = <String, double>{};
    for (final sale in sales) {
      for (final item in sale.items) {
        totals[item.productName] =
            (totals[item.productName] ?? 0) + item.total;
      }
    }
    final sorted = totals.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return sorted.take(limit).map((e) {
      return ChartDataPoint(
        label: e.key,
        value: e.value,
        date: DateTime.now(),
      );
    }).toList();
  }

  List<ChartDataPoint> inventoryLevels(List<ProductModel> products) {
    return products.map((p) {
      return ChartDataPoint(
        label: p.name,
        value: p.stock.toDouble(),
        date: DateTime.now(),
      );
    }).toList();
  }

  double growthRate(List<ChartDataPoint> data) {
    if (data.length < 2) return 0;
    final current = data.last.value;
    final previous = data[data.length - 2].value;
    if (previous == 0) return current > 0 ? 100 : 0;
    return ((current - previous) / previous) * 100;
  }

  List<ChartDataPoint> _groupByPeriod(
    List<(DateTime, double)> entries,
    ChartPeriod period,
  ) {
    if (entries.isEmpty) return [];

    final buckets = <String, double>{};
    final dates = <String, DateTime>{};

    for (final (date, value) in entries) {
      final key = _periodKey(date, period);
      buckets[key] = (buckets[key] ?? 0) + value;
      dates[key] = date;
    }

    final keys = buckets.keys.toList()..sort();
    return keys.map((key) {
      return ChartDataPoint(
        label: key,
        value: buckets[key]!,
        date: dates[key]!,
      );
    }).toList();
  }

  String _periodKey(DateTime date, ChartPeriod period) {
    switch (period) {
      case ChartPeriod.daily:
        return '${date.day}/${date.month}';
      case ChartPeriod.weekly:
        return 'W${_weekOfYear(date)}';
      case ChartPeriod.monthly:
        return '${_monthName(date.month)} ${date.year}';
      case ChartPeriod.yearly:
        return '${date.year}';
    }
  }

  int _weekOfYear(DateTime date) {
    final start = DateTime(date.year, 1, 1);
    return ((date.difference(start).inDays) / 7).ceil();
  }

  String _monthName(int month) {
    const names = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return names[month - 1];
  }
}
