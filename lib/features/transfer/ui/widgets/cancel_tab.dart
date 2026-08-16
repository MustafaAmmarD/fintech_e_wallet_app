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
          _buildBottomSheetSelector(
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
          _buildBottomSheetSelector(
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

  Widget _buildBottomSheetSelector({
    required String? value,
    required List<String> items,
    required String hint,
    required ValueChanged<String?> onChanged,
  }) {
    return GestureDetector(
      onTap: () {
        // Unfocus keyboard before showing bottom sheet
        FocusScope.of(context).unfocus();
        showModalBottomSheet(
          context: context,
          backgroundColor: AppColors.backgroundSecondary,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          builder: (context) {
            return SafeArea(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 16),
                  Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.border,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(hint, style: AppTextStyles.headingMD),
                  const SizedBox(height: 16),
                  ...items.map((item) => ListTile(
                        title: Text(item,
                            style: AppTextStyles.bodyBase.copyWith(
                              fontWeight: FontWeight.w600,
                              color: value == item ? AppColors.accent : AppColors.primary,
                            )),
                        trailing: value == item
                            ? const Icon(FontAwesomeIcons.circleCheck, color: AppColors.accent, size: 20)
                            : null,
                        onTap: () {
                          onChanged(item);
                          Navigator.pop(context);
                        },
                      )),
                  const SizedBox(height: 24),
                ],
              ),
            );
          },
        );
      },
      child: AppTextField(
        hint: value ?? hint,
        readOnly: true, // Prevents keyboard from popping up
        suffixIcon: const Padding(
          padding: EdgeInsets.all(14.0),
          child: Icon(FontAwesomeIcons.chevronDown, size: 14, color: AppColors.textLight),
        ),
      ),
    );
  }
}
