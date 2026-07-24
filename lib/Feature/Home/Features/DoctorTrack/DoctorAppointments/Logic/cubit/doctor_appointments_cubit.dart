import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorAppointments/Logic/cubit/doctor_appointments_state.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorAppointments/Logic/models/AppointmentModel.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/DoctorAppointments/Logic/repo/repo.dart';

class DoctorAppointmentsCubit extends Cubit<DoctorAppointmentsState> {
  final DoctorAppointmentsRepo repo;

  DoctorAppointmentsCubit(this.repo) : super(DoctorAppointmentsInitial());

  String _currentFilter = 'Today';
  String _searchQuery = '';
  List<AppointmentModel> _allAppointments = [];

  Future<void> getAppointments() async {
    emit(DoctorAppointmentsLoading());
    try {
      _allAppointments = await repo.getAppointments();
      _applyFilters();
    } catch (e) {
      emit(DoctorAppointmentsError(message: e.toString()));
    }
  }

  Future<void> refreshAppointments() async {
    await getAppointments();
  }

  void filterByStatus(String status) {
    _currentFilter = status;
    _applyFilters();
  }

  void searchByName(String query) {
    _searchQuery = query;
    _applyFilters();
  }

  void _applyFilters() {
    final nowStr = DateTime.now().toIso8601String().split('T').first;

    final filtered = _allAppointments.where((item) {
      // 1. Status/Tab Filter
      bool matchesTab = true;
      switch (_currentFilter) {
        case 'Today':
          matchesTab = item.appointmentDate.contains(nowStr) ||
              item.appointmentTime.contains(nowStr);
          break;
        case 'Upcoming':
          matchesTab = item.status.toLowerCase() == 'upcoming' ||
              item.status.toLowerCase() == 'confirmed';
          break;
        case 'Completed':
          matchesTab = item.status.toLowerCase() == 'completed';
          break;
        case 'Cancelled':
          matchesTab = item.status.toLowerCase() == 'cancelled' ||
              item.status.toLowerCase() == 'rejected';
          break;
        default:
          matchesTab = true;
      }

      // 2. Search Query Filter
      bool matchesSearch = _searchQuery.isEmpty ||
          item.patientName.toLowerCase().contains(_searchQuery.toLowerCase());

      return matchesTab && matchesSearch;
    }).toList();

    emit(
      DoctorAppointmentsSuccess(
        appointments: _allAppointments,
        filteredAppointments: filtered,
        selectedStatusFilter: _currentFilter,
        searchQuery: _searchQuery,
      ),
    );
  }

  Future<void> changeStatus(String appointmentId, String newStatus) async {
    try {
      await repo.updateAppointmentStatus(appointmentId, newStatus);
      await getAppointments();
    } catch (e) {
      emit(DoctorAppointmentsError(message: e.toString()));
    }
  }

  Future<void> loadAppointmentDetails(String appointmentId) async {
    if (state is DoctorAppointmentsSuccess) {
      final current = state as DoctorAppointmentsSuccess;
      emit(current.copyWith(isDetailsLoading: true));
      try {
        final details = await repo.getAppointmentDetails(appointmentId);
        emit(current.copyWith(selectedDetails: details, isDetailsLoading: false));
      } catch (e) {
        emit(current.copyWith(isDetailsLoading: false));
      }
    }
  }
}
