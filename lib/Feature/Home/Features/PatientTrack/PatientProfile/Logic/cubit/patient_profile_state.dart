abstract class PatientProfileState {}

class PatientProfileInitial extends PatientProfileState {}

class PatientProfileLoading extends PatientProfileState {}

class PatientProfileLoaded extends PatientProfileState {
  final Map<String, dynamic> profile;
  PatientProfileLoaded(this.profile);
}

class PatientProfileError extends PatientProfileState {
  final String message;
  PatientProfileError(this.message);
}
