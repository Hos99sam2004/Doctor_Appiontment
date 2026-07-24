import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorPatients/Logic/models/PatientDetailsModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorPatients/Logic/models/PatientModel.dart';

abstract class DoctorPatientsState {}

class DoctorPatientsInitial extends DoctorPatientsState {}

class DoctorPatientsLoading extends DoctorPatientsState {}

class DoctorPatientsLoaded extends DoctorPatientsState {
  final List<PatientModel> patients;
  final int totalPatients;
  final int activePatients;
  final int newThisMonth;

  DoctorPatientsLoaded({
    required this.patients,
    required this.totalPatients,
    required this.activePatients,
    required this.newThisMonth,
  });
}

class DoctorPatientsSearching extends DoctorPatientsState {
  final List<PatientModel> results;
  final String query;

  DoctorPatientsSearching({required this.results, required this.query});
}

class DoctorPatientsError extends DoctorPatientsState {
  final String message;
  DoctorPatientsError({required this.message});
}

class PatientDetailsLoading extends DoctorPatientsState {}

class PatientDetailsLoaded extends DoctorPatientsState {
  final PatientDetailsModel details;
  PatientDetailsLoaded({required this.details});
}
