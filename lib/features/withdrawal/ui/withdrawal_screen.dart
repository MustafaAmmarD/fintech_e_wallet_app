import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/di/injection.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../dashboard/data/models/wallet_model.dart';
import '../data/withdrawal_request_model.dart';
import '../logic/withdrawal_cubit.dart';
import '../logic/withdrawal_state.dart';
import 'package:intl/intl.dart';
import '../../../core/widgets/app_shimmer.dart';
import '../../../core/widgets/app_empty_state.dart';

class WithdrawalScreen extends StatelessWidget {
  const WithdrawalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<WithdrawalCubit>()..loadWithdrawalData(),
      child: const _WithdrawalView(),
    );
  }
}

class _WithdrawalView extends StatefulWidget {
  const _WithdrawalView();

  @override
  State<_WithdrawalView> createState() => _WithdrawalViewState();
}

class _WithdrawalViewState extends State<_WithdrawalView> {
  final _amountController = TextEditingController();
  WalletModel? _selectedWallet;

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  void _submitWithdrawalRequest(BuildContext context) {
    if (_selectedWallet == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('الرجاء اختيار المحفظة')),
      );
      return;
    }

    final amountStr = _amountController.text.trim();
    if (amountStr.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('الرجاء إدخال المبلغ')),
      );
      return;
    }

    final amount = double.tryParse(amountStr);
    if (amount == null || amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('الرجاء إدخال مبلغ صحيح')),
      );
      return;
    }

    if (amount > _selectedWallet!.balance) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('الرصيد غير كافٍ')),
      );
      return;
    }

    context.read<WithdrawalCubit>().requestWithdrawal(
          walletId: _selectedWallet!.id,
          amount: amount,
          currency: _selectedWallet!.currency,
        );

    _amountController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundSecondary,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: Text(
          'سحب نقدي',
          style: AppTextStyles.headingLG.copyWith(color: AppColors.white),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: AppColors.white),
      ),
      body: BlocConsumer<WithdrawalCubit, WithdrawalState>(
        listener: (context, state) {
          if (state is WithdrawalActionSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: AppColors.success),
            );
          } else if (state is WithdrawalActionError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error), backgroundColor: AppColors.error),
            );
          } else if (state is WithdrawalError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: AppColors.error),
            );
          }
        },
        builder: (context, state) {
          if (state is WithdrawalLoading) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: AppShimmer(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const AppShimmerBox(width: double.infinity, height: 300),
                    const SizedBox(height: 24),
                    const AppShimmerBox(width: 150, height: 24),
                    const SizedBox(height: 8),
                    const AppShimmerBox(width: double.infinity, height: 80),
                    const SizedBox(height: 8),
                    const AppShimmerBox(width: double.infinity, height: 80),
                  ],
                ),
              ),
            );
          }

          if (state is WithdrawalLoaded) {
            if (_selectedWallet == null && state.wallets.isNotEmpty) {
              _selectedWallet = state.wallets.first;
            } else if (_selectedWallet != null && state.wallets.isNotEmpty) {
              try {
                _selectedWallet = state.wallets.firstWhere((w) => w.id == _selectedWallet!.id);
              } catch (_) {
                _selectedWallet = state.wallets.first;
              }
            }

            final isLoading = state is WithdrawalActionLoading;

            return RefreshIndicator(
              onRefresh: () => context.read<WithdrawalCubit>().loadWithdrawalData(),
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // --- New Request Form ---
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('طلب سحب جديد', style: AppTextStyles.headingMD),
                          const SizedBox(height: 16),
                          Text('اختر المحفظة', style: AppTextStyles.bodySM),
                          const SizedBox(height: 8),
                          DropdownButtonFormField<WalletModel>(
                            value: _selectedWallet,
                            decoration: InputDecoration(
                              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: const BorderSide(color: AppColors.border),
                              ),
                            ),
                            items: state.wallets.map((wallet) {
                              return DropdownMenuItem(
                                value: wallet,
                                child: Text('${wallet.currency} - الرصيد: ${wallet.balance}'),
                              );
                            }).toList(),
                            onChanged: (val) {
                              setState(() {
                                _selectedWallet = val;
                              });
                            },
                          ),
                          const SizedBox(height: 16),
                          AppTextField(
                            controller: _amountController,
                            label: 'المبلغ',
                            keyboardType: const TextInputType.numberWithOptions(decimal: true),
                            prefixIcon: Icons.attach_money,
                          ),
                          const SizedBox(height: 24),
                          AppButton(
                            text: 'إنشاء رمز سحب',
                            isLoading: isLoading,
                            onPressed: () => _submitWithdrawalRequest(context),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // --- Active Requests ---
                    if (state.activeRequests.isNotEmpty) ...[
                      Text('رموز السحب الفعالة', style: AppTextStyles.headingMD),
                      const SizedBox(height: 8),
                      ...state.activeRequests.map((req) => _buildActiveRequestCard(context, req, isLoading)),
                      const SizedBox(height: 24),
                    ],

                    // --- Past Requests ---
                    if (state.pastRequests.isNotEmpty) ...[
                      Text('سجل السحوبات', style: AppTextStyles.headingMD),
                      const SizedBox(height: 8),
                      ...state.pastRequests.map((req) => _buildPastRequestCard(req)),
                    ] else if (state.activeRequests.isEmpty) ...[
                      const AppEmptyState(
                        icon: Icons.money_off,
                        title: 'لا يوجد سجل سحوبات',
                        subtitle: 'لم تقم بأي عمليات سحب نقدي بعد',
                      ),
                    ],
                  ],
                ),
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildActiveRequestCard(BuildContext context, WithdrawalRequestModel request, bool isLoading) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.accentBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.accent, width: 2),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('المبلغ:', style: AppTextStyles.bodySM),
              Text(
                '${request.amount} ${request.currency}',
                style: AppTextStyles.headingMD.copyWith(color: AppColors.primary),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 16),
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppColors.border, style: BorderStyle.solid),
            ),
            child: Column(
              children: [
                Text('رمز السحب:', style: AppTextStyles.bodyXS.copyWith(color: AppColors.textLight)),
                const SizedBox(height: 4),
                Text(
                  request.withdrawalCode,
                  style: AppTextStyles.headingLG.copyWith(letterSpacing: 8, color: AppColors.accent),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'أعطِ هذا الرمز للوكيل. تنتهي صلاحيته في: ${DateFormat('hh:mm a').format(request.expiresAt)}',
            style: AppTextStyles.bodyXS.copyWith(color: AppColors.textSecondary),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          TextButton(
            onPressed: isLoading ? null : () => context.read<WithdrawalCubit>().cancelWithdrawal(request.id),
            child: Text('إلغاء الطلب', style: AppTextStyles.bodySM.copyWith(color: AppColors.error)),
          ),
        ],
      ),
    );
  }

  Widget _buildPastRequestCard(WithdrawalRequestModel request) {
    final isRedeemed = request.status == WithdrawalRequestStatus.redeemed;
    
    Color statusColor;
    String statusText;
    
    switch (request.status) {
      case WithdrawalRequestStatus.redeemed:
        statusColor = AppColors.success;
        statusText = 'مكتمل';
        break;
      case WithdrawalRequestStatus.cancelled:
        statusColor = AppColors.textLight;
        statusText = 'ملغى';
        break;
      case WithdrawalRequestStatus.expired:
        statusColor = AppColors.error;
        statusText = 'منتهي الصلاحية';
        break;
      default:
        statusColor = AppColors.textSecondary;
        statusText = request.status.name;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${request.amount} ${request.currency}',
                style: AppTextStyles.bodySemiBold.copyWith(
                  color: isRedeemed ? AppColors.primary : AppColors.textSecondary,
                  decoration: isRedeemed ? null : TextDecoration.lineThrough,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                DateFormat('yyyy/MM/dd HH:mm').format(request.createdAt),
                style: AppTextStyles.bodyXS.copyWith(color: AppColors.textLight),
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              statusText,
              style: AppTextStyles.bodyXS.copyWith(color: statusColor, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
