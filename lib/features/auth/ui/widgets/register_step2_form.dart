import 'dart:io';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_text_field.dart';

/// Step 2 of registration: التفعيل (Activation)
/// Contains: ID Number, Email, DOB, Marital Status, and Document Uploads
class RegisterStep2Form extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController idNumberController;
  final TextEditingController emailController;
  final TextEditingController dobController;

  final String maritalStatus;

  final File? idFrontImage;
  final File? idBackImage;
  final File? selfieImage;

  final ValueChanged<String> onMaritalStatusChanged;

  final VoidCallback onPickIdFront;
  final VoidCallback onPickIdBack;
  final VoidCallback onPickSelfie;

  const RegisterStep2Form({
    super.key,
    required this.formKey,
    required this.idNumberController,
    required this.emailController,
    required this.dobController,
    required this.maritalStatus,
    required this.idFrontImage,
    required this.idBackImage,
    required this.selfieImage,
    required this.onMaritalStatusChanged,
    required this.onPickIdFront,
    required this.onPickIdBack,
    required this.onPickSelfie,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildInfoSection(context),
          const SizedBox(height: 32),
          _buildDocumentsSection(),
        ],
      ),
    );
  }

  // ── Info Section ────────────────────────────────────
  Widget _buildInfoSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _sectionTitle('البيانات الشخصية والبطاقة'),
        const SizedBox(height: 16),
        AppTextField(
          label: 'رقم الهوية',
          hint: 'أدخل رقم الهوية الوطنية',
          prefixIcon: Icons.badge_outlined,
          controller: idNumberController,
          keyboardType: TextInputType.number,
          validator: (v) => (v == null || v.isEmpty) ? 'مطلوب' : null,
        ),
        const SizedBox(height: 16),
        AppTextField(
          label: 'البريد الإلكتروني',
          hint: 'example@email.com',
          prefixIcon: Icons.email_outlined,
          controller: emailController,
          keyboardType: TextInputType.emailAddress,
          validator: (v) => (v == null || v.isEmpty) ? 'مطلوب' : null,
        ),
        const SizedBox(height: 16),
        GestureDetector(
          onTap: () async {
            final date = await showDatePicker(
              context: context,
              initialDate: DateTime.now().subtract(const Duration(days: 365 * 18)),
              firstDate: DateTime(1900),
              lastDate: DateTime.now(),
              builder: (context, child) {
                return Theme(
                  data: Theme.of(context).copyWith(
                    colorScheme: const ColorScheme.light(
                      primary: AppColors.primary,
                      onPrimary: AppColors.white,
                      onSurface: AppColors.textPrimary,
                    ),
                  ),
                  child: child!,
                );
              },
            );
            if (date != null) {
              dobController.text = DateFormat('yyyy-MM-dd').format(date);
            }
          },
          child: AbsorbPointer(
            child: AppTextField(
              label: 'تاريخ الميلاد',
              hint: 'اختر تاريخ الميلاد',
              prefixIcon: Icons.calendar_today_outlined,
              controller: dobController,
              validator: (v) => (v == null || v.isEmpty) ? 'مطلوب' : null,
            ),
          ),
        ),
        const SizedBox(height: 16),
        _sectionTitle('الحالة الاجتماعية'),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(child: _buildMaritalOption('single', 'أعزب')),
            const SizedBox(width: 12),
            Expanded(child: _buildMaritalOption('married', 'متزوج')),
          ],
        ),
      ],
    );
  }

  Widget _buildMaritalOption(String value, String label) {
    final isSelected = maritalStatus == value;
    return GestureDetector(
      onTap: () => onMaritalStatusChanged(value),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.white,
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: Text(
            label,
            style: AppTextStyles.bodySM.copyWith(
              color: isSelected ? AppColors.white : AppColors.textPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  // ── Documents Section ────────────────────────────────
  Widget _buildDocumentsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _sectionTitle('إضافة صور الهوية'),
            Text(
              '3 صور مطلوبة',
              style: AppTextStyles.bodyXS.copyWith(color: AppColors.textSecondary),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildImagePickerBox(
                title: 'أمام الهوية',
                icon: Icons.front_hand_outlined,
                image: idFrontImage,
                onTap: onPickIdFront,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildImagePickerBox(
                title: 'خلف الهوية',
                icon: Icons.credit_card_outlined,
                image: idBackImage,
                onTap: onPickIdBack,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _buildImagePickerBox(
          title: 'سيلفي مع الهوية',
          icon: Icons.camera_alt_outlined,
          image: selfieImage,
          onTap: onPickSelfie,
          isWide: true,
        ),
      ],
    );
  }

  Widget _buildImagePickerBox({
    required String title,
    required IconData icon,
    required File? image,
    required VoidCallback onTap,
    bool isWide = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: isWide ? 100 : 120,
        decoration: BoxDecoration(
          color: AppColors.backgroundSecondary,
          border: Border.all(
            color: image != null ? AppColors.success : AppColors.border,
            width: image != null ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(12),
          image: image != null
              ? DecorationImage(
                  image: FileImage(image),
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(
                    Colors.black.withOpacity(0.3),
                    BlendMode.darken,
                  ),
                )
              : null,
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                image != null ? Icons.check_circle : icon,
                color: image != null ? AppColors.white : AppColors.primary,
                size: 32,
              ),
              const SizedBox(height: 8),
              Text(
                image != null ? 'تم الرفع' : title,
                style: AppTextStyles.bodyXS.copyWith(
                  color: image != null ? AppColors.white : AppColors.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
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
