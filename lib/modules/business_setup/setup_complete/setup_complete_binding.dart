import 'package:get/get.dart';
import 'setup_complete_controller.dart';

class SetupCompleteBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SetupCompleteController>(() => SetupCompleteController());
  }
}
