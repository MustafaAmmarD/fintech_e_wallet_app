import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:shimmer/shimmer.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_card.dart';
import '../data/settings_models.dart';
import '../logic/settings_cubit.dart';
import '../logic/settings_state.dart';

class LimitsScreen extends StatelessWidget {
  const LimitsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('السقوف'),
        centerTitle: true,
        backgroundColor: AppColors.primary,
        leading: IconButton(
          icon: const Icon(FontAwesomeIcons.arrowRight, size: 20),
          onPressed: () => context.pop(),
        ),
      ),
      body: BlocBuilder<SettingsCubit, SettingsState>(
        builder: (context, state) {
          if (state is LimitsLoading) return _buildShimmer();
          if (state is LimitsError) return _buildError(context, state.message);
          if (state is LimitsLoaded) return _buildContent(state.limits);
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildContent(List<TransactionLimitModel> limits) {
    if (limits.isEmpty) {
      return const Center(child: Text('لا توجد بيانات للسقوف حالياً', style: TextStyle(color: AppColors.textSecondary)));
    }

    final fmt = NumberFormat('#,##0.##');

    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      children: limits.map((limit) {
        return AppCard(
          margin: const EdgeInsets.only(bottom: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.accentBackground,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '${limit.operationTypeAr} — ${limit.currency}',
                      style: AppTextStyles.bodySM.copyWith(fontWeight: FontWeight.w700, color: AppColors.accent),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.accentBackground,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      limit.limitTypeAr,
                      style: AppTextStyles.bodyXS.copyWith(color: AppColors.primary, fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // Max Amount
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('أعلى مبلغ', style: AppTextStyles.bodyXS.copyWith(color: AppColors.textSecondary)),
                  Text(
                    '${fmt.format(limit.maxAmount)} ${limit.currency}',
                    style: AppTextStyles.bodySM.copyWith(fontWeight: FontWeight.w700, color: AppColors.primary),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              // Max Count
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('أعلى عدد عمليات', style: AppTextStyles.bodyXS.copyWith(color: AppColors.textSecondary)),
                  Text(
                    '${limit.maxCount} عملية',
                    style: AppTextStyles.bodySM.copyWith(fontWeight: FontWeight.w700, color: AppColors.primary),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              // Tier
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('مستوى الحساب', style: AppTextStyles.bodyXS.copyWith(color: AppColors.textSecondary)),
                  Text(
                    limit.userTier,
                    style: AppTextStyles.bodyXS.copyWith(fontWeight: FontWeight.w700, color: AppColors.accent),
                  ),
                ],
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildShimmer() {
    return Shimmer.fromColors(
      baseColor: AppColors.border,
      highlightColor: AppColors.white,
      child: ListView.builder(
        itemCount: 4,
        padding: const EdgeInsets.all(16),
        itemBuilder: (_, __) => Container(
          height: 120,
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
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
            onPressed: () => context.read<SettingsCubit>().loadLimits(),
            child: const Text('إعادة المحاولة'),
          ),
        ],
      ),
    );
  }
}
