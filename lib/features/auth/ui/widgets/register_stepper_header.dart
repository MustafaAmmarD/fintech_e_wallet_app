import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Stepper header used in the Register screen showing 3 steps:
/// البيانات → التفعيل → الرمز السري
class RegisterStepperHeader extends StatelessWidget {
  final int currentStep;

  const RegisterStepperHeader({super.key, required this.currentStep});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      color: AppColors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildStepIndicator(1, 'البيانات'),
          _buildStepLine(1),
          _buildStepIndicator(2, 'التفعيل'),
          _buildStepLine(2),
          _buildStepIndicator(3, 'الرمز السري'),
        ],
      ),
    );
  }

  Widget _buildStepIndicator(int step, String title) {
    final isActive = currentStep == step;
    final isDone = currentStep > step;

    return Column(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: isDone || isActive ? AppColors.primary : AppColors.backgroundSecondary,
            shape: BoxShape.circle,
            border: Border.all(
              color: isDone || isActive ? AppColors.primary : AppColors.border,
              width: 2,
            ),
          ),
          child: Center(
            child: isDone
                ? const Icon(Icons.check, color: AppColors.white, size: 16)
                : Text(
                    step.toString(),
                    style: AppTextStyles.bodySMSemiBold.copyWith(
                      color: isActive ? AppColors.white : AppColors.textLight,
                    ),
                  ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          title,
          style: AppTextStyles.bodyXSSemiBold.copyWith(
            color: isDone || isActive ? AppColors.primary : AppColors.textLight,
          ),
        ),
      ],
    );
  }

  Widget _buildStepLine(int step) {
    final isDone = currentStep > step;
    return Expanded(
      child: Container(
        height: 2,
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
        color: isDone ? AppColors.primary : AppColors.border,
      ),
    );
  }
}
