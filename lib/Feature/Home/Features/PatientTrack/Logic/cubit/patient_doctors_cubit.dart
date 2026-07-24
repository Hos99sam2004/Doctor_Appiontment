import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/cubit/patient_doctors_state.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/repo/repo.dart';

class PatientDoctorsCubit extends Cubit<PatientDoctorsState> {
  final PatientRepo repo;

  PatientDoctorsCubit(this.repo) : super(PatientDoctorsInitial());

  String _selectedSpecialtyId = 'all';
  String _searchQuery = '';

  Future<void> getAllDoctors({String? specialtyId, String? searchQuery}) async {
    emit(PatientDoctorsLoading());
    if (specialtyId != null) _selectedSpecialtyId = specialtyId;
    if (searchQuery != null) _searchQuery = searchQuery;

    try {
      final doctors = await repo.getAllDoctors(
        specialtyId: _selectedSpecialtyId,
        searchQuery: _searchQuery,
      );
      emit(PatientDoctorsLoaded(
        doctors: doctors,
        selectedSpecialtyId: _selectedSpecialtyId,
        searchQuery: _searchQuery,
      ));
    } catch (e) {
      emit(PatientDoctorsError(message: e.toString()));
    }
  }

  Future<void> getDoctorDetails(String doctorId, {String? date}) async {
    emit(PatientDoctorsLoading());
    try {
      final doctor = await repo.getDoctorDetails(doctorId);
      final currentDate = date ?? DateTime.now().toIso8601String().split('T').first;
      final slots = await repo.getAvailableSlots(doctorId, currentDate);
      emit(PatientDoctorDetailLoaded(doctor: doctor, availableSlots: slots));
    } catch (e) {
      emit(PatientDoctorsError(message: e.toString()));
    }
  }
}
