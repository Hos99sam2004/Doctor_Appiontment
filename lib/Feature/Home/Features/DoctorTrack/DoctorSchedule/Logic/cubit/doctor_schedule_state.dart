import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorSchedule/Logic/models/AvailableSlotModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorSchedule/Logic/models/DoctorScheduleModel.dart';

abstract class DoctorScheduleState {}

class DoctorScheduleInitial extends DoctorScheduleState {}

class DoctorScheduleLoading extends DoctorScheduleState {}

class DoctorScheduleLoaded extends DoctorScheduleState {
  final List<DoctorScheduleModel> schedules;
  final List<AvailableSlotModel> availableSlots;
  final String selectedDay;

  DoctorScheduleLoaded({
    required this.schedules,
    required this.availableSlots,
    required this.selectedDay,
  });
}

class DoctorScheduleError extends DoctorScheduleState {
  final String message;

  DoctorScheduleError({required this.message});
}
