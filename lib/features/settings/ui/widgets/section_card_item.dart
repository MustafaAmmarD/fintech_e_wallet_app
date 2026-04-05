import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class SectionCardItem extends StatelessWidget {
  final String title;
  final String? subtitle;
  final VoidCallback? onTap;
  final Widget? trailing;
  final Color? titleColor;

  const SectionCardItem({
    super.key,
    required this.title,
    this.subtitle,
    this.onTap,
    this.trailing,
    this.titleColor,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      splashColor: AppColors.backgroundSecondary,
      highlightColor: AppColors.backgroundSecondary,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.bodySM.copyWith(
                      fontWeight: FontWeight.w600,
                      color: titleColor ?? AppColors.primary,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitle!,
                      textDirection: RegExp(r'[a-zA-Z]').hasMatch(subtitle!)
                          ? TextDirection.ltr
                          : TextDirection.rtl,
                      style: AppTextStyles.bodyXS.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (trailing != null)
              trailing!
            else
              const Icon(
                FontAwesomeIcons.chevronLeft, // RTL layout default arrow
                color: AppColors.textLight,
                size: 14,
              ),
          ],
        ),
      ),
    );
  }
}
