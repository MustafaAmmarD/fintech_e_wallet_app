import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/notification_repository.dart';

class NotificationBadgeCubit extends Cubit<int> {
  final NotificationRepository _repository;

  NotificationBadgeCubit(this._repository) : super(0);

  /// Load the unread count and emit it as the state
  Future<void> loadUnreadCount() async {
    try {
      final count = await _repository.getUnreadCount();
      emit(count);
    } catch (_) {
      // If fetching fails, we silently default to 0 to not interrupt the dashboard UI
      emit(0);
    }
  }

  /// Locally mark an item as read (optimistic update, for later phases)
  void decrement() {
    if (state > 0) {
      emit(state - 1);
    }
  }
}
