import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import 'widgets/section_card_item.dart';

class PrivacyScreen extends StatefulWidget {
  const PrivacyScreen({super.key});

  @override
  State<PrivacyScreen> createState() => _PrivacyScreenState();
}

class _PrivacyScreenState extends State<PrivacyScreen> {
  bool hideName = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('الخصوصية'),
        centerTitle: true,
        backgroundColor: AppColors.primary,
        leading: IconButton(
          icon: const Icon(FontAwesomeIcons.arrowRight, size: 20),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),

            // ── Name Visibility ──────────────────────────────────────────
            Container(
              margin: const EdgeInsets.only(left: 16, right: 16, top: 16, bottom: 16),
              decoration: BoxDecoration(
                color: AppColors.white,
                border: Border.all(color: AppColors.border),
                borderRadius: BorderRadius.circular(12),
              ),
              child: SectionCardItem(
                title: 'اسمك كما يظهر للآخرين',
                subtitle: 'مصطفى عمار محمد ضبعان',
                trailing: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CupertinoSwitch(
                      value: hideName,
                      activeColor: AppColors.accent,
                      onChanged: (val) {
                        setState(() => hideName = val);
                      },
                    ),
                    const Text(
                      'إخفاء الاسم',
                      style: TextStyle(
                        fontSize: 10,
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ── Privacy Policy ──────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.only(right: 16, left: 16, bottom: 8),
              child: Text(
                'سياسة الخصوصية',
                style: AppTextStyles.bodySM.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
            ),
            Container(
              margin: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
              decoration: BoxDecoration(
                color: AppColors.white,
                border: Border.all(color: AppColors.border),
                borderRadius: BorderRadius.circular(12),
              ),
              child: SectionCardItem(
                title: 'عرض سياسة الخصوصية',
                onTap: () {
                  // Navigate to webview or internal PDF
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
