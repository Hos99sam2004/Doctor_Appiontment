import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/ElectronicPrescription/Logic/models/PrescriptionMedicineModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/ElectronicPrescription/Logic/models/PrescriptionModel.dart';

abstract class ElectronicPrescriptionRepo {
  Future<List<PrescriptionModel>> getPrescriptions();
  Future<PrescriptionModel> getPrescription(String id);
  Future<void> createPrescription(PrescriptionModel prescription);
  Future<void> updatePrescription(PrescriptionModel prescription);
  Future<void> deletePrescription(String id);
  Future<void> addMedicine(String prescriptionId, PrescriptionMedicineModel medicine);
  Future<void> removeMedicine(String medicineId);
}
