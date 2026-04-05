import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_text_field.dart';

/// Step 3 of registration: الرمز السري (Password)
/// Contains: Password and confirm password fields.
class RegisterStep3Form extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;
  final bool obscurePassword;
  final bool obscureConfirmPassword;
  final VoidCallback onTogglePassword;
  final VoidCallback onToggleConfirmPassword;

  const RegisterStep3Form({
    super.key,
    required this.formKey,
    required this.passwordController,
    required this.confirmPasswordController,
    required this.obscurePassword,
    required this.obscureConfirmPassword,
    required this.onTogglePassword,
    required this.onToggleConfirmPassword,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'تأمين الحساب',
            style: AppTextStyles.bodySM.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          AppTextField(
            label: 'الرمز السري (كلمة المرور)',
            hint: '••••••••',
            controller: passwordController,
            prefixIcon: Icons.lock_outline,
            obscureText: obscurePassword,
            suffixIcon: IconButton(
              icon: Icon(
                obscurePassword ? Icons.visibility_off : Icons.visibility,
                color: AppColors.textLight,
                size: 20,
              ),
              onPressed: onTogglePassword,
            ),
            validator: (value) {
              if (value == null || value.length < 6) return 'كلمة المرور قصيرة جداً';
              return null;
            },
          ),
          const SizedBox(height: 20),
          AppTextField(
            label: 'تأكيد الرمز السري',
            hint: '••••••••',
            controller: confirmPasswordController,
            prefixIcon: Icons.lock_outline,
            obscureText: obscureConfirmPassword,
            suffixIcon: IconButton(
              icon: Icon(
                obscureConfirmPassword ? Icons.visibility_off : Icons.visibility,
                color: AppColors.textLight,
                size: 20,
              ),
              onPressed: onToggleConfirmPassword,
            ),
            validator: (value) {
              if (value != passwordController.text) return 'كلمات المرور غير متطابقة';
              return null;
            },
          ),
        ],
      ),
    );
  }
}
