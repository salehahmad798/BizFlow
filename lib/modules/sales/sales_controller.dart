import 'package:get/get.dart';
import '../../data/repositories/sale_repository.dart';
import '../../core/services/auth_service.dart';
import '../../data/models/sale_model.dart';

class SalesController extends GetxController {
  final SaleRepository _saleRepository = SaleRepository();
  final AuthService _authService = AuthService.to;

  final RxList<SaleModel> sales = <SaleModel>[].obs;
  final RxBool isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchSales();
  }

  Future<void> fetchSales() async {
    if (_authService.currentBusiness.value == null) return;

    isLoading.value = true;
    try {
      sales.value =
          await _saleRepository.getSales(_authService.currentBusiness.value!.id);
    } catch (e) {
      Get.snackbar('Error', 'Failed to load sales');
    } finally {
      isLoading.value = false;
    }
  }
}
