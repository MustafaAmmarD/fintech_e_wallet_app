import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/di/injection.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';
import '../logic/referral_cubit.dart';
import '../logic/referral_state.dart';
import '../../../core/widgets/app_shimmer.dart';

class InviteFriendScreen extends StatelessWidget {
  const InviteFriendScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<ReferralCubit>()..fetchReferralCode(),
      child: const _InviteFriendView(),
    );
  }
}

class _InviteFriendView extends StatefulWidget {
  const _InviteFriendView();

  @override
  State<_InviteFriendView> createState() => _InviteFriendViewState();
}

class _InviteFriendViewState extends State<_InviteFriendView> {
  final _phoneController = TextEditingController();
  final _nameController = TextEditingController();

  @override
  void dispose() {
    _phoneController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  void _copyToClipboard(String code) {
    Clipboard.setData(ClipboardData(text: code));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('تم نسخ رمز الدعوة', style: AppTextStyles.bodySM),
        backgroundColor: AppColors.success,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundSecondary,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: Text(
          'دعوة صديق',
          style: AppTextStyles.headingLG.copyWith(color: AppColors.white),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: AppColors.white),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Banner Section
            Container(
              width: double.infinity,
              color: AppColors.white,
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  const Icon(Icons.card_giftcard, size: 64, color: AppColors.accent),
                  const SizedBox(height: 16),
                  Text(
                    'اربح مكافآت!',
                    style: AppTextStyles.headingLG.copyWith(color: AppColors.primary),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'ادعُ أصدقاءك لاستخدام التطبيق واحصل على رصيد إضافي عند تسجيلهم باستخدام رمز الدعوة الخاص بك.',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.bodySM.copyWith(color: AppColors.textSecondary),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            
            // Your Code Section
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('رمز الدعوة الخاص بك', style: AppTextStyles.headingMD),
                  const SizedBox(height: 12),
                  BlocBuilder<ReferralCubit, ReferralState>(
                    builder: (context, state) {
                      if (state is ReferralLoading) {
                        return const AppShimmer(
                          child: AppShimmerBox(width: double.infinity, height: 64),
                        );
                      } else if (state is ReferralLoaded) {
                        return Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          decoration: BoxDecoration(
                            color: AppColors.backgroundSecondary,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: AppColors.divider, style: BorderStyle.solid),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                state.referralData.referralCode,
                                style: AppTextStyles.headingLG.copyWith(letterSpacing: 2),
                              ),
                              IconButton(
                                icon: const Icon(Icons.copy, color: AppColors.primary),
                                onPressed: () => _copyToClipboard(state.referralData.referralCode),
                              ),
                            ],
                          ),
                        );
                      } else if (state is ReferralError) {
                        return Text('خطأ: ${state.message}', style: TextStyle(color: AppColors.error));
                      }
                      return const SizedBox.shrink();
                    },
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 16),
            
            // Invite Form Section
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('إرسال دعوة', style: AppTextStyles.headingMD),
                  const SizedBox(height: 16),
                  AppTextField(
                    controller: _nameController,
                    label: 'اسم الصديق',
                    prefixIcon: Icons.person_outline,
                  ),
                  const SizedBox(height: 16),
                  AppTextField(
                    controller: _phoneController,
                    label: 'رقم الهاتف',
                    keyboardType: TextInputType.phone,
                    prefixIcon: Icons.phone_android,
                  ),
                  const SizedBox(height: 24),
                  AppButton(
                    text: 'إرسال',
                    onPressed: () {
                      if (_phoneController.text.isNotEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('تم إرسال الدعوة بنجاح')),
                        );
                        _nameController.clear();
                        _phoneController.clear();
                      }
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
