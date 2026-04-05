import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_theme.dart';

/// ============================================================
/// AppCard — Styled Card Container
/// ============================================================
/// Matches the design's `.section-card` CSS class.
/// A bordered white card with rounded corners.
///
/// USAGE:
///   AppCard(
///     child: Column(children: [...]),
///   )
///
///   AppCard(
///     title: 'بيانات الحساب',
///     child: Column(children: [...]),
///   )
/// ============================================================

class AppCard extends StatelessWidget {
  final Widget child;
  final String? title;
  final String? actionText;
  final VoidCallback? onAction;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;

  const AppCard({
    super.key,
    required this.child,
    this.title,
    this.actionText,
    this.onAction,
    this.padding,
    this.margin,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin ?? const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppTheme.radiusMD),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Title Row ──────────────────────────────
          if (title != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    title!,
                    style: AppTextStyles.bodySMSemiBold.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (actionText != null)
                    GestureDetector(
                      onTap: onAction,
                      child: Text(
                        actionText!,
                        style: AppTextStyles.bodyXSSemiBold.copyWith(
                          color: AppColors.accent,
                        ),
                      ),
                    ),
                ],
              ),
            ),

          // ── Content ────────────────────────────────
          Padding(padding: padding ?? EdgeInsets.zero, child: child),
        ],
      ),
    );
  }
}

/// ============================================================
/// InfoRow — Label + Value Row (used in Account Details)
/// ============================================================
/// Matches the design's `.info-row` CSS class.
///
/// USAGE:
///   InfoRow(label: 'رقم الموبايل', value: '777785026')
/// ============================================================

class InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final Widget? trailing;

  const InfoRow({
    super.key,
    required this.label,
    required this.value,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        children: [
          // Label
          Expanded(
            child: Text(
              label,
              style: AppTextStyles.bodyXS.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ),

          // Value
          Expanded(
            flex: 2,
            child: Text(
              value,
              style: AppTextStyles.bodySMSemiBold.copyWith(
                color: AppColors.primary,
              ),
            ),
          ),

          // Optional trailing widget (edit icon, etc.)
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}
