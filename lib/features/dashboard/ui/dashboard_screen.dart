import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/l10n/generated/app_localizations.dart';
import '../../notifications/logic/notification_badge_cubit.dart';
import '../logic/wallet_cubit.dart';
import '../logic/wallet_state.dart';
import 'widgets/balance_card_swiper.dart';
import 'widgets/dashboard_drawer.dart';
import 'widgets/home_app_bar.dart';
import 'widgets/recent_transactions.dart';
import 'widgets/services_grid.dart';

/// ============================================================
/// DashboardScreen — Main Home Screen (Orchestrator)
/// ============================================================
/// Assembles the widgets that make up the main Dashboard.
/// Follows BEST_PRACTICES.md by keeping the file under 200 lines
/// and delegating visual chunks to the `widgets/` folder.
/// ============================================================

class DashboardScreen extends StatelessWidget {
  DashboardScreen({super.key});

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppColors.background,
      drawer: const DashboardDrawer(),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(56),
        child: BlocBuilder<NotificationBadgeCubit, int>(
          builder: (context, unreadCount) {
            return HomeAppBar(
              unreadNotifications: unreadCount,
              onMenuTap: () {
                _scaffoldKey.currentState?.openDrawer();
              },
              onNotificationTap: () {
                // Navigate to notifications
              },
              onQrTap: () {
                // Open QR scanner
              },
              onUserTap: () {
                // Open user profile
              },
            );
          },
        ),
      ),
      body: BlocBuilder<WalletCubit, WalletState>(
        builder: (context, state) {
          if (state is DashboardInitial || state is DashboardLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is DashboardError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, color: AppColors.error, size: 48),
                  const SizedBox(height: 16),
                  Text(state.message, style: AppTextStyles.bodySM),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => context.read<WalletCubit>().refreshDashboard(),
                    child: Text(AppLocalizations.of(context)!.retry),
                  ),
                ],
              ),
            );
          } else if (state is DashboardLoaded) {
            return RefreshIndicator(
              onRefresh: () => context.read<WalletCubit>().refreshDashboard(),
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 16),
                    
                    // 1. Balance Card Swiper
                    BalanceCardSwiper(wallets: state.wallets),
                    // 2. Services Grid
                    const ServicesGrid(),
                    
                    const SizedBox(height: 16),

                    // 3. Recent Transactions
                    RecentTransactions(
                      transactions: state.recentTransactions,
                      onViewAll: () {
                        // Use the YER wallet for history — bill payments always go there.
                        final yerWallet = state.wallets.firstWhere(
                          (w) => w.currency == 'YER',
                          orElse: () => state.wallets.isNotEmpty ? state.wallets.first : throw Exception(),
                        );
                        context.push('/history', extra: yerWallet.id);
                      },
                    ),
                    
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
