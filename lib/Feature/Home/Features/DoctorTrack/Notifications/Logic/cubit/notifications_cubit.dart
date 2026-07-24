import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/Notifications/Logic/cubit/notifications_state.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/Notifications/Logic/models/NotificationModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/Notifications/Logic/repo/repo.dart';

class NotificationsCubit extends Cubit<NotificationsState> {
  final NotificationsRepo repo;
  StreamSubscription<List<NotificationModel>>? _subscription;

  NotificationsCubit(this.repo) : super(NotificationsInitial());

  void listenToNotifications() {
    emit(NotificationsLoading());
    try {
      _subscription?.cancel();
      _subscription = repo.getNotificationsStream().listen(
        (list) {
          final unread = list.where((n) => !n.isRead).length;
          emit(NotificationsLoaded(notifications: list, unreadCount: unread));
        },
        onError: (err) {
          emit(NotificationsError(message: err.toString()));
        },
      );
    } catch (e) {
      emit(NotificationsError(message: e.toString()));
    }
  }

  Future<void> getNotifications() async {
    emit(NotificationsLoading());
    try {
      final list = await repo.getNotifications();
      final unread = list.where((n) => !n.isRead).length;
      emit(NotificationsLoaded(notifications: list, unreadCount: unread));
    } catch (e) {
      emit(NotificationsError(message: e.toString()));
    }
  }

  Future<void> markAsRead(String id) async {
    try {
      await repo.markAsRead(id);
    } catch (e) {
      emit(NotificationsError(message: e.toString()));
    }
  }

  Future<void> markAllAsRead() async {
    try {
      await repo.markAllAsRead();
    } catch (e) {
      emit(NotificationsError(message: e.toString()));
    }
  }

  Future<void> deleteNotification(String id) async {
    try {
      await repo.deleteNotification(id);
    } catch (e) {
      emit(NotificationsError(message: e.toString()));
    }
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
