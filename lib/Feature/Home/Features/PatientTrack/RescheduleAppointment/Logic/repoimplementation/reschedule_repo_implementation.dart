import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/RescheduleAppointment/Logic/repo/reschedule_repo.dart';

class RescheduleRepoImplementation implements RescheduleRepo {
  final SupabaseClient supabase;

  RescheduleRepoImplementation({required this.supabase});

  @override
  Future<List<String>> getAvailableSlots(String doctorId, String date) async {
    try {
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
    return ['09:00 AM', '10:00 AM', '11:00 AM', '02:00 PM', '03:00 PM', '04:00 PM'];
  }

  @override
  Future<void> rescheduleAppointment({
    required String appointmentId,
    required String newDate,
    required String newTime,
  }) async {
    await supabase.from('appointments').update({
      'appointment_date': newDate,
      'appointment_time': newTime,
      'status': 'pending',
      'updated_at': DateTime.now().toIso8601String(),
    }).eq('id', appointmentId);
  }
}
