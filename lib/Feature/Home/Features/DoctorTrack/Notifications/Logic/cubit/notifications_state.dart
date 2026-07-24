import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/Notifications/Logic/models/NotificationModel.dart';

abstract class NotificationsState {}

class NotificationsInitial extends NotificationsState {}

class NotificationsLoading extends NotificationsState {}

class NotificationsLoaded extends NotificationsState {
  final List<NotificationModel> notifications;
  final int unreadCount;

  NotificationsLoaded({
    required this.notifications,
    required this.unreadCount,
  });
}

class NotificationsError extends NotificationsState {
  final String message;
  NotificationsError({required this.message});
}
