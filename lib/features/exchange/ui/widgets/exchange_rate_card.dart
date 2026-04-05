import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class ExchangeRateCard extends StatelessWidget {
  final String providerName;
  final String rateValue;
  final bool isSelected;

  const ExchangeRateCard({
    super.key,
    required this.providerName,
    required this.rateValue,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFEBF4FA), // Approx var(--color-blue-light)
        border: Border.all(
          color: const Color(0xFFB8D8F0),
          width: 1.5,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          // Rate Logo
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(8),
            ),
            alignment: Alignment.center,
            child: Text(
              providerName.isNotEmpty ? providerName[0].toUpperCase() : 'W',
              style: const TextStyle(
                fontSize: 18,
                color: AppColors.accent,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(width: 16),
          
          // Rate Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  providerName,
                  style: AppTextStyles.bodySM.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  rateValue,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                  textDirection: TextDirection.ltr, // Rates look better in LTR logic
                ),
              ],
            ),
          ),
          
          // Selection Check
          if (isSelected)
            const Icon(
              FontAwesomeIcons.circleCheck,
              color: AppColors.success,
              size: 20,
            ),
        ],
      ),
    );
  }
}
