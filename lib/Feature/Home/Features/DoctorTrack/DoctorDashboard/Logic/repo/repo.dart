import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorDashboard/Logic/models/DoctorDashboardModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorDashboard/Logic/models/TodayAppointmentModel.dart';

abstract class DoctorDashboardRepo {
  Future<DoctorDashboardModel> getDashboard();
  Future<List<TodayAppointmentModel>> getTodayAppointments();
}
