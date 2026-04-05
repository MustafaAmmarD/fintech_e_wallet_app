import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class TransferPhoneSection extends StatelessWidget {
  final TextEditingController controller;

  const TransferPhoneSection({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // QR Code Scan Link
        GestureDetector(
          onTap: () {},
          child: Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Row(
              children: [
                const Icon(FontAwesomeIcons.qrcode, color: AppColors.accent, size: 18),
                const SizedBox(width: 6),
                Text('مسح QR Code', style: AppTextStyles.bodySM.copyWith(color: AppColors.accent)),
              ],
            ),
          ),
        ),

        // Label
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Text(
            'أدخل رقم حساب المستلم',
            style: AppTextStyles.bodyBase.copyWith(fontWeight: FontWeight.w700, color: AppColors.primary),
          ),
        ),

        // Phone Input
        TextField(
          controller: controller,
          keyboardType: TextInputType.phone,
          decoration: InputDecoration(
            hintText: 'رقم الحساب',
            hintStyle: const TextStyle(color: Colors.black38),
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
            suffixIcon: const Icon(FontAwesomeIcons.user, size: 18),
            suffixIconColor: WidgetStateColor.resolveWith((states) {
              if (states.contains(WidgetState.focused)) return AppColors.accent;
              return AppColors.textLight;
            }),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.primary),
        ),

        // Favorites Link
        GestureDetector(
          onTap: () {},
          child: Padding(
            padding: const EdgeInsets.only(top: 8, bottom: 16),
            child: Row(
              children: [
                const Icon(FontAwesomeIcons.star, color: AppColors.accent, size: 14),
                const SizedBox(width: 6),
                Text(
                  'اختر من المفضلة',
                  style: AppTextStyles.bodySM.copyWith(color: AppColors.accent, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
