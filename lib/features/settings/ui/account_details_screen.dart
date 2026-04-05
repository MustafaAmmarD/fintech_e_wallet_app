import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../logic/settings_cubit.dart';
import '../logic/settings_state.dart';
import '../data/settings_models.dart';
import 'widgets/account_info_row.dart';

class AccountDetailsScreen extends StatelessWidget {
  const AccountDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: const Text('بيانات الحساب'),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(FontAwesomeIcons.arrowRight, size: 20),
          onPressed: () => context.pop(),
        ),
      ),
      body: BlocBuilder<SettingsCubit, SettingsState>(
        builder: (context, state) {
          if (state is ProfileLoading) return _buildShimmer();
          if (state is ProfileError) return _buildError(context, state.message);
          if (state is ProfileLoaded) return _buildContent(state.profile);
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildContent(UserProfileModel profile) {
    return SingleChildScrollView(
      child: Column(
        children: [
          _ProfileTop(profile: profile),
          _CompletionCard(profile: profile),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.white,
              border: Border.all(color: AppColors.border),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                AccountInfoRow(label: 'الاسم الكامل', value: profile.fullName),
                if (profile.englishFullName != null && profile.englishFullName!.isNotEmpty)
                  AccountInfoRow(label: 'الاسم بالإنجليزية', value: profile.englishFullName!, isLtr: true),
                AccountInfoRow(label: 'رقم الموبايل', value: profile.displayPhone, isLtr: true),
                if (profile.accountNumber != null)
                  AccountInfoRow(label: 'رقم الحساب', value: profile.accountNumber!, isLtr: true),
                AccountInfoRow(
                  label: 'البريد الإلكتروني',
                  value: (profile.email?.isNotEmpty == true) ? profile.email! : 'لا يوجد',
                  valueColor: (profile.email?.isNotEmpty == true) ? null : AppColors.textLight,
                  isEdit: true,
                ),
                if (profile.idNumber != null)
                  AccountInfoRow(label: 'رقم الهوية', value: profile.idNumber!, isLtr: true),
                if (profile.dateOfBirth != null)
                  AccountInfoRow(label: 'تاريخ الميلاد', value: profile.dateOfBirth!, isLtr: true),
                if (profile.genderAr.isNotEmpty)
                  AccountInfoRow(label: 'الجنس', value: profile.genderAr),
                if (profile.maritalStatusAr.isNotEmpty)
                  AccountInfoRow(label: 'الحالة الاجتماعية', value: profile.maritalStatusAr, showDivider: false),
              ],
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildShimmer() {
    return Shimmer.fromColors(
      baseColor: AppColors.border,
      highlightColor: AppColors.white,
      child: ListView.builder(
        itemCount: 8,
        padding: const EdgeInsets.all(16),
        itemBuilder: (_, __) => Container(
          height: 52,
          margin: const EdgeInsets.only(bottom: 8),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
        ),
      ),
    );
  }

  Widget _buildError(BuildContext context, String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(FontAwesomeIcons.circleExclamation, color: AppColors.error, size: 40),
          const SizedBox(height: 12),
          Text(message, textAlign: TextAlign.center, style: AppTextStyles.bodySM),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => context.read<SettingsCubit>().loadProfile(),
            child: const Text('إعادة المحاولة'),
          ),
        ],
      ),
    );
  }
}

class _ProfileTop extends StatelessWidget {
  final UserProfileModel profile;
  const _ProfileTop({required this.profile});

  @override
  Widget build(BuildContext context) {
    final isActive = profile.isActive;
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFF3EB), AppColors.white],
          ),
        ),
        child: Column(
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: AppColors.backgroundSecondary,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.accentLight, width: 3),
              ),
              alignment: Alignment.center,
              margin: const EdgeInsets.only(bottom: 8),
              child: const Icon(FontAwesomeIcons.user, color: AppColors.textSecondary, size: 40),
            ),
            Text(
              profile.fullName,
              style: AppTextStyles.headingMD.copyWith(fontWeight: FontWeight.w700, color: AppColors.primary),
            ),
            const SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: isActive
                    ? const Color.fromRGBO(39, 174, 96, 0.1)
                    : const Color.fromRGBO(231, 76, 60, 0.1),
                border: Border.all(color: isActive ? AppColors.success : AppColors.error),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    isActive ? FontAwesomeIcons.circleCheck : FontAwesomeIcons.circlePause,
                    color: isActive ? AppColors.success : AppColors.error,
                    size: 12,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    isActive ? 'حساب مفعّل' : 'حساب معلّق',
                    style: AppTextStyles.bodyXS.copyWith(
                      fontWeight: FontWeight.w600,
                      color: isActive ? AppColors.success : AppColors.error,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CompletionCard extends StatelessWidget {
  final UserProfileModel profile;
  const _CompletionCard({required this.profile});

  @override
  Widget build(BuildContext context) {
    // Count filled fields
    final fields = [
      profile.fullName.isNotEmpty,
      profile.englishFullName?.isNotEmpty == true,
      profile.phoneNumber.isNotEmpty,
      profile.email?.isNotEmpty == true,
      profile.idNumber?.isNotEmpty == true,
      profile.dateOfBirth?.isNotEmpty == true,
      profile.gender?.isNotEmpty == true,
      profile.maritalStatus?.isNotEmpty == true,
      profile.accountNumber?.isNotEmpty == true,
    ];
    final filled = fields.where((f) => f).length;
    final total = fields.length;
    final percent = filled / total;

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.accentBackground,
        border: Border.all(color: AppColors.accentLight),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('استكمال بيانات الحساب', style: AppTextStyles.bodySM.copyWith(fontWeight: FontWeight.w600, color: AppColors.primary)),
              Text('$filled / $total مكتمل', style: AppTextStyles.bodySM.copyWith(fontWeight: FontWeight.w700, color: AppColors.accent)),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            height: 6,
            width: double.infinity,
            decoration: BoxDecoration(color: AppColors.border, borderRadius: BorderRadius.circular(10)),
            clipBehavior: Clip.antiAlias,
            child: Align(
              alignment: Alignment.centerRight,
              child: FractionallySizedBox(
                widthFactor: percent,
                child: Container(decoration: BoxDecoration(color: AppColors.success, borderRadius: BorderRadius.circular(10))),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
