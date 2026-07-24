abstract class PatientSettingsState {}

class PatientSettingsInitial extends PatientSettingsState {}

class PatientSettingsLoading extends PatientSettingsState {}

class PatientSettingsLoaded extends PatientSettingsState {
  final Map<String, dynamic> settings;
  PatientSettingsLoaded(this.settings);
}
