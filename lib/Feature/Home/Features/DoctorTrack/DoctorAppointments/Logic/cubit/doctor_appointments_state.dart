import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorAppointments/Logic/models/AppointmentDetailsModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorAppointments/Logic/models/AppointmentModel.dart';

abstract class DoctorAppointmentsState {}

class DoctorAppointmentsInitial extends DoctorAppointmentsState {}

class DoctorAppointmentsLoading extends DoctorAppointmentsState {}

class DoctorAppointmentsSuccess extends DoctorAppointmentsState {
  final List<AppointmentModel> appointments;
  final List<AppointmentModel> filteredAppointments;
  final String selectedStatusFilter;
  final String searchQuery;
  final AppointmentDetailsModel? selectedDetails;
  final bool isDetailsLoading;

  DoctorAppointmentsSuccess({
    required this.appointments,
    required this.filteredAppointments,
    required this.selectedStatusFilter,
    required this.searchQuery,
    this.selectedDetails,
    this.isDetailsLoading = false,
  });

  DoctorAppointmentsSuccess copyWith({
    List<AppointmentModel>? appointments,
    List<AppointmentModel>? filteredAppointments,
    String? selectedStatusFilter,
    String? searchQuery,
    AppointmentDetailsModel? selectedDetails,
    bool? isDetailsLoading,
  }) {
    return DoctorAppointmentsSuccess(
      appointments: appointments ?? this.appointments,
      filteredAppointments: filteredAppointments ?? this.filteredAppointments,
      selectedStatusFilter: selectedStatusFilter ?? this.selectedStatusFilter,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedDetails: selectedDetails ?? this.selectedDetails,
      isDetailsLoading: isDetailsLoading ?? this.isDetailsLoading,
    );
  }
}

class DoctorAppointmentsError extends DoctorAppointmentsState {
  final String message;

  DoctorAppointmentsError({required this.message});
}
