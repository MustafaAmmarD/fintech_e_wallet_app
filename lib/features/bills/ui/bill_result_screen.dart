import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../data/bill_models.dart';
import '../../dashboard/logic/wallet_cubit.dart';
import '../../../core/di/injection.dart';

class BillResultScreen extends StatelessWidget {
  final BillExecutionResult result;

  const BillResultScreen({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('yyyy-MM-dd HH:mm');
    final formattedDate = result.completedAt != null 
        ? dateFormat.format(result.completedAt!) 
        : dateFormat.format(DateTime.now());

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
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
                alignment: Alignment.center,
                child: const Icon(FontAwesomeIcons.check, color: AppColors.success, size: 40),
              ),
              const SizedBox(height: 24),
              
              Text(
                'تم سداد الفاتورة بنجاح',
                textAlign: TextAlign.center,
                style: AppTextStyles.headingMD.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'تم خصم ${result.totalDeducted.toStringAsFixed(2)} ${result.currency} من حسابك',
                textAlign: TextAlign.center,
                style: AppTextStyles.bodySM.copyWith(color: AppColors.textSecondary),
              ),
              
              const SizedBox(height: 40),
              
              // Receipt Card
              AppCard(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _ReceiptRow(label: 'رقم العملية', value: result.referenceNo),
                    _ReceiptRow(label: 'الجهة', value: result.billerName),
                    _ReceiptRow(label: 'رقم الاشتراك', value: result.customerAccountNumber),
                    _ReceiptRow(label: 'التاريخ', value: formattedDate),
                    const Divider(height: 32, color: AppColors.border),
                    _ReceiptRow(label: 'المبلغ الأساسي', value: '${result.amount} ${result.currency}'),
                    _ReceiptRow(label: 'رسوم الخدمة', value: '${result.feeAmount} ${result.currency}'),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('الإجمالي', style: AppTextStyles.bodySMSemiBold),
                        Text(
                          '${result.totalDeducted.toStringAsFixed(2)} ${result.currency}',
                          style: AppTextStyles.bodySMSemiBold.copyWith(color: AppColors.success, fontFamily: 'Inter'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              
              const Spacer(),
              
              AppButton(
                text: 'العودة للرئيسية',
                onPressed: () {
                  // Explicitly invalidate and refresh Dashboard State before returning to it
                  getIt<WalletCubit>().refreshDashboard();
                  // Pop completely out of the bill flow
                  context.go('/home');
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ReceiptRow extends StatelessWidget {
  final String label;
  final String value;
  
  const _ReceiptRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTextStyles.bodySM.copyWith(color: AppColors.textSecondary)),
          Text(value, style: AppTextStyles.bodySMSemiBold.copyWith(color: AppColors.primary)),
        ],
      ),
    );
  }
}
