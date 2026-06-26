import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../core/services/auth_service.dart';
import '../core/services/storage_service.dart';
import '../core/network/api_client.dart';
import '../core/theme/theme_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<ThemeController>(ThemeController(), permanent: true);
    Get.put<AuthService>(AuthService(), permanent: true);
    Get.put<StorageService>(StorageService(), permanent: true);
    Get.put<ApiClient>(ApiClient(), permanent: true);
    Get.put<GetStorage>(GetStorage(), permanent: true);
  }
}
