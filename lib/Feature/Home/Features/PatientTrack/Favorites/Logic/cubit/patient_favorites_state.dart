import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/models/PatientDoctorModel.dart';

abstract class PatientFavoritesState {}

class PatientFavoritesInitial extends PatientFavoritesState {}

class PatientFavoritesLoading extends PatientFavoritesState {}

class PatientFavoritesLoaded extends PatientFavoritesState {
  final List<PatientDoctorModel> favorites;
  PatientFavoritesLoaded(this.favorites);
}

class PatientFavoritesError extends PatientFavoritesState {
  final String message;
  PatientFavoritesError(this.message);
}
