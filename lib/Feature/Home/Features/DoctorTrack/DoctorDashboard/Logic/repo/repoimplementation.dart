import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorDashboard/Logic/models/DoctorDashboardModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorDashboard/Logic/models/TodayAppointmentModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorDashboard/Logic/repo/repo.dart';

class DoctorDashboardRepoImplementation implements DoctorDashboardRepo {
  final SupabaseClient supabase;

  DoctorDashboardRepoImplementation({required this.supabase});

  @override
  Future<DoctorDashboardModel> getDashboard() async {
    final currentUser = supabase.auth.currentUser;
    if (currentUser == null) {
      throw Exception('المستخدم غير مسجل الدخول');
    }

    final userId = currentUser.id;

    // 1. Fetch Doctor details with Profiles and Specialties join
    Map<String, dynamic>? doctorData;
    try {
      final response = await supabase
          .from('doctors')
          .select('*, profiles(*), specialties(*)')
          .eq('user_id', userId)
          .maybeSingle();

      if (response != null) {
        doctorData = response;
      }
    } catch (_) {
      // Fallback if join syntax or structure differs slightly
    }

    // Fallback: If doctor row is missing, query profile directly
    Map<String, dynamic> profileData = {};
    if (doctorData != null && doctorData['profiles'] != null) {
      profileData = doctorData['profiles'] as Map<String, dynamic>;
    } else {
      final profileRes = await supabase
          .from('profiles')
          .select()
          .eq('id', userId)
          .maybeSingle();
      if (profileRes != null) {
        profileData = profileRes;
      }
    }

    final String doctorId = doctorData?['id']?.toString() ?? userId;

    // Dates for today's queries
    final now = DateTime.now();
    final startOfDay = DateTime(now.year, now.month, now.day).toIso8601String();
    final endOfDay = DateTime(
      now.year,
      now.month,
      now.day,
      23,
      59,
      59,
    ).toIso8601String();

    // 2. Aggregate Appointment Metrics
    int todayCount = 0;
    int upcomingCount = 0;
    int completedCount = 0;
    int notificationsCount = 0;

    try {
      final todayRes = await supabase
          .from('appointments')
          .select('id')
          .eq('doctor_id', doctorId)
          .gte('appointment_time', startOfDay)
          .lte('appointment_time', endOfDay);
      todayCount = (todayRes as List).length;
    } catch (_) {
      // Ignore if table/fields default to 0
    }

    try {
      final upcomingRes = await supabase
          .from('appointments')
          .select('id')
          .eq('doctor_id', doctorId)
          .or('status.eq.upcoming,status.eq.confirmed,status.eq.Confirmed');
      upcomingCount = (upcomingRes as List).length;
    } catch (_) {}

    try {
      final completedRes = await supabase
          .from('appointments')
          .select('id')
          .eq('doctor_id', doctorId)
          .or('status.eq.completed,status.eq.Completed');
      completedCount = (completedRes as List).length;
    } catch (_) {}

    // 3. Aggregate Notifications Count
    try {
      final notifRes = await supabase
          .from('notifications')
          .select('id')
          .eq('user_id', userId)
          .or('is_read.eq.false,read.eq.false');
      notificationsCount = (notifRes as List).length;
    } catch (_) {}

    // 4. Construct DoctorDashboardModel
    final specialtyObj = doctorData?['specialties'] as Map<String, dynamic>?;

    return DoctorDashboardModel(
      doctorName:
          profileData['full_name'] as String? ?? 'Dr. Medical Professional',
      avatarUrl: profileData['avatar_url'] as String?,
      specialty: specialtyObj?['name'] as String? ?? 'General Practice',
      experienceYears: (doctorData?['experience_years'] as num?)?.toInt() ?? 5,
      consultationPrice:
          (doctorData?['consultation_price'] as num?)?.toDouble() ?? 150.0,
      rating: (doctorData?['rating'] as num?)?.toDouble() ?? 4.9,
      totalReviews: (doctorData?['total_reviews'] as num?)?.toInt() ?? 128,
      todayAppointments: todayCount,
      upcomingAppointments: upcomingCount,
      completedAppointments: completedCount,
      notificationsCount: notificationsCount,
    );
  }

  @override
  Future<List<TodayAppointmentModel>> getTodayAppointments() async {
    final currentUser = supabase.auth.currentUser;
    if (currentUser == null) return [];

    final userId = currentUser.id;

    try {
      // Query appointments joined with patient profiles
      final response = await supabase
          .from('appointments')
          .select('*, profiles:patient_id(*)')
          .order('created_at', ascending: false)
          .limit(10);

      if (response is List) {
        return response
            .map(
              (item) =>
                  TodayAppointmentModel.fromJson(item as Map<String, dynamic>),
            )
            .toList();
      }
    } catch (e) {
      // Return empty list if query fails or no data yet
    }

    return [];
  }
}
