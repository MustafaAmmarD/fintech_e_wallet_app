import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../data/transfer_models.dart';
import '../logic/transfer_cubit.dart';
import '../logic/transfer_state.dart';
import 'package:go_router/go_router.dart';

/// ============================================================
/// TransferPreviewScreen — Fee Breakdown & Confirm
/// ============================================================
/// Shows amount, fee, total before user confirms the transfer.
/// ============================================================

class TransferPreviewScreen extends StatelessWidget {
  final TransferPreviewResponse preview;

  const TransferPreviewScreen({super.key, required this.preview});

  @override
  Widget build(BuildContext context) {
    return BlocListener<TransferCubit, TransferState>(
      listener: (context, state) {
        if (state is TransferSuccess) {
          // Navigate to result screen using GoRouter
          context.go('/transfer/result', extra: state.result);
        } else if (state is TransferError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: AppColors.primary,
          elevation: 0,
          centerTitle: true,
          leading: IconButton(
            icon: const Icon(FontAwesomeIcons.arrowRight, color: AppColors.white, size: 20),
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: Text('تأكيد التحويل', style: AppTextStyles.headingMD.copyWith(color: AppColors.white)),
        ),
        body: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              // Preview Card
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
                    // Recipient
                    _buildRow('المستلم', preview.recipientName),
                    const Divider(height: 24, color: AppColors.border),
                    // Amount
                    _buildRow('المبلغ', '${preview.amount.toStringAsFixed(2)} ${preview.currency}'),
                    const Divider(height: 24, color: AppColors.border),
                    // Fee
                    _buildRow('الرسوم', '${preview.fee.toStringAsFixed(2)} ${preview.currency}'),
                    const Divider(height: 24, color: AppColors.border),
                    // Total
                    _buildRow(
                      'الإجمالي',
                      '${preview.total.toStringAsFixed(2)} ${preview.currency}',
                      isBold: true,
                    ),
                  ],
                ),
              ),

              const Spacer(),

              // Confirm Button
              BlocBuilder<TransferCubit, TransferState>(
                builder: (context, state) {
                  final isExecuting = state is TransferExecuting;
                  return GestureDetector(
                    onTap: isExecuting ? null : () => context.read<TransferCubit>().executeTransfer(),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        color: isExecuting ? AppColors.accentLight : AppColors.accent,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: isExecuting
                          ? const Center(
                              child: SizedBox(width: 24, height: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)),
                            )
                          : Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(FontAwesomeIcons.check, color: Colors.white, size: 16),
                                const SizedBox(width: 8),
                                Text('تأكيد التحويل',
                                    style: AppTextStyles.bodyBase.copyWith(fontWeight: FontWeight.w700, color: Colors.white)),
                              ],
                            ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRow(String label, String value, {bool isBold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: AppTextStyles.bodySM.copyWith(color: AppColors.textSecondary)),
        Text(
          value,
          style: AppTextStyles.bodySM.copyWith(
            fontWeight: isBold ? FontWeight.w800 : FontWeight.w600,
            color: isBold ? AppColors.accent : AppColors.primary,
          ),
        ),
      ],
    );
  }
}
