import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/cubit/patient_bookings_state.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/repo/repo.dart';

class PatientBookingsCubit extends Cubit<PatientBookingsState> {
  final PatientRepo repo;

  PatientBookingsCubit(this.repo) : super(PatientBookingsInitial());

  String _currentTab = 'upcoming';

  Future<void> loadBookings({String status = 'upcoming'}) async {
    emit(PatientBookingsLoading());
    _currentTab = status;
    try {
      final bookings = await repo.getPatientBookings(status: status);
      emit(PatientBookingsLoaded(bookings: bookings, activeTab: _currentTab));
    } catch (e) {
      emit(PatientBookingsError(message: e.toString()));
    }
  }

  Future<void> bookAppointment({
    required String doctorId,
    required String date,
    required String time,
    String? notes,
  }) async {
    emit(BookingInProgress());
    try {
      await repo.bookAppointment(
        doctorId: doctorId,
        date: date,
        time: time,
        notes: notes,
      );
      emit(BookingSuccess());
    } catch (e) {
      emit(PatientBookingsError(message: e.toString()));
    }
  }

  Future<void> cancelBooking(String appointmentId) async {
    try {
      await repo.cancelBooking(appointmentId);
      await loadBookings(status: _currentTab);
    } catch (e) {
      emit(PatientBookingsError(message: e.toString()));
    }
  }
}
