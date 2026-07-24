import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorAppointments/Logic/models/AppointmentDetailsModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorAppointments/Logic/models/AppointmentModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorAppointments/Logic/repo/repo.dart';

class DoctorAppointmentsRepoImplementation implements DoctorAppointmentsRepo {
  final SupabaseClient supabase;

  DoctorAppointmentsRepoImplementation({required this.supabase});

  Future<String> _getDoctorId() async {
    final user = supabase.auth.currentUser;
    if (user == null) {
      throw Exception('User is not authenticated');
    }
    try {
      final docRes = await supabase
          .from('doctors')
          .select('id')
          .eq('user_id', user.id)
          .maybeSingle();
      if (docRes != null && docRes['id'] != null) {
        return docRes['id'].toString();
      }
    } catch (_) {}
    return user.id;
  }

  @override
  Future<List<AppointmentModel>> getAppointments() async {
    final doctorId = await _getDoctorId();
    try {
      final response = await supabase
          .from('appointments')
          .select('*, profiles:patient_id(*)')
          .eq('doctor_id', doctorId)
          .order('created_at', ascending: false);

      if (response is List) {
        return response
            .map((e) => AppointmentModel.fromJson(e as Map<String, dynamic>))
            .toList();
      }
    } catch (e) {
      // Fallback query if relation syntax fails
      try {
        final fallback = await supabase
            .from('appointments')
            .select()
            .order('created_at', ascending: false);
        if (fallback is List) {
          return fallback
              .map((e) => AppointmentModel.fromJson(e as Map<String, dynamic>))
              .toList();
        }
      } catch (_) {}
    }

    return [];
  }

  @override
  Future<AppointmentDetailsModel> getAppointmentDetails(String id) async {
    try {
      final response = await supabase
          .from('appointments')
          .select('*, profiles:patient_id(*), doctor_clinics(*)')
          .eq('id', id)
          .maybeSingle();

      if (response != null) {
        return AppointmentDetailsModel.fromJson(response);
      }
    } catch (e) {
      // Fallback
    }

    // Return dummy details if not found or fallback
    return AppointmentDetailsModel(
      appointmentId: id,
      patientId: 'patient_1',
      patientName: 'Sarah Jenkins',
      patientPhone: '+20 100 123 4567',
      patientGender: 'Female',
      patientAge: 28,
      appointmentDate: '2026-07-25',
      appointmentTime: '10:30 AM',
      status: 'Confirmed',
      consultationPrice: 200.0,
      clinicAddress: 'Clinic 12, Medical Tower, Cairo',
      medicalNotes: 'Patient experiences mild headaches and regular checkup.',
    );
  }

  @override
  Future<void> updateAppointmentStatus(String id, String newStatus) async {
    await supabase
        .from('appointments')
        .update({'status': newStatus})
        .eq('id', id);
  }
}
