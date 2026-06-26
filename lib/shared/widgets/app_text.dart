// ignore_for_file: unused_import

import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/theme/app_theme.dart';

class AppText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final Color? color;
  final double? fontSize;
  final FontWeight? fontWeight;
  final double? letterSpacing;
  final double? lineHeight;
  final TextDecoration? decoration;

  // Predefined styles
  final bool isDisplayLarge;
  final bool isDisplayMedium;
  final bool isDisplaySmall;
  final bool isHeadlineLarge;
  final bool isHeadlineMedium;
  final bool isTitleLarge;
  final bool isTitleMedium;
  final bool isTitleSmall;
  final bool isBodyLarge;
  final bool isBodyMedium;
  final bool isBodySmall;
  final bool isLabelLarge;

  const AppText(
    this.text, {
    super.key,
    this.style,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.color,
    this.fontSize,
    this.fontWeight,
    this.letterSpacing,
    this.lineHeight,
    this.decoration,
    this.isDisplayLarge = false,
    this.isDisplayMedium = false,
    this.isDisplaySmall = false,
    this.isHeadlineLarge = false,
    this.isHeadlineMedium = false,
    this.isTitleLarge = false,
    this.isTitleMedium = false,
    this.isTitleSmall = false,
    this.isBodyLarge = false,
    this.isBodyMedium = false,
    this.isBodySmall = false,
    this.isLabelLarge = false,
  });

  TextStyle _resolveStyle(TextTheme textTheme) {
    if (isDisplayLarge) return textTheme.displayLarge ?? const TextStyle(fontSize: 32);
    if (isDisplayMedium) return textTheme.displayMedium ?? const TextStyle(fontSize: 28);
    if (isDisplaySmall) return textTheme.displaySmall ?? const TextStyle(fontSize: 24);
    if (isHeadlineLarge) return textTheme.headlineLarge ?? const TextStyle(fontSize: 22);
    if (isHeadlineMedium) return textTheme.headlineMedium ?? const TextStyle(fontSize: 20);
    if (isTitleLarge) return textTheme.titleLarge ?? const TextStyle(fontSize: 18);
    if (isTitleMedium) return textTheme.titleMedium ?? const TextStyle(fontSize: 16);
    if (isTitleSmall) return textTheme.titleSmall ?? const TextStyle(fontSize: 14);
    if (isBodyLarge) return textTheme.bodyLarge ?? const TextStyle(fontSize: 16);
    if (isBodyMedium) return textTheme.bodyMedium ?? const TextStyle(fontSize: 14);
    if (isBodySmall) return textTheme.bodySmall ?? const TextStyle(fontSize: 12);
    if (isLabelLarge) return textTheme.labelLarge ?? const TextStyle(fontSize: 14);
    return textTheme.bodyMedium ?? const TextStyle(fontSize: 14);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    var textStyle = _resolveStyle(theme.textTheme).copyWith(
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      letterSpacing: letterSpacing,
      height: lineHeight,
      decoration: decoration,
    );

    if (style != null) {
      textStyle = textStyle.merge(style);
    }

    return Text(
      text,
      style: textStyle,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow ?? (maxLines != null ? TextOverflow.ellipsis : null),
    );
  }
}
