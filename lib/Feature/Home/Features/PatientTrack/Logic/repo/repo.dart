import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/models/PatientBookingModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/models/PatientDoctorModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/models/PatientSpecialtyModel.dart';

abstract class PatientRepo {
  Future<List<PatientSpecialtyModel>> getSpecialties();
  Future<List<PatientDoctorModel>> getPopularDoctors();
  Future<List<PatientDoctorModel>> getAllDoctors({String? specialtyId, String? searchQuery});
  Future<PatientDoctorModel> getDoctorDetails(String doctorId);
  Future<List<String>> getAvailableSlots(String doctorId, String date);
  Future<void> bookAppointment({
    required String doctorId,
    required String date,
    required String time,
    String? notes,
  });
  Future<List<PatientBookingModel>> getPatientBookings({String? status});
  Future<void> cancelBooking(String appointmentId);
}
