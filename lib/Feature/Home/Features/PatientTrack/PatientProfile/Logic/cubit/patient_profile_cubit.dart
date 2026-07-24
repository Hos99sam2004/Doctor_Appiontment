import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/PatientProfile/Logic/cubit/patient_profile_state.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/PatientProfile/Logic/repo/patient_profile_repo.dart';

class PatientProfileCubit extends Cubit<PatientProfileState> {
  final PatientProfileRepo repo;

  PatientProfileCubit(this.repo) : super(PatientProfileInitial());

  void loadProfile() async {
    emit(PatientProfileLoading());
    try {
      final profile = await repo.getPatientProfile();
      emit(PatientProfileLoaded(profile));
    } catch (e) {
      emit(PatientProfileError(e.toString()));
    }
  }

  void logout() async {
    await repo.signOut();
  }
}
