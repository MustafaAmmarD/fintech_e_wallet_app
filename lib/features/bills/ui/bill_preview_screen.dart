import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../logic/bill_cubit.dart';
import '../logic/bill_state.dart';

class BillPreviewScreen extends StatelessWidget {
  final BillPreviewSuccess stateData;

  const BillPreviewScreen({super.key, required this.stateData});

  @override
  Widget build(BuildContext context) {
    final preview = stateData.previewData;

    return BlocListener<BillCubit, BillState>(
      listener: (context, state) {
        if (state is BillExecuteSuccess) {
          context.pushReplacement('/bills/result', extra: state.result);
        } else if (state is BillExecuteError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message), backgroundColor: AppColors.error),
          );
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          title: const Text('مراجعة الدفع'),
          centerTitle: true,
          backgroundColor: AppColors.primary,
          leading: IconButton(
            icon: const Icon(FontAwesomeIcons.arrowRight, size: 20),
            onPressed: () => context.pop(),
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Biller Info
              Center(
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: const BoxDecoration(
                    color: AppColors.white,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: const Icon(FontAwesomeIcons.building, color: AppColors.primary, size: 36),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                preview.billerName,
                textAlign: TextAlign.center,
                style: AppTextStyles.headingMD.copyWith(fontWeight: FontWeight.w700),
              ),
              Text(
                'رقم الاشتراك: ${preview.customerAccountNumber}',
                textAlign: TextAlign.center,
                style: AppTextStyles.bodySM.copyWith(color: AppColors.textSecondary),
              ),
              
              const SizedBox(height: 32),

              // Fee Breakdown
              AppCard(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    _InfoRow(label: 'المبلغ الأساسي', value: '${preview.amount.toStringAsFixed(2)} ${preview.currency}'),
                    const Divider(height: 1, color: AppColors.border),
                    _InfoRow(label: 'رسوم الخدمة', value: '${preview.feeAmount.toStringAsFixed(2)} ${preview.currency}'),
                    const Divider(height: 1, color: AppColors.border),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                      decoration: const BoxDecoration(
                        color: AppColors.accentBackground,
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(12),
                          bottomRight: Radius.circular(12),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'الإجمالي للخصم',
                            style: AppTextStyles.bodySMSemiBold.copyWith(color: AppColors.primary),
                          ),
                          Text(
                            '${preview.totalDeducted.toStringAsFixed(2)} ${preview.currency}',
                            style: AppTextStyles.bodySMSemiBold.copyWith(
                              color: AppColors.error,
                              fontFamily: 'Inter',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Balance Alert
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.blueLight.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.blueLight),
                ),
                child: Row(
                  children: [
                    const Icon(FontAwesomeIcons.circleInfo, color: AppColors.primary, size: 20),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'رصيدك بعد تنفيذ العملية سيكون ${preview.senderBalanceAfter.toStringAsFixed(2)} ${preview.currency}',
                        style: AppTextStyles.bodyXS.copyWith(color: AppColors.primary, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              BlocBuilder<BillCubit, BillState>(
                builder: (context, state) {
                  final isLoading = state is BillExecuteLoading;
                  return AppButton(
                    text: 'تأكيد ودفع',
                    onPressed: isLoading
                        ? null
                        : () {
                            context.read<BillCubit>().executeBill(stateData.request, stateData.previewData);
                          },
                    isLoading: isLoading,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  
  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTextStyles.bodySM.copyWith(color: AppColors.textSecondary)),
          Text(value, style: AppTextStyles.bodySMSemiBold.copyWith(color: AppColors.primary, fontFamily: 'Inter')),
        ],
      ),
    );
  }
}
