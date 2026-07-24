import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/RescheduleAppointment/Logic/cubit/reschedule_state.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/RescheduleAppointment/Logic/repo/reschedule_repo.dart';

class RescheduleCubit extends Cubit<RescheduleState> {
  final RescheduleRepo repo;

  RescheduleCubit(this.repo) : super(RescheduleInitial());

  void loadSlots(String doctorId, String date) async {
    emit(RescheduleSlotsLoading());
    try {
      final slots = await repo.getAvailableSlots(doctorId, date);
      emit(RescheduleSlotsLoaded(slots));
    } catch (e) {
      emit(RescheduleError(e.toString()));
    }
  }

  void reschedule({
    required String appointmentId,
    required String newDate,
    required String newTime,
  }) async {
    emit(RescheduleSubmitting());
    try {
      await repo.rescheduleAppointment(appointmentId: appointmentId, newDate: newDate, newTime: newTime);
      emit(RescheduleSuccess());
    } catch (e) {
      emit(RescheduleError(e.toString()));
    }
  }
}
