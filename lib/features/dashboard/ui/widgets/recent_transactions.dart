import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/widgets/app_empty_state.dart';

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
    return AppEmptyState(
      icon: FontAwesomeIcons.folderOpen,
      title: l10n.noData,
      subtitle: 'لم تقم بأي عمليات مالية حتى الآن',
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

        return InkWell(
          onTap: () {
            // Add navigation to transaction detail if needed
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: iconColor.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Icon(icon, color: iconColor, size: 16),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        tx.description,
                        style: AppTextStyles.bodySM.copyWith(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${tx.createdAt.year}-${tx.createdAt.month.toString().padLeft(2, '0')}-${tx.createdAt.day.toString().padLeft(2, '0')}',
                        style: AppTextStyles.bodyXS.copyWith(color: AppColors.textLight),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Column(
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
                    const SizedBox(height: 4),
                    Text(
                      tx.currency,
                      style: AppTextStyles.bodyXS.copyWith(color: AppColors.textLight),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
