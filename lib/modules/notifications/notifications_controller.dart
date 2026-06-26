import 'package:get/get.dart';
import '../../data/repositories/notification_repository.dart';
import '../../core/services/auth_service.dart';
import '../../data/models/notification_model.dart';

class NotificationsController extends GetxController {
  final NotificationRepository _notificationRepository = NotificationRepository();
  final AuthService _authService = AuthService.to;

  final RxList<NotificationModel> notifications = <NotificationModel>[].obs;
  final RxBool isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchNotifications();
  }

  Future<void> fetchNotifications() async {
    if (_authService.currentBusiness.value == null) return;

    isLoading.value = true;
    try {
      notifications.value =
          await _notificationRepository.getNotifications(_authService.currentBusiness.value!.id);
    } catch (e) {
      Get.snackbar('Error', 'Failed to load notifications');
    } finally {
      isLoading.value = false;
    }
  }
}
