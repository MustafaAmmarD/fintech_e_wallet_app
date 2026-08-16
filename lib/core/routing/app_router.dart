import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// ============================================================
/// AppRouter — GoRouter Navigation Configuration
/// ============================================================
/// Defines ALL routes in the app and controls which screen
/// the user sees based on their auth state.
///
/// WHY GoRouter:
///   - Declarative: Routes defined in one place
///   - Route guards: Redirect unauthenticated users to login
///   - Deep linking: Each screen has a URL path
///   - Nested navigation: Supports tabs + sub-routes
///
/// ROUTE STRUCTURE:
///   /splash       → Splash screen (checks auth state)
///   /login        → Login screen
///   /register     → Register screen (3-step stepper)
///   /home         → Dashboard (main screen after login)
///   /transfer     → Transfer money
///   /exchange     → Currency exchange
///   /bills        → Bill payments
///   /kyc          → KYC upload
///   /notifications → Notification list
///   /settings     → Settings sub-routes
///   /account      → Account details
/// ============================================================

import '../../features/auth/ui/login_screen.dart';
import '../../features/auth/ui/register_screen.dart';
import '../../features/auth/ui/splash_screen.dart';

import '../../features/dashboard/ui/dashboard_screen.dart';

import '../../features/withdrawal/ui/withdrawal_screen.dart';
import '../../features/transfer/ui/transfer_screen.dart';
import '../../features/settings/ui/account_details_screen.dart';
import '../../features/settings/ui/security_screen.dart';
import '../../features/settings/ui/privacy_screen.dart';
import '../../features/settings/ui/limits_screen.dart';
import '../../features/transfer/ui/receive_transfer_screen.dart';
import '../../features/exchange/ui/exchange_screen.dart';
import '../../features/dashboard/logic/wallet_cubit.dart';
import '../../features/exchange/logic/exchange_cubit.dart';
import '../../features/bills/logic/bill_cubit.dart';
import '../../features/bills/logic/bill_state.dart';
import '../../features/bills/data/bill_models.dart';
import '../../features/bills/ui/billers_list_screen.dart';
import '../../features/bills/ui/bill_form_screen.dart';
import '../../features/bills/ui/bill_preview_screen.dart';
import '../../features/bills/ui/bill_result_screen.dart';
import '../../features/history/logic/history_cubit.dart';
import '../../features/history/ui/transaction_history_screen.dart';
import '../../features/kyc/logic/kyc_cubit.dart';
import '../../features/kyc/ui/kyc_screen.dart';
import '../../features/notifications/logic/notification_badge_cubit.dart';
import '../../features/settings/logic/settings_cubit.dart';
import '../../features/transfer/logic/transfer_cubit.dart';
import '../../features/transfer/ui/transfer_result_screen.dart';
import '../../features/transfer/data/transfer_models.dart';
import '../../features/referral/ui/invite_friend_screen.dart';
import '../../features/notifications/ui/notifications_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../di/injection.dart';

class AppRouter {
  AppRouter._();

  // ── Route Paths ─────────────────────────────────────────
  // These are used as constants throughout the app.
  // Using constants prevents typos in route names.

  static const String splash = '/splash';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String transfer = '/transfer';
  static const String exchange = '/exchange';
  static const String bills = '/bills';
  static const String kyc = '/kyc';
  static const String notifications = '/notifications';
  static const String account = '/account';
  static const String security = '/security';
  static const String privacy = '/privacy';
  static const String devices = '/devices';
  static const String inviteFriend = '/invite';
  static const String limits = '/limits';
  static const String deleteAccount = '/delete-account';
  static const String changePassword = '/change-password';
  static const String history = '/history';

  /// The router instance — used in MaterialApp.router()
  static final GoRouter router = GoRouter(
    initialLocation: splash,
    debugLogDiagnostics: true, // Log navigation in debug mode
    routes: [
      // ── Splash ────────────────────────────────────────
      GoRoute(path: splash, builder: (context, state) => const SplashScreen()),

      // ── Auth ──────────────────────────────────────────
      GoRoute(path: login, builder: (context, state) => const LoginScreen()),
      GoRoute(
        path: register,
        builder: (context, state) => const RegisterScreen(),
      ),

      // ── Dashboard ─────────────────────────────────────
      GoRoute(
        path: home,
        builder: (context, state) => MultiBlocProvider(
          providers: [
            BlocProvider<WalletCubit>(
              create: (context) => getIt<WalletCubit>()..loadDashboardData(),
            ),
            BlocProvider<NotificationBadgeCubit>.value(
              value: getIt<NotificationBadgeCubit>()..loadUnreadCount(),
            ),
          ],
          child: const DashboardScreen(),
        ),
      ),
      GoRoute(
        path: history,
        builder: (context, state) {
          final walletId = state.extra as String;
          return MultiBlocProvider(
            providers: [
              BlocProvider<HistoryCubit>(
                create: (_) => getIt<HistoryCubit>()..loadInitialHistory(walletId),
              ),
              BlocProvider<TransferCubit>(
                create: (_) => getIt<TransferCubit>(),
              ),
            ],
            child: const TransactionHistoryScreen(),
          );
        },
      ),

      // ── Features ──────────────────────────────────────
      GoRoute(
        path: transfer,
        builder: (context, state) => MultiBlocProvider(
          providers: [
            BlocProvider<TransferCubit>(
              create: (context) => getIt<TransferCubit>(),
            ),
            BlocProvider<WalletCubit>(
              create: (context) => getIt<WalletCubit>()..loadDashboardData(),
            ),
          ],
          child: const TransferScreen(),
        ),
        routes: [
          GoRoute(
            path: 'result',
            builder: (context, state) {
              final result = state.extra as TransferResult;
              return TransferResultScreen(result: result);
            },
          ),
        ],
      ),
      GoRoute(
        path: account,
        builder: (context, state) => BlocProvider<SettingsCubit>(
          create: (_) => getIt<SettingsCubit>()..loadProfile(),
          child: const AccountDetailsScreen(),
        ),
      ),
      GoRoute(
        path: exchange,
        builder: (context, state) => MultiBlocProvider(
          providers: [
            BlocProvider<ExchangeCubit>(
              create: (context) => getIt<ExchangeCubit>()..loadRates(),
            ),
            BlocProvider<WalletCubit>(
              create: (context) => getIt<WalletCubit>()..loadDashboardData(),
            ),
          ],
          child: const ExchangeScreen(),
        ),
      ),
      GoRoute(
        path: bills,
        builder: (context, state) => BlocProvider<BillCubit>(
          create: (_) => getIt<BillCubit>()..loadBillers(),
          child: const BillersListScreen(),
        ),
        routes: [
          GoRoute(
            path: 'form',
            builder: (context, state) {
              final biller = state.extra as BillerModel;
              return BlocProvider<BillCubit>(
                create: (_) => getIt<BillCubit>(),
                child: BillFormScreen(biller: biller),
              );
            },
          ),
          GoRoute(
            path: 'preview',
            builder: (context, state) {
              final previewState = state.extra as BillPreviewSuccess;
              return BlocProvider<BillCubit>(
                create: (_) => getIt<BillCubit>(),
                child: BillPreviewScreen(stateData: previewState),
              );
            },
          ),
          GoRoute(
            path: 'result',
            builder: (context, state) {
              final result = state.extra as BillExecutionResult;
              return BillResultScreen(result: result);
            },
          ),
        ],
      ),
      GoRoute(
        path: kyc,
        builder: (context, state) => BlocProvider<KycCubit>(
          create: (context) => getIt<KycCubit>()..checkStatus(),
          child: const KycScreen(),
        ),
      ),
      GoRoute(
        path: notifications,
        builder: (context, state) => const NotificationsScreen(), // Cubit is provided inside the screen
      ),
      GoRoute(
        path: inviteFriend,
        builder: (context, state) => const InviteFriendScreen(),
      ),

      // ── Settings ──────────────────────────────────────
      GoRoute(
        path: security,
        builder: (context, state) => const SecurityScreen(),
      ),
      GoRoute(
        path: privacy,
        builder: (context, state) => BlocProvider<SettingsCubit>(
          create: (_) => getIt<SettingsCubit>()..loadPrivacySettings(),
          child: const PrivacyScreen(),
        ),
      ),
      GoRoute(
        path: inviteFriend,
        builder:
            (context, state) =>
                const _PlaceholderScreen(title: 'Invite Friend'),
      ),
      GoRoute(
        path: limits,
        builder: (context, state) => BlocProvider<SettingsCubit>(
          create: (_) => getIt<SettingsCubit>()..loadLimits(),
          child: const LimitsScreen(),
        ),
      ),
      GoRoute(
        path: '/receive',
        builder: (context, state) => BlocProvider<TransferCubit>(
          create: (_) => getIt<TransferCubit>(),
          child: const ReceiveTransferScreen(),
        ),
      ),
      GoRoute(
        path: '/withdrawal',
        builder: (context, state) => const WithdrawalScreen(),
      ),
    ],
  );
}

/// ============================================================
/// Temporary Placeholder Screen
/// ============================================================
/// Shows a simple screen with the route name.
/// Each placeholder will be replaced with the real screen
/// in future phases.
/// ============================================================

class _PlaceholderScreen extends StatelessWidget {
  final String title;

  const _PlaceholderScreen({required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Text(title, style: Theme.of(context).textTheme.headlineMedium),
      ),
    );
  }
}
