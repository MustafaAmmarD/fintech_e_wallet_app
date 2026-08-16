import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../dashboard/logic/wallet_cubit.dart';
import '../../logic/transfer_cubit.dart';
import '../../logic/transfer_state.dart';

class ReceiveTab extends StatefulWidget {
  const ReceiveTab({super.key});

  @override
  State<ReceiveTab> createState() => _ReceiveTabState();
}

class _ReceiveTabState extends State<ReceiveTab> {
  final _transferNumberController = TextEditingController();
  final _processNumberController = TextEditingController();

  bool get _isFormValid =>
      _transferNumberController.text.isNotEmpty &&
      _processNumberController.text.isNotEmpty;

  @override
  void dispose() {
    _transferNumberController.dispose();
    _processNumberController.dispose();
    super.dispose();
  }

  void _onInputChanged(String _) {
    setState(() {}); // Trigger rebuild to update button state
  }

  void _onReceiveTap() {
    context.read<TransferCubit>().receiveTransfer(
          transferNumber: _transferNumberController.text.trim(),
          processNumber: _processNumberController.text.trim(),
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TransferCubit, TransferState>(
      listener: (context, state) {
        if (state is TransferClaimSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('تم استلام الحوالة بنجاح')),
          );
          // Refresh dashboard balances
          context.read<WalletCubit>().refreshDashboard();
          context.pop(); // Go back to dashboard
        } else if (state is TransferError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      },
      builder: (context, state) {
        final isLoading = state is TransferClaiming;
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppTextField(
                label: 'رقم الحوالة',
                controller: _transferNumberController,
                hint: 'أدخل هنا',
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.next,
                onChanged: _onInputChanged,
              ),
              const SizedBox(height: 24),
              AppTextField(
                label: 'رقم العملية',
                controller: _processNumberController,
                hint: 'أدخل هنا',
                keyboardType: TextInputType.text, // processNumber is a UUID
                textInputAction: TextInputAction.done,
                onChanged: _onInputChanged,
              ),
              const SizedBox(height: 32),
              AppButton(
                text: 'التالي',
                isLoading: isLoading,
                onPressed: _isFormValid && !isLoading ? _onReceiveTap : null,
              ),
            ],
          ),
        );
      },
    );
  }
}
