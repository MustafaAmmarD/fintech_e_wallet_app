import 'package:flutter/material.dart';

import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';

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

  @override
  Widget build(BuildContext context) {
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
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.done,
            onChanged: _onInputChanged,
          ),
          const SizedBox(height: 32),
          AppButton(
            text: 'التالي',
            onPressed: _isFormValid ? () {} : null,
          ),
        ],
      ),
    );
  }
}
