import 'package:get/get.dart';
import 'business_category_controller.dart';

class BusinessCategoryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BusinessCategoryController>(() => BusinessCategoryController());
  }
}
