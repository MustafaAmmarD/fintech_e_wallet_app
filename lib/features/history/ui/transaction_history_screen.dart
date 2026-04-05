import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/l10n/generated/app_localizations.dart';
import '../logic/history_cubit.dart';
import '../logic/history_state.dart';

class TransactionHistoryScreen extends StatefulWidget {
  const TransactionHistoryScreen({super.key});

  @override
  State<TransactionHistoryScreen> createState() => _TransactionHistoryScreenState();
}

class _TransactionHistoryScreenState extends State<TransactionHistoryScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
      context.read<HistoryCubit>().loadMore();
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.transactionHistory),
        centerTitle: true,
        backgroundColor: AppColors.primary,
        leading: IconButton(
          icon: const Icon(FontAwesomeIcons.arrowRight, size: 20),
          onPressed: () => context.pop(),
        ),
      ),
      body: Column(
        children: [
          _FilterTabs(),
          Expanded(
            child: BlocBuilder<HistoryCubit, HistoryState>(
              builder: (context, state) {
                if (state is HistoryInitial || state is HistoryLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is HistoryError) {
                  return Center(child: Text(state.message, style: AppTextStyles.bodySM));
                } else if (state is HistoryLoaded) {
                  final list = state.transactions;
                  
                  if (list.isEmpty) {
                    return Center(
                      child: Text(AppLocalizations.of(context)!.noTransactionsFound, style: AppTextStyles.bodySM),
                    );
                  }

                  return ListView.separated(
                    controller: _scrollController,
                    padding: const EdgeInsets.all(16),
                    itemCount: state.hasReachedMax ? list.length : list.length + 1,
                    separatorBuilder: (_, __) => const Divider(color: AppColors.border),
                    itemBuilder: (context, index) {
                      if (index >= list.length) {
                        return const Padding(
                          padding: EdgeInsets.symmetric(vertical: 16),
                          child: Center(child: SizedBox(width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 2))),
                        );
                      }
                      
                      final tx = list[index];
                      // Use entryType logic. In our model, 'type' now contains 'DEBIT' or 'CREDIT' or others like 'TRANSFER_IN'/'TRANSFER_OUT'
                      final isPositive = tx.type == 'CREDIT' || tx.type == 'TRANSFER_IN' || tx.type == 'DEPOSIT';
                      final icon = isPositive ? FontAwesomeIcons.arrowDown : FontAwesomeIcons.arrowUp;
                      final iconColor = isPositive ? AppColors.success : AppColors.error;
                      final prefix = isPositive ? '+' : '-';

                      return ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: iconColor.withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          alignment: Alignment.center,
                          child: Icon(icon, color: iconColor, size: 16),
                        ),
                        title: Text(tx.description, style: AppTextStyles.bodySMSemiBold),
                        subtitle: Text(
                          '${tx.createdAt.year}-${tx.createdAt.month.toString().padLeft(2, '0')}-${tx.createdAt.day.toString().padLeft(2, '0')} · ${tx.createdAt.hour.toString().padLeft(2, '0')}:${tx.createdAt.minute.toString().padLeft(2, '0')}',
                          style: AppTextStyles.bodyXS.copyWith(color: AppColors.textLight),
                        ),
                        trailing: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              '$prefix${tx.amount.toStringAsFixed(2)}',
                              style: AppTextStyles.bodySMSemiBold.copyWith(
                                color: isPositive ? AppColors.success : AppColors.primary,
                                fontFamily: 'Inter',
                              ),
                            ),
                            Text(
                              tx.currency,
                              style: AppTextStyles.bodyXS.copyWith(color: AppColors.textSecondary),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterTabs extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    
    final tabs = [
      {'label': l10n.all, 'value': null},
      {'label': l10n.debit, 'value': 'DEBIT'},
      {'label': l10n.credit, 'value': 'CREDIT'},
    ];

    return Container(
      color: AppColors.white,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: BlocBuilder<HistoryCubit, HistoryState>(
          builder: (context, state) {
            String? selectedVal;
            if (state is HistoryLoaded) {
              selectedVal = state.filterType;
            }

            return Row(
              children: tabs.map((tab) {
                final isSelected = tab['value'] == selectedVal;
                return Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: InkWell(
                    onTap: () {
                      context.read<HistoryCubit>().filterByType(tab['value']);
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
                        tab['label'] as String,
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
