import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/l10n/generated/app_localizations.dart';

import 'core/di/injection.dart';
import 'core/routing/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/logic/auth_cubit.dart';
import 'core/localization/language_cubit.dart';

/// ============================================================
/// main.dart — App Entry Point
/// ============================================================
/// This is where the app starts. It does 3 things:
///
/// 1. Sets up Dependency Injection (GetIt)
/// 2. Creates the MaterialApp with our theme + router
/// 3. Configures Arabic + English localization
///
/// WHY WidgetsFlutterBinding.ensureInitialized()?
///   Some plugins (like flutter_secure_storage) need the
///   Flutter engine to be ready before they can be used.
///   This line ensures that.
/// ============================================================

void main() async {
  // Ensure Flutter engine is ready (needed for async init)
  WidgetsFlutterBinding.ensureInitialized();

  // Set up dependency injection (register all services)
  await setupDependencies();

  // Run the app
  runApp(const MyWalletApp());
}

/// ============================================================
/// MyWalletApp — Root Widget
/// ============================================================
/// Configures:
///   - Theme: Navy blue + Orange (from AppTheme)
///   - Router: GoRouter (from AppRouter)
///   - Localization: Arabic (default) + English
///   - Direction: RTL for Arabic, LTR for English
/// ============================================================

class MyWalletApp extends StatelessWidget {
  const MyWalletApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthCubit>(
          // Start checking auth status as soon as the app launches
          create: (context) => getIt<AuthCubit>()..checkAuthStatus(),
        ),
        BlocProvider<LanguageCubit>(
          create: (context) => getIt<LanguageCubit>(),
        ),
      ],
      child: BlocBuilder<LanguageCubit, Locale>(
        builder: (context, locale) {
          return MaterialApp.router(
            // ── App Info ──────────────────────────────────────
            title: 'محفظتي',
            debugShowCheckedModeBanner: false,

            // ── Theme ─────────────────────────────────────────
            theme: AppTheme.lightTheme,

            // ── Router ────────────────────────────────────────
            routerConfig: AppRouter.router,

            // ── Localization ──────────────────────────────────
            locale: locale,
            supportedLocales: const [
              Locale('ar'), // Arabic
              Locale('en'), // English
            ],
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
          );
        },
      ),
    );
  }
}
