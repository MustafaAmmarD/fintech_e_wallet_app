import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../dashboard/logic/wallet_cubit.dart';
import '../../../dashboard/logic/wallet_state.dart';

class TransferAmountSection extends StatelessWidget {
  final TextEditingController amountController;
  final String selectedCurrency;
  final ValueChanged<String> onCurrencyChanged;
  final VoidCallback? onNextTap;
  final bool isLoading;

  const TransferAmountSection({
    super.key,
    required this.amountController,
    required this.selectedCurrency,
    required this.onCurrencyChanged,
    required this.onNextTap,
    this.isLoading = false,
  });

  // Map display labels to API currency codes
  static const Map<String, String> _currencyMap = {
    'ر.ي': 'YER',
    'ر.س': 'SAR',
    'USD': 'USD',
  };

  static const Map<String, String> _reverseCurrencyMap = {
    'YER': 'ر.ي',
    'SAR': 'ر.س',
    'USD': 'USD',
  };

  @override
  Widget build(BuildContext context) {
    final displayCurrency = _reverseCurrencyMap[selectedCurrency] ?? 'ر.ي';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Text(
            'مبلغ العملية',
            style: AppTextStyles.bodyBase.copyWith(fontWeight: FontWeight.w700, color: AppColors.primary),
          ),
        ),

        // Amount + Currency Row
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Amount input
              Expanded(
                flex: 3,
                child: TextField(
                  controller: amountController,
                  keyboardType: TextInputType.number,
                  textDirection: TextDirection.ltr,
                  decoration: InputDecoration(
                    hintText: 'أدخل المبلغ',
                    hintTextDirection: TextDirection.rtl,
                    filled: true,
                    fillColor: AppColors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: AppColors.border),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: AppColors.border),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: AppColors.accent, width: 1.5),
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  ),
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.primary),
                ),
              ),
              const SizedBox(width: 12),
              // Currency Dropdown
              Expanded(
                flex: 1,
                child: DropdownButtonFormField<String>(
                  value: displayCurrency,
                  icon: const Icon(FontAwesomeIcons.chevronDown, size: 12),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: AppColors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: AppColors.border),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: AppColors.border),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: AppColors.accent, width: 1.5),
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
                  ),
                  style: AppTextStyles.bodySM.copyWith(fontWeight: FontWeight.w700, color: AppColors.primary),
                  items: ['ر.ي', 'ر.س', 'USD']
                      .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                      .toList(),
                  onChanged: (val) {
                    if (val != null) {
                      onCurrencyChanged(_currencyMap[val] ?? 'YER');
                    }
                  },
                ),
              ),
            ],
          ),
        ),

        // Balance Row
        Padding(
          padding: const EdgeInsets.only(bottom: 24, top: 4),
          child: Row(
            children: [
              const Icon(FontAwesomeIcons.wallet, color: AppColors.accent, size: 14),
              const SizedBox(width: 6),
              Text('رصيدي', style: AppTextStyles.bodyXS.copyWith(color: AppColors.textSecondary)),
              const SizedBox(width: 6),
              BlocBuilder<WalletCubit, WalletState>(
                builder: (context, state) {
                  double balance = 0.0;
                  if (state is DashboardLoaded) {
                    final wallet = state.wallets.firstWhere(
                      (w) => w.currency == selectedCurrency,
                      orElse: () => state.wallets.first,
                    );
                    balance = wallet.balance;
                  }
                  return Text(
                    '${balance.toStringAsFixed(2)} $displayCurrency',
                    style: AppTextStyles.bodyXS.copyWith(
                      fontWeight: FontWeight.w700, 
                      color: AppColors.primary,
                      fontFamily: 'Inter',
                    ),
                  );
                },
              ),
            ],
          ),
        ),

        // Next Button
        GestureDetector(
          onTap: onNextTap,
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: isLoading ? AppColors.accentLight : AppColors.accent,
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: isLoading
                ? const Center(child: SizedBox(width: 24, height: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)))
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('التالي', style: AppTextStyles.bodyBase.copyWith(fontWeight: FontWeight.w700, color: AppColors.white)),
                      const SizedBox(width: 8),
                      const Icon(FontAwesomeIcons.arrowLeft, color: AppColors.white, size: 16),
                    ],
                  ),
          ),
        ),
      ],
    );
  }
}
