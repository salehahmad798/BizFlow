// import 'package:get/get.dart';
// import 'package:get_storage/get_storage.dart';
// import '../../core/routes/app_routes.dart';
// import '../../core/services/auth_service.dart';
// import '../../core/utils/constants.dart';

// class SplashController extends GetxController {
//   final AuthService _authService = AuthService.to;
//   final GetStorage _storage = GetStorage();

//   @override
//   void onInit() {
//     super.onInit();
//     _startNavigationDelay();
//   }

//   Future<void> _startNavigationDelay() async {
//     await Future.delayed(const Duration(milliseconds: 2500));
//     _navigateToNextScreen();
//   }

//   void _navigateToNextScreen() {
//     final isOnboardingCompleted =
//         _storage.read(Constants.keyOnboardingCompleted) ?? false;

//     if (!isOnboardingCompleted) {
//       Get.offAllNamed(AppRoutes.onboardingOne);
//       return;
//     }

//     // if (_authService.isLoggedIn.value) {
//     //   if (_authService.currentUser.value?.businessId != null) {
//     //     Get.offAllNamed(AppRoutes.main);
//     //   } else {
//     //     Get.offAllNamed(AppRoutes.businessRegistration);
//     //   }
//     // } else {
//     //   Get.offAllNamed(AppRoutes.getStarted);
//     // }

// if (_authService.isLoggedIn.value) {

//   await _authService.refreshCurrentSession();

//   if (_authService.currentBusiness.value != null) {
//     Get.offAllNamed(AppRoutes.main);
//   } else {
//     Get.offAllNamed(AppRoutes.businessRegistration);
//   }

// } else {
//   Get.offAllNamed(AppRoutes.getStarted);
// }

//   }
// }


import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../core/routes/app_routes.dart';
import '../../core/services/auth_service.dart';
import '../../core/utils/constants.dart';

class SplashController extends GetxController {
  final AuthService _authService = AuthService.to;
  final GetStorage _storage = GetStorage();

  @override
  void onInit() {
    super.onInit();
    _startNavigationDelay();
  }

  Future<void> _startNavigationDelay() async {
    await Future.delayed(const Duration(milliseconds: 2500));
    await _navigateToNextScreen();
  }

  Future<void> _navigateToNextScreen() async {
    final bool isOnboardingCompleted =
        _storage.read(Constants.keyOnboardingCompleted) ?? false;

    if (!isOnboardingCompleted) {
      Get.offAllNamed(AppRoutes.onboardingOne);
      return;
    }

    if (!_authService.isLoggedIn.value) {
      Get.offAllNamed(AppRoutes.getStarted);
      return;
    }

    /// Wait until user & business are completely loaded
    await _authService.refreshCurrentSession();

    if (_authService.currentBusiness.value != null) {
      Get.offAllNamed(AppRoutes.main);
    } else {
      Get.offAllNamed(AppRoutes.businessRegistration);
    }
  }
}