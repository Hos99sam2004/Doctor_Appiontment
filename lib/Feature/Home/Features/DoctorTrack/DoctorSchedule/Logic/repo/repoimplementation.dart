import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorSchedule/Logic/models/AvailableSlotModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorSchedule/Logic/models/DoctorScheduleModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorSchedule/Logic/repo/repo.dart';

class DoctorScheduleRepoImplementation implements DoctorScheduleRepo {
  final SupabaseClient supabase;

  DoctorScheduleRepoImplementation({required this.supabase});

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
  Future<List<DoctorScheduleModel>> getSchedules() async {
    final doctorId = await _getDoctorId();
    try {
      final response = await supabase
          .from('doctor_schedules')
          .select()
          .eq('doctor_id', doctorId);

      if (response is List) {
        return response
            .map((e) => DoctorScheduleModel.fromJson(e as Map<String, dynamic>))
            .toList();
      }
    } catch (e) {
      // Fallback/Error handle
    }
    return [];
  }

  @override
  Future<void> addSchedule(DoctorScheduleModel model) async {
    final doctorId = await _getDoctorId();
    final scheduleData = model.copyWith(doctorId: doctorId).toJson();
    await supabase.from('doctor_schedules').insert(scheduleData);
  }

  @override
  Future<void> updateSchedule(DoctorScheduleModel model) async {
    if (model.id.isEmpty) return;
    await supabase
        .from('doctor_schedules')
        .update({
          'day_of_week': model.dayOfWeek,
          'start_time': model.startTime,
          'end_time': model.endTime,
          'slot_duration': model.slotDuration,
          'is_available': model.isAvailable,
        })
        .eq('id', model.id);
  }

  @override
  Future<void> deleteSchedule(String id) async {
    if (id.isEmpty) return;
    await supabase.from('doctor_schedules').delete().eq('id', id);
  }

  @override
  Future<List<AvailableSlotModel>> generateAvailableSlots() async {
    final schedules = await getSchedules();
    final List<AvailableSlotModel> slots = [];

    for (final schedule in schedules) {
      if (!schedule.isAvailable) continue;

      try {
        final startParts = schedule.startTime.split(':');
        final endParts = schedule.endTime.split(':');

        int startMinutes =
            int.parse(startParts[0]) * 60 + int.parse(startParts[1]);
        int endMinutes =
            int.parse(endParts[0]) * 60 + int.parse(endParts[1]);

        int duration = schedule.slotDuration > 0 ? schedule.slotDuration : 30;

        for (int m = startMinutes; m < endMinutes; m += duration) {
          int h = m ~/ 60;
          int min = m % 60;
          String timeStr =
              '${h.toString().padLeft(2, '0')}:${min.toString().padLeft(2, '0')}';

          slots.add(
            AvailableSlotModel(
              time: timeStr,
              isBooked: false,
              dayOfWeek: schedule.dayOfWeek,
            ),
          );
        }
      } catch (_) {}
    }

    return slots;
  }
}
