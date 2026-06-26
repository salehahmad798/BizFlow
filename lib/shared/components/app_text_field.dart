// import 'package:flutter/material.dart';
// import '../../core/theme/app_theme.dart';

// class AppTextField extends StatelessWidget {
//   final String label;
//   final String? hint;
//   final TextEditingController? controller;
//   final bool isPassword;
//   final TextInputType keyboardType;
//   final String? Function(String?)? validator;

//   const AppTextField({
//     super.key,
//     required this.label,
//     this.hint,
//     this.controller,
//     this.isPassword = false,
//     this.keyboardType = TextInputType.text,
//     this.validator,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           label,
//           style: theme.textTheme.labelLarge?.copyWith(
//             color: theme.colorScheme.onSurface,
//           ),
//         ),
//         const SizedBox(height: AppTheme.spacing8),
//         TextFormField(
//           controller: controller,
//           obscureText: isPassword,
//           keyboardType: keyboardType,
//           validator: validator,
//           style: theme.textTheme.bodyLarge?.copyWith(
//             color: theme.colorScheme.onSurface,
//           ),
//           decoration: InputDecoration(
//             hintText: hint,
//             hintStyle: theme.textTheme.bodyLarge?.copyWith(
//               color: theme.colorScheme.onSurfaceVariant,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
