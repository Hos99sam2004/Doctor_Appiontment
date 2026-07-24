import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Filter/Logic/models/FilterOptionsModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/models/PatientDoctorModel.dart';

abstract class PatientFilterState {}

class PatientFilterInitial extends PatientFilterState {
  final FilterOptionsModel options;
  PatientFilterInitial(this.options);
}

class PatientFilterLoading extends PatientFilterState {}

class PatientFilterSuccess extends PatientFilterState {
  final FilterOptionsModel options;
  final List<PatientDoctorModel> results;

  PatientFilterSuccess({required this.options, required this.results});
}

class PatientFilterError extends PatientFilterState {
  final String message;
  PatientFilterError(this.message);
}
