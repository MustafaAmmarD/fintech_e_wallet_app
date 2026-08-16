import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/l10n/generated/app_localizations.dart';

class DrawerMenuSection extends StatelessWidget {
  const DrawerMenuSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final menuItems = [
      {'id': 'account', 'title': l10n.accountDetails, 'icon': FontAwesomeIcons.user},
      {'id': 'kyc', 'title': l10n.identityVerification, 'icon': FontAwesomeIcons.idCard},
      {'id': 'security', 'title': l10n.security, 'icon': FontAwesomeIcons.shieldHalved},
      {'id': 'privacy', 'title': l10n.privacy, 'icon': FontAwesomeIcons.lock},
      {'id': 'invite', 'title': l10n.inviteFriend, 'icon': FontAwesomeIcons.userPlus},
      {'id': 'limits', 'title': l10n.limits, 'icon': FontAwesomeIcons.gaugeHigh},
      {'id': 'terms', 'title': l10n.termsAndConditions, 'icon': FontAwesomeIcons.fileContract},
      {'id': 'locations', 'title': l10n.ourLocations, 'icon': FontAwesomeIcons.locationDot},
      {'id': 'contact', 'title': l10n.contactUs, 'icon': FontAwesomeIcons.phone},
    ];

    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: menuItems.length,
      itemBuilder: (context, index) {
        final item = menuItems[index];
        return _buildMenuItem(
          title: item['title'] as String,
          icon: item['icon'] as IconData,
          onTap: () {
            final id = item['id'];
            if (id == 'account') {
              context.push('/account');
            } else if (id == 'kyc') {
              context.push('/kyc');
            } else if (id == 'security') {
              context.push('/security');
            } else if (id == 'privacy') {
              context.push('/privacy');
            } else if (id == 'limits') {
              context.push('/limits');
            } else if (id == 'invite') {
              context.push('/invite');
            }
          },
        );
      },
    );
  }

  Widget _buildMenuItem({
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      splashColor: AppColors.backgroundSecondary,
      highlightColor: AppColors.backgroundSecondary,
      child: Container(
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(color: AppColors.backgroundSecondary),
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            // Icon box
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.accentBackground,
                borderRadius: BorderRadius.circular(8),
              ),
              alignment: Alignment.center,
              child: Icon(
                icon,
                color: AppColors.accent,
                size: 18,
              ),
            ),
            const SizedBox(width: 16),
            
            // Text
            Expanded(
              child: Text(
                title,
                style: AppTextStyles.bodySM.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              ),
            ),

            // Chevron
            const Icon(
              FontAwesomeIcons.chevronLeft, // Left because RTL
              color: AppColors.textLight,
              size: 14,
            ),
          ],
        ),
      ),
    );
  }
}
