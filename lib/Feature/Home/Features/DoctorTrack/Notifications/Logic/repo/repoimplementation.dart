import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/Notifications/Logic/models/NotificationModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/Notifications/Logic/repo/repo.dart';

class NotificationsRepoImplementation implements NotificationsRepo {
  final SupabaseClient supabase;

  NotificationsRepoImplementation({required this.supabase});

  String _getUserId() {
    final user = supabase.auth.currentUser;
    if (user == null) throw Exception('User not authenticated');
    return user.id;
  }

  @override
  Future<List<NotificationModel>> getNotifications() async {
    final userId = _getUserId();
    final List response = await supabase
        .from('notifications')
        .select()
        .eq('user_id', userId)
        .order('created_at', ascending: false);

    return response
        .map((e) => NotificationModel.fromJson(e))
        .toList();
  }

  @override
  Stream<List<NotificationModel>> getNotificationsStream() {
    final userId = _getUserId();
    return supabase
        .from('notifications')
        .stream(primaryKey: ['id'])
        .eq('user_id', userId)
        .order('created_at', ascending: false)
        .map((list) => list.map((e) => NotificationModel.fromJson(e)).toList());
  }

  @override
  Future<void> markAsRead(String notificationId) async {
    await supabase
        .from('notifications')
        .update({'is_read': true})
        .eq('id', notificationId);
  }

  @override
  Future<void> markAllAsRead() async {
    final userId = _getUserId();
    await supabase
        .from('notifications')
        .update({'is_read': true})
        .eq('user_id', userId)
        .eq('is_read', false);
  }

  @override
  Future<void> deleteNotification(String notificationId) async {
    await supabase
        .from('notifications')
        .delete()
        .eq('id', notificationId);
  }
}
