import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorAppointments/Logic/models/AppointmentDetailsModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorAppointments/Logic/models/AppointmentModel.dart';

abstract class DoctorAppointmentsRepo {
  Future<List<AppointmentModel>> getAppointments();
  Future<AppointmentDetailsModel> getAppointmentDetails(String id);
  Future<void> updateAppointmentStatus(String id, String newStatus);
}
