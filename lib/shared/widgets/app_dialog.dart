import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/theme/spacing.dart';
import 'app_button.dart';
import 'app_text.dart';

class AppDialog {
  static Future<T?> show<T>(
    BuildContext context, {
    required String title,
    required String message,
    String confirmText = 'OK',
    VoidCallback? onConfirm,
  }) {
    return showDialog<T>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: AppText(title, isTitleLarge: true, fontWeight: FontWeight.bold),
        content: AppText(message, isBodyMedium: true),
        actions: [
          AppButton(
            text: confirmText,
            onPressed: () {
              Navigator.of(ctx).pop();
              onConfirm?.call();
            },
            height: 44,
            width: 100,
          ),
        ],
      ),
    );
  }
}

class ConfirmationDialog {
  static Future<bool> show(
    BuildContext context, {
    required String title,
    required String message,
    String confirmText = 'Confirm',
    String cancelText = 'Cancel',
  }) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: AppText(title, isTitleLarge: true, fontWeight: FontWeight.bold),
        content: AppText(message, isBodyMedium: true),
        actionsPadding: const EdgeInsets.all(AppSpacing.lg),
        actions: [
          Row(
            children: [
              Expanded(
                child: AppButton(
                  text: cancelText,
                  isOutlined: true,
                  onPressed: () => Navigator.of(ctx).pop(false),
                  height: 48,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: AppButton(
                  text: confirmText,
                  onPressed: () => Navigator.of(ctx).pop(true),
                  height: 48,
                ),
              ),
            ],
          ),
        ],
      ),
    );
    return result ?? false;
  }
}

class SuccessDialog {
  static Future<void> show(
    BuildContext context, {
    required String title,
    required String message,
  }) {
    return AppDialog.show(
      context,
      title: title,
      message: message,
      confirmText: 'Done',
    );
  }
}

class ErrorDialog {
  static Future<void> show(
    BuildContext context, {
    required String title,
    required String message,
  }) {
    return showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        icon: const Icon(Icons.error_outline, color: AppColors.error, size: 48),
        title: AppText(title, isTitleLarge: true, fontWeight: FontWeight.bold),
        content: AppText(message, isBodyMedium: true),
        actions: [
          AppButton(
            text: 'Close',
            onPressed: () => Navigator.of(ctx).pop(),
            height: 44,
            color: AppColors.error,
          ),
        ],
      ),
    );
  }
}
