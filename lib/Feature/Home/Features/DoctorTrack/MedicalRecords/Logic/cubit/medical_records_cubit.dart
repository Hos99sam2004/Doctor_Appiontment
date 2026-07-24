import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/MedicalRecords/Logic/cubit/medical_records_state.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/MedicalRecords/Logic/models/MedicalRecordModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/MedicalRecords/Logic/repo/repo.dart';

class MedicalRecordsCubit extends Cubit<MedicalRecordsState> {
  final MedicalRecordsRepo repo;

  MedicalRecordsCubit(this.repo) : super(MedicalRecordsInitial());

  Future<void> getMedicalRecords() async {
    emit(MedicalRecordsLoading());
    try {
      final records = await repo.getMedicalRecords();
      emit(MedicalRecordsLoaded(records: records));
    } catch (e) {
      emit(MedicalRecordsError(message: e.toString()));
    }
  }

  Future<void> getMedicalRecord(String recordId) async {
    emit(MedicalRecordsLoading());
    try {
      final record = await repo.getMedicalRecord(recordId);
      emit(MedicalRecordLoaded(record: record));
    } catch (e) {
      emit(MedicalRecordsError(message: e.toString()));
    }
  }

  Future<void> refreshMedicalRecords() async {
    await getMedicalRecords();
  }

  Future<void> createMedicalRecord(MedicalRecordModel model) async {
    emit(MedicalRecordSaving());
    try {
      await repo.createMedicalRecord(model);
      emit(MedicalRecordSaved());
      await getMedicalRecords();
    } catch (e) {
      emit(MedicalRecordsError(message: e.toString()));
    }
  }

  Future<void> updateMedicalRecord(MedicalRecordModel model) async {
    emit(MedicalRecordSaving());
    try {
      await repo.updateMedicalRecord(model);
      emit(MedicalRecordSaved());
      await getMedicalRecords();
    } catch (e) {
      emit(MedicalRecordsError(message: e.toString()));
    }
  }

  Future<void> deleteMedicalRecord(String recordId) async {
    try {
      await repo.deleteMedicalRecord(recordId);
      await getMedicalRecords();
    } catch (e) {
      emit(MedicalRecordsError(message: e.toString()));
    }
  }
}
