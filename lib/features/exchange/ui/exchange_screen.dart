import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../dashboard/logic/wallet_cubit.dart';
import '../../dashboard/logic/wallet_state.dart';
import '../data/exchange_models.dart';
import '../logic/exchange_cubit.dart';
import '../logic/exchange_state.dart';
import 'widgets/currency_selector_section.dart';
import 'widgets/exchange_rate_card.dart';
import 'exchange_preview_screen.dart';
import 'exchange_result_screen.dart';

class ExchangeScreen extends StatefulWidget {
  const ExchangeScreen({super.key});

  @override
  State<ExchangeScreen> createState() => _ExchangeScreenState();
}

class _ExchangeScreenState extends State<ExchangeScreen> {
  final _amountController = TextEditingController();

  String _fromCurrency = 'SAR';
  String _toCurrency = 'YER';

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  void _onSwap() {
    setState(() {
      final temp = _fromCurrency;
      _fromCurrency = _toCurrency;
      _toCurrency = temp;
    });
  }

  void _onRequestQuote() {
    final amountText = _amountController.text.trim();
    if (amountText.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('الرجاء إدخال المبلغ')),
      );
      return;
    }

    final amount = double.tryParse(amountText);
    if (amount == null || amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('الرجاء إدخال مبلغ صحيح')),
      );
      return;
    }

    context.read<ExchangeCubit>().requestQuote(
      fromCurrency: _fromCurrency,
      toCurrency: _toCurrency,
      amount: amount,
    );
  }

  ExchangeRateModel? _findMatchingRate(List<ExchangeRateModel> rates) {
    try {
      return rates.firstWhere(
        (r) => r.fromCurrency == _fromCurrency && r.toCurrency == _toCurrency,
      );
    } catch (_) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ExchangeCubit, ExchangeState>(
      listener: (context, state) {
        if (state is ExchangeQuoteLoaded) {
          Navigator.of(context).push(MaterialPageRoute(
            builder: (_) => BlocProvider.value(
              value: context.read<ExchangeCubit>(),
              child: ExchangePreviewScreen(quote: state.quote),
            ),
          ));
        } else if (state is ExchangeSuccess) {
          Navigator.of(context).pushReplacement(MaterialPageRoute(
            builder: (_) => ExchangeResultScreen(result: state.result),
          ));
        } else if (state is ExchangeError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          title: const Text('مصارفة'),
          centerTitle: true,
          backgroundColor: AppColors.primary,
          leading: IconButton(
            icon: const Icon(FontAwesomeIcons.arrowRight, size: 20),
            onPressed: () => context.pop(),
          ),
        ),
        body: BlocBuilder<ExchangeCubit, ExchangeState>(
          builder: (context, state) {
            final isLoadingRates = state is ExchangeRatesLoading;
            final isRequestingQuote = state is ExchangeQuoteLoading;

            List<ExchangeRateModel> currentRates = [];
            if (state is ExchangeRatesLoaded) {
              currentRates = state.rates;
            } else if (state is ExchangeQuoteLoaded) {
              currentRates = []; // Or keep them cached in Cubit logic, but null works.
            }

            final matchingRate = _findMatchingRate(currentRates);

            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  
                  // ── Currency Selector ────────────────────────────────────
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Text(
                      'اختر العملة',
                      style: AppTextStyles.bodySM.copyWith(fontWeight: FontWeight.w700, color: AppColors.primary),
                    ),
                  ),
                  CurrencySelectorSection(
                    fromCurrency: _fromCurrency,
                    toCurrency: _toCurrency,
                    onFromChanged: (val) => setState(() => _fromCurrency = val),
                    onToChanged: (val) => setState(() => _toCurrency = val),
                    onSwap: _onSwap,
                  ),

                  // ── Exchange Amount ──────────────────────────────────────
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'مبلغ العملية (${CurrencySelectorSection.currencyDisplayNames[_fromCurrency] ?? _fromCurrency})',
                      style: AppTextStyles.bodySM.copyWith(fontWeight: FontWeight.w600, color: AppColors.primary),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: AppTextField(
                      controller: _amountController,
                      hint: 'أدخل المبلغ',
                      keyboardType: TextInputType.number,
                      textDirection: TextDirection.ltr,
                      onChanged: (val) => setState(() {}),
                    ),
                  ),
                  
                  // ── Balance Info ─────────────────────────────────────────
                  Padding(
                    padding: const EdgeInsets.only(left: 16, right: 16, top: 8, bottom: 16),
                    child: BlocBuilder<WalletCubit, WalletState>(
                      builder: (context, walletState) {
                        String balanceText = '...';
                        if (walletState is DashboardLoaded) {
                          final wallet = walletState.wallets.firstWhere(
                            (w) => w.currency == _fromCurrency,
                            orElse: () => walletState.wallets.first,
                          );
                          balanceText = '${wallet.balance.toStringAsFixed(2)} ${wallet.currency}';
                        }
                        
                        return Row(
                          children: [
                            const Icon(FontAwesomeIcons.wallet, size: 14, color: AppColors.textSecondary),
                            const SizedBox(width: 6),
                            const Text('رصيدي', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                            const SizedBox(width: 6),
                            Text(
                              balanceText,
                              style: AppTextStyles.bodyXS.copyWith(fontWeight: FontWeight.w700, color: AppColors.primary),
                            ),
                          ],
                        );
                      },
                    ),
                  ),

                  // ── Exchange Rate ────────────────────────────────────────
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Text(
                      'سعر الصرف المتاح',
                      style: AppTextStyles.bodySM.copyWith(fontWeight: FontWeight.w700, color: AppColors.primary),
                    ),
                  ),
                  
                  if (isLoadingRates)
                    const Padding(
                      padding: EdgeInsets.all(32),
                      child: Center(child: CircularProgressIndicator()),
                    )
                  else if (currentRates.isNotEmpty && matchingRate != null)
                    ExchangeRateCard(
                      providerName: matchingRate.providerName,
                      rateValue: '1 ${_fromCurrency} = ${matchingRate.rate} ${_toCurrency}',
                      isSelected: true,
                    )
                  else if (currentRates.isNotEmpty && matchingRate == null)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: Text(
                        'لا يوجد سعر صرف متاح بين العملتين المحددة.',
                        style: AppTextStyles.bodySM.copyWith(color: AppColors.error),
                      ),
                    ),
                  
                  const SizedBox(height: 16),
                  
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: AppButton(
                      text: isRequestingQuote ? 'جاري المعاينة...' : 'التالي',
                      onPressed: (_amountController.text.isNotEmpty && matchingRate != null && !isRequestingQuote) 
                          ? _onRequestQuote 
                          : null,
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
