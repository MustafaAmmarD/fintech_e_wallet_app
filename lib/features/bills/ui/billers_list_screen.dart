import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_card.dart';
import '../data/bill_models.dart';
import '../logic/bill_cubit.dart';
import '../logic/bill_state.dart';

class BillersListScreen extends StatefulWidget {
  const BillersListScreen({super.key});

  @override
  State<BillersListScreen> createState() => _BillersListScreenState();
}

class _BillersListScreenState extends State<BillersListScreen> {
  @override
  void initState() {
    super.initState();
    // Always refresh the billers list when opening this screen.
    // This clears any stale state (like BillExecutionSuccess) that would cause a blank screen.
    context.read<BillCubit>().loadBillers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('سداد الفواتير'),
        centerTitle: true,
        backgroundColor: AppColors.primary,
        leading: IconButton(
          icon: const Icon(FontAwesomeIcons.arrowRight, size: 20),
          onPressed: () => context.pop(),
        ),
      ),
      body: Column(
        children: [
          _CategoryTabs(),
          Expanded(
            child: BlocBuilder<BillCubit, BillState>(
              builder: (context, state) {
                if (state is BillersLoading || state is BillInitial) {
                  return _buildShimmer();
                } else if (state is BillersError) {
                  return _buildError(context, state.message);
                } else if (state is BillersLoaded) {
                  return _buildList(context, state.billers);
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildList(BuildContext context, List<BillerModel> billers) {
    if (billers.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(FontAwesomeIcons.folderOpen, color: AppColors.border, size: 48),
            const SizedBox(height: 16),
            Text('لا يوجد مفوترين في هذا القسم', style: AppTextStyles.bodySM),
          ],
        ),
      );
    }
    
    return RefreshIndicator(
      color: AppColors.accent,
      onRefresh: () async {
        context.read<BillCubit>().loadBillers();
      },
      child: ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16),
        itemCount: billers.length,
        itemBuilder: (context, index) {
          final biller = billers[index];
          return AppCard(
            margin: const EdgeInsets.only(bottom: 12),
            padding: EdgeInsets.zero,
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.blueLight,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: const Icon(FontAwesomeIcons.building, color: AppColors.primary, size: 20),
              ),
              title: Text(biller.name, style: AppTextStyles.bodySMSemiBold),
              subtitle: Text(
                'العملة المقبولة: ${biller.supportedCurrency}', 
                style: AppTextStyles.bodyXS.copyWith(color: AppColors.textSecondary)
              ),
              trailing: const Icon(FontAwesomeIcons.chevronLeft, color: AppColors.textLight, size: 16),
              onTap: () {
                // Reset any previous bill preview state before creating a new form
                context.read<BillCubit>().resetState();
                context.push('/bills/form', extra: biller);
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildShimmer() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 6,
      itemBuilder: (_, __) => Shimmer.fromColors(
        baseColor: AppColors.border,
        highlightColor: AppColors.white,
        child: Container(
          height: 80,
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
          const SizedBox(height: 16),
          Text(message, style: AppTextStyles.bodySM),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => context.read<BillCubit>().loadBillers(),
            child: const Text('إعادة المحاولة'),
          ),
        ],
      ),
    );
  }
}

class _CategoryTabs extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final categories = [
      {'label': 'الكل', 'value': null},
      {'label': 'اتصالات', 'value': 'TELECOM'},
      {'label': 'إنترنت', 'value': 'INTERNET'},
      {'label': 'كهرباء', 'value': 'ELECTRICITY'},
      {'label': 'مياه', 'value': 'WATER'},
    ];

    return Container(
      color: AppColors.white,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: BlocBuilder<BillCubit, BillState>(
          builder: (context, state) {
            String? selectedVal;
            if (state is BillersLoaded) {
              selectedVal = state.selectedCategory;
            }

            return Row(
              children: categories.map((cat) {
                final isSelected = cat['value'] == selectedVal;
                return Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: InkWell(
                    onTap: () {
                      context.read<BillCubit>().loadBillers(category: cat['value']);
                    },
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.primary : AppColors.background,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isSelected ? AppColors.primary : AppColors.border,
                        ),
                      ),
                      child: Text(
                        cat['label'] as String,
                        style: AppTextStyles.bodyXS.copyWith(
                          fontWeight: FontWeight.w600,
                          color: isSelected ? AppColors.white : AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            );
          },
        ),
      ),
    );
  }
}
