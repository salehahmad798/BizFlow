import 'package:bizflow/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppToast {
  AppToast._();

  static void _show({
    required String title,
    required String message,
    required Color backgroundColor,
    required IconData icon,
  }) {
    Get.closeAllSnackbars();

    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: backgroundColor,
      colorText: Colors.white,
      icon: Icon(
        icon,
        color: Colors.white,
      ),
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      duration: const Duration(seconds: 3),
      animationDuration: const Duration(milliseconds: 300),
      shouldIconPulse: false,
      isDismissible: true,
      forwardAnimationCurve: Curves.easeOut,
    );
  }

  static void success(String message) {
    _show(
      title: "Success",
      message: message,
      backgroundColor: AppColors.success,
      icon: Icons.check_circle_outline,
    );
  }

  static void error(String message) {
    _show(
      title: "Error",
      message: message,
      backgroundColor: AppColors.error,
      icon: Icons.error_outline,
    );
  }

  static void warning(String message) {
    _show(
      title: "Warning",
      message: message,
      backgroundColor: AppColors.warning,
      icon: Icons.warning_amber_outlined,
    );
  }

  static void info(String message) {
    _show(
      title: "Info",
      message: message,
      backgroundColor: AppColors.secondary,
      icon: Icons.info_outline,
    );
  }
}