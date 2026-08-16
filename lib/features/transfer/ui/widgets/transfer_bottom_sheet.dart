import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// ============================================================
/// TransferBottomSheet
/// ============================================================
/// UI popup to select transfer destination type. Matches the 
/// `.bottom-sheet` and `.sheet-option` styles in HTML prototype.
/// ============================================================

class TransferBottomSheet extends StatelessWidget {
  const TransferBottomSheet({super.key});

  /// Helper to show this bottom sheet
  static void show(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const TransferBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        top: false,
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.topCenter,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Minimal spacing to account for the overlapping icon icon
                const SizedBox(height: 36),
                
                // Title
                Text(
                  'تحويل أموال إلى',
                  style: AppTextStyles.headingMD.copyWith(
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 16),

                // Options
                _buildOption(
                  context,
                  title: 'عميل محفظتي',
                  icon: FontAwesomeIcons.userCheck,
                  onTap: () {
                    context.pop();
                    context.push('/transfer'); // Will navigate to TransferScreen later
                  },
                ),
               /* _buildOption(
                  context,
                  title: 'شبكات محلية',
                  icon: FontAwesomeIcons.networkWired,
                  onTap: () {
                    context.pop();
                    // Local network routing
                  },
                ),*/
                _buildOption(
                  context,
                  title: 'لغير العملاء',
                  icon: FontAwesomeIcons.users,
                  onTap: () {
                    context.pop();
                    context.push('/transfer'); 
                  },
                ),
              /*  _buildOption(
                  context,
                  title: 'مصارفة',
                  icon: FontAwesomeIcons.rightLeft,
                  onTap: () {
                    context.pop();
                    context.push('/exchange'); // Will navigate to ExchangeScreen later
                  },
                  showBottomBorder: false,
                ),*/
                
                // Extra padding at the bottom
              //  const SizedBox(height: 24),
              ],
            ),

            // Overlapping Top Wallet Icon
            Positioned(
              top: -28,
              child: Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: AppColors.accent,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFE8722A).withOpacity(0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: const Icon(
                  FontAwesomeIcons.wallet,
                  color: AppColors.white,
                  size: 26,
                ),
              ),
            ),
            
            // Drag Handle
            Positioned(
              top: 12,
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.border,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOption(
    BuildContext context, {
    required String title,
    required IconData icon,
    required VoidCallback onTap,
    bool showBottomBorder = true,
  }) {
    return InkWell(
      onTap: onTap,
      splashColor: AppColors.backgroundSecondary,
      highlightColor: AppColors.backgroundSecondary,
      child: Container(
        decoration: BoxDecoration(
          border: showBottomBorder
              ? const Border(bottom: BorderSide(color: AppColors.border))
              : null,
        ),
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        child: Row(
          children: [
            // Icon Square
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: AppColors.accentBackground,
                borderRadius: BorderRadius.circular(10),
              ),
              alignment: Alignment.center,
              child: Icon(
                icon,
                color: AppColors.accent,
                size: 20,
              ),
            ),
            const SizedBox(width: 16),
            
            // Title text
            Expanded(
              child: Text(
                title,
                style: AppTextStyles.bodyBase.copyWith( // Equivalent to --font-size-base (16)
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              ),
            ),

            // Arrow
            const Icon(
              FontAwesomeIcons.chevronLeft, // Left arrow because RTL layout
              color: AppColors.textLight,
              size: 14,
            ),
          ],
        ),
      ),
    );
  }
}
