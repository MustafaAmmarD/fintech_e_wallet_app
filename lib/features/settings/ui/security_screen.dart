import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import 'widgets/section_card_item.dart';

class SecurityScreen extends StatefulWidget {
  const SecurityScreen({super.key});

  @override
  State<SecurityScreen> createState() => _SecurityScreenState();
}

class _SecurityScreenState extends State<SecurityScreen> {
  bool biometricEnabled = false;
  bool onlinePaymentEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('الحماية'),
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
            const SizedBox(height: 8), // top padding

            // ── Login Settings ───────────────────────────────────────
            const _SectionTitle(
              title: 'إعدادات تسجيل الدخول',
              icon: FontAwesomeIcons.shieldHalved,
            ),
            _SectionCard(
              children: [
                SectionCardItem(
                  title: 'الرمز السري',
                  subtitle: 'تغيير الرمز السري',
                  onTap: () {}, // Navigate to Change PIN
                ),
                const Divider(height: 1, indent: 16, endIndent: 16, color: AppColors.border),
                SectionCardItem(
                  title: 'الدخول بالبصمة',
                  subtitle: 'تفعيل البصمة',
                  onTap: () {
                    setState(() => biometricEnabled = !biometricEnabled);
                  },
                  trailing: CupertinoSwitch(
                    value: biometricEnabled,
                    activeColor: AppColors.accent,
                    onChanged: (val) {
                      setState(() => biometricEnabled = val);
                    },
                  ),
                ),
              ],
            ),

            // ── Online Payment ───────────────────────────────────────
            Padding(
              padding: const EdgeInsets.only(right: 16, left: 16, top: 16, bottom: 8),
              child: Row(
                children: [
                  const Icon(FontAwesomeIcons.globe, color: AppColors.accent, size: 16),
                  const SizedBox(width: 8),
                  Text(
                    'الدفع عبر الإنترنت',
                    style: AppTextStyles.bodySM.copyWith(fontWeight: FontWeight.w700, color: AppColors.primary),
                  ),
                  const Spacer(),
                  const Icon(FontAwesomeIcons.lightbulb, color: AppColors.textLight, size: 16),
                ],
              ),
            ),
            _SectionCard(
              children: [
                SectionCardItem(
                  title: 'تفعيل الدفع عبر الإنترنت',
                  onTap: () {
                    setState(() => onlinePaymentEnabled = !onlinePaymentEnabled);
                  },
                  trailing: CupertinoSwitch(
                    value: onlinePaymentEnabled,
                    activeColor: AppColors.accent,
                    onChanged: (val) {
                      setState(() => onlinePaymentEnabled = val);
                    },
                  ),
                ),
              ],
            ),

            // ── Linked Devices ─────────────────────────────────────────
            const _SectionTitle(
              title: 'الأجهزة المرتبطة بالحساب',
              icon: FontAwesomeIcons.mobileScreenButton,
            ),
            _SectionCard(
              children: [
                SectionCardItem(
                  title: 'الجهاز الرئيسي',
                  subtitle: 'samsung-SM-N986U',
                  onTap: () {}, // Navigate to devices
                ),
              ],
            ),

            // ── Delete Account ─────────────────────────────────────────
            const _SectionTitle(
              title: 'حذف الحساب',
              icon: FontAwesomeIcons.trash,
              color: Colors.red, // Matches #E74C3C
            ),
            _SectionCard(
              children: [
                SectionCardItem(
                  title: 'تفاصيل حذف الحساب',
                  titleColor: Colors.red,
                  onTap: () => context.push('/delete-account'),
                ),
              ],
            ),
            const SizedBox(height: 16), // Extra bottom padding for scroll view
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;

  const _SectionTitle({
    required this.title,
    required this.icon,
    this.color = AppColors.accent,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 16, left: 16, top: 16, bottom: 8),
      child: Row(
        children: [
          Icon(icon, color: color, size: 16),
          const SizedBox(width: 8),
          Text(
            title,
            style: AppTextStyles.bodySM.copyWith(
              fontWeight: FontWeight.w700,
              color: color == AppColors.accent ? AppColors.primary : color,
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final List<Widget> children;

  const _SectionCard({required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(12),
      ),
      clipBehavior: Clip.antiAlias, // ensure splash doesn't bleed out of rounded borders
      child: Column(
        children: children,
      ),
    );
  }
}
