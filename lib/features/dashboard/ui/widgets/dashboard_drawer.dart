import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import 'drawer/drawer_footer_section.dart';
import 'drawer/drawer_header_section.dart';
import 'drawer/drawer_menu_section.dart';

/// ============================================================
/// DashboardDrawer — Main Sidebar Navigation Menu
/// ============================================================
/// Matches the `.drawer` structure in the HTML prototype.
/// Sub-components are split into the `drawer/` folder to adhere
/// to BEST_PRACTICES.md (< 200 lines).
/// ============================================================

class DashboardDrawer extends StatelessWidget {
  const DashboardDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.background,
      surfaceTintColor: Colors.transparent, // Disable material 3 tint
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // 1. Header Section (Profile, alt account)
          DrawerHeaderSection(),

          // 2. Menu Items (List View)
          Expanded(
            child: DrawerMenuSection(),
          ),

          // 3. Footer Section (Language, Logout, Version)
          DrawerFooterSection(),
        ],
      ),
    );
  }
}

