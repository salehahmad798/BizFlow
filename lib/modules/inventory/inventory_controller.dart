import 'package:bizflow/shared/widgets/app_toast.dart';
import 'package:cloud_firestore/cloud_firestore.dart' show FirebaseFirestore;
import 'package:get/get.dart';
import '../../data/repositories/product_repository.dart';
import '../../core/services/auth_service.dart';
import '../../data/models/product_model.dart';

class InventoryController extends GetxController {
  final ProductRepository _productRepository = ProductRepository();
  final AuthService _authService = AuthService.to;

  final RxList<ProductModel> products = <ProductModel>[].obs;
  final RxBool isLoading = true.obs;
  final RxString searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  Future<void> fetchProducts() async {
    if (_authService.currentBusiness.value == null) return;

    isLoading.value = true;
    try {
      products.value =
          await _productRepository.getProducts(_authService.currentBusiness.value!.id);
    } catch (e) {
      
      AppToast.error('Failed to load products');
    } finally {
      isLoading.value = false;
    }
  }

  List<ProductModel> get filteredProducts {
    if (searchQuery.value.isEmpty) {
      return products;
    }
    return products
        .where((product) =>
            product.name.toLowerCase().contains(searchQuery.value.toLowerCase()))
        .toList();
  }















}
