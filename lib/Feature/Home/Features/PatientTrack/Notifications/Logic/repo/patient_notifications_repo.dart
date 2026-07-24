import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Notifications/Logic/models/PatientNotificationModel.dart';

abstract class PatientNotificationsRepo {
  Future<List<PatientNotificationModel>> getNotifications();
  Future<void> markAsRead(String id);
  Future<void> markAllAsRead();
  Future<void> deleteNotification(String id);
}
