import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/Notifications/Logic/models/NotificationModel.dart';

abstract class NotificationsRepo {
  Future<List<NotificationModel>> getNotifications();
  Stream<List<NotificationModel>> getNotificationsStream();
  Future<void> markAsRead(String notificationId);
  Future<void> markAllAsRead();
  Future<void> deleteNotification(String notificationId);
}
