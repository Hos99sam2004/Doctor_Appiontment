import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Notifications/Logic/models/PatientNotificationModel.dart';

abstract class PatientNotificationsState {}

class PatientNotificationsInitial extends PatientNotificationsState {}

class PatientNotificationsLoading extends PatientNotificationsState {}

class PatientNotificationsLoaded extends PatientNotificationsState {
  final List<PatientNotificationModel> notifications;
  PatientNotificationsLoaded(this.notifications);
}

class PatientNotificationsError extends PatientNotificationsState {
  final String message;
  PatientNotificationsError(this.message);
}
