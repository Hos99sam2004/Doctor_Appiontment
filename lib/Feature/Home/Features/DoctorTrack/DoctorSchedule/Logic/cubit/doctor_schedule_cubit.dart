import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorSchedule/Logic/cubit/doctor_schedule_state.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorSchedule/Logic/models/DoctorScheduleModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorSchedule/Logic/repo/repo.dart';

class DoctorScheduleCubit extends Cubit<DoctorScheduleState> {
  final DoctorScheduleRepo repo;

  DoctorScheduleCubit(this.repo) : super(DoctorScheduleInitial());

  String _selectedDay = 'Monday';

  String get selectedDay => _selectedDay;

  void selectDay(String day) {
    _selectedDay = day;
    if (state is DoctorScheduleLoaded) {
      final current = state as DoctorScheduleLoaded;
      emit(
        DoctorScheduleLoaded(
          schedules: current.schedules,
          availableSlots: current.availableSlots,
          selectedDay: _selectedDay,
        ),
      );
    }
  }

  Future<void> getSchedules() async {
    emit(DoctorScheduleLoading());
    try {
      final schedules = await repo.getSchedules();
      final slots = await repo.generateAvailableSlots();
      emit(
        DoctorScheduleLoaded(
          schedules: schedules,
          availableSlots: slots,
          selectedDay: _selectedDay,
        ),
      );
    } catch (e) {
      emit(DoctorScheduleError(message: e.toString()));
    }
  }

  Future<void> refreshSchedules() async {
    await getSchedules();
  }

  Future<void> addSchedule(DoctorScheduleModel model) async {
    try {
      await repo.addSchedule(model);
      await getSchedules();
    } catch (e) {
      emit(DoctorScheduleError(message: e.toString()));
    }
  }

  Future<void> updateSchedule(DoctorScheduleModel model) async {
    try {
      await repo.updateSchedule(model);
      await getSchedules();
    } catch (e) {
      emit(DoctorScheduleError(message: e.toString()));
    }
  }

  Future<void> deleteSchedule(String id) async {
    try {
      await repo.deleteSchedule(id);
      await getSchedules();
    } catch (e) {
      emit(DoctorScheduleError(message: e.toString()));
    }
  }
}
