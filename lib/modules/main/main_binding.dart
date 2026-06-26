// import 'package:get/get.dart';
// import 'main_controller.dart';

// class MainBinding extends Bindings {
//   @override
//   void dependencies() {
//     Get.lazyPut(() => MainController());
//   }
// }

import 'package:bizflow/modules/dashboard/dashboard_controller.dart';
import 'package:bizflow/modules/inventory/inventory_controller.dart' show InventoryController;
import 'package:bizflow/modules/main/main_controller.dart';
import 'package:bizflow/modules/more/more_controller.dart' show MoreController;
import 'package:bizflow/modules/reports/reports_controller.dart' show ReportsController;
import 'package:bizflow/modules/sales/sales_controller.dart' show SalesController;
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/bindings_interface.dart';
import 'package:get/get_instance/src/extension_instance.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MainController>(() => MainController());

    Get.lazyPut<DashboardController>(() => DashboardController());

    Get.lazyPut<InventoryController>(() => InventoryController());

    Get.lazyPut<SalesController>(() => SalesController());

    Get.lazyPut<ReportsController>(() => ReportsController());

    Get.lazyPut<MoreController>(() => MoreController());
  }
}