import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class AccountInfoRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isLtr;
  final String? subValue;
  final bool isEdit;
  final bool showDivider;
  final Color? valueColor;

  const AccountInfoRow({
    super.key,
    required this.label,
    required this.value,
    this.isLtr = false,
    this.subValue,
    this.isEdit = false,
    this.showDivider = true,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        border: showDivider
            ? const Border(bottom: BorderSide(color: AppColors.border))
            : null,
      ),
      child: Row(
        crossAxisAlignment: subValue != null ? CrossAxisAlignment.start : CrossAxisAlignment.center,
        children: [
          Expanded(
            flex: 1,
            child: Text(
              label,
              style: AppTextStyles.bodyXS.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  textDirection: isLtr ? TextDirection.ltr : TextDirection.rtl,
                  style: AppTextStyles.bodySM.copyWith(
                    fontWeight: FontWeight.w600,
                    color: valueColor ?? AppColors.primary,
                  ),
                ),
                if (subValue != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(
                      subValue!,
                      style: const TextStyle( // 11px
                        fontSize: 11,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          if (isEdit)
            const Padding(
              padding: EdgeInsets.only(right: 4),
              child: Icon(
                FontAwesomeIcons.pen,
                color: AppColors.accent,
                size: 16,
              ),
            ),
        ],
      ),
    );
  }
}
