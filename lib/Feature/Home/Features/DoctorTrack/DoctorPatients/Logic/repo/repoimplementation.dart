import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorPatients/Logic/models/PatientDetailsModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorPatients/Logic/models/PatientModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorPatients/Logic/repo/repo.dart';

class DoctorPatientsRepoImplementation implements DoctorPatientsRepo {
  final SupabaseClient supabase;

  DoctorPatientsRepoImplementation({required this.supabase});

  Future<String> _getDoctorId() async {
    final user = supabase.auth.currentUser;
    if (user == null) throw Exception('User not authenticated');
    final doc = await supabase
        .from('doctors')
        .select('id')
        .eq('user_id', user.id)
        .maybeSingle();
    return doc?['id']?.toString() ?? user.id;
  }

  @override
  Future<List<PatientModel>> getPatients() async {
    final doctorId = await _getDoctorId();

    // Fetch distinct patients from appointments joined with profiles
    final List response = await supabase
        .from('appointments')
        .select('patient_id, appointment_time, status, profiles!patient_id(id, full_name, avatar_url, phone)')
        .eq('doctor_id', doctorId)
        .order('appointment_time', ascending: false);

    // Group by patient_id
    final Map<String, Map<String, dynamic>> patientMap = {};
    for (final item in response) {
      final profile = item['profiles'] as Map<String, dynamic>?;
      if (profile == null) continue;
      final pid = profile['id']?.toString() ?? '';
      if (pid.isEmpty) continue;

      if (!patientMap.containsKey(pid)) {
        patientMap[pid] = {
          'id': pid,
          'full_name': profile['full_name'],
          'avatar_url': profile['avatar_url'],
          'phone': profile['phone'],
          'last_visit': item['appointment_time'],
          'appointments_count': 1,
        };
      } else {
        patientMap[pid]!['appointments_count'] =
            (patientMap[pid]!['appointments_count'] as int) + 1;
      }
    }

    return patientMap.values
        .map((e) => PatientModel.fromJson(e))
        .toList();
  }

  @override
  Future<PatientDetailsModel> getPatientDetails(String patientId) async {
    final doctorId = await _getDoctorId();

    // Profile
    final profile = await supabase
        .from('profiles')
        .select('id, full_name, avatar_url, phone, email')
        .eq('id', patientId)
        .maybeSingle();

    // All appointments with this doctor
    final List appointments = await supabase
        .from('appointments')
        .select('id, status, appointment_time')
        .eq('doctor_id', doctorId)
        .eq('patient_id', patientId)
        .order('appointment_time', ascending: false);

    // Medical records
    final List records = await supabase
        .from('medical_records')
        .select('id')
        .eq('doctor_id', doctorId)
        .eq('patient_id', patientId);

    final totalCount = appointments.length;
    final completedCount = appointments
        .where((a) => (a['status'] as String?)?.toLowerCase() == 'completed')
        .length;
    final cancelledCount = appointments
        .where((a) =>
            (a['status'] as String?)?.toLowerCase() == 'cancelled' ||
            (a['status'] as String?)?.toLowerCase() == 'rejected')
        .length;
    final lastVisit = appointments.isNotEmpty
        ? appointments.first['appointment_time']?.toString()
        : null;
    final medRecordsCount = records.length;

    return PatientDetailsModel(
      patientId: patientId,
      fullName: profile?['full_name']?.toString() ?? 'Unknown',
      avatarUrl: profile?['avatar_url']?.toString(),
      phone: profile?['phone']?.toString(),
      email: profile?['email']?.toString(),
      lastVisit: lastVisit,
      appointmentsCount: totalCount,
      completedAppointments: completedCount,
      cancelledAppointments: cancelledCount,
      medicalRecordsCount: medRecordsCount,
    );
  }

  @override
  Future<List<PatientModel>> searchPatients(String keyword) async {
    final all = await getPatients();
    final lower = keyword.toLowerCase();
    return all
        .where((p) =>
            p.fullName.toLowerCase().contains(lower) ||
            (p.phone?.toLowerCase().contains(lower) ?? false))
        .toList();
  }
}
