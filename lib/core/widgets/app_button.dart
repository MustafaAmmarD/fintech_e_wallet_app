import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// ============================================================
/// AppButton — Primary Action Button
/// ============================================================
/// The main orange button used throughout the app.
/// Matches the design's `.btn-primary` CSS class.
///
/// USAGE:
///   AppButton(
///     text: 'تسجيل الدخول',
///     onPressed: () => login(),
///   )
///
///   AppButton(
///     text: 'التالي',
///     onPressed: null,  // Disabled state (light orange)
///   )
///
///   AppButton.secondary(
///     text: 'إلغاء',
///     onPressed: () => cancel(),
///   )
/// ============================================================

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final IconData? icon;
  final bool isSecondary;
  final double? width;

  const AppButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.icon,
    this.isSecondary = false,
    this.width,
  });

  /// Secondary button variant (white with border)
  const AppButton.secondary({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.icon,
    this.width,
  }) : isSecondary = true;

  @override
  Widget build(BuildContext context) {
    final button =
        isSecondary
            ? OutlinedButton(
              onPressed: isLoading ? null : onPressed,
              child: _buildChild(),
            )
            : ElevatedButton(
              onPressed: isLoading ? null : onPressed,
              child: _buildChild(),
            );

    return SizedBox(width: width ?? double.infinity, child: button);
  }

  Widget _buildChild() {
    if (isLoading) {
      return const SizedBox(
        height: 20,
        width: 20,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(AppColors.white),
        ),
      );
    }

    if (icon != null) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [Icon(icon, size: 18), const SizedBox(width: 8), Text(text)],
      );
    }

    return Text(text);
  }
}
