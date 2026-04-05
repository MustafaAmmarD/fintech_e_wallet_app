import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

import 'widgets/receive_tab.dart';
import 'widgets/cancel_tab.dart';

class ReceiveTransferScreen extends StatelessWidget {
  const ReceiveTransferScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: AppColors.primary,
          title: const Text('استلام / إلغاء حوالة'),
          centerTitle: true,
          leading: IconButton(
            icon: const Icon(FontAwesomeIcons.arrowRight, size: 20),
            onPressed: () => context.pop(),
          ),
          actions: [
            IconButton(
              icon: const Icon(FontAwesomeIcons.circleQuestion, size: 20, color: AppColors.white),
              onPressed: () {},
            ),
          ],
          bottom: TabBar(
            indicatorColor: AppColors.accent,
            indicatorWeight: 2.0,
            indicatorSize: TabBarIndicatorSize.tab,
            labelColor: AppColors.accent,
            unselectedLabelColor: AppColors.textSecondary,
            labelStyle: AppTextStyles.bodySM.copyWith(fontWeight: FontWeight.w600),
            tabs: const [
              Tab(text: 'استلام'),
              Tab(text: 'إلغاء'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            ReceiveTab(),
            CancelTab(),
          ],
        ),
      ),
    );
  }
}
