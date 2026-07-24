import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/ElectronicPrescription/Logic/models/PrescriptionModel.dart';

abstract class ElectronicPrescriptionState {}

class ElectronicPrescriptionInitial extends ElectronicPrescriptionState {}

class ElectronicPrescriptionLoading extends ElectronicPrescriptionState {}

class ElectronicPrescriptionLoaded extends ElectronicPrescriptionState {
  final List<PrescriptionModel> prescriptions;
  ElectronicPrescriptionLoaded({required this.prescriptions});
}

class ElectronicPrescriptionSaving extends ElectronicPrescriptionState {}

class ElectronicPrescriptionSaved extends ElectronicPrescriptionState {}

class ElectronicPrescriptionError extends ElectronicPrescriptionState {
  final String message;
  ElectronicPrescriptionError({required this.message});
}
