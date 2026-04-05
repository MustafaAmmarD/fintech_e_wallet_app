import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';

class CancelTab extends StatefulWidget {
  const CancelTab({super.key});

  @override
  State<CancelTab> createState() => _CancelTabState();
}

class _CancelTabState extends State<CancelTab> {
  final _transferNumberController = TextEditingController();
  final _processNumberController = TextEditingController();
  String? _selectedCurrency;
  String? _selectedReason;

  final List<String> _currencies = ['ر.ي', 'ر.س', 'USD'];
  final List<String> _reasons = [
    'بيانات المستلم غير صحيحة',
    'خطأ في المبلغ',
    'تغيير رأي',
    'أسباب أخرى'
  ];

  bool get _isFormValid =>
      _transferNumberController.text.isNotEmpty &&
      _processNumberController.text.isNotEmpty &&
      _selectedCurrency != null &&
      _selectedReason != null;

  @override
  void dispose() {
    _transferNumberController.dispose();
    _processNumberController.dispose();
    super.dispose();
  }

  void _onInputChanged(String _) {
    setState(() {}); // Trigger rebuild to update button state
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppTextField(
            label: 'رقم الحوالة',
            controller: _transferNumberController,
            hint: 'أدخل هنا',
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.next,
            onChanged: _onInputChanged,
          ),
          const SizedBox(height: 24),
          AppTextField(
            label: 'رقم العملية',
            controller: _processNumberController,
            hint: 'أدخل هنا',
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.done,
            onChanged: _onInputChanged,
          ),
          const SizedBox(height: 24),
          
          Text(
            'العملة',
            style: AppTextStyles.bodySM.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 8),
          _buildDropdown(
            value: _selectedCurrency,
            items: _currencies,
            hint: 'اختر العملة',
            onChanged: (val) {
              setState(() => _selectedCurrency = val);
            },
          ),
          const SizedBox(height: 24),

          Text(
            'سبب الإلغاء',
            style: AppTextStyles.bodySM.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 8),
          _buildDropdown(
            value: _selectedReason,
            items: _reasons,
            hint: 'اختر السبب',
            onChanged: (val) {
              setState(() => _selectedReason = val);
            },
          ),
          const SizedBox(height: 32),

          AppButton(
            text: 'التالي',
            onPressed: _isFormValid ? () {} : null,
          ),
        ],
      ),
    );
  }

  Widget _buildDropdown({
    required String? value,
    required List<String> items,
    required String hint,
    required ValueChanged<String?> onChanged,
  }) {
    return DropdownButtonFormField<String>(
      value: value,
      items: items.map((String item) {
        return DropdownMenuItem<String>(
          value: item,
          child: Text(
            item,
            style: AppTextStyles.bodySM.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColors.primary,
            ),
          ),
        );
      }).toList(),
      onChanged: onChanged,
      icon: const Icon(FontAwesomeIcons.chevronDown, size: 14, color: AppColors.textLight),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: AppTextStyles.bodySM.copyWith(color: AppColors.textLight),
        filled: true,
        fillColor: AppColors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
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
      ),
    );
  }
}
