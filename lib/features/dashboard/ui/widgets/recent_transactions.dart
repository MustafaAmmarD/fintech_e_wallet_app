import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/l10n/generated/app_localizations.dart';

import '../../data/models/transaction_model.dart';

/// ============================================================
/// RecentTransactions — Dashboard Transaction List
/// ============================================================
/// Displays the most recent transactions, falling back to an
/// empty state (`empty-transactions` from CSS) if none exist.
/// ============================================================

class RecentTransactions extends StatelessWidget {
  final List<TransactionModel> transactions;
  final VoidCallback? onViewAll;

  const RecentTransactions({
    super.key, 
    this.transactions = const [],
    this.onViewAll,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.recentTransactions,
                style: AppTextStyles.bodySemiBold.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
              GestureDetector(
                onTap: onViewAll,
                child: Text(
                  l10n.viewAll,
                  style: AppTextStyles.bodyXS.copyWith(
                    color: AppColors.accent,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),

        // List or Empty State
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.border),
          ),
          child: transactions.isEmpty ? _buildEmptyState(context) : _buildList(),
        ),
      ],
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            FontAwesomeIcons.folderOpen,
            color: AppColors.border,
            size: 48,
          ),
          const SizedBox(height: 8),
          Text(
            l10n.noData,
            style: AppTextStyles.bodySM.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildList() {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: transactions.length,
      separatorBuilder: (context, index) => const Divider(
        height: 1,
        color: AppColors.border,
      ),
      itemBuilder: (context, index) {
        final tx = transactions[index];
        final isPositive = tx.type == 'TRANSFER_IN' || tx.type == 'DEPOSIT';
        final icon = isPositive ? FontAwesomeIcons.arrowDown : FontAwesomeIcons.arrowUp;
        final iconColor = isPositive ? AppColors.success : AppColors.error;
        final amountPrefix = isPositive ? '+' : '-';

        return ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          leading: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Icon(icon, color: iconColor, size: 16),
          ),
          title: Text(
            tx.description,
            style: AppTextStyles.bodySM.copyWith(fontWeight: FontWeight.w600),
          ),
          subtitle: Text(
            '${tx.createdAt.year}-${tx.createdAt.month.toString().padLeft(2, '0')}-${tx.createdAt.day.toString().padLeft(2, '0')}',
            style: AppTextStyles.bodyXS.copyWith(color: AppColors.textLight),
          ),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '$amountPrefix${tx.amount.toStringAsFixed(2)}',
                style: AppTextStyles.bodySM.copyWith(
                  fontWeight: FontWeight.w700,
                  color: isPositive ? AppColors.success : AppColors.primary,
                  fontFamily: 'Inter',
                ),
              ),
              Text(
                tx.currency,
                style: AppTextStyles.bodyXS.copyWith(color: AppColors.textLight),
              ),
            ],
          ),
        );
      },
    );
  }
}
