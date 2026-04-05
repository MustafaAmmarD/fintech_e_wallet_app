import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../data/transfer_models.dart';

/// ============================================================
/// TransferResultScreen — Success / Error Result
/// ============================================================
/// Shown after the transfer is executed successfully.
/// Displays transfer details and a "عودة للرئيسية" button.
/// ============================================================

class TransferResultScreen extends StatelessWidget {
  final TransferResult result;

  const TransferResultScreen({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),

              // Success Icon
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: AppColors.success.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(FontAwesomeIcons.circleCheck, color: AppColors.success, size: 40),
              ),
              const SizedBox(height: 16),

              Text('تم التحويل بنجاح!', style: AppTextStyles.headingLG.copyWith(color: AppColors.primary)),
              const SizedBox(height: 8),
              Text(
                '${result.amount.toStringAsFixed(2)} ${result.currency}',
                style: AppTextStyles.headingXL.copyWith(color: AppColors.accent, fontSize: 32),
              ),
              const SizedBox(height: 24),

              // Details Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  children: [
                    _buildRow('المستلم', result.recipientName),
                    const Divider(height: 24, color: AppColors.border),
                    _buildRow('الرسوم', '${result.fee.toStringAsFixed(2)} ${result.currency}'),
                    const Divider(height: 24, color: AppColors.border),
                    _buildRow('الحالة', result.status == 'COMPLETED' ? 'مكتمل' : result.status),
                    const Divider(height: 24, color: AppColors.border),
                    _buildRow('رقم العملية', result.transferId.substring(0, 8)),
                  ],
                ),
              ),

              const Spacer(),

              // Back to Home Button
              GestureDetector(
                onTap: () => context.go(AppRouter.home),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    color: AppColors.accent,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(FontAwesomeIcons.house, color: Colors.white, size: 16),
                      const SizedBox(width: 8),
                      Text('عودة للرئيسية',
                          style: AppTextStyles.bodyBase.copyWith(fontWeight: FontWeight.w700, color: Colors.white)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: AppTextStyles.bodySM.copyWith(color: AppColors.textSecondary)),
        Text(value, style: AppTextStyles.bodySM.copyWith(fontWeight: FontWeight.w600, color: AppColors.primary)),
      ],
    );
  }
}
