import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import 'app_logo_widget.dart';

class AuthHeaderWidget extends StatelessWidget {
  final String title;
  final String subtitle;
  final String? stepText;
  final double? progressPercent; // between 0.0 and 1.0

  const AuthHeaderWidget({
    super.key,
    required this.title,
    required this.subtitle,
    this.stepText,
    this.progressPercent,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(height: 24),
        const AppLogoWidget(size: 56, showText: true, isHorizontal: true),
        const SizedBox(height: 32),
        if (stepText != null) ...[
          Text(
            stepText!,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
              letterSpacing: 1.0,
            ),
          ),
          const SizedBox(height: 8),
        ],
        if (progressPercent != null) ...[
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progressPercent,
              minHeight: 4,
              backgroundColor: AppColors.border,
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
            ),
          ),
          const SizedBox(height: 24),
        ],
        Text(
          title,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w900,
            color: AppColors.onBackground,
            letterSpacing: -0.5,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Text(
          subtitle,
          style: TextStyle(
            fontSize: 14,
            color: AppColors.textSecondary,
            height: 1.4,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}
