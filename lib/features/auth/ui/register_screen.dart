import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../logic/auth_cubit.dart';
import '../logic/auth_state.dart';
import 'widgets/register_step1_form.dart';
import 'widgets/register_step2_form.dart';
import 'widgets/register_step3_form.dart';
import 'widgets/register_stepper_header.dart';

/// 3-Step registration wizard:
/// Step 1: البيانات — Names, Phone, Gender, Terms
/// Step 2: التفعيل — Email, KYC info
/// Step 3: الرمز السري — Password setup
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  int _currentStep = 1;

  // ── Step 1 ──
  final _step1FormKey = GlobalKey<FormState>();
  final _firstNameCtrl = TextEditingController();
  final _secondNameCtrl = TextEditingController();
  final _thirdNameCtrl = TextEditingController();
  final _lastNameCtrl = TextEditingController();
  final _engFirstNameCtrl = TextEditingController();
  final _engSecondNameCtrl = TextEditingController();
  final _engThirdNameCtrl = TextEditingController();
  final _engLastNameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  String _selectedGender = 'male';
  bool _agreedToTerms = true;

  // ── Step 2 ──
  final _step2FormKey = GlobalKey<FormState>();
  final _idNumberCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _dobCtrl = TextEditingController();
  String _maritalStatus = 'single';

  File? _idFrontImage;
  File? _idBackImage;
  File? _selfieImage;

  final _imagePicker = ImagePicker();

  Future<void> _pickImage(ImageSource source, void Function(File) onPicked) async {
    final picked = await _imagePicker.pickImage(source: source, imageQuality: 70);
    if (picked != null) {
      setState(() => onPicked(File(picked.path)));
    }
  }

  // ── Step 3 ──
  final _step3FormKey = GlobalKey<FormState>();
  final _passwordCtrl = TextEditingController();
  final _confirmPasswordCtrl = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    for (final c in [
      _firstNameCtrl, _secondNameCtrl, _thirdNameCtrl, _lastNameCtrl,
      _engFirstNameCtrl, _engSecondNameCtrl, _engThirdNameCtrl, _engLastNameCtrl,
      _phoneCtrl, _idNumberCtrl, _emailCtrl, _dobCtrl, _passwordCtrl, _confirmPasswordCtrl,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  // ── Navigation ──────────────────────────────────────
  void _nextStep() {
    if (_currentStep == 1) {
      if (!_step1FormKey.currentState!.validate()) return;
      if (!_agreedToTerms) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('يجب الموافقة على الشروط والأحكام للاستمرار.'),
            backgroundColor: AppColors.error,
          ),
        );
        return;
      }
      setState(() => _currentStep = 2);
    } else if (_currentStep == 2) {
      if (!_step2FormKey.currentState!.validate()) return;
      setState(() => _currentStep = 3);
    } else if (_currentStep == 3) {
      if (!_step3FormKey.currentState!.validate()) return;
      _submitRegistration();
    }
  }

  void _previousStep() {
    if (_currentStep > 1) {
      setState(() => _currentStep--);
    } else {
      context.pop();
    }
  }

  void _submitRegistration() {
    final fullName =
        '${_firstNameCtrl.text.trim()} '
        '${_secondNameCtrl.text.trim()} '
        '${_thirdNameCtrl.text.trim()} '
        '${_lastNameCtrl.text.trim()}';

    final englishFullName =
        '${_engFirstNameCtrl.text.trim()} '
        '${_engSecondNameCtrl.text.trim()} '
        '${_engThirdNameCtrl.text.trim()} '
        '${_engLastNameCtrl.text.trim()}'.trim();

    context.read<AuthCubit>().register(
          phoneNumber: _phoneCtrl.text.trim(),
          password: _passwordCtrl.text,
          fullName: fullName,
          email: _emailCtrl.text.trim().isEmpty ? null : _emailCtrl.text.trim(),
          englishFullName: englishFullName.isEmpty ? null : englishFullName,
          gender: _selectedGender,
          dateOfBirth: _dobCtrl.text.trim().isEmpty ? null : _dobCtrl.text.trim(),
          idNumber: _idNumberCtrl.text.trim().isEmpty ? null : _idNumberCtrl.text.trim(),
          maritalStatus: _maritalStatus,
          idFrontPath: _idFrontImage?.path,
          idBackPath: _idBackImage?.path,
          selfiePath: _selfieImage?.path,
        );
  }

  // ── Build ───────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is RegisterSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('تم إنشاء الحساب بنجاح. يرجى تسجيل الدخول.'),
              backgroundColor: AppColors.success,
            ),
          );
          context.go(AppRouter.login);
        } else if (state is RegisterFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message), backgroundColor: AppColors.error),
          );
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: AppColors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColors.primary),
            onPressed: _previousStep,
          ),
          title: Text(
            'طلب إنشاء حساب',
            style: AppTextStyles.headingMD.copyWith(color: AppColors.primary),
          ),
          centerTitle: true,
        ),
        body: Column(
          children: [
            RegisterStepperHeader(currentStep: _currentStep),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: _buildCurrentStep(),
              ),
            ),
            _buildBottomBar(),
          ],
        ),
      ),
    );
  }

  Widget _buildCurrentStep() {
    switch (_currentStep) {
      case 1:
        return RegisterStep1Form(
          formKey: _step1FormKey,
          firstNameController: _firstNameCtrl,
          secondNameController: _secondNameCtrl,
          thirdNameController: _thirdNameCtrl,
          lastNameController: _lastNameCtrl,
          engFirstNameController: _engFirstNameCtrl,
          engSecondNameController: _engSecondNameCtrl,
          engThirdNameController: _engThirdNameCtrl,
          engLastNameController: _engLastNameCtrl,
          phoneController: _phoneCtrl,
          selectedGender: _selectedGender,
          agreedToTerms: _agreedToTerms,
          onGenderChanged: (v) => setState(() => _selectedGender = v),
          onTermsChanged: (v) => setState(() => _agreedToTerms = v),
        );
      case 2:
        return RegisterStep2Form(
          formKey: _step2FormKey,
          idNumberController: _idNumberCtrl,
          emailController: _emailCtrl,
          dobController: _dobCtrl,
          maritalStatus: _maritalStatus,
          idFrontImage: _idFrontImage,
          idBackImage: _idBackImage,
          selfieImage: _selfieImage,
          onMaritalStatusChanged: (v) => setState(() => _maritalStatus = v),
          onPickIdFront: () => _pickImage(ImageSource.gallery, (f) => _idFrontImage = f),
          onPickIdBack: () => _pickImage(ImageSource.gallery, (f) => _idBackImage = f),
          onPickSelfie: () => _pickImage(ImageSource.camera, (f) => _selfieImage = f),
        );
      case 3:
        return RegisterStep3Form(
          formKey: _step3FormKey,
          passwordController: _passwordCtrl,
          confirmPasswordController: _confirmPasswordCtrl,
          obscurePassword: _obscurePassword,
          obscureConfirmPassword: _obscureConfirmPassword,
          onTogglePassword: () => setState(() => _obscurePassword = !_obscurePassword),
          onToggleConfirmPassword: () => setState(() => _obscureConfirmPassword = !_obscureConfirmPassword),
        );
      default:
        return const SizedBox();
    }
  }

  Widget _buildBottomBar() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withAlpha(10),
            blurRadius: 10,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: BlocBuilder<AuthCubit, AuthState>(
        builder: (context, state) {
          final isLastStep = _currentStep == 3;
          return AppButton(
            text: isLastStep ? 'إنشاء حساب' : 'التالي',
            isLoading: state is RegisterLoading,
            icon: isLastStep ? Icons.check : Icons.arrow_back,
            onPressed: _nextStep,
          );
        },
      ),
    );
  }
}
