import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorPatients/Logic/cubit/doctor_patients_state.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorPatients/Logic/repo/repo.dart';

class DoctorPatientsCubit extends Cubit<DoctorPatientsState> {
  final DoctorPatientsRepo repo;

  DoctorPatientsCubit(this.repo) : super(DoctorPatientsInitial());

  Future<void> getPatients() async {
    emit(DoctorPatientsLoading());
    try {
      final patients = await repo.getPatients();
      final now = DateTime.now();
      final startOfMonth = DateTime(now.year, now.month, 1).toIso8601String();
      final activeCount = patients
          .where((p) => p.appointmentsCount > 0)
          .length;
      final newCount = patients
          .where((p) =>
              p.lastVisit != null &&
              p.lastVisit!.compareTo(startOfMonth) >= 0)
          .length;
      emit(DoctorPatientsLoaded(
        patients: patients,
        totalPatients: patients.length,
        activePatients: activeCount,
        newThisMonth: newCount,
      ));
    } catch (e) {
      emit(DoctorPatientsError(message: e.toString()));
    }
  }

  Future<void> refreshPatients() async {
    await getPatients();
  }

  Future<void> searchPatients(String keyword) async {
    if (keyword.trim().isEmpty) {
      await getPatients();
      return;
    }
    try {
      final results = await repo.searchPatients(keyword);
      emit(DoctorPatientsSearching(results: results, query: keyword));
    } catch (e) {
      emit(DoctorPatientsError(message: e.toString()));
    }
  }

  Future<void> loadPatientDetails(String patientId) async {
    emit(PatientDetailsLoading());
    try {
      final details = await repo.getPatientDetails(patientId);
      emit(PatientDetailsLoaded(details: details));
    } catch (e) {
      emit(DoctorPatientsError(message: e.toString()));
    }
  }
}
