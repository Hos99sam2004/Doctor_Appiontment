import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/MedicalRecords/Logic/models/MedicalRecordModel.dart';

abstract class MedicalRecordsState {}

class MedicalRecordsInitial extends MedicalRecordsState {}

class MedicalRecordsLoading extends MedicalRecordsState {}

class MedicalRecordsLoaded extends MedicalRecordsState {
  final List<MedicalRecordModel> records;
  MedicalRecordsLoaded({required this.records});
}

class MedicalRecordLoaded extends MedicalRecordsState {
  final MedicalRecordModel record;
  MedicalRecordLoaded({required this.record});
}

class MedicalRecordsError extends MedicalRecordsState {
  final String message;
  MedicalRecordsError({required this.message});
}

class MedicalRecordSaving extends MedicalRecordsState {}

class MedicalRecordSaved extends MedicalRecordsState {}
