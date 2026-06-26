import 'package:bizflow/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:intl_phone_field/phone_number.dart';

class CustomPhoneField extends StatelessWidget {
  final TextEditingController? controller;
  final String labelText;
  final String? hintText;
  final String? errorText;
  final bool enabled;
  final String initialCountryCode;
  final FocusNode? focusNode;
  final TextInputAction? textInputAction;
  final EdgeInsetsGeometry? contentPadding;
  final Color? fillColor;

  final void Function(String)? onChanged;
  final void Function(String)? onSubmitted;
  final void Function(PhoneNumber)? onSaved;
  final String? Function(String?)? validator;

  const CustomPhoneField({
    super.key,
    this.controller,
    required this.labelText,
    this.hintText = "Enter phone number",
    this.errorText,
    this.enabled = true,
    this.initialCountryCode = "PK",
    this.focusNode,
    this.textInputAction,
    this.contentPadding,
    this.fillColor,
    this.onChanged,
    this.onSubmitted,
    this.onSaved,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return IntlPhoneField(
      controller: controller,
      enabled: enabled,
      focusNode: focusNode,
      textInputAction: textInputAction,
      initialCountryCode: initialCountryCode,
      disableLengthCheck: false,

      keyboardType: TextInputType.phone,

      style: TextStyle(
        fontSize: 15.sp,
        color: AppColors.textPrimary,
        fontWeight: FontWeight.w500,
      ),

      dropdownTextStyle: TextStyle(
        fontSize: 15.sp,
        color: AppColors.textPrimary,
        fontWeight: FontWeight.w500,
      ),

      decoration: InputDecoration(
        labelText: labelText,
        hintText: hintText,
        errorText: errorText,

        filled: true,
        fillColor: fillColor ??
            (enabled
                ? AppColors.surface
                : AppColors.surface.withValues(alpha: 0.5)),

        contentPadding: contentPadding ??
            EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 16.h,
            ),

        labelStyle: TextStyle(
          fontSize: 14.sp,
          color: AppColors.textSecondary,
          fontWeight: FontWeight.w500,
        ),

        hintStyle: TextStyle(
          fontSize: 14.sp,
          color: AppColors.textPlaceholder,
        ),

        errorStyle: TextStyle(
          fontSize: 12.sp,
          color: AppColors.error,
        ),

        prefixIconColor: AppColors.textSecondary,

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: const BorderSide(
            color: AppColors.border,
            width: 1.2,
          ),
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: const BorderSide(
            color: AppColors.border,
            width: 1.2,
          ),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: const BorderSide(
            color: AppColors.primary,
            width: 2,
          ),
        ),

        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: const BorderSide(
            color: AppColors.error,
            width: 1.5,
          ),
        ),

        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: const BorderSide(
            color: AppColors.error,
            width: 2,
          ),
        ),

        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: const BorderSide(
            color: AppColors.border,
            width: 1.2,
          ),
        ),
      ),

      validator: validator == null
          ? null
          : (phone) => validator!(phone?.completeNumber),

      onSaved: (phone) => onSaved?.call(phone!),

           onChanged: (phone) {
        onChanged?.call(phone.completeNumber);
      },

      onSubmitted: onSubmitted,
    );
  }
}