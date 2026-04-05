import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class CurrencySelectorSection extends StatelessWidget {
  final String fromCurrency;
  final String toCurrency;
  final ValueChanged<String> onFromChanged;
  final ValueChanged<String> onToChanged;
  final VoidCallback onSwap;

  const CurrencySelectorSection({
    super.key,
    required this.fromCurrency,
    required this.toCurrency,
    required this.onFromChanged,
    required this.onToChanged,
    required this.onSwap,
  });

  static const Map<String, String> currencyDisplayNames = {
    'YER': 'ريال يمني',
    'SAR': 'ريال سعودي',
    'USD': 'دولار أمريكي',
  };

  static const Map<String, String> displayToCurrencyCodes = {
    'ريال يمني': 'YER',
    'ريال سعودي': 'SAR',
    'دولار أمريكي': 'USD',
  };

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.backgroundSecondary,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: _CurrencyBox(
              label: 'من',
              value: currencyDisplayNames[fromCurrency] ?? 'ريال يمني',
              items: currencyDisplayNames.values.toList(),
              isActive: true,
              onChanged: (val) {
                if (val != null) onFromChanged(displayToCurrencyCodes[val] ?? 'YER');
              },
            ),
          ),
          const SizedBox(width: 8),
          
          // Swap Button
          GestureDetector(
            onTap: onSwap,
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.accent,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.accent.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: const Icon(
                FontAwesomeIcons.rightLeft,
                color: AppColors.white,
                size: 16,
              ),
            ),
          ),
          
          const SizedBox(width: 8),
          Expanded(
            child: _CurrencyBox(
              label: 'إلى',
              value: currencyDisplayNames[toCurrency] ?? 'دولار أمريكي',
              items: currencyDisplayNames.values.toList(),
              isActive: false,
              onChanged: (val) {
                if (val != null) onToChanged(displayToCurrencyCodes[val] ?? 'USD');
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _CurrencyBox extends StatelessWidget {
  final String label;
  final String value;
  final List<String> items;
  final bool isActive;
  final ValueChanged<String?> onChanged;

  const _CurrencyBox({
    required this.label,
    required this.value,
    required this.items,
    this.isActive = false,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: isActive ? AppColors.accentBg : AppColors.white,
        border: Border.all(
          color: isActive ? AppColors.accent : AppColors.border,
          width: 1.5,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 10,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 4),
          DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isDense: true,
              isExpanded: true,
              icon: const Icon(Icons.arrow_drop_down, color: Colors.transparent, size: 0),
              style: AppTextStyles.bodySM.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.primary,
              ),
              items: items.map((String item) {
                return DropdownMenuItem<String>(
                  value: item,
                  child: Text(item),
                );
              }).toList(),
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }
}
