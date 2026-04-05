import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';

import '../../../../../core/di/injection.dart';
import '../../../../../core/storage/secure_storage_service.dart';

class DrawerHeaderSection extends StatefulWidget {
  const DrawerHeaderSection({super.key});

  @override
  State<DrawerHeaderSection> createState() => _DrawerHeaderSectionState();
}

class _DrawerHeaderSectionState extends State<DrawerHeaderSection> {
  String _userName = 'مستخدم ضيف';
  String _userPhone = '...';

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final storage = getIt<SecureStorageService>();
    final name = await storage.getUserName();
    final phone = await storage.getUserPhone();
    if (mounted) {
      setState(() {
        _userName = name ?? 'مستخدم ضيف';
        _userPhone = phone ?? '...';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.primary,
      padding: const EdgeInsets.fromLTRB(16, 40, 16, 16),
      child: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            // Close Button (Top Left)
            Positioned(
              top: 0,
              left: 0,
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(
                  FontAwesomeIcons.xmark,
                  color: Colors.white70,
                  size: 20,
                ),
              ),
            ),

            // Content
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Avatar
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: AppColors.backgroundSecondary,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.white.withOpacity(0.3),
                      width: 2,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: const Icon(
                    FontAwesomeIcons.user,
                    color: AppColors.textSecondary,
                    size: 28,
                  ),
                ),
                const SizedBox(height: 12),

                // Name
                Text(
                  _userName,
                  style: AppTextStyles.headingMD.copyWith(
                    color: AppColors.accent,
                  ),
                ),

                // Phone
                const SizedBox(height: 2),
                Text(
                  _userPhone,
                  style: AppTextStyles.bodySM.copyWith(
                    color: Colors.white70,
                  ),
                ),

                // Verified Badge
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.success.withOpacity(0.2),
                    border: Border.all(color: AppColors.success),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        FontAwesomeIcons.circleCheck,
                        color: AppColors.success,
                        size: 14,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'حساب مفعّل',
                        style: AppTextStyles.bodyXSSemiBold.copyWith(
                          color: AppColors.success,
                        ),
                      ),
                    ],
                  ),
                ),

                // Alt Account Container
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'رقم الحساب البديل',
                        style: AppTextStyles.bodyXS.copyWith(
                          color: Colors.white60,
                        ),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '192967789',
                            style: AppTextStyles.bodySM.copyWith(
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(width: 6),
                          GestureDetector(
                            onTap: () {
                              // Copy to clipboard
                            },
                            child: const Icon(
                              FontAwesomeIcons.copy,
                              color: Colors.white,
                              size: 14,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
