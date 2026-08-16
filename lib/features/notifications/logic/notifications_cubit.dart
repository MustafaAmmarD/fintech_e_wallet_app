import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/notification_models.dart';
import '../data/notification_repository.dart';
import 'notifications_state.dart';

class NotificationsCubit extends Cubit<NotificationsState> {
  final NotificationRepository _repository;

  NotificationsCubit(this._repository) : super(NotificationsInitial());

  Future<void> fetchNotifications() async {
    emit(NotificationsLoading());
    try {
      final notifications = await _repository.getNotifications();
      emit(NotificationsLoaded(notifications));
    } catch (e) {
      emit(NotificationsError(e.toString()));
    }
  }

  Future<void> markAsRead(String id) async {
    final currentState = state;
    if (currentState is NotificationsLoaded) {
      try {
        await _repository.markAsRead(id);
        
        // Optimistically update the UI
        final updatedNotifications = currentState.notifications.map((n) {
          if (n.id == id) {
            return NotificationModel(
              id: n.id,
              type: n.type,
              title: n.title,
              message: n.message,
              referenceType: n.referenceType,
              referenceId: n.referenceId,
              isRead: true,
              createdAt: n.createdAt,
            );
          }
          return n;
        }).toList();
        
        emit(NotificationsLoaded(updatedNotifications));
      } catch (e) {
        // Just print the error, avoid reloading entire list on single item fail
        print('Error marking notification as read: $e');
      }
    }
  }

  Future<void> markAllAsRead() async {
    final currentState = state;
    if (currentState is NotificationsLoaded) {
      try {
        await _repository.markAllAsRead();
        
        // Optimistically update the UI
        final updatedNotifications = currentState.notifications.map((n) {
          return NotificationModel(
            id: n.id,
            type: n.type,
            title: n.title,
            message: n.message,
            referenceType: n.referenceType,
            referenceId: n.referenceId,
            isRead: true,
            createdAt: n.createdAt,
          );
        }).toList();
        
        emit(NotificationsLoaded(updatedNotifications));
      } catch (e) {
        emit(NotificationsError(e.toString()));
      }
    }
  }
}
