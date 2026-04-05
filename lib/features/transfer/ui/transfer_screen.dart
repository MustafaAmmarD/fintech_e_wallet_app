import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../logic/transfer_cubit.dart';
import '../logic/transfer_state.dart';
import 'widgets/transfer_amount_section.dart';
import 'widgets/transfer_phone_section.dart';
import 'transfer_preview_screen.dart';
import 'transfer_result_screen.dart';

/// ============================================================
/// TransferScreen — Send Money (Phase C)
/// ============================================================
/// User enters recipient phone + amount, taps "التالي" to preview.
/// BlocListener handles navigation to Preview and Result screens.
/// ============================================================

class TransferScreen extends StatefulWidget {
  const TransferScreen({super.key});

  @override
  State<TransferScreen> createState() => _TransferScreenState();
}

class _TransferScreenState extends State<TransferScreen> {
  final _phoneController = TextEditingController();
  final _amountController = TextEditingController();
  String _selectedCurrency = 'YER';

  @override
  void dispose() {
    _phoneController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  void _onNextTap() {
    final phone = _phoneController.text.trim();
    final amountText = _amountController.text.trim();

    if (phone.isEmpty || amountText.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('الرجاء إدخال رقم المستلم والمبلغ')),
      );
      return;
    }

    final amount = double.tryParse(amountText);
    if (amount == null || amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('الرجاء إدخال مبلغ صحيح')),
      );
      return;
    }

    context.read<TransferCubit>().previewTransfer(
      recipientPhone: phone,
      amount: amount,
      currency: _selectedCurrency,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<TransferCubit, TransferState>(
      listener: (context, state) {
        if (state is TransferPreviewLoaded) {
          Navigator.of(context).push(MaterialPageRoute(
            builder: (_) => BlocProvider.value(
              value: context.read<TransferCubit>(),
              child: TransferPreviewScreen(preview: state.preview),
            ),
          ));
        } else if (state is TransferSuccess) {
          Navigator.of(context).pushReplacement(MaterialPageRoute(
            builder: (_) => TransferResultScreen(result: state.result),
          ));
        } else if (state is TransferError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: _buildAppBar(context),
        body: BlocBuilder<TransferCubit, TransferState>(
          builder: (context, state) {
            final isLoading = state is TransferLoading;
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TransferPhoneSection(controller: _phoneController),
                  const SizedBox(height: 24),
                  TransferAmountSection(
                    amountController: _amountController,
                    selectedCurrency: _selectedCurrency,
                    onCurrencyChanged: (val) {
                      setState(() => _selectedCurrency = val);
                    },
                    onNextTap: isLoading ? null : _onNextTap,
                    isLoading: isLoading,
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.primary,
      elevation: 0,
      centerTitle: true,
      leading: IconButton(
        icon: const Icon(FontAwesomeIcons.arrowRight, color: AppColors.white, size: 20),
        onPressed: () => context.pop(),
      ),
      title: Text(
        'تحويل أموال',
        style: AppTextStyles.headingMD.copyWith(color: AppColors.white),
      ),
    );
  }
}
