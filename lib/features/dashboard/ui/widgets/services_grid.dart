import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../transfer/ui/widgets/transfer_bottom_sheet.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/l10n/generated/app_localizations.dart';

/// ============================================================
/// ServicesGrid — Main Action Grid on Dashboard
/// ============================================================
/// Displays 2 columns of services. Matches `.services-grid` 
/// and `.service-item` from the HTML CSS design.
/// ============================================================

class ServicesGrid extends StatelessWidget {
  const ServicesGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    // List of services matching the HTML
    final services = [
      {
        'title': l10n.transfer,
        'icon': FontAwesomeIcons.moneyBillTransfer,
        'onTap': () {
          TransferBottomSheet.show(context);
        },
      },
      {
        'title': l10n.receiveTransfer,
        'icon': FontAwesomeIcons.handHoldingDollar,
        'onTap': () {
          context.push('/receive');
        },
      },
      {
        'title': l10n.purchaseServices,
        'icon': FontAwesomeIcons.cartShopping,
        'onTap': () {
          // Open purchases
        },
      },
      {
        'title': l10n.payBills,
        'icon': FontAwesomeIcons.fileInvoiceDollar,
        'onTap': () {
          context.push('/bills');
        },
      },
      {
        'title': l10n.cashWithdrawal,
        'icon': FontAwesomeIcons.moneyBillWave,
        'onTap': () {
          // Cash withdrawal
        },
      },
      {
        'title': l10n.buyCredit,
        'icon': FontAwesomeIcons.simCard,
        'onTap': () {
          // Balance and bundles
        },
      },
      {
        'title': l10n.bankTransfer,
        'icon': FontAwesomeIcons.buildingColumns,
        'onTap': () {
          // Banks and wallets
        },
      },
      {
        'title': l10n.donations,
        'icon': FontAwesomeIcons.handHoldingHeart,
        'onTap': () {
          // Donations
        },
      },
      {
        'title': l10n.eCards,
        'icon': FontAwesomeIcons.creditCard,
        'onTap': () {
          // Electronic cards
        },
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Header
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(
            l10n.services,
            style: AppTextStyles.bodyBase.copyWith(
              fontWeight: FontWeight.w700,
              color: AppColors.primary,
            ),
          ),
        ),

        // 2-Column Grid
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: services.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 1.4, // Approximation of width/height ratio from padding
            ),
            itemBuilder: (context, index) {
              final service = services[index];
              return _buildServiceItem(
                service['title'] as String,
                service['icon'] as IconData,
                service['onTap'] as VoidCallback,
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildServiceItem(String title, IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.backgroundSecondary,
          borderRadius: BorderRadius.circular(12), // var(--border-radius)
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.accentBackground,
                borderRadius: BorderRadius.circular(12),
              ),
              alignment: Alignment.center,
              child: Icon(
                icon,
                color: AppColors.accent,
                size: 22,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyXS.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
                height: 1.3,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
