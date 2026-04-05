import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../data/kyc_models.dart';
import '../logic/kyc_cubit.dart';
import '../logic/kyc_state.dart';

class KycScreen extends StatefulWidget {
  const KycScreen({super.key});

  @override
  State<KycScreen> createState() => _KycScreenState();
}

class _KycScreenState extends State<KycScreen> {
  final ImagePicker _picker = ImagePicker();

  File? _idFront;
  File? _idBack;
  File? _selfie;

  Future<void> _pickImage(String type) async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        if (type == 'front') _idFront = File(image.path);
        if (type == 'back') _idBack = File(image.path);
        if (type == 'selfie') _selfie = File(image.path);
      });
    }
  }

  void _submitDocuments() {
    if (_idFront != null && _idBack != null && _selfie != null) {
      context.read<KycCubit>().uploadDocuments(
        idFrontPath: _idFront!.path,
        idBackPath: _idBack!.path,
        selfiePath: _selfie!.path,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<KycCubit, KycState>(
      listener: (context, state) {
        if (state is KycUploadSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('تم رفع المستندات بنجاح. جاري المراجعة...')),
          );
        } else if (state is KycError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.background,
          appBar: AppBar(
            title: const Text('التحقق من الهوية'),
            centerTitle: true,
            backgroundColor: AppColors.primary,
            leading: IconButton(
              icon: const Icon(FontAwesomeIcons.arrowRight, size: 20),
              onPressed: () => context.pop(),
            ),
          ),
          body: _buildBody(state),
        );
      },
    );
  }

  Widget _buildBody(KycState state) {
    if (state is KycInitial || state is KycStatusLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state is KycStatusLoaded) {
      final status = state.status.status;
      if (status == KycStatus.approved) {
        return _buildStatusView(
          icon: FontAwesomeIcons.circleCheck,
          color: AppColors.success,
          title: 'هويتك موثقة بنجاح',
          message: 'تم التحقق من حسابك ويمكنك الآن استخدام جميع خدمات المحفظة.',
        );
      } else if (status == KycStatus.pending) {
        return _buildStatusView(
          icon: FontAwesomeIcons.clock,
          color: AppColors.accent,
          title: 'حسابك قيد المراجعة',
          message: 'جاري مراجعة المستندات الخاصة بك من قبل فريق الدعم. سنقوم بإبلاغك فور الانتهاء.',
        );
      } else if (status == KycStatus.rejected || status == KycStatus.notUploaded) {
        return _buildUploadForm(state is KycUploadInProgress);
      }
    }

    if (state is KycUploadInProgress) {
      return _buildUploadForm(true);
    }

    // Default or Error fallback (still allow user to retry checking status or show form)
    return _buildUploadForm(false);
  }

  Widget _buildStatusView({
    required IconData icon,
    required Color color,
    required String title,
    required String message,
  }) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Icon(icon, size: 80, color: color),
          const SizedBox(height: 24),
          Text(title, textAlign: TextAlign.center, style: AppTextStyles.headingLG.copyWith(color: AppColors.primary)),
          const SizedBox(height: 12),
          Text(message, textAlign: TextAlign.center, style: AppTextStyles.bodyBase.copyWith(color: AppColors.textSecondary, height: 1.5)),
        ],
      ),
    );
  }

  Widget _buildUploadForm(bool isUploading) {
    final canSubmit = _idFront != null && _idBack != null && _selfie != null && !isUploading;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.blueLight,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(FontAwesomeIcons.circleInfo, color: AppColors.primary, size: 20),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'الرجاء إرفاق صور واضحة لبطاقة الهوية وصورة شخصية لتفعيل حسابك بالكامل.',
                    style: AppTextStyles.bodySM.copyWith(color: AppColors.primary),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          _buildImagePickerBox('front', 'صورة الهوية (الوجه الأمامي)', _idFront),
          const SizedBox(height: 16),
          _buildImagePickerBox('back', 'صورة الهوية (الوجه الخلفي)', _idBack),
          const SizedBox(height: 16),
          _buildImagePickerBox('selfie', 'صورة شخصية (سيلفي)', _selfie),
          const SizedBox(height: 32),

          AppButton(
            text: isUploading ? 'جاري الرفع...' : 'إرسال للمراجعة',
            onPressed: canSubmit ? _submitDocuments : null,
          ),
        ],
      ),
    );
  }

  Widget _buildImagePickerBox(String type, String title, File? file) {
    return GestureDetector(
      onTap: () => _pickImage(type),
      child: Container(
        height: 120,
        decoration: BoxDecoration(
          color: AppColors.white,
          border: Border.all(color: file != null ? AppColors.success : AppColors.border, width: 2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: file != null
            ? Stack(
                fit: StackFit.expand,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.file(file, fit: BoxFit.cover),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.4),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  const Center(child: Icon(FontAwesomeIcons.circleCheck, color: Colors.white, size: 32)),
                ],
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(FontAwesomeIcons.cloudArrowUp, color: AppColors.textSecondary, size: 32),
                  const SizedBox(height: 8),
                  Text(title, style: AppTextStyles.bodySM.copyWith(color: AppColors.textPrimary)),
                ],
              ),
      ),
    );
  }
}
