import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/MedicalRecords/Logic/models/MedicalRecordModel.dart';

abstract class MedicalRecordsRepo {
  Future<List<MedicalRecordModel>> getMedicalRecords();
  Future<MedicalRecordModel> getMedicalRecord(String recordId);
  Future<void> createMedicalRecord(MedicalRecordModel model);
  Future<void> updateMedicalRecord(MedicalRecordModel model);
  Future<void> deleteMedicalRecord(String recordId);
}
