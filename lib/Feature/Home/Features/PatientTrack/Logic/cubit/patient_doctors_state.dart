import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/models/PatientDoctorModel.dart';

abstract class PatientDoctorsState {}

class PatientDoctorsInitial extends PatientDoctorsState {}

class PatientDoctorsLoading extends PatientDoctorsState {}

class PatientDoctorsLoaded extends PatientDoctorsState {
  final List<PatientDoctorModel> doctors;
  final String selectedSpecialtyId;
  final String searchQuery;

  PatientDoctorsLoaded({
    required this.doctors,
    this.selectedSpecialtyId = 'all',
    this.searchQuery = '',
  });
}

class PatientDoctorDetailLoaded extends PatientDoctorsState {
  final PatientDoctorModel doctor;
  final List<String> availableSlots;

  PatientDoctorDetailLoaded({
    required this.doctor,
    required this.availableSlots,
  });
}

class PatientDoctorsError extends PatientDoctorsState {
  final String message;
  PatientDoctorsError({required this.message});
}
