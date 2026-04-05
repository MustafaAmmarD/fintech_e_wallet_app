import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../data/exchange_models.dart';
import '../logic/exchange_cubit.dart';
import '../logic/exchange_state.dart';

class ExchangePreviewScreen extends StatelessWidget {
  final ExchangeQuoteModel quote;

  const ExchangePreviewScreen({super.key, required this.quote});

  @override
  Widget build(BuildContext context) {
    return BlocListener<ExchangeCubit, ExchangeState>(
      listener: (context, state) {
        if (state is ExchangeSuccess) {
          // Success is handled by the initial screen listener which pushed this
          // Here we just pop back
          Navigator.of(context).pop();
        } else if (state is ExchangeError) {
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
          title: Text('تأكيد المصارفة', style: AppTextStyles.headingMD.copyWith(color: AppColors.white)),
        ),
        body: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              // Preview Details Box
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
                    _buildRow('المبلغ', '${quote.sourceAmount.toStringAsFixed(2)} ${quote.fromCurrency}'),
                    const Divider(height: 24, color: AppColors.border),
                    _buildRow('سعر الصرف', '${quote.rate} ${quote.toCurrency}'),
                    const Divider(height: 24, color: AppColors.border),
                    _buildRow('الرسوم', '${quote.fee.toStringAsFixed(2)} ${quote.fromCurrency}'),
                    const Divider(height: 24, color: AppColors.border),
                    _buildRow(
                      'المبلغ المستلم',
                      '${quote.targetAmount.toStringAsFixed(2)} ${quote.toCurrency}',
                      isBold: true,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(FontAwesomeIcons.clock, size: 14, color: AppColors.textSecondary),
                  const SizedBox(width: 8),
                  Text(
                    'التسعيرة صالحة لمدة قصيرة',
                    style: AppTextStyles.bodyXS.copyWith(color: AppColors.textSecondary),
                  )
                ],
              ),
              
              const Spacer(),

              // Confirm Button
              BlocBuilder<ExchangeCubit, ExchangeState>(
                builder: (context, state) {
                  final isExecuting = state is ExchangeExecuting;
                  return GestureDetector(
                    onTap: isExecuting ? null : () => context.read<ExchangeCubit>().executeExchange(quote.quoteId),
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
                                Text('تأكيد المصارفة',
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
            color: isBold ? AppColors.success : AppColors.primary,
          ),
        ),
      ],
    );
  }
}
