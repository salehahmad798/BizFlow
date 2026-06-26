import 'package:get/get.dart';
import '../../data/repositories/expense_repository.dart';
import '../../core/services/auth_service.dart';
import '../../data/models/expense_model.dart';

class ExpensesController extends GetxController {
  final ExpenseRepository _expenseRepository = ExpenseRepository();
  final AuthService _authService = AuthService.to;

  final RxList<ExpenseModel> expenses = <ExpenseModel>[].obs;
  final RxBool isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchExpenses();
  }

  Future<void> fetchExpenses() async {
    if (_authService.currentBusiness.value == null) return;

    isLoading.value = true;
    try {
      expenses.value =
          await _expenseRepository.getExpenses(_authService.currentBusiness.value!.id);
    } catch (e) {
      Get.snackbar('Error', 'Failed to load expenses');
    } finally {
      isLoading.value = false;
    }
  }
}
