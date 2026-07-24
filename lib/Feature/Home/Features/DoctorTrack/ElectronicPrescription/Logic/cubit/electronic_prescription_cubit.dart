import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/ElectronicPrescription/Logic/cubit/electronic_prescription_state.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/ElectronicPrescription/Logic/models/PrescriptionMedicineModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/ElectronicPrescription/Logic/models/PrescriptionModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/ElectronicPrescription/Logic/repo/repo.dart';

class ElectronicPrescriptionCubit extends Cubit<ElectronicPrescriptionState> {
  final ElectronicPrescriptionRepo repo;

  ElectronicPrescriptionCubit(this.repo) : super(ElectronicPrescriptionInitial());

  Future<void> getPrescriptions() async {
    emit(ElectronicPrescriptionLoading());
    try {
      final prescriptions = await repo.getPrescriptions();
      emit(ElectronicPrescriptionLoaded(prescriptions: prescriptions));
    } catch (e) {
      emit(ElectronicPrescriptionError(message: e.toString()));
    }
  }

  Future<void> refreshPrescriptions() async {
    await getPrescriptions();
  }

  Future<void> createPrescription(PrescriptionModel prescription) async {
    emit(ElectronicPrescriptionSaving());
    try {
      await repo.createPrescription(prescription);
      emit(ElectronicPrescriptionSaved());
      await getPrescriptions();
    } catch (e) {
      emit(ElectronicPrescriptionError(message: e.toString()));
    }
  }

  Future<void> updatePrescription(PrescriptionModel prescription) async {
    emit(ElectronicPrescriptionSaving());
    try {
      await repo.updatePrescription(prescription);
      emit(ElectronicPrescriptionSaved());
      await getPrescriptions();
    } catch (e) {
      emit(ElectronicPrescriptionError(message: e.toString()));
    }
  }

  Future<void> deletePrescription(String id) async {
    try {
      await repo.deletePrescription(id);
      await getPrescriptions();
    } catch (e) {
      emit(ElectronicPrescriptionError(message: e.toString()));
    }
  }

  Future<void> addMedicine(String prescriptionId, PrescriptionMedicineModel medicine) async {
    try {
      await repo.addMedicine(prescriptionId, medicine);
      await getPrescriptions();
    } catch (e) {
      emit(ElectronicPrescriptionError(message: e.toString()));
    }
  }

  Future<void> removeMedicine(String medicineId) async {
    try {
      await repo.removeMedicine(medicineId);
      await getPrescriptions();
    } catch (e) {
      emit(ElectronicPrescriptionError(message: e.toString()));
    }
  }
}
