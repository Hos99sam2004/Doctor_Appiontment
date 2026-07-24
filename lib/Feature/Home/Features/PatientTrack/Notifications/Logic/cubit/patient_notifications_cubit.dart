import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Notifications/Logic/cubit/patient_notifications_state.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Notifications/Logic/repo/patient_notifications_repo.dart';

class PatientNotificationsCubit extends Cubit<PatientNotificationsState> {
  final PatientNotificationsRepo repo;

  PatientNotificationsCubit(this.repo) : super(PatientNotificationsInitial());

  void loadNotifications() async {
    emit(PatientNotificationsLoading());
    try {
      final notifs = await repo.getNotifications();
      emit(PatientNotificationsLoaded(notifs));
    } catch (e) {
      emit(PatientNotificationsError(e.toString()));
    }
  }

  void markAsRead(String id) async {
    try {
      await repo.markAsRead(id);
      loadNotifications();
    } catch (e) {
      emit(PatientNotificationsError(e.toString()));
    }
  }

  void markAllAsRead() async {
    try {
      await repo.markAllAsRead();
      loadNotifications();
    } catch (e) {
      emit(PatientNotificationsError(e.toString()));
    }
  }

  void deleteNotification(String id) async {
    try {
      await repo.deleteNotification(id);
      loadNotifications();
    } catch (e) {
      emit(PatientNotificationsError(e.toString()));
    }
  }
}
