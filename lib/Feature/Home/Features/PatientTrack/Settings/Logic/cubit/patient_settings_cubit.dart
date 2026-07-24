import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Settings/Logic/cubit/patient_settings_state.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Settings/Logic/repo/patient_settings_repo.dart';

class PatientSettingsCubit extends Cubit<PatientSettingsState> {
  final PatientSettingsRepo repo;

  PatientSettingsCubit(this.repo) : super(PatientSettingsInitial());

  void loadSettings() async {
    emit(PatientSettingsLoading());
    final settings = await repo.getSettings();
    emit(PatientSettingsLoaded(settings));
  }

  void updateSetting(String key, dynamic value) async {
    if (state is PatientSettingsLoaded) {
      final current = Map<String, dynamic>.from((state as PatientSettingsLoaded).settings);
      current[key] = value;
      await repo.saveSettings(current);
      emit(PatientSettingsLoaded(current));
    }
  }
}
