import 'package:get/get.dart';
import '../../data/repositories/supplier_repository.dart';
import '../../core/services/auth_service.dart';
import '../../data/models/supplier_model.dart';

class SuppliersController extends GetxController {
  final SupplierRepository _supplierRepository = SupplierRepository();
  final AuthService _authService = AuthService.to;

  final RxList<SupplierModel> suppliers = <SupplierModel>[].obs;
  final RxBool isLoading = true.obs;
  final RxString searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchSuppliers();
  }

  Future<void> fetchSuppliers() async {
    if (_authService.currentBusiness.value == null) return;

    isLoading.value = true;
    try {
      suppliers.value =
          await _supplierRepository.getSuppliers(_authService.currentBusiness.value!.id);
    } catch (e) {
      Get.snackbar('Error', 'Failed to load suppliers');
    } finally {
      isLoading.value = false;
    }
  }

  List<SupplierModel> get filteredSuppliers {
    if (searchQuery.value.isEmpty) {
      return suppliers;
    }
    return suppliers
        .where((supplier) =>
            supplier.name.toLowerCase().contains(searchQuery.value.toLowerCase()))
        .toList();
  }
}
