import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/models/PatientBookingModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/models/PatientDoctorModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/models/PatientSpecialtyModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/repo/repo.dart';

class PatientRepoImplementation implements PatientRepo {
  final SupabaseClient supabase;

  PatientRepoImplementation({required this.supabase});

  @override
  Future<List<PatientSpecialtyModel>> getSpecialties() async {
    try {
      final response = await supabase
          .from('specialties')
          .select()
          .order('name', ascending: true);

      if (response is List) {
        return response
            .map((e) => PatientSpecialtyModel.fromJson(e as Map<String, dynamic>))
            .toList();
      }
    } catch (_) {}
    return [];
  }

  @override
  Future<List<PatientDoctorModel>> getPopularDoctors() async {
    try {
      final response = await supabase
          .from('doctors')
          .select('*, profiles!user_id(id, full_name, email, phone, avatar_url), specialties(id, name), doctor_clinics(*)')
          .order('rating', ascending: false)
          .limit(10);

      if (response is List) {
        return response
            .map((e) => PatientDoctorModel.fromJson(e as Map<String, dynamic>))
            .toList();
      }
    } catch (_) {}
    return [];
  }

  @override
  Future<List<PatientDoctorModel>> getAllDoctors({String? specialtyId, String? searchQuery}) async {
    try {
      var query = supabase
          .from('doctors')
          .select('*, profiles!user_id(id, full_name, email, phone, avatar_url), specialties(id, name), doctor_clinics(*)');

      if (specialtyId != null && specialtyId.isNotEmpty && specialtyId != 'all') {
        query = query.eq('specialty_id', specialtyId);
      }

      final response = await query.order('created_at', ascending: false);

      if (response is List) {
        var list = response
            .map((e) => PatientDoctorModel.fromJson(e as Map<String, dynamic>))
            .toList();

        if (searchQuery != null && searchQuery.isNotEmpty) {
          final s = searchQuery.toLowerCase();
          list = list.where((d) => d.fullName.toLowerCase().contains(s) || d.specialtyName.toLowerCase().contains(s)).toList();
        }

        return list;
      }
    } catch (_) {}
    return [];
  }

  @override
  Future<PatientDoctorModel> getDoctorDetails(String doctorId) async {
    final response = await supabase
        .from('doctors')
        .select('*, profiles!user_id(id, full_name, email, phone, avatar_url), specialties(id, name), doctor_clinics(*)')
        .eq('id', doctorId)
        .single();

    return PatientDoctorModel.fromJson(response);
  }

  @override
  Future<List<String>> getAvailableSlots(String doctorId, String date) async {
    try {
      // Fetch doctor schedules
      final schedules = await supabase
          .from('doctor_schedules')
          .select()
          .eq('doctor_id', doctorId);

      if (schedules is List && schedules.isNotEmpty) {
        final List<String> times = [];
        for (final sched in schedules) {
          final start = sched['start_time']?.toString() ?? '09:00';
          final end = sched['end_time']?.toString() ?? '17:00';
          final duration = (sched['slot_duration'] as num?)?.toInt() ?? 30;

          final startParts = start.split(':');
          final endParts = end.split(':');
          int startMin = int.parse(startParts[0]) * 60 + int.parse(startParts[1]);
          int endMin = int.parse(endParts[0]) * 60 + int.parse(endParts[1]);

          for (int m = startMin; m < endMin; m += duration) {
            int h = m ~/ 60;
            int min = m % 60;
            String ampm = h >= 12 ? 'PM' : 'AM';
            int displayH = h > 12 ? h - 12 : (h == 0 ? 12 : h);
            times.add('${displayH.toString().padLeft(2, '0')}:${min.toString().padLeft(2, '0')} $ampm');
          }
        }
        if (times.isNotEmpty) return times;
      }
    } catch (_) {}

    return ['08:00 AM', '09:00 AM', '10:00 AM', '11:00 AM', '01:00 PM', '02:00 PM', '04:00 PM'];
  }

  @override
  Future<void> bookAppointment({
    required String doctorId,
    required String date,
    required String time,
    String? notes,
  }) async {
    final user = supabase.auth.currentUser;
    if (user == null) throw Exception('User not authenticated');

    await supabase.from('appointments').insert({
      'patient_id': user.id,
      'doctor_id': doctorId,
      'appointment_date': date,
      'appointment_time': time,
      'status': 'pending',
      'notes': notes,
      'created_at': DateTime.now().toIso8601String(),
    });
  }

  @override
  Future<List<PatientBookingModel>> getPatientBookings({String? status}) async {
    final user = supabase.auth.currentUser;
    if (user == null) return [];

    try {
      var query = supabase
          .from('appointments')
          .select('*, doctors(*, profiles!user_id(id, full_name, avatar_url), specialties(id, name))')
          .eq('patient_id', user.id);

      if (status != null && status.isNotEmpty && status.toLowerCase() != 'all') {
        query = query.eq('status', status.toLowerCase());
      }

      final response = await query.order('created_at', ascending: false);

      if (response is List) {
        return response
            .map((e) => PatientBookingModel.fromJson(e as Map<String, dynamic>))
            .toList();
      }
    } catch (_) {}

    return [];
  }

  @override
  Future<void> cancelBooking(String appointmentId) async {
    await supabase
        .from('appointments')
        .update({'status': 'cancelled', 'updated_at': DateTime.now().toIso8601String()})
        .eq('id', appointmentId);
  }
}
