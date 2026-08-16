import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/di/injection.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../logic/notifications_cubit.dart';
import '../logic/notifications_state.dart';
import '../logic/notification_badge_cubit.dart';
import '../../../core/widgets/app_shimmer.dart';
import '../../../core/widgets/app_empty_state.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<NotificationsCubit>()..fetchNotifications(),
      child: Scaffold(
        backgroundColor: AppColors.backgroundSecondary,
        appBar: AppBar(
          backgroundColor: AppColors.primary,
          title: Text(
            'الإشعارات',
            style: AppTextStyles.headingLG.copyWith(color: AppColors.white),
          ),
          centerTitle: true,
          iconTheme: const IconThemeData(color: AppColors.white),
          actions: [
            BlocBuilder<NotificationsCubit, NotificationsState>(
              builder: (context, state) {
                if (state is NotificationsLoaded && state.notifications.any((n) => !n.isRead)) {
                  return IconButton(
                    icon: const Icon(Icons.done_all, color: AppColors.white),
                    onPressed: () {
                      context.read<NotificationsCubit>().markAllAsRead();
                      getIt<NotificationBadgeCubit>().loadUnreadCount();
                    },
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ],
        ),
        body: BlocConsumer<NotificationsCubit, NotificationsState>(
          listener: (context, state) {
            if (state is NotificationsError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message, style: AppTextStyles.bodySM)),
              );
            }
          },
          builder: (context, state) {
            if (state is NotificationsLoading) {
              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: 6,
                itemBuilder: (context, index) {
                  return AppShimmer(
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const AppShimmerBox(width: 44, height: 44, shape: BoxShape.circle),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const AppShimmerBox(width: 180, height: 16),
                                const SizedBox(height: 8),
                                const AppShimmerBox(width: 250, height: 12),
                                const SizedBox(height: 4),
                                const AppShimmerBox(width: 150, height: 12),
                                const SizedBox(height: 12),
                                const AppShimmerBox(width: 80, height: 10),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }
            if (state is NotificationsLoaded) {
              if (state.notifications.isEmpty) {
                return const AppEmptyState(
                  icon: Icons.notifications_none,
                  title: 'لا توجد إشعارات حالياً',
                  subtitle: 'سنقوم بتنبيهك عند وجود أي تحديثات جديدة',
                );
              }
              return RefreshIndicator(
                color: AppColors.accent,
                onRefresh: () async {
                  await context.read<NotificationsCubit>().fetchNotifications();
                  getIt<NotificationBadgeCubit>().loadUnreadCount();
                },
                child: ListView.builder(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(16),
                  itemCount: state.notifications.length,
                  itemBuilder: (context, index) {
                    final notification = state.notifications[index];
                    return GestureDetector(
                      onTap: () {
                        if (!notification.isRead) {
                          context.read<NotificationsCubit>().markAsRead(notification.id);
                          getIt<NotificationBadgeCubit>().decrement();
                        }
                      },
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: notification.isRead ? AppColors.white : AppColors.accentBackground,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: notification.isRead ? AppColors.border : AppColors.accentLight,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.black.withOpacity(0.05),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: AppColors.blueLight,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.notifications,
                                color: AppColors.primary,
                                size: 24,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          notification.title,
                                          style: notification.isRead 
                                            ? AppTextStyles.bodySemiBold 
                                            : AppTextStyles.bodySemiBold.copyWith(color: AppColors.accent),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      if (!notification.isRead)
                                        Container(
                                          width: 8,
                                          height: 8,
                                          decoration: const BoxDecoration(
                                            color: AppColors.accent,
                                            shape: BoxShape.circle,
                                          ),
                                        ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    notification.message,
                                    style: AppTextStyles.bodySM.copyWith(color: AppColors.textSecondary),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    _formatDate(notification.createdAt),
                                    style: AppTextStyles.bodyXS.copyWith(color: AppColors.textLight),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    // Simple format for now, ideally we'd use intl package
    final now = DateTime.now();
    final difference = now.difference(date);
    
    if (difference.inDays == 0) {
      return 'اليوم, ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
    } else if (difference.inDays == 1) {
      return 'أمس, ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
    }
    return '${date.year}/${date.month.toString().padLeft(2, '0')}/${date.day.toString().padLeft(2, '0')}';
  }
}
