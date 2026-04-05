import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_text_field.dart';

/// Step 1 of registration: البيانات (Data)
/// Contains: Arabic name, English name, phone, gender, terms checkbox.
class RegisterStep1Form extends StatelessWidget {
  final GlobalKey<FormState> formKey;

  // Arabic name controllers
  final TextEditingController firstNameController;
  final TextEditingController secondNameController;
  final TextEditingController thirdNameController;
  final TextEditingController lastNameController;

  // English name controllers
  final TextEditingController engFirstNameController;
  final TextEditingController engSecondNameController;
  final TextEditingController engThirdNameController;
  final TextEditingController engLastNameController;

  // Phone
  final TextEditingController phoneController;

  // Gender & Terms
  final String selectedGender;
  final bool agreedToTerms;
  final ValueChanged<String> onGenderChanged;
  final ValueChanged<bool> onTermsChanged;

  const RegisterStep1Form({
    super.key,
    required this.formKey,
    required this.firstNameController,
    required this.secondNameController,
    required this.thirdNameController,
    required this.lastNameController,
    required this.engFirstNameController,
    required this.engSecondNameController,
    required this.engThirdNameController,
    required this.engLastNameController,
    required this.phoneController,
    required this.selectedGender,
    required this.agreedToTerms,
    required this.onGenderChanged,
    required this.onTermsChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildArabicNameSection(),
          const SizedBox(height: 24),
          _buildEnglishNameSection(),
          const SizedBox(height: 24),
          _buildPhoneSection(),
          const SizedBox(height: 24),
          _buildGenderSection(),
          const SizedBox(height: 32),
          _buildTermsCheckbox(),
        ],
      ),
    );
  }

  // ── Arabic Name Fields ──────────────────────────────
  Widget _buildArabicNameSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _sectionTitle('الاسم الرباعي مع اللقب (بالعربي)'),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: AppTextField(
                hint: 'الاسم الأول',
                controller: firstNameController,
                validator: (v) => (v == null || v.isEmpty) ? '*' : null,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: AppTextField(
                hint: 'الاسم الثاني',
                controller: secondNameController,
                validator: (v) => (v == null || v.isEmpty) ? '*' : null,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: AppTextField(
                hint: 'الاسم الثالث',
                controller: thirdNameController,
                validator: (v) => (v == null || v.isEmpty) ? '*' : null,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: AppTextField(
                hint: 'اللقب',
                controller: lastNameController,
                validator: (v) => (v == null || v.isEmpty) ? '*' : null,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        _buildInfoBanner(),
      ],
    );
  }

  Widget _buildInfoBanner() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.accentBackground,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          const Icon(Icons.warning_amber_rounded, color: AppColors.warning, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'يجب أن يكون الاسم المدخل مطابق للهوية',
              style: AppTextStyles.bodyXS.copyWith(color: AppColors.warning),
            ),
          ),
        ],
      ),
    );
  }

  // ── English Name Fields ─────────────────────────────
  Widget _buildEnglishNameSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _sectionTitle('الاسم الرباعي مع اللقب (بالإنجليزي)'),
        const SizedBox(height: 12),
        Directionality(
          textDirection: TextDirection.ltr,
          child: Row(
            children: [
              Expanded(
                child: AppTextField(
                  hint: 'First Name',
                  controller: engFirstNameController,
                  validator: (v) => (v == null || v.isEmpty) ? '*' : null,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: AppTextField(
                  hint: 'Second Name',
                  controller: engSecondNameController,
                  validator: (v) => (v == null || v.isEmpty) ? '*' : null,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Directionality(
          textDirection: TextDirection.ltr,
          child: Row(
            children: [
              Expanded(
                child: AppTextField(
                  hint: 'Third Name',
                  controller: engThirdNameController,
                  validator: (v) => (v == null || v.isEmpty) ? '*' : null,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: AppTextField(
                  hint: 'Last Name',
                  controller: engLastNameController,
                  validator: (v) => (v == null || v.isEmpty) ? '*' : null,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ── Phone ───────────────────────────────────────────
  Widget _buildPhoneSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _sectionTitle('رقم الموبايل'),
        const SizedBox(height: 12),
        Directionality(
          textDirection: TextDirection.ltr,
          child: AppTextField(
            hint: '7--------',
            suffixIcon: const Icon(Icons.phone_android, color: AppColors.textLight),
            controller: phoneController,
            keyboardType: TextInputType.phone,
            validator: (v) {
              if (v == null || v.isEmpty) return 'مطلوب / Required';
              if (v.length < 9) return 'رقم غير صالح / Invalid';
              return null;
            },
          ),
        ),
      ],
    );
  }

  // ── Gender Selection ────────────────────────────────
  Widget _buildGenderSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _sectionTitle('الجنس'),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(child: _buildGenderOption('male', 'ذكر', Icons.male)),
            const SizedBox(width: 12),
            Expanded(child: _buildGenderOption('female', 'أنثى', Icons.female)),
          ],
        ),
      ],
    );
  }

  Widget _buildGenderOption(String value, String label, IconData icon) {
    final isSelected = selectedGender == value;
    return GestureDetector(
      onTap: () => onGenderChanged(value),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.white,
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: isSelected ? AppColors.white : AppColors.textPrimary),
            const SizedBox(width: 8),
            Text(
              label,
              style: AppTextStyles.bodySM.copyWith(
                color: isSelected ? AppColors.white : AppColors.textPrimary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Terms Checkbox ──────────────────────────────────
  Widget _buildTermsCheckbox() {
    return Row(
      children: [
        Checkbox(
          value: agreedToTerms,
          onChanged: (v) => onTermsChanged(v ?? false),
          activeColor: AppColors.primary,
        ),
        Expanded(
          child: Row(
            children: [
              Text(
                'أوافق على ',
                style: AppTextStyles.bodySM.copyWith(color: AppColors.textPrimary),
              ),
              Text(
                'الشروط والأحكام',
                style: AppTextStyles.bodySM.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                  decoration: TextDecoration.underline,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ── Helpers ─────────────────────────────────────────
  Widget _sectionTitle(String text) {
    return Text(
      text,
      style: AppTextStyles.bodySM.copyWith(
        color: AppColors.textPrimary,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
