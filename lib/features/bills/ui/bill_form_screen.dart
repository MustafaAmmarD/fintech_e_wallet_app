import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';
import '../data/bill_models.dart';
import '../logic/bill_cubit.dart';
import '../logic/bill_state.dart';

class BillFormScreen extends StatefulWidget {
  final BillerModel biller;

  const BillFormScreen({super.key, required this.biller});

  @override
  State<BillFormScreen> createState() => _BillFormScreenState();
}

class _BillFormScreenState extends State<BillFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _accountController = TextEditingController();
  final _amountController = TextEditingController();

  Future<void> _onPreview() async {
    if (_formKey.currentState?.validate() ?? false) {
      final amount = double.tryParse(_amountController.text) ?? 0;
      context.read<BillCubit>().previewBill(
        billerCode: widget.biller.code,
        customerAccountNumber: _accountController.text,
        amount: amount,
        currency: widget.biller.supportedCurrency,
      );
    }
  }

  @override
  void dispose() {
    _accountController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<BillCubit, BillState>(
      listener: (context, state) {
        if (state is BillPreviewSuccess) {
          context.push('/bills/preview', extra: state);
        } else if (state is BillPreviewError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message), backgroundColor: AppColors.error),
          );
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          title: Text(widget.biller.name),
          centerTitle: true,
          backgroundColor: AppColors.primary,
          leading: IconButton(
            icon: const Icon(FontAwesomeIcons.arrowRight, size: 20),
            onPressed: () => context.pop(),
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildBillerCard(),
                const SizedBox(height: 24),
                
                AppTextField(
                  label: 'رقم الحساب / المشترك',
                  hint: 'أدخل رقم الاشتراك لفاتورتك',
                  controller: _accountController,
                  keyboardType: TextInputType.phone,
                  textInputAction: TextInputAction.next,
                  validator: (value) {
                    if (value == null || value.isEmpty) return 'الرجاء إدخال رقم الاشتراك';
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                
                AppTextField(
                  label: 'المبلغ (${widget.biller.supportedCurrency})',
                  hint: '0.00',
                  controller: _amountController,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  textInputAction: TextInputAction.done,
                  validator: (value) {
                    if (value == null || value.isEmpty) return 'الرجاء إدخال المبلغ';
                    if (double.tryParse(value) == null) return 'المبلغ غير صحيح';
                    return null;
                  },
                ),
                const SizedBox(height: 32),
                
                BlocBuilder<BillCubit, BillState>(
                  builder: (context, state) {
                    final isLoading = state is BillPreviewLoading;
                    return AppButton(
                      text: 'استعلام',
                      onPressed: isLoading ? null : _onPreview,
                      isLoading: isLoading,
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBillerCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: const BoxDecoration(
              color: AppColors.backgroundSecondary,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: const Icon(FontAwesomeIcons.building, color: AppColors.primary, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.biller.name, style: AppTextStyles.bodySMSemiBold),
                const SizedBox(height: 4),
                Text(widget.biller.categoryAr, style: AppTextStyles.bodyXS.copyWith(color: AppColors.textSecondary)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
