// import 'package:get/get.dart';
// import '../../../core/routes/app_routes.dart';

// class SetupCompleteController extends GetxController {
//   void goToDashboard() {
//     Get.offAllNamed(AppRoutes.main);
//   }/
// }


import 'package:get/get.dart';

import '../../../core/routes/app_routes.dart';
import '../../../core/services/auth_service.dart';

class SetupCompleteController extends GetxController {

  Future<void> goToDashboard() async {

    await AuthService.to.refreshCurrentSession();

    Get.offAllNamed(AppRoutes.main);

  }

}