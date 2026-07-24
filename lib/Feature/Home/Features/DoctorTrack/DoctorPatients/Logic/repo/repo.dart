import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorPatients/Logic/models/PatientDetailsModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorPatients/Logic/models/PatientModel.dart';

abstract class DoctorPatientsRepo {
  Future<List<PatientModel>> getPatients();
  Future<PatientDetailsModel> getPatientDetails(String patientId);
  Future<List<PatientModel>> searchPatients(String keyword);
}
