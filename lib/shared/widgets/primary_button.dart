import 'package:bizflow/core/constants/app_colors.dart';
import 'package:bizflow/core/theme/app_theme.dart';
import 'package:flutter/material.dart';


/// Primary button widget with dynamic styling
class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isOutlined;
  final bool isFullWidth;
  final Color? backgroundColor;
  final Color? textColor;
  final Color? borderColor;
  final double? width;
  final double? height;
  final IconData? icon;
  final IconData? suffixIcon;
  final double? fontSize;
  final FontWeight? fontWeight;
  final double borderRadius;
  final EdgeInsetsGeometry? padding;

  const PrimaryButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.isOutlined = false,
    this.isFullWidth = true,
    this.backgroundColor,
    this.textColor,
    this.borderColor,
    this.width,
    this.height,
    this.icon,
    this.suffixIcon,
    this.fontSize,
    this.fontWeight,
    this.borderRadius = 12,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final buttonContent = isLoading
        ? SizedBox(
            height: 20,
            width: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(
                isOutlined ? (textColor ?? AppColors.primary) : Colors.white,
              ),
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(
                  icon,
                  size: 20,
                  color: isOutlined
                      ? (textColor ?? AppColors.primary)
                      : (textColor ?? Colors.white),
                ),
                const SizedBox(width: 8),
              ],
              Text(
                text,
                style: TextStyle(
                  fontSize: fontSize,
                  fontWeight: fontWeight ?? FontWeight.w600,
                  color: isOutlined
                      ? (textColor ?? AppColors.primary)
                      : (textColor ?? Colors.white),
                ),
              ),
              if (suffixIcon != null) ...[
                const SizedBox(width: 8),
                Icon(
                  suffixIcon,
                  size: 20,
                  color: isOutlined
                      ? (textColor ?? AppColors.primary)
                      : (textColor ?? Colors.white),
                ),
              ],
            ],
          );

    final buttonStyle = isOutlined
        ? OutlinedButton.styleFrom(
            foregroundColor: textColor ?? AppColors.primary,
            padding: padding ??
                EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: height != null ? (height! - 4) / 2 : 16,
                ),
            side: BorderSide(
              color: borderColor ?? AppColors.primary,
              width: 2,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(borderRadius),
            ),
          )
        : ElevatedButton.styleFrom(
            backgroundColor: backgroundColor ?? AppColors.primary,
            foregroundColor: textColor ?? Colors.white,
            elevation: 0,
            padding: padding ??
                EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: height != null ? (height! - 4) / 2 : 16,
                ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(borderRadius),
            ),
          );

    final button = isOutlined
        ? OutlinedButton(
            onPressed: isLoading ? null : onPressed,
            style: buttonStyle,
            child: buttonContent,
          )
        : ElevatedButton(
            onPressed: isLoading ? null : onPressed,
            style: buttonStyle,
            child: buttonContent,
          );

    if (width != null || height != null || !isFullWidth) {
      return SizedBox(
        width: width ?? (isFullWidth ? double.infinity : null),
        height: height ?? 56,
        child: button,
      );
    }

    return button;
  }
}

