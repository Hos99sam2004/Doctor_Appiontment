import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/cubit/patient_home_state.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/repo/repo.dart';

class PatientHomeCubit extends Cubit<PatientHomeState> {
  final PatientRepo repo;

  PatientHomeCubit(this.repo) : super(PatientHomeInitial());

  Future<void> loadHomeData() async {
    emit(PatientHomeLoading());
    try {
      final specialties = await repo.getSpecialties();
      final doctors = await repo.getPopularDoctors();
      emit(PatientHomeLoaded(specialties: specialties, popularDoctors: doctors));
    } catch (e) {
      emit(PatientHomeError(message: e.toString()));
    }
  }

  Future<void> refreshHomeData() async {
    await loadHomeData();
  }
}
