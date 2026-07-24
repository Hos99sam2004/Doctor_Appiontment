import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorSchedule/Logic/models/AvailableSlotModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorSchedule/Logic/models/DoctorScheduleModel.dart';

abstract class DoctorScheduleRepo {
  Future<List<DoctorScheduleModel>> getSchedules();
  Future<void> addSchedule(DoctorScheduleModel model);
  Future<void> updateSchedule(DoctorScheduleModel model);
  Future<void> deleteSchedule(String id);
  Future<List<AvailableSlotModel>> generateAvailableSlots();
}
