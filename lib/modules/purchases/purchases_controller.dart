import 'package:get/get.dart';
import '../../data/repositories/purchase_repository.dart';
import '../../core/services/auth_service.dart';
import '../../data/models/purchase_model.dart';

class PurchasesController extends GetxController {
  final PurchaseRepository _purchaseRepository = PurchaseRepository();
  final AuthService _authService = AuthService.to;

  final RxList<PurchaseModel> purchases = <PurchaseModel>[].obs;
  final RxBool isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchPurchases();
  }

  Future<void> fetchPurchases() async {
    if (_authService.currentBusiness.value == null) return;

    isLoading.value = true;
    try {
      purchases.value =
          await _purchaseRepository.getPurchases(_authService.currentBusiness.value!.id);
    } catch (e) {
      Get.snackbar('Error', 'Failed to load purchases');
    } finally {
      isLoading.value = false;
    }
  }
}
