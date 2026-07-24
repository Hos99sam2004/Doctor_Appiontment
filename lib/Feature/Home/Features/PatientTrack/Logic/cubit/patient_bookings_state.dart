import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Logic/models/PatientBookingModel.dart';

abstract class PatientBookingsState {}

class PatientBookingsInitial extends PatientBookingsState {}

class PatientBookingsLoading extends PatientBookingsState {}

class PatientBookingsLoaded extends PatientBookingsState {
  final List<PatientBookingModel> bookings;
  final String activeTab; // 'all', 'upcoming', 'completed', 'cancelled'

  PatientBookingsLoaded({
    required this.bookings,
    this.activeTab = 'all',
  });
}

class BookingInProgress extends PatientBookingsState {}

class BookingSuccess extends PatientBookingsState {}

class PatientBookingsError extends PatientBookingsState {
  final String message;
  PatientBookingsError({required this.message});
}
