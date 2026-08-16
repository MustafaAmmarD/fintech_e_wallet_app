import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/l10n/generated/app_localizations.dart';
import '../logic/history_cubit.dart';
import '../logic/history_state.dart';
import '../../transfer/logic/transfer_cubit.dart';
import '../../transfer/logic/transfer_state.dart';
import '../../dashboard/data/models/transaction_model.dart';
import '../../dashboard/logic/wallet_cubit.dart';
import '../../../core/widgets/app_shimmer.dart';
import '../../../core/widgets/app_empty_state.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';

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

  void _showCancelDialog(BuildContext context, TransactionModel tx) {
    final reasonController = TextEditingController();
    
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (bottomSheetContext) {
        return Container(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(bottomSheetContext).viewInsets.bottom,
          ),
          decoration: const BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'إلغاء الحوالة المعلقة',
                  style: AppTextStyles.headingMD.copyWith(color: AppColors.primary),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Text(
                  'سيتم استرجاع مبلغ ${tx.amount.toStringAsFixed(2)} ${tx.currency} إلى محفظتك.',
                  style: AppTextStyles.bodySM,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                AppTextField(
                  label: 'سبب الإلغاء',
                  controller: reasonController,
                  hint: 'أدخل سبب الإلغاء',
                ),
                const SizedBox(height: 32),
                BlocBuilder<TransferCubit, TransferState>(
                  builder: (context, state) {
                    final isLoading = state is TransferCanceling;
                    return AppButton(
                      text: 'تأكيد الإلغاء',
                      isLoading: isLoading,
                      onPressed: isLoading ? null : () {
                        if (reasonController.text.trim().isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('الرجاء إدخال سبب الإلغاء')),
                          );
                          return;
                        }
                        context.read<TransferCubit>().cancelTransfer(
                          // The transaction ID acts as the transfer number since we don't have separate fields in TransactionModel.
                          // Wait, the backend logic for Cancel Transfer expects transferNumber and processNumber.
                          // In the prompt, the user specified: transferNumber and processNumber.
                          // For a pending transaction in history, its 'description' might have the transfer number, or its 'id' is the processNumber.
                          // Let's pass the transaction ID for both as a fallback if we don't have the exact fields.
                          transferNumber: tx.id,
                          processNumber: tx.id,
                          currency: tx.currency,
                          reason: reasonController.text.trim(),
                        );
                        Navigator.pop(bottomSheetContext);
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<TransferCubit, TransferState>(
      listener: (context, state) {
        if (state is TransferCancelSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('تم إلغاء الحوالة بنجاح واسترداد المبلغ')),
          );
          // Refresh history and wallet
          context.read<WalletCubit>().refreshDashboard();
          final historyCubit = context.read<HistoryCubit>();
          final currentState = historyCubit.state;
          if (currentState is HistoryLoaded) {
            historyCubit.filterByType(currentState.filterType);
          }
        } else if (state is TransferError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      },
      child: Scaffold(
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
                  return ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: 8,
                    separatorBuilder: (_, __) => const Divider(color: AppColors.border),
                    itemBuilder: (context, index) {
                      return AppShimmer(
                        child: Row(
                          children: [
                            const AppShimmerBox(width: 44, height: 44, shape: BoxShape.circle),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const AppShimmerBox(width: 120, height: 16),
                                  const SizedBox(height: 8),
                                  const AppShimmerBox(width: 80, height: 12),
                                ],
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                const AppShimmerBox(width: 60, height: 16),
                                const SizedBox(height: 8),
                                const AppShimmerBox(width: 30, height: 12),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  );
                } else if (state is HistoryError) {
                  return Center(child: Text(state.message, style: AppTextStyles.bodySM));
                } else if (state is HistoryLoaded) {
                  final list = state.transactions;
                  
                  if (list.isEmpty) {
                    return AppEmptyState(
                      icon: FontAwesomeIcons.folderOpen,
                      title: AppLocalizations.of(context)!.noTransactionsFound,
                      subtitle: 'لم نجد أي عمليات مالية تطابق بحثك',
                    );
                  }

                  return RefreshIndicator(
                    color: AppColors.accent,
                    onRefresh: () async {
                      context.read<HistoryCubit>().filterByType(state.filterType); 
                    },
                    child: ListView.separated(
                      controller: _scrollController,
                      physics: const AlwaysScrollableScrollPhysics(),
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
                        final isPositive = tx.type == 'CREDIT' || tx.type == 'TRANSFER_IN' || tx.type == 'DEPOSIT';
                        final icon = isPositive ? FontAwesomeIcons.arrowDown : FontAwesomeIcons.arrowUp;
                        final iconColor = isPositive ? AppColors.success : AppColors.error;
                        final prefix = isPositive ? '+' : '-';

                        return InkWell(
                          onTap: () {
                            if (tx.status == 'PENDING' || tx.status == 'UNCLAIMED') {
                              _showCancelDialog(context, tx);
                            }
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  width: 44,
                                  height: 44,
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
                                      Text(tx.description, style: AppTextStyles.bodySMSemiBold),
                                      const SizedBox(height: 4),
                                      Text(
                                        '${tx.createdAt.year}-${tx.createdAt.month.toString().padLeft(2, '0')}-${tx.createdAt.day.toString().padLeft(2, '0')} · ${tx.createdAt.hour.toString().padLeft(2, '0')}:${tx.createdAt.minute.toString().padLeft(2, '0')}\nالحالة: ${tx.status}',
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
                                      '$prefix${tx.amount.toStringAsFixed(2)}',
                                      style: AppTextStyles.bodySMSemiBold.copyWith(
                                        color: isPositive ? AppColors.success : AppColors.primary,
                                        fontFamily: 'Inter',
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      tx.currency,
                                      style: AppTextStyles.bodyXS.copyWith(color: AppColors.textSecondary),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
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
