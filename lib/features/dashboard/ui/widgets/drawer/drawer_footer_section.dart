import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/routing/app_router.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../auth/logic/auth_cubit.dart';
import '../../../../auth/logic/auth_state.dart';
import '../../../../../core/localization/language_cubit.dart';
import '../../../../../core/l10n/generated/app_localizations.dart';
import '../../../../../core/di/injection.dart';
import '../../../logic/wallet_cubit.dart';

class DrawerFooterSection extends StatelessWidget {
  const DrawerFooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is LogoutSuccess) {
          context.go(AppRouter.login);
        }
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          border: Border(
            top: BorderSide(color: AppColors.border),
          ),
        ),
        child: SafeArea(
          top: false,
          child: Column(
            children: [
              // Language Button
              BlocBuilder<LanguageCubit, Locale>(
                builder: (context, locale) {
                  final isAr = locale.languageCode == 'ar';
                  
                  return InkWell(
                    onTap: () async {
                      final newLang = isAr ? 'en' : 'ar';
                      await context.read<LanguageCubit>().changeLanguage(newLang);
                      
                      // The API Client now has the new header. 
                      // Refresh the WalletCubit to hit the backend automatically and instantly
                      // replace the old cached data with newly translated string models!
                      getIt<WalletCubit>().refreshDashboard();
                    },
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.border, width: 1.5),
                        borderRadius: BorderRadius.circular(8),
                        color: AppColors.white,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            FontAwesomeIcons.globe,
                            color: AppColors.primary,
                            size: 16,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            isAr ? 'English' : 'العربية',
                            style: AppTextStyles.bodySM.copyWith(
                              fontWeight: FontWeight.w600,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 12),

              // Logout Button
              InkWell(
                onTap: () {
                  context.read<AuthCubit>().logout();
                },
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                  decoration: BoxDecoration(
                    color: AppColors.error.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        FontAwesomeIcons.rightFromBracket,
                        color: AppColors.error,
                        size: 16,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        l10n.logout,
                        style: AppTextStyles.bodySM.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppColors.error,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Version
              const SizedBox(height: 8),
              Text(
                l10n.version,
                style: AppTextStyles.bodyXS.copyWith(
                  color: AppColors.textLight,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
