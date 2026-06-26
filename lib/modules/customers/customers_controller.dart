import 'package:get/get.dart';
import '../../data/repositories/customer_repository.dart';
import '../../core/services/auth_service.dart';
import '../../data/models/customer_model.dart';

class CustomersController extends GetxController {
  final CustomerRepository _customerRepository = CustomerRepository();
  final AuthService _authService = AuthService.to;

  final RxList<CustomerModel> customers = <CustomerModel>[].obs;
  final RxBool isLoading = true.obs;
  final RxString searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCustomers();
  }

  Future<void> fetchCustomers() async {
    if (_authService.currentBusiness.value == null) return;

    isLoading.value = true;
    try {
      customers.value =
          await _customerRepository.getCustomers(_authService.currentBusiness.value!.id);
    } catch (e) {
      Get.snackbar('Error', 'Failed to load customers');
    } finally {
      isLoading.value = false;
    }
  }

  List<CustomerModel> get filteredCustomers {
    if (searchQuery.value.isEmpty) {
      return customers;
    }
    return customers
        .where((customer) =>
            customer.name.toLowerCase().contains(searchQuery.value.toLowerCase()))
        .toList();
  }
}
