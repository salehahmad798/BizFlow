import 'package:flutter/material.dart';
import '../widgets/app_card.dart';
import '../../core/utils/formatters.dart';
import '../../core/constants/app_colors.dart';

class KPICard extends StatelessWidget {
  final String title;
  final double value;
  final double? change;
  final IconData icon;
  final Color iconColor;
  final VoidCallback? onTap;
  final String? prefix;
  final String? suffix;

  const KPICard({
    super.key,
    required this.title,
    required this.value,
    this.change,
    required this.icon,
    required this.iconColor,
    this.onTap,
    this.prefix,
    this.suffix,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: iconColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: iconColor, size: 24),
              ),
              if (change != null) ...[
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: change! >= 0
                        ? AppColors.success.withValues(alpha: 0.1)
                        : AppColors.error.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        change! >= 0 ? Icons.arrow_upward : Icons.arrow_downward,
                        color: change! >= 0 ? AppColors.success : AppColors.error,
                        size: 16,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        Formatters.percentage(change!.abs()),
                        style: TextStyle(
                          color: change! >= 0 ? AppColors.success : AppColors.error,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            '${prefix ?? ''}${Formatters.number(value)}${suffix ?? ''}',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
        ],
      ),
    );
  }
}
