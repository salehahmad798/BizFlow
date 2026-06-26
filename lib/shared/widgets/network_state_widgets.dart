import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import 'app_button.dart';
import 'app_loader.dart';
import 'app_text.dart';

class ApiLoadingWidget extends StatelessWidget {
  final String? message;

  const ApiLoadingWidget({super.key, this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const AppLoader(withBackground: true),
          if (message != null) ...[
            const SizedBox(height: 16),
            AppText(message!, isBodyMedium: true),
          ],
        ],
      ),
    );
  }
}

class ApiErrorWidget extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;

  const ApiErrorWidget({
    super.key,
    required this.message,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: AppColors.error),
            const SizedBox(height: 16),
            AppText(message, isBodyMedium: true, textAlign: TextAlign.center),
            if (onRetry != null) ...[
              const SizedBox(height: 24),
              AppButton(text: 'Retry', onPressed: onRetry, width: 160),
            ],
          ],
        ),
      ),
    );
  }
}

class ApiRetryWidget extends ApiErrorWidget {
  const ApiRetryWidget({
    super.key,
    required super.message,
    required VoidCallback onRetry,
  }) : super(onRetry: onRetry);
}

class NoInternetWidget extends StatelessWidget {
  final VoidCallback? onRetry;

  const NoInternetWidget({super.key, this.onRetry});

  @override
  Widget build(BuildContext context) {
    return ApiErrorWidget(
      message: 'No internet connection. Please check your network and try again.',
      onRetry: onRetry,
    );
  }
}

class NoDataWidget extends StatelessWidget {
  final String message;
  final IconData icon;

  const NoDataWidget({
    super.key,
    this.message = 'No data available',
    this.icon = Icons.inbox_outlined,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 64, color: AppColors.textSecondary),
            const SizedBox(height: 16),
            AppText(message, isBodyMedium: true, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

class EmptyWidget extends NoDataWidget {
  const EmptyWidget({super.key, super.message, super.icon});
}
