import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// ============================================================
/// HomeAppBar — Top Navigation Bar of the Dashboard
/// ============================================================
/// Displays a white app bar with border, center logo, 
/// right icons (Menu, Bell) and left icons (QR, User).
/// Matches `index.html` -> `#screen-home` -> `.home-header`.
/// ============================================================

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback onMenuTap;
  final VoidCallback onNotificationTap;
  final VoidCallback onUserTap;
  final int unreadNotifications;

  const HomeAppBar({
    super.key,
    required this.onMenuTap,
    required this.onNotificationTap,
    required this.onUserTap,
    this.unreadNotifications = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(
          bottom: BorderSide(color: AppColors.border, width: 1),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SizedBox(
            height: 56, // var(--header-height)
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Center: Logo Text
                RichText(
                  text: TextSpan(
                    style: AppTextStyles.headingLG.copyWith(
                      fontWeight: FontWeight.w800,
                      color: AppColors.accent,
                    ),
                    children: const [
                      TextSpan(text: 'محفظ'),
                      TextSpan(
                        text: 'تي',
                        style: TextStyle(color: AppColors.primary),
                      ),
                    ],
                  ),
                ),
                
                // Left & Right sides
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Right Side (RTL) / Left Side (LTR): Menu & Bell
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildIcon(FontAwesomeIcons.bars, onTap: onMenuTap),
                        const SizedBox(width: 4),
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            GestureDetector(
                              onTap: onNotificationTap,
                              child: const Padding(
                                padding: EdgeInsets.all(8.0),
                                child: Icon(
                                  FontAwesomeIcons.bell,
                                  color: AppColors.primary,
                                  size: 20,
                                ),
                              ),
                            ),
                            if (unreadNotifications > 0)
                              Positioned(
                                top: 4,
                                left: 4, // Represents top: -4px, left: -4px relative to the icon padding
                                child: Container(
                                  width: 16,
                                  height: 16,
                                  decoration: const BoxDecoration(
                                    color: AppColors.accent,
                                    shape: BoxShape.circle,
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    unreadNotifications > 9 ? '9+' : unreadNotifications.toString(),
                                    style: AppTextStyles.bodyXS.copyWith(
                                      color: AppColors.white,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                      height: 1.0, // Center text properly in small container
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),

                    // Left Side (RTL) / Right Side (LTR): User Profile
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildIcon(FontAwesomeIcons.circleUser, onTap: onUserTap),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildIcon(IconData icon, {required VoidCallback onTap, int badgeCount = 0}) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: 36,
        height: 36,
        padding: const EdgeInsets.all(8),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Icon(icon, color: AppColors.primary, size: 20),
            if (badgeCount > 0)
              Positioned(
                top: -4,
                left: -4, // In RTL, badge goes to top left of the icon box physically
                child: Container(
                  width: 16,
                  height: 16,
                  decoration: const BoxDecoration(
                    color: AppColors.accent,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    badgeCount > 9 ? '9+' : badgeCount.toString(),
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(56);
}
