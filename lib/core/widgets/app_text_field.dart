import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// ============================================================
/// AppTextField — Styled Text Input
/// ============================================================
/// Matches the design's input field style with:
///   - Rounded border (8px radius)
///   - Orange border on focus
///   - Label above the field
///   - Optional prefix/suffix icons
///
/// USAGE:
///   AppTextField(
///     label: 'رقم الموبايل',
///     hint: '7---------',
///     prefixIcon: Icons.phone_android,
///     controller: phoneController,
///   )
/// ============================================================

class AppTextField extends StatelessWidget {
  final String? label;
  final String? hint;
  final TextEditingController? controller;
  final IconData? prefixIcon;
  final Widget? suffixIcon;
  final bool obscureText;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final bool readOnly;
  final int maxLines;
  final TextDirection? textDirection;
  final TextInputAction? textInputAction;

  const AppTextField({
    super.key,
    this.label,
    this.hint,
    this.controller,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.onChanged,
    this.readOnly = false,
    this.maxLines = 1,
    this.textDirection,
    this.textInputAction,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Label ────────────────────────────────────
        if (label != null) ...[
          Text(
            label!,
            style: AppTextStyles.bodySMSemiBold.copyWith(
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 8),
        ],

        // ── Input Field ──────────────────────────────
        TextFormField(
          controller: controller,
          obscureText: obscureText,
          keyboardType: keyboardType,
          validator: validator,
          onChanged: onChanged,
          readOnly: readOnly,
          maxLines: maxLines,
          textDirection: textDirection,
          textInputAction: textInputAction,
          style: AppTextStyles.bodyBase.copyWith(color: AppColors.primary),
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: prefixIcon != null ? Icon(prefixIcon, size: 20) : null,
            suffixIcon: suffixIcon,
          ),
        ),
      ],
    );
  }
}
