import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Notifications/Logic/models/PatientNotificationModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Notifications/Logic/repo/patient_notifications_repo.dart';

class PatientNotificationsRepoImplementation implements PatientNotificationsRepo {
  final SupabaseClient supabase;

  PatientNotificationsRepoImplementation({required this.supabase});

  @override
  Future<List<PatientNotificationModel>> getNotifications() async {
    final user = supabase.auth.currentUser;
    if (user == null) return [];

    try {
      final response = await supabase
          .from('notifications')
          .select()
          .eq('user_id', user.id)
          .order('created_at', ascending: false);

      if (response is List) {
        return response
            .map((e) => PatientNotificationModel.fromJson(e as Map<String, dynamic>))
            .toList();
      }
    } catch (_) {}
    return [];
  }

  @override
  Future<void> markAsRead(String id) async {
    await supabase.from('notifications').update({'is_read': true}).eq('id', id);
  }

  @override
  Future<void> markAllAsRead() async {
    final user = supabase.auth.currentUser;
    if (user == null) return;
    await supabase.from('notifications').update({'is_read': true}).eq('user_id', user.id);
  }

  @override
  Future<void> deleteNotification(String id) async {
    await supabase.from('notifications').delete().eq('id', id);
  }
}
