import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/models/PatientDoctorModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/models/PatientSpecialtyModel.dart';

abstract class PatientHomeState {}

class PatientHomeInitial extends PatientHomeState {}

class PatientHomeLoading extends PatientHomeState {}

class PatientHomeLoaded extends PatientHomeState {
  final List<PatientSpecialtyModel> specialties;
  final List<PatientDoctorModel> popularDoctors;

  PatientHomeLoaded({
    required this.specialties,
    required this.popularDoctors,
  });
}

class PatientHomeError extends PatientHomeState {
  final String message;
  PatientHomeError({required this.message});
}
